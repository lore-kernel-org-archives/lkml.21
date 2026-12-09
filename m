Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796848760;
	b=0DgpCCMHxmaX6B9XL4SKzeg/8ZuXWdtRYxuUVR6q5zhKMkMj+yyXfpQvA5fGvbmPKnwE
	 MwSAa4AIggk9iNgqJ7OrcCK5dxkW2g+wOplnVs7mxSm4coT2p1EGoMDvBzvDGvbIy2Yt0
	 iktV/xc9hEsRk2v3eZ1B7gHE6ieAHYZFL5A10dCKwv6sfl0gSuvGX7HY2LfAyfnu3gbHG
	 KAzP5f4mUfbkZuHWnYooab0QqpWsj7SI9F3ZISzaw01FBPoZF+GmN43dODvSxLJ3K50zs
	 HNguQZiEzjkzES66/pcQTv4F/9EPyqmQF9DLXKJVwSWrDV6ML/zGnslyiZ0fNp6XT5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848760;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=JQQTW9LUi3W/A38GenLhjrk4pcgoQNlJiVvU1Dkkmz0=;
	b=GHFrObZ/l5VHQE5mUUga6zVlOoOjV49QsxZSw8c70NxJu85WZyyFybeu5bfV7AvkeYP2
	 WeHwnFN3bl+A83J1GSGRvaDOCjtyssLMxV1mSSHBuGWgvIc40uvhuqT7Y6tjLxIvRzxRl
	 FLYY9+jktGdWNUanNjZ4UnDcOV3JfAORrTm3sWTswCeLRbqe9WpHwwRAjCbYtNErEC5aP
	 2BWytml/1wuoEs60q4bDCZDbR80Rlr4bCDp91FYArUCtHtK52+gjRU3dB4h0UQjl7p3ez
	 CHaaBSmtv1WGqGlXfF82kA699yjQTSv6XfBIfGceK+Tr+Ng0MnVCWJh2XxFsSkFf3TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K2QEhWNk;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B60F606A68A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 20:39:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B60F606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K2QEhWNk
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-845788309b4so644893a34.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 12:39:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796848759; x=1797453559; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JQQTW9LUi3W/A38GenLhjrk4pcgoQNlJiVvU1Dkkmz0=;
        b=K2QEhWNk3ejR37h1Bu0HvFbScc5ygSjXP+Ypv2LCRRFWEvxDMd5IOsX10W6oxD8J2B
         5pB8lbpDZjr+0FM+KEt19bKowhOVg5O5ynXksWhmd6JGDNYeYRhg9FE6A+JLQMlhDrwh
         WopyLhVu6cE76LA2uT1M+WlZTXgUsP+NbkyW8Ewm1a7HJS34kysR5cSw9YNjet3sWQyA
         k6ihRSStQ9qFulC1sC6bml1YmjkSw+h9PUIZ22fRgSVE9+6tfC0LdkZK2MlFg/RENth1
         KVZfRNlfCDGKsqy481APU3YbmIi1g6lXx7QV3F0rzj8qO8ogrJU43wrqStcvbXV/rNBn
         Jbtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796848759; x=1797453559;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=JQQTW9LUi3W/A38GenLhjrk4pcgoQNlJiVvU1Dkkmz0=;
        b=B/dBcRiKp77OMdq5gWZf7w/a8iPxYhdOs3tOaybKEcOuClGj4FdjcnUuFkXtzUJp5T
         1aJaATb728Ro6+FMqt0FEthfsiY77lT4Sx6lFTRaY8cyo2GbCzuvY6YssB0WVTHpAnEA
         nWqi95vqEq7SIyG/81Uil+FlneS1T1NVbK/icke5UZIsyjRZjlgC4CxChp78chAqcP3n
         1oOyvbsN14WGcDAf3TVyhHtjgzyUKlPjtOMEnkwTNlD373NlC/NcxetG8vPQpn77fnIX
         NQZwoRuDa2l62axe4prbfcDfqdNlMZwUcFjF4CB0WO/tVCsxNgJ5Lwnyn4CHuov0cexV
         5Jnw==
X-Forwarded-Encrypted: i=1; AL+hErEbzyCkQHljMTvXbBDqGHhZfSJMroHRpKNUyFqHfxGZWI8OBz9F8ftGRdPcCmBbC1UkY9m3unD7vUbblf8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/xOCjLwnMT10dnb9N88kv34eEPvMFrFC8TZm5WFxU/izf3NbWe
	rG+hW7TQGP0+UScPGYFobg6yPDkvHqq3U00lEa0uScizCsOzCW/k2PHF
X-Gm-Gg: AZFdTZcykruh3dnf7KcVBbsV3HdPqz50fXihhMeaTc/dA5B8fTjO5ReonzQVoujQalJ
	wmZWCIdX8eyg7hawI630UWoDYEZbJL8afg+Ipx3ZUWfboihU/y15wDo5fVMaHuuWCIIGzlEVuz1
	YG8wij0BFo5GsUoFpiKHB3QByG9iDlSpJD+NtziN8JosJYxAttyW/OkXkEQxIDPXN5mOoLTf4aR
	wftu5NxfqW4+GopTTVY/3xyF3nUKqvtHj3M2CUuEEZE3SZRC8+XPlhTRLldImoI/GviD0THUOn4
	QxES1KR0n8J6zuESwZHydYybCKCSwQ6+yIAvuPBOp/+GgUnaG3WjmXWdR1Dnir6tfSpGJHNeeVd
	zzwAzlKAV/XlAHm3HQa+6PGBKk03TI4aPzZ/MSnojIrlB2tTpExaHdtplAvj1PWvcrxFxv7LX6+
	yeEO69qWLEq0S3WBkerNA0vT5Gq3Dwa8iy5l9lPpdoDPlU8eBKOU0Bq8whb0fqfmSMZ0GPkMqc/
	/yDRdGv8s4/GQX1UeDP4lidoagfNEdyR9RQTIKeqlE6uOrP3ji5kHxk4xe5Jx4Lm3iFZIfOVyBy
	B0PLTIFfT31ktym2yDGKfY1nWFFOlBMNQp2Jg56lJIoKms4BIkb+p1QicnhBxFomSI4dA2evRPC
	9/Kds0b74ClZM8RGBlVJQs7PaHySe+6lVFRb8C/7FLQlGWOtBBIPsTnAqBELCxFiXPhiU24Gs7x
	OVEENsjsOqzO0bGqkcfcSFsUFqjhdWfTHnY1DC1+4ACiyvJpI0EqDTkQ==
X-Received: by 2002:a05:6830:264b:b0:82a:bf47:a080 with SMTP id 46e09a7af769-8643c526437mr2987037a34.27.1796848759050;
        Wed, 09 Dec 2026 12:39:19 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d98851csm3543259a34.23.2026.12.09.12.39.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:39:18 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 09 Dec 2026 13:39:05 -0700
Subject: [PATCH] mtd: rawnand: match the full ID of the Toshiba TC58NVG1S3H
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
Message-Id: <20261209-submit-toshiba-tc58nvg1s3h-id-v1-v1-1-c783ab628c0d@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXNQQrCMBCF4auUWTvQxFRSryIu0nRsRjCVTAxC6
 d0ddfnB438bCBUmgXO3QaHGwmtWmEMHMYW8EPKsBtvbk7H9iPKaHlyxrpJ4Cljj4HNbjByTLrE
 ZNHN0zoXRD96CZp6Fbvz+XVyuf2vjTrF+u7DvH80pUImEAAAA
X-Change-ID: 20261209-submit-toshiba-tc58nvg1s3h-id-v1-1dc444a98582
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Older Toshiba 2 Gbit SLC NAND chips return the same first five ID bytes
as the TC58NVG1S3H, and are therefore identified as one. The 43 nm chip
on the Seagate GoFlex Home, which returns 98 da 90 15 76 14 03 00, is
then set up with a 128-byte OOB and an 8-bit ECC requirement instead of
the 64-byte OOB and 1-bit requirement the Toshiba extended-ID decoder
derives for it. Data written with the previous layout can then fail to
read back.

These five bytes describe the density and organization of the chip,
which are the same across generations; the process node is only
encoded in the sixth byte. Match all eight bytes the TC58NVG1S3H
returns, as most other Toshiba entries do, so that other chips are
decoded as before.

Fixes: 0ee27d8e4c99 ("mtd: rawnand: add Toshiba TC58NVG1S3H")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/nand/raw/nand_ids.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/mtd/nand/raw/nand_ids.c b/drivers/mtd/nand/raw/nand_ids.c
index 9b2dd246398f..ca1162ea761b 100644
--- a/drivers/mtd/nand/raw/nand_ids.c
+++ b/drivers/mtd/nand/raw/nand_ids.c
@@ -30,8 +30,8 @@ struct nand_flash_dev nand_flash_ids[] = {
 		{ .id = {0x98, 0xd1, 0x90, 0x15, 0x76, 0x14, 0x01, 0x00} },
 		  SZ_2K, SZ_128, SZ_128K, 0, 8, 64, NAND_ECC_INFO(1, SZ_512), },
 	{"TC58NVG1S3H 2G 3.3V 8-bit",
-		{ .id = {0x98, 0xda, 0x90, 0x15, 0x76} },
-		  SZ_2K, SZ_256, SZ_128K, 0, 5, 128, NAND_ECC_INFO(8, SZ_512) },
+		{ .id = {0x98, 0xda, 0x90, 0x15, 0x76, 0x16, 0x08, 0x00} },
+		  SZ_2K, SZ_256, SZ_128K, 0, 8, 128, NAND_ECC_INFO(8, SZ_512) },
 	{"TC58NVG2S0F 4G 3.3V 8-bit",
 		{ .id = {0x98, 0xdc, 0x90, 0x26, 0x76, 0x15, 0x01, 0x08} },
 		  SZ_4K, SZ_512, SZ_256K, 0, 8, 224, NAND_ECC_INFO(4, SZ_512) },

---
base-commit: 91d67e9cb907c85ad19e23bbb5657f467833c532
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/mtd/linux.git nand/next
change-id: 20261209-submit-toshiba-tc58nvg1s3h-id-v1-1dc444a98582

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

