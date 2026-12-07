Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679604;
	b=XqxegtvXcvzFtswI4XgbJZSPT53MfFLnKQ+ulEoMuRlAHdMFsgRPOyIZuxx17ig1nOpf
	 KekJKBxaHbGwypYMaXZyrI9g5lc3q7VDQnr83FGOWHTHva19C7cG2SnbZPQ4yIUYko0Yl
	 F9WxTgLAM6XkcrfM8+djBSPh/9Ve91iSiRtE58sBjMnUCjZX4c7re2mrlL+Ka1JX7qoOH
	 FSTrWp6NJU0qiixjEDUo3kCr+MNWevVe6GVI+PYvkJ/luKJtmhK/3Bn97vTkT6z/BFkcq
	 kQvcaTAVHJonVmvtRlY7wE2CRvl/ulYUm+aXEJM8UrszU7UfczldXGus5GNOza72Q0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tJ2aS0uaDk/3MPW9nDZzxccYNwMhRFZFpMq9uzkXUWM=;
	b=sJGhPAEOZYsXLgl3790Wqdmf0/jo/l6/gRQyIXSdzsaBzQLz12NSgt0jjVD1Tr3sdAiI
	 PvHImt9Cz+yJUZVL33EKKEgvYoNuw9sgHMnox0ddV8dKBuKe1Bk+ePUZ1sTBCwC/bYmS2
	 +KvZki7i7Sx/wkdBKGNOCA0Da9TVeHT6TV0RXAbk+xRYwCzYXYMjWkY76OVVJ779YoGzc
	 hBxJGLqGIvoYl1Rh/jWKvqkoaoA3n6+vttMlbvHdSk7cBtV9GmxrJlUe4fFXqpzGmKW0x
	 mrcSY4/RXNJljIBcYG6Zrz8KQHdoE6lsNL7xM10u9g54DQUCAmsotYSMC4DniH3Jz1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OCpSExyu;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E092606A680
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 21:40:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E092606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OCpSExyu
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso8443576eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 13:40:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796679603; x=1797284403; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tJ2aS0uaDk/3MPW9nDZzxccYNwMhRFZFpMq9uzkXUWM=;
        b=OCpSExyuELSnDpy1ewlU2j4+smk04S6VUjWHlnsOBbDd+NaypvVNgw2Oy8XLi9j83f
         NCGUCqpbgMUQnP/ay+xHURZ95R54PiXoAqL4iABHFuiI4iX2l6uSfQ45FAgJQH5K3L60
         RY9sypGyN/5+MmwyiTqfVHJjoB8u8LtDP65/pB7vtA51OY1wPpHAFQPTTIgcG229pMKH
         5XJBQtqm2LXOaDNa32bJp1j8qSSRNDHUhefArKJCOdhx+NMrQ7Y0RCplyL843F+fssF8
         hJIZtMz/nABgc7h2yI1FXxeM/OKfM4+4Rc+wJ+7uWBBBaKO7qaJjbYFwzi+kAdh+ckt9
         MIeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679603; x=1797284403;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tJ2aS0uaDk/3MPW9nDZzxccYNwMhRFZFpMq9uzkXUWM=;
        b=yblVYovWH/4r6L0cyGDF5pPw+btrI08X6CM2AL7BdL66BDsfhw6ewRZeJ48UogcZky
         lFwaaUz8o1C3I8v1+B3OoYGAyCEZav/TQGS6XN90W0a3lmksUCckZfYCRZCtUGu257pz
         OUZ/HIXK07Rr5yx0YqTGF3dZnOVkq48ojS5+Duw/+lrZqP32j2Q1mdAtUG9VdbWpFgjl
         R/PvR6fQjIchNq5PjR4mP59+nMKxD08/l1Y49ArtdmA7jUiArjt/kSV0SwWVKqPzB+07
         FpXLjeYvzQWcr6P2dxCgkZZsxGfkp3sm4nb1LCzJ3sGTCZOrI9zwM24SuaBbFsg66u8X
         /sFQ==
X-Forwarded-Encrypted: i=1; AL+hErFr3Dn/lMUj5Pd6+ndlZyzYKZYZWypj9fMWKT5vRHf5NQcJG0ZkoZBbyEHKuBXBQ+MSOU2oc1kH4vTfblw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFAs2aWc9t+3Asf0dByv0gRdz+yAiTRDz6XiBHmBQ14AO3QNOdG
	8uD/HOsJfOsPVK2AnCoPL8IO1fSUvihxB/B4vUHlq7AjMlxNl6Lupu80
X-Gm-Gg: AZFdTZcZmyhHsjK4dhalrxRZMXHssgPDF9SuQWQ8jRLfzLLcvllI8ZP4v3L+CwSg67B
	nLNl4adDmNCtZuWzIikZuW70vpPxnCJ5FElfWK/KMt4G1yaTnnfLXuenUWpyAcYygsRODi4T0Xr
	zoq2Bkj7X66KP2w9bQ4iEcBmEmf2Y1Tvd4FOf8sdg7sqzEf7zYO0UW3e3+3yQMOzJDQNPe+caJh
	TrorNUlYWo3EJTN156nAFPqJkf0l/fgSfwXEM8xpZiAaplE/Fcg3mbShgrWDIyVN+dHiJW7kblL
	VOdCcWzrqkLpmcaZ/Uw+9ZPUHfLDl2WaGqB8C1qvm7TqcBmbLh/OdOiExqKq/z73WVOrnOkgJVc
	D1dgvCKqknjvM7aOrLpH9zkxPwdXCthte8txNr6pDypBSwvwBeQUhz7XjmdkWNtfv2H9ihLmUfR
	bx57oAWQdZI2W7rD+POV0XZNFpjTrg94pODWUXiJw4YGqBLeldehpCUCGjzcIeF/2wmyqytA6lw
	k0usYecxkKLjTfNVaPAEegisRjyYpv5Y+vEsD1bKTJYct779I1vEKCdE5dQQZcUwiDC0FMJclZe
	JIQClGVY3+rtsQ2VGsP+5my7E1/5lJZTKbPWHrLlCwEx8oCe9pSJhy4UeFaPVRn6aRdlwcrfoGW
	9tC0p4AAeQgGNku2szxUgKC9zEWW5eD6bMw8/tb2jxtl7v9eD
X-Received: by 2002:a05:7301:907:b0:369:f291:49da with SMTP id 5a478bee46e88-3875219bfc0mr12341689eec.40.1796679603141;
        Mon, 07 Dec 2026 13:40:03 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa43:7765:5d80:1c2b:a0eb:d0c1])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752204591sm52743596eec.21.2026.12.07.13.39.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:40:02 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Rob Herring <robh@kernel.org>
Cc: Alastair D'Silva <alastair@d-silva.org>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/9] dt-bindings: phy: allwinner,sun50i-a64-usb-phy: Add Allwinner A733
Date: Mon,  7 Dec 2026 18:39:32 -0300
Message-ID: <20261207213934.315664-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207203810.GA3287559-robh@kernel.org>
References: <20261130011623.3475209-1-alastair@d-silva.org> <20261130011623.3475209-2-alastair@d-silva.org> <20261130112408.47846-1-vinicius.eduardo.pedrosa@gmail.com> <9b3dc660c6848fff732409000070a22643a5a593.camel@d-silva.org> <20261207203810.GA3287559-robh@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Rob,

On Mon, Dec 7, 2026 at 02:38:10PM -0600, Rob Herring wrote:
> No, Vinicius' series should be fixed. We don't want incomplete bindings
> nor patches that don't apply because of dependencies.

Agreed. I have a revised binding that keeps the D1 fallback and
requires CLK_BUS_OTG ("bus") for the A733. It applies on linux-phy
next without the DTSI patches.

> Or maybe this is another case of needing a bus/interconnect driver to
> manage bus clocks?

USB1 doesn't access the PHY0 control registers behind that gate, and
works with the gate disabled on Alastair's OrangePi 4 Pro. PHY0 does
need it for ISCR and PHYCTL, as Alastair measured. On D1 and A523 MUSB
holds the OTG bus clock, while my revised A733 driver enables it for
PHY0 from phy_init to phy_exit. I haven't found a need for a separate
bus driver here.

The binding checks and the driver build pass. I haven't tested the
revised driver on hardware yet.

I'll coordinate the DTSI change with Alastair before reposting.

Thanks,
Vinicius
