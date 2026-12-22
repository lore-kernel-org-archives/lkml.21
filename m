Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797906413;
	b=3tunl3W1say7Gk1AVtoiJtwAWec3LimoO6dJP7w9jbbZNq7JR6l0WROQvYibtX2nSmi5
	 vuhrk/PKzwRSfPX2Mayr37kmvov4BiEz2pfITk2o/aL7KUy3H0g2FdELpNnX1XjK30iSK
	 So++dU0mwvDSVelq7n/8DFkMPcLHAagow2sGH4lF0PuIdktKohMXbtzFdbg/GH1YIizRr
	 Fhr8675l9PSqOn0HBERCMX/EYTLchJn4VCvAKew/+ciESYzwno8hflAi6pRlDwTnzqE0B
	 W2WRZyvKscY7qq6e7MHE1b5lAqhe0GDL171DYdc8xwwkycMiBHX5WMOxqxVvf3jItGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797906413;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KfHrH0mydE/MOOSYGsUg6tlINVqJCLBacJhyW+Pe+cY=;
	b=RNQ46AbxIHmdOgz2Cqb6yN93/8eQQKqlPj4jULadSLT2ck0B/lmGWplxE22vP+LnExid
	 PyzXoZ1Y5H71r4A9YMfLvv9RGBwR3k5YPf8YlTDvHA05KyNXBRnBRjwzaRt6DOHPrRZf/
	 xZ7cYCAhvT1TYe4DssxZO5VahGXt71awzQtxhgag1OFy4It7W4Qv7i0P4EoGLpLrzG8R6
	 Ba9mSYMxyW5IGUMstsmiSRFAJCvdRVj0og6hSmlc1Wl3XZChnFUaGOhpGDxPT0RfQa/gD
	 ut18tAnwDVuJX9fbf9QhdNASlAFq9x8DUebuwuWkGTlIeYlrmAlqNyxE2V0cj5+vBgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QtEckwjO;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76261606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:26:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76261606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QtEckwjO
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce1d6df6071so129541a12.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 18:26:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797906413; x=1798511213; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KfHrH0mydE/MOOSYGsUg6tlINVqJCLBacJhyW+Pe+cY=;
        b=QtEckwjOWicczs6rHlIg0LVXdzRbLXMaj0mxPJ67wA5boB0JUN8lWWaOoV1aBsHljL
         1nrZJE+nDWTwFnPVns3qD1tlseYluCydNXVdEfFeHE15VQ9VEtHIcmSsavX8q3r7+Jwj
         94U3mKK4jNHAHBioCfeYtEgdVz/57IAgyb0FEvK21t4wMfECg8vAtcp3DwEzirAOWFkY
         PJpyeaMGhGcT1N++qBd+YAClIAeDSqALbmQI7qaZN1Gy5XqVaH/681cvYhx6dWM06FF6
         9/1u3R8ErZlP3/r5ZrUeoUEzZCOEpDCWKZzkfVYT+il7wSEh0a5rbRji5w1GUUXeOn7E
         +fDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797906413; x=1798511213;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KfHrH0mydE/MOOSYGsUg6tlINVqJCLBacJhyW+Pe+cY=;
        b=MyGsSZzlUUn7pCh9+8cvTjPMO6oJZALBoRRrL7EqvD1csnUGyMQuGjSQRtR+CGMuhv
         2vS6z6VSbMbv19rZsNoUKRWH4gG8XFg44yssXRqgqGSlJd8Ueu8LTMkZnD8uuIi1LOvv
         GOLLxySZ/aeHTkltp48ICAxV6wMlgdwWaFtff/WUq76NxCrf2LOy2xo71AjxUnKACAz9
         8gDpNOGz8s7ycnp4eGQSBODIgwUwwT/CJdaWKw6DWR94awB3a6W4Ite7X+3/kOwljmF3
         IFcH5rql+CUPDHwlQlGpkS0t4pv5KrbPyZLggPij6wJd4iuhFB+Dms5TXUSDAYnW3iZL
         WNOw==
X-Forwarded-Encrypted: i=1; AL+hErGdAa3HgmVR5rxlVRZtrxZxi7kpMg3y3ElQcYXL2YyzVmg+Jn/vTB5/u5HFFvqKIhgZyem0rCtjuqa1V4g=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPVh6HyqUNCcOGTsOJuQ2RnaUg87jnXDsRIGC/eRNCf0kTPuEx
	v3EcLirtoZR7D/bolPIYrccEj6kBjJnndo2Z/YQs/Jk09Ae/zQKP+WGWDxBR5orf
X-Gm-Gg: AZFdTZcxxyGWunVXD6bUwT0X0qhKAuPOIpvkJgYQciqSSe/uKU3+s45GW4LkJFzpmuJ
	JNUVVEgxaJZonDA8NY/DkYDHOf/NKxHVrLyUIl6fYkR6GxRB07Lx5dAnZplUiU/YC/QU48dt8hF
	Tq2fk2Xoyze+9PPLuwxeA4aF2FCS8QMccndeyhtyGWU36WJJCEIH/ivwcnXj47kA82nYWH49TG3
	XtFHxD0Culucah+7Ka5gpzrKKWcoepW8ghjIMkF8MeA/jlwk5/Ua3n03em7EWSUoDYSLJqj8teJ
	LUb/+vVR7y7PH/XHUXjITv08yG0avfIal59aIGM6Q6TxBZZbY/LSlPFEi3FjSAF0vKvtZgDRAzO
	IF7WoXErqS7XPTOthZoZ3F1EFw5SBhGwmah1zR2kzCP5cjLsTbXp0bgxvi7JOk3j1HjcL8LzCjd
	gQeu7fseh8Tsd3yCEySPyc+pr2gMR7E8m2jGQBAfoRxObxiWQQCyKWdHz6+eqPoB8FiSW4RzEdd
	VWgUW+qF4I7Axastk0YlR3E0+C4GJAGyja7Y6y1VNkxF+7YvVd+ITX5k9DgLPat9T+PKS0Tk/Y+
	6sTVhk8Bf3T3lX5lV9k0I6W3swlTFp7fs0U+Wcs42fn9FAcBIFuy6zHlhKyUKaf/gOc4PtUdwkC
	2Wi6YpLzWUrvKpmMAchptZWluav/vR3x0y9hSelJZPLlSmA==
X-Received: by 2002:a17:90b:3811:b0:3bb:72b1:2444 with SMTP id 98e67ed59e1d1-3bbbbbce227mr484910a91.62.1797906412736;
        Mon, 21 Dec 2026 18:26:52 -0800 (PST)
Received: from kic-machine.localdomain (122-117-151-175.hinet-ip.hinet.net. [122.117.151.175])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626bab2sm6835814b3a.34.2026.12.21.18.26.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 18:26:52 -0800 (PST)
From: Kuangyi Chiang <ki.chiang65@gmail.com>
To: laurent.pinchart@ideasonboard.com,
	hansg@kernel.org
Cc: mchehab@kernel.org,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	michal.pecio@gmail.com,
	ki.chiang65@gmail.com
Subject: [PATCH v2] media: uvcvideo: Add probe quirks for HIK 1080P Camera
Date: Tue, 22 Dec 2026 10:26:20 +0800
Message-Id: <20261222022620.4786-1-ki.chiang65@gmail.com>
X-Mailer: git-send-email 2.25.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

UVC probe control requests sometimes time out on the HIK 1080P
Camera (2bdf:0280), preventing device initialization or video
streaming.

[  545.382845] uvcvideo 5-3:1.1: Failed to set UVC probe control : -110 (exp. 26).
[  545.383192] uvcvideo 5-3:1.1: Failed to query (GET_CUR) UVC probe control : 2 (exp. 26).
[  545.383205] uvcvideo 5-3:1.1: Failed to initialize the device (-5).
[  545.383248] uvcvideo 5-3:1.0: probe with driver uvcvideo failed with error -5

uvc_video_init() sends GET_DEF for the probe control and, if it
succeeds, writes the result back with SET_CUR. On this device, the
SET_CUR times out, as shown above.

UVC_QUIRK_PROBE_DEF makes GET_DEF fail locally, which skips the
SET_CUR.

When video streaming is set up, the GET_MAX request issued by
uvc_probe_video() also times out. UVC_QUIRK_PROBE_MINMAX skips it.

Enabling both quirks lets the device initialize and stream video
without any extra delay between control messages.

Signed-off-by: Kuangyi Chiang <ki.chiang65@gmail.com>
---
Changes in v2:
- Replace the control message delay quirk with the existing
  UVC_QUIRK_PROBE_MINMAX and UVC_QUIRK_PROBE_DEF quirks.
- Update the commit subject and message, including failure analysis.
- Verify video streaming with both quirks enabled (5/5 runs passed).
- Rebase on Linux 7.4.
- Link to v1: https://lore.kernel.org/all/20261029033106.7374-1-ki.chiang65@gmail.com/

 drivers/media/usb/uvc/uvc_driver.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/media/usb/uvc/uvc_driver.c b/drivers/media/usb/uvc/uvc_driver.c
index cbc1456..5168b7f 100644
--- a/drivers/media/usb/uvc/uvc_driver.c
+++ b/drivers/media/usb/uvc/uvc_driver.c
@@ -3194,6 +3194,16 @@ static const struct usb_device_id uvc_ids[] = {
 	  .bInterfaceSubClass	= 1,
 	  .bInterfaceProtocol	= 0,
 	  .driver_info		= UVC_INFO_QUIRK(UVC_QUIRK_FORCE_BPP) },
+	/* HIK 1080P Camera */
+	{ .match_flags		= USB_DEVICE_ID_MATCH_DEVICE
+				| USB_DEVICE_ID_MATCH_INT_INFO,
+	  .idVendor		= 0x2bdf,
+	  .idProduct		= 0x0280,
+	  .bInterfaceClass	= USB_CLASS_VIDEO,
+	  .bInterfaceSubClass	= 1,
+	  .bInterfaceProtocol	= 0,
+	  .driver_info		= UVC_INFO_QUIRK(UVC_QUIRK_PROBE_MINMAX
+					| UVC_QUIRK_PROBE_DEF) },
 	/* Insta360 Link */
 	{ .match_flags		= USB_DEVICE_ID_MATCH_DEVICE
 				| USB_DEVICE_ID_MATCH_INT_INFO,
-- 
2.25.1

