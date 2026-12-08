package net.stateful.hud.core;
import java.nio.file.*;
import net.fabricmc.loader.api.FabricLoader;
public final class ClientConfig {
 public boolean enabled=true,overhead=true,sound=true,replaceLegacy=true;public float scale=1;public int overheadRange=32;
 public static ClientConfig load(){var p=FabricLoader.getInstance().getConfigDir().resolve("stateful_hud.json");try{if(Files.exists(p)){var c=HudServer.GSON.fromJson(Files.readString(p),ClientConfig.class);if(c!=null){c.scale=Math.max(0.65F,Math.min(1.4F,c.scale));c.overheadRange=Math.max(8,Math.min(48,c.overheadRange));return c;}}else Files.writeString(p,HudServer.GSON.toJson(new ClientConfig()));}catch(Exception e){System.err.println("[STATEFUL_HUD] config: "+e.getClass().getSimpleName());}return new ClientConfig();}
}
