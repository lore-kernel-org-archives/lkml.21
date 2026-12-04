Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796371440;
	b=0+NOTfyDPhI5cIuphkuGDrd3tr0mjr6XKwAJbulg7Vi5kbX337V4dejsKe6rfY0Edxg0
	 Mkrv3Z++A7HGted/RpxyHnfAGfxvDwp7OdlIVVHTk4PzM1msVIYmUp8xMghJfxBwWqncu
	 0f9AuYRioRYUM2+zcAU/Vo8JMM7OkCaaWVbdXETosnEbeQCwWv+so65M7ov0WWIWKHxF1
	 Jr3GthVNCJ4okSUE4h6xpz3OBmk/DexR68PuF0/WT2car5HiHO8uEh48lBYjIn/H3b7Ry
	 SwPbJA1sFSvLW8T5+cN8aAKyr2cY/Ckj2nX8NxBS83j0u/B+FWH8i6oHFo3y8CfAYsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796371440;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MblPW6wM9u8bJdhjA6Rk8RHLeibaWtpJMpq8cGDFO3k=;
	b=xUrqEBULM1bjDkGQoo7tjop6yL1SkaA9OhZIM4VlnuV3I2srVCj+jdwCCS/zoScchdds
	 XJjtsQf0YRSPDDbf4V6FKoobfa0Gdij6mnBBDb4kBI5rTZWo+2vL8LX0qjC8fT0wTTp+S
	 xLryRPxa3i/oFH6Wt5hVFQ9iiahcAGCfF1jQXGveLSYIXbyL/AUw8HXOkIKaeteiOLYTn
	 OICQwnE4+2G08qbCzgXIFM45RdoRdT41eq2HtepI80gmx9PsTuPO9ljjqw+tkTrD5+iny
	 NsPhiq+PqOANFTkQiHdZKQXO5ZQsBpX0a6YSD/+UHV4Hw3vREsps+hvMnyoq2zV6vxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t0esA21v;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B2D8606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 08:03:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B2D8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t0esA21v
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so3797835e9.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 00:03:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796371438; x=1796976238; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MblPW6wM9u8bJdhjA6Rk8RHLeibaWtpJMpq8cGDFO3k=;
        b=t0esA21vxdZ3yJ19QeqiUQ9NF5omAXWso0NE8Dal8MTRNlXpqrRe+mpPLFGJIEpr0k
         IG+Pya/dOvCb9niqE3ECyw5pvHwYeQpaybJfp7ubOVUs8X2gEa8Iy8yrB4DDyZ9qeDmo
         qT6d0ONRHzlC/VE5DgU63UKH5k7zslfATsswMX89PCvEoWxF6w2sCAVJH6w55xjAme4l
         JsMPIiMPemO29gKVe4e3+dOFDaByzf0k6ys+zNreHqQU2Au6v1YazBPV+JG1uePa+zbS
         7SN85DMRZaEw5zy2XUNdEX+2y7Oo7t9abAjU6Hb3oSFY5ncNDKXmJS0Ztub53r9/z4q6
         e7Rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796371438; x=1796976238;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MblPW6wM9u8bJdhjA6Rk8RHLeibaWtpJMpq8cGDFO3k=;
        b=KBwQdxe3zFHMYQnOMv3RxTKMqwwDBzpWDEhZ4aX8e9SW42pfFASaEXtplq43UAAuLT
         xwnbENUPNrLr2DVG5iPX7m/0sdV5TIrfhN0ve+rEsrIYN2H+8Z8nK8CisocDJ7WMQOCE
         fbny87k4gLJqSl/AI6wUDXfACr7usAr9c9V1U7plwx6UtrSHmdnh9kPworhPUHeU58tS
         Zp9Cjuio6VhZ7rugvWJ+YzGtGsdAhCaSXGxpH7n9CFq1NEX5VTO6dvkShZ1eI1jCEJap
         cBk4K2oJCTxeR2GW+qKF/3ArDt9jJ8N7aPoTU41fddVGRr1tPCed1PvP5kidQhv9qQNu
         yBzA==
X-Forwarded-Encrypted: i=1; AL+hErGapTiKWqtda4NxnVPRaP1sPRT3IgdAsdc5rE6AQm+1zzqVj41FxCrk5i1EUeUMEsjAZVt9RzUGXRl2dEk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8gVfzS47UDVzL6TiBkZ7qVoweI19u93+1SwO9xRtCigSA2VY6e
	nFuZ4HNzlFzETRFZyAiNS7jEM90UVkcnIztKSqp1RUfp4cBhHpSuQf/e
X-Gm-Gg: AZFdTZf5iJW2XBNds7kjxlIGHQ1Y2bEJxP3AynxE1+1pnzx6LJ+ETovJutDbv8uyNk3
	g0x6mq21KmqFb8vC6mclYNrIH0qkqPLQ1+OGujrZCxTwAHjXpna6KYRnO/5aDF4jDn1zizhhJUF
	JQJqB8xkknu2cyXME8Bc/NIN9U5ULCN/l6CDvEFiLU2G1/NAvszYNX1k0Mo4mXUoVfHZW2tbujV
	Aus53/pqdmsbuhz1SiOnO64FsxWno6mnKrttGpBSzewssiN0GZXWIyzllpMutFAmsJ+N5MvC3ed
	Owxzca7f5PKDb2O63qhtPbIt7B3IRK4t+cXEwe3QEbVsr0zpu+cRyln1hRC+l7WdTKDpfPikB1M
	p9XVM5KhrnLIvdLMTuvruSk8iC/7fGNklFfUMawxD3cbGQ6wxPTg+2faACthNKh2Pj+5OLoyx5f
	fXWVyzDieU/nWzkZV+64kFWD9FKOlhQ0g6IWxR840kBr6W7MmpI1rKtDDh7UyyMYTvtDPyzWt01
	+X91V+sJsGNHGvpgXXWvzj4Mrh/goVFfgr6Wly3QMXU5Nc72onDrk8ucw/Uc+Nhjg/+OrXFRwO+
	NexwGhmb925nCCindSYh/1LOExQUsr9FQm/x44UgvL22M5caP3Gx
X-Received: by 2002:a05:600c:4595:b0:4bb:6c71:b268 with SMTP id 5b1f17b1804b1-4bbeb8ce499mr19158105e9.6.1796371438253;
        Fri, 04 Dec 2026 00:03:58 -0800 (PST)
Received: from ArchOarora ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8b54sm3407139f8f.17.2026.12.04.00.03.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:03:57 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: Louis Chauvet <louis.chauvet@bootlin.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Cc: Haneen Mohammed <hamohammed.sa@gmail.com>,
	Melissa Wen <melissa.srw@gmail.com>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] drm/vkms: use the block height for the vertical stride
Date: Fri,  4 Dec 2026 09:03:50 +0100
Message-ID: <20261204080350.13217-1-oaroraetimis@gmail.com>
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

The vertical step is the block pitch, i.e. pitch times the block
height, not the block width. R1/R2/R4 have a block height of 1 and a
block width of 8/4/2, so a vertical read walked 8/4/2 rows per pixel
and read past the buffer.

Fixes: b52fd27356af ("drm/vkms: Introduce pixel_read_direction enum")
Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
 drivers/gpu/drm/vkms/vkms_formats.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/vkms/vkms_formats.c b/drivers/gpu/drm/vkms/vkms_formats.c
index 7f1f29b589e8..6f3ade34fad4 100644
--- a/drivers/gpu/drm/vkms/vkms_formats.c
+++ b/drivers/gpu/drm/vkms/vkms_formats.c
@@ -103,11 +103,11 @@ static int get_block_step_bytes(struct drm_framebuffer *fb, enum pixel_read_dire
 	case READ_RIGHT_TO_LEFT:
 		return -fb->format->char_per_block[plane_index];
 	case READ_TOP_TO_BOTTOM:
-		return (int)fb->pitches[plane_index] * drm_format_info_block_width(fb->format,
-										   plane_index);
-	case READ_BOTTOM_TO_TOP:
-		return -(int)fb->pitches[plane_index] * drm_format_info_block_width(fb->format,
+		return (int)fb->pitches[plane_index] * drm_format_info_block_height(fb->format,
 										    plane_index);
+	case READ_BOTTOM_TO_TOP:
+		return -(int)fb->pitches[plane_index] * drm_format_info_block_height(fb->format,
+										     plane_index);
 	}
 
 	return 0;
-- 
2.56.1

