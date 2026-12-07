Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796671716;
	b=d83SPTMc72a4MYcOdIJFd2U3kqkNMoTIkv444Yk6hHXHNsGHFDigaMMijAePL90oOWp+
	 qR0tf7jaqgWKFFlNZEiOBuEkIIA0x4h7UwTVBeQCWnPMWYg7+g/q727iYPJcd4DAXWlCE
	 9nUYynRk0d9OOU5s2RsMHz0/OARGGMXVftuRejkA3MgC4ntlbBRqFQ+W1YZ7xumcmNXWb
	 WZVMCEnwd2xoNCDAMbHYHLmfzIRyTnEJ5WQtlX395sGCRaasepnNed8n95SRg2ryRELYr
	 ClNgcIV5HGqS/R/+Bp+XTbvBEMlX8zp8XG8qyB3tmvpy2u0W6BrGz6U4q6PHKGeJF/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671716;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FJJJYZIvYuI/8RU+In8PuE1l8qxMQSMEOWxIsnWcW7w=;
	b=ZQcwjTnTGrTFWbV7B6mDK9ZQ/AEjIcWvECFa7NJl2k9B/CnMkm23O5+35H+DmpvLGiK2
	 3e3SvArDWq4B8+jP5GWyrDetQPr4faJykZY80JlOGkH2Co7gaXrpGI9u0MUDa54vXUHuP
	 QBqnqWhxmwbr/qmA4SFpsoWFHYy8qlcjPVtImS0SSIUnh0WC2n465qa3ZlfkSnXpctBzy
	 z++5xWgUO+Ub1raSYCa47Fc5l1poMDYXLKsxhTr0AxWdzUxNR5dh6Law3M93l33ma8DFG
	 WimMdDO8+3AmROPx4pYf8wb1bpmK5PgzeaEPYFiswd1CBEbF3ibqPf6gURE0GAZ/ixg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WNLEpsR9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B815D606A336
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 19:28:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B815D606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WNLEpsR9
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38692f62b22so7673986eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 11:28:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796671715; cv=none;
        d=google.com; s=arc-20260327;
        b=IJBgzvg7ucvBNXR6AerQnQ2iRRRiLObo+dUqkN0ks6MPTG8qRJD1/agQFFK0t6uENx
         9y1vDf25Xu9JTj/TKoCO2uKuT371AmdWXpqYg2PdtjMOi9JRocyauEmRTE0lOLO8PyQ3
         dior/qok5RUB+onw9orduoQ/JA2SwXFHKgpAdyrWXODEqDES+bs8zfNk3lzR0pRF0f6y
         4HaOGDqCfiFfKEmfDFmlHmm6oiZyug/OvGjKuwL0qjRd2iAP+J3I0yfGYkkaVOKQZN+t
         7CtuRgw2aHDlcXFrDPJhYJx9va4E08YmO2DWa6G0s9JEeh9lDQoxE9j+Zvn+fgB2vKDh
         H5sg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FJJJYZIvYuI/8RU+In8PuE1l8qxMQSMEOWxIsnWcW7w=;
        fh=hBZIDIhz4bin1KPq23qK+LS4ZnBN2jVzGW4h8hPmX3U=;
        b=Q8eT56quz6ftaBkHrbZRZzWVSw1ExeL6u3IQoUEUC1n6TvZxuFM4ezEQPf1FsHNel3
         vwAZRRsHBNivhhd8aazG0Fi/8Cw2sGTXdixHU8AVu7lXW4JrtWiyRqAEg+Uv+AKXTtiV
         fBZ70uQiLsjE5+iwFW1PZe+bfapp1m32uoUrXPjHcA+isESuJitBCblSbZrABrpg3MEH
         tkoPyHMDK5ezqL42J5WscK+TPU6OHNB9+MTUfhGzSBzy9hObwM6gvM6X05YhUtpFij+9
         up+aq7Hmxu8q91hYogVkmg5YGE2ThG490FGqINHA5kmG+EhAXk4coMrps21EFSCY1y+j
         IXvg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796671715; x=1797276515; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FJJJYZIvYuI/8RU+In8PuE1l8qxMQSMEOWxIsnWcW7w=;
        b=WNLEpsR9zXjDCPu7yppRbidInmZ5OIbnIYSDJx7PGp8ltwy5Caas8VGqWiwce/xFuw
         eJ7hPSYKcVoLHW9o1A2ScnOdoZhQzzhGJB+iu6jtIVFD7p9nvxogunZfWSpqQrKw4/t9
         ZNgrnhuztj6Ps8gNS3pf97Z2cL/muzOuivBPisoJr8OkuQQz9jRfMkGoZD+sOR9Ua7Ia
         X2MiPUfCeDqGlGGFO7OdcinEyfvX4ZCVJljNY2C+JIn4yI3vdWH36afG7js6fnj/QnAL
         1P072Kgo9hKLrRXogH+et6suh6lhCkj5r919mYolaz6rz66y/7zZGSK38UKfXALs+7Lm
         mPzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671715; x=1797276515;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FJJJYZIvYuI/8RU+In8PuE1l8qxMQSMEOWxIsnWcW7w=;
        b=Hwfz09SCSDV1HbRI8DEDz/OYwMIWLltSS6OQ63tW4tfyIOALb73ueBPKdLcq4NtFAm
         Mklg4AR5gWwWgq1QVr5XV3NLidOoNkpzbgvIYxLBJIsoW/Lo9eodrh1pKBnpx90IBtHk
         ul7KCbhXI+iJPCbu5kRZBC/2T+b2XhNbTwPIItFRMUzIRrWXHBZ2SbqUkwhKNR75Qown
         xy2QnvpshmNFEwd61aa+2FHnvrG/geVZ80VqsbpIFPyXYNSEVzPPJpM4TAaqgh4ztWfC
         qNepvXpjot4QDktsE3K136AjiGvfc0ND/LJVlHuaJ3aO/xW2EYMt99EI/IWmHB9Eyoj8
         Xt+g==
X-Forwarded-Encrypted: i=1; AL+hErFRLjYgJiOkpX0jvUYnLxg0icITaY7m2luUpBVSN/rlH8edNj94CnoOtIpIanEUvLpAAWa8G/sRF9+Rl7c=@vger.kernel.org
X-Gm-Message-State: AB4q+uGiQBMkKHXk0YAsB/TIJuqEc0tu0exB5f6TI1OwSp1zEBZzxLFi
	bZSp0tvSuD0KcpqaGBDHgTCc3XTc7EWpfjx/pj/TjuP3PmsulRHYC//2IYxncRpd4bwl4/C6o1H
	m92JsflCT5jAGIQaNuTaLGQdl0cYuYcQ=
X-Gm-Gg: AZFdTZdGxe40ghWUxXOVy1HonW+xueBvw7yl8dvfbjWEXI/9YzeZbKpziQdv0mBQAAJ
	zG5rxZTJLp/gG0fj7jJ7+qz4tjJRNbhse4E7NFOSZldCeG96rtM7NhkUhU0RBFrWqIB2r5J2NAu
	fj7l/LmBdG896Oj2g6HlgWIYCGjruVj5KyN+7o1dqqRnT1AW06mkwgebjy3IDzQ+9frnF08x3nz
	7ZsLDodoWZHEVcfaiY7A50vX0LlmP2R8JlLnWa9AmanmJdzgA1+GYpqJTBxydTrRD7oNtWxxJPt
	h6ItkMmF4g+UhSSHqE6hN0FqkujJ5hHHgcmP/ubdVJKE5CNdYjyxG7wbxLHTzVOtQte299KTdvq
	ZCo8J3fW9yyVktzFlQIgDisJyxKkaZ2reC4HZ3ilbGK3F3lC7VuFJXThJmThjfuiYIGaeEok6Ee
	lBVuqXrsF1TQbzauwsrIvlzj/Dqx9Plg==
X-Received: by 2002:a05:693c:41d7:20b0:387:6345:48b0 with SMTP id
 5a478bee46e88-38763454b30mr9211878eec.31.1796671714865; Mon, 07 Dec 2026
 11:28:34 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130114155.72920-1-clamor95@gmail.com> <20261130114155.72920-11-clamor95@gmail.com>
 <20261203134100.GA2375065-robh@kernel.org>
In-Reply-To: <20261203134100.GA2375065-robh@kernel.org>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Mon, 7 Dec 2026 21:28:23 +0200
X-Gm-Features: Aa3M54oH3fIYhwj6L7lWfC2fFT1hosy9F1XrpDrAdTnGpSM1RypASyAK6HEwR60
Message-ID: <CAPVz0n0VNW-ovCRB6=iZjDjC7HJLvEqnRiM0Y7cNQV22__vKYA@mail.gmail.com>
Subject: Re: [PATCH v9 10/13] dt-bindings: display: tegra: Document
 nvidia,contiguous-rgb-pins property
To: Rob Herring <robh@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Jessica Zhang <jesszhan0024@gmail.com>, 
	Mikko Perttunen <mperttunen@nvidia.com>, dri-devel@lists.freedesktop.org, 
	devicetree@vger.kernel.org, linux-tegra@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D1=87=D1=82, 3 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 15:41=
 Rob Herring <robh@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> On Mon, Nov 30, 2026 at 01:41:51PM +0200, Svyatoslav Ryhel wrote:
> > Document nvidia,contiguous-rgb-pins, which describes the type of panel
> > wiring used for RGB.
> >
> > Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
> > ---
> >  .../bindings/display/tegra/nvidia,tegra20-dc.yaml    | 12 ++++++++++++
> >  1 file changed, 12 insertions(+)
> >
> > diff --git a/Documentation/devicetree/bindings/display/tegra/nvidia,teg=
ra20-dc.yaml b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra=
20-dc.yaml
> > index 69be95afd5627..4d14fae3d606a 100644
> > --- a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc=
.yaml
> > +++ b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc=
.yaml
> > @@ -127,6 +127,18 @@ allOf:
> >                $ref: /schemas/types.yaml#/definitions/phandle
> >                description: phandle of a display panel
> >
> > +            nvidia,contiguous-rgb-pins:
> > +              type: boolean
> > +              description: |
> > +                Type of panel wiring used on the board.
> > +
> > +                Default is MSB, which corresponds to:
> > +                LD[23:0] =3D {R[1:0], G[1:0], B[1:0],
> > +                            R[7:2], G[7:2], B[7:2]}
> > +
> > +                If the property is set, corresponds to LSB:
> > +                LD[23:0] =3D {R[7:0], G[7:0], B[7:0]}
>
> My default position on this kind of property is every display controller
> needs to describe the format of the pins, so we don't need any more
> vendor specific properties and need a common set of properties to
> describe it. Maybe this one is unique enough. Maybe not. We probably
> need either a mapping that could define any component bit on any pin or
> a property with values that encode specific formats (much like pixel
> formats).
>

Hm, this seems to be used in some parallel bridges, but does not have
a particular standard, unless I am missing smth. If you have any ideas
how to describe this configuration, let me know.

> Rob
