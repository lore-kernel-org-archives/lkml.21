Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985393;
	b=Dex+uPxcjUbtqb+Muvpylonnbs/2O2m1iOdswsPGwM3baBBzNfHJPXantMBkcC1n5igM
	 +IO/ktNe+mteq4az52ifLu0nc4js+EHcW2tx+PSt5jas5TmSHFyhK7T3aAgKgTx0rWWjx
	 47Xx7J7OfKadbo9SoXNuOfz9hO/0JeNviZQqCEb/WhXH+n76/AMa6lPiyfTd1ITi4x7gY
	 Hx6/t3sOASHcrzXeexYSB7qXpHDDjpe7sgxVtmd5v9Q0ZXg2MUOBDquzKwtDw6jo/068v
	 sX5ZL871dgR1dpahd23suwKdVQ/yzLEol2mAUdLz3xdiio2AozQr4ArwxSP0le5a8vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985393;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KG5TXcAqv44Ci29FQ8oD4bEm9ME+awI8ZksvAKIS4Sg=;
	b=zqpgHxz+NERzHf5nC+2Z41PAv+Fha8xsnJRoLJoyxjbs+a3wolcvsaqiCqzEOAzfpJtX
	 4UocfbieH1H3u8+FQGmmlB0HHyFFivWT25IhQEyxbv8l0f9Bk8TajCyIoJ/Cqj11JacN4
	 1u5ytlb5v1MfL0i52X83sT/6SJvucwZly1/RYOQoq7o3flcFRWY/XRhKFrnRt0+Esgc+d
	 xH1RlJvqRxQDmh5Y5PZ5b33vN2g3ZiNtLSZugYqVS5Vo1zkixo0hDvaVioZPCNa90H1IG
	 3ftW9dRL8ydwuUaOTigvXeDpmLEoua7ftdcnTOa3h8cJ410+uFfwLhbZc/hyK1yX6RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u7tN3+DX;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71745606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:36:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71745606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u7tN3+DX
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc1b6e4ef0so6998625e9.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:36:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796985392; x=1797590192; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KG5TXcAqv44Ci29FQ8oD4bEm9ME+awI8ZksvAKIS4Sg=;
        b=u7tN3+DX7e3YYilD55Vp7j+3pMESlNMuPzpOlTfqTH0KdN981Mf/TcjNKE1VFa9x0L
         aLvyC2+UPY1e7tTUN3AH4/l8kJrTNceqX3c1ZaPwFVqA3nurDssWnleEWy14wZPi4UHq
         5LKxfyMcQV5F9yWbppLw1AgpSYzFmNYSlEh8skymZxwMRoqLJoCUpysSQisNTN+AQjL7
         7Yp8Y+uZX7FnJKOG+j5gCqtkBeMxlZWo7t5Qg7qYhr7VpgdRRyGMOwK5HJqgoaXNXYVJ
         Kw9om/mSx0IGFlWPN8LxguJoUtGFq/NABr44qRn/4vIVoFTyqrCG008isyaUauC0yOhC
         ENQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985392; x=1797590192;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KG5TXcAqv44Ci29FQ8oD4bEm9ME+awI8ZksvAKIS4Sg=;
        b=UK9MMhDnORqKhAlC+UmBGu8zrsR9ppQdgOzRp1Wpjjf04MFudKrQWY32v4LIR6lKL/
         /FcnFyJxURKXIW5l5vPj0ALelUlQzfxnKcbAZLc12daIyNJjDPrtz7fVm5xsz4tN0jaf
         1WX4pJtgacgtrkTRh47ElUH23X8wiRiXt9168be1hRKAvfq1gMDdwXlq4DEukhJhW1y8
         LZmOCOr/NaKveKXJlZVPwbFboz0KZTIWiYVJDCQ/HK5i6xZrOuQp80XcEO1mnvV8fm0U
         fJ3grK1hbbYrlexK62r6EwnHa+xQ2vA1Oth/PcVZtRh4Wd/rLkjOngD3IK1fHzHobCuf
         vqVw==
X-Forwarded-Encrypted: i=1; AL+hErGdllC1a9Q7X7nRAD76ga21FQI20NKFTDo9CiqeaNB/1Cpy42Yu47epZXU8Vm2A3sM30+4Uo+g4/uMzGxg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8bqgkYTzYqJ9OMy14lEd0+z/fVzY6powd/Fzg8K56Y1g2+z6Bd
	Wn0Ae+X0JWCATxzR90mzglrIx85D8vBE43mEkuARCcAokyY5QEZRDjSr
X-Gm-Gg: AZFdTZcFEmQUBpNNQGYlfjPzUkylulZR5ZWrWJMCPoGWH5SLdE2WMegkjVTMR5ijqdc
	4jPZIBqze7qua3rLpVq5n3QJ6jOlQX+WPVxtISyEOjQgF92j2H2ML26TMSySZQNFKc97GkBWPnL
	g5sm03yi7a+JMK1hVzPsZUeswuymaWw1jjKNof2Lyv1gaPO+sGTxI/1AnvIxOP7/QPzJdASMsCt
	D9e5R1VHDXtaGw8D5z6c9iXUhgESor0WVcebYxUo23RXlwdRa8LXZvDfXCXB2apAAFMJ3vZ04BD
	A1u8A2eQPVWuffEwX7D+hEnmKSvhHOLInmnGcIkK9ioDVI1p/iiClthLfpZagx+/K35jNtqe8YR
	mx00bCMV/yGUkiUgCrPkQ69P2sfHCLu5WwNfkuKoRp9khmV4Y6/Owg8G220qAfARSIx9jheUwTp
	EkDWENk5AYmLzAj9JvN0klqH0YObO0w8zfZ+zXjBO071JLkQvxNW2MhKQLhVAu5pZ4RVB/OuFCk
	qJrodySvPN7+S+JJvMYVsVC9qYXx3aNCxAX36uiBeIS6+elH9hqhWqTS21xRLgzrDTc0aws/f7s
	78SmQWWowMwj4S+tlzO0FbruqapFo7SiiEkvSnwZu8g7xoovQdo=
X-Received: by 2002:a05:600c:3490:b0:4bb:5de1:e90f with SMTP id 5b1f17b1804b1-4bc27a49b61mr42319665e9.31.1796985391653;
        Fri, 11 Dec 2026 02:36:31 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28ae4e83sm60217675e9.3.2026.12.11.02.36.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:36:31 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	linux-mtd@lists.infradead.org
Cc: Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Pengji Li <wjjsn@qq.com>,
	Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH 0/2] mtd: spinand: foresee: FS35ND01G-S1Y2 fix, FS35ND02G-S3Y2
Date: Fri, 11 Dec 2026 11:36:27 +0100
Message-ID: <20261211103629.353092-1-angelo.compagnucci@gmail.com>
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

Two patches for the Foresee FS35ND family, on top of nand/next.

Patch 1 drops SPINAND_HAS_QE_BIT from the FS35ND01G-S1Y2 entry that
was just applied. The chip has no QE bit: bit 0 of its configuration
register is reserved.

Patch 2 adds the FS35ND02G-S3Y2, the 2 Gbit part of the same family.
It is the flash of the SigmaStar SSD202D boards.

I tested patch 2 on an Industio Purple Pi R1 (SSD202D):

 - mtd_readtest, mtd_pagetest, mtd_speedtest, mtd_stresstest and
   mtd_torturetest pass;
 - UBIFS with 40 MiB of data passes;
 - the quad reads (6Bh and EBh) work with bit 0 of B0h left clear.

I have no FS35ND01G-S1Y2, so patch 1 is based on its datasheet and on
the quad tests of the FS35ND02G-S3Y2.

Angelo Compagnucci (2):
  mtd: spinand: foresee: Drop QE bit of FS35ND01G-S1Y2
  mtd: spinand: foresee: Add support for FS35ND02G-S3Y2

 drivers/mtd/nand/spi/foresee.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)


base-commit: 91d67e9cb907c85ad19e23bbb5657f467833c532
-- 
2.53.0

