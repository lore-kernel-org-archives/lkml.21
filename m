Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797036279;
	b=SLdMOSfjrj9VHqzY2myFJVnHwWBQE3cRcZ1DGWGF4FghjemIdcye3ARzXGAD0AEuVu24
	 ek0BpwBHCeW4Y1g1ZcoEu7tqc/hu2GgDg6mdkdaniwD0cJclaEWDz19Y4FELNCpFly2CE
	 LOf1kJ5yYnTJhdL8wAvbhiA0C/ykAen5OA5spC6Q50mbKvU9HXQo0FNkjyh2+YMkUbxp1
	 gDtcXbx8oTk2yTf+3IYUVP5Y2sw+ICYPweeUfgis8NPFmSehu9HIT3u3lnUFdQE7OHipy
	 +mHc9cdQTsetAyh582oqutLDI9/wCULa8r+qTVEuwkvvmpvVjHwWEG0tpG6UwX9KxIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797036279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NmL3AwnmhKbMr87ropxPatdz4Q0Q6izpgx3Ws0UsbGk=;
	b=XfJUqQ7bOQf+MeXG5N5OgR7sAnBanm8LkLPEpohrBdV62u6oah4L7ucY6mwx0ScXgTVj
	 HMc3/GTKRR2h0EMH54jRZaEX8EFcboUROsPu6aa0C51SzxZ2UbGsr3hfPhy/26TFnEdxu
	 VdsALT4iFLgOfB1Z2+jcKzj2pF88Hc50zVsc5WX5SeW+o4sw3kpx5lxH26c/RvLMGqxEA
	 lUUiD75Zl6PFEqEAZ20DbHPhSou3HiQ7kSav/5GrUaa5XmbuiBnAHYAi8e/Y8qjTvWgGg
	 mgfpRYVlwmQLi0vdjFc7lUMLg8DfBl6EKmSpx1+rdQxI3EoxeEMqu7DgcJdV7JuQ1tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SX1IZ1Wu;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 219C8606A331
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 00:44:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 219C8606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SX1IZ1Wu
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-498f5fa5103so887087f8f.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:44:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797036277; x=1797641077; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NmL3AwnmhKbMr87ropxPatdz4Q0Q6izpgx3Ws0UsbGk=;
        b=SX1IZ1WuGeKdJpI+7spgyw0oCmPBXlUDgtqhWgM522RlvvqIPpHrryVUN/TZYoPoh4
         7hVRMb/k2FKV6XL0zPtGdGhNVOsgGnHKqHG2CElpPl7XMfKdmCF2Et407PiDSy3BGRcz
         GDCwmVjCu3s9V86YA099SPmcn7ohFraO0ZVKjIneP8ZEt8tYR+9mChN9hkcdCtKHsPs7
         1ozhIZxsh4NwNawXYsGWjY4bzeEeG6z6tAqzcTc43nfFqDoVr3xQuzjnTcPhM+NtcZFY
         jkce7178Ciqm64nRb0YoKGzaGL8y9c+fK/ehN+ya9r9H182FZXwQfhrixh4v/kScBNIE
         +w7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797036277; x=1797641077;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NmL3AwnmhKbMr87ropxPatdz4Q0Q6izpgx3Ws0UsbGk=;
        b=GCmr8wOvNQZIqalAWdOiQ5ypUMYLXoj7HTR86GvS/AB0nPTiIqgRG3slShUXiPEm2u
         AevQI4qLo6vqxVwvf2eDfKk+Icn6u6NO/w+QLd/LJYBVwO8SWe/mUDzW4KXr0B2RfRQB
         T/ZyxLMDJaF/slsh6/hSabt94eVbMA7PYwHqRV7/2ecej3s3TvEv5dKH+F0JIXhFLrUC
         H90oURkCGqZPZF6+euLw3p2zeBz0sbm2zI9iEbkLRj8l5G7Co1K1+iic3rghYzoMz5Nj
         C3yJ2EwK2kHVbS56DGEAGJfua/4LG/tXfAj8Gq++R5zup6VvsGCgDdnsvldRztWE5Auu
         8wGA==
X-Forwarded-Encrypted: i=1; AL+hErETaKRDU8+qBj6zjdQDOj2D0OVPkgbBSLSDH4QaAHTyjArpIAGq7+1ZA52fsAvu0t4OIel+RDC9/DeFuoU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIHDjassv0BV6GMHuPSuNa9lMemD2VTyMVNH1AXD6IhI42M8r7
	xENSrucKlTcFlE47vzpe8qCxG0RZvoUxxm+HBSMh8PrCMiz5hzBLu34=
X-Gm-Gg: AZFdTZfZnEsopYteEdv1gGckG25o4Dw/gzDNJyZwNlajcAEowYI714S27nH7REnWmkb
	7KL+O/pVPyipDuMZukwF7b7oaMPur0HiaTERV1O5b35kWi7bnfxr7Z6pDrnR2xMv47ZsTCkz8B5
	SYRqHB0SDN2+jx4mS/fS/cxmaqRcr9t48DoH6cRwSLxqj6UdjRJxI+FjsXIThAK/XPYlErIyIYm
	7+hEVBghTTARo5YA5rSyINczaCgkPVZfxVSEFmqb2jwPCHbGiyy1aT3y7Ilnuf5eKj+TVlDhrie
	Sto+Mmj8o96TwUWX1LmY08GT3LpIaW6+nM5AGe2wWnmvvD4qFyvLxGazfOxDNrFMqbhitLLNc9C
	qSTpy9OSDa4sW5q7j1b8bwyKIvtt3E8YHwWTiqSit19RjBPvJ1KQc/y6yruYmtXLj/0Q8ju0J1U
	5ARR9AjS96DMwutsWx/B/DH0F1L1Cf4uIZFW0YFwcHPGLejmUHYMogWgmrGp2vpMsgCvn4DrtLN
	3yael0K/ICHswTQM6lfQ09P8QOnOyJ+9lpyo/BNiC8jm2At0pS1+7dUhpDU/h7ZAh9Atbiypjrf
	XmFjMrFDlSZGv23gc7GyAe5y6sF6yzQ1BiTFg2s1TtMLPwsjVnXZV3XIJAr9UJ9hKNUJHEE=
X-Received: by 2002:a05:6000:1ac9:b0:4e3:4950:313 with SMTP id ffacd0b85a97d-4e349500579mr8722939f8f.31.1797036277450;
        Fri, 11 Dec 2026 16:44:37 -0800 (PST)
Received: from gm-5411 ([193.207.133.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e7ab52sm9159988f8f.28.2026.12.11.16.44.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 16:44:36 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Qii Wang <qii.wang@mediatek.com>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>,
	=?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund+renesas@ragnatech.se>,
	linux-renesas-soc@vger.kernel.org
Subject: [PATCH 1/4] i2c: sh_mobile: clean up DMA before releasing bounce buffer
Date: Sat, 12 Dec 2026 01:44:13 +0100
Message-ID: <20261212004418.25588-2-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261212004418.25588-1-gianfranco.mariotti94@gmail.com>
References: <20261212004418.25588-1-gianfranco.mariotti94@gmail.com>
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

When wait_event_timeout() returns in sh_mobile_xfer() before DMA has
completed (either on timeout or an early ICSR_TACK wakeup),
i2c_put_dma_safe_msg_buf() frees the bounce buffer while it is still
mapped and submitted to the DMA engine. Subsequent DMA activity or
SWIOTLB unmap bounce-back in sh_mobile_i2c_cleanup_dma() then writes
into the already-freed slab object, corrupting the SLUB freelist; if
wait_event_timeout() returned with time_left > 0 on ICSR_TACK, DMA
cleanup was skipped altogether.

Move the pd->dma_direction != DMA_NONE check and
sh_mobile_i2c_cleanup_dma(pd, true) call before
i2c_put_dma_safe_msg_buf() so DMA is terminated and unmapped before the
bounce buffer is released.

Fixes: cebc07d84ad7 ("i2c: sh_mobile: fix leak when using DMA bounce buffer")
Cc: stable@vger.kernel.org
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/i2c/busses/i2c-sh_mobile.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/i2c/busses/i2c-sh_mobile.c b/drivers/i2c/busses/i2c-sh_mobile.c
index 1aefa1bb54ce0..c294a7d1dfec3 100644
--- a/drivers/i2c/busses/i2c-sh_mobile.c
+++ b/drivers/i2c/busses/i2c-sh_mobile.c
@@ -683,15 +683,15 @@ static int sh_mobile_xfer(struct sh_mobile_i2c_data *pd,
 					pd->sr & (ICSR_TACK | SW_DONE),
 					pd->adap.timeout);
 
+			if (pd->dma_direction != DMA_NONE)
+				sh_mobile_i2c_cleanup_dma(pd, true);
+
 			/* 'stop_after_dma' tells if DMA xfer was complete */
 			i2c_put_dma_safe_msg_buf(pd->dma_buf, pd->msg,
 						 pd->stop_after_dma);
 		}
 
 		if (!time_left) {
-			if (pd->dma_direction != DMA_NONE)
-				sh_mobile_i2c_cleanup_dma(pd, true);
-
 			err = -ETIMEDOUT;
 			break;
 		}

base-commit: 909ef7a9a30fa139e69e555e3606680f5cca7726
-- 
2.25.1

