Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813384;
	b=J409zaG8FbeDh7qNQgO5nf635+LtQGJj9rrCHh4qiuCYDu0LocFFlU4p/CC3F/Xe8MH+
	 RASoawh4thX87HqWzwMtSDZVbfQbyJCKOvV4oQkPPMcswUyLt6eNLsHrREhn09G34sVD1
	 sNAsKLqpWsLNk2mO+0/Gro2LICLK3dNUOMHkBaNsAzkN/clvZzuWP1Rz0NeTvzGoMX+6K
	 6n4wk7zYY/p+MqC/dpclmT5hzzyh3t3xE9U+y/86w+ydrsON2RtqFW1rjkbmbqXtMiA39
	 4xjCZHsAj9vJr8cffnNaA0+dJQ2FmXaKtPE/1kzu1iewK8rT3riswDTfV3bndstmkYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813384;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=Gcr5Q5J3yedt/iorz2UaYt6hhsvqQtu8vq1RBOag9/Q=;
	b=BSeYJiTtVI2UFdTZcZFSgPX5X3ThoRB+AjktSq5KIXlBy4SacEFYVb1n/0EjPFV3q8GQ
	 kAmmwHxX4/H0LAup5lrxGqGErkqi3eYlgLH/uY5nPpCo5MA/R9+v1CEz2rtGrJO+1XFfw
	 o5Jc8ZdfPizTmeKnpa4M246bJd32zamX6+/6Rjqj27fEO/kTRThYyVUo3qdFxu2eK91u8
	 MCxOfanZeh5YXVhBq4kj2j/lMBXpAzP/0pkN7+85uqaDGRzbkXRE7u1VXBaB6uE8l5osY
	 IyjwLL6knW64BMitUsTMXnexMtSFNuMgmzgKC1VOyYPeD8bncXcZxFWPKeU22s54f4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=g+TbsDrr;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB6AF606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 10:49:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB6AF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=g+TbsDrr
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 82493C08C9F;
	Wed,  9 Dec 2026 10:49:55 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 50AEE601DE;
	Wed,  9 Dec 2026 10:49:41 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9665011ED0930;
	Wed, 09 Dec 2026 11:49:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796813380; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Gcr5Q5J3yedt/iorz2UaYt6hhsvqQtu8vq1RBOag9/Q=;
	b=g+TbsDrrig58ilbYTFqdTkYZl1Xjvh1Qrpw5TS0dk2sepo5VtwpV0KDlE7BhgBXrxJ1UkH
	uGWTxOcjKtIesz7PoPCU661PBpH/y/5d77DoeBOzowf37lvsuP4CWhn7CyDzbcG21aCBSm
	eGr3ImPar/NPeXoA85tYLicnaVkedYlBS8QyyO6wdjpSF7FmAPTPGECQCu4+UbY3YHhUJs
	WC+X7InKA7FvXgg9/wIA27XzD2bnPJfNQvrB+9u6Q1oSyL2UCFEvyqGq2d3GTnaagrTF8J
	YxCIBmwEtQednq26FqnnxydPGa/xoQ17eR2t3PAgFTvM+i/VbApCVfz1GtlAoQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: richard@nod.at, vigneshr@ti.com, Orgad Shaneh <orgads@gmail.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 lkp@intel.com, oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261207192032.1839464-1-orgads@gmail.com>
References: <20261207081122.1626801-1-orgads@gmail.com>
 <20261207192032.1839464-1-orgads@gmail.com>
Subject: Re: [PATCH v2] mtd: cfi_cmdset_0002: point() only through
 map->cached
Message-Id: <179681337719.2394714.10900429171974972380.b4-ty@bootlin.com>
Date: Wed, 09 Dec 2026 11:49:37 +0100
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
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3

On Mon, 07 Dec 2026 19:20:32 +0000, Orgad Shaneh wrote:
> cfi_amdstd_point() hands out map->virt, an __iomem mapping, as a plain
> pointer, and sparse warns about the address space. The warning is
> right: the caller reads the pointer as memory, and a linear map with
> the simple accessors does not make that safe. Those accessors read
> map->virt with memcpy_fromio(); only map->cached is read with
> memcpy(). On arm64, physmap maps the flash as device memory, where the
> unaligned loads of a plain memcpy() fault; on sparc64, sun_uflash's
> of_ioremap() returns a physical address. Both pass the current test
> and probe AMD-style chips, so a jffs2 mount there now faults where it
> used to read through mtd_read().
> 
> [...]

Applied to mtd/next, thanks!

[1/1] mtd: cfi_cmdset_0002: point() only through map->cached
      commit: 630e1e5cf3bade3432d839c464b0b26997e98d3f

Patche(s) should be available on mtd/linux.git and will be
part of the next PR (provided that no robot complains by then).

Kind regards,
Miquèl

