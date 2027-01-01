Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762810;
	b=zRSSN65ZWfNcwI7L6zhIP+7wXaX90v+XRoAhxzyn+ZrHv0TZj1iAD2JFcEmB9SZ5EQNk
	 /iJouBFD9WakmA4xDHm2HLdghO4XnnApnYdn/NCmXDNDV5W3C5DB+AHb194DvCMPlt+mp
	 yzWcKFjUVW6Gtv4qLAlX5nBL7uQoi4MWuFxSLpm1nI33uR7SjMamC4Beyb/8rhEYrhvI9
	 OQZ7hij4JefZUjSSabglcuNo4jSNgLYIv39DrOHBXZYRFbyM+cFZuFaR33PeaoA42ztv9
	 RgM1o0hLNfEbAujXTCSkXjrblnVhvIVgzmTo/6ZIbWGAQJz1Z6GN2dW9x0ISf1LA+Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762810;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=dU14MhbN982dDNIEUxZKdeBIBmjO1L4G6D9d4+AUsZE=;
	b=IB97Srt3RkKcG37GrE2/C83Juz+T7kQGyW3yv4c61XU1Y1sLdVIensNi2q6KlAZOv28d
	 UDUDejmxBvvXLHoVCeLoaV2uYAwSBYhfASQbadcfGH403atTCD7HcKyICIxGnqW/GC3DB
	 c88+q10t6sxSaGCiez7UqkC9Uvv31YfigUd3sCX7INSTrpL116Mx57Ia8UhXVBBi9GjAu
	 oABODHtChCWWYMr3zSmL6jvaGU2kI2+EcuciQCD2toN3I7sOxnUZ+SPSTiBKvT6qRmGCv
	 yDq0dnyVoczbBY9HamQZw/xURWQT3ofWz5vrSewTWxR+s3U2ojG86/7XnGUVLKVcWug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UsZsoaVs;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28DDE606A6B2
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 00:20:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28DDE606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UsZsoaVs
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so43481745e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 16:20:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762808; x=1799367608; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dU14MhbN982dDNIEUxZKdeBIBmjO1L4G6D9d4+AUsZE=;
        b=UsZsoaVsdMIbIwEA6Kcp71MMRnSwalVLnK1HqPIb/NUuL0jdV9V8ruAZpTJgqqp8Lg
         k3aSUcv4WeEEeQF1eS/HlFxhVDNRcyZs5BFNgh73fmroU5s0MRG9ciVqRi61Isu4OJmF
         u7Dz8frKFLBEQjMNg7rjNHtDK73OuIgHlmG2xLu8+/oexjHDETgLnOFe1M8nDjJ+fAeY
         9Z9CxPf00vmNj+I4KJ3e1UPf3qBM7JXKpczs/Wmk1Sm+eIBuOSQwVIkalPzOJqt4vcEI
         1tKen71ypADoAApxdgobYFO+wTXo0YYVMFEuxLspUw2BHEU8qR8MPrNgz15x71nJvCtN
         tpVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762808; x=1799367608;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dU14MhbN982dDNIEUxZKdeBIBmjO1L4G6D9d4+AUsZE=;
        b=UD5n909l1vnDK+FOuIUhbCGUayfQoosdqSSU15oycDNXChCUg4HPyEkNi9UHp9b7T7
         0NHisSRe78s+dNpqVjsKjVHGDr3nmDKP8b9OuHPymeRbB3Nl2178RZ0exPHgjw/spw4o
         gEKiZVbe6F5bypkWGEPu92c/O0JoQZm2JgScU4OPKW0ndbpeTKC+Wwny0j4NUK3Vq7Dl
         YFnKuhQIwG7IYmpNcnD2FFUj6Nt/Lm7h3LNmG75WluRrT0K2iYRjJ/7jDxStEQgysmNJ
         V9KsGZ8ZtyRzdB4zqCXkxylzOhhS1mcCvE3MWhaucWKJirPMc/K5FDvkrJHsHwsrVMcn
         7lQQ==
X-Forwarded-Encrypted: i=1; AL+hErGUJZuqMcxd/VwGq4ZiTuJm4qZO7LjypKoxxVAmjD9ShyQwdjWK+OR7wWf00Zf3DpCwkUQqfvobBdHP3iA=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+I5NkKCJPAiYEDpG0DcHrrhOH7th+ypq4cY9ux0KrJtGZ0VzZ
	0ceinJSgYibBagD5e7t1ife55UeYOENdSZMk8f+NfR23e5OCAGMX77Hy
X-Gm-Gg: AZFdTZehxFju4+DoZ+qyFICypH6vmXba/GXEgsIeCp9FQ5Dm8BgrvpvN1a2349U3GB3
	fJtKs9aBVXvwSpa6DerHEmxiiPXroPhbbL8W20IMajWsCqGmJRIcQhC+RY9UwI0JJAJemkngH7Y
	uVDdz73w/2MTb6xbVNDrcY58QncOoPBRxU5CefMeM/lKDaH8YO5OTyyOcM9RCBKg3dYE1XuhrVk
	MxIVKPTcUmnOgCtMmIon2YT7qO/A0XIpCmwmS0AGkvNegMp2i6jebUpyyFQD9vSQtvwg9sXxDl8
	qBqA70YFWoT/lmy4owk/r7XUQEXsVQGsDafrkOOLylwac5567KvlmbQuDlX2oNW1d2vtbwzOzsx
	juW3X6hqx1YFBkj49C/VL3zG7CssVm7hSm5E0lGzsXr5alwPH2AgTgz1lixrNn8QtnTX0t+cyNc
	h93Oj2HqIdltM8+pZgC3O0mWU05I2sxvkepxK8gwOtG4sgGig+roP9PHvRfL6qqly+xbMv0xgfO
	aRL9DUCTDhuNGYyLzDneraJpTDdAPMcPEmegWRakVNQl2V/vvjSfNf7Uq7QE5uoPcnAJfjrgmVw
	jhTkQ/8RppCxQvH8bI4m8u3PPhvU8q4lm9tG+cm34Jtf/uULOi3h2U43tA==
X-Received: by 2002:a05:600c:8519:b0:4bd:bca1:ff60 with SMTP id 5b1f17b1804b1-4bdcf8ba224mr461579555e9.30.1798762808438;
        Thu, 31 Dec 2026 16:20:08 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm994453755e9.5.2026.12.31.16.20.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:20:08 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:20:00 +0300
Subject: [PATCH 3/4] media: verisilicon: Reject HEVC pictures larger than
 the decoded format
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
Content-Transfer-Encoding: 8bit
Message-Id: <20270101-hantro-hevc-tile-bufs-v1-3-d4670d050f40@gmail.com>
References: <20270101-hantro-hevc-tile-bufs-v1-0-d4670d050f40@gmail.com>
In-Reply-To: <20270101-hantro-hevc-tile-bufs-v1-0-d4670d050f40@gmail.com>
To: Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Arun Iyengar <aiyengar1990@gmail.com>, linux-media@vger.kernel.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762803; l=1691;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=NP0XMiqOY4Qlop9mIfPGk3IhahYeo38bvQh+KZAV4+A=;
 b=54BpMJlqW1PF+oPEBG+oYJMogO1+ZqaZMGSonBy3auAbbXxnRIqjA3zBgSl9BQIsPPnW0FFfw
 zkxZWAqUFU2BnmWVZGs5s331/StdGkQC0v0iWVpBqA+3cZeX9fYpnbU
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

hantro_hevc_validate_sps() only checks the SPS picture size when the
CAPTURE format is NV12_4L4. For the other formats, NV15_4L4 and the
post-processed NV12 and P010, the picture size is not checked at all,
while the decoder writes the picture and its motion vectors at offsets
computed from the decoded (reference) format. When the post-processor
is used, that buffer is the post-processor's auxiliary buffer, which is
also sized from the decoded format.

Reject an SPS whose picture is wider or taller than the decoded format,
whatever the CAPTURE format is. For NV12_4L4 the existing checks already
imply this.

Fixes: 0d2517b3765a ("media: hantro: Support NV12 on the G2 core")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
 drivers/media/platform/verisilicon/hantro_hevc.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/media/platform/verisilicon/hantro_hevc.c b/drivers/media/platform/verisilicon/hantro_hevc.c
index 83aece426d..a3d161ae93 100644
--- a/drivers/media/platform/verisilicon/hantro_hevc.c
+++ b/drivers/media/platform/verisilicon/hantro_hevc.c
@@ -147,6 +147,15 @@ static int hantro_hevc_validate_sps(struct hantro_ctx *ctx, const struct v4l2_ct
 			return -EINVAL;
 	}
 
+	/*
+	 * The decoder writes the picture into a buffer laid out for the
+	 * decoded format, also when the post-processor is used, so the
+	 * picture has to fit in that format.
+	 */
+	if (sps->pic_width_in_luma_samples > ctx->ref_fmt.width ||
+	    sps->pic_height_in_luma_samples > ctx->ref_fmt.height)
+		return -EINVAL;
+
 	return 0;
 }
 

-- 
2.98.0

