Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797505780;
	b=N0CyG3xjPs7KPjzGJYW8d32TptWklTtCZXQUX7R+216ICIjBQkbngA3DER1VZ9MVXsps
	 JcJFMZIEZW3o4dnTe8tEOPsfwx0vClZq2nEaavpS9DfavBNsct8sDlrB6h5ur74UC0Fzd
	 Uuw5fo+Tw7xtO74w3n2Uer6X69oq+YaxHMRfHWWmyT3+ts5iqJPY7stHm6PblvOIvSR8g
	 AFXIhFSU5vroTEpQm18sDz4CJFEi86awh6/bZCi9ihTYvz8EywSXi1RDdKNmFvZoAYd/D
	 wtyfM01s6GfDI7rd32o0VIwH1tyAr/3nWccGtbRhyHKJOBtzhfD7qaBeH6xD5suihHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505780;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=7Qs4b4BdlG3BtWVyl+pcFsb0UDWG37QqNfOvFE20yoo=;
	b=yaNkizg+EjkZkbVoxiRshF0jvEWkr5DRuMUBcV8wejqGN80bMjZCo1iE6QeSsfFb4ytp
	 fVXb4SEA5EvP4XzC/k166MX4Ha+MkBvBW67rqYO3Bgw2pY8MDNBYMZdJtJSCnVKYlYimS
	 xqeLziG5FMGoB+7g6XZgD+U7XxS9uZWhrW0O97wk0auGyO2W8tX1U0azZk9JLbED3QpTi
	 ppBjzqrfhL+SgMZvbWqIEvBx/Pb64sJtl5ZrpE6qPnXEjR6kohipt4XCaxnqBOmXjZqsE
	 4C/IpaVgOctHhvhooe4hbVHTLaqh+b8CviVTvPOOp8wJoPwU1bJib7zrFUB0+ZS25Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=MOT7juuz;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEF54606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:09:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEF54606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=MOT7juuz
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id E5DED4E419FE;
	Thu, 17 Dec 2026 11:09:37 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id AF5BC604ED;
	Thu, 17 Dec 2026 11:09:37 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B649C103C1DBC;
	Thu, 17 Dec 2026 12:09:28 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797505772; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=7Qs4b4BdlG3BtWVyl+pcFsb0UDWG37QqNfOvFE20yoo=;
	b=MOT7juuzsSRPnMq0XK/0TuQNqdBmzoZBmbsmiwAu2hsq35PVwKp+vOq/tZ/Pfcl6NQC8e+
	XBJ+6GvUBuzAMX2FLIP4tHx2lEA+5KRvtizIYfy5+GwrzhIgIAg7Swjib4LVSjjbziBeRt
	68EQlx1Q/UEC8paICk9IBwb+8pFbaqkiFUKXCvWupkUCPLCqmuhnDTIiQv8LjFzIhkO2a9
	XzlqLI09vGFtxeFz/GXdIIrYnv+hG6iEEdVIOkm65Mmz3BRJJkOtU7ED/LJTsSKDzmTCgD
	uPc1Hi/AUK/4Y++4xnGYd0GCIqegde+N94xYwIaJc5o6R37t51EHGaTIrbNe5A==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Adrian Ambrozewicz <aambrozewicz@nvidia.com>
Cc: Kees Cook <kees@kernel.org>, Tony Luck <tony.luck@intel.com>, 
 "Guilherme G. Piccoli" <gpiccoli@igalia.com>, 
 WeiXiong Liao <gmpy.liaowx@gmail.com>, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261210233619.1830090-5-aambrozewicz@nvidia.com>
References: <20261210233619.1830090-5-aambrozewicz@nvidia.com>
Subject: Re: [PATCH 0/3] mtd: mtdpstore: Fix attaching to and detaching
 from MTD devices
Message-Id: <179750576843.91323.530538958852734752.b4-ty@bootlin.com>
Date: Thu, 17 Dec 2026 12:09:28 +0100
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

On Fri, 11 Dec 2026 00:36:20 +0100, Adrian Ambrozewicz wrote:
> While a device is attached, a second device that matches
> pstore_blk.blkdev, such as a second partition of the same name, takes
> the index matched on removal and can replace the attached device's maps
> before pstore/blk refuses it. Removing the second device first detaches
> pstore from the first; removing the first device first leaves pstore on
> the freed device. Patch 1 ignores such a device.
> 
> [...]

Applied to mtd/next, thanks!

[1/3] mtd: mtdpstore: Ignore other matching MTD devices while one is attached
      commit: 22b7dd34e9eb8e591f620e041108ab9e43c6c304
[2/3] mtd: mtdpstore: Do not detach from an MTD device that was never attached
      commit: 0dcbc4d7d551da02fb78fb0a49986795cacbe0f4
[3/3] mtd: mtdpstore: Set the MTD device before registering with pstore/blk
      commit: 187d4ee66cf21cfe9e1706951e4e920e1763518c

Patche(s) should be available on mtd/linux.git and will be
part of the next PR (provided that no robot complains by then).

Kind regards,
Miquèl

