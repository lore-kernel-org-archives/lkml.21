Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796037868;
	b=Tt0VBl5BGAyzQiF64Yt9cMMUjl49qQSge5aHGTzP7UzGzvufRizughcCqKL5AUtt6lD2
	 FfxuUNSbVX4jCQFfIHMet+PLxJZ+bEFkmyOQp+nOzZgiJMEPY4rMD81nRL6y97Y6WeDsx
	 nlPb7oYR37naV6VS+MkAVsIHgKZVyA0wuDDwJEC8Lkoq3aovdx5g5NCUOGC+WphZqrKdd
	 4W6W1kfFpJJkAHQGskpZJquBDgnf2TkScICK2n1ts6w+ucuHleansYA9nbuqR/Eulvnkz
	 LPu1NzcNWDvcVwFQ+ll1ol4d78JucwSAznVbUC2hsATRyU5HRC0U2k2LhQgMWjty2xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796037868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fSvJ7KdxPr6nPTC/bIls//fMG3XO6M37mDpgYsdV2U4=;
	b=5NEXqpBA+ocHVSTRkNWgAyHbUM3d7Aw2GJ6MyyqkWARlnTfLgtxE8myzo1s6L2LmDYFH
	 91Jdov7QMW6gPHjiv9jfPG/Fiq5ljweWNgPeb3XGAuUnL8faENq+NhjofZdX0j/2aU6FG
	 QKI8+TA8aGQT5x2BLYKQLziFtfTaIF3z91yK/AUqJpb4JqLjQF4ozNOjZo2f2VROvxtsd
	 a2yJ3rCT5MBFl6NR76SIlp2aJVLN6JDagpSQk8W9LgNvMyLOSsAbrqJxYuiysh79dZPhL
	 vcBrrxnVbKVx4rEG34kG/16QM57esL1o8jx7vBcY7DBAfCaAcNYaZWZClGFoXlDSdfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k5ODd73Z;
	arc=none smtp.remote-ip=209.85.221.171
Received: from mail-vk1-f171.google.com (mail-vk1-f171.google.com [209.85.221.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCA80606A327
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:24:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCA80606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k5ODd73Z
Received: by mail-vk1-f171.google.com with SMTP id 71dfb90a1353d-5c9e7731b34so6572983e0c.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 03:24:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796037867; x=1796642667; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fSvJ7KdxPr6nPTC/bIls//fMG3XO6M37mDpgYsdV2U4=;
        b=k5ODd73ZsVeVa3TCoweimz9ft+vrxxaHRaIzYY7Qg/MlIEdPTMJdMeF5u5eXBl6D5T
         ++no0zmv9v3IfkDF1ZYhhs42d4It1if3AVR5P4JM3ij0YjCTzSz+ayZHxRqgY5L9Uj+j
         SvaCGUoDO63rPjwHcrxnAq93jX8JiBox3QN2lecBQPdwKaee5d4+ha/1CxpDhPcNgHPy
         8lQ1Lb/Pf723lgkO7sNY+bTH+WWYyP6a6X75DzAezYBBXZucqLwCmCrwaC3yx55GrmDd
         gIpE3QkcOpkgnoocQzNea7gvatZG49F3t/swqTjiPD8lY2AkI1LW2ZNbyfqiUBPYuGOZ
         YCfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796037867; x=1796642667;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fSvJ7KdxPr6nPTC/bIls//fMG3XO6M37mDpgYsdV2U4=;
        b=JXRFc+0DF1N4AFGBMf0bfON4HJCxuI5DYowIvTxUV9hb3BpOeHgfJUfW2SkcFblcx1
         g8bAFBykitv96UVkZErVan+eTg8HvvsDs3GNV0sAewiWQ4XiQTLX182I9lJZBCAbFZXy
         ZdGegHJwaKrdqzw4/MkRUtlM3nxuL4Qu6YE97BRJ8/v1PtYNBgXa+KDEbhr7Odxhc1w6
         rtlSM6TsaWx1rJYXbzQaXUfeUS/PvRgFsszTOiIQyPdwl8g8z8fOLylXeLzxcJQjFnuG
         70ES0OHAnD+Ij7y/Eekf1nqcT/JpREB3xxf5AWnAwje1jHrsbJehqfLxous4R0S7wQRE
         EZ0Q==
X-Forwarded-Encrypted: i=1; AL+hErGE0/Rn5c+dE3aHEQ5kpSCS9ngFBf0Zgp0tUFbOdaNBHDi+OfR9Lrg2XIJmBx/2dHCxh98l7euNk5EFvOM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+dxcp7JCPPblPPYhkMxY7TIUA9POPqRL8phvxrjSp4Ds6YIQmZ
	3aIKhOS18EaVWncLvwKP4ec25Z+uZ2MzRy4/GuZLPTCO0HBwxTtv/E+u
X-Gm-Gg: AZFdTZeZ7D9xKBoR0Nuo8DWHHee/pHSc0lwQsz8EXxprz7GlX6Tk0pveHDsTAOiHzop
	aJALfn2QJSAosGUExHn1zyLAZkfC1U+FYj5QoVIL5HTMi9NSNI2CNsVOlR6y3TttOzTn5m/G7b1
	+AcleQ8zRkzWiBhTicVkdtsA5SGMwN2vGIR4rGi81Iibc7MeOXLz9RBTVGWEKu+R4+S0AmSrnT+
	kDT2kbD9l0D70OCl6IP8pKWOeEuiHj2Pu5oxwMzbFgcK/QJcLBgwExiZVFKuqVeh5PFQuzDH66v
	NPILBEdKYrY3H2CUC+SV3lECfx91x+ZO1WN5Jez8FfvpodsENSvQ9uIkjNblnbejjr+0FPasjqq
	GsF7JcSC8tBBzN0Gca82r8A63XwWkz1jjiin/yApAbXS4VX9THA3VtqEWGL94LRmUYEqn4X0nIs
	nIHJg4Em0Z50q8ALyaKdBnr3Zf6s81gQkwX+g69hMAQr3CVzD0E06xJymJUkxnijz5kpKzAzXC1
	wrNfS6n3Vxbl2Jmu79uwY5NBMYQ4joNnXpj2p+5/IeucuikdGIwaK2BIfY+LM1Eu5e43RcIZubS
	wZzjkp115e5HHnDTZdNy7laS4F9J0TEHhub6NbX6ewMuA6M0rGbp8+71yXw+aV55oTNzUZ3w2yE
	h2At8ly6cpc5/7gZ7gClFvDTL+cOmAoMu0Y4TMy3JMQl6UZ+oc1X9U6Ehz3r6Sqmf+gXY+w==
X-Received: by 2002:a05:6122:4d08:b0:5ea:a1ad:6376 with SMTP id 71dfb90a1353d-5ee8adf13e9mr21512136e0c.1.1796037866718;
        Mon, 30 Nov 2026 03:24:26 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa42:d9ac:ea7b:56e6:1aaf:485f])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5ee8b6641d6sm32480880e0c.17.2026.11.30.03.24.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:24:26 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Alastair D'Silva <alastair@d-silva.org>
Cc: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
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
Date: Mon, 30 Nov 2026 08:24:08 -0300
Message-ID: <20261130112408.47846-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130011623.3475209-2-alastair@d-silva.org>
References: <20261130011623.3475209-1-alastair@d-silva.org> <20261130011623.3475209-2-alastair@d-silva.org>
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

Hi Alastair,

On Mon, 30 Nov 2026 12:16:15 +1100, Alastair D'Silva <alastair@d-silva.org> wrote:
> The A733 USB PHY requires the OTG/PHY register bus clock (bus) in addition
> to the two PHY reference clocks.

My A733 PHY binding v2 [1] already adds this compatible with the D1
fallback, and Krzysztof acked it. Your patch adds the same compatible
without the fallback and requires a third clock.

On my Cubie A7Z, USB1 enumerated at high speed with no bus clock
specified in the PHY node. I haven't checked whether CLK_BUS_OTG was
left enabled by firmware, so this doesn't establish that the clock
is unnecessary.

Is there a manual reference or a test showing that the PHY needs
this clock explicitly? Could we keep the D1 fallback when combining
the binding changes, if it's still appropriate?

[1] https://lore.kernel.org/r/20261116105544.669029-2-vinicius.eduardo.pedrosa@gmail.com

Thanks,
Vinicius
