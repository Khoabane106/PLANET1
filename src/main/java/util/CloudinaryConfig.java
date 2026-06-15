package util;

import com.cloudinary.Cloudinary;
import java.util.HashMap;
import java.util.Map;

public class CloudinaryConfig {

    private static Cloudinary cloudinary;

    static {

        Map<String, Object> config = new HashMap<>();

        config.put("cloud_name", "dkipb40hc");
        config.put("api_key", "591541293513729");
        config.put("api_secret", "mCpFyMlGg3EfHcMO08rApAc28_I");

        cloudinary = new Cloudinary(config);
    }

    public static Cloudinary getCloudinary() {
        return cloudinary;
    }
}