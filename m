Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796976123;
	b=1sMn0twof+egTMPrNO/I8LqJik8xB4Sxwf/kJz0VeeKzcDBqWUlikTF4cTYWu7Z+DYGf
	 xUdgGLFZyEvMfcwbh90PPjsAxGbDxElnJFYp0hVFA2qjSQ3wmWI1cKQi7Tpj91iFvBc3W
	 xaNYt06mOJ9qeXTdqXZ3/ujl1wMlpJ7cgLpH3TRoS1W0GOeHtjGI1hDsK1/BcbG/Xkl0T
	 Zc+zZED7dUj3ioI8vY2PwF0Wix4Knd593Zd3VxJaMsSZyE7kN6SyNhT83CEswbddAO3LV
	 gBKyarZ9komoGoDz64UNORrOt+5wfW/iN6K3B2aP0wXQyZ49EiowT3/O1ABtn0U9Dyg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796976123;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=flmH1tlC5VKXlByZ+Yt9f2VaPYbp7DvpvL4j3XyEyJk=;
	b=VKqbKkJmTekfWmHEXGqe/R4uCbmSHcQrXcnp47fE3H+MEJ/jg07wiCXbpthWVpWdtYxY
	 qkb92RBOdtXWWett72HTx7ntxhq78C/g/KHIY9LXBRU2pLyCEu/UiECwDPOi9n/488Xvz
	 o3SUUvPVnyAdqaHVbmrxydEKAZgnx2NtMeGYf9iWjPQ5dAts6rCI7Hsn7phbDKOmxv2F/
	 RNLJ8WLXiZCncCPIAB2lvA7AlQiGmBoR0QKO6B2uhbW9a8Jy7v1ZkXxsvNHA6w7tKVB8v
	 w6Op0TX0BBTy9Kj1h630Q9Sd7ZyNya3WKqYGl8Ehg6KKu4QzcI0vSWyePVT44559m+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arduino.cc;
	spf=pass smtp.mailfrom=arduino.cc;
	dkim=pass header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=Cuif6kQL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DED54606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:02:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DED54606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=arduino.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arduino.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=Cuif6kQL
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c39c3bb0d3so386385e87.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 00:02:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796976121; cv=none;
        d=google.com; s=arc-20260327;
        b=N/BiRLMr6sLAIikQ8VlGprfPYtAzpkqIk6JjWGhZ1EVgrG+y1rKScysD3KLlDkN9Q0
         DaMtihok5YuisY1l06IFK3TWRHddsdGMQVXqtRjcW6tfzay0DR3O7LR7LTIKnpWfjzs1
         Dt45sRI6SwTJaH2XdF7ji+6isgkKwqJy3Iz5uAg/AnjNaS58WWfQRM4i8WQ81oI3I43S
         8pKRJAq/W4iEhcX/Kk3oqcw71XbtrRcBVivETI0nFaaAUHr7fA/Qu8G/2VjmL41Kvzyw
         GW4HC/TileXfsgUAFIaB1r6Z3UZqcaEz1g0SUSpyyGvEFNdEbQL3lf9Ef/PGJPgZPGfv
         4rLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=flmH1tlC5VKXlByZ+Yt9f2VaPYbp7DvpvL4j3XyEyJk=;
        fh=RXjb2VvbmyOdFmfihekWa0LNc+9B5miJGJcT8kmvrW8=;
        b=ctRHzqWGArX0eWpU4nwY0gOIc8GSDLMAeZEK66DI9I06dBmOgRAfZjFRyDa5rxKjP0
         WdEVU1TyKqZaSuUaQlrAscPeKVcYV9OVYsWgMN+xGW8TM577bVHtoitHk+H5k5XTX3ER
         33bqnB/EepCiAKKwB7fL+py7gOm1MHQ3eQ/pSN/lr5CIR1fdHdi5eIWSwUpt3dp1zPxZ
         qGpLzRfbFexT9dtSjBZimjev/IRthim0H5urrIDfzMeblpKGO5aMpH7MoVLdY0wWsliQ
         vXbo1TCxhmjyAJfjsGMBAzhdUmsZ83fqbX/mDrkmu5XrOR7m8gdsB+X81wZtre4NM7/N
         3v/A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=arduino.cc; s=google; t=1796976121; x=1797580921; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=flmH1tlC5VKXlByZ+Yt9f2VaPYbp7DvpvL4j3XyEyJk=;
        b=Cuif6kQLslr9uS3VPLl/MoNgeci037tYhzv1RF3+x8mrHbmsqLEJD393A0Cc/CF51h
         Qzv75Gnu4aVAvO/zCQ/z4wnXscKe8L6ERw5V9PEJB0xolXjicgOAvceLQ+1fUieyH51S
         5qrBxtisP+pa8gTCXp5Xn/ZqhJp63abJkkNuc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796976121; x=1797580921;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=flmH1tlC5VKXlByZ+Yt9f2VaPYbp7DvpvL4j3XyEyJk=;
        b=VghgPdMgCnhWYYz2LjM7UaLLey94aUbHDTylzkmWansgszBore4kDnc3W5266yIWQi
         Ex+zcOnNmjAbW9j5YjSKr6Un6mISJgcMuCfDMX/XIYCdx9I+NV43jOW69/IdaJLqNxNV
         z6YMl9QhAEidmvoKF/dHrOwozj8aRJHbUkjUamKP+TNiKVvupE2Vy68iI3/qXkDeupB0
         Df8xo4cC0PXbOSM8VDTz+Gbe/YZOyANS609+CMGgSY15MwJ9//kfdmtZsKMsd01DQYgB
         Te1IZnXDs10rZSIKd8Q3ieUbn6/tJN/9WkXxRg2UIuTWOOCJbXvQIhWhW/6A5Ug7coGU
         rtSA==
X-Forwarded-Encrypted: i=1; AL+hErGL4Qm0zvHS7Cls1OM7oKEDyiUhyC1ImXGH5KACdiTSX0M3m5rWAJJ7FeVbK2g5YLwJqElU2N0yAhxm7N0=@vger.kernel.org
X-Gm-Message-State: AB4q+uErAUrYCnY90jYm3lsb577dH/twQh6iMXmL66nCYX0F5sPnMBRE
	v6EOnaT2ZdChcxU3o+zd40G6w4+uGr4UsUAJaXP7Unbeb46VUE9g9h75Z9m66F+rnwXq5eym/HU
	nlvNN7KnuT1eBBFiN7P5IDcnQwJqko6S18dCv8zeOFg==
X-Gm-Gg: AZFdTZf6sV3CdT5WT5VLT9H5UiORvRIyQlEmol0INU3OT4gmPWKhP+jp7KWnRzCLl31
	8COPk7iWaW8nD+pl5XP0G3+VRrTQXE94spl8UG3AO2Bn/JY8KjvfBQd86EBUR5YeEPIUlztWer/
	lYdBO2Fr8s6nliglH4Nc5c0ONy7SubUZJQ99UBgaqIijnF1UQDkrsKPOn0RYPY7oSsk5KdpQa1q
	GmC6i4wsJOhFZYU+BzTYiYK5DT1WIchWXTDxQcmgd8W7m/sYAlKY61+y1gvOHT7WtAz9aAANun3
	IctWVF85HC+zgh0Vkxxki3NozNnZcLSEwbjQ+RkrNIbCL9DMLmDZD69RTi0K+zH1Cn8E+13lU+o
	R8XkuveVCoIF84cEO+EGXFHmT6sZX8IS3YKiL
X-Received: by 2002:a05:6512:131d:b0:5c3:3614:c404 with SMTP id
 2adb3069b0e04-5c50556bf08mr426264e87.60.1796976121017; Fri, 11 Dec 2026
 00:02:01 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260826094950.1088288-1-herve.codina@bootlin.com>
 <20261210164033.645863-1-r.mereu.kernel@arduino.cc> <20261210183801.247a46d1@bootlin.com>
 <179692772376.542836.16556701436276040902@ping.linuxembedded.co.uk>
In-Reply-To: <179692772376.542836.16556701436276040902@ping.linuxembedded.co.uk>
From: Riccardo Mereu Linux Kernel <r.mereu.kernel@arduino.cc>
Date: Fri, 11 Dec 2026 09:01:49 +0100
X-Gm-Features: Aa3M54rcO84gxf-PjC_wnKnAwwQDX2U2XYwKn9YBgnxvGf_hkZ_wcqCZdV2fw6c
Message-ID: <CAKA1JhbeyJ=fV4jEFQ+vBvmhLFpYgSUdQRkN4X7MeK79rOpr_w@mail.gmail.com>
Subject: Re: [RFC PATCH v2 00/74] Add support for dtb metadata and addon device-trees
To: Kieran Bingham <kieran.bingham@ideasonboard.com>
Cc: David Gibson <david@gibson.dropbear.id.au>, Herve Codina <herve.codina@bootlin.com>, 
	Srinivas Kandagatla <srini@kernel.org>, Loic Poulain <loic.poulain@oss.qualcomm.com>, l.rinaldi@arduino.cc, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>, David Lechner <dlechner@baylibre.com>, 
	Ayush Singh <ayush@beagleboard.org>, Geert Uytterhoeven <geert@linux-m68k.org>, 
	Hui Pu <hui.pu@gehealthcare.com>, Ian Ray <ian.ray@gehealthcare.com>, 
	Luca Ceresoli <luca.ceresoli@bootlin.com>, Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
	devicetree-compiler@vger.kernel.org, devicetree@vger.kernel.org, 
	devicetree-spec@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

[...]
>
> Well - I guess I should share what I have worked on too.
>
>  - https://git.ideasonboard.com/camera/dt-overlays/pulls/25
>
> I got stuck for a while with things not compiling, but that pr now has a
> compiling dt-addon for the imx708, but I haven't got as far as testing
> on hardware or applying yet.
>
> I was going to try to integrate more module examples and try out on a
> combination of boards.
>
> Looks like Riccardo has beaten me to doing the UnoQ ones!
>
> But that's very interesting. I have an UnoQ in my board farm so I can
> test and support on there too.
>
> Riccardo, I'd love to see your work in progress and build with you
> instead of in parallel!
>
> Is it public ?

HI Kieran!
Warning! It's still a work in progress.
Here my repos
https://github.com/arduino/arduino-device-tree-overlays/tree/addons
https://github.com/SuMere/dtc/commits/overlay-exports-gh

feel free to send PRs.

> Kieran

[...]
