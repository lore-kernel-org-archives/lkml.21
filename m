Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796014156;
	b=dL/NlfEiuoh+rBkx3J8KTWv6VkSJZFn4mV5lUtof644+DvSqpaLEWsHu+0eb/qE2XrIp
	 dVvQFdGgZGELvFyxyghEF8NZmQol9SJ7Y6frAjm9Y9idiycEI7YEUStFz8zotkOrT4/eu
	 zmqAz8OIH7fTpQ46kakwS5tV5mwdmGkH8NCK2J1NneFNUf6dzYI1AApAh2zxwYSuzbfL+
	 O+86bLtT+oIZHNFfhwvUiXi8B26wiCVIU1j8r8fIatH/SyJr7A7eJyOFy93FbQtmRgPuI
	 GSvIJ+zVlFddLngK9skRV2YWC2yP6DP+fTqjHHKB9WPGdukMC6JBmBzsQX7IVXEteeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796014156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=tNCmmk/w/o+9V7fMvstgAguZqzpS+Cw95F9Yb6964LE=;
	b=UVvhgk8WUenb7LMcIazFn3fXJ60fuLVqTbdZuP08Vd7olO1ioJsRLBXu0rlr9WFF7v0I
	 x1VKh1+OMmXKvVrDYJ/fkmsXbOVZfOSxMAw4dYW1D/Ij5ACsuBpZrWsJzzj6HV83a5JfT
	 dHPySmxjYrIsa8rHlwgIlJJD6WQq2AdW8R1WexPa4TGaWGxPDn+DqqfIHfqlrjqCVTJXF
	 GtdDdzK8Lcy0WqGNmf+g9wOAlTgeMlR3P9JIcNXae3v63AVbLuP+GkzyTowN8dnITIuse
	 CViF7znDxRfN/Mxq6EwCLfgpBDoAc9nYaLqNWkyVKS0e39AfB3sGEPn4oNmx+wDFqYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aEr+okc7;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3F6F606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 04:49:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3F6F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aEr+okc7
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8a9f9473029so7529809b3a.2
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 20:49:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796014155; x=1796618955; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tNCmmk/w/o+9V7fMvstgAguZqzpS+Cw95F9Yb6964LE=;
        b=aEr+okc7WQW4/fX1knlQiZ59caeT9eqw8BUGj50ljE0bp2VHOnHj1++UgazAmswIbG
         fy/dtoZ5jK8tSNILzYJR0zZRDvyVVGS2/VdU4BUgdVugxLei68+z4CICG6txIKPQwXpv
         2H15jK7+ErUc7adJqqEtxccH9N1nNRUP05wuNTYiYnq/WOvlRLsD23vg4CBxDmgYhBW+
         3V3GD6WEVhjGEcVZ+1/VMPCdkV9arNizYHWqwD0FpuZaoM9mtp0GF9ErgstsHKcMrxOP
         k3VxS10pszr1XN4WtOc+ld3h4KxQieUPlOJ1p8hDRM+FRFDSP6hS0IH/QTPJ4A3ug8Z2
         eyWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796014155; x=1796618955;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tNCmmk/w/o+9V7fMvstgAguZqzpS+Cw95F9Yb6964LE=;
        b=ZdGCV0pKKAMN8PEj0LoctG3NbBU95NB0ApOjA8tHQNobsstBC+BPkpUSxKUwZRM1Nb
         /BvG8S8sMkGKdpebnsWTanIKaMJ6Kl4dEyg1TmEabzbTDoUQ+aO+R9bIgcmJFVc768f/
         9ifkPY3QlfG4KKhOClbN7ogeMfTmokp3rwia1QGChlD5u9gDtHftviW01T5MFFkWpxdr
         HBG+FP0AMb4Z0GCLf37hzzYDavQsjsreS5ni0o3rapCnzmx6KHa95cMh5Y2NWbcz9r9G
         tCFA/8mIExcm5vzz1lfudQHt1RhYN43ZRZT+rYssovlThGwxNj/7JFlyAPZaCsyCMKcE
         sfIQ==
X-Forwarded-Encrypted: i=1; AL+hErH/if+uT5kofOfMJeunTjj7gqrSyGfAr5nYY+hMshcuUajFMHniq6xmUyoRwIDOodAFk75N1VHHp9sR8yw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/pLugwSWPMygEGefKoeJU2vl5Q4yhEtHZfv/1fhAydIbnJaGCE
	b68jr+8+zNLBifWgIxUeexDcvZgEOW5hklonI9rokh9QmBhXFVOyTzVg
X-Gm-Gg: AZFdTZd1WrQbBYKm1yCUjm+yy7vXI2+vV9Vlxs4JPQOhog08IL4Em5My7fWUdFP0AtL
	xr0pbNmdK7vPV6WBjkczarDs1xozuxfVt0iHzzUFmfjULxt6FJoulY5Lh4YLWgKTgEcdV++HzzR
	Jj6OzewloCx+X3a4lWkzt0kgt9SXb3VUMaH2nrKy0+laTsmBsANOMWjEsdtZb/YbD/PspbVJBSY
	X+KB9nzV7ijhzg00IofUSV5LVy33oZPcG6jyd3E+S6GEl1vTpDzYIJy7lMeDXiA4EsfknS4j7rQ
	JKlaMuxIIV1u7hv6iOWXeQi4CXgeJMuivlw84gK89iV9oHdJ9GcSog1uSsMNogXnyDJ2fbvckwX
	tG9ulgO6hHfolQ6z07lJE/0k9ENEoGhXuvUi3udjyoC9qh39WSEoNIAGw9kJToUfHbXQft/P7vj
	tcqJJHIfYR0HewPAAx1mbHBIejX2zsqc3vx0cLjY2ArPPBjZi7IFBb8gzy7bh8iomwyoawnayMs
	gDGtEdy8GDvD3P9tvYXQq38ae5uW6bJha6ZbdKlDkvxGDznXVXcDOxNg4kZp7x0nRMpfO36ihRL
	UBr9WJQZgTWrLw1OKrnRJVdyvl6KTUIdzmlOv8fnTZ54LNfF
X-Received: by 2002:a05:6a00:17a3:b0:8bb:1b05:dd39 with SMTP id d2e1a72fcca58-8c87bdb43aemr31657588b3a.11.1796014155089;
        Sun, 29 Nov 2026 20:49:15 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87285c219sm16981498b3a.18.2026.11.29.20.49.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 20:49:14 -0800 (PST)
Date: Mon, 30 Nov 2026 12:49:02 +0800
From: Inochi Amaoto <inochiama@gmail.com>
To: Guo Ren <guoren@kernel.org>, Inochi Amaoto <inochiama@gmail.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Inochi Amaoto <inochiama@outlook.com>, Samuel Holland <samuel.holland@sifive.com>, 
	Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, Chen Wang <chen.wang@linux.dev>, linux-riscv@lists.infradead.org, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, linux-csky@vger.kernel.org
Subject: Re: [PATCH 2/3] dt-bindings: interrupt-controller: Add
 csky,c900-aclint-sswi compatible
Message-ID: <awz_5OWxt6tiblE7@inochi.infowork>
References: <20261129-sswi-v1-0-003d9b8b9588@kernel.org>
 <20261129-sswi-v1-2-003d9b8b9588@kernel.org>
 <awujpqBwzap2_nF4@inochi.infowork>
 <CAJF2gTQLnAkxB5nGn+69ZqqphCVgnRdofa99agonKWdkVs6nRw@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAJF2gTQLnAkxB5nGn+69ZqqphCVgnRdofa99agonKWdkVs6nRw@mail.gmail.com>

On Mon, Nov 30, 2026 at 09:26:37AM +0800, Guo Ren wrote:
> On Sun, Nov 29, 2026 at 12:03 PM Inochi Amaoto <inochiama@gmail.com> wrote:
> >
> > On Sun, Nov 29, 2026 at 03:25:21AM +0000, GUO Ren (XuanTie) wrote:
> > > Add the "csky,c900-aclint-sswi" compatible for the XuanTie C9XX SSWI
> > > device. The "thead,c900-aclint-sswi" compatible is deprecated.
> > >
> > > Signed-off-by: GUO Ren (XuanTie) <guoren@kernel.org>
> > > ---
> > >  .../bindings/interrupt-controller/thead,c900-aclint-sswi.yaml         | 4 +++-
> > >  1 file changed, 3 insertions(+), 1 deletion(-)
> > >
> > > diff --git a/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-sswi.yaml b/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-sswi.yaml
> > > index 0b34ed5b4639..edaf3af49912 100644
> > > --- a/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-sswi.yaml
> > > +++ b/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-sswi.yaml
> > > @@ -18,13 +18,15 @@ description:
> > >
> > >    Following variants of the SSWI ACLINT supported, using dedicated
> > >    compatible string
> > > -  - THEAD C900
> > > +  - THEAD C900 (deprecated)
> > >    - MIPS P8700
> > > +  - C-SKY C900
> > >
> > >  properties:
> > >    compatible:
> > >      oneOf:
> > >        - enum:
> > > +          - csky,c900-aclint-sswi
> > >            - mips,p8700-aclint-sswi
> > >            - spacemit,k3-aclint-sswi
> > >        - items:
> > >
> > > --
> > > 2.43.0
> > >
> >
> > Hi Guo,
> >
> > Since T-HEAD C900 is marked as deprecated, is it better to also mark the
> > compatible thead,c900-aclint-sswi as deprecated.
> Yes, I would put below in the next version:
> 
> --- a/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-sswi.yaml
> +++ b/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-sswi.yaml
> @@ -18,8 +18,9 @@ description:
> 
>    Following variants of the SSWI ACLINT supported, using dedicated
>    compatible string
> -  - THEAD C900
> +  - THEAD C900 (deprecated)
>    - MIPS P8700
> +  - C-SKY C900
> 
>  properties:
>    compatible:
> @@ -27,10 +28,15 @@ properties:
>        - enum:
>            - mips,p8700-aclint-sswi
>            - spacemit,k3-aclint-sswi
> +      - items:
> +          - enum:
> +              - sophgo,sg2044-aclint-sswi
> +          - const: csky,c900-aclint-sswi
>        - items:
>            - enum:
>                - sophgo,sg2044-aclint-sswi
>            - const: thead,c900-aclint-sswi
> +        deprecated: true
>        - items:
>            - enum:
>                - anlogic,dr1v90-aclint-sswi
> @@ -82,7 +88,7 @@ examples:
>    - |
>      //Example 1
>      interrupt-controller@94000000 {
> -      compatible = "sophgo,sg2044-aclint-sswi", "thead,c900-aclint-sswi";
> +      compatible = "sophgo,sg2044-aclint-sswi", "csky,c900-aclint-sswi";
>        reg = <0x94000000 0x00004000>;
>        #interrupt-cells = <0>;
>        interrupt-controller;
> 
> -- 
> Best Regards
>  Guo Ren

That's good for me. Just a reminder: please put the devicetree change
as a separated patch.

For these two separated patch in the next version:

Reviewed-by: Inochi Amaoto <inochiama@gmail.com>

Regards,
Inochi
