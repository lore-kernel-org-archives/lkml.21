Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797505727;
	b=310bo4okJab3d4E3ESKFJI6pAyTlr1s7E63rKrukDPjySk03h/Tn/I4PZA17jQ6LhtM7
	 ttVWlA0I3BRfu78Y5P2+wnJfOhIXE7Qi9+Y8NerDRv6yKPyTUQs5ZOquNgiwGbw8u5Qh1
	 qvJKmiRpsTu3VhnDD4pp5PGBX7y19vCXnOSFqyHmZoGzo1pNkAddlsLQk6qfTJ8qE/zyN
	 HAXJBeoEPDt2w+5GYCrHNHqfafCTDErcu6w6QSb4o8e0GBvM45arHtSXQqOKoFGLEL0PH
	 GDarmX7v/nH4MiBU5ClkYEP2bi4qG0KejeYwKXd/67Zvc3fi1bOkscQOtKtdJOUjuZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505727;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=2mkSYyjf5eMH9Q9BOrokDoo7R8Bx+NPWacmJJxEWTOM=;
	b=t5UQYpyLHTbxzGFMXwpZAMlyp4bOv84miQxUhfooZktVZnoi2YHBhNcwJSjgiXDnSDSe
	 MaHS0J+1nS3U1QVYBzEo73bzTwN36os8Vg4/8fTkSZIXUd7G2JFyRJBZm/GSoRRwNoOdx
	 9DzBTC0Hg7UBMoSEogJpOi3KeXiOWVxRenQKxwY25yzfwezF/ItuONF6Wi22xCodzNUAK
	 Rqu/J5N0YUsPrMOQIelrN+lc6q3X3ba1/Y/3zzHJ9V2k4JYPGOr66odKFbFiDFTzdq95A
	 zcf7n/99paH3QwL+0Gg3YzkVIUbmjWIdXKFw0+Q7JVJkiYdO5r4b8uyp3QECNpu3n8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=YIPotvnl;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EB2E606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:08:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EB2E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=YIPotvnl
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 21A80C072A0;
	Thu, 17 Dec 2026 11:09:02 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 970F2604ED;
	Thu, 17 Dec 2026 11:08:44 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id AD8A0103C1DBC;
	Thu, 17 Dec 2026 12:08:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797505723; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=2mkSYyjf5eMH9Q9BOrokDoo7R8Bx+NPWacmJJxEWTOM=;
	b=YIPotvnlwF1RVgGlb3ElgYq+l/KUu+PSnENzolGBvwJ1QhwvqWxVCGaE2fDxn0V4c/lK8R
	ZbRPy5f9vQfzoLeVZlPZDrrisWPWZKbcx7X0U5deNIKfq+zCK7U0b25XbNHad+/mCA+EMk
	I+ZXBE+Tr2S29Kfvmq313LKqbNfO+CDLgSCucFKwtygtjghv7Nz4E/dlcrr6bkxbIopPUR
	aasSqinfMhQR41QTAg1EQGnqDLHTTT5zKPRKcHsuoIxALNp5gYVLzr+d5hbcj9bsKwIVDZ
	KtYdN2elIeK/w5FTBLh280J3fhEjnwDixPA0QUtHW7yqp4Xxlz1jTLjzAkonIg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Linus Walleij <linusw@kernel.org>
Cc: shao.mingyin@zte.com.cn,  richard@nod.at,  vigneshr@ti.com,
  linux-mtd@lists.infradead.org,  linux-kernel@vger.kernel.org,
  stable@vger.kernel.org,  pengpeng@iscas.ac.cn,  fthain@linux-m68k.org
Subject: Re: [PATCH 4/4] mtd: parsers: redboot: avoid NULL dereference for
 an empty FIS table
In-Reply-To: <CAD++jLne=t6Off3pj5SoWNsdsoYcMZihHvhNFdduYY59Ci3Y8w@mail.gmail.com>
	(Linus Walleij's message of "Thu, 10 Dec 2026 22:11:42 +0100")
References: <20261207223258926oB4WQHOpqHfx3OoF5FHCW@zte.com.cn>
	<20261207223308118bRGC9GnlHONX7K5EDzR--@zte.com.cn>
	<CAD++jLne=t6Off3pj5SoWNsdsoYcMZihHvhNFdduYY59Ci3Y8w@mail.gmail.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 17 Dec 2026 12:08:34 +0100
Message-ID: <878q1of9l9.fsf@bootlin.com>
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

Hello Linus,

>> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
>
> Thanks for fixing this Shao!
> Reviewed-by: Linus Walleij <linusw@kernel.org>

Since I had to fix to missing SoB in my tree, I just amended the commits
to include your tags as well.

Thanks for the feedback!
Miqu=C3=A8l
