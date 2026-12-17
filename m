Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506747;
	b=cyMpNvZdfBeHsf8GFo+cSsKumNTXih8qwAJ0mzbyPmB6fEh7XZIVwCEu7hcWyHfVNB5U
	 sOUv+Ys+dlvANbik7Kcpvxp8zxMlorJTSWKGJTWdeyIi6wXhii+JQiSJJ5uKQYA5TD2SP
	 lWdtVHbSclPzkUz9JebMrZxqow/BKI9Kenaru0ZMu8QQdTR7MInVky5O1E7lI75XMWCUx
	 lGDdgruqZv9Iw4jhO1dZXP1DIZrDEqEHhTJFyoc6uBXpEz3800uXLf/CLrcxuadzPU/BM
	 fFBnLcl/oUUh3DvMPMrJivyYJKPEX2waJFn+kZu5bW4wOgHrCbyWCVXgmCA5iiL2e7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506747;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=87SpafklmYrEy30y3yMZ7MbyjIZ1nRPRBoBcRwPXU94=;
	b=Tt8hQQnITGJNC2wXuMY6VlZcbRguMDkjmDu2C5VkPJMoThQHUhOaNiNeENeUKBoC5td2
	 8nNimDI2C5bnZFSOMvcMZRFM7txiv2E2R/Y+ssmwsFBAnmvNV/e2z0lTQRvzt2z4oU2gl
	 zTi94XkL2fhIWs5jqZVA+2aMBUyxGTkP9setTXlZJE2Hi6D/E4upguTVwTko4kQuL6Z2Y
	 2XsYb51vVPay4yWwm5CpV1bxiinjvwrwvSuiQOtJycCllR8bfOibPIZQVJnzMPjHCXenk
	 7Xu4XXwEP4A5NnaLk0CJEvBw1UldC5oZfVNttRJetHi8F27xwiHru4SnaeqyVET2sig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=LnL3fAS3;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72D02606A32F
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:25:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72D02606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=LnL3fAS3
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 3FC391A1AF8;
	Thu, 17 Dec 2026 11:25:46 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 13718604ED;
	Thu, 17 Dec 2026 11:25:46 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id DCAB6103C1F89;
	Thu, 17 Dec 2026 12:25:41 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797506744; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=87SpafklmYrEy30y3yMZ7MbyjIZ1nRPRBoBcRwPXU94=;
	b=LnL3fAS3WIA0Iy2YjpL1CvLpt6n0/MfOrVfKfVKYRIro/4N3UHUrwU577jNnahyPR3HNux
	j0dj6I/5kdi1LEsMsUpOjzPNB44lviwH8a6UDL8P76voPVZcR15rvHN9Jt6KPVrl0Zft+H
	LJlUKA03c0+yQXlzHKnGtJSpLCrm6IW6ah6yUdmnoMDHVZbHWbsBErgculc2G8gc/aTPRJ
	6ZHHEfwep8/y1mBgHK9RodD8eNFWIG4WDu6p9OggIxuw8WMiZF2nnyuOEvgtkMknQ6m0gB
	hpkvJnJBancZvHu7nRqrPfBUzoXOB3iuz3n52WHUL/QT77qyNzbt8mK3CrqtOw==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: linux-mtd@lists.infradead.org, 
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Pengji Li <wjjsn@qq.com>, 
 Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261211103629.353092-1-angelo.compagnucci@gmail.com>
References: <20261211103629.353092-1-angelo.compagnucci@gmail.com>
Subject: Re: [PATCH 0/2] mtd: spinand: foresee: FS35ND01G-S1Y2 fix,
 FS35ND02G-S3Y2
Message-Id: <179750674179.120437.9703463820094283566.b4-ty@bootlin.com>
Date: Thu, 17 Dec 2026 12:25:41 +0100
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

On Fri, 11 Dec 2026 11:36:27 +0100, Angelo Compagnucci wrote:
> Two patches for the Foresee FS35ND family, on top of nand/next.
> 
> Patch 1 drops SPINAND_HAS_QE_BIT from the FS35ND01G-S1Y2 entry that
> was just applied. The chip has no QE bit: bit 0 of its configuration
> register is reserved.
> 
> Patch 2 adds the FS35ND02G-S3Y2, the 2 Gbit part of the same family.
> It is the flash of the SigmaStar SSD202D boards.
> 
> [...]

Applied to nand/next, thanks!

[1/2] mtd: spinand: foresee: Drop QE bit of FS35ND01G-S1Y2
      commit: f69809805dd1d20ecd4ef72d60cab62fbefa6dd6
[2/2] mtd: spinand: foresee: Add support for FS35ND02G-S3Y2
      commit: f9d7b11709b3f5dfaabf2c564d93622accfaa333

Patche(s) should be available on mtd/linux.git and will be
part of the next PR (provided that no robot complains by then).

Kind regards,
Miquèl

