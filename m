Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796229812;
	b=IycS/YIYaSAOpGvvhEYwzZpxy12uaw55J/NwAMDKH9qN4kLvbTNoGTbx9ftBZXyry+rh
	 bYU7bCtiLK5UrpU6ucvyArmPt/f+D6WvFhRs7GlWlxacdjcriQstWIg9PBn5Vcj2eMCXC
	 uktjtFqvyQTvTbFHKuWu3JRzMUeWbiObTQ31yA6MDNNM2GRghJtV6jnoIHcrlOxq9gBFL
	 b+H1wShuLcsUpmm3yVVBDm0fZevY32ripX+DTdrNgp+ktgTZXpr27sib26Jbg1xUbvBSi
	 07Bt/rJCPU+QyMNyVjnq2K/YX9DOrxOauXpNvCrj3rJDBe+PWD8a5oFz3Dpi8zx4Wrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SgjxWuZuGy+Kq92kL+FdbTzD/edxnxEBHpYYm2FHlRQ=;
	b=I9lp0Eh63givAES1pHOxHQ+cNdd0+ejsx+O+OUnLsWPgD/vkx7qZYtkOI44J+YJlS/aC
	 fu4ROh7bMe1CX/ObaT/N0cobdDZ/b3Jl2x2VpnN2UFntj/tjUl++pcmuIoc0MCnwwuVfM
	 xrczaAconm8362CmlME0XEVXoZrMRJo+IqgUc/NCr+uok3ai1Li+HUZtMwPlqqrPDyFDI
	 mJXB6NN39yFlt6xVwIVHdT3z3N/M5yCkIKBwmh7h2Q30FzcvaNUJ7WbtjhObvJKa7sv8q
	 iXEuxYww1oJYczR8rXkSTwzHriSnNAzWgbIXr6oKVlS900X15MaRh5Oju008TtXDC+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PGC2nf+C;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC5B7606A325
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 16:43:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC5B7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PGC2nf+C
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38644aedba1so22371979eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 08:43:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796229811; cv=none;
        d=google.com; s=arc-20260327;
        b=k0NaTHuIDIwrS4OJsfVBYq4vR+8wvH6DnYe0lKdKjU6eIfni6JKDu2mbupLa8vhOGs
         vr/ypYaq3OWnEflTRHPLAO8yN4Go4U6/duUCwy4BiWoGfx7uaYsIE4unx7aSN45GRdOh
         rOOLq6WfCJV5qVYCJUVIkisiI2KrUpydnW/gjFOwwMvc8+UrKw6ZOP8ojvP+gRd/yrXX
         c5zbJaiGzuH6FLSDZOc+CCcx21r8rvZSuXn35Js8T7wWSH8D5ilozKldNS2ezDRkDJs9
         YGMyWEOdc16PCqtSsjAUl1rR0O9yo999+MuxIkR2DBbnoUFm4PUupn4DCUxi9U2wWc27
         X1ow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SgjxWuZuGy+Kq92kL+FdbTzD/edxnxEBHpYYm2FHlRQ=;
        fh=Yc9j0iPCC/d3SPZ7pNjcBmgAqRYDeCOA5vAItirCaOU=;
        b=DLNxjpQBwhn1FsY1zlZQ0IYfw7e5bwDXz/FaxsjT9MAJOPV37yXgzEgrDAyL1wVt4T
         9duHlkoGKeZyn3TNBeUqNdcoxwccxbZntlIC+5hcKOS126a7ZrtxAit3VBNo/vh+iagF
         oXnMkcfIfrwgkuvQ3ego4DktOgz8mQvVEfjMQxcmybkvUaQhKnuKEpsogIkL0INVyKwK
         GBOyffHkIwZK0mxxh1hdj6QuvGuXkuCXLAbbxNF3Z9e5NuAxtxTEZNFgif+JDRi5YwwE
         kl3a6wZYNmdzfLrcPUyawym697f2avIVnlu8l/fvfaANA9xDP1oFifjx++m07ecckJMZ
         14lg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796229811; x=1796834611; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SgjxWuZuGy+Kq92kL+FdbTzD/edxnxEBHpYYm2FHlRQ=;
        b=PGC2nf+Cicbdw54y9bQM3x6JGuNWrguD46Runa7S98KFn5eyZm4OicMq2mIIBBNYQt
         lWl7VJg+/W/ZMAnamTkW4nSP4h78RK1+V42vZvP05WT48Bwm+GktgmAYzwGqsndfj8Ie
         X6wdghtpspPAn0JRZCTei4yEC50/ypiEnI/OupUlfibmP1YTPI0pUfpVZ4rdWiMODQ4G
         CoyiemTjzu2vNdoKrjcmhRgIAgyQshbSHA/p+06TXduLn2q8ZPdTDzuhlpiIvW1X3+Gy
         05cKcRQsP+3aZeej/nXs33F78n76ZGgBB9pYQtsEsNVtwXXx7XqD7LljV4DkSt2t2SgQ
         mWDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229811; x=1796834611;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SgjxWuZuGy+Kq92kL+FdbTzD/edxnxEBHpYYm2FHlRQ=;
        b=a2HLrcuntRDXy3fG9lZy87xRqibOlhtvf6+Jx3fPMRQucYdxCHkPyqXMuP2SWvsm88
         9Ck/56JW6TcxuCK0XGQbmfX7Qc0ksrpfAKMZLegDdQaOT9vMybSFNOLRMECBMYtGR9E8
         je99ri0hzNKsLx/2ySdIQUUMoWfdnYGHjqaSxOwYtmk5Mc18qbrvgJIbS73LNfkm0vSi
         xOqhM0QspJ7tpsbUOnDoSQBFBXof5itWXGMVgJAGnVyctt5Z5wq5dP/mOjh4faYpmKMr
         YBuvpSeW6eCE6OAfk2bzln6UiDN6WxzXAa9/2BmrlaXUQfSOSQxmDqSHlyFwiWL+jS2c
         ymkQ==
X-Forwarded-Encrypted: i=1; AL+hErEZ3B1E0wv/ceGYqPfm2KR3Je3x7PWEjYPa+V/2nmLUEKQlV2SEGJNSL0MoE5PWg7tpic5YKPUG//tb24c=@vger.kernel.org
X-Gm-Message-State: APuU4Z8YXzwUDk8ioJ7fZ2eGEFwr6qLHavMCo0PYCJEwolnOR8JYc5MZ
	s42Nsz/BUbC53OoUQ6gV/hX2BBu8PTi4ZzzcyEY7b0fR9l8d5YHZAtpVNj5lt3YhNoFZXC7M2Iy
	bUOasXCJGVenZPuPJx6CgLyLxKYNZ0hU=
X-Gm-Gg: AZFdTZed0SikzDpqEJpVaUeXsJn+3aMGgMW3q+H/MY9fTkWNWzMhmFlbkRSWHrUDzRz
	9UUu8Z+HZevfjLj1rar8Y14k7zX0yuxsXQBY68AmmT9odWTnT5dLxEMvTBLtiTwCWiV5JDqzO3k
	ahQAVM82GxR5/00Cf2IR+w6nleuLywdAUUeBEyAplkc64TEftOWVd5/wNnU5zOZhhQH3tZ8WkEZ
	qUz3uw3Tk5a56vpK8TP7Tfr8NGeYNSMgFxEDMYepXvkO5lwqh3qFwxJQ3ybv11GIcLqwjFTDBVu
	Qh+AuGxNpNUinz3eBpfRG9jZuStvevLwWyqPi5j92wEWNt3nknxWort0Ag/YG9joXzin0reyLJ+
	RfrmFtM+NBYck6qJaBo+U6bqdU7yIEjsI7k6OR1XS1YyemHkERHEV0JS+A1Qmgza8MKwgRGhaFM
	z9Fw8zCVj0kb+itBFvbSBfPyF/lBr91A==
X-Received: by 2002:a05:7301:f02:b0:378:7434:a526 with SMTP id
 5a478bee46e88-3856f8519d9mr39707361eec.14.1796229810897; Wed, 02 Dec 2026
 08:43:30 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123150224.199601-1-clamor95@gmail.com> <20261123150224.199601-2-clamor95@gmail.com>
 <CAPVz0n1GzY5BJLUZrdCgJHrkZ+45Kix7VP05EJeiY5FVycwKBA@mail.gmail.com>
 <9a9cac1b-edaa-429e-a5b5-46adba2841ab@sirena.org.uk> <20261202164138.GM43081@kernel.org>
In-Reply-To: <20261202164138.GM43081@kernel.org>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Wed, 2 Dec 2026 18:43:19 +0200
X-Gm-Features: Aa3M54pJEsKDF1CfT_LjeJF38YR6bHyoBcP_41t7DAk9zjpo23t97zVvCdJcL7g
Message-ID: <CAPVz0n3n8H9EBw3p1cwiu_Zt8DbesbO591ri-h3t+N=XNnd7Lw@mail.gmail.com>
Subject: Re: [PATCH v6 1/5] regulator: dt-bindings: maxim,max8907: Convert to
 DT schema
To: Lee Jones <lee@kernel.org>
Cc: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, mfd@lists.linux.dev, 
	Conor Dooley <conor+dt@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D1=81=D1=80, 2 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 18:41=
 Lee Jones <lee@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> On Thu, 26 Nov 2026, Mark Brown wrote:
>
> > On Thu, Nov 26, 2026 at 05:52:22PM +0200, Svyatoslav Ryhel wrote:
> >
> > > This patch is prerequisite for MAX8907 LED patch. Since Lee is quite
> > > strict to what he picks maybe you can pick this, LED and ADC[1] devic=
e
> > > tree patches?
> >
> > Please send a coherent series that can actually be applied, it's too
> > much work to pick random patches out of independent serieses.  In
> > general you should try to avoid dependencies on in flight serieses, it
> > makes everything much harder to manage.
>
> This set looks entangled with Regulator one way or the other.
>
> Would you like to take this patch and:
>
>   regulator: dt-bindings: maxim,max8907: Document LED support
>
> Or shall I take all of them and send out a PR?
>

FOR MARK: https://lore.kernel.org/lkml/20261127163612.280186-1-clamor95@gma=
il.com/

FOR LEE: https://lore.kernel.org/lkml/20261127164044.285910-1-clamor95@gmai=
l.com/

> --
> Lee Jones
