Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890963;
	b=d8EzddPXdi2e6yk+VDXvGJhK/Qc7k7brSJ2Hhk9qkMT6CzMdTN7a6GldR2uSgOjlnBSM
	 6dU90V/H97MCodN6ZQI7PH5XQZCBRmRZ4EGHemFtfL+7XE4oPHyNPZpqHBDEL2g4qdHyl
	 Rf8QwKLNORVPB0FJ7q5a9AXWnOJlrf6YJq9Y91QLuAMXuqCvZZdVvz6cpAO7g6+S+bo8i
	 xBOi6CAcA025p+KhcDcZ6dN0i0KWmm8JdZTxcaA1bV+ik3r/nzLi3fn9TXwSA96sJ9cmZ
	 atZKcdl+LCqq7lOPZW9lkL68mW9N84GW7WN1LkbWxIFKYcck3ZC+mWRb850oO1R9M3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890963;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=BnHWIp0F3+u/JyfjIw7ohPcqRcrTNtii4qgZkUWylFk=;
	b=qSNqRb8DHw01/mqAIT3ems84u0biidb5xehUyS9LnBlLnvZV2oden11i6pScO8HV0I/O
	 Yf2qJdAdJVZurzvfALmZNU2XuryoR6GpbKyEuAWxgTis3Ivi6b1A+scUFx8TSwKP+slyy
	 s8XqrpNx6+m8izo1drnFNYgPWvK/w7gmJGu8XzrzV8JHxNmkYOhy8MF6N3+5u9HSDXtah
	 gLRR8LKGZOG+CwmkIMP3ya6KiX9kkErq4yySg0SSuj8qLY/yj7qoRprVrZ35qw4UNE3qN
	 iN9V9vQ/o6Ouc9DSxjzGAcCrtzb5iWE8dYAPobHkhliDX3RBOFr7k8m1gDhFKDXAVZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=t0RU1c9M;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B94DA606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:22:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B94DA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=t0RU1c9M
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 3183FC08CB6;
	Thu, 10 Dec 2026 08:22:49 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 9DF2A604ED;
	Thu, 10 Dec 2026 08:22:34 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 7982711ED18CA;
	Thu, 10 Dec 2026 09:22:28 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796890953; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=BnHWIp0F3+u/JyfjIw7ohPcqRcrTNtii4qgZkUWylFk=;
	b=t0RU1c9M76OBkJmHyrDXZm4Af9wFD0FEAlaSE9FkHlLXVThStx5A5ZPDAE73nvm0H1idKM
	lvcVfxIYpLpvZ4OelFKPal8Utl22pvrA+XNtiageaYRl5c481moKT070e2x+53uEmBdM3O
	m1lcAIRe0ei3BaXhnyzUHMD2S/Pj8FIPGuUHJbaEqb8tS5Th3Haosh9b740U9exuYJU4Bu
	YwSB9U3HPKVpAOI/k8FGsugjtkgwadOI0bHyihNTrCHMk7kLNo6QhbkmDAgwzKVase31bH
	3AyMMisp/CT9MuLOlR0pU9zF0BTwh0FuirmEGaVmS0YRkZyY91M22ioHYkpzhQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Cheng Ming Lin <linchengming884@gmail.com>
Cc: Michael Walle <mwalle@kernel.org>,  Nuno =?utf-8?Q?S=C3=A1?=
 <nuno.sa@analog.com>,
  Pratyush Yadav <pratyush@kernel.org>,  Takahiro Kuwano
 <takahiro.kuwano@infineon.com>,  Richard Weinberger <richard@nod.at>,
  Vignesh Raghavendra <vigneshr@ti.com>,  Paul Cercueil
 <paul.cercueil@bootlin.com>,  Alvin Zhou <alvinzhou@mxic.com.tw>,
  linux-mtd@lists.infradead.org,  linux-kernel@vger.kernel.org,
  regressions@lists.linux.dev
Subject: Re: [PATCH v2 1/2] mtd: spi-nor: sfdp: get the 1-1-8 and 1-8-8 page
 programs from 4BAIT
In-Reply-To: <20261210022131.337933-1-chengminglin@mxic.com.tw> (Cheng Ming
	Lin's message of "Thu, 10 Dec 2026 10:21:31 +0800")
References: <20260914-mtd-spi-nor-new-issi-chip-v2-0-3cd4d7e434b2@analog.com>
	<20260914-mtd-spi-nor-new-issi-chip-v2-1-3cd4d7e434b2@analog.com>
	<20261209014028.233661-1-chengminglin@mxic.com.tw>
	<DNG2FF2ZHP5I.52HUJ443ZV14@kernel.org>
	<20261209090009.267177-1-chengminglin@mxic.com.tw>
	<871p7q6bb9.fsf@bootlin.com>
	<20261210022131.337933-1-chengminglin@mxic.com.tw>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 10 Dec 2026 09:22:27 +0100
Message-ID: <87v7511r5o.fsf@bootlin.com>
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

On 10/12/2026 at 10:21:31 +08, Cheng Ming Lin <linchengming884@gmail.com> w=
rote:

> Hi Miqu=C3=A8l,
>
> On Wed Dec 9, 2026, Miquel Raynal wrote:
>> Isn't this already covered by the patch from my colleague Paul?
>
> Yes, it is, sorry I missed it. The MX25U51245G is at SFDP 1.6, so with
> Paul's v2 the octal page program bits are skipped and the write
> protocol goes back to 1S-4S-4S. I won't send my patch.
>
> I left a comment on Paul's v2 about the revision check: these bits are
> already defined in JESD216C, so < JESD216C should be enough.

Very good point, thanks!
