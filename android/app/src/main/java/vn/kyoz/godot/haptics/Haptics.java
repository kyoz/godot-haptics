package vn.kyoz.godot.haptics;

import android.app.Activity;
import android.content.Context;
import android.os.Vibrator;
import android.os.VibratorManager;
import android.os.VibrationAttributes;
import android.os.VibrationEffect;
import android.os.Build;
import android.util.Log;

import androidx.annotation.NonNull;
import androidx.collection.ArraySet;

import org.godotengine.godot.Godot;
import org.godotengine.godot.plugin.GodotPlugin;
import org.godotengine.godot.plugin.SignalInfo;
import org.godotengine.godot.plugin.UsedByGodot;

import java.util.Set;
import java.util.Arrays;
import java.util.HashSet;

public class Haptics extends GodotPlugin {
    private static final String TAG = "GodotHaptics";
    private Activity activity;
    private Context context;
    private final Vibrator vibrator;

    private static final Set<Integer> HAPTICS_USAGES = new HashSet<>(
        Arrays.asList(
            VibrationAttributes.USAGE_ACCESSIBILITY,
            VibrationAttributes.USAGE_ALARM,
            VibrationAttributes.USAGE_COMMUNICATION_REQUEST,
            // VibrationAttributes.USAGE_GESTURE_INPUT,
            // ^ Added in API level 36.1; not supported on older versions
            VibrationAttributes.USAGE_HARDWARE_FEEDBACK,
            VibrationAttributes.USAGE_MEDIA,
            VibrationAttributes.USAGE_NOTIFICATION,
            VibrationAttributes.USAGE_PHYSICAL_EMULATION,
            VibrationAttributes.USAGE_RINGTONE,
            VibrationAttributes.USAGE_TOUCH,
            VibrationAttributes.USAGE_UNKNOWN
        )
    );

    public Haptics(Godot godot) {
        super(godot);
        activity = getActivity();
        context = activity.getApplicationContext();

        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            VibratorManager vibratorManager = (VibratorManager) context.getSystemService(Context.VIBRATOR_MANAGER_SERVICE);
            this.vibrator = vibratorManager.getDefaultVibrator();
        } else {
            this.vibrator = getDeprecatedVibrator(context);
        }
    }

    @NonNull
    @Override
    public String getPluginName() {
        return getClass().getSimpleName();
    }

    @SuppressWarnings("deprecation")
    private Vibrator getDeprecatedVibrator(Context context) {
        return (Vibrator) context.getSystemService(Context.VIBRATOR_SERVICE);
    }

    @SuppressWarnings({ "deprecation" })
    private void vibratePre26(int duration) {
        vibrator.vibrate(duration);
    }

    @SuppressWarnings({ "deprecation" })
    private void vibratePre26(long[] pattern, int repeat) {
        vibrator.vibrate(pattern, repeat);
    }

    private VibrationAttributes buildAttributes(int usage) {
        return new VibrationAttributes.Builder().setUsage(usage).build();
    }

    private void vibrate(HapticsImpactType type, int usage) {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            if (!HAPTICS_USAGES.contains(usage)) {
                Log.w(TAG, "Vibration usage not found");
                return;
            }

            vibrator.vibrate(VibrationEffect.createWaveform(type.getTimings(), type.getAmplitudes(), -1), buildAttributes(usage));
        } else if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            vibrator.vibrate(VibrationEffect.createWaveform(type.getTimings(), type.getAmplitudes(), -1)); // Vibration attributes not supported
        } else {
            vibratePre26(type.getOldSDKPattern(), -1);
        }
    }

    @UsedByGodot
    public void light(int usage) {
        Log.d(TAG, "called light()");
        vibrate(HapticsImpactType.LIGHT, usage);
    }

    @UsedByGodot
    public void medium(int usage) {
        Log.d(TAG, "called medium()");
        vibrate(HapticsImpactType.MEDIUM, usage);
    }

    @UsedByGodot
    public void heavy(int usage) {
        Log.d(TAG, "called heavy()");
        vibrate(HapticsImpactType.HEAVY, usage);
    }
}
