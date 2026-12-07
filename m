Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796670427;
	b=iao7k75C2QlPmhWwpvPi8w2eRxyML4W32RQlFyexwmf3MmZJHMpdrjK+IAHy0nkobBG0
	 0jilX9QkEAGWZyaXI+URnflC0UwMB3uQRegIgzsmTrgbXMPCwCxoEpwozhFGU+wE5w/Gh
	 mN3tSmwIf1OzpjSmEwCepVtWBxBLESZHvVkXwTjIkWzE7zZk+KYHwh8uJ809jftkrADXw
	 Jel9Fg5zfIDkGfk1jVq6Zu3j2hE/MztH3c+t1usUwGndOOmDCX78nwiWTig46QHQKkYVs
	 lk53fe/EMEsxzqBHF0cDQh1EgmnJQ+cRkWfEfKfsNbhFEx55FmnqsAYQ3M30xQZnehw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gkfS4M588mtQDXygRFhVrFtboRX2R5lStVCPWrV+fc8=;
	b=x5k5IGzPMGkKoNlpEPz75y8NMbNvoB3h4Q5wDWYpdKW4K5Eg19BL8OZ+lDx+l3lJA4HT
	 TjzslcvvcF/f0J+tx2X0/mhM8ZWWD6KX57NUM8eSMfvHy4FCmnyWwLFKKGHgs8RYKxzM0
	 asOsM4odY1Lu1hqW52nWkwjcB3DbIw6nbC+vBkVSsNO1kS8fAXm3uzndC1vR7qWnJ1vin
	 s00wDOqQYRxhOyF3u1L6RMtMG8TSQmcxW++C55YSqVTPfqh/lpV+B891TuQHjfPoCc2Gd
	 5+lyF7yvzcK0In+tJ1hgbW9w7N82scUbdg8Th4UyVoTWEKMclvgT5fCG9x7E/MaWhYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZfOp4T0H;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82664606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 19:07:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82664606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZfOp4T0H
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-170135e43c7so115144c88.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 11:07:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796670427; cv=none;
        d=google.com; s=arc-20260327;
        b=rzoyiEwAch+eu1oJ5gvDsNOOg1071ip0h5UdJTHr2v8t7Q1P95QR9dAur5bc0b5wIU
         lxzeGV/Urtmxa0gk4MQT9P3YaiNxTz0+o1DZqw4TDwmjFPHl/gCfMEnwjp5OG7gvA0jS
         ih3aHAiwGDkJIlWieBjf1vktMrSzA7Y8UnhQpiYPUMS9zDelhsv8A69u5SYXIVzU5mcQ
         6CUnxsPdxGYqG5K6X1grKI2fFdoC7V27AFbNb8ctB2Z0/Cu8g49iJk5f+xHU8yD3R3t+
         fnEyrtHnXL5FcLUD6sRp1PJFwZ6RsCPA5upH2qxnjrmIqb5zfNvRa/HwS9YF6m8bMyTj
         GssA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gkfS4M588mtQDXygRFhVrFtboRX2R5lStVCPWrV+fc8=;
        fh=lSl4JQ0pdxglkAcCY1bPirNRGKn7L6xfsTbBZGV23xo=;
        b=NYo2xDk3WZNk640ecITJLHd/UGV6GOX64IgPX6sLx/7iLFot+JyL5gPM2/uDy8soS4
         v9eE41fJ9XcIcp2kSar6MmxEoqXscElB2r1xBoT4UuZm7ZmC/AJZ6xHTqagTYbw6qblJ
         YK+dCpBDHpc7YL71zDf7a3hASWqYsdM0H6WVg9CaqSjgMW1C4LLmJAk6sktHA67txnIY
         KVMTP5YWR4RMXdw9v6cNVr8DJdrlritl0iNNzC/Qo27StHPomeEzQYVxpQIiWjhlt+ve
         tKRnkPcwG+N8UskNA7LNIv/Jr5biQPDQNS3HT4Ffln2tkIJDNlO2mbZ1e9Zt0APEHxCc
         jFaA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796670427; x=1797275227; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gkfS4M588mtQDXygRFhVrFtboRX2R5lStVCPWrV+fc8=;
        b=ZfOp4T0Hgi3/t8eJhShlWzwh9asvK5UzbvzIXMzdwgmI0SaH+1aiW/zbs700BLG0d7
         0YBm6YbDKO/5a3jjMeHJ11BBJbHk/rsxYgULPMTyfSgqnbbzTuVtWUyCyLB3o4m5hJd2
         gbPQhVXtjj7mGEZc1Gz5thXqBs4T9aiZZnWi8xjUDdix686NSYGUtVMkmEJBcJQxDFHh
         G+6LaMGUaqbbpnLZk74g+9Cv95PkX5CtJ9xw/UvEMC1It8i2YySQ5+wAeWpgZgfqr6wh
         xcc9uWE4vE92WSrESclHcFOlXGhgUCDaz17+HmMUQz2bcay0eHXNbnE4hLhM1LWLBZLz
         xbYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796670427; x=1797275227;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gkfS4M588mtQDXygRFhVrFtboRX2R5lStVCPWrV+fc8=;
        b=J/6MoFaISbjphM30R6HlUBPMzgblumGtBLsTYdCAsi/Xwe3/sTmd+6fixI2FQeAq1r
         5rmAxoy6vXz+OIYcNBMJeJ5Pg4B1PyX7ft8H76kok76OkBG2QzJraQeNPlNSVFER15gX
         ZAlc993eAPR9u9lxq3TvEMWd6dTcj0ORlVGnl0TfV/YlvaAXIDCCTILgyv2IKvWm75f0
         2z7Dj0ZlzBeGj25ov/yhBEUglU+l/QFH7ZqoDysvauGLpq2vi7hYSw4WLaBlGsMBQY5n
         2x9g21AY6uzQ7+x7SsAc7c4jrCq4PNnUdu7kYEX0ca+ZhI6VL5Mwh1kwMcSvFKmmS15B
         1/dQ==
X-Forwarded-Encrypted: i=1; AL+hErG/f/0lDVVt1CtB9ks7Vq44sCTunHa2xn3p2bnEtWW+tLhznsVo49YRjQQMVcwh2O4yBpx4H5siP/7cVSQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/0QHtmXh5hutEH8RUDOGe6w1FtBuKXS+pqDAZ6+SWttGux8ZS7
	3aunR63+HVXB2dODTq2miwtNLuK+bQpvqveUc276f4weQOLSRMPPHonqsTH+bi+RGBckXDgGMsG
	7u3xNth5v8aqfUlKUNOYiVgzjOTzIqjo=
X-Gm-Gg: AZFdTZc6/uPYJBZeApbyXHHUnpHnI0m0NT9w0tZmZ8F+HP7eEkvmkdDKrl0xYMGQlN9
	LMPGZi6BkQf2ubvZKbjrAzzbrhxzU/RQoy47VFZRMNKjHLvWQrgz2Gfpo0hoKbSzPD/g/4/ruUp
	7RmmDizYqUcNW5PdTjms9V5x3FKSg+p97kJQN3v5hw9/Xz9pcDRWAS4It+7vIFtQU0s24nHoaxT
	qkvRlLt9F9d5Nnw6Fcvz7Pr+G7tChUbHczG5Wd32CeDi7eGCIZ14naVVjVeG81IF2WMP4gOzr5y
	8MOTIZoov/uHzzM8qD/yiPyiSqjyuK57ITCwgK0OrCUepRlN9+R55R5vN6i6vY/JP20+DgJ2uHw
	W3U57caT6wumX8SXESPkf26Bkd5BgXO9Jxz8u8v+9QF5Tu5Ov9CPvGusfADtjQvDvJh0KUv5fMH
	yveNGmqeoHWC7YirQD6oY4vZOGjg6Sgg==
X-Received: by 2002:a05:7300:c011:20b0:386:c4f1:bbdb with SMTP id
 5a478bee46e88-38752130003mr14328413eec.21.1796670426535; Mon, 07 Dec 2026
 11:07:06 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125112613.237333-1-clamor95@gmail.com> <20261125112613.237333-5-clamor95@gmail.com>
 <20261207153749.GA474919-robh@kernel.org>
In-Reply-To: <20261207153749.GA474919-robh@kernel.org>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Mon, 7 Dec 2026 21:06:55 +0200
X-Gm-Features: Aa3M54oERPlvWfBhXkyd4C2PARFnazsA8y3zt0px9z4tsoYCHR5eM3zHizuzPg8
Message-ID: <CAPVz0n3JoBfP-F47TGpXZZBZ6S+sigCdEiNBiM2ybo3iPtkd2A@mail.gmail.com>
Subject: Re: [PATCH v2 4/7] dt-bindings: display: tegra: Document Tegra114 CSI
To: Rob Herring <robh@kernel.org>
Cc: Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Sowjanya Komatineni <skomatineni@nvidia.com>, Luca Ceresoli <luca.ceresoli@bootlin.com>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Mikko Perttunen <mperttunen@nvidia.com>, Hans Verkuil <hverkuil+cisco@kernel.org>, 
	linux-media@vger.kernel.org, linux-tegra@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-staging@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D0=BF=D0=BD, 7 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 17:37=
 Rob Herring <robh@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> On Wed, Nov 25, 2026 at 01:26:10PM +0200, Svyatoslav Ryhel wrote:
> > Add a separate compatible string for the Tegra114 CSI, as it has a
> > different programming model, uses three additional clocks, and does not
> > contain MIPI calibration logic.
> >
> > Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
> > ---
> >  .../display/tegra/nvidia,tegra20-csi.yaml     | 37 ++++++++++++++++---
> >  1 file changed, 32 insertions(+), 5 deletions(-)
> >
> > diff --git a/Documentation/devicetree/bindings/display/tegra/nvidia,teg=
ra20-csi.yaml b/Documentation/devicetree/bindings/display/tegra/nvidia,tegr=
a20-csi.yaml
> > index a1aea9590769f..6296f3ab1d0ce 100644
> > --- a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-cs=
i.yaml
> > +++ b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-cs=
i.yaml
> > @@ -14,6 +14,7 @@ properties:
> >      enum:
> >        - nvidia,tegra20-csi
> >        - nvidia,tegra30-csi
> > +      - nvidia,tegra114-csi
> >
> >    reg:
> >      maxItems: 1
> > @@ -24,12 +25,12 @@ properties:
> >        - description: module clock
> >        - description: PAD A clock
> >        - description: PAD B clock
> > +      - description: A/B lanes clock
> > +      - description: C/D lanes clock
> > +      - description: E lane clock
> >
> >    clock-names:
> > -    items:
> > -      - const: csi
> > -      - const: csia-pad
> > -      - const: csib-pad
> > +    minItems: 3
> >
> >    avdd-dsi-csi-supply:
> >      description: DSI/CSI power supply. Must supply 1.2 V.
> > @@ -121,9 +122,35 @@ allOf:
> >        properties:
> >          clocks:
> >            minItems: 3
> > +          maxItems: 3
> >
> >          clock-names:
> > -          minItems: 3
> > +          items:
> > +            - const: csi
> > +            - const: csia-pad
> > +            - const: csib-pad
> > +
> > +  - if:
> > +      properties:
> > +        compatible:
> > +          contains:
> > +            enum:
> > +              - nvidia,tegra114-csi
> > +    then:
> > +      properties:
> > +        "#nvidia,mipi-calibrate-cells": false
> > +
> > +        clocks:
> > +          minItems: 6
> > +
> > +        clock-names:
> > +          items:
> > +            - const: csi
> > +            - const: csia-pad
> > +            - const: csib-pad
> > +            - const: cilab
> > +            - const: cilcd
> > +            - const: cile
>
> Keep the names defined in the top-level and just limit the number of
> entries in the if/then schemas.
>

I know about this preference and I have tried every possible combo of
limiting items in the condition section, none worked. It seems like
items list has priority over limiting with min/maxItems in condition
section. Maybe you can suggest how to resolve this?

> Rob
