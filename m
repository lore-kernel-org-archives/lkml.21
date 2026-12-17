Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501955;
	b=oxQPMJwyovVsDqGIfxxlyQYVfjMtzzTUJzz4okCC27b27jgbjNQBz/IP7EFDolkKNFCN
	 MXiYyFvHXDQxterXYQJ120I/VdCY6jvwXxSJHmh+Q6B32oOSH8SSLFbM78T9nImeZ5JS9
	 bRmcWbyGzXLm3bUOdSdknwVkh/JxEo9S4Qu6vevY8F+NLrCdjuR3T9bdaPNMqTlNRTLos
	 gv48VVxzgu9bDK8Tt7kFix/UKj32J3zqyYiLx4r/NZ0Mcn12Bt9I+VOHNH77yBFfkb8pm
	 zjJPPOMjNLdeSakTLJuMdDiuIhPJPVLmlpjlR07TudSAIDgFxaVytZMR379Il0roMNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501955;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=yNavdC/TL2bEqpCwwAfgFQucvdAgD78ZFi6P7p2tjnE=;
	b=x3BydFGbXxC/PdO8SHLr15RGMKfn0q90AS3yqC6OM1K50cgqLYTGD9JRNSUcSCS907tu
	 JioWBGF/CBuW/6kInPmSkdSNkyLZ7le61n3veQkyXtBmOS3FS89BBxlFCeFF6SGSzaQ6Y
	 vTy3QhskKRjtR0a2eaIC4+u29zuvCewYRqQ9pVSIfPlPtAcIfABb7fpjDc9OjsUF6KOLr
	 D4PzA/NMi4PabCfJyVZypSz7M3RDiksZu5QvtMugEH6JkkOhUGfWxrmklz0hFR3H/rTP+
	 uFS7kwVvONG+Oa/Q3jlwevh1D404TjNhTcqE205SW3WqXGKizecdGJ73Mz0ssLODGtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=vB2bUBVI;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81432606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:05:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81432606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=vB2bUBVI
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id D24E94E419FA;
	Thu, 17 Dec 2026 10:05:52 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 9314F604ED;
	Thu, 17 Dec 2026 10:05:52 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id DB173103C1B7C;
	Thu, 17 Dec 2026 11:05:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797501951; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=yNavdC/TL2bEqpCwwAfgFQucvdAgD78ZFi6P7p2tjnE=;
	b=vB2bUBVIC1C7GoHaPMBSSVvLes3TP/4YLgib9JOwDLJAIc/kJk6XySUh1B3X4UukMvnhJw
	TrM4Dr7CrM6ZDrb6q0lv0OHU17QyBfVLwfQ7gMbBxhTXLUFrsysABosCJRqnx52KptcLN9
	Y2sctJfL6EPsZiT/u4O6NZnLFCx5M9Cjno+6QNbWD9Wp+pFG59vBk4vXccVuG+Ma42eE5i
	z4Te0yOClokA8z+86KqlxtlFWHduNMp/l1H0/nLKOvh4Lqw8drgJOPPv92VA0jKOEHSkHx
	2o2K6lNJtNQBY+w0DwKTgMgypfyIeWw+OiH2lxNyus9QeJ1EwIoJKQiHdfMeHQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Brian Masney <bmasney@redhat.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,  Stephen Boyd <sboyd@kernel.org>,
  Abel Vesa <abelvesa@kernel.org>,  Peng Fan <peng.fan@nxp.com>,  Frank Li
 <Frank.Li@nxp.com>,  Sascha Hauer <s.hauer@pengutronix.de>,  Pengutronix
 Kernel Team <kernel@pengutronix.de>,  Fabio Estevam <festevam@gmail.com>,
  Rob Herring <robh@kernel.org>,  Krzysztof Kozlowski <krzk+dt@kernel.org>,
  Conor Dooley <conor+dt@kernel.org>,  Thomas Petazzoni
 <thomas.petazzoni@bootlin.com>,  Ian Ray <ian.ray@gehealthcare.com>,
  =?utf-8?Q?Herv=C3=A9?= Codina <herve.codina@bootlin.com>,  Luca Ceresoli
 <luca.ceresoli@bootlin.com>,  linux-clk@vger.kernel.org,
  linux-kernel@vger.kernel.org,  imx@lists.linux.dev,
  linux-arm-kernel@lists.infradead.org,  devicetree@vger.kernel.org
Subject: Re: [PATCH 0/5] clk: Use v2 rate calculation on i.MX8MP
In-Reply-To: <ayLXaz2iejHT8wZy@redhat.com> (Brian Masney's message of "Wed, 16
	Dec 2026 13:24:43 -0500")
References: <20261021-ge-clk-lcm-v1-0-246cc35b5ffb@bootlin.com>
	<atjIIHkoNwBVDO5b@redhat.com>
	<1jtsmch5id.fsf@starbuckisacylon.baylibre.com>
	<87h5icnzs9.fsf@bootlin.com>
	<1j8q3kkd8t.fsf@starbuckisacylon.baylibre.com>
	<87cxsvh6po.fsf@bootlin.com> <87sdzxbaeu.fsf@bootlin.com>
	<ayLXaz2iejHT8wZy@redhat.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 17 Dec 2026 11:05:45 +0100
Message-ID: <87v74sfchy.fsf@bootlin.com>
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

Hello Brian,

>> At least this is my current understanding, don't hesitate to correct me
>> if I'm wrong, but I'd definitely like to see this moving so we can then
>> tackle the other "big" problem, the prepare lock.
>
> I'm currently in the process of cleaning up a sync_state series that I
> posted that Sashiko ripped apart (as it does):

:'-)

> https://lore.kernel.org/linux-clk/20261206-clk-sync-state-v4-0-5990a685ec=
c6@redhat.com/
>
> I'm focusing on getting this cleaned up, and to get a new version
> posted. I'm taking some time off at the end of the year, so I know
> we'll

Of course. End of year should be peaceful for everyone, Torvalds said ;)

> probably come back to a large backlog of patches to review.
>
> Once I get caught back up on reviews, I want to spend some time to see
> what can be done to address Jerome's concerns on this series.

Great. either solution (J=C3=A9r=C3=B4me's or yours) work for me, I'll be g=
lad to
see this moving. I might be focusing again on the prepare_lock issue once
this first step will be sorted out. Keep us posted!

Thanks and happy end of year celebrations,
Miqu=C3=A8l
