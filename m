Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428795;
	b=NlDhwFD4jPEWIFXOo78LLsol4TWWmNWs1z7rM8tdMfy7JTx9vlG99P3lHctkazgYqAyw
	 b37X/3GfHoft9tzsrpIh2KQC4R/YAYJ5gcTpavYLWfXuFbMOZFS6oxVNIRWfrITnzXWyL
	 nlkWMQP35lDESDG7uDB5aJokFWxffBwbdmS8ra0zKJdWtGVtMRVx4dU3daxCvdeScqITN
	 zJ/TnGBRBlksw71wC1dSt7NRk0Vhfg+eC0JL8RmOh38+B/kdxhPrMnvC7Z+CAS+gY70Bz
	 QK5VMGCFWwFOQZk2JMYeEw4lKW57t7J/7+wW9Jl7HCZdXWeNglTfG2LbpaqhFVwTWJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428795;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=wYW3VoqiJdAxFghv4PZdmQdI72VTTtrkByIs1a24uJA=;
	b=xprFj2dmR8qliVOgPYMM8/wlQvi6t2K+AazC5klX7DTw2ycM10fCuNrprJTFiMdANXwC
	 VHRhv/l53vR7QnOMuyqTcHXxSPEU85rWOZF/1IRkSo13S9zr4RtiCGXOlzag5oqcja5fO
	 QdixWU8sXf6kZ+lItq+KBYCss5r8JpKxIEPOjWtPPt9RxUn3rWsmCJUyxNfarv5Mpu7e4
	 k7xxk5M7DXXLnWH1LClxLwE4zBpV+6fI4T4e488KCCZqlL5GeaU8eH3zat+DYpgRAFpCy
	 RNbmstrSia+9b5QoRiLpUgQuqE6Rq+dLKl/wPPvzAqwnSL/CrJtBqldukV5xBshG9og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=wDJeGN+y;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDAAC606A31D;
	Wed, 16 Dec 2026 13:46:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDAAC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=wDJeGN+y
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 3DE824E419DF;
	Wed, 16 Dec 2026 13:46:33 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 0977460887;
	Wed, 16 Dec 2026 13:46:33 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B92CC103C1111;
	Wed, 16 Dec 2026 14:46:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797428792; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=wYW3VoqiJdAxFghv4PZdmQdI72VTTtrkByIs1a24uJA=;
	b=wDJeGN+y0wjZHw9luI+QXpzR60bcyk3eDm8tCizLtN4Cb+Do8PySO5VMhAVi8ZNZVATFS/
	4OZGuPVDsKpU+eHDH6/JO5jKQhRIqQ1UZf59sqcChJQEFHNR3NHuR3d5X7hVBPTiPlQZfP
	7yuGsX2o1xEZoa7Pv12WJJpPl7GkolbQ0o90u2Huw3+AiB+qaOvDMh6fMCx56HXfj/mU0K
	kBKtg9Lm8jNoVhUSJqpjeGHjaTYG3nSTA+haLGhfum91UJp+WbRAu1R4GtrDlJ7+aoBMcy
	fVo6QklcGr6y4jpCqPvcowURB5R8KkA29t9h63dHW+JG8ZR0kgkYq/Ym/5FRAQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: "Richard Weinberger" <richard@nod.at>
Cc: "Mark Brown" <broonie@kernel.org>,  "Richard Weinberger"
 <richard.weinberger@gmail.com>,  <linux-kernel@vger.kernel.org>,
  <linux-next@vger.kernel.org>
Subject: Re: AW: Missing signoff in the mtd tree
In-Reply-To: <mxnoz4nx.939ed6cc-e861-44bb-a29f-6e8246e1be7b@nod.at> (Richard
	Weinberger's message of "Mon, 14 Dec 2026 19:54:59 +0000")
References: <axqsAycJnfFxLHqS@sirena.org.uk>
	<8d8ca78e-ed07-42d6-93fe-2f26e7aa1206@sirena.org.uk>
	<mxnoz4nx.939ed6cc-e861-44bb-a29f-6e8246e1be7b@nod.at>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 16 Dec 2026 14:46:30 +0100
Message-ID: <871p7hcp8p.fsf@bootlin.com>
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

Hello,

On 14/12/2026 at 19:54:59 GMT, "Richard Weinberger" <richard@nod.at> wrote:

> Adding Miquel.

I didn't know about those 'next-utils', thanks Richard for updating them.

> Am Mon, Dec 14, 2026, 20:26 schrieb Mark Brown <broonie@kernel.org>:
>
>> On Thu, Dec 10, 2026 at 01:41:23PM +0000, Mark Brown wrote:
>> > Commits
>> >=20
>> >   d80191f4b4f68 ("mtd: docg3: report the maximum bitflip count across =
read pages")
>> >   f972a5c9e6e4b ("mtd: docg3: return the requested spare bytes in the =
selected OOB mode")
>> >   017b11217b58e ("mtd: docg3: correct BCH errors in the buffer holding=
 the affected byte")
>> >   f04ea8352684b ("mtd: docg3: invalidate staged OOB on page write and =
block erase")
>> >   2136066eb6c26 ("mtd: docg3: check whole-page OOB writes in the selec=
ted mode")
>> >=20
>> > are missing a Signed-off-by from their committers
>>=20
>> These are still present today.

I missed those while reviewing, I will take care of it.

Thanks,
Miqu=C3=A8l
