package vn.kyoz.godot.haptics;

import android.app.Activity;
import android.content.Context;
import android.os.Build;
import android.os.VibrationEffect;
import android.os.Vibrator;
import android.os.VibratorManager;
import android.util.Log;

import androidx.annotation.NonNull;

import org.godotengine.godot.Godot;
import org.godotengine.godot.plugin.GodotPlugin;
import org.godotengine.godot.plugin.UsedByGodot;

public class Haptics extends GodotPlugin {
    private static final String TAG = "GodotHaptics";
    private final Vibrator vibrator;


    public Haptics(Godot godot) {
        super(godot);
        Activity activity = getActivity();
        vibrator = activity != null ? findVibrator(activity.getApplicationContext()) : null;
    }

    @NonNull
    @Override
    public String getPluginName() {
        return "Haptics";
    }

    @UsedByGodot
    public void light() {
        play(HapticsImpactType.LIGHT);
    }

    @UsedByGodot
    public void medium() {
        play(HapticsImpactType.MEDIUM);
    }

    @UsedByGodot
    public void heavy() {
        play(HapticsImpactType.HEAVY);
    }

    @SuppressWarnings("deprecation")
    private static Vibrator findVibrator(Context context) {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            VibratorManager manager = (VibratorManager) context.getSystemService(Context.VIBRATOR_MANAGER_SERVICE);
            return manager != null ? manager.getDefaultVibrator() : null;
        }

        return (Vibrator) context.getSystemService(Context.VIBRATOR_SERVICE);
    }

    @SuppressWarnings("deprecation")
    private void play(HapticsImpactType type) {
        if (vibrator == null || !vibrator.hasVibrator()) {
            Log.d(TAG, "No vibrator on this device");
            return;
        }

        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) {
            vibrator.vibrate(type.getOldSDKPattern(), -1);
            return;
        }

        vibrator.vibrate(createEffect(type));
    }

    // Only called on Android 8+
    private VibrationEffect createEffect(HapticsImpactType type) {
        // Effects tuned by the phone maker, only when the device really supports them
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R
                && vibrator.areAllEffectsSupported(type.getPredefinedEffect()) == Vibrator.VIBRATION_EFFECT_SUPPORT_YES) {
            return VibrationEffect.createPredefined(type.getPredefinedEffect());
        }

        if (vibrator.hasAmplitudeControl()) {
            return VibrationEffect.createWaveform(type.getTimings(), type.getAmplitudes(), -1);
        }

        // Without amplitude control every vibration runs at full strength,
        // so the only way to make light < medium < heavy is the duration
        return VibrationEffect.createWaveform(type.getOldSDKPattern(), -1);
    }
}
