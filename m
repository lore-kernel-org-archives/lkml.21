Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797842823;
	b=gRD/PCgitlqumJw9eCaspnK9KX5haYb4J+PqIFD4YiEg4MA5YwHvgg9F6ual4O/tGqI0
	 0DJgkMUt8D0dyKYoSAqc4SyW8GuygEWTyasX0NhPyhs2lgE6wCAJmp6ktv35E3iGZ2qw1
	 aB/RIFSWAZtqYBJHOwP1AGlOs16kHLamQECAqwSHSzzveWTBAnw/8LXqk2iRtn6SsyDg2
	 ik+knxnLIIaz7Zty+idvG28A6soOr3nQDTfgU9IlyXV9Rvoy9a2U93iL2JIS0vNNGNS0O
	 y9ggyn4p8n7LwjodlWQ/laQRsL1WgGsyDbUz9XK0UChuqLi0ekNGVj24PaJbedZaLGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842823;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=XeZ9mvWScZgERaqKTFgchA0zHi3bZgo6/2dYIB73o8o=;
	b=dknN9l00KOaASGm9wSQrzZ3qjUg/0/JD4XKz22O59FND/NO8k/Fhdstw5U/5N3KzBNJL
	 5Oy8XbdZSRbWqWA4Dmvbpur4Ii3IhI9MsfzauQysXSe4/w7tXpV+PKc8+syfmnK/pTzMM
	 Ya44uy3uc8OE1viB6h7YRD/ILMbPCj/graTScyT595aU61IbmLgdPUOvrHAjsNE+BHyb0
	 pAOx/x/RLNuBjFf35h74vwLqmn4EnIngjb0dTJlRhnyjWMovkFuFuBGT4q0lO5ZVnD3VV
	 4vNxq81iBRMeJMNlVL+1FLvNrFoT2+KG/1H4qZ3okNXP11TTEvlmDk0CxNtgz+D5RYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=S7kjOQ7A;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CEFF606A338
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 08:47:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CEFF606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=S7kjOQ7A
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id C63901A1B11
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 08:47:00 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 940F960360;
	Mon, 21 Dec 2026 08:47:00 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 298FD103C1E10;
	Mon, 21 Dec 2026 09:46:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797842819; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=XeZ9mvWScZgERaqKTFgchA0zHi3bZgo6/2dYIB73o8o=;
	b=S7kjOQ7AZAqsJuI9ud7VLYoH9Bgc2HxvQdTD067Bc9XOSxXG2ir5MNqSlwGVmFmNO0BWBD
	k9pzTWR7ZZ+CJnphYLk6dCmyYi9oQ0DaTWAgLZRqQBel4W2m8CErCD21tvbAvRhDR7bQs+
	a+ciUVKY7Hk0euM9HGioWT9U+7cVmjX0FmQKUvkl8dHoZ6UuxQdbBr8yCVmq+X4Bw02Kyr
	RBeoxHsSo7SkFb+LWW4tTxZmuPmF+8+kyAY+2budFO99JDC+Ah9kQI3S02tKx6g40jL+aC
	TQu8T4s22UTEvUFdtabpUnYEGDoZ2caMGX5GPZGSD7unG6+XUYK5xJ+X+OfrEw==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: wangyang <wangyang25@otcaix.iscas.ac.cn>
Cc: linux-wpan@vger.kernel.org,  linux-kernel@vger.kernel.org
Subject: Re: [BUG] ieee802154: mrf24j40: SPI DMA buffers share cachelines
 with spi_message/spi_transfer
In-Reply-To: <179783769963.7822.17153675924899555920@otcaix.iscas.ac.cn>
	(wangyang's message of "Mon, 21 Dec 2026 07:21:39 -0000")
References: <179783769963.7822.17153675924899555920@otcaix.iscas.ac.cn>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Mon, 21 Dec 2026 09:46:58 +0100
Message-ID: <87ld5jaum5.fsf@bootlin.com>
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

Hi,

On 21/12/2026 at 07:21:39 GMT, wangyang <wangyang25@otcaix.iscas.ac.cn> wro=
te:

> Isolate each concurrent SPI DMA buffer from
> `spi_message`/`spi_transfer` fields and adjacent DMA buffers using
> `ARCH_DMA_MINALIGN` alignment in `struct mrf24j40`
> (`drivers/net/ieee802154/mrf24j40.c`).

Thanks for analyzing these drivers. Unfortunately, we won't be able to
process those, so please send a proper patch that we can review and
apply instead (same remark for the other 2).

Thanks!
Miqu=C3=A8l
