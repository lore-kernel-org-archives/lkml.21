Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797540016;
	b=Dak4B/vv7+14upRswOIxmIpesF/3KtB+4446wO15oJ9GPZHiD1Ligw+62hm+Cm2o8sKr
	 6MZWDBMiGUQdzUrcgCZORTki9ahMVrkCL5b5qU511lWBSw4/77VjHEYvDKgGoLHHoqgw3
	 InPwuU8gf2whIeWds/+lMsdydgYDYowPDmJ6BMkhLC19SaJDqwiQth807W0VwXEihURyg
	 KsXAmAk3rIGbup1rmaCVVAqWHd5TTijwW03MKKGBfj62CLcvfYjgVbvveZ6Z1Ttc6ARWN
	 OuvrFAsqtc6vn/05+bH8DVWZgjPOf08/SWzWVSpsYxuNa1m5iJnAoIaxeUidBgofeig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540016;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=2kuu0C61k59pRCtI0i4jVLDjosgChY1JBnVz6x2Vc24=;
	b=aOpKfW4PVkyU/ZgpvHc/0XrOR1krdmBkpM5sC9/LjMmslniVuqAQocsLKcQ01p+qSnRX
	 avIM7+z/w9dL0xY5xsZbmXuKMxVhPgSk1r/G028byvnfCg6igYZ8k1KXtEtnOg4d4MF0c
	 OTR5m3WqlK804i+wEs2mlGZxrD5DvABI4b02S99MGIuolyvZFyay/Mupdx9C8ss1LPhg1
	 b8FsJOJPNUIRuIfIITNteKPtswqtm0Y7J/KRDupxnDk7e6qY9x8nFuIw1Yr3okGQOqZ46
	 cqnfGvJvLROHJ+JLq5yJ2OFQfp1LBYVb3oxYV+0v8fUKg7oxD0KSbTHORQqc+Efae2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rI7yBAP2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.181
Received: from mail-vk1-f181.google.com (mail-vk1-f181.google.com [209.85.221.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57C6E606A336
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 20:40:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57C6E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rI7yBAP2
Received: by mail-vk1-f181.google.com with SMTP id 71dfb90a1353d-5f039516555so410805e0c.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:40:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797540015; cv=none;
        d=google.com; s=arc-20260327;
        b=eM2vsct+DYSaRVXQ4gQYnjF2o6LYr0yi8vFMRd5BjiAzUIDu5JzZt55PWx4GaRl3uW
         QSnnz17s29NL1oOSCXqn5X/Ibz025aEdTqqq4uKbTzM18yPqfCxHSlapIv4+m0aeR0q0
         ZNmmKVjFLf3o7p1llwN/qdGQhnAdtvnynS/hocdE66pvFForeAKOHaBFmHsHI+M82Ovq
         nlLGim03lQJ4TMPlm+JPbtzQnQYqbZJ46q9S+S5PMGostVfl59g0F4bChnpU58fVPtVL
         P1B1BAeMhyILo13yuXW2dd941BnDpqkFnkDfjbDnfngEZ+q0R6yz300ECXBm/3sTCG2B
         v0DQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2kuu0C61k59pRCtI0i4jVLDjosgChY1JBnVz6x2Vc24=;
        fh=9kq147mRAZCsn8PosAvMNGA2/R3c4MlK0DBxUV2e0lc=;
        b=RtvZlbEW0PJ9ork0ltQnUC+aJTYOP8GlSCLtukIQxDWU3+e57C4UpLhLKafTLtdgUd
         ViltqSPuSJN6aBuRwM6O60QRo1prI/L+Ry2EXkd3JFtKKA5lu19S9B8E/QBAFnXJvBXq
         SWAo9v+HkK4XpH8djXT93gVqieBiQ6hKgkrahbACv0ZNYJPsnFfSoyvEWORgGxLOGtEw
         CB/w7YDy6KLKCO7cRxEdljsETSNLhk7zWzp22dyWVoPlwnYa497KcvRpNwUk/LNylnDo
         upw4FsjItaaFklyERv/tOuy2Em1PnmwqFb7tJX9kiBUnTgMiRZVGc8gniyR5ZGD/Oi3Z
         WPHg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797540015; x=1798144815; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2kuu0C61k59pRCtI0i4jVLDjosgChY1JBnVz6x2Vc24=;
        b=rI7yBAP2gmBXkBUjrr6X+wOGtRtIz/GyyHvl4EIAT2ryK6GwUs30xJY+pTL721I/J1
         PPKfBRhtMnpSS5TU+Tq8cBRKKqW753OXEuLaNgn0UqGeDaLlnj3cE6ioO0dcnCNyI9cL
         FGkLUzaFBErT5KvPx36KJK8vvfQEP/d7aS3XWby536FCpXyxI3GLu9wxPzZwTHWh9Rwb
         KMq8qBpGyRL2rw4tdY0lNc+f3K01phdrqSKhAkM5K+c2v1LUF7SiBrNv3O01MQdEcfuU
         blhffzIbJY6U5WO4ZoOgoO5hcraSbTCA1NuOzSSXaIxJilHZl/ytBCndbN+WQo5uCZOP
         qI1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797540015; x=1798144815;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2kuu0C61k59pRCtI0i4jVLDjosgChY1JBnVz6x2Vc24=;
        b=BKC2OMYntGk12YCOpwZaFg16ivOx3FMjgtSKiFZ3FhmZe41txn1Ydng/2e6dgqxVCx
         nfY3EdMk3BP8tYQz+l5sU5VeOgi6rptz+PEN3xb+nhuFX6T20kc9PSNjnXl5CkK+GK7G
         f5iVGu6q4E0vvznXoKhc2YzKHCf+2kjC9h+VbwNO8QgTflrjrI0jT7OT1XDjwzHsO6+R
         Qi86Mpwaf0Kv6gfLaq3DRAzvUVWCDdystT/X5+do0ri2MJfOpYuJYZLACU9hTMk7VQvW
         PLn4X/+OyGyFXNeT7jq8/p46Mqv11KITT9XAJYgf7FwY+YUZfY/sAzQ01GbLJd1iZusp
         eK3g==
X-Forwarded-Encrypted: i=1; AL+hErH3/nMQ0AE54SYGly2gnpBnhgv7gJ8HgrUuJNF98C6BVNlqry/S7bJFlpEQNrqgd4+FIqP9Akd59KIrcNY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFrg3KPOaHxOYhzVJe/Zle+AAeHIT8fptfoG/6Mn2jLLnM6fCro
	eh3zd+YZvjB44m+rGciGjuVTQP8GW8nyNzjgqwX1x4mkR6gL/KjwF0huDDqizwCcx/8AsXLE87r
	NOcrHtrqZV1movBOK2C7/y+898K0Dgic=
X-Gm-Gg: AZFdTZdAxiMNC6R8JKdIF3h4ExyjMKFUIidxabtg6cApVTaaU88tz5JH+9CvNE8ktaC
	mmDVZi2Inos4jcwmjuk2ZixYVMWH8maBQTr9HCzGxTdZ8gClq9j1uZZMkAz8ClgidiVYmgTw5BZ
	5bDXjnM3XNDufVQJKZ0M3an2PVqYOsMcph2jcLtMK5tVRlXDT4bcjmHNgnmWwo/ZmPpqKaJIleg
	wKsMjEVxHaqZuWqgZjrK2InChGbMP07BqmjPEhXh8lq5ZdL9OAG+EGDf8zGLdM/k36NvZc0t/pM
	pzmB+Me81QWmvktUXVQ0/Rk/CaIll8dxhebzI2PRFBvXrC79Jpahab4vZmbRS65WSaPjmTolOLM
	loCJgsWLK6dRkRaZ5Y4UVgLmBgMvg65H9HRLxeDQNRvNTb3q15I3YP2Qadsml4zfpn7tIq2rM+G
	Rjpf3sJ9+InQ+hDyfXsRiIpAGzmOjq8iwKAfdA/Emh7BRar5i+SGoO9IuSMTnTut94Gk9YHvzg3
	a6J8RXmtGd/LzFvekCncEz7YjIYpmuRcIh5I/6dUhHqf2IfQGou
X-Received: by 2002:a05:6122:ec6:b0:5f0:3a96:d156 with SMTP id
 71dfb90a1353d-5f1bfb65087mr1768925e0c.7.1797540015202; Thu, 17 Dec 2026
 12:40:15 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-submit-h616-uart-fifo-v1-v15-0-61903c94db4a@gmail.com>
 <20261217-submit-h616-uart-fifo-v1-v15-6-61903c94db4a@gmail.com> <CAGb2v67wHb7FO5Vdg+G0o7N=HLtPY5+5A6w_G==1CB8b71Djqw@mail.gmail.com>
In-Reply-To: <CAGb2v67wHb7FO5Vdg+G0o7N=HLtPY5+5A6w_G==1CB8b71Djqw@mail.gmail.com>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 13:40:04 -0700
X-Gm-Features: Aa3M54phfNFWBdfQhZ4X7ymQM-5pPDc6gHV4E4AexVKvKHhanjjp4myNbJTHT_g
Message-ID: <CADvTj4qM=XGUOaAdNqZFAY1dpPbkZk9K=79MMLBE2Qa7E5uhSw@mail.gmail.com>
Subject: Re: [PATCH v15 06/12] dt-bindings: serial: snps-dw-apb-uart: add
 Allwinner H616
To: wens@kernel.org
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Benjamin Larsson <benjamin.larsson@genexis.eu>, Christian Marangi <ansuelsmth@gmail.com>, 
	Angelo Compagnucci <angelo.compagnucci@gmail.com>, Crescent Hsieh <crescentcy.hsieh@moxa.com>, 
	linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, 
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 12:29=E2=80=AFPM Chen-Yu Tsai <wens@kernel.org> wro=
te:
>
> Hi,
>
> On Fri, Dec 18, 2026 at 2:58=E2=80=AFAM James Hilliard
> <james.hilliard1@gmail.com> wrote:
> >
> > The H616 UART has 256-byte transmit and receive FIFOs, but its DesignWa=
re
> > component parameter register does not report the FIFO depth. Its option=
al
> > register layout also differs from the generic DesignWare integration.
>
> I had my coding agent go through all the datasheets I have and also did
> some testing on the boards I have. It seems that the H6's and H616's
> UARTs are the same. So this generation should start with H6:
>
>
>   "allwinner,sun50i-h6-uart", "snps,dw-apb-uart"
>
>   "allwinner,sun50i-h616-uart", "allwinner,sun50i-h6-uart", "snps,dw-apb-=
uart"
>
> I mostly mapped out the basics for all the SoCs for sunxi using the
> datasheets. I'd prefer if we have a bit more time to do all the SoCs
> together, and not have to have awkward ordering (in terms of the history
> of sunxi SoCs).

I was keeping most separate just to avoid too much churn when
working on this series, looks like it's merged now so I can try and
prepare a followup adding the rest of the SoCs.

Should the driver itself have SoC specific matches for all compatibles
or just ones that need different compatibles due to needing different
size FIFO's for SoC's without FCC based FIFO sizes?

>
> Here's what the diff would look like based on the current information I
> have:
>
> diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.ya=
ml
> b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
> --- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
> +++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
> @@ -51,6 +51,30 @@ properties:
>    compatible:
>      oneOf:
>        - items:
> +          - const: allwinner,sun5i-a13-uart
> +          - const: allwinner,sun4i-a10-uart
> +          - const: snps,dw-apb-uart
> +      - items:
> +          - enum:
> +              - allwinner,sun7i-a20-uart
> +              - allwinner,sun8i-a23-uart
> +              - allwinner,sun8i-a83t-uart
> +              - allwinner,sun8i-h3-uart
> +              - allwinner,sun8i-r40-uart
> +              - allwinner,sun8i-v3s-uart
> +              - allwinner,sun9i-a80-uart
> +              - allwinner,sun50i-a64-uart
> +          - const: allwinner,sun6i-a31-uart
> +          - const: snps,dw-apb-uart
> +      - items:
> +          - const: allwinner,sun50i-h616-uart
> +          - const: allwinner,sun50i-h6-uart
> +          - const: snps,dw-apb-uart
> +      - items:
> +          - const: allwinner,sun60i-a733-uart
> +          - const: allwinner,sun55i-a523-uart
> +          - const: snps,dw-apb-uart
> +      - items:
>            - const: renesas,r9a06g032-uart
>            - const: renesas,rzn1-uart
>            - const: snps,dw-apb-uart
> @@ -59,6 +83,13 @@ properties:
>            - const: renesas,rzn1-uart
>        - items:
>            - enum:
> +              - allwinner,suniv-f1c100s-uart
> +              - allwinner,sun4i-a10-uart
> +              - allwinner,sun6i-a31-uart
> +              - allwinner,sun20i-d1-uart
> +              - allwinner,sun50i-a100-uart
> +              - allwinner,sun50i-h6-uart
> +              - allwinner,sun55i-a523-uart
>                - allwinner,sun60i-a733-uart
>                - ambarella,cv75-uart
>                - anlogic,dr1v90-uart
> <------- cut ------>
>
>
>
> > Add a specific compatible to identify this fixed configuration, retaini=
ng
> > snps,dw-apb-uart as a fallback.
> >
> > Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> > Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> > ---
> >  Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 +
> >  1 file changed, 1 insertion(+)
> >
> > diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.=
yaml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
> > index f380cb0237a9..35555f3bd309 100644
> > --- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
> > +++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
> > @@ -59,6 +59,7 @@ properties:
> >            - const: renesas,rzn1-uart
> >        - items:
> >            - enum:
> > +              - allwinner,sun50i-h616-uart
> >                - ambarella,cv75-uart
> >                - anlogic,dr1v90-uart
> >                - brcm,bcm11351-dw-apb-uart
> >
> > --
> > 2.53.0
> >
> >
