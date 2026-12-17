Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797505858;
	b=AEqrt8HSVSEodTy3FBhZlZwxvUKaoJ2RpOFK1J16X66wt6wJT4BxHJdTm9kMvwwEeo8A
	 fH0c3da+R4p5jn5jLC/RtYqnZEJAz3ahIpRyWFyxG7eZj3MNNbALAemJOS9GKJ6/CqUpp
	 V0VEHEGcEzcV+Dn87i1Tc7VP6InN32OllHa0G66Ao+fMHYng4+CCmqoYCqKfhpcigc0Cy
	 odxVVVZpIkbhYot/3+ETjQpQa6nqVfnIpBpFTPKH+5NxLZlrKtS6+WJy3/5cBZ3IBkkMf
	 sVLma9riZN/6AHM2gMGXZ3Dnq9ALkDhBUCOMNtLx9QOUrKgRrvZeCbv3Ya70Zf7nafg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505858;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=3Ay9PHlxvGdkevQcDxTuhONsO9EIKXWR3D5G/GkY/3k=;
	b=BxWGRJaLG7XQPi4Qa292hyFdA9MGcutyTa06Jp3k1Y5ZkDsLm286wfbR480WU1lufnfq
	 QHYOCIXN8ADSoffndfkpj1/OOxcBfJF4oNsCEhEsQFQ2PXCwowqxrY/GRuD+o4EaLvmqK
	 e5Rut7aGh5kYi7Krwob1Cs2+ug/egy2lGCVl+ynvLnmCR8mvNp8clZkYuwcQwMKvwts95
	 XYpNmr7agqSkvqbcuya6U7VFwbzqM4TcBQBjQgT60O07AUmKNdS5mGp1d2Ne6rlW8NclK
	 AVqKz5WInuZhAuqhsjJYO2n3vFji6saSk8IwawaHCrMpm1B12Z43kEIxxO3LIH67ULQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=f0Sd2L+s;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D197606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:10:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D197606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=f0Sd2L+s
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 5D45AC072A0;
	Thu, 17 Dec 2026 11:11:14 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D29A0604ED;
	Thu, 17 Dec 2026 11:10:56 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E8959103C1F92;
	Thu, 17 Dec 2026 12:10:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797505852; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=3Ay9PHlxvGdkevQcDxTuhONsO9EIKXWR3D5G/GkY/3k=;
	b=f0Sd2L+smKQjIwZ+OixEyZX/5ZzoSGrsuYl1h42zyQSKEwJK0lktWhIYU658J8n5OpWgHR
	/E0UJ51dquUMasAlv/0+Gt5fvU4sSWZJboShygcsbpIOhaNh9qNOC6pusZ5G/2RNCkj4gG
	2El96LxRsAY/BnkstHyVJDmqPZsXGILvwU8RYfyp0oQD+hjnjNoYi1Et/nSEgTKn0QuVy7
	FImjbfKyj9vI1iJ7EXY2s29TSDe5Fq78nfciaENR85ruV7o233SPfJ2oZJEdIwHQ6Ce/WR
	9T9TSOSZ1zQyfpQ7fkGsyW36nTpBQ46n5RF7AMzOx3aXl43R7ilZkvfiDNZ08w==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Orgad Shaneh <orgads@gmail.com>
Cc: richard@nod.at,  vigneshr@ti.com,  linux-mtd@lists.infradead.org,
  linux-kernel@vger.kernel.org,  lkp@intel.com,
  oe-kbuild-all@lists.linux.dev
Subject: Re: [PATCH v2] mtd: cfi_cmdset_0002: point() only through map->cached
In-Reply-To: <20261211113551.3798996-1-orgads@gmail.com> (Orgad Shaneh's
	message of "Fri, 11 Dec 2026 11:35:51 +0000")
References: <20261207081122.1626801-1-orgads@gmail.com>
	<20261207192032.1839464-1-orgads@gmail.com>
	<179681337719.2394714.10900429171974972380.b4-ty@bootlin.com>
	<20261211113551.3798996-1-orgads@gmail.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 17 Dec 2026 12:10:49 +0100
Message-ID: <8733rwf9hi.fsf@bootlin.com>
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

Hi Orgad,

On 11/12/2026 at 11:35:51 GMT, Orgad Shaneh <orgads@gmail.com> wrote:

> Hi Miquel,
>
> Thanks! mtd/next was rebased after you applied this, so the commit it
> fixes is now 3f633d7f4f88 and the tag in 630e1e5cf3ba points at the old
> hash. It should read:
>
> Fixes: 3f633d7f4f88 ("mtd: cfi_cmdset_0002: implement point() for simple =
linear maps")

Thanks a lot for pointing that out, now fixed.

Thanks,
Miqu=C3=A8l
