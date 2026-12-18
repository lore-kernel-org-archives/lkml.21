Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617649;
	b=rBQU5wiT4z/CbjHoO9lmMqfcEDewvdp21G3tzGkNCPRclP/acDaYCXxRj82Qbf16hn8S
	 51HaotbY+nCtVYQPULcOVANO1Vlytck0NY4Us7/Yva478lNhfUZme6zWAQDbWO6EuU0xC
	 DHFZCwx+FLQfHCH2DKm5BUww+fv0+6FYxSa9tC/y3+7NEFRdh/JNWSkkedoPgXCkJ1tJL
	 IoXwL60yu5EB6zLUsZXcIa5xxSY6oPxg9VguETMbq/BYBs4HpJs7AgzCe7+sIAbG6mng/
	 O3D37A1myRGwUaYZCrTkNZpgyv/EwVfm/orrGOybn0H1d5LP9DRBo+fuH4a7jCffPGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617649;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Subject:
	 Date:Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Last-TLS-Session-Version;
	bh=WHFwtp9YZPNevjLqE3HXy8o2MIxGDHqyq7R4/52/dN8=;
	b=1qCovDw6AMz050RL7F948J20wbAqITJj1tPcC13VA+JCPv5Zdf6mWF0T8X/vVYoygRGJ
	 quuYel1ZVVmKbt/kmjmPU2L48z5Xp1/1c4Aa2di6OSuDuqDqUjo0bZGNJSMngiPnN2IzJ
	 maiRaM7lo3m9q/2OmD7LiHE256n5Ck+6IrwbI3VxNCMENM9YO7k34zAlg41po2S9UCL9a
	 83f3t4fyhNqPFi5lKQjtp/UGzS2o8p+RpDBmNTyuyRFaQsoW2g30EZ4FiMjDEd0uk5el+
	 0MQfBDRwwJx/v2ZzhQJnoKKr5SPVX8i48Y8h9L1FQTGtskmdjf9M7DJtVqnBIV4jHIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=vPEcw0my;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1788D606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 18:14:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1788D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=vPEcw0my
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id ED2171A1B2F;
	Fri, 18 Dec 2026 18:14:05 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id B097D6044E;
	Fri, 18 Dec 2026 18:14:05 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D0957103C11E9;
	Fri, 18 Dec 2026 19:13:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797617640; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=WHFwtp9YZPNevjLqE3HXy8o2MIxGDHqyq7R4/52/dN8=;
	b=vPEcw0mypqHJl1noIrNb7ajgft+/pF8+qRDFj7QHp0sM726zZzEmNxJs0K4cGJrTPD8vub
	wMPJf4WlIlo6rU5+PhIra81EU0nlr/1twpFaiV2P//xsbf+vh2KAlLs9Jc7AjckYeYXraC
	wBt8uQj9sAVCcfZh/x+4fDcoU+0QhdQcSBAHNPj8LJP0XJ9mnQv0d2YKEfymKCmtcUEr22
	jFy02NEyCMA7LvDh7G5JNtEf4h+OxyzLA/yCah0vaa2yi6339HLFU5EhzI6DkT9yVfQK1x
	zHRnWEJCL8IQVBvJzA85MekqAGurYwAIRa/08X3u27v+laFSSmDUMRPeUoPPsQ==
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Subject: [PATCH 0/2] MIPS: eyeq5_defconfig: cleanup and enable HugeTLB
Date: Fri, 18 Dec 2026 19:13:54 +0100
Message-Id: <20261218-rt-eyeq5-defconfig-v1-0-fa76b5d6f1b9@bootlin.com>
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
X-B4-Tracking: v=1; b=H4sIAOJ3JWsC/yXMQQ6CMBBG4auQWTsJLYrGqxgW2PkL46JoiwZCu
 DtFlt/ivYUSoiLRvVgo4qdJh5BhTgW5vg0dWCWbbGlrY82V48iY8bmwwLsheO1YHEq5+bNUqCm
 H7wiv03/6aA6n7/MFN+4nWtcN9KMSxHYAAAA=
X-Change-ID: 20261217-rt-eyeq5-defconfig-dce0d8f4d3e6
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

First patch is cleanup of two lines that are now useless.

Second patch is to enable CONFIG_HUGETLBFS=y which has been tested
successfully on hardware. Note that Transparent Huge Pages (THP) is
another story and can crash in arch/mips/ generic code.

Have a nice day,
Théo

Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
---
Théo Lebrun (2):
      MIPS: eyeq5_defconfig: drop implicit lines
      MIPS: eyeq5_defconfig: enable HugeTLB support

 arch/mips/configs/eyeq5_defconfig | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)
---
base-commit: 94216eff21f294eaabb5bd8fcbc89731e87993aa
change-id: 20261217-rt-eyeq5-defconfig-dce0d8f4d3e6

Best regards,
--  
Théo Lebrun <theo.lebrun@bootlin.com>

