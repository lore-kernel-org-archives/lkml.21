Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506779;
	b=ocE3xlM36tmDa/mwGvV/nq3Knbf9geVr6FH2svH2ViHm03rdRlpuVDlCAWa8PWe6p4U2
	 832bgDbjjAyuAF0W6XAMwngo12vJINUYqujEX5WtGFY3ca0+tsY7VgtnhVBgx6i8KoUb0
	 I6YZ70RL8V4dPQ3lw7GojU5X03YzuuVZp/3bdpQnVODBIOkhHeXWJzNGsFthadkNbmaD2
	 VAOcOlLfX1Mq50buj0KY+oSTK/Gv7zX4A/odwWFdIH79LSrZN1hC5Y0RNnmn8aCgW0E9w
	 5u5ne5Lsjxki0NSqzMVBnDZC6gCzIXDwAPcLQDCUVHGNWgSg+nnMS6dIHINvcpeF7BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506779;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=kZgVPQHbQGpDIyhuyYHVuzQrQ8qyyqiUrckeXS11o50=;
	b=CEfcI6v+sLGz3jAQwlRti2Ij6E0iwbzWi6/uHATv2DvZPrT/qdyeVmQwtOvU1GfHxu3x
	 pz8DW5S8viUya0qorSsjb11YdIjuzGvcIUh/wq9ru/6UdY1CwXT2C0kuo+DbTmf1TpMp0
	 XknbPHqZmwcQMkxMz7GQ0x6cM7dRHJt2Nuc6StADSoIp8zWR/gHIL+CthLU6jL2Xj/ZM/
	 dUb2Q59rkLSBMZi984Y8NClZyyUbufctZNRPll+r3/3p7LTC1BCsjuXOLGavcpbZnsgOg
	 hhun5prVSJsBl50/eFA3KQIuH/2VARJF5MKyt9Y2y/K3rw+r6XXuXD4ixQ4YJYPnpoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=CnZlojbG;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8774360A2633
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:26:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8774360A2633
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=CnZlojbG
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id A7F88C072A0
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:26:34 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 2A824604ED;
	Thu, 17 Dec 2026 11:26:17 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 20E24103C1DBC;
	Thu, 17 Dec 2026 12:26:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797506776; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=kZgVPQHbQGpDIyhuyYHVuzQrQ8qyyqiUrckeXS11o50=;
	b=CnZlojbG7r40eMtWippM21Y9fExwwLRsgI1htDScCJeN4HDGmXweJEKEwy55mjuVn+oXWz
	wPISzNReT3V7BEsxrtlY1rWcyQNmXBNW9DpY25SVtTnwyC287JCqAD8Q6aXRUwwrBthliB
	ypdrcaNQcN5GCFLpz8AFZgNyM1G3bWbgqGhxS6FLoLLs3MS3FmtwTE8l8vS1lEo6WhUtLn
	ChJbq/FlXNVolAST64JLYJJxOv9BW1GlhIvGJElRZMkURcYsbAYOHGo+u974CYz7u+a2wX
	FYMAQVnOgvPHWKTgKSQOjFISBVBMi0wRf5V06Fxp6Ln4TQMTjVH24K3Cv9hnEA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Alan Yeh <me@haeimalan.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261216-f35uqa512m-v2-1-66eb4f44d35a@haeimalan.com>
References: <20261216-f35uqa512m-v2-1-66eb4f44d35a@haeimalan.com>
Subject: Re: [PATCH v2] mtd: spinand: foresee: add support for F35UQA512M
Message-Id: <179750677502.120437.17315949644673117529.b4-ty@bootlin.com>
Date: Thu, 17 Dec 2026 12:26:15 +0100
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

On Wed, 16 Dec 2026 23:25:52 +0800, Alan Yeh wrote:
> Add the FORESEE F35UQA512M, a 512 Mbit 1.8 V SPI NAND used in the Xiaomi
> AX3000E router. It is a smaller F35SQA001G: 2048 + 64 byte pages, 64
> pages per block, 512 blocks of which at most 10 are bad, and 1-bit
> on-die ECC per sector with the same status bits and spare layout. It
> supports the same x1, x2 and x4 cache read and program load commands.
> 
> The entry and this description were drafted with an AI coding assistant
> (Claude). The values were checked against the datasheet, and the ID
> against the chip on the board.
> 
> [...]

Applied to nand/next, thanks!

[1/1] mtd: spinand: foresee: add support for F35UQA512M
      commit: 630a59982918082b498ce183416fbfda8854bec1

Patche(s) should be available on mtd/linux.git and will be
part of the next PR (provided that no robot complains by then).

Kind regards,
Miquèl

