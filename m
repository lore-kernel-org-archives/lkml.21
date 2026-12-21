Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868691;
	b=e5BoINMN4OCpvD7SchlaAi3KSbFLlo7en/dq98dGIGrttCUL4OBTUNRgSE2ofLhMyIM8
	 fx3aYo6o7i/bkdbvr2gQDjC2r8CEtGp/EBoeYD7UueoQ9UQwwt5inU5lq2VPgVPSDoNzQ
	 JY307i2Ib6/N+i9oKj3o3vvYFxFbPDzXV+n1qft0QlonqNQVF3GIto7cjyoefqXb+F0QG
	 e6T46szaGQr02cZ7s7OA8m/ghjA+eEB1+SWyp7vzE4ngDFxWh8lybwiaxp2E6XfxR4xfA
	 2qnspfwxRiB/vB2bi3wR/lC9BX8DLR0TGTfrcrt9FfWq/G+hvg/pu0UGVXduww9426Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868691;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pSSZ9kaWztoZJ2pNHm4o0mlJm5woJHTgFDY/3tnHlZ4=;
	b=MPRgGPa0BXVByHfSkZuOAKLoikfvIwL+zD2saXdtX+uZ0xeew4dqZraijf0ruQH5ZsvE
	 ycH2AGBCEpNXQFrsh6UGdTqkVLaIq69SYZ4EVo6vClow5DSjfJJMXFhRCPA7HpyN56wAn
	 +EPLh1Cn2xAQ6MEbnlYENb856D3OIiUWnC+0FDKk/JP60enZmG5Iq5XVmmlKKhELG6QdM
	 PX7jZvV0Pp3llLDCQ4+CdF0aqDVGTBrRZGBdJ3IhYDf3ESQgF3+LZ6yJAZ0lWZopaEMCk
	 OcgeyJI7iNobzyLqyT3VVbX9U1Dz4izDePLFoTP45MGC1V5CHdJ1xA0DaeQneqOj5CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Au3yMLt2;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=soM2llhO;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52CD4606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 15:58:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52CD4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Au3yMLt2;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=soM2llhO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797868687;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=pSSZ9kaWztoZJ2pNHm4o0mlJm5woJHTgFDY/3tnHlZ4=;
	b=Au3yMLt2EnxZoMb0CukopF/JzZb9MdwErHQ+s2rfaMl36J+SXQgy/0pMB3OjHgQqHCLTe3
	pk9ORZlkJtnsAsfaACcSAaer0gY+57wZ2ZNIBr31nHngNe5GvSy0GG25tkfKXa9YTjhan4
	E7CL3KAE5bn2+ASk9yK6Uq7btOQgFS4=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-26-wX1CmM2aOU2nyWyrYH5SVw-1; Mon, 21 Dec 2026 15:58:03 +0000
X-MC-Unique: wX1CmM2aOU2nyWyrYH5SVw-1
X-Mimecast-MFC-AGG-ID: wX1CmM2aOU2nyWyrYH5SVw_1797868676
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bc1a133e70so1887945e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:58:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797868676; x=1798473476; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pSSZ9kaWztoZJ2pNHm4o0mlJm5woJHTgFDY/3tnHlZ4=;
        b=soM2llhOaUjBqI9IdSxAeXxPBdLvQk3GOYkxEvjO4wjHviaAPbajuo3aPaUAM584Yz
         1R7n+jst8W4JZBakYF2+Pe0iOCgAQV/PTN1THm90T5nu5U7RLsMBOIQSYVbG6l+OMiFI
         StfbR4TgzDPmqAG8r8PijVYnvOPKXoFK4mW8pvYDS4vwjAjNBBeSMwRwBchlnMvAU/kF
         3btLM9CjB+e0Uyx4rg0o7qvICJjylLjNABuoBJbCxP6X1eQpYrvLu0U4B0xY1JQHv2qC
         MfqBIWMXSVHWNiagvmg6vuvs5qgQSy5cuhC+mrHeFctEhqDNnHsKrk0vN1iPI5r+lW65
         7ssg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797868676; x=1798473476;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pSSZ9kaWztoZJ2pNHm4o0mlJm5woJHTgFDY/3tnHlZ4=;
        b=mWwj4xDNo16FQYidRQuXDw76dvnSsR3KzJocQzD/8j9MDiqvXpk1m3o3SjLA6+KZmZ
         2WxDaI+3b6ZABY3xYs9Uu42fh62s50H3IhYoVvFryzspUk1FEbt36pwMW0As0bU14FrL
         4yP+suuMtsN95/PALoY+wBHab20n2BcUfM3stm2b4NZI/lCJ4JDCjUxSaPBKlBzAl8F5
         MbRoKtcBRxKPGgz1UINAujbBcKtt5oGIa3Ixwb66TLzS4c102PO0y59lt8YlWBquh2nm
         vm4CbKxB8mBfE8tFO3xrjdeOyAhhfdcl8RdkRkuWGLnvteRVju304NG3JReRiYSYYqVQ
         s+3A==
X-Gm-Message-State: AB4q+uE3NUgs65BVoTn3qk+8m39hW+cHhhbtpzOqSDywFnttFx8OfqCa
	9WpLC1RldhW8YsXvmVz7qYosIC6fBKxGsqLkoDpB4dDxR+mZcPI4ePocWUMaq9vUz9LVB+PQtYj
	bjrdnPt1lThcIQh0oFzNHc/GcVkCxMCSVGJOM7RY5bacu5R/UZvxsDvEYfANbWEeJPqk8XZNWbJ
	QS58wFTupA0bdpgcQkto9kqb7SX5qI3W5+yl+npeRwUaOD9ikG
X-Gm-Gg: AZFdTZejLvWUQFHT8daHJ+ZUve5Silr9FcweVawru6LYrgptXq2zlCb8Dw9LP6t0HSp
	KlU60owr0h50AY6T9R3PZty7SJzl8v0izipRIEsbfCqIY+t9Sy+yVn8BubJAFV8QJvuyXj50v6N
	KehEvQBy/56HydmUxxtG8gY5fJi17hMN+1kB2DioIlcvWcqQKLG1CL+vs4NEfE1qTK8ZDJjO8Ob
	zdw65GhlARza9MTnFEEtYo2s3GGWwcHHVnMc7kes3j/DM3HAfAEjEiPa88VY7RpGxtixwUwfa/+
	kvDqx0IbwR75c3eJJU0gKSlAGhhaIK/TJgq7NRx1BtHQ5VrECAeMl+RkpWojBMIOpDWXwBwf7ML
	oVddYwJ5mK4m2IzCw+x1NFCRSAnzuUTtwRy5735RkMv9M88ywuWPhoYaJobzHjpxdGg1v+3YYRP
	cD1uHxnCB5
X-Received: by 2002:a05:600c:34c8:b0:4bd:ca48:ad9c with SMTP id 5b1f17b1804b1-4bdcce21ac9mr9627395e9.1.1797868676319;
        Mon, 21 Dec 2026 07:57:56 -0800 (PST)
X-Received: by 2002:a05:600c:34c8:b0:4bd:ca48:ad9c with SMTP id 5b1f17b1804b1-4bdcce21ac9mr9626635e9.1.1797868675762;
        Mon, 21 Dec 2026 07:57:55 -0800 (PST)
Received: from localhost (62-151-111-63.jazzfree.ya.com. [62.151.111.63])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d53sm19030132f8f.56.2026.12.21.07.57.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:57:55 -0800 (PST)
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
Subject: [PATCH v2] drm/ssd130x: Use DRM_SIMPLE_MODE() macro to set the drm_display_mode
Date: Mon, 21 Dec 2026 16:57:47 +0100
Message-ID: <20261221155752.2331589-1-javierm@redhat.com>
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

Changes in v2:
- Drop helper function and just use a compound literal assignment (Albert).

 drivers/gpu/drm/solomon/ssd130x.c | 15 +++------------
 1 file changed, 3 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/solomon/ssd130x.c b/drivers/gpu/drm/solomon/ssd130x.c
index a6dbefb37b2c..25f5bf795bca 100644
--- a/drivers/gpu/drm/solomon/ssd130x.c
+++ b/drivers/gpu/drm/solomon/ssd130x.c
@@ -2135,18 +2135,9 @@ static int ssd130x_init_modeset(struct ssd130x_device *ssd130x)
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
+	ssd130x->mode = (struct drm_display_mode) {
+		DRM_SIMPLE_MODE(ssd130x->width, ssd130x->height, 27, 27),
+	};
 
 	max_width = max_t(unsigned long, mode->hdisplay, DRM_SHADOW_PLANE_MAX_WIDTH);
 	max_height = max_t(unsigned long, mode->vdisplay, DRM_SHADOW_PLANE_MAX_HEIGHT);
-- 
2.56.1

base-commit: a6ac56fcde885c92659d3d5061b3eecb5d284af8
branch: ssd130x-improvements
