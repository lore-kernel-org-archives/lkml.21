Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420063;
	b=tMONMXavGZSis11r0BideSDgW3JO5wDWlZFtWzshbWodwC/s+tZED4C2qV2KpeHMF8Q3
	 JuPJNMxqPMtnr91CA0uc8FS32nQFObRkljppXgm5MNbEqnUtchhvR5XTE/VcR97qQCo3l
	 MRb0lPt09OnyxFot+AeEfhyfS412o101JmpW9JSKQfsGqjsT/y4u782qloddqGdju5AT1
	 jnK4bDy2bYLFtaOihJZ6cLDdQ4Hw0QLN2Z4PtW6Wh2RLKO6tHClJKe4oZ4bZJ8pfE4sxY
	 YiKYNchTW5XSckYMn9z4HV2Vh8+o3yVEbY6zMfvT8g8vgD0xcnG0p808INQsDp9opmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420063;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=WzmigwFO6ml19BBlH9gsq5C7TqMlkDmukZRTEnhqlkY=;
	b=hqO37OBadGCs2b4JQsGtR1iLvGQLADqDBIOeRetsw40zxLRcq05QwMptDEnitWqiz/kj
	 39jJFFlc7pSDlFXMWtNV+AG4sV6CCf0jxbLgGp3IWyax5loROvLFdpy0DFfuV7XEiI6PO
	 wxmmXlfrWk82KkZtazpfeUeeP+dyElSQh9/m84MNqC6/ARpbzjYAigzaLYpm05ck0l3G+
	 9q6N7lR4hweuFf6dVQyM8mXmy0lGiNQqa9LwY1y8oqsceuhWoROj4dAP112u6bCUKdv92
	 Zj1j4HG6VW6DAOaP4g7TQ7sr6gYPAvhWAp/PwNE11gWObTZY6sIkOxRO27AV9k3e+zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=e9cRlck7;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2F30606A333
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 21:34:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2F30606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=e9cRlck7
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id C461BC026DE;
	Fri,  4 Dec 2026 21:34:33 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C48AD603C4;
	Fri,  4 Dec 2026 21:34:21 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2920411EA18B6;
	Fri, 04 Dec 2026 22:34:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796420061; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=WzmigwFO6ml19BBlH9gsq5C7TqMlkDmukZRTEnhqlkY=;
	b=e9cRlck7/vGBc3avCvunYpFyqf9JALSd1BZXyTXY1ZbXy5WlrccZmqZJVNlWeT+nGSDFoh
	0v0HyL/uf6gx0gxlN8MKddTQgQXSa9e1RmpRZG7Jv7We56pjWQN8HIX13BB8mQ62js5G4O
	9pXSusz9EfJXLcdxv1rnKlaoIwk+hVnwaZ5GmhceuO+ebS1ddZLsQIlXSFyOmDOh4zfoCU
	w+pEYdInZYvrZCzvWhX6H9wzBSVeEZpRZXVimuN15R/KpOsFj6dfmv7fUWpLegvdRYzR26
	qKV0qLCM2zK4jYkbkWFfPqHLpkc5qGWA7ktmTQ2U0aJPesVMdN1E4N5OhU+G5g==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Vignesh Raghavendra <vigneshr@ti.com>, Pengpeng Hou <hppiscas@163.com>
Cc: Richard Weinberger <richard@nod.at>, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Hauke Mehrtens <hauke@hauke-m.de>
In-Reply-To: <179634951882.74470.11507529546459165045@163.com>
References: <179634951882.74470.11507529546459165045@163.com>
Subject: Re: [PATCH] mtd: rawnand: xway: depend on MTD_RAW_NAND=y
Message-Id: <179642006004.1379194.15270891143241688763.b4-ty@bootlin.com>
Date: Fri, 04 Dec 2026 22:34:20 +0100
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

On Fri, 04 Dec 2026 09:58:38 +0800, Pengpeng Hou wrote:
> The XWAY NAND controller uses built-in platform registration and calls
> the raw NAND core. A boolean controller selected under a modular raw
> NAND core cannot provide a working built-in driver.
> 
> Require MTD_RAW_NAND=y for MTD_NAND_XWAY rather than relying on how the
> top-level MTD directory happens to be entered.
> 
> [...]

Applied to nand/next, thanks!

[1/1] mtd: rawnand: xway: depend on MTD_RAW_NAND=y
      commit: b4d94600dc107471c9b13689309323f25012502e

Patche(s) should be available on mtd/linux.git and will be
part of the next PR (provided that no robot complains by then).

Kind regards,
Miquèl

