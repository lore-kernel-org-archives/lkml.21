Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796820224;
	b=QWfdEX3RSESxgpr4irDM/OP0rp+MEgvDv84/Pb2YF30nF+BA4t5eRPIV5sVDVrGSP+lA
	 xYalpFDmj5mRVZ3gJbJrFtFmOzBLZkV3mFJgwr/OhEnk2s3DejPKg+D8TmDkwVqvhSXwR
	 Rb7Ypy0vc+VKUqiqLayg+P89AyYWktqtiwXZDesmwc0ubARSzGeJtnibEUA+tWOg1RIkB
	 IUNyWTRk1gY6ejls/vzcjOukR6cE0WZjm+TlZp+luRT+goSbAivOdqzQNb3EA8iuh4vr/
	 owIZ6Bg8tKLsoeA+/3jLi9NfzF7G+Q/JsOQpdcAHSwzTQNHmy24Sufpq3AYwz8+Bzkw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820224;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=J3tyEiWS6NoWfG1DhykbejD+wfF088P/w9jRmj4Bpko=;
	b=N/2IqHJA4b29gX06L1WGjnO+GXF0aQAI9C1yer8Bo3UHxtpaECMRZRi5MTqxVuLLvPeX
	 o3tIYa4POLC6Ub/B8uZabHKR2T2VzAhrT6V4Vu5RCARoqlk2xRG+Xl5pq9cZej5D/yf32
	 3GmHD1BdGTVoAfjPT4s7MKFOk5A6Y7rlx0r3exzfOg86PQs+cM4/FWdAZer/yPRvjhZ+7
	 ai0KdgdQNsQ8rZMkxl78c8/4i755komtdEIS982bzVUif6qOrpQjlaDx2DUO3dfrlpfOz
	 2DJPY3YhhSQmqkBgNPMutTjrllDusR0sxy/AEyEZsnhgK2xd2GHMY4ZiPs//15HvtIQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SptGPBLY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADAEB606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 12:43:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADAEB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SptGPBLY
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b0d126f631so7940907b3.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 04:43:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796820223; cv=none;
        d=google.com; s=arc-20260327;
        b=H1Q4xqN4ErYGLpDH/L6ILxneGTsOWm8Hf93JLdnu1/r7BZDAujNGs/xssUBiEZp05Q
         SM7OvusaFdFFPhwBBGfMsdA+eiOK+qu3kJdNdf4OnL+xlUI4RiCTK+RCDLWiBgwzF9y1
         kpU1V4pk1JegAxWQpnYYt2J7BOJqZNQLz0iVeMRlGKFRU1t9TO8Uq+G4NOi+F4OGHztK
         TtYIFxdYZYPUt4lOlo2fwZI4N26lhI/ogPPR6MGRmhdBFHijJ+HK8tRxKns0meg/CrOi
         k5F0g5M9XIJqq5tNZWCjj2c80FCutv2T7sOBYWT3gH/sRBpDsV+Gl2pCj8CJthHMNty9
         SEOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=J3tyEiWS6NoWfG1DhykbejD+wfF088P/w9jRmj4Bpko=;
        fh=TbvT8fiV+OpnxofgJtgDhKtwTbwbedphSHIOrj7kT6I=;
        b=gNwhuASo1j/LzWMHJG5i++5h5W7DCITgYGxcCdYl0ZbRxtPxqQ+U3b03eFHoWuB8YE
         kiaJIUD/X71llQ887zIIMw0/eKbdcjxxmhSDM7tAeRY0gafV4MHZZMSzC90gFwXVyPix
         D20+4xW3P8zOwrr6E0lu12J58RgWVDGwH3+lhfxZaD59gNAOS/8QBNrJa8JiPL9evjvi
         ++YplHtNxC5coAOQPlHQX71+6T3/GQHPMKcBfIswpcAifoHRHZzD1wJLTpcEbXIW4GZl
         lzxSnvwADGGOdpobGWY8MYaaq8baFMSj4+6YZtqrTWMoZt3w8Ank92vI/jRtjvBEuvxZ
         vrXg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796820223; x=1797425023; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J3tyEiWS6NoWfG1DhykbejD+wfF088P/w9jRmj4Bpko=;
        b=SptGPBLYwAL9ReNEfdBH9Jw2WWSOcyQXC74DOWD7Avp7WRaEP/xiviN1yDxK/aJrME
         0TJLrw4gvEcSIurbtBf9jsM6GdLW3ht8QwAHtHYgR3UgUTHT8WcmncNd+JbxiesLSla8
         d8DEpXISu/ygG5X0fSHcft07z/OzYs3BCST6FcI6Bufd/uqClbahyd3Y4c+amLpQD/Sb
         K05iPBX3ePGubUv3EwkUZJM/T5eJ94nHLGZ0OAkVgaDizph74XWjcWC/xGehOKiewzt4
         Zx/ZOsbJVgJntjgR7FFAYXpF/nlHIQmahpvS6h3jnu3724QKO/k0KSMvIX4UoRXh4AM+
         rcfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796820223; x=1797425023;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J3tyEiWS6NoWfG1DhykbejD+wfF088P/w9jRmj4Bpko=;
        b=IAreBIVJlT0imPrPcVbXRuTZZm3V6uUIHNrz8HJeVhaD5L573BvMJoCSHunTgtLEc7
         w+SkGyWMsf6n/QGWu68hBL9PjawZLWwVszsONM0NXFxQ+j1GxO3+MHHyBQn/JBF8p7k4
         sHE22UyCqwCWrvmiiO08FrdzFJ0MA+mzN+GwSP33U0m9dtHgzHnwursL7XqmJVMRYhq2
         JMjW3e1+Yv/GcACqsBLZMIsDTl8yeck1l749tWf+lvUZbY3Z+KO3P2JqnNUVtIewiIJx
         RqWwOVVumlBK4KDiSEWbG7Ko8HV256mc7fqOZ3AmfQtjktCdZz2ejGIFd0XRcEgpvufm
         c2Sg==
X-Forwarded-Encrypted: i=1; AL+hErEk8d+aD8KLwOq/whS9jpq49UpRgw5ibWEnh37p5fjvC58zaCsYC+mXukVcPyre4r03LIuWB7wvYrbWX40=@vger.kernel.org
X-Gm-Message-State: APuU4Z/tBrxNF5ch8SJJD3alNAhpYP2WD6Kif5HpOAJp5v8zYJC3j6+w
	gOE1D63h4pbm3MfZZTMeaenD+Py7Zxlt3wTmo/xV/+SHgrgD2fQLSjCs31+ov67sEBy1ccxzsDf
	HaFU2/1F5y2JBIoHhhfVVdKYJJqhxFJ4=
X-Gm-Gg: AZFdTZdqikcPyxaujL7EH3rS/mxjv7go9koJug1EpDlmYy7XCymD/38NVjWOR15zxv5
	sPWp+sm7wZr+jGdV9JP0a9alZWhNdfRMHIouQyrSKgFQF8lzUj48eR14NlFmcdh7NSgCxzbw1jB
	9oohaXSQLuhZaqjP8Wvs2e8GMPuRiM+y5ShMxM4GGnyOamZ6JTSgeuYlZUWEHqFJMxSQEehzM5+
	ajK6VPZo2u0g9DO7Mvqxpa8jkw2x9n+XD76tzLPU6c6yjjWUe+rdQySXlfw4Rtnos8xV8IIjfSw
	wvI8YNsMFhKtTHj86wIZQGeqggUcehcewiWjwlDjStEusGayKb0FhIRgU4GmDlQ79POI11EZBuj
	8S/SqeDq91J7QfRNcAXs2ATmOCt2aYbsbkigZ/cdJTNAFWuJeUZkvAGQO7CBal/yBBnntMdytiH
	Cntw3kvvts4oHgIA1sbTG8w0MJY2m/h0+5Jw4hytYPa52gLkpdTqrxqiw3E1ID2TYb9+7BxXmcQ
	xazXgc8nDdkk44=
X-Received: by 2002:a05:690c:f08:b0:8b5:9560:47f2 with SMTP id
 00721157ae682-8b735aa4d9fmr12928307b3.15.1796820222564; Wed, 09 Dec 2026
 04:43:42 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-b4-apple-mtp-keyboard-v6-0-5981a5a9700d@gmail.com>
 <20261207-b4-apple-mtp-keyboard-v6-2-5981a5a9700d@gmail.com>
 <20261207-haven-arrive-8f07b1223590@spud> <CANpmGNtJeWGsoBi6C581Dug7PDz5nbJDeSg9jn71ezsET+xrVg@mail.gmail.com>
 <20261208-snarl-unexposed-f932930fd875@spud>
In-Reply-To: <20261208-snarl-unexposed-f932930fd875@spud>
From: Michael Reeves <michael.reeves077@gmail.com>
Date: Wed, 9 Dec 2026 23:43:31 +1100
X-Gm-Features: Aa3M54psQaWhXHtdhx6s1jGR3S2l-sGBmD755BIEhWp7lhi9L_wyUk9UJrc1v8E
Message-ID: <CANpmGNs3Og=0CRUotYxgHk4wqB8Dp4Cwa_jCk+syO3WBUb1Qjg@mail.gmail.com>
Subject: Re: [PATCH v6 2/8] dt-bindings: input: Add common HID properties schema
To: Conor Dooley <conor@kernel.org>
Cc: Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>, Neal Gompa <neal@gompa.dev>, 
	Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Dmitry Torokhov <dmitry.torokhov@gmail.com>, Jiri Kosina <jikos@kernel.org>, 
	Benjamin Tissoires <bentiss@kernel.org>, asahi@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-input@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Conor,

On Wed, Dec 9, 2026 at 7:26=E2=80=AFAM Conor Dooley <conor@kernel.org> wrot=
e:
> On Tue, Dec 08, 2026 at 06:24:07PM +1100, Michael Reeves wrote:
> > 0 is the default value to mean that the HID device has no specific
> > localization ("Not Supported" in the spec [1]), i.e. that the specific
> > localization is either unknown or irrelevant.
> >
> > In the specific case of Apple hardware, it means that the bootloader
> > hasn't been able to determine the localization of the specified
> > device, or that the device is not localized.
>
> The thing with defaults is that it means that any device without the
> property has the default behaviour, which you're prescribing to be
> that there is no localisation or that the localisation cannot be
> determined.
> I think I would expect the default to be set on a per device basis
> rather than globally, presumably the default for some other device could
> well be something specific.

It more so means "unknown localisation" (and in Apple, that could be
unknown because it isn't localised OR localisation can't be found). If
a HID device doesn't specify this property, then its localisation
status is unknown. So then it seems suitable to be the default? If the
localisation is known, then it overrides it.

> > > I dunno enough about USB HID to know why this is needed, but it is od=
d
> > > to me that something like this has only become required now.
> >
> > This isn't for USB HID (which can report it at runtime). It is just
>
> Well ain't that confusing.. I think you need to reword your commit
> message explicitly to cover that the intended use for this is non-USB
> devices that cannot report it. As-is, it looks to someone like me that
> this is intended for USB HID!
>

Will do so in v7, thanks!

Thanks,
Michael
