Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506758;
	b=MEyMJqpMiK9LYB0NVbc2YL+CfIvFDZfRVY73KRwH5JpeCgs7pggssEY5+P13VRivDmAY
	 Z8dJkLrT2NYMiKNg52VgoZ08Cm3Ma9t7ZrVD1PTXlzTW/8wi7gxaN+UiiA5RidSAuBsAx
	 HawQsyzpRg5Oi7qXwklBhx6AuJFYYCp3T5jGb0b/gFnCJDJZ3ULD90iPXXeiXg4LdYn+u
	 4DkmV7S8Qx4kJsBVxhBXUYpCmpwxmbHwCJN6kR06gfzhvfDwaCrK23XhD65ocANb6PQhT
	 vXr5BLH3fuobGk28eeEI8icIOMRutPlhGQMSfpoykUjWuCmXwbfhZOi+KjIiLWINSGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506758;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=+PajA1KYuqWWL9xk4LLzUcKJpMQEUp+YuvumBjf05+U=;
	b=HPmitM63l323yyR5bE79l8iPV4+Zaow5rTDQB15gsbxYA7Pj7ISwo8g4z9jnMbf2Zm5R
	 wC03qB09NLAhr+W5gGHVxJQl5HSTHiwNFzathkgfB6ClbCRDQomCA/tAweoRGKvL00yES
	 3v5GbjYwzXc9lde5FqzWapfQm4jgOleFICODzK3oTDTewnRxaC8Evg7n8/O8GJzzT+MnR
	 AHxrDjZpfGKoQqFygdhPQwalCvPNmixAegK0kgz8uWEQ2Avy0VuZ5Iw+6Ex6DC6x9zJKX
	 NNpEoha0gl6Ztv70dkiOkU3UZgBESBKYlUQg/XnXEOu9+9W3iJlcf4TuNgIrxX0r23g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=H4MABXfT;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56204606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:25:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56204606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=H4MABXfT
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 137751A1AF7
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:25:57 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id DC97D604ED;
	Thu, 17 Dec 2026 11:25:56 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 652EC103C1F92;
	Thu, 17 Dec 2026 12:25:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797506752; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=+PajA1KYuqWWL9xk4LLzUcKJpMQEUp+YuvumBjf05+U=;
	b=H4MABXfT0ijTOEPFZBJE5oUnH1JGYQ/dfPswaHEqPjK590vM70sxqomGKttqrM+Tkg4vBs
	CUCUMDuLcc/+3wQ08+eAHBC/vVPZZCM5jENkh/pswnqizohN4pXCv0mcq4oqsF6WvNqF+5
	VcV3GaVjkPANVIQo510pg5rdOalrReGAip0YL4ZQ1xQ9v8jiJQiyHB1+RA+X9/HT8/oVbf
	jvsjjH1pToQ/rWZpD9UDmgbPe9vx+mleolBZ/OYgg4feKkYIuG6V/btyZnNtbJKgrjVDYq
	3hWQPkQEDzrDzsMicZfiQ9oiMlF9md0uIIyAM0vgV8Ul7LjfS22VQ3C0mBBH2A==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Vignesh Raghavendra <vigneshr@ti.com>, 
 Yuansheng Yang <0xbeac@gmail.com>
Cc: Richard Weinberger <richard@nod.at>, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261214083424.3846701-1-0xbeac@gmail.com>
References: <20261214083424.3846701-1-0xbeac@gmail.com>
Subject: Re: [PATCH] mtd: nand: ecc-bch: Clear ctx.priv when freeing engine
 configuration
Message-Id: <179750675128.120437.13881658186275744766.b4-ty@bootlin.com>
Date: Thu, 17 Dec 2026 12:25:51 +0100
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

On Mon, 14 Dec 2026 16:34:24 +0800, Yuansheng Yang wrote:
> nand_ecc_sw_bch_init_ctx() assigns engine_conf to nand->ecc.ctx.priv and
> frees engine_conf along with its internal buffers on subsequent failures
> (such as nand_ecc_sw_bch_init() failure or OOB ECC layout mismatch),
> leaving nand->ecc.ctx.priv pointing to freed memory.
> 
> Callers such as raw NAND drivers that invoke nand_ecc_sw_bch_cleanup_ctx()
> on their error path then see a non-NULL nand->ecc.ctx.priv and trigger a
> use-after-free and double-free across engine_conf, bch, req_ctx, and the
> scratch buffers:
> 
> [...]

Applied to nand/next, thanks!

[1/1] mtd: nand: ecc-bch: Clear ctx.priv when freeing engine configuration
      commit: 0937f4b6d151899b71139facbc0cb0c3f447cc1f

Patche(s) should be available on mtd/linux.git and will be
part of the next PR (provided that no robot complains by then).

Kind regards,
Miquèl

