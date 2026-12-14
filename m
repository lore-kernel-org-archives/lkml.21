Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268704;
	b=a8VF0tek6sRJfIpeyi1OSXH1MDdfkIg41GwIshYzWxT6ktOWYWAO6oMkM1RUgX/+m1zh
	 bQEvjDSWjY6vnxEKy6YfguuRJA+IOTFoxbALu1Z0wjDx27qHPJbg6WqlvUE9JNs0doat6
	 /zLEIkMHV2oFMh8y9MLGZmG5d2d7eRlSqWhz0uWauJT5phhhxvXPwYdnFLCwUhFnzdrv0
	 H0QVnD4r3lUW4Z9/TyIAqI7ZEuZmGBPBcVImFi7R47f/NHrxM7Ny+uDjVnr+nk8tC69m0
	 ce0v3hV4X+K6DmpS1csOcUGoQnYFabhkOaP7FWQiv9UqJhdGx35EPXPgC0EQw5cdIFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268704;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oPSUd4luxXQc3k/JiJmaM3f1iNcLAjb4GXQeNZGKPuA=;
	b=wSExcki2ioCWaaQQSHEu54Ou6enA1drDE6dJIlEyTcU0pv5CLlH+nmjEiP8seZ3h2ilU
	 pzGrIrmyiybr53l0TogB6ONSZ9O/CRdyLe6jUsxWEJwhOU+crGZ/8umbCCVCBywmXzhjm
	 DaaJLNkeWetWzFCbPpvq3waKB1WW9rk5J6mxbaAOIH9ahr//s99hJU4e415M+KsgjTITQ
	 5Xe/2EhnexWXHZ02Oq9woH7TU1HiDY+kpkm8Vb7SDRruCBz3p7URdhArQAn6hvyJ2fyau
	 OOAP8BrZeteMFnwu5T8UzqsdRHxR4kf4467am3yyVuo+4XCwugdEl3sPEkPku01S5wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=utv4WrII;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9D76606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:18:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9D76606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=utv4WrII
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f03920c477so29027835ad.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:18:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797268703; x=1797873503; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oPSUd4luxXQc3k/JiJmaM3f1iNcLAjb4GXQeNZGKPuA=;
        b=utv4WrIIj1xdt8Lk8MdV11ABrY9/BAvMmNPRle7H5uz/Pwxa7UwFIJorGfjQ62c4ze
         uRYqS2AQCFgR5KUjm7FJebfQvM4XjLsin/Cy0IDK/TTT0L3lac91D9cN9gESiasv67uo
         yP2xTDul/7FhCMCwyLKrJmgHYhgQC3sEmpT4B61/aRzVYeMFSBiECvI1GYbGrAqBk/kE
         Fj+ntJpc3KTvtebfWq5L0lAS3LgjncEAXAyQ26ehrXY4HD0d7GD2nuWKDtjfOhDyV3+i
         GQ7mwieRlaKLtS2BnfRM6csOBwf0SO0fEdlkf0duBEipRoSo4vXGxrRJAl5ZOrynAqd6
         C+Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797268703; x=1797873503;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oPSUd4luxXQc3k/JiJmaM3f1iNcLAjb4GXQeNZGKPuA=;
        b=DzNlaNUHiwKDU8c+UFKi408amf/Emh7bwy0fy2kQnFT0GWz8XH+m9P/xz94IDoU9eq
         Hqh5y72HXKWQfKkhHkLw0F9/WGqGbDt0+7ahIQCpMYHgcPi9pyzfxVKY2YfEuns/gJFv
         NmrM7CUfHkjGACNdDues5Z1Bk7nlhN1wrkX1qXE9IirhnspBLzMQfaVz01WM9w2KV7Y+
         2Pzx35ViQmQEeu0u2oCdoWF0X2FKDj1Py1IEyt9UPwOaywiyPyUJLntg4sDMUb8kJ5dw
         Kuai3NaxhpjX5avNjCzSlbCci8rTvYbBTGwerSathm2l1x0bbxt7y04JCdY8Jt97VkxS
         f2zg==
X-Forwarded-Encrypted: i=1; AL+hErG4XgZHvCqiI/UPdOKavwcwiyve9V2ce5uR4fWGb40wYuX8Tb6+9aRpt4uLwZn7p402v6EN4IlBVlNH+I8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFcgY3Rwd5fc63XbvdNTOsamp2CzJ/9jXnyn/c7e2A/z7F6RLJm
	urP5BFvDvy6y9MYBmsrf2GRjk8C4UxZL89+J2HCqiJ/UYPJOxeymStvUxzLxpeVjpkUl3A==
X-Gm-Gg: AZFdTZd+mIXqup2CZghlbFu1bda5LLRo2rHrAhYFi35nUOS6pZ4Hp55RhQwphaiGAwa
	UTQt1qVu1J9GwCkBN8sNbhI8Zo52SHJNZoGurJ/KkxiB6EZw4nWgZl+50BNvgKs0IBrf6wo0I5F
	O0RZdzPV6pyHR/eetA1xm+ReueLWR9PfhH+N3E6+3NNmU+296JeUzQ9KNGyv1cTGusCUpTzETpx
	pdkvTKghx4aTUrds4zGTMl8k1faSOG6J5Pji2tfYSY3iOoUEyJHyGhh/XPfkEWsMcjeFf2ecmUl
	P1eAAvZsctoBEwnVTLQJqhn95dYV8fbh6oPUBX0Tyx0MXgmgwtYsjJCdNocG9WMwrxUSID2ijm5
	wF69N7tZjfqEZO2gfVNq3Ge+vcH0S9Vg+y+22F/1iyru77pKSeBYOIZqYegnOt6kfo7uJihb/0v
	vCot8vD68KnOo4uTZtw1AdhKtVKAigFag1zII1ChrvW2iU3ZeZizJMkilD7+DzITMdOnkgzDCEu
	8vY429PeCZqO0GE09RL5pNmY4EyflrLCMAufkkScNmdV0bPmBO/IAK8XEURUxBd/1dOvFXsHgBw
	gUhV0Q0Ji0ttkTo=
X-Received: by 2002:a17:902:c948:b0:2ed:1cf0:4cda with SMTP id d9443c01a7336-2f4a91f5c37mr60526685ad.8.1797268703118;
        Mon, 14 Dec 2026 09:18:23 -0800 (PST)
Received: from dell ([185.220.238.209])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b30b581bsm48836975ad.38.2026.12.14.09.18.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:18:22 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: wcn36xx@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] wifi: wcn36xx: Clear DXE control block pointers on free
Date: Tue, 15 Dec 2026 01:18:18 +0800
Message-ID: <20261214171818.68072-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

wcn36xx_dxe_free_ctl_block() frees every node along ch->head_blk_ctl
without clearing ch->head_blk_ctl or ch->tail_blk_ctl.

If wcn36xx_dxe_alloc_ctl_blks() fails after freeing a channel ring, or if
wcn36xx_start() fails after a previous wcn36xx_stop() freed the rings, a
subsequent wcn36xx_dxe_free_ctl_blks() call walks and frees the dangling
pointers:

  BUG: KASAN: slab-use-after-free in wcn36xx_dxe_free_ctl_blks
  Read of size 8
  Call Trace:
   wcn36xx_dxe_free_ctl_blks

Clear ch->head_blk_ctl and ch->tail_blk_ctl to NULL after freeing the
chain.

Fixes: 8e84c2582169 ("wcn36xx: mac80211 driver for Qualcomm WCN3660/WCN3680 hardware")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Notes:
  Compile-tested with `make W=1 drivers/net/wireless/ath/wcn36xx/dxe.o`
  (0 warnings). Reproduced the KASAN slab-use-after-free and double-free
  in QEMU/KASAN across two consecutive cleanup calls, and verified 10/10
  iterations pass cleanly with head_blk_ctl/tail_blk_ctl NULL after fix.
 drivers/net/wireless/ath/wcn36xx/dxe.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/wireless/ath/wcn36xx/dxe.c b/drivers/net/wireless/ath/wcn36xx/dxe.c
index 801f1218ef8..4899fb82195 100644
--- a/drivers/net/wireless/ath/wcn36xx/dxe.c
+++ b/drivers/net/wireless/ath/wcn36xx/dxe.c
@@ -64,6 +64,9 @@ static void wcn36xx_dxe_free_ctl_block(struct wcn36xx_dxe_ch *ch)
 		kfree(ctl);
 		ctl = next;
 	}
+
+	ch->head_blk_ctl = NULL;
+	ch->tail_blk_ctl = NULL;
 }
 
 static int wcn36xx_dxe_allocate_ctl_block(struct wcn36xx_dxe_ch *ch)
-- 
2.53.0

