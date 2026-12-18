Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617658;
	b=dh6iz/j995IFwNDFbyh7x99jMRhx2in2NTLAlKUG+pKqWQ1Iw9rQt5i2JU69SADSzDAn
	 UVptUWc9TFHiXjcDFOUdYq5eR2iY1FcI76gSedphsVtlKwOsID/m7dkcX08uP0iFZ7vox
	 VT1VHFSINR3xrSzXh4pKZM1lsomJxn65g0s1ICzQmg0pMnBVgvvQPzPb/IOpRKP2rPBWW
	 wzwU3uM7xI32ufpr4IFv/jAT2PK11F+NS/ORZmZFq9NVWR1YXLLBK5DC5Zcasg4r6CtSK
	 lkOkJxpaL5eCmQYooMZE5T2dXemG9ef1v/R4gaKDS0eF3IZpg02eOxpnZzQYaU3WzeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617658;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=es0JR39mTF2hL7hnI0gFkdfAIh6kdZwhiVjZrtRcRZo=;
	b=DFa3irmUBNgiZbqWtBHNH+I3rfST9Rd7wiSCtwYXNWLT4FPELpvvO62VsfFlbozeGgn+
	 MJWAEd+Or+gtxDxIR5yX2HvHjfXrydiy2pvsGexIpk1xnQBf9NQOlXbiFmE6sv0wewdaw
	 laRBVUD9AlgXRcxBxcggoRFFnNTTdB0km6195on+3eZ0Q3ymfB+Z5leLJB2dBX/J15t7k
	 zSHTQ31guT1HgHooARTfWT510Wrk8j0VvJt4PjfS8/AGmiUqGZS9yU3768BWlSmxBtS6M
	 B2bIXEUdqn8o1itYgg4jDmunFburlYLf1fh8LV6AlCzd73Vn4dUg00UhFqauv8Zea5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=2m3jAQE4;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B302606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 18:14:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B302606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=2m3jAQE4
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 3B3161A1B2F;
	Fri, 18 Dec 2026 18:14:16 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 0B0746044E;
	Fri, 18 Dec 2026 18:14:16 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 5EB3E103C144F;
	Fri, 18 Dec 2026 19:14:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797617651; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=es0JR39mTF2hL7hnI0gFkdfAIh6kdZwhiVjZrtRcRZo=;
	b=2m3jAQE4K4QEzy97h0PhUk9t1Df4+1/km+9aprs8OUVdQtWlP4jclJcG5gU6ATE7qiqI9q
	/iENlwI+M1YRWfWOanuIU7TWj/TPG5s9jIXAp3pyV4KgXa2y2gX0RnZ/uGf+KIZhbB2GZX
	rY3xDKwJ/SuadABxZdkmet5FxVCeJ7TND1CiPEhjgsUNVhBvfxl/iFHSYh2GZ5f9y3T/PG
	iPbWKO6xCHWtj/ZQnCs8gaOmNZX51xAtar7kPAIC2ZzVvJLkxgp9IgmGOrZMdgPF3jTzX6
	GRToAdKzYWvHSNBg6BrjKucEyib7tizPVqjeBfYAA+beGPt1Brvxco62ZwwsEw==
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Date: Fri, 18 Dec 2026 19:13:56 +0100
Subject: [PATCH 2/2] MIPS: eyeq5_defconfig: enable HugeTLB support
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261218-rt-eyeq5-defconfig-v1-2-fa76b5d6f1b9@bootlin.com>
References: <20261218-rt-eyeq5-defconfig-v1-0-fa76b5d6f1b9@bootlin.com>
In-Reply-To: <20261218-rt-eyeq5-defconfig-v1-0-fa76b5d6f1b9@bootlin.com>
To: Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
 =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>, 
 Gregory CLEMENT <gregory.clement@bootlin.com>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Tawfik Bayouk <tawfik.bayouk@mobileye.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

Enable CONFIG_HUGETLBFS. EyeQ5 uses 16 KiB pages, so the huge page size
is 32 MiB (HUGETLB_PAGE_ORDER = 11).

With this change, CONFIG_ARCH_FORCE_MAX_ORDER defaults to 11.

Tested on hardware; boot dmesg contained:

   HugeTLB: allocation took 0ms with hugepage_allocation_threads=2
   HugeTLB: registered 32.0 MiB page size, pre-allocated 4 pages

However, keep CONFIG_TRANSPARENT_HUGEPAGE=n which causes crashes on THP
faults. We'll see that later (next year).

Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
---
 arch/mips/configs/eyeq5_defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/mips/configs/eyeq5_defconfig b/arch/mips/configs/eyeq5_defconfig
index cfb838079d59..d939fa2ec973 100644
--- a/arch/mips/configs/eyeq5_defconfig
+++ b/arch/mips/configs/eyeq5_defconfig
@@ -97,6 +97,7 @@ CONFIG_MSDOS_FS=y
 CONFIG_VFAT_FS=y
 CONFIG_TMPFS=y
 CONFIG_TMPFS_POSIX_ACL=y
+CONFIG_HUGETLBFS=y
 CONFIG_UBIFS_FS=y
 CONFIG_NFS_FS=y
 CONFIG_NFS_V3_ACL=y

-- 
2.56.1

