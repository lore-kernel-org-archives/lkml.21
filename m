Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798059162;
	b=Na4AmiSxpvug0rupoMoShG3OTdtMIIFvh7v1Y6cG8fLyWsPU8Ugcq1N25gEit2kI2d+d
	 eK83BQRUM/u+zyupJJExcHD3VPS+9bZiI8aLi74+3KxqoIurSpvUVipG53nwqqdmJMmHo
	 wbSlfyMdv8Zw0ybxQYGAmjyHWDzKFLGPan3X215/TdwU0flSwsKH02f2IyDosPbANk3yr
	 2EtqTnpbEZuE0+s+bAwA5OBsqQWNY7fQQhSzzElpAfkRlRp6SXWVkIF0b5OKS0D7TBuF6
	 FGVgNv29uqieRT/0T6gyiyKe7+99eMflLXwmCWjBlGktVEtZm4MpLyXUtHDn00MvCFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798059162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6g88U/kr7+1VC48NilpSRBe739jnzVEjP/H/Bb6NRZs=;
	b=LzrmCruc1f8BibnfScnMdbNDPzhoBdqYfCkVuxemyou8O5ozn93Gh0qh0KvzRNTUb6wV
	 bCHqvv5+3EzCk9DxyMq+dt0QS5iTgj+XSe/lp5WJ0QcvEDOLORtHbEwa8RH6eHWIKEUoe
	 0q6ov8l282o3v5kaeGaIAGPtNctXGEDkvvfFnH9EuT4CJKCibi9uozAuP4lhcHHKs9CRW
	 RXw7+W8/Xb1tgH21KSjDqeVdpPs4wSDP9ixgi1mtiC4rNRaYYc3Qos/mmiUbYME1r2HRH
	 bEjxP1HLdfuTmtgD7PkWvJ5QzPhlML4HKfnlliZBp5KepkygzOgwsOpyGyp6CFhM2eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JeF5hKjL;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C2BC606A33B
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 20:52:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C2BC606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JeF5hKjL
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4eff4679153so1677362f8f.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:52:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798059161; x=1798663961; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6g88U/kr7+1VC48NilpSRBe739jnzVEjP/H/Bb6NRZs=;
        b=JeF5hKjL8zHutbUOfoqTQIf5kXJMSAFlyPbNzVWbvDHIy9Ip6B2ogPr6l0fRmr9PTA
         o+eyVu59nEE2MWuwZXWu41B+mzUxGPMAWiJhhQHr6f6XQqEnTIzcGp9YRPsEKKLC69n5
         yHy/oa2S+Dne1Hy50iKCnG2xnuuBytuEBLpnkA1btcNZmy6uZ7OwzaeRmt64cl92K1Vp
         JXzP9VcB8UZUhrfJBnNlueXzCQdcUZ6H7R319wnm/umilFOQekYpPx0QEvnbO/bPyDZ6
         IEGbNdn6GA8j+EAcXZK7/cFrS62VTnMUOIJkAKrNE13xv8QZgP3hOBhxEP5B16GYTLNj
         /7Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798059161; x=1798663961;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6g88U/kr7+1VC48NilpSRBe739jnzVEjP/H/Bb6NRZs=;
        b=L/jHK6QUNT/W1eQbEcFAK/8cY2WmJRsUyvOUTe57ZKyHIK2PV2TW43ZmtOldDSwASg
         X2MQ5ZmcoxBLJTuvMFji0FpWTZegNvFTh3jUKeJhw6lqaBnziSBicA7cu2ox/u9RpdcL
         hu+bc4WyOJnhL4C3hsDU18FM/87fZEpPRpSIcsvG+RqZXQUfcALvKm0g+/823RmD8NDr
         Invy7yyarySeBodMs+jvN7QcSbjUOUfJTWb2Iv5imgWNVSEGz9lFki1D57rjVmPabtM4
         93jsuIjof0xA8Qi6hm7025mcgnbOP49pNKP5AcT2vJSlVuetpfbugm1pX3IsJWM9j0QY
         FwNQ==
X-Forwarded-Encrypted: i=1; AL+hErFfIPEv8XsvEkgp1DJl4uY3xar1rlxOh4V7Yn6qjN9SumEUZYwPawPxyIx/eM8xZA+8UqRMkIXhmKXIclA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFL7dNFpno7kKV8s9F2/uDVGRc4+muiEjR17JBn0GJLUX7ufF60
	qjfc2HM5dc0z0ZBJq8dDn/PDPJIrzbz9DpHDZkec+svkHArqOCnwowCa
X-Gm-Gg: AZFdTZclsidNW6FOygKNgdiyWqSvbJRjE3U9Shj+9VVtlKq3s17E2rDutHbyH+Out8F
	Ja0V7rwEaCuWy2MslhHHepTZlSzubHZFtgOxco2nvZOj6UE84Frx3KzeTjx+iIFxW4RslJWpzhw
	SjQM9wvRPZ3UE+DaKwF4cG95NNfD2VWDaoBllaNto/6U5hRQkSmD2YYmRerr9Gmrz1KGXUpt4Ea
	m3GZZ+NIbmaEKflMriF+qtfhdEVWYqxiPfz0XLrhSgXLNQjWhCOn6RP+UJ1hDR2jmW/o5tmK08b
	hbijhsGegshGasjUQG3utdKhFMK939UGM3FgJ6ftxmx0mMVzdBRVzpOmnZ89MLwSjR1sIGuecQZ
	6N9FVxDfnxRldlI15twgyMxlIIf4vQBag6hqvrRgPZA6dFusZY3u8rnQNjPG52lOJLbxyhijSAD
	VYJD95Te9eX6HR5x+8/Dj5RiQA8DIwUhh74MH9h9d9SWKJqzPkw+gMhdbWrbxXJqGSEWS4LBEBJ
	c6MIkS8bHtmjbACf+MFxMx0mF0hjy+Zx4G6fTZDJLaENRpP0RgsKtsn7EjN/ZRfwQQaJK0UrHKG
	K1bcKHRioz2cEZDw4LDV320IMCYWozQENKVYGHB2rH5z2HYgJaUCzRNII7ksduif439P7/tg
X-Received: by 2002:a05:6000:24c4:b0:4f1:4ee7:4309 with SMTP id ffacd0b85a97d-4f14ee74342mr687293f8f.3.1798059160696;
        Wed, 23 Dec 2026 12:52:40 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef44748f1dsm30726620f8f.21.2026.12.23.12.52.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 12:52:40 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Thomas Zimmermann <tzimmermann@suse.de>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>
Cc: David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Kamlesh Gurudasani <kamlesh.gurudasani@gmail.com>,
	David Lechner <david@lechnology.com>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v2 3/3] drm/mipi-dbi: Send the damaged areas separately
Date: Wed, 23 Dec 2026 21:52:33 +0100
Message-ID: <20261223205233.1381910-4-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261223205233.1381910-1-angelo.compagnucci@gmail.com>
References: <20261223201438.1149639-1-angelo.compagnucci@gmail.com>
 <20261223205233.1381910-1-angelo.compagnucci@gmail.com>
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

The plane update merges all the damage clips into one rectangle, and
sends all of it. When something changes at two corners of the screen,
the whole screen goes over SPI.

Send each damage clip separately when this is cheaper. The X server
(modesetting driver), Weston and wlroots already pass separate clips, so
they can benefit without changes.

Setting the window of a clip takes about 0.2 ms on the board below, as
long as sending 256 pixels. Add this to the size of each clip, and send
one rectangle as before if the clips cost more. So many tiny clips, or
clips that overlap, don't get slower, and the number of clips can't make
an update longer than before.

Time for one update on a 480x320 ILI9486 display, RGB565, with the SPI
clock at 20 MHz, best of 20:

                                   before      after
  2 small areas, far corners       144 ms     2.4 ms
  32 areas on the whole screen     114 ms      36 ms
  7 areas of a user interface       64 ms      43 ms
  1 small area                     2.1 ms     2.1 ms
  whole screen                     144 ms     144 ms

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 drivers/gpu/drm/drm_mipi_dbi.c | 38 +++++++++++++++++++++++++++++++++-
 1 file changed, 37 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/drm_mipi_dbi.c b/drivers/gpu/drm/drm_mipi_dbi.c
index 55c22daf381ac..d216691ced583 100644
--- a/drivers/gpu/drm/drm_mipi_dbi.c
+++ b/drivers/gpu/drm/drm_mipi_dbi.c
@@ -29,6 +29,7 @@
 #include <video/mipi_display.h>
 
 #define MIPI_DBI_MAX_SPI_READ_SPEED 2000000 /* 2MHz */
+#define MIPI_DBI_CLIP_COST 256 /* pixels */
 
 #define DCS_POWER_MODE_DISPLAY			BIT(2)
 #define DCS_POWER_MODE_DISPLAY_NORMAL_MODE	BIT(3)
@@ -339,6 +340,30 @@ int drm_mipi_dbi_plane_helper_atomic_check(struct drm_plane *plane,
 }
 EXPORT_SYMBOL(drm_mipi_dbi_plane_helper_atomic_check);
 
+/*
+ * Setting the window of a clip takes as long as sending some hundreds of
+ * pixels. Send the clips separately only if this is cheaper than sending
+ * one rectangle around all of them.
+ */
+static bool mipi_dbi_send_clips(const struct drm_plane_state *old_plane_state,
+				const struct drm_plane_state *plane_state,
+				const struct drm_rect *merged)
+{
+	int max_cost = drm_rect_width(merged) * drm_rect_height(merged);
+	struct drm_atomic_helper_damage_iter iter;
+	struct drm_rect clip;
+	int cost = 0;
+
+	drm_atomic_helper_damage_iter_init(&iter, old_plane_state, plane_state);
+	drm_atomic_for_each_plane_damage(&iter, &clip) {
+		cost += MIPI_DBI_CLIP_COST + drm_rect_width(&clip) * drm_rect_height(&clip);
+		if (cost >= max_cost)
+			return false;
+	}
+
+	return true;
+}
+
 /**
  * drm_mipi_dbi_plane_helper_atomic_update - Display update helper
  * @plane: Plane
@@ -354,6 +379,7 @@ void drm_mipi_dbi_plane_helper_atomic_update(struct drm_plane *plane,
 	struct drm_shadow_plane_state *shadow_plane_state = to_drm_shadow_plane_state(plane_state);
 	struct drm_framebuffer *fb = plane_state->fb;
 	struct drm_plane_state *old_plane_state = drm_atomic_get_old_plane_state(state, plane);
+	struct drm_atomic_helper_damage_iter iter;
 	struct drm_rect rect;
 	int idx;
 
@@ -366,10 +392,20 @@ void drm_mipi_dbi_plane_helper_atomic_update(struct drm_plane *plane,
 	if (drm_gem_fb_begin_cpu_access(fb, DMA_FROM_DEVICE))
 		goto out_drm_dev_exit;
 
-	if (drm_atomic_helper_damage_merged(old_plane_state, plane_state, &rect))
+	if (!drm_atomic_helper_damage_merged(old_plane_state, plane_state, &rect))
+		goto out_drm_gem_fb_end_cpu_access;
+
+	if (mipi_dbi_send_clips(old_plane_state, plane_state, &rect)) {
+		drm_atomic_helper_damage_iter_init(&iter, old_plane_state, plane_state);
+		drm_atomic_for_each_plane_damage(&iter, &rect)
+			mipi_dbi_fb_dirty(&shadow_plane_state->data[0], fb, &rect,
+					  &shadow_plane_state->fmtcnv_state);
+	} else {
 		mipi_dbi_fb_dirty(&shadow_plane_state->data[0], fb, &rect,
 				  &shadow_plane_state->fmtcnv_state);
+	}
 
+out_drm_gem_fb_end_cpu_access:
 	drm_gem_fb_end_cpu_access(fb, DMA_FROM_DEVICE);
 
 out_drm_dev_exit:
-- 
2.53.0

