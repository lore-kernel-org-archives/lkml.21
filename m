Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798215687;
	b=X8ia8pyWz2sncsFH8poug2q4zriF9jGANSMJg5hk4mwJhlTYq15NghHTbOX/M4mZvbHZ
	 RdeHrrPST5j9XSShIwn1hswDTankjd1nsojaXRkPFZ2+PzxmMlSjrNhXzrSNkTC6jjElC
	 AsGTJ2/0M+9AVnmMtzIoWvR3DUyzuSV3Bp752MpPoSXTzBJ+U6zZ9IkIIKYzN7DabHTze
	 hX3jJM+v8c+ItlvmbnAV1vRWHBk/thE/+jvRplDo0CiPRqwYMNVdh4NZE9K5xwiZiOpL6
	 fdtg5c0BtkE0AhcFmDGBaORxS5uQwX5RaTcO793yPFWcMIqeCVJNG0b88UPwO0tuxkg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798215687;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=W0vMmI1clLMzwGO5Pa6geNf71DsOSE8wRsgWLgxvRpY=;
	b=PkI0Y+CjxiKNjzGBjI7S/Zf6oECLTmS7eKALFpBQJ8ZG35DTNaS9DEB80yAaJ/56YKJi
	 TM3tktlWGgHQMqnGMSXn7UkTvKQqLtoOSuq7omhUJvtj3VJHgLpiqiuYV7VeOaY0l5uDX
	 LU4yJ0CvW9H4Wu0wWpVIyHT7q44VwCt3Nehi06T0u9huu901Vy7tdx+misj4gA+PuZUY8
	 2AoKAYlJQ4hpszNYjlxSQdxiij6kYOeKcr9NiDXFYVaUVdAxVyt+uzMDTEXFSBd07aaSl
	 NK0EVa2ik11GhXy6tycB5uFS2n4i+j2S1dss5/WLAvGKdPJaPz5dJvIrDvHWIeq2WTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sKevp4tY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 890B4606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 16:21:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 890B4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sKevp4tY
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6d3b66201ceso3035494a12.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 08:21:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798215685; cv=none;
        d=google.com; s=arc-20260327;
        b=fg3D9XOJ+KTvGSrRt2DY7SVsHZPz31SB5hjAWhQZtSZD7d8PPuocI4nwvpaDO9s5FT
         Vbp0Lkf3fdxiDLfa28cI2efd5CPm69vmfuTM/1vh/tzeiAMfGQeMREf4M6QeoucSsgct
         w3lkzikC2rICEnGV+aw4b6bwYQojtEcMW4r006F+tNDu3IuFDL25tyWNUzGLiucrGZZ0
         If0XaTWb6CSxHKogn2tfyHp2o6MZeuctFpKEriZ9VP3LBRGJ0ZdWgYAcCpajSO7BWJnq
         p2VmYeSv4wqCPprhzt2OhXn56gV/dIDXchH6YDAEP3/K3mSyFNp3YbDaw36XpPeZVGnM
         Qkeg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=W0vMmI1clLMzwGO5Pa6geNf71DsOSE8wRsgWLgxvRpY=;
        fh=5dhyguC91b8JoY55XrV2CAtCFS1dnzfAdzoV7UdZoyQ=;
        b=fCSNKe+2C+pGurp/jJK9fOjFr6FXhCKBUBuKHxKRy2tpH28a+pfdD4iO5lYpPyIP7i
         LQdDkvGOHL+9o2OxsLPva/UDlVR6sxpeRFFHoLKHsV1wDFGGORVMiM1u0yZQtroeSb2y
         HzVc/97j3kWCDz7oeM4xRdME5KtU1gG+8pUqE8rXWfo4BXRW3ns5BVNfjaQhBS9rj/mk
         EwVED0n13pU1s3VQtpU218QPbPqyVsZ+tImOwfmOIwMR2XjNC7h2qa6cpTiXTfzIYEWz
         6gzs0ozwkeqCzLyUdbrss2P6sH3NHldEDU0WrfyGnGPhNPWytmJMFyP9PJeoizirCYS9
         RuAA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798215685; x=1798820485; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W0vMmI1clLMzwGO5Pa6geNf71DsOSE8wRsgWLgxvRpY=;
        b=sKevp4tYu6CizOTvsvTE+U8Y0fp5OkWN5DT6HXC24KhitXUiOdJwke3AtVC31YYJ3Q
         SohIMbn6VTCSMd6YDfHVM4DySJ6FlQGFaoZZtcFLsaFLW1JDoVVfZ2z3w/za/x0sFHOv
         WU8vNLRNSifJiOOM0rVC0bECfGf5bYpJBQ8btOb5FJf/vaZq1/nchUTPzMArRMQRYL6R
         yvr2Vqt1xASFetZwfNqO1rVRW+OobqRkz7tZV9/pdV2mls0s92nAils2mznj8ft5UHjW
         2iwo7P2hmJ7T7N1SAaL3j/G9x6otvnIGrfgifGlUDQA851DDOGdt1MCguy/AZNjc0no6
         711Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798215685; x=1798820485;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=W0vMmI1clLMzwGO5Pa6geNf71DsOSE8wRsgWLgxvRpY=;
        b=wtd6ZC/RO0aBDABHHsVrI8CqWQ+Dffdqo0HZHiMaiXythm8A9C8Lc24bsfkNKjwfUp
         TVcYhtyDUv9wgjkfKMpZhic80o55Wbq//GzbWTWf6sTigg7Bs8CIyvV12Dx5bUT5/1J8
         WcMFp752girlTWDhT8FNkDJAirPh3U8V+AF5U+VDcCwf5wrsp/uksRzrbGio9SkI3xMP
         FMGnw6ngvz6ifEaooE/1XaYQcaEa8nQ3Akbu6JFPrEodIAeXj2F2RIyb+vQiKFPkRV9b
         IIt+vtR0UuLhLrZ3GqCnblmOTHR2fuNgfZZ16oKE8s3FrBFmhLmjrf7z1RgvIICTHZq8
         llcQ==
X-Forwarded-Encrypted: i=1; AL+hErHx2rWE5krSU/YpFNpUsap7LCwSYgD4kIFHRrahiCgq4hIOFXiqxKL9fhzbr+ksdOLn5CNwfxQ4mKF9gSs=@vger.kernel.org
X-Gm-Message-State: AB4q+uE9OO9rSoXURsifn1iEVBJela3Vxk/RfluEjIygxrD6V0dU9fp9
	wnKAo0YMkogfNDuSbqLZtPuibD6/KEbaavSCXksRapkYXvJ+akRTrzaUQeb1GeTY1SzdI2PlBaw
	LmSGHvo+0/afY9Rq6N+63p5VXHb5tilHW/g==
X-Gm-Gg: AZFdTZehRZmQCAJy7Lh8azz0ppww+csd6GVR6RdA29rQXkWGAAjcYsWpkMWC4QNP7eI
	0gIgd/2KPVXYDNvmO8qeJrccazG5f+0PlgTKDkJZw6ddD+V/UypO0js25uDBqyyn6dWpiAHXB1i
	WUR68bLC9dV8qkf9ZjRqTB5hHAc6+AkQrabz6y1+tqAQX91FEXCBr6bIM2kKJxSKrn/TZOuR2R9
	c4A/RtkRAJCxmNzzGC/j51RgA+92cwzlZFOqsyFyI0R0S51PnypffES/lZ2+roFomAohQOeZDIY
	KsBNQ9c97MFoGnjrIvibnlZJoSfvanY25a36mcLCbUctDJqFoUf2Ym5YAgPEOxJCqCi2NAdeg+b
	SaECUU4atZnChFGmF5G8KXWgrZysLkj2XcXNUY3iUtyk+ZxtUOiM0sSLoyN1H4h5jyxm3nD1iar
	dMqvX5EPf5es4VArrkUtXp5jTD13ucZcqwIbSWglRt1kr7y+886RKFdoEOvVr4mtKY1qmtbcS0S
	5Oj
X-Received: by 2002:a05:6402:3554:b0:6c5:54d3:abee with SMTP id
 4fb4d7f45d1cf-6d2ff01b7a5mr5741894a12.10.1798215684653; Fri, 25 Dec 2026
 08:21:24 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
Date: Fri, 25 Dec 2026 13:21:11 -0300
X-Gm-Features: Aa3M54rQ6x3jOWQIGoyl3o3PHpxQmjkYVrbkq36CepZXFim4P4AmCyY7o892QCQ
Message-ID: <CAAc-3vKjH8vBuLmgP1KV_MLTa9yGXVyeTsN0RXVi-ciM+Jv9Lg@mail.gmail.com>
Subject: [PATCH v2] phy: sun4i-usb: don't touch PHY0 from the detect work
 after phy_exit()
To: Vinod Koul <vkoul@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, linux-phy@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

sun4i_usb_phy0_id_vbus_det_scan() drops the PHY0 mutex before it
forces the session end, sets the PMU passby bits and re-routes PHY0,
and doesn't check phy0_init again. phy_exit() takes the same mutex and
can finish in that window: the work then writes PMU and OTG routing
registers of a PHY that was already shut down, and sets the passby bits
sun4i_usb_phy_exit() has just cleared.

Do those accesses under the mutex and only while phy0_init is still
set. The extcon notifications stay outside the lock as before. A
work that was already running when PHY0 is exited and initialised
again may still apply one sample taken before the exit, as it did
before. The run that init queues samples again and corrects it.

This race was found by code inspection while reviewing the PHY0
clock lifetime. It has not been reproduced on hardware. The change
was checked with an interleaving model and a W=1 build.

Fixes: 1aedf3a7a47b ("phy-sun4i-usb: Add support for boards with
broken Vusb-detection")
Fixes: 3ecc25e12f0e ("phy: sun4i-usb: support automatically switch
PHY0 route to MUSB/HCI")
Fixes: e6f32efb1b12 ("phy: sun4i-usb: Make sure to disable PHY0 passby
for peripheral mode")
Signed-off-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
---
v2: add the three Fixes tags. The diff is unchanged.
    v1: https://lore.kernel.org/r/20261208135332.2032644-1-vinicius.eduardo.pedrosa@gmail.com/

 drivers/phy/allwinner/phy-sun4i-usb.c | 34 +++++++++++++++++----------
 1 file changed, 21 insertions(+), 13 deletions(-)

diff --git a/drivers/phy/allwinner/phy-sun4i-usb.c
b/drivers/phy/allwinner/phy-sun4i-usb.c
index e2fbf8ccf99e..097dcd3e9e75 100644
--- a/drivers/phy/allwinner/phy-sun4i-usb.c
+++ b/drivers/phy/allwinner/phy-sun4i-usb.c
@@ -633,21 +633,29 @@ static void
sun4i_usb_phy0_id_vbus_det_scan(struct work_struct *work)
        if (id_notify) {
                extcon_set_state_sync(data->extcon, EXTCON_USB_HOST,
                                        !id_det);
-               /* When leaving host mode force end the session here */
-               if (force_session_end && id_det == 1) {
-                       mutex_lock(&phy0->mutex);
-                       sun4i_usb_phy0_set_vbus_detect(phy0, 0);
-                       msleep(1000);
-                       sun4i_usb_phy0_set_vbus_detect(phy0, 1);
-                       mutex_unlock(&phy0->mutex);
-               }

-               /* Enable PHY0 passby for host mode only. */
-               sun4i_usb_phy_passby(phy, !id_det);
+               /*
+                * phy_exit() may have run since the unlock above, and it
+                * holds the same mutex: only touch PHY0 while it is still
+                * initialised.
+                */
+               mutex_lock(&phy0->mutex);
+               if (data->phy0_init) {
+                       /* When leaving host mode force end the session here */
+                       if (force_session_end && id_det == 1) {
+                               sun4i_usb_phy0_set_vbus_detect(phy0, 0);
+                               msleep(1000);
+                               sun4i_usb_phy0_set_vbus_detect(phy0, 1);
+                       }
+
+                       /* Enable PHY0 passby for host mode only. */
+                       sun4i_usb_phy_passby(phy, !id_det);

-               /* Re-route PHY0 if necessary */
-               if (data->cfg->phy0_dual_route)
-                       sun4i_usb_phy0_reroute(data, id_det);
+                       /* Re-route PHY0 if necessary */
+                       if (data->cfg->phy0_dual_route)
+                               sun4i_usb_phy0_reroute(data, id_det);
+               }
+               mutex_unlock(&phy0->mutex);
        }

        if (vbus_notify)

base-commit: 6bdfbe223ed4735073c299a6645ebd3faac3f51f
--
2.43.0
