Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796694407;
	b=Fw231f8zSs45AfvLg5xecrv32JtZDA4VbdbT18l7cD85d/UFkxYFy3ICgj09ev4W1Mxo
	 R3a+BWtylogif81GLK/qITmGGrGYXJ7pkHNPu3OcblAz7WuBNkepANR0oCdeWK4kZttBA
	 GneMS2vrPxEx123q6GyzSfiWMrvyY+7uG9tP9YkKl9wANvK1IxAXifEfo1eZXoW5t7zVD
	 4Ep2+lWFqI7dBk1EOHGHVo9iT6XWQbyFftP/IaVSccPRUCrdWR97mU0ddbWzYJjhjml4H
	 EtMTIAWfyS+gcMBH8thGEQVPHPi83wovXFFGBPIeOgbsKwrGjWFU4b0w6fLV12gg/yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796694407;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Content-Type;
	bh=yDCIsqxm0dFBJgX8KMnOntOdsnt3hW48dsR0LG8PzQA=;
	b=5oJG6gFf3zCvUf4HRTDFaCaoUrsXgFt9mBA8qy7OfZ50HQZjEm11Q9EWLPvkslAtZXW+
	 lyyJHTScnkb1DPVjU1gAx+dJvQkMNXPxlzpZUPf11DSnhvfgyz3PrhNxqYXmklFSNMWEy
	 XyyYJUeXcDs08eL84axue2fJeAqbK8xvH9eZYX+bNAb4PO55LL86vo5L6FIsT6Da+BBki
	 wGNbqe+MBtC6X7nQ5ch2JRthxYjY9ThItzO4JmOcmpPxbSTv7zZ9SR66An7fJomC8Xhxp
	 ukVAph/tc7ajCaRCzHn01OKvB7saNc3OYlpszmu2LYdfJ0lLV1IIu59pQPbcELL/yWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZYgbr9QB;
	arc=none smtp.remote-ip=209.85.219.70
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4278606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 01:46:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4278606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZYgbr9QB
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-91b937ecbb4so62179096d6.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 17:46:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796694406; x=1797299206; darn=vger.kernel.org;
        h=content-type:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yDCIsqxm0dFBJgX8KMnOntOdsnt3hW48dsR0LG8PzQA=;
        b=ZYgbr9QBd05PJ6uS2O+Ir4lqBFjKWO25O6oemfl6E1M63V4gtBO6iTa2jc+BHMAyok
         RLxfQQ+wWVAlbAZkcPzc8xnTf2UDnsdSHKuiW9SAgyBodNKgjmdBWBkw15cQd2IZHc5P
         3xKgZ2PdnP7P5Mo61vpLAD49y0vr7hbyl2uqYl3aVCwzmXqT2Z0C19Os6fXRPWtv1zge
         +v7EQTCnSsIjqLdkEVd0fcM7HiV7lketfv6JNTjq26+4V+unh/Txy3+2O/Gs8raEefnz
         i2abxgYDH44u02tn2L91beGCGhXdI0MiMl+hfXEHh6NOVLpvYjiBEjZNAjAJ/4duaPkB
         vzwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796694406; x=1797299206;
        h=content-type:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yDCIsqxm0dFBJgX8KMnOntOdsnt3hW48dsR0LG8PzQA=;
        b=pS45W9KgHzc+EC4OLkTnhnmXeu2QohuwMXzWnPhXGi5MgPQJZsurajdyZriXN3GRwm
         02sYEE7LvFRDeFleHnNRax81Dwziu+4tlA3/09OnO09LgFQ1qhm2o5ohdMqP0FLJedv9
         9HZl8gx6yuP2FWI4WRJgNyNtjFK0cnzE5rkGk99WwVVLOvBZ/FREKd+xfUGIUgW3ezJE
         1M3eUbQQepITm8vcCuQxj0/1zg/TLSDHdvHk/hzwkEdmj2tTYzlTQhPk5EQDyM2exFW/
         O+0QRdNGudeuy1U7bYnR/nLlTCO/1g3mnd5mMfrlXO47lyhKdiA/dqN8SjpIP7JmVgvt
         as3A==
X-Forwarded-Encrypted: i=1; AL+hErGp25YlKcN3qDWQyJvm7edTaC/kJR0BYC1A9siK3iAXjtUl9Ii3Kff2jtXONvMiMxYBD51Uv1lhfZMOrR8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFS9VNf4Wnvh2L3mtpahHDBwrgO9fz9gRSlR0eQR3FazG9yQwtK
	62qh4COX5nDFLt4cWVqs4caV7IY4r1xgQTxJMKmsnJwar/CK24Pz8t7zXxznaUl6lcBpxjzPsGB
	KazzJlIaWmw==
X-Received: from qvbqz15.prod.google.com ([2002:a05:6214:406f:b0:920:f726:dc37])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:8592:10b0:921:f099:cc93
 with SMTP id 6a1803df08f44-921f099d4c7mr91490446d6.35.1796694405662; Mon, 07
 Dec 2026 17:46:45 -0800 (PST)
Date: Mon, 07 Dec 2026 20:46:45 -0500
In-Reply-To: <20261129230558.612526-1-ansuelsmth@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261129230558.612526-1-ansuelsmth@gmail.com>
Message-ID: <willemb.53e17db4a3b1@google.com>
Subject: Re: [PATCH net-next v23 00/15] net: pcs: Introduce support for fwnode PCS
From: Willem de Bruijn <willemb@google.com>
To: Christian Marangi <ansuelsmth@gmail.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Lorenzo Bianconi <lorenzo@kernel.org>, Heiner Kallweit <hkallweit1@gmail.com>, 
	Russell King <linux@armlinux.org.uk>, Maxime Chevallier <maxime.chevallier@bootlin.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Nathan Chancellor <nathan@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, 
	"Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>, netdev@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, llvm@lists.linux.dev
Content-Type: text/plain; charset="utf-8"

Christian Marangi wrote:
> This series introduce a most awaited feature that is correctly
> provide PCS with fwnode without having to use specific export symbol
> and additional handling of PCS in phylink.
> 
> At times there were 2 different implementation (this and the one
> from Sean) but Sean agreed that this can be picked and used in favor
> of his implementation as long as his case with race condition is
> correctly handled.
> 
> ---
> First the PCS fwnode:
> 
> The concept is to implement a producer-consumer API similar to other
> subsystem like clock or PHY.
> 
> That seems to be the best solution to the problem as PCS driver needs
> to be detached from phylink and implement a simple way to provide a
> PCS while maintaining support for probe defer or driver removal.
> 
> To keep the implementation simple, the PCS driver devs needs some
> collaboration to correctly implement this. This is O.K. as helper
> to correctly implement this are provided hence it's really a matter
> of following a pattern to correct follow removal of a PCS driver.
> 
> A PCS provider have to implement and call fwnode_pcs_add_provider() in
> probe function and define an xlate function to define how the PCS
> should be provided based on the requested interface and phandle spec
> defined in fwnode (based on the #pcs-cells)
> 
> fwnode_pcs_get() is provided to provide a specific PCS declared in
> fwnode at index.
> 
> A simple xlate function is provided for simple single PCS
> implementation, fwnode_pcs_simple_xlate.
> 
> A PCS provider on driver removal must call fwnode_pcs_del_provider()
> to delete itself as a provider.
> 
> ---
> Second PCS handling in phylink:
> 
> We have the PCS problem for the only reason that in initial
> implementation, we permitted way too much flexibility to MAC driver
> and things started to deviate. At times we couldn't think SoC
> would start to put PCS outside the MAC hence it was OK to assume
> they would live in the same driver. With the introduction of
> 10g in more consumer devices, we are observing a rapid growth
> of this pattern with multiple PCS external to MAC.
> 
> To put a stop on this, the only solution is to give back to phylink
> control on PCS handling and enforce more robust supported interface
> definition from both MAC and PCS side.
> 
> This series introduce handling of PCS in phylink and try to deprecate
> .mac_select_pcs.
> 
> Phylink now might contain a linked list of available PCS and
> those will be used for PCS selection on phylink_major_config.
> 
> MAC driver needs to define pcs_interfaces mask in phylink_config
> for every interface that needs a dedicated PCS.
> 
> These PCS needs to be provided to phylink at phylink_create time
> by setting the .fill_available_pcs and .num_possible_pcs in phylink_config.
> Helpers to parse PCS from fwnode are provided
> fwnode_phylink_pcs_count() that will return the count of PCS entries
> described in the firmware node and fwnode_phylink_pcs_parse() that will
> fill a preallocated array of PCS pointer with the actual available PCS
> (ignoring the one that still needs to be probed).
> 
> phylink_create() will fill the internal PCS list with the passed
> array of PCS. phylink_major_config and other user of .mac_select_pcs
> are adapted to make use of this new PCS list.
> 
> The supported interface value is also moved internally to phylink
> struct. This is to handle late removal and addition of PCS.
> (the bonus effect to this is giving phylink a clear idea of what
> is actually supported by the MAC and his constraint with PCS)
> 
> The supported interface mask in phylink is done by OR the
> supported_interfaces in phylink_config with every PCS in PCS list.
> 
> PCS removal is supported by forcing a mac_config, refresh the
> supported interfaces and run a phy_resolve().
> 
> PCS late addition is supported by introducing a global notifier
> for PCS provider. If a phylink have the pcs_interfaces mask not
> zero, it's registered to this notifier.
> 
> PCS provider will emit a global PCS add event to signal any
> interface that a new PCS might be available.
> 
> The function will then check if the PCS is related to the MAC
> fwnode and add it accordingly.
> 
> A user for this new implementation is provided as an Airoha PCS
> driver. This was also tested downstream with the IPQ95xx QCOM SoC
> and with the help of Daniel also on the various Mediatek MT7988
> SoC with both SFP cage implementation and DSA attached.
> 
> Lots of tests were done with driver unbind/bind and with interface
> up/down also by adding print to make sure major_config_fail gets
> correctly triggered and reset once the PCS comes back.
> 
> The dedicated commits have longer description on the implementation
> so it's suggested to also check there for additional info.
> 
> It's worth to mention that OpenWrt is currently using this on
> Mediatek SoC and QCOM ipq807x/ipq60xx/ipq50xx and Airoha are
> already ported in staging tree for testing.
> 
> Also realtek is using this and proved to correctly work.
> 
> ---
> Due to the introduction of Sashiko and the introduction of
> the notifier, a major reorg of the different scenario and capabilities
> parsing was needed. This is to make the bot happy (in theory, but
> it never is) and try to improve the state of the code by
> moving the capabilitis parsing to a centralized place trying to
> address all the scenario in one place.

Please address or respond to the high and medium sashiko findings.
