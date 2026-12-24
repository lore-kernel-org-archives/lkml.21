Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.27.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798115504;
	b=FP16fZ82wOf/pIkOHuAb2jAM8lWS82fR1ZwNtvtzBQQkNdLeP5ash2yQDRXMeAsbmui0
	 fpxstc6vI69GrFDzacGn2Pqc2BMMjGE0f2Tv70yjTcTCgOLgUN9s6wn/Ook+eRMZ8eSV8
	 vmn7gH5xYOaOsQ1r7ymsufn2CQWRyhxdpKCghiBM0nTDSLagrG+Ln+DIvPbAYgs2+Zxru
	 yCn/7x/oPOJedOFZnNTyNwwyiuUCuQ23HY1DCMXVTtaGjYDxd0SmrZUsIhytEGsFY160+
	 k9be0O87ZUw2pYktc2kCzhU8Ve+c2HvHuZVUB8WzX952znlOviR5cXZKvqD1sdlUcnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798115504;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Subject:From:To:Cc:Date:
	 Mime-Version:Content-Type:Content-Transfer-Encoding:In-Reply-To:
	 References:X-Mailer:Thread-Index:Thread-Topic:X-Original-Mailer:
	 X-Wm-Sent-Timestamp:Message-ID:Feedback-ID:X-SES-Outgoing;
	bh=dzrDXARYhCw8LaGyVXhL8NVycmoMXk2J5HUWnzLSP3Y=;
	b=yjla7cj1tNday9nx6m4Jj3uKWhjsQ7RRldKUfhFLqyOIgK90yZgM1sUscZzxcQLi/VV7
	 ny7dd8KLiNtJhKMyOVm+TscAmHQ07Oxv1ln0lgwYDa9ZwPVys9+UITD/tl19yFlWakVSL
	 T8oQgN2wsfpVrzmxReLhBvjSh0T89EgF6foRqSLcZUNooC1qOrYu3ijBpufaO8Gtj52YP
	 efFb+jwgDrQH4D8f9+umO7b4yLYuRaz3z84p0oehpOdtVetJxDX7Ihbjx1gN40YqBRzNY
	 jrKRnFEeR8/Nivwd7LPIse1Yv3XJsDJ/O+3n+EOT5kp/Vt3r7FfcFhj9q8HO1nbNvhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=morkel.me;
	spf=pass smtp.mailfrom=mail.morkel.me;
	dkim=pass header.d=morkel.me header.i=@morkel.me header.a=rsa-sha256 header.s=7oifpgmfn7jta425joldfbiugvoaoocy header.b=MTEsQgNG;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=QAUoLqBx;
	arc=none smtp.remote-ip=54.240.27.239
Received: from a27-239.smtp-out.us-west-2.amazonses.com (a27-239.smtp-out.us-west-2.amazonses.com [54.240.27.239])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ACBE606A31A;
	Thu, 24 Dec 2026 12:31:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2ACBE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=morkel.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.morkel.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=morkel.me header.i=@morkel.me header.a=rsa-sha256 header.s=7oifpgmfn7jta425joldfbiugvoaoocy header.b=MTEsQgNG;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=QAUoLqBx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=7oifpgmfn7jta425joldfbiugvoaoocy; d=morkel.me; t=1798115503;
	h=Subject:From:To:Cc:Date:Mime-Version:Content-Type:Content-Transfer-Encoding:In-Reply-To:References:Message-Id;
	bh=7zUOkMUBIp68/qS8c2L5SfZXEjfIaduz/em/8BXHxbY=;
	b=MTEsQgNGY2BhyMWKCQ8b38apegvFFVdblps8HhXa9UA5PPlijJjZ+sYq7xzVOd1E
	d+tQEebJTmf+AqZdhJVnm8Qxef+wBd7z87r+nDfV91XcbiS4JSmgX9kwzBOxtmmkjeZ
	AECePVgFJffnC1rXbk6FtH0qn/5Qt2AICp3bf8lY=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1798115503;
	h=Subject:From:To:Cc:Date:Mime-Version:Content-Type:Content-Transfer-Encoding:In-Reply-To:References:Message-Id:Feedback-ID;
	bh=7zUOkMUBIp68/qS8c2L5SfZXEjfIaduz/em/8BXHxbY=;
	b=QAUoLqBxBTHL0CUxCHkH5XB/rRkjnBNSpSYfqF7bZhgW200ViPR4C5aTDUqwh1U4
	h0WBALy8xq6XntqzoXCdIXwEiirBHkepCzab7f8f6as2ZMMPNEYMltLV11GXwYHVCgA
	NVouPYF6ZkUpf34aH2XG8AlzG7S7Q3JMchnayjis=
Subject: Re: [PATCH net-next v27 13/15] dt-bindings: net: pcs: Document
 support for Airoha Ethernet PCS
From: =?UTF-8?Q?John_Morkel?= <john@morkel.me>
To: =?UTF-8?Q?Christian_Marangi?= <ansuelsmth@gmail.com>
Cc: =?UTF-8?Q?Russell_King?= <linux@armlinux.org.uk>, 
	=?UTF-8?Q?Andrew_Lunn?= <andrew@lunn.ch>, 
	=?UTF-8?Q?Heiner_Kallweit?= <hkallweit1@gmail.com>, 
	=?UTF-8?Q?David_S=2E_Miller?= <davem@davemloft.net>, 
	=?UTF-8?Q?Eric_Dumazet?= <edumazet@kernel.org>, 
	=?UTF-8?Q?Jakub_Kicinski?= <kuba@kernel.org>, 
	=?UTF-8?Q?Paolo_Abeni?= <pabeni@redhat.com>, 
	=?UTF-8?Q?Maxime_Chevallier?= <maxime.chevallier@bootlin.com>, 
	=?UTF-8?Q?Willem_de_Bruijn?= <willemb@google.com>, 
	=?UTF-8?Q?Simon_Horman?= <horms@kernel.org>, 
	=?UTF-8?Q?Rob_Herring?= <robh@kernel.org>, 
	=?UTF-8?Q?Krzysztof_Kozlowski?= <krzk+dt@kernel.org>, 
	=?UTF-8?Q?Conor_Dooley?= <conor+dt@kernel.org>, 
	=?UTF-8?Q?Philipp_Zabel?= <p.zabel@pengutronix.de>, 
	=?UTF-8?Q?Lorenzo_Bianconi?= <lorenzo@kernel.org>, 
	=?UTF-8?Q?John_Crispin?= <john@phrozen.org>, 
	=?UTF-8?Q?Andrew_Lunn?= <andrew+netdev@lunn.ch>, 
	=?UTF-8?Q?netdev=40vger=2Ekernel=2Eorg?= <netdev@vger.kernel.org>, 
	=?UTF-8?Q?linux-kernel=40vger=2Ekernel=2Eorg?= <linux-kernel@vger.kernel.org>, 
	=?UTF-8?Q?devicetree=40vger=2Ekernel=2Eorg?= <devicetree@vger.kernel.org>, 
	=?UTF-8?Q?linux-arm-kernel=40lists=2Einfradead=2Eorg?= <linux-arm-kernel@lists.infradead.org>, 
	=?UTF-8?Q?linux-mediatek=40lis?= =?UTF-8?Q?ts=2Einfradead=2Eorg?= <linux-mediatek@lists.infradead.org>
Date: Thu, 24 Dec 2026 12:31:43 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
In-Reply-To: <20261222-phylink-generic-pcs-v27-13-b8ad23a7bcc1@gmail.com>
References: <20261222-phylink-generic-pcs-v27-0-b8ad23a7bcc1@gmail.com> 
 <20261222-phylink-generic-pcs-v27-13-b8ad23a7bcc1@gmail.com> 
 <20261224123049.34460-1-john@morkel.me>
X-Mailer: Amazon WorkMail
Thread-Index: AQHdk6K6VHksi1h3R7WvKUJhia3rxw==
Thread-Topic: [PATCH net-next v27 13/15] dt-bindings: net: pcs: Document
 support for Airoha Ethernet PCS
X-Original-Mailer: git-send-email 2.54.0
X-Wm-Sent-Timestamp: 1798115502
Message-ID: <010101a2a8092d0e-ca6b6bf7-5ef2-4631-ae37-4140a04f1321-000000@us-west-2.amazonses.com>
Feedback-ID: ::1.us-west-2.An468LAV0jCjQDrDLvlZjeAthld7qrhZr+vow8irkvU=:AmazonSES
X-SES-Outgoing: 2026.12.24-54.240.27.239

Hi Christian

Thanks for your work on this. I'm working on an out-of-tree GPON
driver for the AN7581 in my Quantum Fiber Q1000K. It uses the same
SerDes as your pcs-pon instance.

> +additionalProperties: false

1) Could airoha,an7581-pcs-pon leave out the "mac" reset?

14/15 requests "mac" and "phy" as optional exclusive resets, but
the binding doesn't allow them. This also came up during review
of v22 [1].

OpenWrt's an7581.dtsi sets "mac" to EN7581_XPON_MAC_RST for pcs-pon.
That resets the GPON/XGS-PON MAC. While pcs-pon is bound, a PON MAC
driver can't get that reset.

If you add resets to the binding, could pcs-pon list only "phy"? Or do
the Ethernet modes on that port need the XPON MAC reset too? I'd like
to sort this out before the binding is merged.

2) Which driver should own the PON SerDes?

> +      reg-names = "pcs_mac", "hsgmii_an", "hsgmii_pcs",
> +                  "multi_sgmii", "usxgmii",
> +                  "hsgmii_rate_adp", "pcs_ana", "pcs_pma";

My PHY driver and pcs-pon both map pcs_ana and pcs_pma and request
EN7581_XPON_PHY_RST, so they can't both be enabled. For now I disable
the pcs-pon node, but that leaves two DT nodes describing the same
registers. I'd rather build on your binding.

Both drivers also write WAN_SEL in the SCU. pcs-pon sets it to 0x10,
0x11 or 0x12, and PON_XSI_SEL to 1 or 2. For GPON my driver sets
WAN_SEL to 0. I read both fields on my Q1000K running the vendor
firmware with GPON in service. Both were 0.

Would you be open to adding a PON mode to pcs-airoha? pcs-pon could
register as a generic PHY for the PON MAC to use. I'd build on the
PON mode John Crispin mentions in his net/pon RFC [2]. A board
would use the port for either Ethernet or PON.

I'm happy to implement and test the GPON side. That can come later
without holding up the Ethernet work.

If you'd prefer to keep PON out of pcs-airoha, how would you
suggest sharing the registers?

John, your RFC says the AN7581 PON MAC and PHY drivers depend on
this series. How are you planning to share the SerDes with pcs-pon?

Disclaimer: An AI coding assistant helped with the register comparison
and with drafting this mail, but I reviewed all the output.

Thanks
John

[1] https://lore.kernel.org/netdev/20261121232654.1365615-1-kuba@kernel.org/
[2] https://lore.kernel.org/netdev/20261008143249.3439762-1-john@phrozen.org/
