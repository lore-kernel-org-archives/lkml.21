Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797605206;
	b=AgzU0QxWKKrk35YNq3DuPQlnWcmyeCneHDNHWLbLrPMC2jXGsvCs6UE+PDW/Wtt0KWG3
	 wlaC4LK+vbzWnRVfhI8apdStDBnzYet/prTNMAqhKriLubj5FZ3Wk+NfnKRuZtlyqZe+z
	 oa+fbESiLLpwIDm9tU9w3LLG/BAd9ZT2xsSeQlsJqlC/TaKfyYAQTLSd9sisz1db14Rtj
	 E8EH9ZKdxM+p3E+meorEGcyGXnlXQVg4Vbte1g0Kcjjf2SywRu7MQNDS2nD0W4Ku4j+Pv
	 849wSGBnptkaLV9XeTjcG/K3K5VlXSAJUH21P5aXpRQiTrMPQYCZ3BY+KqYWs57y3zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605206;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3ChD9PcM9P1yLZywljeGHUlOwhpiX1ohdOdjfWM76kc=;
	b=DuviOQQT6krbd5tejgKYaWIVO8VtkCdc6O3jobhi0LwQeE7BKDzzM2AAyeH2IfTOzpKr
	 gvv7WTaPwLBGX+rHfYr06w8vue90+7bHu67Eqbb6rl23CUVuw5aHaDYhtjFevZUtV1MGY
	 AwNAJtsoSBcd3w8ND9b6kU7qyyQxB7pu+7XlVY648axrjF6QeJhIrcj/AuPCEfWQBTQAo
	 E408A5mai9yxgcmYX+JJJ5YTM8yHJO5JYWpRfg6QMKTxrAOyAZiXiztSjoLbyGlGjzA1w
	 vAp9umz8wmv4+nJGwfW4t2/i/mrXGY8th6xJ2QSvK9sXBNRIUVvcudz1JHgVA/lUwlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OJuIeNio;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=NFeVaFOV;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEDC6606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 14:46:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEDC6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OJuIeNio;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=NFeVaFOV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797605204;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=3ChD9PcM9P1yLZywljeGHUlOwhpiX1ohdOdjfWM76kc=;
	b=OJuIeNiodj3QTp3dsZOSY98liiXI2umOqiTVx8e07LTLtmrlObbfhv8R+yWvvPEG6w5vEL
	q/Lc0dKpdh7mB0zkjt6qVQHnulamZJ25IUH2sLBjcL6kJ+sH4pJ++Ue5IkjoEMmM3TNyli
	i6yZ/AvHFrkylyIasKW7ukW3Mpk7yC8=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-511-kR_nsad5OBm4YtaiLt81dQ-1; Fri, 18 Dec 2026 14:46:43 +0000
X-MC-Unique: kR_nsad5OBm4YtaiLt81dQ-1
X-Mimecast-MFC-AGG-ID: kR_nsad5OBm4YtaiLt81dQ_1797605202
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4ec47f25787so897675f8f.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:46:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797605202; x=1798210002; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3ChD9PcM9P1yLZywljeGHUlOwhpiX1ohdOdjfWM76kc=;
        b=NFeVaFOVm6mWzxZzSKe6erUKjc20708mpGMw1+J0pPpi7IW1eCENnpgrIuLXKj/KK+
         0SI9pd8ltUHx9jSQMY1bs+VraEzxCfFGbUD1ngqVNN8nCVSL/L0xv/jOaPLfSTeDSfZi
         ulVbb/XWYxDCldVs5Ky8hGOxw/DdXLewSDhoA5n0kG0ppq9C2kumw4Wjkv2/2i5hlf+C
         b5s6ekUv80aUbafEqFbl3b74Jkjf0o3bKzBLJ0I5M/GmNpKyMjQNysfJ746Ws7In37YY
         YGS3RuTVE1oDBeW37C+mBqyNAx44xB9YTQqVvEK72SqNFj/NFbFYInx8QiwHl3SVeX+F
         vsGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797605202; x=1798210002;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3ChD9PcM9P1yLZywljeGHUlOwhpiX1ohdOdjfWM76kc=;
        b=pemEB5x8hNHwylLVkfB7gIJda1HS1xHgvqX++ofrTYpYf5mDMdlLQZSe02+oDj7B2T
         A5N/RaX5/6fpAp0oYl7oOkBoDwSydFLHhl6s+82iU0bXYgH4N2AEkA4mybJI714FBHiY
         Av5yG5fTLwHQJGXGRb0I6RLLM8n/FT9ZtwaDk0IQABbVHeq+z7xpsYZaxBxhgWX9ogP7
         wJseaRkpIP/dHBD4b1TvFa2tV3CXSAV+NfbF9XZtgjKLhcWPjkziq+IUHCPOBPrPAUVs
         GSMNxBFA+/YVIkO/bxXIDMZAbTgKiJCmliqgfSwQBz80qeALopJoBkz88sePGf4zySrm
         1V0Q==
X-Gm-Message-State: AB4q+uEOIT/J+x3AuY4M3FCEUoKr3oklS5rShIeK4H2rNKzExfU7jbVS
	cjfXeZ2CM3nJbDt0MZVbVANHdpQN6gSptYgASPcK+wbfY97UinOcaVy0/l2doEtwlhtX4g/+/XN
	M+Sjn8Nmn9oXLi5XsZbSiq5KxGeLo/Fm1VlPR9R1PgDrb2eN328F3NMCjlBLRLwjCSxmwDgYppq
	Zlg3RiAdCyRkiMWnFvZnfGSPSHvxpyINtHcWQ6EhiiP0IAgs1y
X-Gm-Gg: AZFdTZewCJe66oreBwcIMAyPyF2Wp+xulmaPqFRnHioNaLaCz5+HPuXG8JmnPTR+IUb
	4mZGwNRoJ8Qe0lb4tuuR6GWPVoL1eLcafcSzh9fms/lQv1aYe+leO03rxEjJJgYXfTkXcQ+EvK6
	ckgD9ZkLYfuNbxcDh9Mgpj/xEz6fhabCAVSEgLr/jn8icREDYlBCtS//fwkK2AbKsr3+a3E51EM
	/rZ3ZdggSEV3JNvpDSa9n5lLBdEaQblP7O5gmzSNnTPmD0fmv85rYeDWJSRwuNfl2KT4ttWuO+n
	oBllZi6w/ZyFi58s9cndUwqwMiWI1fhXWQSOb7U2O54BnH/wUWygQ3SHh+E6SxUP1f7mXZpu0Se
	WbQAZAD5ZBvnQZQaJ/ODp9QZetjrkSoX5/weNebqvYnTcf1QCNkmoz39jfyS/+XqN5tWJ2SvKml
	iiin+YbcOe
X-Received: by 2002:a05:6000:45c1:b0:4eb:3620:453f with SMTP id ffacd0b85a97d-4ed71e2ea40mr2981025f8f.50.1797605201669;
        Fri, 18 Dec 2026 06:46:41 -0800 (PST)
X-Received: by 2002:a05:6000:45c1:b0:4eb:3620:453f with SMTP id ffacd0b85a97d-4ed71e2ea40mr2980963f8f.50.1797605200950;
        Fri, 18 Dec 2026 06:46:40 -0800 (PST)
Received: from localhost (62-151-111-63.jazzfree.ya.com. [62.151.111.63])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c573sm20365057f8f.22.2026.12.18.06.46.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:46:40 -0800 (PST)
From: Javier Martinez Canillas <javierm@redhat.com>
To: linux-kernel@vger.kernel.org
Cc: Albert Esteve <aesteve@redhat.com>,
	Javier Martinez Canillas <javierm@redhat.com>,
	David Airlie <airlied@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Simona Vetter <simona@ffwll.ch>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	dri-devel@lists.freedesktop.org
Subject: [PATCH] drm/ssd130x: Use DRM_SIMPLE_MODE() macro to set the drm_display_mode
Date: Fri, 18 Dec 2026 15:44:33 +0100
Message-ID: <20261218144632.4102237-1-javierm@redhat.com>
X-Mailer: git-send-email 2.56.1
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

The driver is basically open coding exactly what the macro already does,
so just use that instead. No functional changes.

Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
---

 drivers/gpu/drm/solomon/ssd130x.c | 22 ++++++++++------------
 1 file changed, 10 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/solomon/ssd130x.c b/drivers/gpu/drm/solomon/ssd130x.c
index a6dbefb37b2c..ea800473b275 100644
--- a/drivers/gpu/drm/solomon/ssd130x.c
+++ b/drivers/gpu/drm/solomon/ssd130x.c
@@ -2112,6 +2112,15 @@ static void ssd130x_parse_properties(struct ssd130x_device *ssd130x)
 		ssd130x->dclk_frq = ssd130x->device_info->default_dclk_frq;
 }
 
+static struct drm_display_mode ssd130x_mode(u32 width, u32 height)
+{
+	struct drm_display_mode mode = {
+		DRM_SIMPLE_MODE(width, height, 27, 27),
+	};
+
+	return mode;
+}
+
 static int ssd130x_init_modeset(struct ssd130x_device *ssd130x)
 {
 	enum ssd130x_family_ids family_id = ssd130x->device_info->family_id;
@@ -2135,18 +2144,7 @@ static int ssd130x_init_modeset(struct ssd130x_device *ssd130x)
 		return ret;
 	}
 
-	mode->type = DRM_MODE_TYPE_DRIVER;
-	mode->clock = 1;
-	mode->hdisplay = ssd130x->width;
-	mode->htotal = ssd130x->width;
-	mode->hsync_start = ssd130x->width;
-	mode->hsync_end = ssd130x->width;
-	mode->vdisplay = ssd130x->height;
-	mode->vtotal = ssd130x->height;
-	mode->vsync_start = ssd130x->height;
-	mode->vsync_end = ssd130x->height;
-	mode->width_mm = 27;
-	mode->height_mm = 27;
+	ssd130x->mode = ssd130x_mode(ssd130x->width, ssd130x->height);
 
 	max_width = max_t(unsigned long, mode->hdisplay, DRM_SHADOW_PLANE_MAX_WIDTH);
 	max_height = max_t(unsigned long, mode->vdisplay, DRM_SHADOW_PLANE_MAX_HEIGHT);
-- 
2.56.1

base-commit: a6ac56fcde885c92659d3d5061b3eecb5d284af8
branch: ssd130x-improvements
