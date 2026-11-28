Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795890005;
	b=T/YGq0w+RCqpG1zfPM23GIy8xVV5b2YFKSqWdYTCeu82Lm2PVwKC486r1ElcGbfC34jw
	 aGaS50sFeq9F/b1ZWzF7gqYt7W3AahNZ1bU7uv1PZgBg6RxLQ0kIe8LzhySfpioNIdEvN
	 OchhvtXwALV3YE1jB8zt7AZTcwaWOsyYaZ8dbyIZkqQWi10ErcC4X8LJL9Wx05ksErrFq
	 nmkIR4YHK0OA/9kca33RLeED5WRdY8xNCPqjQdjPotGfdTu3oJGmomSNdCI3HZQRhCeLP
	 0ExIQPTmFOki50XWU2wwjfVSr3wroQZpnS8oWx4vmRGjXOsTrW3GTtsJMS0PyK4YfGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795890005;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Sxmf31wuvdFLAP2JCKDxt/MTRVSqatXjBBVxj2QWWU0=;
	b=3fz6yNblVHqmtGP69V18e+IpnPi5vxl0scHQP+JX3/diNTdZ272b8M1xfi11dbmNCK50
	 2yqDzEIMM1uIUwI8LFSAvgKMOlwFIz1W2dLyr5v5Y0cwO9ITEYC4H0TKF4TjaG8IDtXc1
	 vemIw5uMgA4SpM5PuB2Un/wUgf35ErJLngTPgP8ZGwrVahYFGiG8Z0oNQ8cBoya8Q0JzZ
	 I7u2VqvJ4b8g/Lbi3gUy8AtqWpcXsgBY8lh89yls8JNJRdbZR7ZX7B0rEd+X0zdrXhUYV
	 3vQDceV/WSQJc7oKcyZH8xhC2r4VQbB7ZtEhBjwVYDqx/IC2IXUWdwylUFe82viZeZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i5uAhjja;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00D1A606A31C
	for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 18:20:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00D1A606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i5uAhjja
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a32576da88so5236807f8f.3
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 10:20:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795890003; x=1796494803; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Sxmf31wuvdFLAP2JCKDxt/MTRVSqatXjBBVxj2QWWU0=;
        b=i5uAhjjajFwuLQ6u4OpsNZU6+pITmL013F2RfDzX8eZMoUghHVhY8IRRjEi6vdJnB8
         MkHITaiHrc4vTa882GqitPY11p84a8KQhX4STXZEHCrSwLJCIb0Yw+c7mY0dY7IKqrZ/
         BCNaShmarKn1uVlkdpNHq2J+4+ygUyj7rBBR2AinJ++VaJCP+5kXsqWDVLHpQ0116YJA
         /i/4mD0HB9gzMVouZXHz/zvqb2tLpH2zZSrt27C9+wejlzv2bkZ/zqIOfI8dq1VOPz4+
         Kj/U0T0fpdzqqRvZ7qFd+D3pv2bNagHAht+ZnuBLOfsASMYDlN1Q0mMosfKtHke/P79r
         Rw4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795890003; x=1796494803;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Sxmf31wuvdFLAP2JCKDxt/MTRVSqatXjBBVxj2QWWU0=;
        b=okUIkvESWO9cDDYl6OD3FYCKWxjXUSAKoOk9px8+fOc7HXKMiVJgSsu3zM7h2QM5pN
         osAZWKW63xFy+NrZgrAcEsY36ew0YC4UEoEHF2oRN/dLmj1Srhj6hVD7uPdJOLMiVytF
         6TMp9MEUKhI7v39PBN6wv1ITSa/bUadJd/KgCEJ/tweC9TKhgOqUOcmqv/UPFksyO8sq
         JfygtbREG5VBNl7rdsDM5PKrZArENGnd0Uha1XgqEDt3etHC4Trvwj+1drNNN/Xp0SaC
         cvUafnyZayeic6BbTrnADhu7nwUX93odxBhAQir0RjLzva8QYnTYah42BXrOQagWpYvH
         RTjQ==
X-Forwarded-Encrypted: i=1; AL+hErF8ubc3rbwNWU7VPZwZge6gTo8zJEkySruPj1MPd7JnT4OKvnGg72ZVPT0Pb5H75FQVGjynmZPgL+cMa0Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z/LxFxu7z8sGDoSHhHN4PvKRxdXXjM6L44JjjXS6cE8dbrxemrz
	Yu0X7o8UMDStqDu1+rQbp11SX3lNO2qgxBqcy26jHQVLm4GdiIAeX6fFJhB/+YH+Rygk98qb
X-Gm-Gg: AZFdTZcJ9XaSDqOZFDMHInNRD3M0kDyj440Or01jhMotJOozN0nVWFukm5Yys8MwjKx
	1ODAJDuQmaR/QbQzC55D0Rdc0UnNxFaL/i+EcpryeDuAFU3FidCQygn3dM7flptT7ev96vS885L
	XcRwepAHxuKeL3rgKJ+bCxWAqkoKfOobPpeCozpSKS5gz5yGa/8E5BiBjfnIUFvK9AbZQZjZZ+H
	X6B5xFChE+rSyXrYGPYuuc6tlyGEXLKTyrcuWkFlwOgt853G0Ai8+L05OjSTtKrf5LSoo3BXTej
	tCDw5vdOj0xj9840wh5KkSXePlOCJyjX4KPBq/agIp9ToaHndEnYf3q+XltR6wFHeMCyS2bN0fD
	oaYBjJ56ATL3C31L8rva0nY75jUZoj4l8rC2BD3jQUdG+MkEZNscjlTkzqr/9mZoS/D+nFfoXa9
	A7ZMJxwBH/5wNnIbmQXrRzM1dyrjnnXHeEXLvlx4hWAUL8gVdljWWFnNNJjgCrAol5pxiBUbCWA
	z833FM3nZuSaeVDmUDkruht3WUellwW3ySi9t7DT0goO0/PimHwfEXL/z8E7ctKxd8rn9oQBxV3
	asqNZHGcqRIT9izYVCSXhs+91ytVlP9M03rD+g==
X-Received: by 2002:a05:600c:a08b:b0:4bb:6651:9eda with SMTP id 5b1f17b1804b1-4bb88922ca4mr535707765e9.14.1795890003309;
        Sat, 28 Nov 2026 10:20:03 -0800 (PST)
Received: from [10.56.169.198] ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853b2437sm1101005055e9.13.2026.11.28.10.19.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 10:20:02 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Date: Sat, 28 Nov 2026 19:19:39 +0100
Subject: [PATCH v2 1/7] drm/vkms: add the colorops of a plane that is being
 enabled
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
Message-Id: <20261128-colorop-v2-1-6e76c66cf1eb@gmail.com>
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

drm_atomic_add_affected_planes() walks the plane mask of the old CRTC
state, so a plane that is being enabled is not in that mask and its
colorops are left out of the commit. Its first frame then sees the
pipeline as bypassed, and a YUV plane is composed without the YUV-to-RGB
conversion.

Add them explicitly in vkms_crtc_atomic_check().

Fixes: 589179b18224 ("drm/vkms: Add atomic check and matrix handling for fixed matrix colorop")

Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
 drivers/gpu/drm/vkms/vkms_crtc.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/gpu/drm/vkms/vkms_crtc.c b/drivers/gpu/drm/vkms/vkms_crtc.c
index 019d7bc90cdc..7d18178d5320 100644
--- a/drivers/gpu/drm/vkms/vkms_crtc.c
+++ b/drivers/gpu/drm/vkms/vkms_crtc.c
@@ -129,6 +129,22 @@ static int vkms_crtc_atomic_check(struct drm_crtc *crtc,
 	if (ret < 0)
 		return ret;
 
+	/*
+	 * drm_atomic_add_affected_planes() only walks the plane mask of the
+	 * old CRTC state. A plane that is being enabled is not in that mask,
+	 * so its colorops would be missing from this commit.
+	 */
+	drm_for_each_plane_mask(plane, crtc->dev, crtc_state->plane_mask) {
+		plane_state = drm_atomic_get_new_plane_state(crtc_state->state, plane);
+
+		if (!plane_state || !plane_state->color_pipeline)
+			continue;
+
+		ret = drm_atomic_add_affected_colorops(crtc_state->state, plane);
+		if (ret < 0)
+			return ret;
+	}
+
 	drm_for_each_plane_mask(plane, crtc->dev, crtc_state->plane_mask) {
 		plane_state = drm_atomic_get_new_plane_state(crtc_state->state, plane);
 		WARN_ON(!plane_state);

-- 
2.56.1

