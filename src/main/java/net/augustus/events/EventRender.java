package net.augustus.events;

import net.augustus.events.listeners.RenderListener;
import net.minecraft.client.gui.ScaledResolution;

public class EventRender extends AbstractEvent {
   private float partialTicks;
   public static final int ID = 32;
   private RenderPassType passType;
   private ScaledResolution scaledResolution;

   private void reset(float f, ScaledResolution sr, RenderPassType renderPassType) {
      this.partialTicks = f;
      this.passType = renderPassType;
      this.scaledResolution = sr;
   }

   public static void reset(EventRender event, float f, ScaledResolution sr, RenderPassType renderPassType) {
      event.reset(f, sr, renderPassType);
   }

   public float getPartialTicks() {
      return this.partialTicks;
   }

   public void call(Object obj) {
      this.call2((RenderListener)obj);
   }

   public void call2(RenderListener listener) {
      if (this.passType == RenderPassType.RENDER3D) {
         listener.onRender(this.partialTicks);
      } else if (this.passType == RenderPassType.RENDER2D_PRE) {
         listener.onRender2(this.partialTicks, this.scaledResolution);
      } else {
         listener.onRender(this.partialTicks, this.scaledResolution);
      }
   }
}