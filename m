Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797405537;
	b=5mXeRlJu0YpN7wv7YgyaFd8iBdZacfU/TsBMHR1Q38h/VdaumQcfL9YO2TT7zEakFaHn
	 6V7LhJwrFdiPxVutIPZz7v3Rahc+flCaeXsdnZJYmR3toxooTcL9eJfm8PtzWez3JaJkf
	 WmiakWDGmDMJpVWz5tIlNssWGJZ+sWgnPe2DF844U8dthQF5L38a4osCGOlH8u4PB3HO3
	 ZWIk2Kw0Ol2Th6bDagWY3H68P6uTMvLAD9khtUekLYjc8y7uxI76ZqMTbYFHT+urkZw/l
	 X4Hb2PEAdJ3PuOvpmugkJiEdvR0OJZEf6rD16Ty5FWLbgX3PsNxTZMKcT8dgNlvGGJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797405537;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=9aNE+U+hGISiaRnYAIo2SwX8CUb2S3vtWgWhpaH+Ntw=;
	b=g6eEt5vmBHT0XFln7mW7g49sP0BvleAParqGAR3JPeSriM3UvfJ+qBbCrxMDze8xJtJl
	 /Bhp++tVc51wviOua1ugo8iwm5sZeRHmK3Rsw9ntZpTKnfzkXsDy2a3alyOZXhjNksMQR
	 9+2IQjp/KU9HJhMEggNf13mgOc2GUAAlPDskV4ka1PV9R/rmSe7GRHIk7pgqYvoF1hryW
	 5tCNvSuoXdcM7MftL3xWFt7/RTsjidiQWztn2O/MyRPozJRuJP5NClGRSW3m7+SytXh+C
	 9SKW3rWDAn/wILsP+O0GRgMWP40bVTR9gvKCgL8uO9HKvXdOrPf4Udcb5vLvT8kSamA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=weissschuh.net;
	spf=pass smtp.mailfrom=weissschuh.net;
	dkim=pass header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=mWsEfCxE;
	arc=none smtp.remote-ip=159.69.126.157
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D02A606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:18:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D02A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=mWsEfCxE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1797405527;
	bh=LZHK3RZQyYwpy4CHqJ4FYW4+Q3GGtZm29nfvDja4gcM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=mWsEfCxEW5RSbUyxXqdAtT26cBe7u7ZwUtUQygsFVe040MtcvG1Zv3+Whncp5+Vte
	 /SROMbGX1dp4HGTLt+4+uA4Gr4Ha30U4tB9EFhccY39BjKYfFqoymPy26fW8OJfA+K
	 mfgm1yRDPF1cnpSsRurX4uq9EglIH1GuwzqKY7ns=
Date: Wed, 16 Dec 2026 08:18:46 +0100
From: Thomas =?utf-8?Q?Wei=C3=9Fschuh?= <linux@weissschuh.net>
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: Thomas =?utf-8?Q?Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>, 
	Nicholas Piggin <npiggin@gmail.com>, linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] powerpc/vdso: Add support for vDSO installation
Message-ID: <400691d2-a96a-4b40-92ce-c997bf825396@message-id.t-8ch.de>
References: <20260710-powerpc-vdso-install-v1-0-3015af1aa354@linutronix.de>
 <20260710-powerpc-vdso-install-v1-1-3015af1aa354@linutronix.de>
 <9bc010cf-5160-4c20-b34f-93ca40d044e2@kernel.org>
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
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <9bc010cf-5160-4c20-b34f-93ca40d044e2@kernel.org>

On 2026-12-16 07:28:41+0100, Christophe Leroy (CS GROUP) wrote:
> Le 10/07/2026 à 08:14, Thomas Weißschuh a écrit :
> > From: Thomas Weißschuh <linux@weissschuh.net>
> > 
> > 'make vdso_install' can install the unstripped vDSO files,
> > so that they can be shipped to the target system for debugging purposes.
> > 
> > Add the necessary variables so this also works on PowerPC.
> > 
> > Signed-off-by: Thomas Weißschuh <linux@weissschuh.net>
> > ---
> >   arch/powerpc/Makefile | 3 +++
> >   1 file changed, 3 insertions(+)
> > 
> > diff --git a/arch/powerpc/Makefile b/arch/powerpc/Makefile
> > index a58b1029592c..78112e032c50 100644
> > --- a/arch/powerpc/Makefile
> > +++ b/arch/powerpc/Makefile
> > @@ -391,6 +391,9 @@ vdso_prepare: prepare0
> >   		$(build)=arch/powerpc/kernel/vdso include/generated/vdso64-offsets.h)
> >   endif
> > +vdso-install-$(CONFIG_VDSO32)	+= arch/powerpc/kernel/vdso/vdso32.so.dbg
> > +vdso-install-$(CONFIG_PPC64)	+= arch/powerpc/kernel/vdso/vdso64.so.dbg
> 
> In the previous version [1] you also had a line for CONFIG_COMPAT.
> Any reason for this difference ?

It matches the kconfig symbols used in arch/powerpc/kernel/Makefile.
CONFIG_COMPAT already selects CONFIG_VDSO32, so this is shorter.


Thomas

> [1] https://lore.kernel.org/all/20260320-powerpc-vdso-install-v1-1-b4b551689709@weissschuh.net/
> 
> > +
> >   archprepare: checkbin
> >   archheaders:
