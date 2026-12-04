Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796349362;
	b=OrMZ+gVnT/umh2MKN76MiwYUbmxVTdHjWkevqOShND4kB1s2/eobttWMUFC4RCTfoyJQ
	 jykpeEg6qZ+zIZ4pGKvjrERg0L7Tb4vi/jVZavhBJd2FUmOQMwK3k3QlF4H12qmtm+8nf
	 55Xfy9IhDLJXARvpT7S+98RkTVm0m7T1Bg9VIy3k7eZ+Z4j6IbIaf/vwW3GfYQulmfJG6
	 4vWPhWdzVCOGGsU/k4Ns2RID0WJMA1jE4abvbUMwZ3oFkwpGbvFT5CkC/s2RmzW1xpBuG
	 94fQV9Gigct/UG0eg+RWI1MapBFmexLFdgC9g8ZTRcfD1qzqTdMRNtNm4/a7+av836Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796349362;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=l/YEDpmqjZIvUMajA8+6T/ekpAnSPmMVnmaNGSmNRWs=;
	b=Iw75Ovcc78XgY85FEGacax2DCnkJiai+VYal6PSJMTmevFts73Mlw4rRrvkZnR2tBTjx
	 qGWg8D8blfZesA+pIl1+UYy1/38aclPshdimvHGjo4v8j5QveJG1wzoZOTt/O+1A/fqiH
	 a1vJPE94um6ZIe/boXTmbvyiV6SV7bbFkC9qfUC1vzokLcnPdwF/yt0JfUMoaCcYosMFz
	 LdmTUpETsbYXC6puOaDcmbIKVsPBLaEyAn/XXNz6hwMt8EGFZdS75BWMNO3tYl0PMYmFH
	 ShDzmssx1c1oAj2/pL1rtm0gwypw6PXoKWuomVDq9aDYVCtKtE05kXxowvho9PdhPOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=OyQlRt20;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97699606A322;
	Fri,  4 Dec 2026 01:55:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97699606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=OyQlRt20
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=l/
	YEDpmqjZIvUMajA8+6T/ekpAnSPmMVnmaNGSmNRWs=; b=OyQlRt20YW22l+4C9h
	z7fLloip7WCCuxp5aX3FGvib08S3lcE6CmPk+B26M9SGMisK7M43/fxBI4bvO6JR
	ru9Y86phCH/M77r3ROwvSs5BYsylKJdDxA5f/BP2jQs15GfIOsqiMo3An1qXr7Gk
	BhuYc3XjcguZg69EL1vThf500=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wDHr6SXHRJriX7QLw--.33666S2;
	Fri, 04 Dec 2026 09:55:36 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: Borislav Petkov <bp@alien8.de>,
	Tony Luck <tony.luck@intel.com>
Cc: linux-edac@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Pengpeng Hou <hppiscas@163.com>,
	Jan Luebbe <jlu@pengutronix.de>
Subject: [PATCH] EDAC/armada_xp: depend on EDAC=y
Date: Fri,  4 Dec 2026 09:55:34 +0800
Message-ID: <179634933395.74470.15626417286098195338@163.com>
X-Mailer: git-send-email 2.50.1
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
X-CM-TRANSID:_____wDHr6SXHRJriX7QLw--.33666S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Kw43uFyUGry8uFy5Aw1DWrg_yoW8Xw47pa
	9xK3y7Cry8Ja4fArZrX3WfuFy8GwsxXryUKFy7Ga4j9ry7ZFy2vws3tFWUZa4UCrs3A3y2
	v3WFgw1Y9F1DArUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRJPE3UUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7hjMlWsSHZhtMQAA3P

EDAC_ARMADA_XP can be selected as a built-in suboption when EDAC=m,
although the EDAC directory then does not supply that built-in object.

Limit this option to built-in EDAC. This removes the inconsistent
combination; providing the DDR and L2 drivers in a modular EDAC
configuration is a separate change.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 7f6998a41257 ("ARM: 8888/1: EDAC: Add driver for the Marvell Armada XP SDRAM and L2 cache ECC")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
The original patch was prepared with Gemini. Codex assisted with this
review and revision (Assisted-by: gpt 5).
Starting from the ARM mvebu_v7 defconfig, the Armada option resolved to
y with EDAC=m before the change and to n afterwards. EDAC=y still
allowed the driver. This was a Kconfig test using the kernel dummy cross
tools; no target binary was built.

 drivers/edac/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/edac/Kconfig b/drivers/edac/Kconfig
index 4c70729b0d3af3d1edf5aea67a28c2f6edecab66..518730ccd22c7cf6362cfba3cf0304fb36d73c25 100644
--- a/drivers/edac/Kconfig
+++ b/drivers/edac/Kconfig
@@ -477,7 +477,7 @@ config EDAC_SIFIVE
 
 config EDAC_ARMADA_XP
 	bool "Marvell Armada XP DDR and L2 Cache ECC"
-	depends on MACH_MVEBU_V7
+	depends on EDAC=y && MACH_MVEBU_V7
 	help
 	  Support for error correction and detection on the Marvell Aramada XP
 	  DDR RAM and L2 cache controllers.

base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106

