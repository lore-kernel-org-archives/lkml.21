Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797248808;
	b=TTrpd/iDb5cjTWjFxwU4euRvhg3z/pukrelUvSni+089qJYxySF6VFpEC/FH8hKiUcHT
	 qEmQu0kC2JCHBxjBW4+3pI49rjFSwlWhA7o/K6PUJHCtkUUf5QJv6ydjh+sGThRzaBJYb
	 CDWKj8RDKMrHTUTGuPha7W5gjFgP+dI+E8MbpJkkNveRysFv9id1Jgr13pOsJx61XVJ5c
	 xnbtfkARuhbEW2fVuchbBHQzQKLav85KYydo3awecb3c6tZiwb538AjJexzv9nB7rC495
	 Zwxvxyo3xPB27utuM4WXZvCbsaS8SzM0FMxPhK7o2oGLwCMnUQ4ovGXJxXbLTyUAnAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248808;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Subject:From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version:
	 X-Last-TLS-Session-Version;
	bh=9G15lowTa1/bKSELQtAE5llKf1iRs+7nHu3qTl/XYqg=;
	b=UpqFBUOtPhbJ9rMc78gRlH9eO/N7NY8ejGns21EOcQ6Y1p7r7xa8aNbFO0cTC7xoPxL/
	 brQ+Oxpo8b2gZQKujJzFo2zTl+0jnIwrZx0LkryxxL0vci+wWGybmYeYdzs846YCjSLtU
	 Uw/RCmxwiwbVLRa8whgBO/Tf+zg1yLGyDbUQjI4Tp8t+0D9cNTzLe4t91/7yN8EuuEJY8
	 +heQ+FahDDQKAE/9DrMWfjKmobNgvlIamk5dW2NPWeLQSNeUZn6Gswx0LyjDhMPuTU3JM
	 emQw8lW51hUWdtDGNOUuEj5mDeKH6j6dVyzWsTIPrVaUqcDaKIis9FRiJhXnp6hqjLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=CmeKZ9Gt;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B85B1606A32D;
	Mon, 14 Dec 2026 11:46:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B85B1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=CmeKZ9Gt
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id E47EF1A19FE;
	Mon, 14 Dec 2026 11:46:45 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id AA40660223;
	Mon, 14 Dec 2026 11:46:45 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 7E5D211ED2D75;
	Mon, 14 Dec 2026 12:46:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797248800; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=9G15lowTa1/bKSELQtAE5llKf1iRs+7nHu3qTl/XYqg=;
	b=CmeKZ9Gt2vpvKiN+dCh1wQBWo7lQv/VsUmvfrkZSbI/d24JBtXclJzBlNhS0hU03rND8ML
	J3cjq8yb7Fyha7w5u523+kp555oXWxiBwabbIHMoNbyJavI9yrI3qSeWZr1EEQAx/G4Vqs
	8+snCV6Whc2+UjA9f6FSJUkIB3/Kzq+4qIlJnzLaRCh/Bl6c7RxgudxGPnTo5/Vv6LUrTe
	ASk1nsxIZlQyIidocsDrnb5YIs5RD3vn11wVxVuZQIibYfNI809mdYdf90JsmBJjjDt2my
	fqLVz5TfZ2PHNmC5YjOZJUWu1c3H2Odfg36BVQ5TRtboiRNDEXS6fIliuG3LGw==
Message-ID: <e8c83ffc29a8b516e3bdfad248d0b313af92d7cd.camel@bootlin.com>
Subject: Re: [PATCH v8 1/2] dt-bindings: mailbox: add Marvell MHU
From: Paul Cercueil <paul.cercueil@bootlin.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski	 <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Thomas Petazzoni	 <thomas.petazzoni@bootlin.com>,
 Sunil Kovvuri Goutham <sgoutham@marvell.com>, 	gregory.clement@bootlin.com,
 maxime.chevallier@bootlin.com, 	thomas.richard@bootlin.com,
 devicetree@vger.kernel.org, 	linux-kernel@vger.kernel.org, George Cherian
 <gcherian@marvell.com>, Sujeet Baranwal <sbaranwal@marvell.com>
Date: Mon, 14 Dec 2026 12:46:34 +0100
In-Reply-To: <20261214-girlish-avocet-of-luxury-ade61b@quoll>
References: <20261211114750.102115-1-paul.cercueil@bootlin.com>
	 <20261214-girlish-avocet-of-luxury-ade61b@quoll>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3

Le lundi 14 d=C3=A9cembre 2026 =C3=A0 11:03 +0100, Krzysztof Kozlowski a =
=C3=A9crit=C2=A0:
> On Fri, Dec 11, 2026 at 12:47:49PM +0100, Paul Cercueil wrote:
> > From: George Cherian <gcherian@marvell.com>
> >=20
> > Marvell Message Handling Unit is a mailbox controller present in
> > Marvell OcteonTx and OcteonTX2 SoC family.
> >=20
> > Signed-off-by: George Cherian <gcherian@marvell.com>
> > Co-developed-by: Sujeet Baranwal <sbaranwal@marvell.com>
> > Signed-off-by: Sujeet Baranwal <sbaranwal@marvell.com>
> > Signed-off-by: Paul Cercueil <paul.cercueil@bootlin.com>
> > ---
>=20
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Terribly sorry, I missed it on my v9. My mistake.

-Paul
