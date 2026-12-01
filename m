Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796109336;
	b=gh/SGGp4ztdbs4P9DGV65dLLPuDfTT8TOYy2X+OKZEJERZulPPm/vFHevwwl5Hi/nIa2
	 0x3uFT+JKuc6tLj41sD7o2ViVl/3s1V7iywmwtSR34YikndUOeOuPDxeySpYtzrwcIOFH
	 jH5vKnDzghhh2Z1lFnW4QU1vNagO3VOwUaPLGUkHnMxUy1xBztsRL8fZPFqYpQMkQOVHn
	 3rSLcor5uABQQs2qj33DnDN/cRNSZsGejkUrdgeTPiusOtDM0IEvSxVM/M2ebkp5FNZdn
	 xoCPi54D7C1ORguraXdjR6Rf38od51cBUAKE8j47ptILxyRrhMDKCmERdPnW/X4PIWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796109336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yD2LieBDNOE2qFzbR5ORA2DRGXbir0sLO1h87YHzRXg=;
	b=DNxVATMiCCRmuuTMMd2GnVSLkQJ5/wTdSfweHbt9t9pjR1mHZtAjzizYe/Rl3PPNqd8U
	 XrPOtx41DPUR3aO4U7SXgMTSs/KlUhdyJ9ADrevNugTkgF0NxkS6PAOLyiWYB415Nequp
	 kKUMz2f2HKiCK/W7YCbc0Gmo/8isQ3YUFmG+dKsWb/1Er71HLncQ0Ci0hNpGZ1lmAyasx
	 Rl09qqObXoC3uN2o2EWhzNhLuQD3QnKlb3NDtjGB29EJXtwZKSU7+kDIp6FLUo78hyf/R
	 UzZIBkKIhkeTccswhsU5+G287o4AhP7GGsNSkO7deHVInDtivYSAbc5FUCUpnGJPKIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ElH1ZUbu;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D858606A69C
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 07:15:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D858606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ElH1ZUbu
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-386b921f2a5so1046164eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 23:15:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796109329; x=1796714129; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yD2LieBDNOE2qFzbR5ORA2DRGXbir0sLO1h87YHzRXg=;
        b=ElH1ZUbuupxfkP1LrGJaCyiCgo9jyx3Uz3ImBmyXb9uLI7CDuwvnXT+PjKLCVmxH00
         yaj1kiEL+fUk20fpebyHbPemiTFIObO0zl+YZUsqhYNX7ogNcmaKAHjM2cdFO/A7uxw5
         EbJNgTor/+vDxxu6Ce4/OMxsibrDm7Xus+5M1NNFnlR2EmdqhpYxnJ0K4S7vL43Rfosr
         rU0wQpJkZWmX34BAeJhNZi8h1Aq7a1UIoaNW/3dcMmoGbTtamxaOe249RNgHLUOitxUo
         lqJqMLSiG0r07GoW/IWp9OsPNkAXI1ejXvoOWnl8EpDgeHjuVt7yZ4sy5RhadXQQhCeC
         PISw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796109329; x=1796714129;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yD2LieBDNOE2qFzbR5ORA2DRGXbir0sLO1h87YHzRXg=;
        b=gsNqM2OntPpiPL66NXvBJCM2BhsKtlJ2x9IpmnIwHgWYIEa5zQYnBt324pKjrA8iqC
         OEcFhywxB8Rt/iM3vLytJCh9mJbe+HgMoZmZQY7hatZHR4K0o4hjAaz8B27AHQySTYN8
         op/aFnbUoJBVSddTQYJtwsNEFuHcrCO4AGmoD5o+k6trFn2Lq/ap+7I/bEagSqi9alfb
         2BLHs9iHEIT4UdorJovS494M22dyc0XHvREhiEO1H8Ul2HLV3eMOVfEZKxvv04yMoY/n
         q3x7aY0x11Du2HPRk0yQoZ1j0cL7knh3VVJsoyvmeErcZyvBRei5mJvt65ZarTRWtL4E
         ioFQ==
X-Forwarded-Encrypted: i=1; AL+hErEE6JU8P2wELIYvyBbGsopP68z70jhtrcEKkd1TEIbpYJRtJePMC8AUZQuGPGpBNnzYLidbwvrdGa3T4lQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/GjxaKRGUdK0wvvrVBmx5Peck4O5eHoBz8N5Y3rmnLbpgD8kl6
	+vT/YIRxfavAVZVa+7gPtg5Ws/waCRGsJzYNG2KYSvlFdfcIwo9buvCj
X-Gm-Gg: AZFdTZeBUCopr2NFVVw/AkXOK9j1Mk4y3AGcBRTR1oeggbprETxcogRJ2awA5wFZ/JC
	OwvxyR+wZjOt9RMFJ8HjuO4qlYRPn/mTXp6k/pGVq77wH6FWwaDmFG21gD0nrWXXvO1mIqiaI16
	EPQ1Smom3qxg0AqzxTfIiGKv852tCv4XnuyM41Ue13Pj4RzQflsLsORTeBJtxIWUOJcmytiUYsE
	EbqLvC4dIsnMJDP6kyTizZsvQk7mlXCyqDBJVcwHaA4XdiVZBNeVndzzbKy+9H0A/p4W3Y01Z6a
	XjZj9HhCA1FhHXK55dYFL36ykdB+Ul0vI/yh9chyE9XEa/2zKf0RACdwkyjt5MAxO7sw/Dcl5uF
	Ccx2B/OquYrSOhVAfzVTqKFFII0XAzgUfn8+eMYQSmKYtXq80kiv2C2+gBDAasPkmfBeAV6ul/k
	3nQrY87CIgCGBsNDwgnfsIMOGuQtgia6JndOl0hhd1gAdSgqn3X3DHoDaCKBcX1F424GxeqqbGA
	NEJquLsrz/N4P0OnDrsdk1TEFIPZ1CuZ1UzgfKXW4qUosqsTkOBCbCvk3vp8VH1wD6lpoKSJHQb
	VrrPVQfD2lrbH3Reihy4VK6j9W2qGdqZl3fznvjiu5gbpUlEyy2vOlh178Pb71UYJrFj5RgdQEK
	o3BMFb/SaAp+dQvLaIWBsbeY=
X-Received: by 2002:a05:7301:6187:10b0:386:a8e0:ac22 with SMTP id 5a478bee46e88-386a8e0b29dmr46256353eec.0.1796109329345;
        Mon, 30 Nov 2026 23:15:29 -0800 (PST)
Received: from ngs-Inspiron-7586.nsolanki.uk ([2406:7400:10a:2b04:30f1:f568:da09:9faf])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd40c5sm129847830eec.10.2026.11.30.23.15.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 23:15:28 -0800 (PST)
From: Naresh Solanki <naresh.solanki.2011@gmail.com>
To: Pratyush Yadav <pratyush@kernel.org>,
	Michael Walle <mwalle@kernel.org>
Cc: Takahiro Kuwano <takahiro.kuwano@infineon.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Naresh Solanki <naresh.solanki.2011@gmail.com>
Subject: [PATCH] mtd: spi-nor: spansion: add SPI_NOR_HAS_LOCK to s25fl064k
Date: Tue,  1 Dec 2026 12:45:21 +0530
Message-ID: <20261201071521.216993-1-naresh.solanki.2011@gmail.com>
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

The s25fl064k entry also matches the Winbond W25Q64, which has the same
ID. Both protect blocks with the BP0-2 and TB bits of the status
register. Commit 3b1fba74306b ("mtd: spi-nor: winbond: W25Q64JV-Q/N:
Fill locking information") set SPI_NOR_HAS_LOCK and SPI_NOR_HAS_TB on
the winbond w25q64 entry, but that entry is never used for this ID, as
the spansion table is searched first. Set both flags on the s25fl064k
entry too.

Without SPI_NOR_HAS_LOCK the block protection is never cleared, so on a
W25Q64 that ships fully protected, erases and writes silently fail.

Signed-off-by: Naresh Solanki <naresh.solanki.2011@gmail.com>
---
Tested on a Tenda AC10 V5 router (Siflower SF19A2890, Winbond W25Q64,
OpenWrt with a 6.18 kernel). The flash ships with BP2-0 = 111: without
this patch every erase and write to it is silently ignored. With it,
the protection is cleared at probe (the BP bits are non-volatile, so
with CONFIG_MTD_SPI_NOR_SWP_DISABLE), and sysupgrade and the JFFS2
overlay work.

$ cat /sys/bus/spi/devices/spi0.0/spi-nor/jedec_id
ef4017
$ cat /sys/bus/spi/devices/spi0.0/spi-nor/manufacturer
spansion
$ cat /sys/bus/spi/devices/spi0.0/spi-nor/partname
s25fl064k
$ sha256sum /sys/bus/spi/devices/spi0.0/spi-nor/sfdp
ad4c59a94e6205cf237f8734d01ca45d67d34ed35404b364595ff420b6259d32
$ hexdump -Cv /sys/bus/spi/devices/spi0.0/spi-nor/sfdp
00000000  53 46 44 50 05 01 00 ff  00 05 01 10 80 00 00 ff  |SFDP............|
00000010  ff ff ff ff ff ff ff ff  ff ff ff ff ff ff ff ff  |................|
*
00000080  e5 20 f9 ff ff ff ff 03  44 eb 08 6b 08 3b 42 bb  |. ......D..k.;B.|
00000090  fe ff ff ff ff ff 00 00  ff ff 40 eb 0c 20 0f 52  |..........@.. .R|
000000a0  10 d8 00 00 36 02 a6 00  82 ea 14 c4 e9 63 76 33  |....6........cv3|
000000b0  7a 75 7a 75 f7 a2 d5 5c  19 f7 4d ff e9 30 f8 80  |zuzu...\..M..0..|
000000c0

 drivers/mtd/spi-nor/spansion.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/mtd/spi-nor/spansion.c b/drivers/mtd/spi-nor/spansion.c
index b1b14ed..9712ed3 100644
--- a/drivers/mtd/spi-nor/spansion.c
+++ b/drivers/mtd/spi-nor/spansion.c
@@ -1065,6 +1065,7 @@ static const struct flash_info spansion_nor_parts[] = {
 		.id = SNOR_ID(0xef, 0x40, 0x17),
 		.name = "s25fl064k",
 		.size = SZ_8M,
+		.flags = SPI_NOR_HAS_LOCK | SPI_NOR_HAS_TB,
 		.no_sfdp_flags = SECT_4K | SPI_NOR_DUAL_READ | SPI_NOR_QUAD_READ,
 	}
 };
-- 
2.53.0

