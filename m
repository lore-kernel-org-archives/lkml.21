Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894013;
	b=HQ4NLIsKSV+fUyOeViIH57BHE4IPGANHA9r4/JyOKPeZAMyEBF9/4aCCPXJFGK9dbk2a
	 SWyJ8/Nx6x1CRv2m2HNOc+CpjpQTz5fSQ5F2O+k0bgqHCtbDskvnf9BrTv+4p/4hzjwSI
	 OpyPUPRqQCE6gfLfsK20AN7pC8mH1nnGaV7L7MLxB5bk1qd7Kvlvn2DBwOFKZv0qkcNcN
	 y/eE4xEIYBO1YnRBjxJZJC8urdDJx5bjzDCv5tMbyENWaCiUxJGX4giGP4UIZ8PX2gQFj
	 Sj9NF7YzSUATbAyywY7kLzNuq1/gyQNf/gqLB7oJ2BcCN4gi0gFXQt8D2qZzGJFrtZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894013;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=lBZsxW9apBAZX4c2RCP31bSljhVf92CsDDxcYOgESQQ=;
	b=3Tf1e7yXXgpRr/3WFrDq3apBR435pIKDo35QW+iTnhNSIosUHUyn9woc2JRReTr2fXLu
	 rMAIFFql4H7T2VAW4M50kH4c+hHks89ZBwBdmnVqVj7/hNQ5tiQaS0+MOSEB7JhfEffeY
	 UeT2OqJ69SCtEV6XK62ur9qP0eRs2NI95jSIzY69cUAK208Ri6vOL1oP156aNfB+HfPDc
	 0Ccalm/h1CpnpyPAXz2acpshztz8IM5XOfRQ7WdJGyKDb1nOIQ32H+CH+Y9RDm9FaRd/O
	 ixfzcwvutKAaP7z7YhkbZt97U8uG2coMAWyUsLLccMGn9Fdsyg3TlXed8hlJT46Kquw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=Lnt83h30;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65E6A606A31A;
	Thu, 10 Dec 2026 09:13:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65E6A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=Lnt83h30
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=lBZsxW9apBAZX4c2RCP31bSljhVf92CsDDxcYOgESQQ=; b=Lnt83h30G2xLHSXI2G4Ym1VGTL
	MepOrGHuBzvgksAmj1gIbmKksYXcfvYXMLmm4odgYNgqQBwDrJl/yHvWp+Yjr/BB0kK+IThf5+gnD
	mjpTDHVhAt9OqupMRWGWDZCIrt0l5xslT/X1VIZklqfEiBvJ6TXA7Lnq2xq7eFOuiwNvDk+l8/9g+
	r7XxfU452fSqIzoIf7QHzZ9kN56nSCZjks2ffWQRsFnUkJRpvDngsRyXCVgtvbq4l7mR01MOcpEbn
	TByXJxokSm8KxC6+D8pUaGnfknq7vplOscWDS+eUCKss0n2PaHkrrjMVuNazdrj1G1gKujX9kT14J
	aZe2LLPw==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Lee Jones <lee@kernel.org>, Weihong Guan <weihong.guan@gmail.com>
Cc: Sebastian Reichel <sebastian.reichel@collabora.com>,
 Eric Anderson <ejona86@gmail.com>, mfd@lists.linux.dev,
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org,
 Weihong Guan <weihong.guan@gmail.com>
Subject:
 Re: [PATCH] mfd: rk8xx: Power off an SPI-attached PMIC from the prepare stage
Date: Thu, 10 Dec 2026 10:13:25 +0100
Message-ID: <3L_JAPuKRd6vUV2gKjd6UQ@sntech.de>
In-Reply-To: <20261210014155.1436295-1-weihong.guan@gmail.com>
References: <20261210014155.1436295-1-weihong.guan@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Hi,

Am Donnerstag, 10. Dezember 2026, 02:41:55 Mitteleurop=C3=A4ische Normalzei=
t schrieb Weihong Guan:
> Since commit a9c8cbec9f5d ("mfd: rk8xx: Register poweroff handler in
> atomic phase") rk808_power_off() runs in the final power-off stage, with
> interrupts disabled and from an atomic notifier chain. That is right for
> the I2C PMICs, as the Rockchip I2C driver does atomic transfers, but the
> RK806 is on SPI, and the Rockchip SPI driver always sleeps on its
> transfer. Every power-off of an RK3588 board with an RK806 now warns:
>=20
>   reboot: Power down
>   Voluntary context switch within RCU read-side critical section!
>   WARNING: kernel/rcu/tree_plugin.h:330 at rcu_note_context_switch+0x39c/=
0x3e4, CPU#0: shutdown/1
>   Call trace:
>    rcu_note_context_switch+0x39c/0x3e4 (P)
>    __schedule+0x9c/0xddc

[...]

> Keep the I2C PMICs in the final stage, and register an SPI-attached
> one in the prepare stage, which may sleep, as it was before that
> commit. Sebastian Reichel proposed the same split in 2024 [1].
>=20
> Seen on a YourLand CodeBook (RK3588, RK806 on SPI).
>=20
> Link: https://lore.kernel.org/linux-rockchip/20240730180903.81688-1-sebas=
tian.reichel@collabora.com/ [1]
> Fixes: a9c8cbec9f5d ("mfd: rk8xx: Register poweroff handler in atomic pha=
se")
> Assisted-by: Claude:claude-opus-5.5
> Signed-off-by: Weihong Guan <weihong.guan@gmail.com>


We have had that back and forth for a while now. First going to the
prepare stage for all, then recently back for all, with a patch trying
to handle things differently for i2c and spi.

With a recent change to the SPI framework [0], we now can also do atomic
transfers - so this late poweroff for example natively.

So this is definitly not needed.

Heiko

[0] https://lore.kernel.org/all/20261119135808.2377849-1-heiko@sntech.de/



