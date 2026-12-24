Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.27.105
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798128222;
	b=Ldacdwu0YOIGx4O12dMTQkK5kXmbDLYUBNMQT5Ol/Xn4+db9eK4eXVnZMzt/Db4T+5Kn
	 VSa/JzuMmThyKbAV4NJGnN66lgWaUqk7J5xOnrcD10hg+v0TIpGeYeKk8aqoYrWjk980j
	 zIjsT+5uQffSsnK1eUJeJymnHBM37irYKTWCUzlIRytWDlguffuWnE+VDNv51ZTfNSHRL
	 9LmAha9n/qdOztPpooOAVfeRkwW967AmgT481ZS28Aek8D9ymwO4QsEvVKjMV2UqpPFFk
	 ZaaU9urdIaHe+eP2jYpwfroSMR0nW1dcGLmyOKzA6PefY4hz7A0J/wVU3ll1ALEkgBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798128222;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Subject:From:To:Cc:Date:
	 Mime-Version:Content-Type:Content-Transfer-Encoding:In-Reply-To:
	 References:X-Mailer:Thread-Index:Thread-Topic:X-Original-Mailer:
	 X-Wm-Sent-Timestamp:Message-ID:Feedback-ID:X-SES-Outgoing;
	bh=JCtt1X64Ku3wrBabfTh/snQ6Az0ZRsXi5qR2SPqKPi8=;
	b=ReGBaJEMq3fMGHo/PB29RuSijPLb/o8MfxS02Hv6dpcxTSpyP+nY4tBH3dEn9ttrpNee
	 ZhddECn/yMSJ1E6nsSVIUtnBhZfM76GtkSwp41z+pmFV76tQxTc72urAo6ZsNxjgjKuW0
	 Y/sfY9h7kxxfK8kfM3lVL3rdS/TOsshyou3dzMZdX49nBGZVfwhPqrAwPeYtnDtITFwpC
	 569rAWUoSypmQDlDTWCEVgi2ZEeDz2RwvWrbeVticY1WNsGhShiG/RzoZGQcI5TY9NzvF
	 XfaMaYjWH7lZ6YMPsSi0//W1+vvlfqCbhT5976QfltPYXIo2vGXbfrNRbfnF4qT1CVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=morkel.me;
	spf=pass smtp.mailfrom=mail.morkel.me;
	dkim=pass header.d=morkel.me header.i=@morkel.me header.a=rsa-sha256 header.s=7oifpgmfn7jta425joldfbiugvoaoocy header.b=FQ0pKTFQ;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=FTYUS8wF;
	arc=none smtp.remote-ip=54.240.27.105
Received: from a27-105.smtp-out.us-west-2.amazonses.com (a27-105.smtp-out.us-west-2.amazonses.com [54.240.27.105])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 264AA606A337;
	Thu, 24 Dec 2026 16:03:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 264AA606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=morkel.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.morkel.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=morkel.me header.i=@morkel.me header.a=rsa-sha256 header.s=7oifpgmfn7jta425joldfbiugvoaoocy header.b=FQ0pKTFQ;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=FTYUS8wF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=7oifpgmfn7jta425joldfbiugvoaoocy; d=morkel.me; t=1798128221;
	h=Subject:From:To:Cc:Date:Mime-Version:Content-Type:Content-Transfer-Encoding:In-Reply-To:References:Message-Id;
	bh=JCtt1X64Ku3wrBabfTh/snQ6Az0ZRsXi5qR2SPqKPi8=;
	b=FQ0pKTFQvSuZ3f3pHfPwmyQLWOZb8NGR1IXmAVJlX/Guk+9/pyJXavL5+xSKqjCU
	cz5RPUI/+L/lDoE76hBx2CDRISBck9qRU5PP+8hQxScWzNyKFuNx7kmYyA583tcEBES
	FwI6btMHT6iUzwdRJkU0LFndp9z/eZqoQ5ebyYjw=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1798128221;
	h=Subject:From:To:Cc:Date:Mime-Version:Content-Type:Content-Transfer-Encoding:In-Reply-To:References:Message-Id:Feedback-ID;
	bh=JCtt1X64Ku3wrBabfTh/snQ6Az0ZRsXi5qR2SPqKPi8=;
	b=FTYUS8wF5uokBPnXjjP93LyHmuTVMGCHkWKz/qnJeHuPJTGDgtmjnkztUiCMpU0u
	haGn80b/fKh9Jd0PBA4BxbXgvt54FL99cew1d/1fvRqT1nSzYW6I96aAL5zCJFAq++u
	qujm9lmtHTYlmock0WaZ54SbGn/FLQ5wIDlmt60w=
Subject: Re: [PATCH net-next v27 13/15] dt-bindings: net: pcs: Document
 support for Airoha Ethernet PCS
From: =?UTF-8?Q?John_Morkel?= <john@morkel.me>
To: =?UTF-8?Q?Andrew_Lunn?= <andrew@lunn.ch>
Cc: =?UTF-8?Q?Christian_Marangi?= <ansuelsmth@gmail.com>, 
	=?UTF-8?Q?Russell_King?= <linux@armlinux.org.uk>, 
	=?UTF-8?Q?Heiner_Kallwe?= =?UTF-8?Q?it?= <hkallweit1@gmail.com>, 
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
Date: Thu, 24 Dec 2026 16:03:41 +0000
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
In-Reply-To: <60bc3a0e-715e-4d63-bbb3-1e7cc2c537db@lunn.ch>
References: <20261222-phylink-generic-pcs-v27-0-b8ad23a7bcc1@gmail.com> 
 <20261222-phylink-generic-pcs-v27-13-b8ad23a7bcc1@gmail.com> 
 <010101a2a8092d0e-ca6b6bf7-5ef2-4631-ae37-4140a04f1321-000000@us-west-2.amazonses.com> 
 <60bc3a0e-715e-4d63-bbb3-1e7cc2c537db@lunn.ch> 
 <20261224160306.84177-1-john@morkel.me>
X-Mailer: Amazon WorkMail
Thread-Index: AQHdk8BXl/X7yc9JTB2Tza12vqtxJA==
Thread-Topic: [PATCH net-next v27 13/15] dt-bindings: net: pcs: Document
 support for Airoha Ethernet PCS
X-Original-Mailer: git-send-email 2.54.0
X-Wm-Sent-Timestamp: 1798128220
Message-ID: <010101a2a8cb3d67-5460a76e-2be3-4a94-9404-224d877d70b1-000000@us-west-2.amazonses.com>
Feedback-ID: ::1.us-west-2.An468LAV0jCjQDrDLvlZjeAthld7qrhZr+vow8irkvU=:AmazonSES
X-SES-Outgoing: 2026.12.24-54.240.27.105

On Thu, Dec 24, 2026 at 03:27:09PM +0100, Andrew Lunn wrote:
> Also, in theory, out of tree drivers do exist, but for mainline we
> don't care about them, or take any account of them. Only once merged
> into mainline does backward/forward compatibility kick in.

Hi Andrew

Understood. I'm happy to adapt my driver to whatever gets merged
into mainline.

I mentioned OpenWrt because that's where I saw the XPON MAC reset
assigned to the PCS. What I'm looking to establish is whether the
Ethernet modes on that port actually need to reset the XPON MAC.

John Crispin's net/pon RFC mentions that his first driver is for
the AN7581 PON MAC and depends on this series. That's what prompted
me to ask how the two would fit together.

John
