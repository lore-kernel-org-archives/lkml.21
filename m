Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796824949;
	b=Gg0U6HOngTrOQC4SOnSQsYodtklqveQpsLTHisfv6nt3o07Rj8jT3ILYlvRbaV8I8hNm
	 /0cd1q1B6V5+M5IdBW+ca+foHGEITZpVA155HwgJ75Gstoom0ZOlNPta5OO9GG5n6otDp
	 gHoRWzJbkTNuJDmBMkhpM2mkBewQJpxjD+X5gcQ2szbZazRYrCHQwzDCxCkg58ehhIW1z
	 TZtw6dethKrBmtBuWOMYuC7k3XMMTd8jkzrqtY+ZpRedabhyRCkBsRWPhrP2eZRwUelVu
	 1UbCde3l0XB7QEy2Vga5f0uvZ2YMlZSLweTFeoAYbY6G3Bgm5iYWKbUd0sb+j0b096g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824949;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=CXum57UwW5HdLnhz+oUDtmO+Xwz/zDN3iK8WX+Qdt+Y=;
	b=eX+i7qwFg5gSPwsEg2yFaArS0pcEf+dctT4odOd6ZegsLBMADVny2B2OtByg454JKeuG
	 ga2oOezg6jl9frf+e5G2gzTcZQqVFxGkMOKcW1hQh5Y4w1X6eCJdnb0YGYsD071rpKDsG
	 zcLulAglrHFVVufSgji7fLlM9G0Z5IYt6qosaxlVTMnY9/y5IF7JGHCmqe5FgauIQy4GX
	 yXE+1KUGh97wXBQ5dk17VOl8RWdCjsRaZiXgak/njhjTVRSbeAFTl3VknbTn/cnEPYMLw
	 TqA70LwC2yqq0XZHdx0F/4+5rn03kHs9dd88AJovbXfcdilANjEGITDer/HDIiqUl5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=JJaJKO8+;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D7F5606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:02:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D7F5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=JJaJKO8+
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id B14F91A19E3;
	Wed,  9 Dec 2026 14:02:27 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 85945601DE;
	Wed,  9 Dec 2026 14:02:27 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 987BD11ED18BB;
	Wed, 09 Dec 2026 15:02:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796824946; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=CXum57UwW5HdLnhz+oUDtmO+Xwz/zDN3iK8WX+Qdt+Y=;
	b=JJaJKO8+2l3X3zQLSCQ6VMKpNf4WaYwWmv1gj2JG4sSDa6Pmv/OO7C38GQUeE51q1eTFpP
	2WfNz+pFaxcpH9fkDAU6xvOrmFErcB6RrvefnOtAymvpyT4eH/Fk5OJyLgu4DHacHBSfe9
	r2wIp7cE/rQ6He+lSuY64ixSAkJIKZ17RbeA6nA9tCcKKUTcJhwUKEjc371dPbzM9djXrd
	L0odEXphNclu0dCyaDR3qJkY6H3lf9nnrDcStj55ZqCvD0d96R1Ofmdfmh94QEGPT8Kts4
	iiq9HHzV/ZwfHD6DOe0tFZpGVwdSEZuWGdH9aYx19sMhFv7iHv36UQRsBrVbXw==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Jacky Huang <ychuang3@nuvoton.com>
Cc: Shan-Chun Hung <schung@nuvoton.com>,  Mark Brown <broonie@kernel.org>,
  Thomas Petazzoni <thomas.petazzoni@bootlin.com>,  Steam Lin
 <stlin2@winbond.com>,  linux-spi@vger.kernel.org,
  linux-arm-kernel@lists.infradead.org,  linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/3] spi: ma35d1-qspi: Fix continuous reads
In-Reply-To: <20261118-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v1-0-e5066ad2efe3@bootlin.com>
	(Miquel Raynal's message of "Wed, 18 Nov 2026 14:54:54 +0100")
References: <20261118-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v1-0-e5066ad2efe3@bootlin.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 09 Dec 2026 15:02:24 +0100
Message-ID: <87ik123633.fsf@bootlin.com>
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

On 18/11/2026 at 14:54:54 +01, Miquel Raynal <miquel.raynal@bootlin.com> wr=
ote:

> The controller is arbitrarily limiting the size of the SPI
> accesses. Patch 1 drops that limitation, which makes it suitable for
> flash continuous reads.

Jacky, Shan-Chun, would you mind having a look at this series? There is
nothing big here, but at this time, any user of this controller with a
continuous read capable chip will get corrupted data on reads greater
than a few kiB.

Thanks,
Miqu=C3=A8l
