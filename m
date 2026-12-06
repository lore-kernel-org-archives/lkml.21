Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796569087;
	b=rVfym4aranviPMV3+Saa6tw9E6iyvjyLYkwgHIAsAp6c1f450SpPbMis1qDxfdLYyfqi
	 Bf/vZfTWAxIiprP8UmlUpWNx5j3l4Q0wwosQCVdWuL6lIa4Y7hcqQ6vJEtaRbKxS78vu8
	 8Oxhx3geLYB17T9Wtcw1OJ7IetZp6oeI7cyPKqTUFKR1BlrT/t66R/mPNeqNTKEMVVOE2
	 RXDRpWrHwUX9MyQhLhdL5+iyB/4jMJRiOlygUMHdS7yxTbe/QOmpIsYWGbZS9fMS7K1XA
	 8b2g9Y6vbfnZz1YTKrCCnsbGxmmL7lZ7qkd7qPsNOUCaWm3e5a3k98CwCSJNp696l3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796569087;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/j7luUkK/CFeNA1q5Wp3iz8fYlC9gVQ8wTIX5M69JXw=;
	b=wgr0YuDrXeuLrjI0CkjLKqok3YhQKKiGt0KmrDuVXGFQe+hdlmhuPUQ+Ds2YcCQBHujE
	 tchnfCiPWyV0Uc/jyVfRmSgHIQ0ZV3yiyMwnHdTRGmZOrIObDy9xCin3vudEI6AQVeIDU
	 H7ng06gTU/NSGeMBlh5EEFovfd74mWuTyxM048TLfmt9Sl+fjtALMfBg2hHa3coAT3Avj
	 3SDslMToRkZCECpw+o190iygg8BzU4hThp+dc7JEt4FqMOChkf4A97gp3cnSGrddh4o+D
	 FwwRmDSN68M7+vc9bKj728lGTVvx4PSmA3UbRRbExRM2Ddx1JsyxYX0AkzePoGuf7Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="pV/AXYEN";
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3021C606A324
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 14:58:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3021C606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pV/AXYEN
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so2110144f8f.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 06:58:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796569085; x=1797173885; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/j7luUkK/CFeNA1q5Wp3iz8fYlC9gVQ8wTIX5M69JXw=;
        b=pV/AXYENwnodcs+TDiec5V7Szo/xtitWIPaGE59HTXKInDW2KPyeOfQAdK2yK2wIJl
         3llGABSSVaYrR6F4yhCelHQ/e8n7snH+gOc1FWpOszt8EOq4aSPdP+WiWiKeaaG3AkgJ
         +KJ4/JgBQqsdo5J4NOfFgAOliKqwBMcZKyL2B4sgWjKpLwodH0XKExKqAIY1VVCojLZi
         uO16kCOog9K7+QxFmXd6g2wJKg7Fi2TW7rCdkHbPejQv6TsBKfoJRZIYutmdeM69BDry
         iiotn1mvhVa/FGNf7zr89hD3GFWlenHzkG1VDxys6lVpgSvZz0MbWQ7wWWtxnpj1Y3QF
         X7jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796569085; x=1797173885;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/j7luUkK/CFeNA1q5Wp3iz8fYlC9gVQ8wTIX5M69JXw=;
        b=r343YEouR0batpq1vrl/IElF6TOtBy01mPvVCUMb31X5h4pjHVeeIIR/TdPj+Ql/C4
         grXpcyDaSaG2JJVQ/TDX1ne4CzvN+djDvqJTN/HdElDzRClAMRThr1Y2P+r7crawb9j4
         FyEy+2XZLh8PEEsQ/vtmjV1AOPXG8yFK/SqT4RM82neef7UNfQlVfBmEmXsVJL6Tb27+
         u92HtGp+CiR18H+laz0ueChhSHP+NorVI3zz5dDTlQQVelX8QzUPYcobZEdRlcVAoEKH
         Hjcp9+ay9k6UFz97QYDTmOzBbuVVU4qtgl/73PcgSE3qageHnDcLYrW2djCA8FHeoAlx
         JlKg==
X-Forwarded-Encrypted: i=1; AL+hErFGQJJslp8RBESYM2KNFzvJgl0xNNk7G0PxDFM7hyIsiHuBwQoXrH4B94OQQsu4uh5FkIIY/YuVij7FGXc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9IE8urC5SrtWZZWQ9XJ4wHNEoUWWaq6UjAlnqCzwbSJXFOuzS9
	W5ZVCe5HPbzOzsawG+cnDEGKUY2arinOrY9jFKk3Xg3iOFypEquQrFwv3jTWxfZ6
X-Gm-Gg: AZFdTZdGYLYKzF37x2KsAskmoz7ybQgNg/Hv85HJcfu3CRkUWl/LA7ZuIJ118dIkWR2
	DygcHHAZvbk9YYeT9gKSIzUF6UI/oi1wHSyK9WlecHV+tlqqr7MhP+4VU7/374H+3Sz8N0bYHXk
	85m4Zd9OcS/kJeU8KfL+jYUNkClxg6Hmto9GtdPtaxGXnCSoncsbX3xjeDFxeuBeAeLcVpR/nF/
	BQWtcWdy6zuqvS7fSxD4mWepXco0+4utWAFKlEcG720f3CjkuVl6bSrm81hBG1OIDK6MjsZpAA2
	b60LQg3R9y2ehGX7q6ybT5cHpXYBrDUym3V0oFUToN63YlLXWa9/rBbu6GHnfsTDj+vDK+JqPL4
	wO7h5pTMS7yiER5B+F9kcalo0mtd11+pnWPOpk2uutJG/W97Kq+zkI0KNZtTEUUToL1sDOCoQi4
	N17oECo986Bx2ctzDEOTXCwEAHhn1FqlxhKuvjeGCuKabKCGWoNzDz6bcklhyudjxcmbHK2+quj
	yJQoTrCrKBm4ZudxGRKhR4sRhKKX9U4WSn6Pke5bsNvQHAkYADPcAy2YBQWNlKt+RaooeOxTuQw
	qX6OPhg6OjVqMaHMTCJWCNV7Xwe0X1xtibsllRgYunM=
X-Received: by 2002:a05:600c:3488:b0:4bb:6a5a:7839 with SMTP id 5b1f17b1804b1-4bbeb8f992emr151356725e9.34.1796569085410;
        Sun, 06 Dec 2026 06:58:05 -0800 (PST)
Received: from fedora.jkuat.ac.ke ([41.204.187.5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792besm302915015e9.4.2026.12.06.06.58.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 06:58:05 -0800 (PST)
From: Bramuel Barack <bramwelbarack89@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bramuel Barack <bramwelbarack89@gmail.com>
Subject: [PATCH 0/8] serial: remove unused linux/circ_buf.h includes
Date: Sun,  6 Dec 2026 17:57:37 +0300
Message-ID: <20261206145751.25751-1-bramwelbarack89@gmail.com>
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

Remove leftover <linux/circ_buf.h> inclusions from eight serial drivers
that were previously converted away from struct circ_buf.

All eight drivers were compile-tested across x86_64 (8250_pci1xxxx,
pxa, sdio_uart), sparc64 (sunhv, sunsab, sunsu, sunzilog), and mips
(ip22zilog).

Bramuel Barack (8):
  serial: 8250_pci1xxxx: remove unused linux/circ_buf.h include
  serial: ip22zilog: remove unused linux/circ_buf.h include
  serial: pxa: remove unused linux/circ_buf.h include
  serial: sdio_uart: remove unused linux/circ_buf.h include
  serial: sunhv: remove unused linux/circ_buf.h include
  serial: sunsab: remove unused linux/circ_buf.h include
  serial: sunsu: remove unused linux/circ_buf.h include
  serial: sunzilog: remove unused linux/circ_buf.h include

 drivers/tty/serial/8250/8250_pci1xxxx.c | 1 -
 drivers/tty/serial/ip22zilog.c          | 1 -
 drivers/tty/serial/pxa.c                | 1 -
 drivers/tty/serial/sdio_uart.c          | 1 -
 drivers/tty/serial/sunhv.c              | 1 -
 drivers/tty/serial/sunsab.c             | 1 -
 drivers/tty/serial/sunsu.c              | 1 -
 drivers/tty/serial/sunzilog.c           | 1 -
 8 files changed, 8 deletions(-)

-- 
2.56.1

