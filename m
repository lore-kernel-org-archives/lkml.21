Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795970445;
	b=n7K5n8x7trSGxAX4hrWuZwDOC5+/9HLtSE54ZnYofIPjw7VL9Ex+P20R5QK+75QWmPSH
	 o6rhC9rOHbIsS0tC/6famMOPkziILyPcz3S/GHJU3losKJcCsZFNcgzr/2fIRBbnPaKsq
	 Aj05ThkyvJZQLAiOvBxpq+10tgZqQHVa80yBchOj4gD5j4+yenIyMURPUW7Ofqc8B2r3K
	 YavvWnfsSHr1prpmfkWJsr8K4JEw+eRAcKwDEP4O1ezLANVj9TTeOhIL2nXeLC3aThNCk
	 0Oe7bY0V4j5rEI0cjys3rAL6JxgVIxSE/FPE4H8veLFcdQbX7ovx3w1PSK9zidjl8gA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795970445;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/qXwDwnw87+KduykkHD1CwzZQCLd9Ji20aR37WLEpuE=;
	b=gNu3JN0Y3cuqRcPYX3dKT9PNFY60N5WitFymVdR03wsgXG8lVrPMcDmRc9w1vDfqdnTa
	 W81lJJAcJ6jEzyd0IyoACpySHDsfaqFAhL9HcCp1Afbpg/RLRAkwi8ctaOOhxKBxUCczl
	 IZ7h8dBtfS5u0Eap4ZnHegD3YpGGsPqAUkRd2tNE/YFoPubFXuadjfurE7HsKA+RIbWA0
	 RyajPqHrNoaJuh8Fi2lMBrL2OzrHPXvSZPhSxPcqR1z0aLO7XEh8ovjjq76oMiyWTMbm8
	 C3n3TFLm8iQymcz0ciB08sH0lyL+blgtmgzKI2ePnyNa2X0eWHq9y01i75HKknC2S6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yILRTYU8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F770606A325
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 16:40:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F770606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yILRTYU8
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-385c497bf94so11934192eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 08:40:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795970444; cv=none;
        d=google.com; s=arc-20260327;
        b=WmUIPlsHBtXgcRn0TpeL5K1kVNosorNd1DSoHAynTyho3LRhhsjvREl81njjkqVAo3
         5XTAA+sP986/c3QsUhaklkXDAJ15qowcb4jI5hHHEcMZFv9yLNmTymhMMcur486KByQH
         xcFle8wjHTNuSVq/jgVf6YELxJ4UJ8p2wgTirItiSCZnP5xKzNqVFV5QaoIdzqwrRb3D
         g2gsI22xkiKUyBEp+E//UAf24zRpXwF/6Z0FKh6Tm2fw/T7NX9/eYtqLVwAgpSDIyekq
         U2i4ySS29H8hbehIGQw2YiFBd7mT/Xq5KEo9vsMTXgF8OLQDNHrtaRf3yAwQ7QyBKNMm
         54Gw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/qXwDwnw87+KduykkHD1CwzZQCLd9Ji20aR37WLEpuE=;
        fh=j4PhU2JCkcqelUxNINldrExCXN0N+8xwAqM9mEzlmMU=;
        b=Y1CR8O/NSGG1M8XDg0gleA+OyjROPiIKdJBfEqloVbxGtlTSq8VHb/hNLIHTwHw+F0
         Dr+8qDBOjWJfrYh/FWfdLA63Qdwj970Vzidefta3314Abuy1+G1UkjVIFAAb1GmmXk1V
         wBCM/9X/FCqS6aYXZrECRqf+abq+z559ZuujaywWy4X4fjf+X66EP2F0jlMdsWkRmsA0
         fYaI/SVdELgZyMTe9qC/nWEAMzkrZTn1GnNigvuRQhHh7s2C2kH6PtDEgyAmppghNAUY
         YGx/2BMs+lO5vrLHlkJTBbB80PZd9OXOeS2tPKzj4B1MA0DHiNoRKnNA3nphSOFzQwpj
         iGfQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795970444; x=1796575244; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/qXwDwnw87+KduykkHD1CwzZQCLd9Ji20aR37WLEpuE=;
        b=yILRTYU8zcDNqtfFHOHg6hg+z6uFfjcROb83ZL9LXeMudtSptLaktgnDQ2RrADUSBx
         h7IyBvPQfccQGTsmWqrENdBVZFIiTk1Nir0cxJV8EJZWzeYM5iHY70oBxWoZZOB+GhR9
         lCut66FpkJl6JA4M/23m5svwrlVbd0soOwKMVuTbnz2yTyIVXpI/uvViW2PdMh8ifGBo
         yeq/b4hB8MtuPJdSVD6M/X9JfZV9YcQYmPFV34lbJCVv7eih1YC0kMmLpa6HsohXAUUW
         v+SyAo/Z4vlyVNLJeH6tX0D3AYAdp/k4ZGjlQ1g/7UPeVQTFGr3Smpt3Py1zZsF+iwel
         3uxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795970444; x=1796575244;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/qXwDwnw87+KduykkHD1CwzZQCLd9Ji20aR37WLEpuE=;
        b=Fpx8s3b+fVjIB92B3XS1A4BW8N3Tkpn5HsI6EXV5QdF93L+4kDY2NpfrsgVgOEtp7y
         JkvpmhceL4pxQA1N6th9HQZ+VgcjkfrCfjf3kN+OBrCG4h+lSDzvJUohCwsAiItg/yCS
         +XUkmV579eNkG74RHi/jgn2adFWj3Ttb+OEPRNb1dHmmiobiYUwpiH3TXKZBedH05Lii
         MxZrXp1X7r29HKSxVVPXB2A4aLKI2K3mNBJXtbuYLK0xrKcff5LrI6meIy3ZIcro0Ogc
         18ctrRQB2/dnzqEC9esATfBtAm67bA3SUB3yBMsKiShH+UF/juJnZa02BjqzPQOwYOXk
         8BEQ==
X-Forwarded-Encrypted: i=1; AL+hErGHenRl9BaqSrn25U+wwOS8laUGqSts6A/t/iiyyKdwXId9W6mpz802G/CBQBc/+++f/esZ6aLewP6cBGY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+kPMaJbeSjSEkthffID+YNT6l8m2paXqAq+42WBp9omOo0Gusg
	8c19sQiCk44+ttgxNNRKuEZNKrLFDOiQhZno+nmbDoY18Z/tu1kEX2xhbD3YEFSmCcbMv0tBzMo
	cTwrjbTOcAo2NByARHz0KO0qw2gu4e5I=
X-Gm-Gg: AZFdTZcpdML4/5GuPLBlCkOd1J3sRamj9mh6NKKS8GXWXrrIu8QZ2In/8A2QzTc69Yz
	eH0O/tf5hDdvGktLFcAZpAC/sXabK134u5WVmj+65T4o59AZKHJjXo6jXm9BWZuySYBrVHCe+1m
	rFVQ1jqBudpUjX3ZWlmatxvs2F9cEDX3cqI9/3pKg2w6Vc8cIiq7BgINx7wgfNBdzsWLQFGy6Mq
	6wJ0SWcdLT3S6/zcuBlVGaS8VvOEHkx3c0VCzl5jUhcnZKreDQMELdaA8G3Pv1OX5Fw6QtQt5C7
	/5frorEJBChStoCJUG01m+ZkSw2uN5sajJPJKscgG13Tw6ASwZ/kyj6iBeAzpaOiJMLDACR14/x
	LSC9fHYldiUxljuHSCkBcpsJzpCqIJArbO8sMgZuL3GyIZGaxb0iKGqYjF+R+NykKXLWJIGtsNA
	ell1R7rAKx1bKP2UK7MwokSxDsLaYJeQ==
X-Received: by 2002:a05:7300:8188:b0:382:61d0:f375 with SMTP id
 5a478bee46e88-3856e63b050mr44820296eec.7.1795970444056; Sun, 29 Nov 2026
 08:40:44 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261118134555.195479-1-clamor95@gmail.com> <20261118134555.195479-2-clamor95@gmail.com>
 <av24x_dcu2hggP5y@shikoro> <CAPVz0n2jSrZ+ya=7JgARDRTFZ8-cu=209GGiOK8KYAwph1hGDg@mail.gmail.com>
In-Reply-To: <CAPVz0n2jSrZ+ya=7JgARDRTFZ8-cu=209GGiOK8KYAwph1hGDg@mail.gmail.com>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Sun, 29 Nov 2026 18:40:32 +0200
X-Gm-Features: Aa3M54oRk3gcjm9WuKY5YXy6tu1947fvOFvR6cJXEZ1n4KoXYGi8jr0XnJdamv8
Message-ID: <CAPVz0n2UGgizgQpWgO7KnT-onHMDhcepxCLWRw9eT9R4fNgyJg@mail.gmail.com>
Subject: Re: [PATCH v1 1/2] dt-bindings: i2c: Document ASUS Transformer's Dock
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Hans de Goede <hansg@kernel.org>
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>, Andi Shyti <andi.shyti@kernel.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	=?UTF-8?B?TWljaGHFgiBNaXJvc8WCYXc=?= <mirq-linux@rere.qmqm.pl>, 
	linux-i2c@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D1=81=D1=80, 18 =D0=BB=D0=B8=D1=81=D1=82. 2026=E2=80=AF=D1=80. =D0=BE 16:4=
2 Svyatoslav Ryhel <clamor95@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5:
>
> =D1=81=D1=80, 18 =D0=BB=D0=B8=D1=81=D1=82. 2026=E2=80=AF=D1=80. =D0=BE 16=
:40 Wolfram Sang
> <wsa+renesas@sang-engineering.com> =D0=BF=D0=B8=D1=88=D0=B5:
> >
> >
> > >  .../bindings/i2c/asus,transformer-dock.yaml   | 56 +++++++++++++++++=
++
> > >  1 file changed, 56 insertions(+)
> > >  create mode 100644 Documentation/devicetree/bindings/i2c/asus,transf=
ormer-dock.yaml
> > >
> > > diff --git a/Documentation/devicetree/bindings/i2c/asus,transformer-d=
ock.yaml b/Documentation/devicetree/bindings/i2c/asus,transformer-dock.yaml
> > > new file mode 100644
> > > index 0000000000000..5f4a40539c2b4
> > > --- /dev/null
> > > +++ b/Documentation/devicetree/bindings/i2c/asus,transformer-dock.yam=
l
> >
> > This is not an I2C controller, so "i2c" is not the proper directory, I'=
d
> > say. "connector" maybe? DT maintainers may have another suggestion.
> >
>
> I have placed it here arbitrary. I am perfectly fine with any place
> schema maintainers point to.
>

Hello schema maintainers! Would you be so kind to point to place where
this schema can be placed? Thank you.

> > > +allOf:
> > > +  - $ref: /schemas/i2c/i2c-controller.yaml
> >
> > Hmm, this bindings only uses "i2c-parent" which is not even described i=
n
> > the above file. Not your fault / problem, but we should describe it
> > somewhen somewhere central maybe? I guess the above $ref could be
> > dropped still.
> >
>
> Child nodes too. IIRC i2c-controller.yaml covers those.
>
> > No comments on the general approach, I'll leave this to DT and Asus
> > platform maintainers.
> >
