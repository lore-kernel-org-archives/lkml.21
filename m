Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796723398;
	b=nk0cmmMphB+TENlCRUSRQ/FACCcTZG8T188E/yL3FGvCUUb6vpTGt5rZrpR+EIUHcXiO
	 qx/FyPjO5bkMtx4/4O+AQP87WRuExxQi1E91HL4M7R2jjMGgFvOW6ORXXMi/VlN1iN0kW
	 ORW0etBJD2BCV5l55lfBrTg+N6l/qSiSrJm5+6OvORyiTltez/rkgc24TdQTQCY1rXXLp
	 ZGkxL8yhrKIxJ0iRgTJ4oEl5ww9/YgsCBFF+HO4HPCns1Nw7SnzcsHfF52dFMkEGhWw8I
	 aRii4jWsBI/PBjFo/swgQc+qpPmIcjA9frhG2Yf8SgKvDkYcjhGVKYVbwS3MLSpmg6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723398;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=BbNOjGTrQuyR95sIB3gsJfao483ApkpU3VNPr02wp60=;
	b=dOfvhEC8QCSpqp4d2rG3zrhHtpYNiB1931x/hIYqSuqD+3oKnY/83Czq09QzNTHV/esK
	 bmcU/SM5YnqzKkYDa198na+ZAIP5BMo2oUMYMCW3zaGIiw28xPBb4J7pwPNdphe1zIQW3
	 yDdogyJvYNnX4CckYd49+eO++mAbcT75Z+1tOswDw2YqTORrXKsIvUVl665kiveb1RlJA
	 0bippofIV50rhuacXnJh6mkLe8TLExRFgA7FFY7D5H57G7e8l3qYDOnLrcN6iZqpywyAa
	 YHnYgkOS/0ClOM5gSILVX5zMjQRr2IXZmsMkh/z+yfoTQgORtP1ozTXx3dvfEJEdFHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=i7qqsbqi;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63895606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 09:49:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63895606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=i7qqsbqi
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 0885FC08C92;
	Tue,  8 Dec 2026 09:50:09 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 735AA60259;
	Tue,  8 Dec 2026 09:49:55 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id F0B2F11EA0A2C;
	Tue, 08 Dec 2026 10:49:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796723394; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=BbNOjGTrQuyR95sIB3gsJfao483ApkpU3VNPr02wp60=;
	b=i7qqsbqi1cCl1N6fZ0uZfXXeenJpiUNpt/eti1S3DdCNZxRIZqwsM3HEtMMzPDaNDqGScy
	4c2E7LaSQieg8c2SDvhEGTDfryylNsthK3Z4kHREb8QB7BGtfU2rem9jSZyI9j22ZV/Z8P
	Vd4spdvY9Agwk41wjNxXQT+XPgxF0Dik1F+O8W5GMkivy4psm66FNRrpYULyrHsSCcvEF7
	3jLC9vH48xxR6Oy6JGF1r1hbpRaLFX1+QsjSN5Vp6hppb5tlInRi1evLt57JOXInpYzu9k
	YbiOutr0Yrz+extHUheJ2CdtNwzjPB8o6Kc+AcSpKgScHtxBgny/YCb+vjEP6Q==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Lee Jones <lee@kernel.org>
Cc: Paul Cercueil <paul@crapouillou.net>,  Harvey Hunt
 <harveyhuntnexus@gmail.com>,  Richard Weinberger <richard@nod.at>,
  Vignesh Raghavendra <vigneshr@ti.com>,  linux-mips@vger.kernel.org,
  linux-mtd@lists.infradead.org,  linux-kernel@vger.kernel.org,
  stable@vger.kernel.org
Subject: Re: [PATCH 03/10] mtd: rawnand: ingenic: Bound byte offset in
 jz_nand_correct_data()
In-Reply-To: <20261207133948.3527519-4-lee@kernel.org> (Lee Jones's message of
	"Mon, 7 Dec 2026 13:38:56 +0000")
References: <20261207133948.3527519-1-lee@kernel.org>
	<20261207133948.3527519-4-lee@kernel.org>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Tue, 08 Dec 2026 10:49:51 +0100
Message-ID: <87fqw885kw.fsf@bootlin.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: TLSv1.3

On 07/12/2026 at 13:38:56 GMT, Lee Jones <lee@kernel.org> wrote:

> jz4740_ecc_correct() compares the 9-bit Reed-Solomon symbol index
> against params->size before jz_nand_correct_data() converts the symbol
> index into a byte offset via index +=3D (index >> 3) and accesses both
> buf[index] and buf[index + 1].  For symbol indices 455..510, the scaled
> byte offset reaches or exceeds params->size and reads and writes past
> the end of buf.
>
> Pass params->size into jz_nand_correct_data() and validate both index
> and index + 1 after computing the byte offset.

But how is that possible? Isn't this one of the cases where AI is just
trying to cover 100% of the theoretical cases even though they just
cannot happen? I don't know the RS maths as well as the Hamming maths,
but with this other algorithm it's not possible, down here (inside the
correct hook), to derive a position that does not exist.

I guess it doesn't hurt, besides the decrease in readability.

Thanks,
Miqu=C3=A8l
