Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633363;
	b=N8UMII1il0YH6uib20UBu883lZ/KZwg+FBLJoKdDnHo5tD9+cNGQSwDlf66llRI73hXn
	 8LY2Rtpgw1LRcBxycg9FrbqqRANKxKjpqd5TyYXbyhcPqPGLfP82WN0Je3lahGUyapKBK
	 44NJYKr7LYKHGoOXIfnPeCNd3TFkv9oe3mYTpqnGZ/nU/CKHp77Ghd9egfW7cqTWfBtaz
	 EU/TnkbSV6gzL1BXIUR5DYhiEG31FIv5dP7wuetMXPuN8sooeITOZjMFb52Doxm2L1zXE
	 k2C68/uGhM3jY51naGAJwqg7vOBvITIXNQhrXp6xq+d43Irk++h+8uMLLQJxq4j1bmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633363;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KzdEh0f/M61/92uxYI5maB5Wvg4rctSfzLCy1QUvNDQ=;
	b=4rlMeKOE5UNQgQ0rWFs87GWZjhh+wCy8oxN3+r4rEjGglpjAOven+rHqLmeMJ/pPGevp
	 Kpv+uaLkXlb0YRF3nEy1FcM2vOM2vjPLPJusGH7HSYOw5CZYmaf9q550A7+a5aXuvMkcX
	 sJQq/Z92xD0AkllQ57XB1/VbNoKpW5F09qFpce3VV/18AujdzQOVgsEQ7OXJvXj2Kj17c
	 /uYjZ8+B8/Z6ItbsGiO+TaZiAO/Q+zeRUIXQ7H/gGaHoIuMm+IyoPxrCmEZtHdNLWptGm
	 KYJC2ni/L08W1rCfFNfjbQtNLaH8KhahdwIGFvCplAeASUFuNTjl76Ny993YHth45Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AQZa2WOu;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9682B606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 08:49:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9682B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AQZa2WOu
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so20387295e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 00:49:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796633361; x=1797238161; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KzdEh0f/M61/92uxYI5maB5Wvg4rctSfzLCy1QUvNDQ=;
        b=AQZa2WOuIf/oqMY+6zxIUtsfVOvV27u9gSJ0lN0QMDxDSkkx9u9JrqLPZ+8FWIobRo
         LCIfUoBM8HBP7QafO4oeJ7/vK8xTThusnyadtb1rZ2vat3jZ/QwRGhAEMgwnCg/WIYsr
         inGFGxRd60PkllVR2/Wst7Gtb6u6qNCpLZ42U1xK/6WENjjI1IK3pBli6XB4gHBkRk4m
         lipMMbx3kIX7IBsp7zgOzbPcsS0NTyagLWM7/RfCY3Llk90z2uDwZdrbYhkoPZO2ur5R
         yFSqQxMZGlsmHIWECWwxigTh5auuhBWXgcsC1F2Fgd3AigLJv366RUFvsyLDhXLPvkqz
         uFtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633361; x=1797238161;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KzdEh0f/M61/92uxYI5maB5Wvg4rctSfzLCy1QUvNDQ=;
        b=Yc3fRQXt8pWUSIGEVxHKugBF63YaDdUoyjw426FCoVU3ZPMQ502uCJ2UY1zFdOdOnP
         zqFWfxFePbuaz6giZA90ODzyxxN5BTQ+8X/6raGcd4+Y96mZqQBWo6JqxPbB747k6NiO
         gxRF0p0z2ywYhFR2luodOetkJcrbBttJYdhuw0iPiiuePG+s5jyLXOSydOBPyQoJHHKI
         7oQcIQzcF+KJcUYRNvjTwi5OHx7yXSH2wmp10ipnoZuhbcICSeZx3+U96P27l6wtxEmy
         b2JesBbQti/ogD/aK2RoIrTY0um/vFEdRObulNjvXqgwLm66ynX1HOBKVbX4soTXlK1O
         T2Bw==
X-Forwarded-Encrypted: i=1; AL+hErHXSBAO4Wphb4Mr8rR4eUEUnoqdYwXqaURDqp1do+jygJDktNndLgrfZ6qIwcWrIT5uCV7R9Ka2okmb7FM=@vger.kernel.org
X-Gm-Message-State: APuU4Z96xRiba5HMJNwac87prlmd9wqfi4EOlG1s/z1tRQa6LG291nwI
	/W89GMzYW7ZYRlfxMWSlULKEbK4RyOVqmvuay8UmGICg0As8BD0sYory
X-Gm-Gg: AZFdTZecPEIdQWw8yGwkvDQyI3yqKClkMxZg7mKW+Kb7PyGBKoJn9LsEqmZO7hGjqxu
	Knn1P3lslYrKUxoQdKnyYD+Xo4fAIr2ccfuBX7PquPFc+g6J46H8IXwYRU6y6hGNHbwWcVErTFX
	yld6hiijOkd1HXhLs0Qb2Lt2FLzEVZLrSxeMfPjunuhcoKjKhIFiGU/3aTnB84r9nd/BQ6n+OoB
	XWqVgbu1oX1LdNk/F8/VjbWaehYF3Qj7MSksS9XxXWmzh3dBzNFyXPzGNypTqt/Jd/rkGQ9/DHx
	Ou8+hl4FCS4ptsd4KXEp/qGxbCAkwc80qIRB/Y6PUlgZ6bTlmevM5flaE6OcUSHH9mqSz5pp7eb
	rxDOxs4oVjSmXRnPeufc67GTMYrJmh8bQV/vi9Yrc7t45U4WvwZsiRXh3sPPIb6JJ7hJZAkyGpq
	k4E/OmAov544/BjVNhvT9p95ZviYEmAibwzHWm1vY9BSLiKZZZvPrvXjxvULAjMV13v67dPmzIa
	dYuRqEU9hnb/KSXkxacofHwdOiGUw+p2lc8/pHuozq4EZOpoZ50Xvkg5nl+yy1CYGs/eu1zSmu4
	xm02QiyQKdORWzW6nACai9JUibKBs1w=
X-Received: by 2002:a05:600c:3543:b0:4bb:7033:c938 with SMTP id 5b1f17b1804b1-4bbeb8cdd0cmr211636515e9.14.1796633360800;
        Mon, 07 Dec 2026 00:49:20 -0800 (PST)
Received: from ArchOarora ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2ac245sm247120985e9.13.2026.12.07.00.49.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:49:20 -0800 (PST)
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
Subject: [PATCH] drm/vkms: widen the packed pixel offset to size_t
Date: Mon,  7 Dec 2026 09:49:14 +0100
Message-ID: <20261207084914.8120-1-oaroraetimis@gmail.com>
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

block_y * block_pitch can exceed INT_MAX: the core only rejects a
framebuffer when height * pitch + offset exceeds UINT_MAX. A negative
offset reads in front of the buffer and can leak it through writeback.
Reaching it needs a framebuffer larger than 2 GiB.

Keep the block pitch and the offset in size_t.

Fixes: d6dc39e49567 ("drm/vkms: Update pixels accessor to support packed and multi-plane formats.")
Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
 drivers/gpu/drm/vkms/vkms_formats.c | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/vkms/vkms_formats.c b/drivers/gpu/drm/vkms/vkms_formats.c
index 6f3ade34fad4..72aeed28bb11 100644
--- a/drivers/gpu/drm/vkms/vkms_formats.c
+++ b/drivers/gpu/drm/vkms/vkms_formats.c
@@ -32,7 +32,7 @@
  * With this function, the caller just have to extract the correct pixel from the block.
  */
 static void packed_pixels_offset(const struct vkms_frame_info *frame_info, int x, int y,
-				 int plane_index, int *offset, int *rem_x, int *rem_y)
+				 int plane_index, size_t *offset, int *rem_x, int *rem_y)
 {
 	struct drm_framebuffer *fb = frame_info->fb;
 	const struct drm_format_info *format = frame_info->fb->format;
@@ -45,13 +45,13 @@ static void packed_pixels_offset(const struct vkms_frame_info *frame_info, int x
 
 	int block_x = x / drm_format_info_block_width(format, plane_index);
 	int block_y = y / drm_format_info_block_height(format, plane_index);
-	int block_pitch = fb->pitches[plane_index] * drm_format_info_block_height(format,
-										  plane_index);
+	size_t block_pitch = (size_t)fb->pitches[plane_index] *
+			     drm_format_info_block_height(format, plane_index);
 	*rem_x = x % drm_format_info_block_width(format, plane_index);
 	*rem_y = y % drm_format_info_block_height(format, plane_index);
 	*offset = fb->offsets[plane_index] +
-		  block_y * block_pitch +
-		  block_x * format->char_per_block[plane_index];
+		  (size_t)block_y * block_pitch +
+		  (size_t)block_x * format->char_per_block[plane_index];
 }
 
 /**
@@ -75,7 +75,7 @@ static void packed_pixels_addr(const struct vkms_frame_info *frame_info,
 			       int x, int y, int plane_index, u8 **addr, int *rem_x,
 			       int *rem_y)
 {
-	int offset;
+	size_t offset;
 
 	packed_pixels_offset(frame_info, x, y, plane_index, &offset, rem_x, rem_y);
 	*addr = (u8 *)frame_info->map[0].vaddr + offset;
@@ -128,7 +128,8 @@ static int get_block_step_bytes(struct drm_framebuffer *fb, enum pixel_read_dire
 static void packed_pixels_addr_1x1(const struct vkms_frame_info *frame_info,
 				   int x, int y, int plane_index, u8 **addr)
 {
-	int offset, rem_x, rem_y;
+	size_t offset;
+	int rem_x, rem_y;
 
 	WARN_ONCE(drm_format_info_block_width(frame_info->fb->format,
 					      plane_index) != 1,
-- 
2.56.1

