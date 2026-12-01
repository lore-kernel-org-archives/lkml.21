Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796092011;
	b=nieVWahLV3vAKXq5GxkDWg0IzvGcBWet1HxiWYKQE7hQ0A3OH7/3jBBj0JLwqJnes4Ac
	 GU3dMqxxfe1tZO0+TRebkPKvbi67zRtw24OC7P+Y7haNYklyR3UT/J/BiGeyL2aMAdpN4
	 BEUJgNoG5wWz1WzvJHLemtknOnADn5coUNDQTZ65IbCyydD3iQ5izQLiZ1ksN7vvZFDWY
	 KzmNUHZtge5S6iHDtIwjt8bwuX/8pRA1YTnyMwa6tMfVCDiql3y8uXJh3+B/tnJCWCupl
	 549N8i+xNjckJs4rQ4lLsErd3QIsqOWeUTHnKaGPmThguCsRDPjj8VNFBadZk04j24g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796092011;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=4fijb5sCu2h01Jr9zDrx8eAApAX9ifHzyp2ovdhco/E=;
	b=WaOW1bRdpHFJzhqxFR4Lo05gDQua39G4aHQcRD9J6OWc8i/BN3aywIpEhxUP6fqbb5l6
	 wU2sEljGodiZCQvQH7MUx+FDtL2ijDU+b5rRH73yDUbVS9jzvbuLW386d8HdasdhAkUyw
	 9Er1DJplzNhXf7/YrObvsy2Sl0dLfhj8J55RbEh6RuJMKEM54agiYkdYP84qlP25wPrSU
	 d4O+LjxTY9G3fPjXiaz7zBZc2mp5Jp0Ttm+cP0ervWbDGJxN9KZvA1E7jv2ZDVbXX0qyL
	 WaGrjAEc0hm9eMbfSkxLiUCZFQwtML8q5AFGUz0TOWYw3cwv4ANUlLGqn9FM8V29QWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iav.lv;
	spf=pass smtp.mailfrom=iav.lv;
	dkim=pass header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=ArFsMnQm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.17
Received: from sender-op-o17.zoho.eu (sender-op-o17.zoho.eu [136.143.169.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 342ED606A329;
	Tue,  1 Dec 2026 02:26:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 342ED606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iav.lv
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iav.lv
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=ArFsMnQm
ARC-Seal: i=1; a=rsa-sha256; t=1796091982; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=R930mC1tQwMQl/uoGgTDNKZ48Yh6B/lqaK2R2yyPlGXC/mnJJXTvxiJZBeAoxqEmf/F7T0PP0MT5Qv5vG62gl5WFm8w/0mfO1uHHYO87HmrRptdjZRyK8pf+TY1EqAqD4FqaoeZEFwhaWeJ2S2p4W4LEvhN17f1DB1okexNjr08=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1796091982; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=4fijb5sCu2h01Jr9zDrx8eAApAX9ifHzyp2ovdhco/E=; 
	b=jfY+s7ZKC+WX5PewQNYpVkIXZOc2beVwXYD51LmR7BsyxbANSF73OLiwEiLHq32op6q8aNUuP9WzteF9ZRJMz2YsDY/qAMrE1bFRT73RjPmAQZzdjJuv7q3LTpdB4107gbleOnPHRQd0eVv/tPkIDWT2yWYuEJuk8Az9ZXZRXb4=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=iav.lv;
	spf=pass  smtp.mailfrom=iav@iav.lv;
	dmarc=pass header.from=<iav@iav.lv>
DKIM-Signature: a=rsa-sha256; b=ArFsMnQmw0ObHcTys8VO94HCZwS8HKDLtxqF0CeuRGFZO/VHoSkOC83/52agK07jOFio4BIQLqfDgJXTV0myqpfc2GfiiF6qh4JRU4HUQd3YVjM4Ghkv6fM5qthnOHJqkrPdnhbraee6sV/+ELicbXI36Q2SCOFpEWlJ/Nq8AA0=; c=relaxed/relaxed; s=zoho; d=iav.lv; v=1; bh=4fijb5sCu2h01Jr9zDrx8eAApAX9ifHzyp2ovdhco/E=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1796091980976131.1647353512634;
	Tue, 1 Dec 2026 03:26:20 +0100 (CET)
Date: Tue, 01 Dec 2026 02:26:20 +0000
From: Igor Velkov <iav@iav.lv>
To: Heiko Stuebner <heiko@sntech.de>
Cc: Shawn Lin <shawn.lin@rock-chips.com>, Simon Xue <xxm@rock-chips.com>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Artem Shimko <a.shimko.dev@gmail.com>, Guenter Roeck <linux@roeck-us.net>, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: rockchip: Add the watchdog reset to RK3399
Message-ID: <20261201-ping-rk3399-wdt-reset-1@iav.lv>
In-Reply-To: <edacd4f1-1124-4439-9eda-633c7a4a6f8c@rock-chips.com>
References: <20261027-rk3399-wdt-reset-v1-1-de9615abb0ec@iav.lv> <edacd4f1-1124-4439-9eda-633c7a4a6f8c@rock-chips.com>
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
Content-Transfer-Encoding: 8bit

Hi Heiko,

Gentle ping on this one.

Thanks,
Igor
