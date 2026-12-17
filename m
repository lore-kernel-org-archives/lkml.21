Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506733;
	b=QMUbpUbo+8sZsJfksZSexXL1FosHvyGaP4cLzBMeZoeAfv7mOrv7wU4lBsc+k8TUYjRN
	 LoMmL+QdoFvFsPiI5nNBCJ4OQAP5ofnkT5YAZkKv8pcK2z7AtJhcb/5PQD4aTUZPrvxKq
	 udybBLvp7T1uVkKyx6wlifEAYw6Wk3L9VO9h05HFZbUPgOnsOhPmEg6tXwGg99r7McJbi
	 FS6iML6Mzt/LAOQP/dbhLZvPuxpFl/5blVI5TXDmk7OzCVtz/Yi8859UH4Oh+U7c2XUY7
	 Katcx3w2xBfeHI3SB6xY7N2+eE8SBZZXWj/uRS4nfmBgzoYDQKf7DoBGuOOdGqOa0hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506733;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=t+4u95ER84/IYjNA8cElbAPZfibFZG2cpOrwp+uG0sE=;
	b=gNX59ndHjXtE154Pm99Gw7PP74/do84qgopqSfmmfsMQ/TMo9AI0ksPtS242zLjqPK0S
	 jF9quBkSwoDA45iiGE1dgrp0i0gj3JDH4IsUny5769Uz2waiIxbV+rOd+iXKhtTW9Vu7d
	 WKqarzDSEdK6qRCZnuC/i8chaVYmm6b1eCXZm/yzBhN92XpuMpATMhwBBLdOtPu9VOuOW
	 urCLDo3Vb1jkNtmTAdRD8szVS5kDiCRwQ1mW1WODBwfMwdUcaiDdPkQBktl7LKzRpkTeX
	 Pz7LizlUBsmA7u+YIhvL9VlJyDMSEt2dDCfqglsA9YbbrDltVx7xYAzncm75XxB0HQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ms7jomm5;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FE59606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:25:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FE59606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ms7jomm5
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 000484E4198B;
	Thu, 17 Dec 2026 11:25:30 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id BB2AF604ED;
	Thu, 17 Dec 2026 11:25:30 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2D6FD103C1DBC;
	Thu, 17 Dec 2026 12:25:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797506726; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=t+4u95ER84/IYjNA8cElbAPZfibFZG2cpOrwp+uG0sE=;
	b=ms7jomm58YL7b9DkhkP1PkKiwQXgF1jzAuTMc9Vaj3S4et+oY5VHdf8D0Q435Rt83rij80
	KwWb1MuAvvUHex+3OHghZ58ri6eijEeEXhxFAZpaBfkhqobzqPnvHaEeaJaPt55e5G2G0W
	ZvKjQNrWmN9nx37bSCvJHSHg80Qe1gH109lg2c3gy2X9AwcRtHTzNOIt96fpm/YJFMNLe9
	uvxOvpIKoueLWa5aYdMz+h1OnTCoReBATV1tecjsBw8p1NPdi5QK+meECyTmHTCZzxnbnA
	K58ltjYK0zJtb3rJ67YJ5dtnPOsPylgPZ6P6SjgffEr7Aj24OSYghhmIrzsZ8w==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 James Hilliard <james.hilliard1@gmail.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261209-submit-toshiba-tc58nvg1s3h-id-v1-v1-1-c783ab628c0d@gmail.com>
References: <20261209-submit-toshiba-tc58nvg1s3h-id-v1-v1-1-c783ab628c0d@gmail.com>
Subject: Re: [PATCH] mtd: rawnand: match the full ID of the Toshiba
 TC58NVG1S3H
Message-Id: <179750672399.120437.7478731562428941854.b4-ty@bootlin.com>
Date: Thu, 17 Dec 2026 12:25:23 +0100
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

On Wed, 09 Dec 2026 13:39:05 -0700, James Hilliard wrote:
> Older Toshiba 2 Gbit SLC NAND chips return the same first five ID bytes
> as the TC58NVG1S3H, and are therefore identified as one. The 43 nm chip
> on the Seagate GoFlex Home, which returns 98 da 90 15 76 14 03 00, is
> then set up with a 128-byte OOB and an 8-bit ECC requirement instead of
> the 64-byte OOB and 1-bit requirement the Toshiba extended-ID decoder
> derives for it. Data written with the previous layout can then fail to
> read back.
> 
> [...]

Applied to nand/next, thanks!

[1/1] mtd: rawnand: match the full ID of the Toshiba TC58NVG1S3H
      commit: 66eb84b3c4722060ea9f2ceeab568ce3c199a848

Patche(s) should be available on mtd/linux.git and will be
part of the next PR (provided that no robot complains by then).

Kind regards,
Miquèl

