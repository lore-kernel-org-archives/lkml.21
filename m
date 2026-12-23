Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798059159;
	b=gy+JXNjNC6D9rsGzf+j8/aRRKYGyH2nVHf8syiI7nFYStxGiGe96bUnJiaFrjWv5CMML
	 FO2jWUEgVRdwkhURLC2sYT8O7MX/n9NZpp7+ydDNC38TYsCYuRhTPAsRTPbTxtSqcqflR
	 A9nxY5EQkRR4Jl2ohpmxCWJn9X+pXvFDgTqssuiCp8ppZ8y/NU1dHYpIPt4RNnRermD2w
	 SG8BnIWN/N5yORg9OF0kjP2OyvRyAwcR/FFwW5UzVe9vUDe9qVzYbhUmapYQOsm7Q+Ytd
	 ko5AGzNZmRbvsHW0E1+hgb0Q85krKllrIhDbH5WTtbhaTtvMVM3dGXGwp0XfQGEVbqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798059159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4OmYNwUV3uSAuD0wDpDhF12hsv2yoVBE6Ay585c/Vik=;
	b=YLmQ+gGMpndzf2y2t3ZgLStX+mthZR+FTfVhJpavwGZu8SRb+IdBuCtXWDALyVxPac2k
	 UEkQsuT+BidSV9ipSD5UgMyjF18HuMvQPlrf5lLJ41ckgUtZraLu4H5RAr47If5KlEx5s
	 8/Sqaa5CnGy9v/y4pwa39wryzLfcqned4ADx1Scgq5rTFKTQFX45hDGeLwdfjYAhOpU+q
	 YHVYkRdqRdpd4j6Y6eHuDf8CoIblMuO7nlJMPmW80u6Tfu+2eGmeuFQ8hxdF3J11/VJuJ
	 RV8PfuD7LyC3KwaS3qsrh3wHXUtPxkAfUpdT3YOAmiQXMcWzXxzl+zAszyzmn/k9x9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bqhls8EE;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8670D606A33A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 20:52:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8670D606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bqhls8EE
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4f14f9d6c29so36178f8f.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:52:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798059158; x=1798663958; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4OmYNwUV3uSAuD0wDpDhF12hsv2yoVBE6Ay585c/Vik=;
        b=bqhls8EEJmRhi9F4wsc3TTmziGB2TonIAr5sWuUE6vhraATO7OV9eZvGdnfQEdlAkS
         3hH+t9D7JGuCn0AibuSWb/QAs2snaVM0Idm+VILFHEK8t3YRzxLrwQ+xnobRkNowKGT2
         yUhD+qDPjCRUip0RTc5yOMZdomtBsBpmvWG0Pq/BW7DY6cj0WdpJ9CZ9Dh38JOUxHoh+
         2fsD1bO7Q35sI9hoLEEreEczXQlT8/RkohISxou/IZIeeU5IOkn7lF++J8QR2c12rJNH
         3webIS5s7Q6/LyWD+nCwHzDVFkI8J5kOgEJWYtlEXxCQWurAyXqUeRqVY4bZUfKOd+Xr
         AXPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798059158; x=1798663958;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4OmYNwUV3uSAuD0wDpDhF12hsv2yoVBE6Ay585c/Vik=;
        b=lBJ3OjRWFEt4TeYHZtZfhwuIaptHMjCbn67bPNeehZyQFdnwyy6xZMAa43tBTOyrTr
         UpqZ1wJQu/r1g5dzcKTB41BQV2d1QkHupibVNOZil5L8m2uNuqh5jLck1Lf9hA8OFrFc
         C/37Tmm69B7lRNy4LZUsC61+rBoTwNoYCmVheLpYVy2tXpouZ9rxtVtbLF8D+/hhpY/E
         +xl7mVNtZDNWdN1D0BeNKn9R2k0BfQl3xfCWwaM+WNKqDrQSrQ3WLlqX5L3lyrh6dEeW
         ynhQ2YUoS/jZSQJLn5GsBX+N1LcQa6KHHWpwti4ViSjiokMo7IQNCHbkTLXSaplVmmgv
         QgGQ==
X-Forwarded-Encrypted: i=1; AL+hErG6DwXXoAhewC9LD1ACBWp/gxvT6eChvoLFrsCrWEzL3lismYB14PLNv8uWQjLFjUtabfMiF2NNYkcenYg=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9c9UNuC8EzZH7eDQple8FnK8yJ6Q16grWOdqPOl3NauTW11NV
	cimJ16FOk2eSeJ2R8JoJ1alfYdpZQQbAiGvraAgLtgbRTW9NsTb8xvPF
X-Gm-Gg: AZFdTZfgSQEEA9h05oRduwwaJRrCQz6gTegRMPoADXFdmsy5+WWUPaWsTigU7YjXLgu
	xH7LlYRZwJUOMT8B3KepyrBVM9F7LQNlc0CB8vBz/jfjlQrOhv7uRoMRdGWP7dvYRh3XN5IxCIk
	H4KsOUzoU6ZEvPeoEqRW46yre2lO1heZlCRfqIKw+rr2laI/Jo5sUd1fcmnJqQJrAwRtLjvEdad
	1/XWecFtaQJc65VA6hGMom7XHLjByCRgk/17kYmoUP8DoiSX4lIFRcSS2MyM6Et2RjuSANbWr+g
	5BtS5IgRzk3bj6/+X4hAj2kukHL45jFHSX3n272zGeebsw33qTVzfZmwvHUrMUb8dXGnPib/IVq
	IAr5W7Ssw8amK0lkFDvFSwtgY0UE/AAXnzYxpnSRusc90SUhe+CggWPV3px+xWUns6HBhowjAlV
	siP8q05CbMZWdNWi++yMSPuBZnSWSAtmdChlB8SfALatkcFTx5NdIoveRQJPaE9u42bHimLDt7O
	4fFdcFfJkqSOSEJCSzZVIR/My1sGua6IXwGY4k3CWmi40cRPOGpipqWWgTZr+cjB/aU+/FzF/aX
	miX3pPlxbo5Zr+jlrcb0D46qXpSvzTnELDjz/36/1TReaYTzvvZbvnaoBNGWyNC35jRwuYD/
X-Received: by 2002:a05:600c:c83:b0:4bd:b4af:d1ff with SMTP id 5b1f17b1804b1-4bdcf80d0d7mr122935755e9.0.1798059157816;
        Wed, 23 Dec 2026 12:52:37 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef44748f1dsm30726620f8f.21.2026.12.23.12.52.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 12:52:37 -0800 (PST)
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
	Angelo Compagnucci <angelo.compagnucci@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/3] drm/ili9486: Don't widen small pixel writes
Date: Wed, 23 Dec 2026 21:52:31 +0100
Message-ID: <20261223205233.1381910-2-angelo.compagnucci@gmail.com>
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

The Waveshare displays need 16 bits for each configuration byte, so
waveshare_command() widens the data of up to 32 bytes. It does this for
the pixel data too. When an update has 16 pixels or less, the display
gets twice as many bytes, with wrong colors.

Never widen the data of MIPI_DCS_WRITE_MEMORY_START.

Fixes: cdb702a65558 ("drm/tiny: add support for tft displays based on ilitek,ili9486")
Cc: stable@vger.kernel.org
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 drivers/gpu/drm/tiny/ili9486.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/tiny/ili9486.c b/drivers/gpu/drm/tiny/ili9486.c
index 755aac1f749bb..7167f164c32a5 100644
--- a/drivers/gpu/drm/tiny/ili9486.c
+++ b/drivers/gpu/drm/tiny/ili9486.c
@@ -84,7 +84,7 @@ static int waveshare_command(struct mipi_dbi *mipi, u8 *cmd, u8 *par,
 		goto free;
 
 	/* 8-bit configuration data, not 16-bit pixel data */
-	if (num <= 32) {
+	if (*cmd != MIPI_DCS_WRITE_MEMORY_START && num <= 32) {
 		for (i = 0; i < num; i++)
 			buf[i] = cpu_to_be16(par[i]);
 		num *= 2;
-- 
2.53.0

