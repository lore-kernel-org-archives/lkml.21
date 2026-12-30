Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798645524;
	b=CCaI2rCB6URy/l1beD3A8Q01oK8uEzb3bUsh3YIVFNQ1p1KVZrXcmdR3GCt3X5TYQlGM
	 +iNzzezoQLnLMLMkcKvWv1BRXaX5GNeLY6QX1TBeXPjMPBvXrbaG2aojjNKghGTTFnfB2
	 1JFUza3/vBQWKp+UTN8Tjtwe5dgEC3pDOFgDQ2eTRW0inolqKHT+DG5Zno0Wb34jkQnaI
	 E8lGwXknD3mCyBsKxd1TnmmOTEArcDC6WIhw2hwgf87J4N3VcvZJrXCry88Csm61+69Ar
	 u1QmQkEoZ0uj+gNJ6XQ3H35bhI6dVq4NVrdvGZMk1aYvN6p5ipt3h8GH+db5UWGmpxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798645524;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2vFoZFjW5AeP4j1nP33IyZUPq4ZsLsFJLXqYrQYsFz8=;
	b=0AsH502g+LATOvxjYuOR/7aSggYbf38ANMUT5RykBW12Svqt0kaDcKQrkddloSiXxImZ
	 blqQ6/0Hntzzk7pbi3jq4ZMi9zRSIhWaKnElSRgyA+CtpvpvgVqq+4rcP2m7zJrTSVGlX
	 g+091qp4ou5+IkcwKL6SpzO20/PpfZrfUNBbHGWN4evJ1aJZ3uk8/J+Zn/2N75sJrj8m0
	 MgFR9fjkxL6kGBlVHAYogKF27OwwRr3B03pMR1QVq1uhy9MhvCiyk6KdSNnN9ANqU15WQ
	 SZkmero4AtI2RnRMV2UOCK3pd+Ls+YdQkLVMWfujXZa4LgGxGRpVGNR03aGLgfGnbtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gLmCi7ig;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01919606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 15:45:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01919606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gLmCi7ig
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4f16b711e33so2052231f8f.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 07:45:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798645522; x=1799250322; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2vFoZFjW5AeP4j1nP33IyZUPq4ZsLsFJLXqYrQYsFz8=;
        b=gLmCi7igiGGrMWMhJEVX7yvG+EMBAsGjzbbmjIFxuHzzLd62l8pRPpeelfZOpaWY9A
         RzeA+NHUFv+so8hOu9vt0ofX2LZJmlvZJ9/OS7iZ/c+1cfDTvTaRT9dUzLvjwOfk9iuM
         KCM9o5/EQbxMJ8dZsLN0aZ4vuUpHr9/MUQOlNSDzVyRqnqf3XT1KaPXBvo5ag5PCbLdF
         P4XVPzvW243PyJP7C3TuvZz+zWyLmKmv39TPnvA7SA4uyF0pBVRqD9qQjRZ11Emsr3bw
         7TVoQViZqNnEg+7U4/MvCcB2U/2QGV3RsotpFz9fgMlfcLV4Bt+XzyOKkTyVaBEsXsIG
         9fKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798645522; x=1799250322;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2vFoZFjW5AeP4j1nP33IyZUPq4ZsLsFJLXqYrQYsFz8=;
        b=aV4ON9+kuoBVNp5RSE0fZL/BXo09E2u0JyIf+AXnk93uWka+1OxKvkowYcQvsRf8kX
         Wm43EED+aCBRmcLoEVk97j6DSKUo6WhKWel0sQZyfAC5dvIvZ99ZKZF2Ii3/UlN4vbd1
         85UlFDClNMM8SJX6uvj6a1eKgJvrA8OkhNyIa1+EKlk7L8DgQ+IIOkqbnm10x7NB8R/x
         4mexU+i6IZCkRyCr0VCkafrTbpvjFu7DpaUA4ds9fObU/sTqGmV98BRwvdx4iguyuy3S
         9lc+w7SqYxYO7tllZpbQP8imvWd0WZaROCdvb6bIBNPYGWyQl+cY97Q25KNKZxgxgk9H
         L+MQ==
X-Forwarded-Encrypted: i=1; AL+hErGOZE8/FXy6pzRD0UC3CWebt179n3MAZsZrZwt/+QOU2LCUeUo1tnfdUwYvzWdnRQqYsduq0dgcPsEeihA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFpxqimRZYg8rKDT7u3inaI8pLpPPujaMBbzHZznFCUfMCht3ln
	ylkqgHbk9qPN1DNWMnGlMXV6WkE9fjRLIQddRmwT9ZgD62zh52X3Vgzl4c8Duw==
X-Gm-Gg: AZFdTZcoNYKAZLEcFeJiUXoOaUnxKL+2GEnerUiZeaQ83YTZKTNZMe+yl6iaUP6yIrc
	RTFk04oqSJD3DyJTHxrkIeclM9Xhc5P5ukV8dgpVPwdlkhOWDqTluq7dXL+09coqVagkp+1HTNS
	7ipzXrCGhNSjTKEadDWYKBv9LWXk/fKSIxpK0+iu+o3u3G2R+QzjxwC2uze4xjMUlNuhA+fQith
	c3mr3RxS9105DgL/6eLyOni+mds+GFttxxLfvTgSy3Iw2TNwkBcLFekp/pFds7Wjurhs/LQbGcY
	10t6gE6m28UdebgKzkqwDte3gC+FUGF19McF65F00YBTo4eV4mqIJsxO6mxbglPDmZQ90qPg8JY
	d8CHagOc5BJ1Q3Pe5050TQXtwUyntiuvOQI1aYdUWyomf/x/7vbAbT1TIbTWYQGyM0v7gVilzuR
	GKK3wcJUB+cnbkgDFePM8hZLU0cbF5lBYv8vilvyJKvULZlCHzaGu8JmWMdlFvn7BNNFEoFgJA3
	UaaAnX/kKbY8Xoo7iRnA7HIBM4HIbPMcK++uIZCtIr4ELR8pGrCz4VHw8ItXlLUv2PALGVrcd5Y
	dYJksjhy1OJg1TfOB6IzXWaS5dztoaHxWE8PA4+mHj8k+oX3EMGrjiMgdplmRL62sSuD4aqdjo/
	Hvw==
X-Received: by 2002:a05:6000:310e:b0:4f1:3d91:4a9 with SMTP id ffacd0b85a97d-4f13d9104cbmr32151901f8f.47.1798645522077;
        Wed, 30 Dec 2026 07:45:22 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0a61d2a20sm51995639f8f.7.2026.12.30.07.45.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:45:21 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH ath-next] wifi: ath9k: do not wake up an unplugged device
Date: Wed, 30 Dec 2026 16:45:20 +0100
Message-ID: <20261230154520.3812472-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

When a USB device is gone, at reboot for example, ath9k_htc still tries
to wake the chip while it stops the interface and logs an error twice:

  ath: phy2: Failed to wakeup in 500us

Return early when AH_UNPLUGGED is set.

Tested with an AR9271 on a Colibri VF50.

Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 drivers/net/wireless/ath/ath9k/hw.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/wireless/ath/ath9k/hw.c b/drivers/net/wireless/ath/ath9k/hw.c
index 4519f7246332..fec983accc7d 100644
--- a/drivers/net/wireless/ath/ath9k/hw.c
+++ b/drivers/net/wireless/ath/ath9k/hw.c
@@ -2171,6 +2171,9 @@ static bool ath9k_hw_set_power_awake(struct ath_hw *ah)
 	u32 val;
 	int i;
 
+	if (ah->ah_flags & AH_UNPLUGGED)
+		return false;
+
 	/* Set Bits 14 and 17 of AR_WA(ah) before powering on the chip. */
 	if (AR_SREV_9300_20_OR_LATER(ah)) {
 		REG_WRITE(ah, AR_WA(ah), ah->WARegVal);

base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.56.0

