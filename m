Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264251;
	b=ogY5uFjl4H2nXfq3SAdqOTjrp2lhfcXtCaMNOr3xX8t73FHFBJQ5VoS4icDUxEiGE/gI
	 6gRTi6vApTvIougR3RgUZl4QYhuR9Soilt4K6pk1ytWuA6yFlta0rQJuX33DfS00Pj52i
	 eJtlD9OoLSMh4eGP3ltZsLx2cBINJL+1fURZDq8HtXqUgPv5MN3cxwMtZQ3O3KriuNW74
	 ALfphJCdyigFQDN3K6Iw/Swd/SgOOnMqBOgC/FDQrr6AhBHE16Zv2Ae62vhqabqMZcsel
	 9tvLsj2zaLCi3rTIpBUbUL3GPjdvB26aGBXK/DFBXdLjeiZiSjgCBQJz5hzgDNKdihA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264251;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:Date:From:To:CC:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=yEeUoMiMaopQKJKa1A60aMrgvb48laJdWQzLg/NmZiE=;
	b=D98jWgIDthkuGyZ7Ju2mh9EOFypiIwKuQAiKQXCURKXlNjKaATxnYcGRj/ytd9NtnRWR
	 jIndmic4uWnscuL4yRbTkr2ZAsUrczfh3S9Jtpn1+19Icm4Av9RoLnLJnkHXn17X9q4AD
	 BD3BebX/wPxKPUTWt4tF5qn7f6yH9MBl+73snDfKGgy0uEN79DdHS36/x5lR5mJJjhTry
	 lsncvKPRmuf9rY+h7323OuO3YJ0IOBy4oNoC5GB+mi/62UVkirPcNDa9iikdMLMMHypRy
	 OY7MlKoflh7m+SkxZkLl6hafgaNZZU0dlJHyM2EpJxpDiRpcaXmWQDmNAAjRC2BjRQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=qEiCJwnC;
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A359E606A31D;
	Mon, 14 Dec 2026 16:04:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A359E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=qEiCJwnC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1797264251; x=1828800251;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=sgUApfSl23lOjbfK0PAdEiw4HB/1BqZXivEBxtbp6t4=;
  b=qEiCJwnCst3FxaBzk1kn35G+Wkxr8cnDrYATtLxL662UooYItJwx15la
   Ursy07xh2TiDJp78jWoaLZ8ZTUEV+zWbHB/+P2SfD+IykTRgGGbXkhUHL
   nXkDeirRCUStNoRI63O0UIA65WDXw6JArkXA3cN9N3SuGdTTG9/R+AHTe
   TQk4p5fhtQAH2OCvYpL1z+n/rIHqVeO6zjj8QYd7CGaM9lzsGinQ2yE82
   9MT806pjBxsDyJNY1Gua/Hk4SPnOYL54mqCYNOC+2nUgFvju6eVhJCFDe
   WDfzIFtRfecR7Ig8TPKp5j+VdY1OMKPUOo1tcMz5BStxinO7gnfIiU7t9
   g==;
X-CSE-ConnectionGUID: XUkrVOaXS8Gx2uQ1VTM2+w==
X-CSE-MsgGUID: ieXS+8ArROyf6/ZsaCJzpA==
X-IronPort-AV: E=Sophos;i="6.29,100,1794898800"; 
   d="scan'208";a="299302272"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa5.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 14 Dec 2026 09:04:10 -0700
Received: from chn-vm-ex01.mchp-main.com (10.10.85.143) by
 chn-vm-ex02.mchp-main.com (10.10.85.144) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Mon, 14 Dec 2026 09:04:09 -0700
Received: from MON-LT-C78453.mchp-main.com (10.10.85.11) by
 chn-vm-ex01.mchp-main.com (10.10.85.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58 via Frontend Transport; Mon, 14 Dec 2026 09:04:08 -0700
Date: Mon, 14 Dec 2026 11:04:05 -0500
From: Charles Perry <charles.perry@microchip.com>
To: Thomas Gleixner <tglx@kernel.org>
CC: Charles Perry <charles.perry@microchip.com>, Radu Rendec
	<radu@rendec.net>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski
	<krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Romain Caritey
	<romain.caritey@microchip.com>, <linux-kernel@vger.kernel.org>,
	<devicetree@vger.kernel.org>
Subject: Re: [PATCH 2/2] irqchip: Add Microchip PIC64-HPSC/HX NVM interrupt
 controller
Message-ID: <ayATdSkfZEMcJjrb@MON-LT-C78453.mchp-main.com>
References: <20261201-linux-7-4-rc4-pic64hpsc-nvm-intc-v1-0-e87ed786dc1b@microchip.com>
 <20261201-linux-7-4-rc4-pic64hpsc-nvm-intc-v1-2-e87ed786dc1b@microchip.com>
 <87tsktmhu4.ffs@fw13>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <87tsktmhu4.ffs@fw13>

On Fri, Dec 04, 2026 at 12:00:03PM +0100, Thomas Gleixner wrote:
> On Tue, Dec 01 2026 at 11:06, Charles Perry wrote:
> > All source interrupts in a subsystem share a single APLIC line, so their
> > affinity cannot be set individually. The driver therefore registers a
> > regular IRQ handler rather than a chained handler. This lets userspace set
> > the affinity of the parent NVM interrupt, which then applies to all the
> > sources behind it.
> 
> I just read this again when answering and noticed that I forgot to
> comment on this in the initial review.
> 
> You might have a look at generic_handle_demux_domain_irq(), which allows
> you to set the affinity of the demultiplexed interrupts individually.
> 

Ok, thanks. I'll add that in V3.

-- 
Thanks,
Charles
