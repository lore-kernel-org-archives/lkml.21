Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797049458;
	b=XRboxR7X46eJ/3iFIz1+bZs+yIAizRYtJ/v773m2DxErE4NG4QhjX/NIf9/iU3zUM54R
	 JEyEKvxDv4mHSImObSyLlDz7RvEXV5ApaS1QLuQV/U2vjAJM/ga8Itu13wF7ST7nOa1q4
	 wH8l43mJdofDhTqhBg1amx92Tmz7o4WRd7v09yQag3TT6XxhZ/u4L7KPMjF/DghYjOPv8
	 RtmBjbiYWIUpde/U35Ou3oXmSJOffPBWFNQhH+Obv3134GwM5u0T6mzSqh1iExshrGGG9
	 ZFAB68PCTiUuFHJmwSscLyIRK5NNCmv334Z4lTFk0J5Y8MI8dldb9B3cpB7UkbZC7wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797049458;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=so5L26jaUUtljAK6uFP/DF1DEa5mFJkMMs6gfjJw2ng=;
	b=Y0yWBqjj2QtJL6CZl+56f8MsdwHh16b8wfYzCXKjxL2gDZdOW3Zp8fTuN2VQMmt+RmLd
	 A/ubt0FySjMgIOByU7le0yEQM0DsS2X9kdd7Ppyev2F94XOlgxF3JHjRn4gSfxAbHrHGp
	 jwKMqneQdxCW3Dkf9lCDk2nx0F8EzY0OoJVOPzzwrLBx4tv4iUQy4PWxXDlpMymJ521L3
	 45CWinrE8bZyPL3xxNutgkujvfF8ItlhLBZlK1zux797ClqRl2OWYvHQhIgGfDpDMo+9P
	 MWcvN99PSYGjia3rASTwC9PBKlLcYkoYXYKqE2d06Mh3MWTSt0jUSxz/hKjufSilDsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=KbHA6wrf;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A6AB606A31A;
	Sat, 12 Dec 2026 04:24:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A6AB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=KbHA6wrf
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 6194440E0225;
	Sat, 12 Dec 2026 04:24:16 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id I_CKRSeyeSzX; Sat, 12 Dec 2026 04:24:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1797049452; bh=so5L26jaUUtljAK6uFP/DF1DEa5mFJkMMs6gfjJw2ng=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=KbHA6wrfZfi0mSaDEuo/PpjWwMveiEln3x+AXblqL7RCIvepoYNQsF73m9I+nqGF8
	 yfCLAhtIDF/qOgyHatdxQh/rG0xEpDj4W6Rx60vdIey5CiiLoVRRC4Oq2EUhkUgi3O
	 1V/xHE+nHdtEjW59K0Q1BgJn3kcoONeYkf8vmUKGktp3VPSeAQzFAfEjyPSi4FH9OT
	 qpDxTDMezLl2M06qaU/cHOf5eFNk/XdXF30ojVKLz/elCXE0JPJpi3yDLNXMphaRU2
	 TdGOABFeWiIjRoZhw7C0wTvfsri2uWJAn2RVdD6ZmsOwjhaAWL8iWk9gmCtcwZILYL
	 owd+tIbA2P6JwKFMIPImqDFgIDb5CzgDlDFTCYVGTqoDS/3qjWF4pRiZG9kUlcH46t
	 7Rj1Xp/n7AOyEiR8XlZNC21S4+nKWPoqUqcBBxPCPny50/pATo6XL32DfQ+Ch33ny6
	 mdICNi3fHLhRlMILGnY56W3WXwSWffLYG2zF2H8WXp3TUsES1kNQbDwd6sJSDd9YmK
	 dKxzaUDMJ1O3hVPwpVbXHHP0f3GdZpGq72+yk8NAt34I9YBr5Bj1F2cY5Vkiy1VyGC
	 T07L7eUhGrzdnmhb89FXwdBVg+Wvc+yUKMJopTdhERAtK8UDi+5GT/MHedh0KvzBX6
	 sZ8x+Hqvu+VUfXqlGb67Ilpg=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::1b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id DF88D40E00DC;
	Sat, 12 Dec 2026 04:23:57 +0000 (UTC)
Date: Fri, 11 Dec 2026 20:23:54 -0800
From: Borislav Petkov <bp@alien8.de>
To: Ryan Chen <ryan_chen@aspeedtech.com>
Cc: Stefan Schaeckeler <sschaeck@cisco.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Tony Luck <tony.luck@intel.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org, linux-edac@vger.kernel.org
Subject: Re: [PATCH v9 09/10] EDAC/aspeed: Add AST2700 support
Message-ID: <20261212042354.GFaxzMWjErptOmzAZx@fat_crate.local>
References: <20261211-edac-v9-0-c8fa9101bb42@aspeedtech.com>
 <20261211-edac-v9-9-c8fa9101bb42@aspeedtech.com>
 <20261211065151.GGaxudh9xevJw45GNX@fat_crate.local>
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
In-Reply-To: <20261211065151.GGaxudh9xevJw45GNX@fat_crate.local>

On Thu, Dec 10, 2026 at 10:51:51PM -0800, Borislav Petkov wrote:
> On Fri, Dec 11, 2026 at 11:06:21AM +0800, Ryan Chen wrote:
> > Add support for the memory controller in the Aspeed AST2700.
> > 
> > Unmask only the ECC interrupts and mask everything else, rather than
> > trust whatever mask was left set, since the driver doesn't handle the
> > other events on that line.
> > 
> > Signed-off-by: Ryan Chen <ryan_chen@aspeedtech.com>
> > ---
> > Changes in v9:
> > - Report errors through count_errors() and mark the AST2700 as having a
> >   single address register.
> > - Also clear the interrupt of every error whose counter is non-zero, so
> >   that an error counted after the status was read isn't reported twice,
> >   as reported by Sashiko.
> > - Retest and update the log below.
> > 
> > Tested on an AST2700 by injecting a correctable error with the memory
> > controller's error injection; the failure address is above 4 GiB:
> > 
> >   # mw 12c00000 1688a8a8; mw 12c00080 31
> >   EDAC MC0: 1 CE on mc#0csrow#0channel#0 (csrow:0 channel:0 page:0x406043 offset:0x510 grain:16 syndrome:0x0)
> > 
> > Each injected error raised one interrupt and was reported once, and
> > the interrupt status and error counters read back as zero afterwards.
> > ---
> >  drivers/edac/aspeed_edac.c | 76 ++++++++++++++++++++++++++++++++++++++++++++++
> >  1 file changed, 76 insertions(+)
> 
> Sashiko has a question here:
> 
> https://sashiko.dev/#/message/sashiko-outbox-262515%40kernel.org

In any case, all but this one enabling AST2700, queued.

Thx.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
