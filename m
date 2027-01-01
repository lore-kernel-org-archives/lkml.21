Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798763948;
	b=XWCz5/vx6tSYs9Z4ZqYEH0WtgobSRuKoKFSuFl+v+Iy9NadapDxV8ar9k40Bp7q/FS8e
	 I3a8An0hjcbSyC2BmUUfwuMD7HmLseXniKYOWE5COIjgT+tE/g59+7SwMW2pfQOrGKkbJ
	 MSfFILpO+nXziuIY5NMZbEGdfHRz4pjjODVWUowI/Jfa5Fil/Uex7bh1rNj+sy/RKpwNh
	 8gQolczropQlHCGh30r5hCu7MrA/0RAnQSHCPAbgwMOew3UurbTe2XPO48/1J+Ylr0ScO
	 cU6WCJZlfVdorpnKUZISmSP2c3cm3GwJPZemlFN0xGWlsoZoSj9cDbkociFGddTm+fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798763948;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=lq+xqnCa3ddbz3I7Cz1QxA1MubYFvJv/GZ1KCuYrBS4=;
	b=13peZ9FW9bFUoH2bPIcWc5ihTMG0IcJN9aaAPssnmUeTjNaz8veCsJnkJ5qcvT6PTwuz
	 keYGJKynEJSnJrJYIpglGMmtX7+Kbz00bpLbAJGtbb9Xybg4Oi7GjupFTpzX4QBsmO8FV
	 jjEn4XND7DqbCeNEmTgU3U2Chds6Wp5LWmKUgVelP6V8DV5oeGbNJXk+5CqoyToIls7+0
	 VcOc2c28Y+iWkELzor9u0MKOPtZFhovGQ89FCn0CzcEd94nVNkGStoKImRDdqVWv2GQ1E
	 Ntvf0SjJUwi6i1yAUM13SQhMyqQV0kf7PHRtn9XPVPuHRjqXXgYu4oJ1uoMqO+wO3UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JTiqlicm;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D44D2606A683
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 00:39:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D44D2606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JTiqlicm
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so59328975e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 16:39:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798763946; x=1799368746; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lq+xqnCa3ddbz3I7Cz1QxA1MubYFvJv/GZ1KCuYrBS4=;
        b=JTiqlicmbcjKiBTmXQzKQY+DRo8PihYpnWwCxWDrkUAFewLLQK94tLQ76xedR0CdWe
         wLquqkjDGH7ApNiBmJvnGFB0inmxP4eMK3mjS0X9zHRVwrXhYFU1JxsnuljQx5TEXb2y
         X3ziYQ6dVz6ipc6kzub95o17I4wK3iPB8w+yIM1EVztDMGOnX9HFHEtyXld/U6eGIvTt
         fimi9wpaMm0ARUICP9+asyMErdeoIa+D5xSkIsfAgJSgJYPQYHlqgaXl8V+8oJeUJWJE
         cvaEPoajW6RNRZQXaNky9oOnLGBPmbu3l5QXJ90C5J2c5E9RlnAg/fOBGBtgJXjlxpeM
         koWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798763946; x=1799368746;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lq+xqnCa3ddbz3I7Cz1QxA1MubYFvJv/GZ1KCuYrBS4=;
        b=QmNYG1hdTglLvN/bBKENhap5JI3MPB8rlKhOg9xB+4jPYyX2Iq+0pjWrIoHSddQyH/
         cwbq7o81ykiiIQqyFgYBOdcN4b1RKcyd7LAwc9HlCQ3QnI4oAi5RZmxUQ2NbHVaOyKOd
         xBH53EKq9cDJ0DDFCNZdo+jKPpndrlU4YlPgUjxNlfsP9xSuXIpuvBrWSX6azVBsv6A0
         maf+nixoHgsbfOwTN6AJHAdPrzEoffjkuB7BsnOmkT3b27HlQ+lOz4hm0eiJ8jv8TybI
         yO2tor/AJtMIZYTCy/JkpSAhaQZ0O/oPYFwCRxBKGGCf4jY/cWboZOvVr+L9Bk7mUqc+
         T0tA==
X-Forwarded-Encrypted: i=1; AL+hErH117WR950FsqA1TA57vUv5upgPOFFeDQ4UM/3vQSkcLZ6lX8O11X1AQDyeMiPXSPgb9/91gqi0rvFwJ7M=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqg9wbyDfKxe+/9/Eda1gTOGxD8Qtby5yQVxdiZeY9DDrtpEYA
	80XqNiue772nyz929+684UXiuwiyk4vzlNYYk3CQnAKnoU0kv3FcLY4O
X-Gm-Gg: AZFdTZf9lvDQ9XObw/hpXNuBsJ91VwTy9Ep6qwpeyhVjleO4//xzvGnH2zhj5/8xfk2
	dUWq2LphaZcXbZDGRVHBoaxRl0iYPwEryryWMYBzsYIMLwdmuELeRRFK92Syglrdtl3/u3KmHfv
	HfS9W8mpZdSucehCKJZBe38cDIt1x9zYBTCktOCCD49fw78F3sBFs8vrjxTBkFGdhbOsNGGHRy3
	pbSU8IjSCgPTfBX4dMLGMum+xeX/DaTDx2AdxY9Hnyp6qJ6fBtssh5+ZCqdeM70hVPpv/J9GsRl
	N/JDz9gcogiM/rjD3oIn7X6clgwkZQ0mN/o7iOuo+yFNZ0Pzc7vgC3AODt9DAgvWxVoQ43xGUGO
	XMOXIOOSbf95n00Qofb6dF9Apqe+M0nHQQ9lHll9u8YATjGamipVDg6KcxukzGvHKKrm9F5sSEG
	fIG/zbbpn8HlZhxVT5BKdYcchczRt4xvD+fRwpJkYiPElgIcWhwXqXsqMZh2wuIMw6TONQIP9ch
	eCaKonFVmOmA8pP2owyusffAcNpJiS3pAHikoxtwsJ9eVugq+mcEza1D9/bcAmpTE3bWEq2uydi
	DDJRF6LB/2ImKG3CQJw96SFt/X8+BvPRh/7xfXH3ZDeZSZs7pMDqDyxkBOZKKohZF6DwqVSHJrB
	Rv24AJLT6hZvTQXtot1NL
X-Received: by 2002:a05:600c:3ba1:b0:4a2:59:f568 with SMTP id 5b1f17b1804b1-4bdcf8c956cmr456407935e9.14.1798763946074;
        Thu, 31 Dec 2026 16:39:06 -0800 (PST)
Received: from archlinux.tail29d403.ts.net ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb734a072sm907823515e9.8.2026.12.31.16.39.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:39:05 -0800 (PST)
From: =?UTF-8?q?Orkun=20Emin=20Sar=C4=B1?= <sariorkunemin@gmail.com>
To: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Benjamin Gaignard <benjamin.gaignard@collabora.com>,
	Philipp Zabel <p.zabel@pengutronix.de>
Cc: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Arun Iyengar <aiyengar1990@gmail.com>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH RESEND 4/4] media: verisilicon: hevc: Check the tile sizes buffer allocation
Date: Fri,  1 Jan 2027 03:39:02 +0300
Message-ID: <20270101-hantro-hevc-tile-bufs-v1-4-310481145de4@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270101-hantro-hevc-tile-bufs-v1-0-d4670d050f40@gmail.com>
References: <20270101-hantro-hevc-tile-bufs-v1-0-d4670d050f40@gmail.com>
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
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798763847; l=1373; i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id; bh=ziV+pa1KYAiTKs5TnGZ7cZj09J0+ZuSFhzLDNMylDFU=; b=oURm1P6MhGRWVi46Gc4230Tr8EwAZy7wVkuh+d4YqL1ZFLzFf2Yuiv+mGeVpStT8HV0RGqzT5 CGioEkEqeFDA/f1bg13KF6mcxicTvXTOtS4ToGcwxg9Znu/8WfyaEoV
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519; pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=
Content-Transfer-Encoding: 8bit

hantro_hevc_dec_init() overwrites the result of the tile_sizes
allocation with the one of the scaling_lists allocation, so a failed
tile_sizes allocation goes unnoticed and leaves tile_sizes.cpu NULL. The
G2 HEVC code then writes the tile sizes through that NULL pointer when
the PPS enables tiles.

Check both allocations.

Fixes: d7fe48e8d99e ("media: verisilicon: hevc: Use alloc/free helpers for auxiliary buffers")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
 drivers/media/platform/verisilicon/hantro_hevc.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/verisilicon/hantro_hevc.c b/drivers/media/platform/verisilicon/hantro_hevc.c
index a3d161ae93..e5bdfbf3e4 100644
--- a/drivers/media/platform/verisilicon/hantro_hevc.c
+++ b/drivers/media/platform/verisilicon/hantro_hevc.c
@@ -224,8 +224,10 @@ int hantro_hevc_dec_init(struct hantro_ctx *ctx)
 	 */
 	size = round_up(MAX_TILE_COLS * MAX_TILE_ROWS * 4 * sizeof(u16) + 16, 16);
 	ret = hantro_allocate_aux_buf(ctx, &hevc_dec->tile_sizes, size);
-	ret = hantro_allocate_aux_buf(ctx, &hevc_dec->scaling_lists, SCALING_LIST_SIZE);
+	if (ret)
+		goto error;
 
+	ret = hantro_allocate_aux_buf(ctx, &hevc_dec->scaling_lists, SCALING_LIST_SIZE);
 	if (ret)
 		goto error;
 

-- 
2.98.0

