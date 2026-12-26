Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798270606;
	b=rB3o7D50hOynnn97Gw6EwV3xAh42d4yIlD1D+gD38InpDaaV7qdvLCh/SgAgBed1EmKI
	 T7Z0r6luJ1/QN84dUXJaRVATDUKz4/LCexLuj5XE0SN1fufvgybZT7NB00/r0jQdkUvaj
	 ovyTmR4BKMalqg4hrmbbeIaEt49HyXfIQzmQwneUqJc5Gd8K6vvHMvXtbRFByzPl5Sjs6
	 hpN4UbDnCr4cfj5Pj8yVdh2qAHAN4dAd0DOd+3PCNznmMkZ91QZmz7U5N7LkFAsVD7gcI
	 NSaGC7JqFK5Blp1I21/+bTc4pYrHUMbbcAfJ60dy7G+PtBE404HdJyWPw4ujARqHYMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798270606;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=35dycThSXj9SdZtlfcujyN0Z1DKuioBkTDgcNpg/Iuc=;
	b=SMSk/GaDNYV9SREpk7LJvf+b51cA1+p0GMdg1dRymG0sur3AWUF6EbwygkKxJS+oGnfg
	 VOK5dQ93mdt7J5frCXLnLbotKZgTk9bqJxjl2f4vA71YYTLUWqkyIb+i3sDfWQOpjHeSy
	 8mXp1mXXAnE95E814CDyNK9CCNbnUyDQe8nsvxeXsTUluM0S3bOe6JhHykWcg0ktdMRaI
	 xKGmWvddhV1cju8x4bmGsKJ1b2FL41XNYn9Mjt+zgmVwJQXZtPyjcDBiAc/0pkkqecBnC
	 Qy311nTdgt0NLd/eAs4VK1FYkWA7DSS8zP4xP+DoIuhFUHVz6WvNXGG9heXVnYVlmTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="H15iZ3/K";
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14B51606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 07:36:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14B51606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=H15iZ3/K
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so2459768f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 23:36:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798270604; x=1798875404; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=35dycThSXj9SdZtlfcujyN0Z1DKuioBkTDgcNpg/Iuc=;
        b=H15iZ3/KMV1eQSNlglCCLc8SSZjqUDPtRhw4GmR/qNPYBjW5NyM3gf1t5+g1bAS3hr
         FSjSSqDDTrdvAIT0PGdIyWV00cACQJQSL8wpwPYEXdeqpioEDfGJ5gPpET29pQtTh4nS
         cv8Le//+RgoQVYsgSfbpObWBcibJBmTXJGuOoJDPXjSj8Ao2IV3+Z38DZv4HoEIHIpck
         aX/lLTUx5KJBdX0RGGm78GvRt+QTup6mGswlXPLApCNQi26LC+Z5sq9YnAlJWHUWRI9S
         sPNmQQMV+6UVUG+SarNXiW+uVYMWV/am7QVxoZxCkod2xGJ//J3NAY9DWC4HCOrbxu2Q
         UVyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798270604; x=1798875404;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=35dycThSXj9SdZtlfcujyN0Z1DKuioBkTDgcNpg/Iuc=;
        b=wofuqn+xKFxrW3kHFIlTNnA4daFql5ownUgKGphqsaWc07c4Hooysvz36hD4OUi7Gq
         u8oTw6x5TcvCmwVKOibOcvJUlqpRfTGdQ91HJLPUFqRXQqIPAH5CK7dbHG89eiMZeuI1
         uOdMM9qG+g3zIRZm207hpuHRpxsnVv3h0VZXWgaqxYMOmPS0Y/aMp29KIMtnt5/I/71H
         fHd+LO+J1oCxxAsPg4wgt4/dR333iltwpR3NHma99JOWBexV6pGZ0snsHAdH6vY25gr9
         9F5pes+GtMrPFiXWgDxsbFjB99ofIbU6nZYSC7ebVUbTi3GWKlsNCyCkdpxH/xEe29ZD
         Ihww==
X-Forwarded-Encrypted: i=1; AL+hErFFT6u6uCiIh3ew4qLJrItT8KFxSEPLB3fbsKHc8Kn9sHuc3LBxYESTfi8flhK6u2CEH+Raqo0bTRxopRQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRaX9MRs9K83x5hz1yZiY3fR1YOKj9lHng24P3te8+11HSeFJN
	re8+MCv4vAjdzawzdRrFiY55P2Am3A08s4SMj8blYIMZ1bYzoMV0Fxpj5Z5JM7JI0m73oe+zUSK
	ggA6H
X-Gm-Gg: AZFdTZcsWIbW4x0wh1K7MK/OwFnUrmbSRP0+2k/0SNmYVzttenfoMXZozH59nPC/E4S
	Vg4I2tWBI4jtGgrthGq1JDMVdk8pFgi4jrb/Ech7qOfKd653hSjQPyAdWLbxgzAIfqWWWzuSxJY
	1hPAwMyVRw5HE2wqYakrKZ2kse1bztDgSxr5IF9cCuixWQ/RCJbslC9GtU/AhtCreF/TJyM94z+
	iP848RYIsorVuLhWYLzyEEXjNwBUg6TP3CRZLXnnIDOFh+gS/r7+HeCEkF/8qfF8KguAQoZ2Xd3
	uJJSYTQC3Hr/PuU97mhS4JcewfTSJwWXczCtMCVD9urX5rRr8eJYUMQLD4hsg8AwX3moYCjqcAW
	nIib/HIFkinqFcsBLch2tQKpAoKr+OZg3ciRVtAngpP3HuKQFO19kkvJb6fv0e8pAaGpVZZLY30
	CscrupNm26RDtef1+di2dCWRz5A0fA0MK03flyBzmx5N4zWcd5+xB32Y6Ud/a7fTBi2gU8ve2MG
	aOUq6gFlrPjD9nPDRnCkIyUgS5FCl4u1fbhI2dKOZqN5IJXKOo1eL5B0zU91nL90IE8vQVsxkf7
	o2HRFWU+/13aDGJxhJ+5bndQWALAHTpwc5f29qFjeR7i+njwrkng3MgqFjvKR+kBB+CLSV5c56h
	F
X-Received: by 2002:a05:6000:2305:b0:4f1:5210:8d10 with SMTP id ffacd0b85a97d-4f152108f2amr9493736f8f.17.1798270604491;
        Fri, 25 Dec 2026 23:36:44 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efae474099sm40686457f8f.1.2026.12.25.23.36.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 23:36:44 -0800 (PST)
Message-ID: <796e7bed2f9c5e241c887526f1bc05f277be5453.camel@linaro.org>
Subject: Re: [PATCH v2 4/6] dt-bindings: power: supply: max17042: Add a
 temperature io-channel
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: emcp@enser.io, Sebastian Reichel <sre@kernel.org>
Cc: Hans de Goede <hansg@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>,
  Marek Szyprowski <m.szyprowski@samsung.com>, Sebastian Krzyszkowiak
 <sebastian.krzyszkowiak@puri.sm>, Purism Kernel Team <kernel@puri.sm>, Rob
 Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Sat, 26 Dec 2026 07:37:34 +0000
In-Reply-To: <20261224-b4-max17042-v2-4-56e1d576995b@enser.io>
References: <20261224-b4-max17042-v2-0-56e1d576995b@enser.io>
	 <20261224-b4-max17042-v2-4-56e1d576995b@enser.io>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1-4 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, 2026-12-24 at 03:28 +0000, Erik Peterson via B4 Relay wrote:
> diff --git a/Documentation/devicetree/bindings/power/supply/maxim,max1704=
2.yaml
> b/Documentation/devicetree/bindings/power/supply/maxim,max17042.yaml
> index 2d9bad1c658c..44ae3bc07844 100644
> --- a/Documentation/devicetree/bindings/power/supply/maxim,max17042.yaml
> +++ b/Documentation/devicetree/bindings/power/supply/maxim,max17042.yaml
> @@ -43,6 +43,15 @@ properties:
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 Resistance of rsns resistor in micro=
 Ohms (datasheet-recommended value is 10000).
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 Defining this property enables curre=
nt-sense functionality.
> =C2=A0
> +=C2=A0 io-channels:
> +=C2=A0=C2=A0=C2=A0 maxItems: 1
> +=C2=A0=C2=A0=C2=A0 description:
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ADC channel that measures the battery's t=
hermistor, on boards that
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 wire the thermistor to an ADC instead of =
the gauge.
> +
> +=C2=A0 io-channel-names:
> +=C2=A0=C2=A0=C2=A0 const: temp
> +
> =C2=A0=C2=A0 maxim,cold-temp:
> =C2=A0=C2=A0=C2=A0=C2=A0 $ref: /schemas/types.yaml#/definitions/int32
> =C2=A0=C2=A0=C2=A0=C2=A0 description:
> @@ -67,6 +76,9 @@ properties:
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 Voltage threshold to report battery =
as over voltage (in mV).
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 Default is not to report over-voltag=
e events.
> =C2=A0
> +dependentRequired:
> +=C2=A0 io-channels: [ io-channel-names ]
> +

Adding the reverse (io-channel-names: [ io-channels ]) as well would reject
a stray io-channel-names without io-channels (similar to e.g.
maxim,max8903.yaml)

Cheers,
A.
