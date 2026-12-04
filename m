Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796349288;
	b=bIZ1j2IbT7uL2Lu5d8SRuVD36zudeU5dkadh85VTVEbQ4RLCkLr0vTW+pTjhkfTAG9Ug
	 vQlMrG6nSBxW17U6Dgiiq1G4EMdMpq5eC8L40BMuZwd6C41PVN9cfWzl2LnrkVNTGcGNh
	 P7j7rfTVfIoxNAOPYJ5sp2God1alV2PjWB7yS8k6SasZ7MPxH6s9mI2XGqz3rWdaeBSfv
	 uCLavBXmUTuz6JdF/YJ5kI77DF+6b+GVl2fKR/Lwbb/+CFpbNaVJojE9WfaYXPdmtuPjT
	 KGl20uSoFhJEgdAT9vmmyP4i3bWsnR4JNY2OqZ54Gr0sIvZvKtT/R/ndkat1+zg/MEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796349288;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=6PmY3SUzp9oMWsaeLV7nMzk+LcQfQE5F2o1bxrHL6vs=;
	b=2RFtvj3YObRj7oX5hChOr0bGwinGTJ45fHzoLTmSVWPEZjz5rutk6af1M6qwYIIi70e1
	 jZog5ooJZDuTlDqjJ7IBow/afcqBsR5qrf3A9M04fy++DvYXwA+oyB5ZaYpjmw45Ptu7d
	 +6oj16LWcOlWSh5BUqWE0/29bg5cVrlfLASCM5w/RvewoNSPMnEp5cb6iTzro++4cWyPs
	 9uCEA3E2rpZw6jUzZksKgqjaleB6V4I9NGW8DsdoX+jOqRqi9TghNCJ4a+EjdL45e6yky
	 YDcCgsE8fYptKct4Tfq7D9pg4fQhAMXnxGmStQe90ySNZ+Nt+rZ3/o+hH8a8vDSjUWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Gz5qO3P6;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B55D606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 01:54:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B55D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Gz5qO3P6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=6P
	mY3SUzp9oMWsaeLV7nMzk+LcQfQE5F2o1bxrHL6vs=; b=Gz5qO3P6eC60TovZZo
	7j5nc+y6bg9Gk/NBpx4oZFuco4k2Wt6m6+dwkFUq5jHEN0NzjD+tRDNS5VSBqaCW
	U/RdJ1vfYn25j6dA/JqjurxYN7MkKhXjsoJmL2lkPDLTeCS1z/XCncJDXI+AGPSa
	XJwOVJ5UWrHa6/wdX1deRZbNg=
Received: from localhost.localdomain (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgDnrzE1HRJrkSnUJA--.56135S2;
	Fri, 04 Dec 2026 09:53:58 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Pengpeng Hou <hppiscas@163.com>
Subject: [PATCH] mtd: parsers: bcm63xx: depend on MTD=y
Date: Fri,  4 Dec 2026 09:53:55 +0800
Message-ID: <179634923561.74470.5343395292020239968@163.com>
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
X-CM-TRANSID:PSgvCgDnrzE1HRJrkSnUJA--.56135S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7KF48XF4xAr48Zw18XrWkJFb_yoW8GFWxp3
	93CrW0y3y7JF4Fka17CFWIgrW8Wws3ArWUXF1rJw10va4rZry0vrnxKrW2gF98Crs7Ja43
	XrWrW3WqyFW7ArUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRppBxUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7RazfGsSHTZVGwAA3o

The BCM63xx partition parser is a boolean suboption. Selecting it below
a modular MTD puts the parser in obj-y in a directory entered for
modules.

Restrict the parser to a built-in MTD core. Keep the existing platform
and compile-test dependencies.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: b597cc75f7fe ("mtd: parsers: bcm63xx: Do not make it modular")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
The original patch was prepared with Gemini. Codex assisted with this
review and revision (Assisted-by: gpt 5).
On x86-64 with COMPILE_TEST, Kconfig previously accepted the parser with
MTD=m. After the change it was disabled with MTD=m and remained
selectable with MTD=y. This was a configuration test; no target binary
was built.

 drivers/mtd/parsers/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/mtd/parsers/Kconfig b/drivers/mtd/parsers/Kconfig
index da03ab6efe04c6ed16affabbdec2dd7fa7a3eb17..24302c37e32b76a0a5af22f03d5a6bac79b9493c 100644
--- a/drivers/mtd/parsers/Kconfig
+++ b/drivers/mtd/parsers/Kconfig
@@ -8,6 +8,7 @@ config MTD_BCM47XX_PARTS
 
 config MTD_BCM63XX_PARTS
 	bool "BCM63XX CFE partitioning parser"
+	depends on MTD=y
 	depends on BCM63XX || BMIPS_GENERIC || COMPILE_TEST
 	select CRC32
 	select MTD_PARSER_IMAGETAG

base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106

