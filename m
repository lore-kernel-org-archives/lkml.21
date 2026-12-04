Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796419967;
	b=2V+HPYLp4A8zAGFPPAXncgxJgnj5L27lF3cmTZHs/CHs51+lmT0j8zs6CGsF/sjw1fDc
	 N4QgFFBpi/Z2AfSNhW0X+/0l8GtdL1OfbmsxQolk17E9jQ1Vyg2pdsOGzFI5jQoy3QwK6
	 LYQjRDwr+DkbiRKUN/h7gEyTWciq+GJwllrWLkGnA+MWORZMR2bkHR6nK1/tB4732CiYj
	 MsE9BeD38xAiD6zOZ25fAb7gcNeBWwaF9HPuj5/iRf8bO2b8SCn3V164zR421y3KjwXhs
	 HpAmHJl74IXtX8XL0XnHoITP079r2DugiM204vZUXhL5NIBE0/Apvzp6NiDCbVwNpDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796419967;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=z6BmbOpDQcwLYY2/49ddf+ctl9pCYU7VTrpL+F6zGzk=;
	b=ZGZNsd3Zq2rXf5a2T1Am+YTBsSchHM+rxs6djZ2MRt4g/lqTJ6GP/ikx+gHwZF0XgFmi
	 s8AmrT7UV/qwsMySf6EOOqewpKv9Vzn6xleg98MCTNSHEZEVA7goweDtpIqOn5psxX/x3
	 qbCGQTabY7YvYcJNIOor3YyxqC6MIWtqEx4kuadJ+B6ijdGwbECcuuvXrZw6r8XAiEOyd
	 9SUfRQwa3NQ9aHlZim4CpZmY4oIWOdLlg/0ZuM42qkMsB0hu1hI70gPeG/Uwi1z00zBhv
	 CAHVU1mkMQc3IJdTngeouTlVI+QQUvep83899Mz8NTuMKtO/inBZwrGLeliWEASsbww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=08cE7kb0;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC84D606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 21:32:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC84D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=08cE7kb0
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id E2748C026DC
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 21:32:56 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id BB941603C4;
	Fri,  4 Dec 2026 21:32:44 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 8E55B11EA0CC9;
	Fri, 04 Dec 2026 22:32:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796419964; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=z6BmbOpDQcwLYY2/49ddf+ctl9pCYU7VTrpL+F6zGzk=;
	b=08cE7kb0PasC4KY5BJ6B+sq+xx6NqjgYSX7O4x4/Iw7Gyfb/Ku/5gfIXoaIVHblX03sY/Y
	JuLdXRr8D/4HsOzokB2KmX+1atI6eJeppI8BBA69EpQWZbGt4mRVz0GDP5smr9evNTYh3N
	3U8xgL0tBLKj3pCzxTxuOo49v+/VhbYyXQ+qhY4ApcmuM7MCCP5JlJBUj0+Y+ImSvkk70y
	hxwUV8HgslVTjmmr/UEDsm7ChXrULS4D3EmCWqW2DrS5UpjHkO7P0r5nEen9s4aHt2oKka
	+jsPLzowa5QZDgnLKZJZWicf7tW5oBRX2IiGdmedLd7m9epCq4kAWYIFLmvErg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Jie Feng <hjf3108@gmail.com>
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
  linux-mtd@lists.infradead.org,  bcm-kernel-feedback-list@broadcom.com,
  David Regan <david.regan@broadcom.com>,  Richard Weinberger
 <richard@nod.at>,  Vignesh Raghavendra <vigneshr@ti.com>,  open list
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2] mtd: nand: spi: fmsh: add FM25S01 support
In-Reply-To: <CABOQOSVB6gDDLMfp8nyYpZjyib+ZtnBwKYZewX1OhD0H=OY4qQ@mail.gmail.com>
	(Jie Feng's message of "Wed, 2 Dec 2026 17:39:16 +0800")
References: <20261201175120.3131416-1-florian.fainelli@broadcom.com>
	<CABOQOSVB6gDDLMfp8nyYpZjyib+ZtnBwKYZewX1OhD0H=OY4qQ@mail.gmail.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Fri, 04 Dec 2026 22:32:41 +0100
Message-ID: <87a4mk68au.fsf@bootlin.com>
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


> Interesting, I have the same patch, byte for byte at:
> https://lore.kernel.org/linux-mtd/20261123165702.641230-1-hjf3108@gmail.c=
om/

Since I was happy with the patch from Jie Feng that was earlier in my
list (in order), I took his, but thanks a lot for the contribution!

Cheers,
Miqu=C3=A8l
