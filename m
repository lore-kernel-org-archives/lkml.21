Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420021;
	b=g5tSu1sf71fSQLF1cduFN39JxeEHBv+zmdeGiFoNZfuuXLlHhVndMCJRsmKyQY3sNpaI
	 uEicmm5aaaHaY+lFqsl9kGjIgyF+k4NG1/TC+LH9n7/vunP6Qs75F0oXWTFIm1CARdMt9
	 t4G5k2uLDGX9CcYdv4iTIet9rOrUHjLmTr9EZfnK2ydB3l8fudINRquWYySgAJb1TYRBA
	 IGmCF+zpZJK+094ErzH5YEDagKP4JbLOr9B4cKSZIeYBaMxZonuheZ+TvrXh9pcroTiGs
	 CS9sXdSt5EyNtILBb4Udh83E+vGguQnhSWdd68iY+/pr7zfz3WMHOFSyFCufG9JeQ0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420021;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=NN4dPTk9rymI5FCbbI64I5OD87G7QyKvrdCABSG4WUI=;
	b=fr+aRli2RcsPNHtV6QnFP8fgcym5ru4uQO+59aBE/f6s7Aw7XHbmz/GPUZFtscpMKeq3
	 x/loGH6NFeQAv2GNM82gBn9nJ97oVrRaF7xTu2+tKdy62h+UOu1lRrze0BGFas9/Dvhv3
	 zkal4dPilMUhpPC/g1gnB21+4dm5JgZE1wHt7cJNeU66XZMumJLSaFNSqWTVarltGiLZ7
	 6fR8p3R75YrJlnvdDHqUxvH6En0EMRRFNiKGQx0a9abn6iOb+3yCx+ZZWivMwJHilX1XP
	 QFxTAnKp44CpYhuebCzhPWzcSMBP324SUg30XMshf7pKIDvpjZj6fWu0H02RUD2GTLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Bn0Yyk3M;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19FCA606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 21:33:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19FCA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Bn0Yyk3M
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id D01351A1941;
	Fri,  4 Dec 2026 21:33:39 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A36DB603C4;
	Fri,  4 Dec 2026 21:33:39 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E466011EA18DD;
	Fri, 04 Dec 2026 22:33:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796420014; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=NN4dPTk9rymI5FCbbI64I5OD87G7QyKvrdCABSG4WUI=;
	b=Bn0Yyk3MhgCO50gIaJA0ieZnmZl7O31Z7Y1uCoXIfOnD1Q+kdZgMY3DOVx7x5GcyfPFJWg
	saa6M/6sDpm5xSmRIgaMxKleAAAHNVilGI0V3VklADDmn7KjMEiUR5vv6KqAYPXldkpZST
	hzgCI3x5YMTbAy2R7gP0HkR++80cVp4NOa2MoqwLNlWBsemKGyLdcZM+0zcZRFV7Fmb9uY
	d7raPy7QHgdculkWXvmX/hRGoanGZKgx9UeF7hSUPIk8Obd301bALomKvtko8os7VclEoY
	2hUIc67sHXRJFBv/+upsva5uSiG3d3KJJnI9yp9h39k2sexJw16MUQn0jbMJHA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Maxim Levitsky <maximlevitsky@gmail.com>, 
 James Hilliard <james.hilliard1@gmail.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261108-submit-r852-dma-timeout-race-v1-v1-1-6b24c6368de6@gmail.com>
References: <20261108-submit-r852-dma-timeout-race-v1-v1-1-6b24c6368de6@gmail.com>
Subject: Re: [PATCH] mtd: rawnand: r852: serialize DMA timeout cleanup with
 interrupts
Message-Id: <179642001351.1379194.13757811487038666513.b4-ty@bootlin.com>
Date: Fri, 04 Dec 2026 22:33:33 +0100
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

On Sun, 08 Nov 2026 16:13:40 -0700, James Hilliard wrote:
> r852_do_dma() calls r852_dma_done() without irqlock when its completion
> wait times out. A completion interrupt can finish the same transfer and
> unmap its buffer before, or concurrently with, the timeout cleanup. The
> second cleanup then unmaps the buffer again and overwrites the result.
> 
> Take irqlock after the wait and abort only if the DMA stage is still
> active. If the interrupt completed first, retain its result and copy
> successful bounced reads back to the caller even when the wait expired.
> 
> [...]

Applied to nand/next, thanks!

[1/1] mtd: rawnand: r852: serialize DMA timeout cleanup with interrupts
      commit: ad13db366e170aec428b9441f30b3d57d8d681fe

Patche(s) should be available on mtd/linux.git and will be
part of the next PR (provided that no robot complains by then).

Kind regards,
Miquèl

