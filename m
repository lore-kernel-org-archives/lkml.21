Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617653;
	b=UmuWx7TUdzxV2Y8Kf+KLpv+7BrWzjGPpVYxARTdofF/NyijC/Sitxdr9yi/0n6+zQAfa
	 aNbeAE+3Atx9lOpo3acqUpS1/1BBdqrikW89olluKk4ZyVFL1RgZC/t2Ps7fJPZIb1aXw
	 empVNDM4znjoWUVEgkl/Q6J/yawCQXXceKBOydMOkhy09WcAE8aVc89XmRS8n+wmgNJlw
	 jZLdXlOq0oe/MFwKibAwi2XfrjyBi8QADbV6DdP7AV1E84FwxDhcHupB2RXnRIWI/efF6
	 jYKywQ/NABryNGQRN/QDZCjkgqmICBaCpfUT6EI4Mdsa7fOo2CfHY4NZRbxva8+iNVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617653;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=b/vDHVAnq6nEdDOQLkBdDlJZild+UYu1etuMNJ9F+nU=;
	b=TXQtmMSAIEzOIucToBl4hiFj/VVU0vH6XW/2JkvpBxFFNQC+B8BgwrvhWGhnmBlGKugw
	 Cst7gn59IoG9EcX/elnON0Nh3Iquha8x49IziyP/BftBzrXDW5YdPoInSurpB8aduqOYg
	 HHJDtP9GT2NkPS4vv7keUUU54qzBgt47g3rhDF9G012SdCWlguClVEtl4jBlke8BQFLuJ
	 l2t8v4j7v4R4m4u2wYUMllodKgjHc19C0ECRsBnyfRoyzlePNBxl2r/XyA7C0dFkkxjx+
	 5FdASaj3gOMWdHYnyFE28CBkV7sRBuvCCV0sK0NouAiJ2cVqX/QAnUipJ/Rsiu0uYJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=17R5cPhR;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28EA1606A690
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 18:14:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28EA1606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=17R5cPhR
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id CF49DC072BE
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 18:14:28 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id BCF0E6044E;
	Fri, 18 Dec 2026 18:14:10 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2176F103C1B77;
	Fri, 18 Dec 2026 19:14:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797617646; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=b/vDHVAnq6nEdDOQLkBdDlJZild+UYu1etuMNJ9F+nU=;
	b=17R5cPhRhw4rnDxjPYjpUCIACpUs1wAqFf04WJ6LbuknAqzJyD2MIl879MyKl+MJQJlMgR
	rcXKdURNvq7i7yBy42c16pUSVR4h0Nab3dXBe7DGEpuz8swPVthR5wpVCtM8k1lK01sFS/
	8Io8LVX4/XeTj4kgLSs0lzvE8Fn18uBo5yFTK9J7FOPC7Av4vTw5RIlcGVfcffh6VO27L1
	zxnJUzniUJkwbto7hy7D2+ctWE7WWDbG42Vih+VIM6E573XqYcHcyYQEnzZz0tsdoNvSjM
	7lCU/jD8tEDUXLFAnXwX6waYTJ2aR+zQAs2jWbJKh7sxpDSptpv3y+5Xl7fUuQ==
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Date: Fri, 18 Dec 2026 19:13:55 +0100
Subject: [PATCH 1/2] MIPS: eyeq5_defconfig: drop implicit lines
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
Message-Id: <20261218-rt-eyeq5-defconfig-v1-1-fa76b5d6f1b9@bootlin.com>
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

Applying the defconfig then saving it immediately gives a diff.

 - BLK_CGROUP is now implicitly selected:
   commit 7693e1350b06 ("memcg: make MEMCG select BLK_CGROUP")

 - NFS_V4_1 does not exist anymore:
   commit 7537db24806f ("NFS: Merge CONFIG_NFS_V4_1 with CONFIG_NFS_V4")

Patch was generated like so:

   ⟩ make eyeq5_defconfig
   ⟩ make savedefconfig
   ⟩ mv defconfig arch/mips/configs/eyeq5_defconfig
   ⟩ git diff -U0
   -CONFIG_BLK_CGROUP=y
   -CONFIG_NFS_V4_1=y

(Sorry for the weird git-diff, checkpatch complain and advised against
inserting git-diff formatted lines in a commit message, even when
indented.)

Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
---
 arch/mips/configs/eyeq5_defconfig | 2 --
 1 file changed, 2 deletions(-)

diff --git a/arch/mips/configs/eyeq5_defconfig b/arch/mips/configs/eyeq5_defconfig
index 6688f56aba1c..cfb838079d59 100644
--- a/arch/mips/configs/eyeq5_defconfig
+++ b/arch/mips/configs/eyeq5_defconfig
@@ -6,7 +6,6 @@ CONFIG_TASKSTATS=y
 CONFIG_IKCONFIG=y
 CONFIG_IKCONFIG_PROC=y
 CONFIG_MEMCG=y
-CONFIG_BLK_CGROUP=y
 CONFIG_CFS_BANDWIDTH=y
 CONFIG_CGROUP_PIDS=y
 CONFIG_CGROUP_FREEZER=y
@@ -102,7 +101,6 @@ CONFIG_UBIFS_FS=y
 CONFIG_NFS_FS=y
 CONFIG_NFS_V3_ACL=y
 CONFIG_NFS_V4=y
-CONFIG_NFS_V4_1=y
 CONFIG_NFS_V4_2=y
 CONFIG_ROOT_NFS=y
 CONFIG_FRAME_WARN=1024

-- 
2.56.1

