Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796634334;
	b=2W1MdIbC6TD5cSq1sMrBK3onhMxYMo/916hia/DgOUOvyKKf6EIa+cf+Uduu0bwb4GT2
	 JWCtrqjKg0zrTvRg6OJOwe9UnoxWHNgWEI74IHUQq5WerWHKjSsCDeYkD2QK1d0mqkKG/
	 Q7W02dmZ2Du7h2rztL5EklGsAzHwAWMrirZUx0yOKHfO2l/QdGrwVkC2J6r1haVKobJXr
	 H94EFgUeeFO3D0sVdoD470WZlvtE9JLJ5JWbdyg+uZiBxz1Wy8/kmFrkIzLD9iWIxXary
	 k70k3+paY21sRLxXs+Q+NF5aiEljMT8w3Irt69P8Owh4k0M91Iu5BvrfBUWrD0SyHNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634334;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4Fx5J4HD8YUEbrMFb/5aaMo0be9kn9sHkRZuAig3rvA=;
	b=bVi/WaDCTEDvMHbSDcggxteSMDeZQK7Humvr8jTAd6juxMAEdoiPrsu/wVm7xuVXsvbC
	 sTjsj/B0Xf0zT8/2/kGFbKEA3cgfAz8BzHqOPsi/m0ROEQM472t2KZkmKG/BFWGu/HlA3
	 27FTdxahkvb4ni6qxkIaeafVngEnGbVBrS/odk1XdifcTYSyWC6Donb/kZO73+beSjIT8
	 aYxcowVbIFoqJ8BZf8MKe+VrhdQ4YZWAbV8SWH/u/cooPA6aFHE4YuSNULt7eqB3u45SY
	 uUKrm+c9qiqTQXlqOCe2ZwHcLUnwAqmeCiiJfj3TgpW8eD3V9O+LywnXPdQEjMvUzhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gsOelp4o;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFB59606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 09:05:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFB59606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gsOelp4o
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-492690dd5daso2227346f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 01:05:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796634332; x=1797239132; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4Fx5J4HD8YUEbrMFb/5aaMo0be9kn9sHkRZuAig3rvA=;
        b=gsOelp4oKwg1MxBy9WpXGBj6OadFaA7W/yQjQubbYASJtJf0Rapj4O1gJ1TIjNTnF+
         H+sqd/CcwuilipJzKWBZbl4gruYwFTWhDe9UkQnuAva/+a4QftJaw8w/EAA5t6b0q4n9
         za526/RnBWYk0+AZFzGQ+KHoNTYuh0GMcFA2l2/A90qeXZfqqUi58ZurCjTZcB0/qpw4
         lq7YcDIX9CBNa0cYKEPXdVx5YEYOIL+51DvBa7XPqVrd6A2mQqfA1Y7VMIPHstq4tr9H
         ohENA7jy97BgMlCYW6CHBXn+jmYIFxYCs5iEvFGVH9SlarV7HLqBIJYVSogu83N7cjVl
         eDPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796634332; x=1797239132;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4Fx5J4HD8YUEbrMFb/5aaMo0be9kn9sHkRZuAig3rvA=;
        b=f2IfPhmpgAsH2eBzNTLoCt92RJCvU9pPG6i2mxGebu4KNesFFBbKm5k+0O9KVWxrEL
         sOdWSaa5EYoDNz7ku/pA6xWoYSnq3XwzXSy+tCcs4JKi+n/UtsS3/nwFXv60hMPZQAIn
         lFpkE/5yTFedYxNOcFNaiSXMDb7E/Z6tMw16uNF7y4cVB2ij1gam+iVV72luEAKpYm2O
         UbZBGV9KHXcd23gmnW3HBboSp2W2vu9dV3c9TOgD8hTJ/xUUA9r75IIq+CUi6ey9gvr9
         jsq8OOS4xIB1NlNF6i2DXvVZeCLsUwPFdqUEqhNaWqQg1h/JMpp6BV92nUVrJnVbiP/i
         Svnw==
X-Forwarded-Encrypted: i=1; AL+hErFoGjbgCHKA0IT53jRnR3nRq/e+oRT9yjY/o33EdCDttMFi5InSJECgibA6w5LkjhLlPwNw6rUKeB6hT9M=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZ+AtS9CnnUMsVFDX5BQoFeMUJe/14UpKmXPn1iTrE5sjQPWop
	YsXw4PBpZ8lQ4dFENaqoTylZ0sRqDrihBhEunENyZEYCAEJhZ0LubeR9C6dm9bSxO4HiaQ==
X-Gm-Gg: AZFdTZeFZnOX4xNkPwzmkaF5AywOxrBfcgSfwfeRLBEQigIoKZi1Pl35npJ5/PjQA0N
	xVpLIGAs/bMtPHJR9sZPlXtproK3LyE/aUgfk/hIElePpqm+BJ2ugUxGXT+fMeFAjsqKMa8OZ8Q
	k3fUSBDEUgp6GKwUo6h42xtMthWXNOBk29Qn/0sPweR4Z/lMw523BXZlampKK0y0Lv66y7SzOmF
	PFjVagaIb5Tpq1FWs4mPuBarFJ/XlwFEm8g5ZUSFsrF+FgIveHkUuOMoIgwGdn/U6rQh5JpDekg
	TL2YUo+NuZd4ucWh348Fvzs7ZieH8U8bzrETQAVizblfgnWSRu9zWJyBXY9jcHmzrsu60pYZ/ge
	T9fzrzWLfTD+s4Z2Vv/XcC8vMXn2R8Jjfq7fsc6Xs2d4ZecQQTV7DoheP3Q8cn2W4IYq2F3FG+2
	b9KwB7uNZce1ttQe6P01EtOBbJsv5ohL8TRXmmfYYzGtOXd5Cwx0TUyMoYKvqKNm3Kp4ULDhGMG
	t29PvnMyBKYTvrwv087ieT49+z1DqgIxwr96FXxNJ4Xj+5Tj+bVm04vUIGAIEgQ9La/9Wkamt0P
	wYsZayeYFvkJb2BYWD2QfsPpO2uZ420=
X-Received: by 2002:a05:6000:d1:b0:4ad:d65:ab13 with SMTP id ffacd0b85a97d-4d1ecced5ccmr14786386f8f.51.1796634332141;
        Mon, 07 Dec 2026 01:05:32 -0800 (PST)
Received: from ArchOarora ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e0b0c9bsm23367053f8f.3.2026.12.07.01.05.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:05:31 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: Louis Chauvet <louis.chauvet@bootlin.com>,
	Haneen Mohammed <hamohammed.sa@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Melissa Wen <melissa.srw@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	=?UTF-8?q?Ma=C3=ADra=20Canal?= <mairacanal@riseup.net>,
	=?UTF-8?q?Jos=C3=A9=20Exp=C3=B3sito?= <jose.exposito89@gmail.com>
Cc: dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] drm/vkms: widen the packed pixel offset to size_t
Date: Mon,  7 Dec 2026 10:05:21 +0100
Message-ID: <20261207090522.12675-1-oaroraetimis@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207084914.8120-1-oaroraetimis@gmail.com>
References: <20261207084914.8120-1-oaroraetimis@gmail.com>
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

block_y * block_pitch can exceed INT_MAX and make the offset negative,
which reads in front of the buffer. Use size_t for the block pitch and
the offset.

Fixes: d6dc39e49567 ("drm/vkms: Update pixels accessor to support packed and multi-plane formats.")
Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
v2: drop the redundant casts.

 drivers/gpu/drm/vkms/vkms_formats.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/vkms/vkms_formats.c b/drivers/gpu/drm/vkms/vkms_formats.c
index 6f3ade34fad4..5a1b7c6100a7 100644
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
@@ -45,8 +45,8 @@ static void packed_pixels_offset(const struct vkms_frame_info *frame_info, int x
 
 	int block_x = x / drm_format_info_block_width(format, plane_index);
 	int block_y = y / drm_format_info_block_height(format, plane_index);
-	int block_pitch = fb->pitches[plane_index] * drm_format_info_block_height(format,
-										  plane_index);
+	size_t block_pitch = (size_t)fb->pitches[plane_index] *
+			     drm_format_info_block_height(format, plane_index);
 	*rem_x = x % drm_format_info_block_width(format, plane_index);
 	*rem_y = y % drm_format_info_block_height(format, plane_index);
 	*offset = fb->offsets[plane_index] +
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

