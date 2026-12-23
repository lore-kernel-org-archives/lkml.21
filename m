Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031351;
	b=zn8OtPZEu5lJ6NQn3BaXzz5LAykiJfxga5X+idE48IpWROnAJaMfHIlSPOf3sIsb5h9U
	 laFmDcPIUxld09wnnlenZDEe9HJft6hGM8uvw7jFJqkUk6fi6syO+EFtk61ewBtGq8JVR
	 WTAYSwO027RYlNUNB3lcxn7oyyR3rXAllPBfTth3TyVwHC2nJ5HONXFrVEqkX86Gxvrmw
	 BFmCBcaxp4IRJUugOICXLGSw4ql4k7O+QbnA4hnZLwC/z09zc6s6DmdPKKpc44QJEo023
	 UAU5QEo+47/5SHSNT9uCDrJQsD17UyTIpt2MgBIwXIQFUpvMrQhso5LrH9z7jVYKHGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031351;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=8gYx+SD5bjSQyEYnuYjmb3iXFEMbNgR6FQ/8nvzNCd4=;
	b=U0aQ6DuJhnnjeSfsvuJIWvK1LZbukqNxECP6MMoUkZTcg02xSElfGgdClGSB+TENriuF
	 SVv87jOlXCdOyRWrt1mdzHLvcIJd/m6sLrR+DKZ5TAizdBBhmKKzFUl7NLWyaOSJVNgyI
	 xQt5LSqXKPWaIrYizCsavbfM8FXkN8vFt2lm+3kWqO6ex+4Y0jyMgHUJz11w52txsKyY2
	 kwhSWIO7hWiQUKqy489WpIUyZdPBpMTiqKMmCZLknX+kS4tG44uLgGmTuws4UHaeNZB5p
	 6dPxtV7yApCBdGGSZ8ZoRBpW2Y+cvBRgAqEPy/7HiCBeSc7irQ286d16AfuemDwm6zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02643606A339
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 13:09:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02643606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso1043755f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 05:09:10 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798031349; x=1798636149;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8gYx+SD5bjSQyEYnuYjmb3iXFEMbNgR6FQ/8nvzNCd4=;
        b=lGGpHsPoIhxp2TpUWm1WDd0E6mMWmCgGWwqnD6013Bsv5XQlVlocUX7Hq4e/YKEcPz
         plB6wbf6nY9dqeqBl20/wQJSxPRn9TOE5hM7EQZo1OVx2AFTKO1nrzdVHo1TP3txebCS
         rht5iXVk/S6f4S4btXNBZIey0zeh6sBfn/YFh/uBfw/ny+d+D/c5NZXCDCsdcxhKFgPC
         ChkB36IL6kX/CP5o5XlxrnXYbHEpdOFkCtRM5H5FQhEYTavG3cwh/olJXqpLo28QMg7l
         mz7tUcwxak9G6bAkp59QLSvdtb+P/eT2ELopOsjHOkUvhboUGgBd8WESaZIyMx6//RNz
         xRnA==
X-Forwarded-Encrypted: i=1; AL+hErErIA/LDoNErSHkybVgST4m3q3cT2IC89T4YA9AJxYtzlKJrLIfnsac3z9PDuU+RZOgyhQxDx+HtqpSKWM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxSSiUqRSOz/+yf3flOp5ggAl1epdHEB8+yTkZ5duhHgeP5L14
	vY+xjp1Xb6/pBeZwP2zeCyOtRxZv2LWgpz5tzeFv+jbV15hx0872Sv4J
X-Gm-Gg: AZFdTZc/B1twzNN7Brt7mfv+f6iSyppLjobvm/bGw/lV11LT49Rx4nA4bJhcHc0azUw
	M5LuQrKRiJTo4zJo2hJR5uFaBBxg0eRuE5/5TSMjgvWpnnKgPvdrs3BYapykv2kvF7HmR/fZE+b
	WiV80/soffD92W8R9Ce+3nVJb2o7oDlPTbLb+zzIYlKuvE10ZyxWPuNGZ+CeA4vueODp4ZG1Fg6
	Jf5ZYqxVpSyGJvG+RD7Wp8hslFjC1pPlqvhzwJGoBtVA29smKi4UrRcQMYFUDntgd+Wri8DnQeB
	aaoxv1ALauULe8Q+NzWjTJ+xcHXimYIr/6NjAvlNOic0cz/4/+Am48m2qHlqILI3xoRO2Whe0KW
	XocwTJ823jWRk/aMVLLwePjL3LTpZkokxJI74RrjAMEiHC9pjkBYU99oGJ2CezaOmiRzk9zx25f
	wcG8Q7LrywiMmblujb+aQwpUITu0OoZvA/hWYLRzLQ/OeknQXO6che3jlcwVJrrNh5aCLPy1gKE
	8CwZupkNs962YVMJUz3ZAGH5su0QUhHJkX+QfLJJEIvG1bVnyjXyLT+TeaOlaVumNtK4J/6tXqx
	b8Qyt39DJwpOW6xihs+Urm4I5b4WD0k5qoA7lKREnSUduBZ+qG/y8wDYlfPH9+mxp+G+h0u1WQm
	kwR+91h4G1HthVabuFa9eUJDrVearo0b+dPP8V0SRDgrMHQ==
X-Received: by 2002:a05:6000:3103:b0:4e3:f3d6:8e9b with SMTP id ffacd0b85a97d-4effe8b8d6bmr10845405f8f.37.1798031349203;
        Wed, 23 Dec 2026 05:09:09 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13c5eb94asm6149463f8f.43.2026.12.23.05.09.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:09:08 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Ronald Claveau <linux-kernel-dev@aliel.fr>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	dri-devel@lists.freedesktop.org,
	linux-amlogic@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFT 4/7] drm/meson: vclk: convert to CCF
Date: Wed, 23 Dec 2026 13:09:06 +0000
Message-ID: <20261223130906.1093578-1-tanure@linux.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261222-aml-drm-to-ccf-v1-4-da0a6effd5ab@aliel.fr>
References: <20261222-aml-drm-to-ccf-v1-0-da0a6effd5ab@aliel.fr> <20261222-aml-drm-to-ccf-v1-4-da0a6effd5ab@aliel.fr>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Ronald,

On 22/12/26 23:29, Ronald Claveau wrote:
> -	regmap_update_bits(priv->hhi, HHI_GCLK_MPEG2, BIT(25), BIT(25));
> +
> +	if (priv->venc.vsync_clk_enabled)
> +		return 0;
> +
> +	ret = clk_prepare_enable(priv->clks[MESON_CLK_VPU_INTR].clk);

I tested the series on a Khadas VIM3 (G12B) with CCF v4, Jian's
meson_refactor_n v4 and Martin's DTD patch, on a4b9f7723cd9.

The board hangs or panics at random during boot:

  BUG: scheduling while atomic: swapper/3/0/0x00000104
  Call trace:
   __schedule_bug+0x58/0x80
   __schedule+0xa8c/0xfd8
   schedule+0x3c/0xf0
   schedule_preempt_disabled+0x2c/0x50
   __mutex_lock.constprop.0+0x498/0xd90
   mutex_lock+0x50/0x70
   clk_prepare_lock+0x44/0xa8
   clk_unprepare+0x30/0x58
   meson_venc_disable_vsync+0x48/0x78
   meson_crtc_disable_vblank+0x30/0x50
   drm_vblank_disable_and_save+0xc4/0x128
   vblank_disable_fn+0x74/0xb0
   call_timer_fn+0x38/0x228
   ...
  Kernel panic - not syncing: stack-protector: Kernel stack is corrupted in: __schedule+0xf94/0xfd8

The vblank hooks run in atomic context: vblank_disable_fn() is a timer,
and enable_vblank() is called with the vblank spinlock held. But
clk_prepare() and clk_unprepare() take the prepare mutex. It only
sleeps when another driver holds that mutex, so it shows up at boot.
Out of 4 boots, one hung at 18 s and one panicked at 19 s.

Preparing the clock once at bind, and using only clk_enable() and
clk_disable() in the hooks, fixes it here (test only, not a patch):

diff --git a/drivers/gpu/drm/meson/meson_drv.c b/drivers/gpu/drm/meson/meson_drv.c
index da685975a333..58ee74499686 100644
--- a/drivers/gpu/drm/meson/meson_drv.c
+++ b/drivers/gpu/drm/meson/meson_drv.c
@@ -276,6 +276,11 @@ static int meson_drm_get_clks(struct device *dev,
 	return 0;
 }
 
+static void meson_drm_unprepare_clk(void *data)
+{
+	clk_unprepare(data);
+}
+
 static int meson_drv_bind_master(struct device *dev, bool has_components)
 {
 	struct platform_device *pdev = to_platform_device(dev);
@@ -343,6 +348,15 @@ static int meson_drv_bind_master(struct device *dev, bool has_components)
 	if (ret)
 		goto free_drm;
 
+	ret = clk_prepare(priv->clks[MESON_CLK_VPU_INTR].clk);
+	if (ret)
+		goto free_drm;
+
+	ret = devm_add_action_or_reset(dev, meson_drm_unprepare_clk,
+				       priv->clks[MESON_CLK_VPU_INTR].clk);
+	if (ret)
+		goto free_drm;
+
 	priv->canvas = meson_canvas_get(dev);
 	if (IS_ERR(priv->canvas)) {
 		ret = PTR_ERR(priv->canvas);
diff --git a/drivers/gpu/drm/meson/meson_venc.c b/drivers/gpu/drm/meson/meson_venc.c
index d090ad30fe0e..cdb5f8f3491f 100644
--- a/drivers/gpu/drm/meson/meson_venc.c
+++ b/drivers/gpu/drm/meson/meson_venc.c
@@ -1963,7 +1963,7 @@ int meson_venc_enable_vsync(struct meson_drm *priv)
 	if (priv->venc.vsync_clk_enabled)
 		return 0;
 
-	ret = clk_prepare_enable(priv->clks[MESON_CLK_VPU_INTR].clk);
+	ret = clk_enable(priv->clks[MESON_CLK_VPU_INTR].clk);
 	if (ret) {
 		writel_relaxed(0, priv->io_base + _REG(VENC_INTCTRL));
 		dev_err(priv->dev, "failed to enable VPU interrupt clock: %pe\n",
@@ -1979,7 +1979,7 @@ int meson_venc_enable_vsync(struct meson_drm *priv)
 void meson_venc_disable_vsync(struct meson_drm *priv)
 {
 	if (priv->venc.vsync_clk_enabled) {
-		clk_disable_unprepare(priv->clks[MESON_CLK_VPU_INTR].clk);
+		clk_disable(priv->clks[MESON_CLK_VPU_INTR].clk);
 		priv->venc.vsync_clk_enabled = false;
 	}
 	writel_relaxed(0, priv->io_base + _REG(VENC_INTCTRL));

With this change and CONFIG_DEBUG_ATOMIC_SLEEP, 7 boots with the
desktop were clean.

The rest works on G12B. At boot the driver sets the preferred EDID
mode, 1920x1080@60 (154.19 MHz). Then I went through all EDID modes
with xrandr, and the picture was good in each one. The three modes
marked with * were added by hand and checked on the clocks only. For
each mode, clk_summary, meson-clk-msr and the mode pixel clock agree:

  1920x1080@60     DMT     154.19 MHz
  1920x1080@60     VIC 16  148.5 MHz *
  1920x1080@50     VIC 31  148.5 MHz
  1600x900@60      DMT     108 MHz
  1366x768@60      DMT     85.5 MHz
  1280x720@60      VIC 4   74.25 MHz
  1280x720@59.94   VIC 4   74.176 MHz (DCO 2967.033 MHz, 1000/1001)
  1280x720@50      VIC 19  74.25 MHz
  1024x768@60      DMT     65 MHz
  800x600@60       DMT     40 MHz
  800x600@56       DMT     36 MHz *
  848x480@60       DMT     33.75 MHz *
  720x480@59.94    VIC 2   27 MHz

A boot with an old DT without the VPU clocks also works: the driver
warns once and takes the clocks from the clock controller.

One more thing, seen once before the fix and not again: after the
first mode change following the X start, hdmi_tx was left disabled
(enable count 0, hdmi_tx_pixel 0 Hz in meson-clk-msr). The next change
then warned "hdmi_tx already disabled" from meson_vclk_disable(). It may
come from the bug above. Note that meson_vclk_set() ignores the return
value of clk_prepare_enable(), so a failed enable there would look the
same.

Thanks,
Lucas
