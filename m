Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.154.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796859634;
	b=FDve5v2agvrLsDpoGRqe3zLXbFCIpJZfFFFPmA7o+Kv/FeCKoDIY+2F+Q9enoSUxWWt8
	 Z3Hq0PM3hPMFYjtRNbaJ4x25Rg2mzFh7CwUJweViapASXGDg3WAXhiXD0FNWah9MZcevS
	 inkSVWwJCeDkbSJZUuhLmJnkj7MQ6n4eWw1jy8X9dBS1y3iC6dxbb0AA+VZMJAqM5bM1p
	 JF2lGl56n80MtgIyeyUb/LHgIcoYuPXw8N1axdZu2uldrMiAKqmCOtoG47vyZ9hQPOLtX
	 tJXE9BZk+dNWOBk+f68bt4Hvl7O26d6brbNhVVrhnMMnOGdnPtU27IXHE//IfWMaFKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796859634;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:Date:From:To:CC:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=cdEVU7F7n9fLuClJs+x+t6FVSp0brIQLF/yjl/jW+QY=;
	b=fL7vM6Iedg2eibfDFBVkUQucp4isAsC3d5rEtk327RmH3L4FelcTrqAQzifzzRTlo+kI
	 ivDFzlk69h7lEhYa8XVzVCRi3blqfPXXcvKQOpZ/9fL/SqC944Au/PKrmE8yWoV+UXzZr
	 +CEQSO2P6J4g2kCe9L4ZcusdbpxCFUx34IQgS0kq4gttz0o8w/KzH7nd/26zsJZW8zyJv
	 K4f4usZqttDz2RFOBmxd/kj8nrSd7b2pHNbgSr0k3d653/gCpFowpk3gpAcnwXeaH/R3L
	 NrNoPvqGhBZlYDdjW3+BZUDDxS6ooSHSZarM5ETrzgFgARZLXhHp4DhjKzqfVmPKtSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=YXqNMi9k;
	arc=none smtp.remote-ip=68.232.154.123
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.154.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82218606A32D;
	Wed,  9 Dec 2026 23:40:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82218606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=YXqNMi9k
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796859642; x=1828395642;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=EXVLNiaWwOhVMjIra8uOn2VS8Mlo4dw4eu9Sq2nN2M4=;
  b=YXqNMi9krEn027Nh9qhu9pJqXVvJqVwwfGli122g1u/ft/w3NApLC/p6
   DOq5ZcsUX/SDxoQopuPf1zaKZHEmWYQQax9jG9weOmCro1OvfS93Dwe0l
   QQKNUoik6oUQIesGLWiW7gLpgmrgy0dFqO454b830ul2SBz5o7Mc+6Ymf
   5BfDxfBZr/EnOkQ5twp90wqkcbYU+RY3UeN+bP3U/vDFWrZJV/L7QHbTD
   AvzhR8SD38cvhQ2H1KSUkwugoULd83Fee5SB/TiGxoFaHBDvdly84+JhK
   l9v1dz3a41s2dPUo6UnBH5RPe9eW0IJjsuZOtLH7heM7FLK8Vdg9GASya
   g==;
X-CSE-ConnectionGUID: vIGrSlDGRIyg42OvjGPCxw==
X-CSE-MsgGUID: FcZFOTBeTGm9PJiOxbbzbQ==
X-IronPort-AV: E=Sophos;i="6.29,87,1794898800"; 
   d="scan'208";a="66697142"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa4.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 16:40:35 -0700
Received: from chn-vm-ex02.mchp-main.com (10.10.87.72) by
 chn-vm-ex1.mchp-main.com (10.10.87.30) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Wed, 9 Dec 2026 16:40:26 -0700
Received: from MON-LT-C78453.mchp-main.com (10.10.85.11) by
 chn-vm-ex02.mchp-main.com (10.10.85.144) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58 via Frontend Transport; Wed, 9 Dec 2026 16:40:24 -0700
Date: Wed, 9 Dec 2026 18:40:22 -0500
From: Charles Perry <charles.perry@microchip.com>
To: Thomas Gleixner <tglx@kernel.org>
CC: Charles Perry <charles.perry@microchip.com>, Radu Rendec
	<radu@rendec.net>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski
	<krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Romain Caritey
	<romain.caritey@microchip.com>, <linux-kernel@vger.kernel.org>,
	<devicetree@vger.kernel.org>
Subject: Re: [PATCH 2/2] irqchip: Add Microchip PIC64-HPSC/HX NVM interrupt
 controller
Message-ID: <axnm5sIf_EbO_rDv@MON-LT-C78453.mchp-main.com>
References: <20261201-linux-7-4-rc4-pic64hpsc-nvm-intc-v1-2-e87ed786dc1b@microchip.com>
 <874icwpzlk.ffs@fw13>
 <axCZtXnNOrJlH01G@MON-LT-C78453.mchp-main.com>
 <87ecbyodnb.ffs@fw13>
 <axGxlRgFGqDfiwuq@MON-LT-C78453.mchp-main.com>
 <87wlppmhz7.ffs@fw13>
 <axLiKJ8b-MTFYqd3@MON-LT-C78453.mchp-main.com>
 <87a4mkn5jl.ffs@fw13>
 <axNFnrdRAzS_eOE2@MON-LT-C78453.mchp-main.com>
 <87y0a3lgg8.ffs@fw13>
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
In-Reply-To: <87y0a3lgg8.ffs@fw13>

On Sat, Dec 05, 2026 at 07:39:51PM +0100, Thomas Gleixner wrote:
> On Fri, Dec 04 2026 at 17:58, Charles Perry wrote:
> > On Fri, Dec 04, 2026 at 09:40:14PM +0100, Thomas Gleixner wrote:
> >> Which means the input logic is edge type. The output is level type.
> >> 
> >> But you claim the input is level type too. That doesn't make any sense.
> >
> > I was under the impression that it's the device (and not the interrupt
> > controller) that decides if an interrupt is level or edge but maybe I'm
> > wrong.
> 
> If you connect a level type device to an edge type interrupt controller
> or the other way round then you have to keep the pieces.
> 
> > If this happens on an input of nvm-intc, then VALUE=1 and STATUS=0.
> >
> > The way we would handle this with nvm-intc is to check VALUE after unmask()
> > and call the interrupt handler again if it is raised. That's not done in
> > the patch I sent because I never encountered the issue.
> 
> That needs core support, but I really recommend to look into edge
> handling first.
> 
> The device driver has to make sure, that all interrupt bits in the
> device status are cleared before leaving the handler. Then the next
> interrupt will create an edge and everything just works.
> 

By "device driver" here, you mean the device driver of the nvm-intc right?

If that's the case, can I do something similar to:
https://elixir.bootlin.com/linux/v7.3.4/source/drivers/pinctrl/pinctrl-ocelot.c#L2252

i.e. add something in unmask() that checks if VALUE=1 and STATUS=0 and
retry generic_handle_domain_irq() on that bit if that's the case.

-- 
Thanks,
Charles
