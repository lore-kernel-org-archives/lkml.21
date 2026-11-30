Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032639;
	b=HV7kmC9oHeeQYxWr/VSLZTncIN4t2aaOS7MjAxaSAZnzoXDQMUJBNbYIHwk7zyA9Bu56
	 y6fGOPDBEqzN2iRSlHM0xjZeukJgMnXQgXAkXoxJIZR3YuQ7ktRGcQLT1NU7+TLENU3cZ
	 hicxTgEM8ckn3D0tVFzEyvx+jWR76c6rQLPI3xpQpJ+stNfuHptXFG60KupS1zPgjEW0j
	 m/OkjG+1OITdUGIRk5hHk9bizVnfbOXLOQW4mAoz4rxYBwm0Tb928ALeInyhMv3ls9dml
	 Hv5Aydk6xeM970Q7pUQJYOEHGi8HOuWwwrnSY7BoI2mt01aJXPO3lQ+e2kTfL8HAR4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032639;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=iK60ocFjEAVHc6Rin0QYxQpkGro4UYmt60daqH/xH9k=;
	b=jtZc3401a4d99lpkwa+6g2VMmMTA4WfG3U10mbAmORmGw8v4DU0Yo46Mt8gVQgpBvPgI
	 2jnLt0r45xJlZ9rvf4SGAXsamZ7o1teVtMbEIYGSgPGtZ5Qv+gTEPxOanXG92uIlFaR/Z
	 hxQFSBRwvXVvWc+qHUMkhsOl+Uo9rgMOf7uy3Slxci7VmGKrfXzDJWzEZRjyvIAKEHvuT
	 Fi9LCVDLgO0vgDDydJI9834joEY4VUoFtYCPvVgrYvZ6CsRYynzGufaYqKJ72cJkjLSa+
	 E4vecLM2XdUJTuqgNGqHvAfMokWtw9FLzuhNtIHj9p5CXC+sU74LnOneMg0GhkHTgCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FlvEDxRQ;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9772606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:57:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9772606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FlvEDxRQ
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so7200433f8f.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 01:57:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796032637; x=1796637437; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=iK60ocFjEAVHc6Rin0QYxQpkGro4UYmt60daqH/xH9k=;
        b=FlvEDxRQvSnxStMmR90EdAFWTGggowORGm5tIGMwPaSm2ieHAJeHBWDx7zXEr8WCqn
         3/VihOM9FOd2kv0/BVHD7IPtVTaZZkXNfYzjdOq3F1+ExyzRTy+ct8CyZPODbfE5WQtw
         ae/sZY59qzfezO7vfXrOE4Bo1S4zcNUB1N8TZh3Vy3ThcyU3F3qsIqSaf+MiUoyvwtNj
         W01WixuRQ9T6htOeRdV1ru59VCq/kpPqgFQeGXrbBmi8SCGhqPiO8QRYn7d47fZXdwv1
         mWJH+q/HHMYZaZQqLwAYZfFbX8pb/8sajA3DlxYmMoK3yeRN9ndf0fNrAtzgDLxxVSiP
         CcSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032637; x=1796637437;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iK60ocFjEAVHc6Rin0QYxQpkGro4UYmt60daqH/xH9k=;
        b=Oq5KK7jGYGkR5xVMN8q+BRjcVWADGyZxDjK8ji/nbkWg1LU4UA9zcdXQtkVE9a2mrb
         Zg3eQkOW497VWElz7P7O/Tf+YKtf558HcgTBTaJeulBKCd4RSO3zmBqcu5DaE3xqecbN
         MkRl6LIjZnbnEr9b/v0NvGTRlumdt4pNQX2oTnvbqRRYhsfvx6yGkGIDe8jdPSsDxDTx
         8wFigapIFn6s0R7i4Qhr54hdfCWcJMIr5Kb/VaOK/O3Z75EpAw2KEKOZ/7gPPAOzV9Ja
         FdKaHGxyKHIbc/9emA6mtndhOOLXoquuQqyHPqVbZFNc+1jOEal0sdyms8FdDVIK+LEz
         fKNA==
X-Forwarded-Encrypted: i=1; AL+hErFc+X1ASCtG1k3qwNiiJxeMF6zcuI7f/3ygwDz0j6b/ZpA4P7AAS4+byC+md16zrzG69Tp+/JyI4/3ZZEs=@vger.kernel.org
X-Gm-Message-State: APuU4Z++4ynR3ZiUFssGQi+1/zWq2FsOMTE878dXib8UMHYEZcPO/ybE
	JoryM0JLR+l23vs+cLymB9YabE73RFyAfaeusywNCYKp0A04K9IZayNJdIxGuSTWNM0=
X-Gm-Gg: AZFdTZdQSSQsWeNOn/uWj3FIXLsJlPsK9YMnM04VdU2xK8pnU3sjkXznj8FiTkbqKwv
	txIU7YOXPbb9lZs7Rj1/D72/07FhrfwqVEBS8IEYqEgkM/ObODe33Q9nig2WiPbe6UbviryxWNw
	MDZZLnXd6Ec9c+S4DHzbvOQUj3OwvTrf7gVXJdYq5hPP3ooQppbHfI24JMA1mSw9+OPj8or9IVp
	JQrdoDBWTAv8TvS6PRxhCSCMlz88HSvK5flhsovoN66J/UoepgsA7vTttNJi8ZbeF9nBNlEVAQO
	6qUN2b2P3GIv3uzPRruf2bTnstkVEgH8fMKZv4DIcZAceCLbHfTKFeGJBe1dthIM38yQV9rCZY4
	CR+Og2w50WK+eFM8vnEY/57vfrmKD32IJ9gZ7e7quKIC8sRzfEmDrz2CR+CO1wc6u9mbh9LJj0i
	NOKm7YO9gez0oPZHJaNeQE6OvLrvoLUE/iTaY0VXWgvr8iYBZHu7FvjJYPnC4M3T4nfQJp1R3G9
	6g8Ztf1VRKrLhQHAKpEXWEt56vQtwUytCi9Gn0ISeXQq17V153j15259hF2onjCvX4IgorHHd/1
	OJXB3c+TGXrIujewWoYfcWgfeazRB21Hbrk=
X-Received: by 2002:a05:600c:638f:b0:4aa:2339:a375 with SMTP id 5b1f17b1804b1-4bb8880607cmr628677485e9.13.1796032637155;
        Mon, 30 Nov 2026 01:57:17 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8533579csm781540715e9.2.2026.11.30.01.57.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 01:57:16 -0800 (PST)
Message-ID: <ff91db46fb6a98d3f600f1e7553d544416318554.camel@linaro.org>
Subject: Re: [PATCH v2 2/7] Input: s6sy761 - split into core and I2C modules
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Lukas Timmermann <foss@timmermann.space>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
  Conor Dooley <conor+dt@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
 Peter Griffin	 <peter.griffin@linaro.org>, Tudor Ambarus
 <tudor.ambarus@linaro.org>, Alim Akhtar <alim.akhtar@samsung.com>,
 linux-input@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-samsung-soc@vger.kernel.org, Dmitry Torokhov
 <dmitry.torokhov@gmail.com>
Date: Mon, 30 Nov 2026 09:57:33 +0000
In-Reply-To: <awz3XATT4k0l4T0Z@google.com>
References: 
	<20261128-lat3st-google-raven-touch-upstream-v2-0-1be5c1029087@timmermann.space>
	 <20261128-lat3st-google-raven-touch-upstream-v2-2-1be5c1029087@timmermann.space>
	 <awz3XATT4k0l4T0Z@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9+build1 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Lukas,

Thank you for your patch! Great to see others working on Pixel :-)

On Sun, 2026-11-29 at 20:12 -0800, Dmitry Torokhov wrote:
> Hi Lukas,
>=20
> On Sat, Nov 28, 2026 at 02:51:29PM +0100, Lukas Timmermann wrote:
> > =C2=A0struct s6sy761_data {
> > -	struct i2c_client *client;
> > +	struct device *dev;
> > +	const struct s6sy761_bus_ops *bus_ops;
>=20
> Would the driver benefit from using regmap instead of
> hand-rolled transport accessors?

For an example (there are others of course), commits 5338709089b7 680ef5791=
5db
did a similar split into transport and common code.

Cheers,
Andre'
