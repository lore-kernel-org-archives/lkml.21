Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796026430;
	b=VJJOg4MTtxputzts8RGBaaa3YVxW4b4BFJusC/YmevBP7Gzpdln6UIpKDoA2u9QidVno
	 46WnSCefJjDT5jCMaaOl2Jc5XcA81OV8eoM6dQjKmSBL1pdOZvEbFv3fhgTuSAZbbR9c1
	 edYoJ2SsoNQd5GFvm+3d7MaS0vERvikR3AcQ/PufGqSJ85cvo1CBE5fxh/y+L1Inca+it
	 655JCkV6GkqUpV+OzOBGgJ8Fq4fZMyUz8Wx4mcX69VqyepZkIJyEz17jNO/ZuWpp1enep
	 2OZUtBfRLLVl0Pnu6rZQ2+VAybob5dO+toH6UpNN1HRYFMVNVOtPStm1JjDc3zcvpfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796026430;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 User-Agent:Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=Ba5B8Azccs2p/ptVGPLNWWllwvjL5gHgdyZjjBF8pzY=;
	b=4bZwf8rgBWsy5F2Fv0lXQNtWQ2WpRqLzc/OMyD/VnP/a31Mwoaky3FK7BBcZpbX7kl7R
	 IXh0xEcjysGrwEZeNUhZZQVyyt408p4VFcf7OeV7B1qfAeAai0ckoeA4IGpLM+4MX3qC3
	 PQ7tahOoQi7Bd6yJYb4C4QmcL5FCBz3pfB7a8DIEgerA9I0GOLm23jKuWV+iJRHEdXJVO
	 eQeTG3ygZJFak1qOgSG1c8cxmH3OIOS+QJNbO1yGVeRdMhKirH237DOCm7vWZAyySBJ0p
	 N6368Pq0B6Wp1ND5CZHAA80n03NlA0sdHvFnaK7tKXWZEwAtUKBdiFehsUOnKuGLUQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=zUOsfShg;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2132B606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:13:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2132B606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=zUOsfShg
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 7EC261A187E;
	Mon, 30 Nov 2026 08:13:48 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 4AB036007C;
	Mon, 30 Nov 2026 08:13:48 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D105111EA007D;
	Mon, 30 Nov 2026 09:13:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796026427; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=Ba5B8Azccs2p/ptVGPLNWWllwvjL5gHgdyZjjBF8pzY=;
	b=zUOsfShgI2klTyjqZ5EBpT6pOR/Z2P9N5nWwuHBFhFFAPbNzbiHIp1McZI8BY8UFdhTw0o
	OtpPc+EXTOeMWyTCN0ymtFp8iMdCIqqUAloZh6+WMDofa4Jtv6UVWKVUkBCzyaeiN0Mug2
	jd4sfv+1l709Ax9P73GqelPXmspiH5AUe9gOvKiy5TV8ZMgOap3zqRbcY2VfrJZdh0W4LF
	U89acJQFYi/3PmuacbnmCFNVJL3PLiDUDrs13l5KwtrrwTiY/LLNyuVIkHcu1adq1uSMfw
	j+1MV0XhjmIVKJtmIV9BzrjuDTrRgc106BNkC9lTmt/12JYOfBdek/2TfIcQPA==
From: Romain Gantois <romain.gantois@bootlin.com>
To: Ajit Singh <blfizzyy@gmail.com>
Cc: romain.gantois@bootlin.com,
	gregkh@linuxfoundation.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	heikki.krogerus@linux.intel.com,
	linux-usb@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/2] dt-bindings: usb: ti,tusb1046: Document no-hpd
Date: Mon, 30 Nov 2026 09:13:36 +0100
Message-ID: <20261130081336.5962-1-romain.gantois@bootlin.com>
In-Reply-To: <20261127132449.89081-2-blfizzyy@gmail.com>
References: <20261127132449.89081-1-blfizzyy@gmail.com> <20261127132449.89081-2-blfizzyy@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: koshi/0.3.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3

On Fri, 27 Nov 2026 18:54:48 +0530, Ajit Singh <blfizzyy@gmail.com> wrote:
> Describe boards where the TUSB1046 HPD_IN pin is not connected to a
> usable HPD signal.
> 
> Signed-off-by: Ajit Singh <blfizzyy@gmail.com>
> ---
>  Documentation/devicetree/bindings/usb/ti,tusb1046.yaml | 5 +++++
>  1 file changed, 5 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/usb/ti,tusb1046.yaml b/Documentation/devicetree/bindings/usb/ti,tusb1046.yaml
> index e1501ea6b50b..8d09c98ecd42 100644
> --- a/Documentation/devicetree/bindings/usb/ti,tusb1046.yaml
> +++ b/Documentation/devicetree/bindings/usb/ti,tusb1046.yaml
> @@ -20,6 +20,11 @@ properties:
>    reg:
>      maxItems: 1
>  
> +  no-hpd:
> +    type: boolean
> +    description:
> +      The HPD_IN pin is not connected to a usable HPD signal.
> +
>  required:
>    - compatible
>    - reg
> -- 
> 2.50.1 (Apple Git-155)

Reviewed-by: Romain Gantois <romain.gantois@bootlin.com>
