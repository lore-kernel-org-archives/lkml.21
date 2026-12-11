Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.72.192.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008535;
	b=tKvsZoXA/HdchGz9N3NzJdTX6fgGSfS3gNnG28jNE7wk6TTrtN6TruOKk6VJGXufClmF
	 KfBQAzBOluqPTAQga106mQGzaif5WX6sL1RFkQPKNxIl3q0JSHitdsNnmbt7hsekUtQsj
	 LDFd0mjkGgwN+ptdV7vAeSdsUGnzOnHmO0JFLqR8kYnf58EeGbZbsWblg4FV3jjrv6MEJ
	 FoJPD3oFRbb2QUbGkl0S0nlj2Iy1KzRj4mq+Ag3PVBkf6BjLH1UTgYqbq9G5prAR0Oyxw
	 WpzAtq53ESsFe+/0jGZGXYgwU/5ZFiEsSiA0gLif1CHK5kn2Almsx1S+eYA3gLmWF4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008535;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:To:
	 Cc:References:Subject:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=zResOt6j5uz2Igymc9wDIxEfeIwDIXQSGDQ5na/IdPw=;
	b=4+zAKYUtEWPzJCWlJ5qybTPeotFa+f29bXO4yAu+bHK01Gp+GnMACXzZS1W17BvD05XG
	 iq9wJwvptrJM5ZM5zcVMisdZhakKFhV8XvlxErJdBOH/ycVWpmCeEF3ie0ignZzdYWKZ+
	 yGFSV1aqNsxOfC1zxVP8BpcZBXopJ2BDJn/3gWc8+qKAtp0QVzeq88m/BkFHYI73P5Mg3
	 Y6TlGkPHMlpYJaGHcLY3JL2MhasDS9sn08tRqIwJZ0mzcnsPIvN5LjOpsb1QMWwzogkMF
	 PHniBoWAYjOQma9Y9PvVA7BwGes6ZmXkiqXmGqKP3OJzxtPFf/zDNO6EH3FiK7o9LPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=KC4uN993;
	arc=none smtp.remote-ip=217.72.192.78
Received: from mout.web.de (mout.web.de [217.72.192.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50D85606A682
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:02:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50D85606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=KC4uN993
DKIM2-Signature:  i=1; m=1; t=1797008532;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:NCvGtjYOG6Wo2tp0VoxIAEjrJCux
   5eJdXyAEuZN3DFd1JL5PTJPqSm5HZPCXauRwKYpE3ZK0E4xQiW+dWaf4ICd0ErpCkGFFDA3OBKV
   D2l9BJe9oyztsbuEZ522XzCUX1d3swRYUJf6z3Z2Jm0S18f+6qO53MGqZf6RNyI0X6u589BqwpT
   6cvBVcxw/pRe51XQgQqkowJlvwldlSSrk6Em//PkBXcbmITE76kz8BwfMWMF/lop7KGC2IVWjfE
   P+78P9tcT7be4ri9C/BgeCTD1ryjgql7vx9Iy9kLvJ6pOFGA4mroVpYIk3ItdIzASKsQorGIphW
   z3C8A5z+AlgA+A==;
Message-Instance:  m=1;
 h=sha256:
   XDI6/1LTygtPu1yciC8dm8S8pNzGBKEvyrR0DncaXts=:
   zResOt6j5uz2Igymc9wDIxEfeIwDIXQSGDQ5na/IdPw=,
  sha512:
   ekF4wzuokIVpoHTM+Xy247yV92stJkBnpowuQArBGS/L/VV7QNLvZ/NSAkccWHM3q33zndef+f7ycV61r1Vg3Q==:
   vrzs1WE7u0iuZfntzxryDtf4NlxJeYpGRuZ5CtAcUIaHqhotEyDoOEzZ8JVa+onSy1HF/rSr3GM3eaT7eTmK8g==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1797008485; x=1797613285; i=markus.elfring@web.de;
	bh=zResOt6j5uz2Igymc9wDIxEfeIwDIXQSGDQ5na/IdPw=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
	 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=KC4uN993apfovk7mpmANk6uYLtG7FI0Y+QM5awLPTiAJqU7VD+IbKACFrNRumg3v
	 FkUbxoOYG19VIJfzXhWOfWPz4NWpIiBfQ0j8a2xRNBg/f7O7qbdnB7zhNZuD8f9mE
	 ozstEr93YbhOmSdizrTIBPRDST9KaIhC5PklDMuzjvjQr20r9oziVx9vkWjyAuRLf
	 lZmnTkepUoOnw8tr9TGquXf8OsohzwmiLPKesT3sXRS2+IT8Kf8bZtl+UUVVpNUfi
	 jgk+I/DVdqOvfr2Y7YcNthOsCT2vAsYZ1x3ieeZsNMUpRXXtar5+RIgJuGKUKDc0X
	 o30H1h3hNSC6UKbZgA==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb105
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1Mfc4g-1y4oBB0Nc8-00fwwR; Fri, 11
 Dec 2026 18:01:25 +0100
Message-ID: <b7cb6261-3aee-4449-8756-79775ed712cb@web.de>
Date: Fri, 11 Dec 2026 18:00:59 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Fil Dunsky <filipp.dunsky@gmail.com>, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, Andrew Lunn <andrew@lunn.ch>,
 Conor Dooley <conor+dt@kernel.org>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Heiner Kallweit <hkallweit1@gmail.com>,
 Jakub Kicinski <kuba@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
 Russell King <linux@armlinux.org.uk>
Cc: LKML <linux-kernel@vger.kernel.org>, Willem de Bruijn <willemb@google.com>
References: <20261211-b4-cs7542-mdio-v9-2-a51569316896@gmail.com>
Subject: Re: [PATCH net-next v9 2/3] net: mdio: Add Cortina CS7542 bus
 controller
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <20261211-b4-cs7542-mdio-v9-2-a51569316896@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:ud9qYKzBuhBGYkFKfgj6lqNZCnbuRU2SMSimZL0eWr0W8fHA03e
 TbyMDrpT+z2T5EHdxvEqXElvOvIWifJPkbV9XOR+4dcAuwL6Tr5d/8kygNeQe2NP/50nV2V
 LxGIDPMVuxBuzHyeDcmuPSPj+HZCMfy40ghHiYk3u/aX9qfW32/OAsS9miZ/mrecOUxmuy3
 Wv3chNrawy1zueO/Jy0RA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:/HNyocHjwZM=;2LFjKPlPLwd6Iibh4pomh4466HV
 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

=E2=80=A6
> +++ b/drivers/net/mdio/mdio-cs75xx.c
> @@ -0,0 +1,221 @@
=E2=80=A6
> +module_platform_driver(cs75xx_mdio_driver);
> +
> +MODULE_DESCRIPTION("Cortina CS75xx MDIO bus driver");
> +MODULE_LICENSE("GPL");

How do you think about to add any calls of the macro =E2=80=9CMODULE_AUTHO=
R=E2=80=9D?
https://elixir.bootlin.com/linux/v7.4-rc2/source/include/linux/module.h#L2=
33-L236

Regards,
Markus
