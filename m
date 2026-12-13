Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797177165;
	b=rlIGmjuc/ACMt8fVU5gtLy160GIxWvy270pDGLl/n63MpmG3QFx6Tdior0uXFY8zKDFS
	 /jVQ4eLLYllEISBUVf3vzB0UhbgfYjZTpbqFFwhtObngwsWTH0Ej4s46eju0D86mncOUH
	 a5pRvlqELVl6qh1Om8WFugD+AH2O56GwVj8uxUzGqyGAXLmJrieDJ147WzrtCt70BgN9a
	 QIGPdsrkAJ3gYW4cYmmMXyWva9TJeuohcxrNbR/Dt13ULKwohdzSmh+fdlbwEDojICS51
	 S7/r8CCEA73IeFHiWrm4bKCmopK79IIpcvaf8y7n6BWQnNC5mapOhqeTjizQ2X98t5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797177165;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=RA9uoBAYOosTvczXVMrWqv8LudzQUx80DzjAcp5sFHs=;
	b=MmBZLtjoOAM9DYVA4REdhDnXvYkk3nQ83oE9GJV3mG1oXcCCZl+nbWG7S0C9uSzN1vtG
	 oZsVq42Ja8KlgWavCU5GZ6/e7JrxmFGSI7mT3jkXQYeTh499LtUpxCVr8fWG2jnq6G1U7
	 kEtRmepzjwxn4qysYj4RFP2sfPSYcbxY4uK8GZKvEsQ87FaSm9K9sN+pnnpva8jj6TDLl
	 1/0IfBPs52AqCdWEQ3+VP/CJrPs01Nck1zBsTG528XV4Nsl2YEFwtSGkutT4ViGVfZF+J
	 v96aIk5S0GYxARKWMAe2JmuEnCdTccBaR6qw6Qk0axyc1Y5d2k51eA8x6GmOsUhRYjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S6ZRJuVb;
	arc=none smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C4E2606A32D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 15:52:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C4E2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S6ZRJuVb
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-91e7af9a67fso16658196d6.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:52:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797177164; x=1797781964; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RA9uoBAYOosTvczXVMrWqv8LudzQUx80DzjAcp5sFHs=;
        b=S6ZRJuVbr3RA6A/YDhqgfq7K8iYCqO0CEXL+j3JDFrADLbt7PQHXLdQu+naC8Ks6bp
         caJFgBnIIY40VPpkmXnHXzFZn2/+Licbi+3OvvgiiLmY8ALXluk4HR/KDW93c+Ro1SrR
         v2WgGcKC0jOXeCfhNl2Ud+5Rit8kSjZsM1/ZHstE1pRBaFNsk26vNT0BEM+XHxbnfZi3
         56UHuthgTAhhzg8jkK3vLxZjTYD+teDXz8WS53GIxFml9aIJxng6fTSdiefGOQGWOrrr
         WviP40++IW8hEE+AQNIGogxYIVfBtRF97cXYtBuiHg7F65Lajsksn6mnySz9FZmpqlBt
         wLyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797177164; x=1797781964;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RA9uoBAYOosTvczXVMrWqv8LudzQUx80DzjAcp5sFHs=;
        b=PdmsLA/Q2MiM7dJjjaT/RWZpHDV285iJxdN7Tg7z0bBC7NWR45TXtdemfwWJ4SuF2l
         63Kv8WJmXtA5thgB6bLaZExlKoIqZB3UKqINbFzaVGVhXJLP4UcnZzr8cCMyxgkvsL0+
         pkFusSiL17wzxCDRrW9fuoIMaab7PBrH9N96k17510PwA9LymrGbjWmJPjMvqOkI860b
         K0PFG4g/g0V/Lde+1jgwBi9PKjwlXqgbfvK5VqHEyYUMM38Thl8eDtOakD/1LjR3kN5i
         SmATr70yKQCX+kbxyPcYahTWBYKngN/OSF6y/63Uam9rnmpacjnHAWU6cdBVxOoOXXBd
         JNZw==
X-Forwarded-Encrypted: i=1; AL+hErGlAAi1rzK/QzHb5OduOxmsh8JSRMzz9RITIewjS4wSLIGL0J+hx5FH0ogqlO9gU/I4/zwxRYvkyn8rWeU=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/bIXUv0Is6Whhx98RjN+eRSXI1ecWcjDDJ6IAyLsn1gFpQ8Sw
	NRbgHKbHTycskw8JG17APrwGpB4UsZng5aK17ngj3Not7PIiqxjmqDNQ
X-Gm-Gg: AZFdTZfEueUFIBmLorqLNCcrdimmR1WB+C33MftRpauVwajbJ3wpLUxb4zoFsuXh1vX
	ZFMVVvBrUcfDg4BengIi5NDsV9Vtl5a+PamCuBAig/kLwn2p8SM4OkwLWvyUlJCes3e2NtbgcK6
	WEgT8AdStn9bw2YuXO65wWm/75FWPgb5A99tM8cC4y+M4UGf96yE74Qcp6TGK3j3WVivF+EBZCU
	0B2EeqskWGoZ9awilr8AHYFJe22zUzYzT7FsaVx2ktskfPXiWWjwxVzgJZ4Ow5NJMd6BCnMmOUT
	+lfUOyI+XeKel80tFnCq7NW2bA88KLtBs2C6ArJP/neP+Y2JxT0fHkwjq75F38FIMD7m+HJpLQm
	i2dS8BWBjI8QV1fDdJF/HT9j8YiDbjzNmxFhStgX3r858YRjXpT8qy2PKhyIQPEGLguSP13hMW0
	WoEQhV/YbTbYWHfdTqYe8Nrxs48rtdHz7nzqpmplVcm/GKuRySsH/GcJFXE0EK25+2Ub4aA/Ca5
	O6ooZmlG1Vb1O+wihdH5KQL+hMdhXkLj061dE8TVbYPsbMUKZm7n5WjGT5YPGVQ2DnivhUEW0NJ
	6UiJJTo6NweXbKp//0kmCIWETlPV+9n1LZc=
X-Received: by 2002:a05:6214:4a09:b0:921:91b0:b6b5 with SMTP id 6a1803df08f44-923fc14d81emr67944756d6.50.1797177164157;
        Sun, 13 Dec 2026 07:52:44 -0800 (PST)
Received: from localhost ([70.8.223.26])
        by smtp.gmail.com with UTF8SMTPSA id 6a1803df08f44-92407c9fceasm15977826d6.42.2026.12.13.07.52.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 07:52:43 -0800 (PST)
From: "Peter Graham" <petegeeg@gmail.com>
To: "Ming Lei" <tom.leiming@gmail.com>, "Jens Axboe" <axboe@kernel.dk>
Cc: "Jonathan Corbet" <corbet@lwn.net>, "Shuah Khan" <shuah@kernel.org>,
 "Randy Dunlap" <rdunlap@infradead.org>, <linux-block@vger.kernel.org>,
 <linux-doc@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
Subject: [PATCH v3 0/2] ublk: clear UBLK_F_NEED_GET_DATA for shmem zero copy
Date: Sun, 13 Dec 2026 10:40:52 -0500
Message-ID: <20261213154052.eebd759fb7418dfc@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Ming, Jens,

With UBLK_F_SHMEM_ZC and UBLK_F_NEED_GET_DATA both set, matching shmem
zero-copy writes trigger UBLK_IO_RES_NEED_GET_DATA and clobber iod->addr
while UBLK_IO_F_SHMEM_ZC stays set, failing with -EINVAL or silently
writing wrong data if the bogus index hits a registered buffer.

Changes in v3:
- Patch 1: add Reviewed-by from Ming Lei (unchanged otherwise).
- Patch 2: simplify skip branches to exit "$UBLK_SKIP_CODE" after the
  echo and add _get_ublk_dev_flags() helper in test_common.sh (Ming Lei).

v2: https://lore.kernel.org/linux-block/20261213140524.2c30e5e4cc5ee07f@gmail.com/
v1: https://lore.kernel.org/linux-block/20261212135407.39d9568643f774ff@gmail.com/

Tested on axboe/for-next (c75841263e0c) in arm64 QEMU with LOCKDEP:
test_shmemzc_01/02/04/05.sh pass and skip-path cleanup exits cleanly.

Thanks,
Peter

Peter Graham (2):
  ublk: clear UBLK_F_NEED_GET_DATA for shmem zero copy
  selftests: ublk: test shmem zero copy with NEED_GET_DATA

 Documentation/block/ublk.rst                    |   4 +
 drivers/block/ublk_drv.c                        |   2 +-
 tools/testing/selftests/ublk/Makefile           |   1 +
 tools/testing/selftests/ublk/test_common.sh     |   4 +
 tools/testing/selftests/ublk/test_shmemzc_05.sh | 132 ++++++++++++++++++++++++
 5 files changed, 142 insertions(+), 1 deletion(-)
 create mode 100755 tools/testing/selftests/ublk/test_shmemzc_05.sh


base-commit: c75841263e0cb922c363806750f22f962f2aa123
-- 
2.53.0
