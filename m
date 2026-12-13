Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797166370;
	b=zuQALwVUsY+4YOg7Bb3Z4KX49PBOY7GXZHMyUyj3hB6GPLUNb6OFbBg9BQ9w3o+TGKTV
	 iofhrYPbMCvmvw3NUHyoRDiFkYwPcM/t+l+HGqE3fEzpQHcRP4NgqRvirHQgnjUtL++w0
	 1GI/oASO45suV7axtBmtQuxMybYKeQqaU9MSUNhfeJkXvSlQYX5nfTsFGjieKOgx2WBUY
	 hue2pgqJzf9WMdqEaqR2I9SOwqazNrmP2pFIiBlyMMp4C7yxCa958pJoA2k28X0j0FdTJ
	 Nzy3j+8Ke3RW1tjgDXRit27Pts5UTVIjmHCQQ4KAeBNY2BQeLoifMJDMaIPlaS0CBpQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797166370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=tRcaHbmLHmqENz0GHCPX0ZGp0w+1BYW+bCkyflGaZuU=;
	b=Tgm6qyyWqJcStl8JsFudsOvXEy8wH75YyYfjELlZNquoBisoBgY2urCotM8qJvVUJyex
	 b931uTt8IFXn8FVlnKPKyebsfkqVXFFFkoXCP2x7G/RBhbjFX6qfJbnxDvsUvk1KK1Uab
	 TVlMdgTmNUB/EjNVbJ3zUAb+bYlN0CggXAyTWupUSr+2zvGQSmvkVGtW5E4NloRMqiAZb
	 gZ6b1il6nzfhMCFASI1OMqz5GAB/q32wpeMB39TiaR4Aec8dXduQya46TABLUITah10WN
	 rHPAEQNokks5FUyBh1hkdSjwB29/TgcqMhujgbHtaaRbow8bSbut3vc5xxTBZ4vnIGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f0JBVL4O;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EE82606A329
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 12:52:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EE82606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f0JBVL4O
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b5f67966adso20041597b3.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 04:52:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797166369; cv=none;
        d=google.com; s=arc-20260327;
        b=b/dbuXIJ0hMrRujoyrPdck+QbHqjF0CsugPrJRUd2eUVJoY2lUrB7tTpNh8yVE5otx
         rCxe1eykR1tTRK7vIWw4oSV34Ne48ASrpfBZXz1vD3QOTrWjhzhWQtSxdi1ndcfD503h
         dcqOWr+BMxCORjGqWQVG9a9fGBF+UfiUOP+5+5Fb7JKcstBhwQZc+jMgQfJYCuKa16aW
         CplaQAhW6nO2qzxf4kvSKcnGTq6HIKByg9eNoVRwQZtArSshYM6H54R8jk7MQv6DL0c4
         MMCdvsMWCUU8BeSX1v863SOxhhb6WWMvhw1tTYb1daL4I2LZEH4uieL1gR8StibYSPvO
         Flcg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tRcaHbmLHmqENz0GHCPX0ZGp0w+1BYW+bCkyflGaZuU=;
        fh=mKyyMss6tOdBpK3BqAym+4SWmtmlyjk2eUhvBWnVa20=;
        b=GFosLNpvTvrPFJ6ABkyAY6AEYr2x4mg9fRLh/vajODx3lRRbmFtjxKjF0yxkUABAMT
         ujxaHG5UOVv0+PSTKNba8i4wxkHgTkmoivfEi1LgGp03DeSoSie51psfWlpBc1kigIU7
         vJxuee6+m+WaLC6VBKamIGiFBRknMp9xZn8dmpInH2hSt//bNWszqLTUkPaksQF3sqKr
         BBGz2sBhUK2ci9IAvY0s4240oiobAUUYC+Mf2Fbe7LXc6XPoZGSxsTAobnDL7Rx+Z0E5
         wbEX8lRiiWCVfFPJsY1uwwe4JEB0UbrVFOH5euOqmBsK6kKm1kIUWVBY3ZJztb0OUZOv
         W3sw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797166369; x=1797771169; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tRcaHbmLHmqENz0GHCPX0ZGp0w+1BYW+bCkyflGaZuU=;
        b=f0JBVL4OMxpwj+Y0SYcn8bdZpChfFkRcaYk3dGHcB48dusbYPKCZdx1F+ok7ZXuaQw
         ExJVrpNj8b7rttwl1PCtppekLcDBxOB8iIlS83iXq5rp1+HgNoGiWY7xGsrYLjgmQ/+G
         MYMLgjnFWzokQJf0LQh7v182kdlAjOrDA5DRB4QE2DPQhMblmDRPjalWf5mLXrFVrfxQ
         U3xN4aEK1mQe3+swRmCgm//RWSLI3oofihSoP1lef8XFdPxfKIMvXHvj0hSB1e6Yxoft
         5kQSmK594CNf7LB2nFZlykvhzfF6KQs/F99zfJifUO8KNxX6rFCHeUBHVSbypvVRyKvg
         o2pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797166369; x=1797771169;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tRcaHbmLHmqENz0GHCPX0ZGp0w+1BYW+bCkyflGaZuU=;
        b=aYEL/YEEfdEIpWJw6SZGgBch8/SRciDoGYrGapc501whjD84CBwJTqvWgDu3hPA2gV
         Q2XYEySHoyw3doHwLmfSIJHtFAk/8fNkymkYA3LKagJFsZyETlvDuNzAiFFkRo0X3IIC
         xOHz7fWmkUNM0qEoSzthQ+ZWGwJ78QMSDozsR1WEgwGqDwb1oKHOwmQBXcxB6AQianHn
         Rj+IBL0zNc0JHX6awNgRy142pppbkRLTt8pNa+WayBrWlEr1stEAuSnz3pQv/bI4T/Hi
         7BSRXC9JpVnW6vIEcIfMgTrUJOPXWFPZUAG0E0BqWSrtWpdmm2kaccXAd9ivmwAjQqqV
         gglw==
X-Forwarded-Encrypted: i=1; AL+hErGsVR3PP1KJA1Abcl202UJFq5FcxbPD4AN7rayjVWROLHi3/uIY1X2CXIkGNbVVLAiokCKjS7bCigpiE+I=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0ydO+ZQT1CokOLX3zzpHMgpp/o5U/Cn6shrYJK9QC/sqMhF4O
	dbw9tZW6j7Jt1sxjfrXrerJucbUHXjW7gfengb69SL9sg/AKykkOY4dk0FSmYm0WhYAk1N0k9TW
	mn+6xEyDDmvvYugTGtOg6Dugmor7QFX0=
X-Gm-Gg: AZFdTZfw4EGhOA4rVuk3yRW1jj3KV25OwpvfIulyB0EaFz8cC3PQccaO1ugmkm5lrz+
	ePFtQihdB43rSfgsyPMfwHyA0Sh51U4fmpvbybkFtNZ5uEYhEWIJHvAxmvTlg4bnMzZf/erIDp9
	pUd7uWBLFQe4h+OFRS1KakG3AfX3VA3WVAK6Dx+bRddn5gIF8vi/bMOb9OZFxtjWkDQnDV+HyEZ
	LjPHL1K2lSUwxWdAOjmbFP8ZR8eRQEJgHI/ZD/Z+Iw9TF2nKkBQpixVpedNle1dKpiRi+N84YSi
	EsM5pVtLY3HrGHGiwkfMcJbP9B6lhROFkbF0X+Qsj1284LYQsNWlJAV8ULiMXYbhLe8Xq1Hph7j
	0lB/KpmlO8MPxV28NkzZ1Yhoh+0UTpgbyu2ivuho=
X-Received: by 2002:a05:690c:6e83:b0:8b1:7346:f1a2 with SMTP id
 00721157ae682-8b7777fdce3mr13846567b3.28.1797166369171; Sun, 13 Dec 2026
 04:52:49 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206182304.105150-1-prasanth.padarthi10@gmail.com>
 <20261206182304.105150-4-prasanth.padarthi10@gmail.com> <20261207-tweed-excretion-df315bcd8634@spud>
In-Reply-To: <20261207-tweed-excretion-df315bcd8634@spud>
From: Prasanth <prasanth.padarthi10@gmail.com>
Date: Sun, 13 Dec 2026 18:22:37 +0530
X-Gm-Features: Aa3M54qsDsivLKZ0R-xL-YVMVH7-0PZvOcxsbCxCLVIlRlIdGLMngsm90yZaQ6c
Message-ID: <CAMFFDGi3TQcu_hVQ14oGzUjPEU4JUwvaz25jfQLXvvHeT=_2zw@mail.gmail.com>
Subject: Re: [RFC PATCH v1 3/6] dt-bindings: remoteproc: Add ASPEED AST2600 SSP
To: Conor Dooley <conor@kernel.org>
Cc: linux-remoteproc@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>, 
	Mathieu Poirier <mathieu.poirier@linaro.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, 
	Andrew Jeffery <andrew@codeconstruct.com.au>, Ryan Chen <ryan_chen@aspeedtech.com>, 
	Billy Tsai <billy_tsai@aspeedtech.com>, Shuah Khan <shuah@kernel.org>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

You're right. The RFC driver doesn't use aspeed,scu to control the
SSP. I included it for the planned reset and DDR-window setup, which
is still gated on confirming when outstanding SSP DDR transactions
have completed or been canceled. I'll defer the required property
until the driver uses it for that sequence.

On Tue, Dec 8, 2026 at 12:27=E2=80=AFAM Conor Dooley <conor@kernel.org> wro=
te:
>
> On Sun, Dec 06, 2026 at 11:53:01PM +0530, Prasanth Kumar Padarthi wrote:
> > Describe the SCU and reserved DDR resources required by the AST2600
> > Secondary Service Processor. Keep the lab firmware layout and window
> > size policy out of the binding.
> >
> > Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
> > ---
> >  .../remoteproc/aspeed,ast2600-ssp.yaml        | 35 +++++++++++++++++++
> >  1 file changed, 35 insertions(+)
> >  create mode 100644 Documentation/devicetree/bindings/remoteproc/aspeed=
,ast2600-ssp.yaml
> >
> > diff --git a/Documentation/devicetree/bindings/remoteproc/aspeed,ast260=
0-ssp.yaml b/Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ss=
p.yaml
> > new file mode 100644
> > index 000000000000..abc9496f022e
> > --- /dev/null
> > +++ b/Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp.y=
aml
> > @@ -0,0 +1,35 @@
> > +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> > +%YAML 1.2
> > +---
> > +$id: http://devicetree.org/schemas/remoteproc/aspeed,ast2600-ssp.yaml#
> > +$schema: http://devicetree.org/meta-schemas/core.yaml#
> > +
> > +title: ASPEED AST2600 Secondary Service Processor
> > +
> > +maintainers:
> > +  - Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
> > +
> > +description:
> > +  The AST2600 Secondary Service Processor is a Cortex-M3 core. The
> > +  system control unit controls the core and configures its DDR window.
> > +
> > +properties:
> > +  compatible:
> > +    const: aspeed,ast2600-ssp
> > +
> > +  aspeed,scu:
> > +    $ref: /schemas/types.yaml#/definitions/phandle
> > +    description: Phandle to the AST2600 system control unit.
>
> This is listed as required, but has no user? Something is off there.
>
> > +
> > +  memory-region:
> > +    maxItems: 1
> > +    description:
> > +      Dedicated no-map DDR reservation for firmware and data. The DDR
> > +      base must be aligned to 1 MiB.
> > +
> > +required:
> > +  - compatible
> > +  - aspeed,scu
> > +  - memory-region
> > +
> > +additionalProperties: false
> > --
> > 2.47.3
> >
