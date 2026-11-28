Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795890039;
	b=GP4T6N2VbdNDLyyOKBxQU+QYB+kmZ1d4HQYpxanBIBqy1Mbh/OxSQRH8yknOUAfSNLLJ
	 HG3yKDNn39zx5CI4r5RuZABEJiKD9EVxgGQKAIkrd0pT90qp37c8V0mdn+T9jdePBm7Vd
	 msEo9mWR9kFFj7unNtGSSvzM/caR5DbHvtXb89ScOhb490O7PRFvHq3DKb0CQo07JMj8U
	 0IOULFgbuYbeaKU3YRTl1ZlKfnncdIohp0HZ8EO027otlS9iS5n3CU3aToSBijPpyuwp5
	 1P8JzU0UyO1fD9qRv27Jr+Dz6nUJ3L2lC/SEe6LU2+6GSGpmlP/tFOmZI+klDFR84sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795890039;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=OX/ogoA/Poa1YXYy+DQ2lGJp7WvqKOjJFO4iIIBZCE0=;
	b=UjuV/DBE9xO2P3DKZeJLDU58FOkPcbNWJy7psSiooIIyil4Jmk4uFOhhZCEi2r82HKhO
	 mRGPya8FVKLdjHAmWd5SAJDdv3cF13tAZpwttppEqv0L+QbEo1/bnEqEfKOt4s+kINZ7v
	 dQn7EU+KSr/grB0WOjksu0yUT4h1WPi9DUD4NYHWJx71F0iAom6h10UwLuJ5KKvi3gkzC
	 kjyFGrdd2a8p7VapPjcrQBXmOwnEPttcZ6DlQ4SYTFdCHugeDsI41QtPZW8JuaWO/JwOn
	 UjOZAymxKvHRLgh8wuUI6KrUAjux5gTSHpKCF2Yijti/z1X5QdS+Mr4CbV3KxiteiZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mRIb4wUI;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7F4D606A321
	for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 18:20:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7F4D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mRIb4wUI
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso91739675e9.1
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 10:20:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795890037; x=1796494837; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OX/ogoA/Poa1YXYy+DQ2lGJp7WvqKOjJFO4iIIBZCE0=;
        b=mRIb4wUI869tRHmZme3uBIW3rVNFCYKt4GkMEF+kzEqExz06Tlz/+x8jkf5OwIp3AU
         XDsGaOOgandJiKvvIPf9tFr6sVgSwgjOGCiQrhZfAqz/Qc+3U0tYy8GNaoazko/S02CK
         LYKR8bu4OpVNAmKWmccEUtIMqfLOPcfgqi44+85fwRv6GddVvwfkGJtKQHk6BIm+ozMs
         1d27Pp9f7daysEQgu9eu43IS+LMHDq9KfcbyhTnukaQFhi1yj6EWuPH4Vkbxmdj8HPvh
         +XsvxzbIQADTPdFM0Qi/XqGFVF3CcWESgaBxwUBAzrRygMeWFhy7JdAeLnszwOJcFYDJ
         dYEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795890037; x=1796494837;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OX/ogoA/Poa1YXYy+DQ2lGJp7WvqKOjJFO4iIIBZCE0=;
        b=dou2DfVNwYMRHdlfZFI/CC4/okPnmAP2WKPy+yO4y15lxhlNIoP+xKgVTVISZj8F67
         uH7v1rRPlv4iq2OUlYqer9cs6pEi2h2bbML6m6M0W48z42oqMvyh/LdkGhpnysZtU++P
         Bu/77ZQfm1KYxvWx6icUZEoTqdQmCvrWwd6X1GvXV+zCYPuUhSLGOflSSgrf1u9c3Kor
         nG9IfC4QSr9SQDgJUvyVXjrwx+Jh2m9jChOPKo7gIMHh1kucmJRkOA00TIGDL/DB8Jzd
         d1uv4+A8gtkQsxhLUYXETj5xyMFM+/ePTIpfjwVTS/tFVwis+8IkIjG+m80LiVFYiHaW
         OLlw==
X-Forwarded-Encrypted: i=1; AL+hErHbRZykr9fe5js/xmTIx+xWDVPVPRIQ3WtdcABw+qBGe/cJt7R359c/Y1Tqq85tcBXeo0z97O2xhOMqojc=@vger.kernel.org
X-Gm-Message-State: APuU4Z926oGfx+1Gkq0cIH/iYj3muPFDCWNaOnbRWL5uZ3gINlWrDdhK
	Z1bbpnfG8ZrZ57UnQNrU8dby7tgnmbf9DqwUcWJdUECxAzDzJEG06YCO
X-Gm-Gg: AZFdTZd9iQucAE3fPzb7H9C0M6k0mZZOXwI4N7fO5SAlUas0+pL5K2lwG4ztrHgVSGE
	DXeV90epsRmBAZB/PoJmKv3eCrFlny22FGYvnNXeKbaKV2O8akGStauexjObprCsjsGQoq5/qjG
	nH6VL8SuM0G611WdEc8ohAeR8XBthh6CtwxWZcnl2dLJcNGFHs+Q46GThlPm1VK19qPE7L3yfDk
	HbLopqdBQG1JZXA0+BqqxOFMqX92erhqd6yWnyUL6c8VxQuBLn37cZYSr4Q1cXus6eDqBfnIktA
	ivY08JBOiNs+dRSmbdwrSyQEDNELb3nmyk0ow6x3n61WF4mtbS6NhF3hN3mLEdLHmeFHO4X2wTJ
	KuIw1HLSrlv+7dJhfIu0HJLctz7BH4mWy+38aM7vNTS0d4fN3pdKNIOLfLjcR0m1+DxldUavhIt
	6UR+QXnwnIyFe8f0ztnCfQ9HMgq/aS08DlDqI0AaQpRlP00DyQxE+TGdGem2yl+5dnIs/+Ut2Xr
	QeucNrzj08o7KSSZe2GisPh8MxdDMY9zUKV4yTZ4K2i1QoCAiCIeKA72rXfsQErw93mDArHlrdU
	xmLEDos4EbZvo1NWBxcRGdYt6k4YmhfpKj27VigP/p8CKrB5nZXefdSsf7k=
X-Received: by 2002:a05:600c:c8c:b0:4b7:6942:39bd with SMTP id 5b1f17b1804b1-4bb88820e06mr571907565e9.26.1795890037134;
        Sat, 28 Nov 2026 10:20:37 -0800 (PST)
Received: from [10.56.169.198] ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853b2437sm1101005055e9.13.2026.11.28.10.20.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 10:20:36 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Date: Sat, 28 Nov 2026 19:19:44 +0100
Subject: [PATCH v2 6/7] drm/vkms: add a multiplier colorop
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261128-colorop-v2-6-6e76c66cf1eb@gmail.com>
References: <20261128-colorop-v2-0-6e76c66cf1eb@gmail.com>
In-Reply-To: <20261128-colorop-v2-0-6e76c66cf1eb@gmail.com>
To: Louis Chauvet <louis.chauvet@bootlin.com>, 
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Melissa Wen <melissa.srw@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Alex Hung <alex.hung@amd.com>, 
 Robert Mader <robert.mader@collabora.com>, 
 Harry Wentland <harry.wentland@amd.com>, Simon Ser <contact@emersion.fr>, 
 Daniel Stone <daniels@collabora.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2

Add a multiplier colorop that scales the channels by an S31.32 gain. The
value is sign-magnitude like the 3x4 matrix, so it goes through
drm_sm2fixp() first.

Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
 drivers/gpu/drm/vkms/vkms_colorop.c  | 17 +++++++++++++++++
 drivers/gpu/drm/vkms/vkms_composer.c | 14 ++++++++++++++
 drivers/gpu/drm/vkms/vkms_composer.h |  1 +
 3 files changed, 32 insertions(+)

diff --git a/drivers/gpu/drm/vkms/vkms_colorop.c b/drivers/gpu/drm/vkms/vkms_colorop.c
index 9ffc6e354206..94f419658073 100644
--- a/drivers/gpu/drm/vkms/vkms_colorop.c
+++ b/drivers/gpu/drm/vkms/vkms_colorop.c
@@ -157,6 +157,23 @@ static int vkms_initialize_color_pipeline(struct drm_plane *plane, struct drm_pr
 
 	drm_colorop_set_next_property(ops[i - 1], ops[i]);
 
+	i++;
+
+	/* 8th op: multiplier */
+	ops[i] = kzalloc_obj(*ops[i]);
+	if (!ops[i]) {
+		drm_err(dev, "KMS: Failed to allocate colorop\n");
+		ret = -ENOMEM;
+		goto cleanup;
+	}
+
+	ret = drm_plane_colorop_mult_init(dev, ops[i], plane, &vkms_colorop_funcs,
+					  DRM_COLOROP_FLAG_ALLOW_BYPASS);
+	if (ret)
+		goto cleanup;
+
+	drm_colorop_set_next_property(ops[i - 1], ops[i]);
+
 	list->name = kasprintf(GFP_KERNEL, "Color Pipeline %d", ops[0]->base.id);
 
 	return 0;
diff --git a/drivers/gpu/drm/vkms/vkms_composer.c b/drivers/gpu/drm/vkms/vkms_composer.c
index 671c16854a49..6aef2a6faf09 100644
--- a/drivers/gpu/drm/vkms/vkms_composer.c
+++ b/drivers/gpu/drm/vkms/vkms_composer.c
@@ -378,6 +378,17 @@ VISIBLE_IF_KUNIT void apply_3dlut_to_pixel(struct pixel_argb_s32 *pixel,
 }
 EXPORT_SYMBOL_IF_KUNIT(apply_3dlut_to_pixel);
 
+VISIBLE_IF_KUNIT void apply_multiplier_to_pixel(struct pixel_argb_s32 *pixel,
+						u64 multiplier)
+{
+	s64 gain = drm_sm2fixp(multiplier);
+
+	pixel->r = drm_fixp2int_round(drm_fixp_mul(drm_int2fixp(pixel->r), gain));
+	pixel->g = drm_fixp2int_round(drm_fixp_mul(drm_int2fixp(pixel->g), gain));
+	pixel->b = drm_fixp2int_round(drm_fixp_mul(drm_int2fixp(pixel->b), gain));
+}
+EXPORT_SYMBOL_IF_KUNIT(apply_multiplier_to_pixel);
+
 
 static void apply_lut(const struct vkms_crtc_state *crtc_state, struct line_buffer *output_buffer)
 {
@@ -502,6 +513,9 @@ static void apply_colorop(struct pixel_argb_s32 *pixel,
 	case DRM_COLOROP_3D_LUT:
 		apply_3d_lut(pixel, state);
 		break;
+	case DRM_COLOROP_MULTIPLIER:
+		apply_multiplier_to_pixel(pixel, state->multiplier);
+		break;
 	case DRM_COLOROP_FIXED_MATRIX:
 		break;
 	default:
diff --git a/drivers/gpu/drm/vkms/vkms_composer.h b/drivers/gpu/drm/vkms/vkms_composer.h
index 28323df662a4..5546ee864504 100644
--- a/drivers/gpu/drm/vkms/vkms_composer.h
+++ b/drivers/gpu/drm/vkms/vkms_composer.h
@@ -26,6 +26,7 @@ u16 apply_lut32_to_channel_value(const struct drm_color_lut32 *lut, u32 lut_size
 				 u16 channel_value, enum lut_channel channel);
 void apply_3dlut_to_pixel(struct pixel_argb_s32 *pixel,
 			  const struct drm_color_lut32 *lut, u32 size);
+void apply_multiplier_to_pixel(struct pixel_argb_s32 *pixel, u64 multiplier);
 void apply_3x4_matrix(struct pixel_argb_s32 *pixel, const struct drm_color_ctm_3x4 *matrix);
 #endif
 

-- 
2.56.1

