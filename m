Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316294;
	b=yi7GD4cCvZ8AvorpZXH1zHIgq1gyhDQIJ4ydMdEMssnwOYcfpHUicOux57HsabI/z5GY
	 JrmKMElEd0ITmPOe/ZIUQK0LhNWBm4m3sOoMFCCZtvDbFEgutaohGs5vDHjm4Nho58o/r
	 QFPWRGINB9Y2qf7WM0NOFnv6dSW/Cjrv/VgGEal7NkQdCyCjRLVXGRcf9XKHxmzkrZxjQ
	 QtJa8ttn07QUbpLcDFWBp5e5IMVxXfYw+cGz+TIbqKxEi8d9ZUSA5RQEyYZqA3VYbq8e/
	 3nL07S8pdkwxYtzYAAB3qTjyVKMcu4MZGmJ5KMtf8aSw+fPMFtcnqcuHvWFtxDQ5w3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316294;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EfBK/lurHfzENxk+wUSuTyLmcY5yEb8e+i7j5JKC56k=;
	b=gVyblZs0Man14pQYcEdAFGjk7pv8BG3qGDL0ufS8RVo+h2IILbdETcApVsnT82gveiQn
	 bqbCViJ5OeeFH/V8CvE802Qz73gIaGUyz4h/z75CiKFPXzCafCBGUwZL9l4D3zDMX7miH
	 qBRBLZuVdDRkV26GHq5knuaIB4f0xxaPie27JxKiql8YK49xAcq0VmMzp8LbQHv9FJC2E
	 lYaI/z2c9jwWXF0lX+0ZIoWy8AECFn/rOV2SmCv0CkhRAyjH8ybwpxFta1n04R4TG3xXg
	 UszoTPkJn/2J+Ztr+5Msq3RcFl+AeoJVtTcFNZLKH0Rh4zWYdh3yXT5/CDBwT55G28A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d7XVK9e0;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A2BC606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:44:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A2BC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d7XVK9e0
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-386ab9ab619so22066232eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 08:44:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796316293; x=1796921093; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EfBK/lurHfzENxk+wUSuTyLmcY5yEb8e+i7j5JKC56k=;
        b=d7XVK9e0N5pZOnxmPs4xmhWtM5oGP3Cr7gOy1R2NABPu6L81/zs0l+OWZvvZmvfOsh
         6aPf1glcnE87jp44MMcsWNxmWZwJuHd8nbFHnBZ/q08UeG2bAPq+ltjc/qdrO4crWtxR
         Adil/mdRGHcXYuOGvjY8k26H4Ai/tNmQqtqESstD2KKj3SETwi6PL2RHL7jklP3hXKgZ
         dNFdEXVAMSE+KXAbd2Lkc5VaJ/TPCfMeSJ2LZKMg2oCbrkfLneO3FimPp2PeYjG8uaEk
         3VZeIZFVF7MBWKkRnE3Mqw9QoIw8u3m64P+BYL9YKtuIziiZ2WH3vY4dkGxdAQ7n+xm2
         tqUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316293; x=1796921093;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EfBK/lurHfzENxk+wUSuTyLmcY5yEb8e+i7j5JKC56k=;
        b=dOunQom/1SvUR0Rd25eEvgPkMsiWTP5hlEU+c93pL49zb+IFeSNyqKNtqMRCuFh5YZ
         n1XNL8hiTCxB9IwaDlUbmydtf0DamJEQ/uVwksJqkGyez8Ch3SSNg7Qwh4xHGfVuADLC
         BQIaEqIOr4I1ERrCObfhHlHxMk23+D6W1mOCHL2pXp5OTAjaUc+mullC6DFtGe29HSmx
         klyz9EiUmPvIR9eQ/BI7dI2jl32e5pLz8fDpRnsI2GCXlIJpUSVuGJQrFpsC1fC2/v/q
         ihELEGIlud9Qc6CuySzbJ1XwS+B09i/x6i2gC20Kio2s8WD5/eZ2KwitYuDzVI3UiQAr
         EAuw==
X-Forwarded-Encrypted: i=1; AL+hErHoewCojZTL7BLrn9zdz6YOm88y+rrpxjeIVvQCVuyliawL3n0LI7/tnDGquxaVZRVp72uWA/G0Qg0Mu/0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Fe3+WV8J956oeqsBjSyCdMIv2WC/fFMM/zzcI5nC5++BCVDy9
	Q/Incnjbh1hzIsqg8DxZCLZk0uUBU77IdZDFp2EOtGfh1KJqffJpuM9tyOlKr2KKVYE=
X-Gm-Gg: AZFdTZclojzgh0DUryBhdtEJD3DQrZyD+yRLwsPzh8LLbcKAGaMi2FOU3CspfybPrVZ
	PmzxdtxnyJZ1W8Tg8cs77MeNX+qbJtPj3CDGbiHojT9VlNhhEKjjWaEl8jPyT7hFUeANvoiwJSi
	tSKoOTD30RpUKDFABqOlnpJXdHWU21jZroPfJFYBTFlNZeibw+lP2grX6qKfw2UvbNHZ49xhOWz
	nU5QAJZlcTOwWmy7a4T8Olsoxj6jn+WSlA18OKHolNtucF6gZQZCVgdq8e/tLTY+tKYamjf5tP9
	xRHqIDusRH/HA4CxkvFyUyJPSmJgrvvn16p8J2jBArwdTp/K++IUO7FlTWFJfB0cW9DbqHhhyt7
	8aane4UmkVw8JvXC0auSlWhiWwi8O/A5AITKxJu7ue5DXWVtHFU3uAuQYmmKcRtjNVxL4E1KW1H
	fSD/V86x32I4iErIxh6IEMnt67dJ5Cxc2nMszcNyAB2H4m3aYwCq7FEWYzrGfaYGVqPXdx0WnWy
	05yyH0yWSmkAJZKCGzgdcCCL0LdMwY5odtS4hju82jQ1u9Td0xhH1eyaoivWk2xSHcLSISlBFtS
	CEmgJctsS7v+ULMbHGQQsIdvgw4ePxOL5f009JahKZs2MGMZ8sk+sDzw+x+bpc1pi8WxqmPxRpv
	oLEpchmFpqsqQ9EdcSQaccLIq9VlEKtctKbXAWAU=
X-Received: by 2002:a05:693c:88d0:10b0:386:b894:f6dc with SMTP id 5a478bee46e88-386b894f8c8mr32554371eec.2.1796316293063;
        Thu, 03 Dec 2026 08:44:53 -0800 (PST)
Received: from 0.0.4.7.1.0.4.2.ip6.arpa ([2401:7400:c804:b668:b272:9904:c32b:2ee5])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567cafec4sm143482891eec.26.2026.12.03.08.44.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:44:52 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>
Cc: Maxim Levitsky <maximlevitsky@gmail.com>,
	Alex Dubov <oakad@yahoo.com>,
	linux-mmc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ho Jie Feng <hjf3108@gmail.com>
Subject: [PATCH v2 0/2] memstick: fixes for mspro_block and ms_block
Date: Fri,  4 Dec 2026 00:42:26 +0800
Message-ID: <20261203164240.31581-1-hjf3108@gmail.com>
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

This series fixes bugs that I found in the memstick core while writing
the bcm577x5_ms host driver for the Broadcom BCM57765/57785 card reader.

Some of these bugs were really rare, so I used Claude to automatically
fuzz access patterns/events to reproduce some of these issues.

Changelog v2:
- Remove patches 1-3 since they are merged
- Add cc: stable
- Make the power off delay a #define and unify with mspro_block
Link to v1: https://lore.kernel.org/linux-mmc/20261109153510.7161-1-hjf3108@gmail.com/

Ho Jie Feng (2):
  memstick: ms_block: keep the power off during a full msb_reset()
  memstick: ms_block: add the missing newline to the parallel switch
    error

 drivers/memstick/core/ms_block.c    | 5 ++++-
 drivers/memstick/core/mspro_block.c | 2 +-
 include/linux/memstick.h            | 2 ++
 3 files changed, 7 insertions(+), 2 deletions(-)


base-commit: 428260df6b8740cfbcbd83c6279109c996366d08
-- 
2.56.1

