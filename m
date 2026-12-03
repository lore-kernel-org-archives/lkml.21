Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.154.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796321690;
	b=q3wMmKJI55jOn4Ld6Trh0u3YSGJr5DQMqgMl/Qb/iEosQFyWTrpOan/+yMxZ4YYNfpR0
	 A5BtpkAqIa/LpSq03UdyWUDPTV6tt5qtvS6s51o9sawhiseVB9li/FrrUCVHu4yn0gLjy
	 HAB6ripjpCAMJvEKACWpLrrJAj2bVGJZW77IOMgjEWBFkbjIzsQBTv4qsPBT+MVG10hFP
	 QOSTgylSPUh8N+ccxobdJsunJyZfmnsmwoL8amM0hUb8J1GqOOe3pWCDKfOqza7msLs2V
	 +7bd8gBUM81tjKS7qBnF4JhAwVP4pVPYVu8PTL+aEjaDVx3nJBsGxdo6fOwYT8H30rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796321690;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:Date:From:To:CC:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Ac8dX34S2hjNfg/HqQnxzWkzd+qtOEvj3eoeZEOdjbU=;
	b=GhdOEp9rXW0O0HV9bVo/Id4BiJvJASw9WwplYcZnO3WGJptWt4TQn4sI+o0VFz8lCZ65
	 ybfy2mjGL7g01Xv3xdwm/SiI1fbypHdr6AIyUiA8KV6T8OaCaLbt8HEs517EQBruv1Oeo
	 70mJRvHUMJ1H16wfzIt8HkQwf4myES3oPhKZ12TSAYHi+nRsOFTlQzYKl0lT+Dwigsh5h
	 sJdqQjBMLUWZYC90qUuTh6dd+/GVyxSkgtg0cclenr0KjfXplEaAlq8aL1m+M7uhjwdvm
	 1mmgixaPIsHfiJJyLFqPdyGCOfywXsznKztQSQDD8TlnQv0U80i7fWMm9IT3rVPemDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=jSLiZTqg;
	arc=none smtp.remote-ip=68.232.154.123
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.154.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10A4B606A32F;
	Thu,  3 Dec 2026 18:14:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10A4B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=jSLiZTqg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796321689; x=1827857689;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=si4DjhjxFVBkPyelTyPHmJz+fKZJGveHAlWfghfccyk=;
  b=jSLiZTqgYoPEgRpeHdfzfGlkHP7ZlCi+miXMXzix+9GngnvpPk2IvoIe
   4ExOYDQCpSrRBhmjW3/3Y+CWl4zlOpMrR2zh9tlG4Z5PqYurITCvd+KeX
   +NUv9j/8maK9LnG1Uy1gqbDT+ELVtiLPgScZfdCqi2dLfH6diWwnuZdzW
   1wU5U505zAe+A2GLQ8ZsIOjCp8q+jtknWfrmpUiaf/QuBaz1S6nJ+BCqb
   jimKmVSBgJA5k1qJZpdWsWA0Q2qh8yjjPRo3Y2v+i14eQHUc1Gv1ziLvS
   H8Hev6JpTUrJWzJ4Lncz767Qyj6p2GxcVVQ462F08OCs3S9YWdl8HBxEA
   w==;
X-CSE-ConnectionGUID: A+A2RozGTWiyTYdLHBcTyA==
X-CSE-MsgGUID: ypMnvc+CR3ac6qBt4LB9Zw==
X-IronPort-AV: E=Sophos;i="6.29,77,1794898800"; 
   d="scan'208";a="66434262"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa4.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 03 Dec 2026 11:14:48 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.85.152) by
 chn-vm-ex02.mchp-main.com (10.10.85.144) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Thu, 3 Dec 2026 11:14:48 -0700
Received: from MON-LT-C78453.mchp-main.com (10.10.85.11) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58 via Frontend Transport; Thu, 3 Dec 2026 11:14:47 -0700
Date: Thu, 3 Dec 2026 13:14:45 -0500
From: Charles Perry <charles.perry@microchip.com>
To: Thomas Gleixner <tglx@kernel.org>
CC: Charles Perry <charles.perry@microchip.com>, Radu Rendec
	<radu@rendec.net>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski
	<krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Romain Caritey
	<romain.caritey@microchip.com>, <linux-kernel@vger.kernel.org>,
	<devicetree@vger.kernel.org>
Subject: Re: [PATCH 2/2] irqchip: Add Microchip PIC64-HPSC/HX NVM interrupt
 controller
Message-ID: <axGxlRgFGqDfiwuq@MON-LT-C78453.mchp-main.com>
References: <20261201-linux-7-4-rc4-pic64hpsc-nvm-intc-v1-0-e87ed786dc1b@microchip.com>
 <20261201-linux-7-4-rc4-pic64hpsc-nvm-intc-v1-2-e87ed786dc1b@microchip.com>
 <874icwpzlk.ffs@fw13>
 <axCZtXnNOrJlH01G@MON-LT-C78453.mchp-main.com>
 <87ecbyodnb.ffs@fw13>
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
In-Reply-To: <87ecbyodnb.ffs@fw13>

On Thu, Dec 03, 2026 at 11:35:20AM +0100, Thomas Gleixner wrote:
> On Wed, Dec 02 2026 at 17:20, Charles Perry wrote:
> > On Tue, Dec 01, 2026 at 08:31:19PM +0100, Thomas Gleixner wrote:
> >> > +	 * Clear it, then dispatch only the sources whose line is still high.
> >> > +	 */
> >> > +	writel(pending, intc->base + P64H_NVM_INTC_STATUS);
> >> 
> >> What happens in the case that there is only BIT(N) pending in STATUS and
> >> that bit is not set in ENABLED?
> >
> > That happens only with PREEMPT_RT.
> 
> I don't think that's a PREEMPT_RT issue. That's an issue related to
> threaded interrupts. Just add 'threadirqs' on the kernel command line
> with a !RT kernel and you should observe the same.

I've tested 'threadirqs' with !RT and I observe the same thing as with RT.

-- 
Thanks,
Charles
