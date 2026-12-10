Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796925906;
	b=C/859BoasRP8ZcxANACYAxtls7VV7oSC+jlJO/cuk4AKEwbJNxhZ4gOgr/I4TkwTyYCy
	 jfXYO1jgrQ47c6Z4NGxH5nmihPnI+yWRDyBh2yCih28sT0Mj9C+NJgh72jc946bVZkdNM
	 NS0bLDpsXzn4LPlTDoeIyhiyO2B6RnGyR0aLRoyDB7Y6bgLa9TrdhAMwWg2zgV74NUNsB
	 tKiEtqCJq0Cit25TtUm+gZDK0LIiFM6j8Bid664+vz+CzJjBqYMHuqUKp0cSEx9u/5YOU
	 /3o150AbxnsHTmfDz/k19vWuxf/j9VIWOyPl2vJA5C1n6P7BgUWmPRNSVbjqSSlUnhw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925906;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=VKSiv6ROoG6Heh/cA4tPsdkUKsMQDm4ahgGqIft5tCM=;
	b=zO+fYNGJX8boKYmITsyg11hHZKFLLEBT87eb22RgqIEWAUuzg0Yx8coLN4RtRsLreuld
	 h/djuRpOm8pzqCUH+G0ZngjcSDWsUBxmQr4RyYyTi8U5ShQ79vMfdkkkLQadbk90vcYCH
	 YUVyDJA/XhW6dVrtVn5FJIs/7kTQRcbHX+rnqKxqqkj/cm7IUP42EekmqCKygRUD61ySw
	 cVFXBcm/BsTair5Uxo7hIhy/MSsj/aTMigpDyH1/8mblxXVJTh2d4b0gs9vLl+gxlr3/1
	 EcTzB2u3OWIPAsmnPdsaobRdjXkjbGixNRkJAWt+XlfRzgZIsK9OPQDWJSOG+M3g5Cg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=G+XRkmNN;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=sZMW611y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E7B9606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:05:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E7B9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=G+XRkmNN;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=sZMW611y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796925904;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VKSiv6ROoG6Heh/cA4tPsdkUKsMQDm4ahgGqIft5tCM=;
	b=G+XRkmNNZgkKW25NaYKlXQ7aI+j8arAwbKk4IPXV1kuCqMb0H7yRRvcsdPYAlco8rXPVsu
	2T3CINBmvC9zbtvpI61NZ9VCGNdR1GTR3cHLusx8xC7jLkLnaUG89l6tu9gYRHEEQJ2XgN
	11Olv/QioQ2BvFbnurWDThxAzRJ2Siw=
Received: from mail-lf1-f69.google.com (mail-lf1-f69.google.com
 [209.85.167.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-650-RXFN3Q4SPXq2afdvsFSHHw-1; Thu, 10 Dec 2026 18:05:02 +0000
X-MC-Unique: RXFN3Q4SPXq2afdvsFSHHw-1
X-Mimecast-MFC-AGG-ID: RXFN3Q4SPXq2afdvsFSHHw_1796925901
Received: by mail-lf1-f69.google.com with SMTP id 2adb3069b0e04-5c3a357bbc8so102715e87.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:05:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796925901; cv=none;
        d=google.com; s=arc-20260327;
        b=h5h/lkpr2X0vX2nkehB4bC55fxtdkjrYnkiqnRMjY0qM4C34b127Vu1LWaIjEsyA2k
         Ad7uZqH8PnyRWHIoc4rZrDdFQKYmNtjKZgHShCqeFaykwWgWyHO16RXXIyDEl2wS4A2f
         6kRR32LvQA6y08X0rnG/d8+A2P3Om/wKpf/Q7Ie0QBlDmB6cQqCz5vrZLO9RrSZwuWlQ
         4Qbwh4bAn3vacmZqA7pnXWrtpOb+8QRDbYDwbMv+E8g6yUGgLB1DAh2JsEEiiowmvf39
         v9yR7ZtbZ+1GhzkMVDkXyL/TtyF1NrZf7MpSHaTtyDTFJ4qfIp5SCVOt6t3az9TkjywE
         gIfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VKSiv6ROoG6Heh/cA4tPsdkUKsMQDm4ahgGqIft5tCM=;
        fh=uhd+7M+hSALi4ro6HWDmGFMq446uZo9LRW8l7KNDhEY=;
        b=ItwEym4J5YIOFZVr9KGlX+QQKutat0pf+5zXtFTRzEIZbWkuOqzH+DA6m2EPmq3p+z
         m1Fkujocj1ftldczAl10DJidK5EQHWp+ez0WyhWUN3LpGXdJibcPskiCG3BmVrJviPT+
         LEz7yhzP1QJw6FiOzmDfbIsk1SdRrV1QJHO8ZrdA95NK7OH1VcFu5VzygaS/UONU5hgq
         s0+c9Rv2EUKkJNijggBUp5nrt8xytGABYAVj+3Na9D+8zTTVTY+Y/YNrmj74bxNoez09
         ihNB7XY5IBnDwTJWbqaxr/5GIkg1A6Oc5kAdBU1FbjCxo6cb5YNIbeGv8QFB9Jweh+xJ
         2gIw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796925901; x=1797530701; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VKSiv6ROoG6Heh/cA4tPsdkUKsMQDm4ahgGqIft5tCM=;
        b=sZMW611ybcQGV74mjBsMKPm1XscPtuJxw6l0tPjPG/KxBNZPXbkydYSNsq/rF+SWun
         V266ktExUcJyyag0aSGPmTa8Vpe5xjHltuNFOjHveOaQa+D2yV6jdwN31JLrTlaL/xZl
         xpoMltygpaAOnyYhHBiZOjaZo8MYLqdLF1GGi111vpNebeQ+U65WJtjSj3wQ4XBACOVi
         hBQNwx4Wn3XCHjnMvACBzwZWCk7nvBQDMwcE58UX6+8UkQAftRr2wKdxNcgPmy3tu1/i
         NLIyYiE1bw/3SKCaJ1b+agh2uG2W46V60pQD3x3lP8yxnFPhLLb/mvCTq8cR5Z8RUfXE
         P00A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925901; x=1797530701;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VKSiv6ROoG6Heh/cA4tPsdkUKsMQDm4ahgGqIft5tCM=;
        b=Van+6e/E55EMi/owKXssKXnimK0Sqbfqds2DVwLsrcF1lMEY5URDRQdPCgRb0e4hjN
         iculTMv2bh3LEs9l1Fl2RjGAWgHjWg2VepP0Vy9S5c5wZcVqQ+ufZG9uyfgvcpkmEU9z
         6Bv7mbllxj5mQJAxljvnDFpETWSaHEP2EmnoEWaUryNyTY3FX2IGzF1mLuLvsbeQ8l+K
         tTyrvLu0U0J9ol6uYlwyDvL3Fy2U1llaV10QZCp6k/pB4zOmk76f2+nO6175PEXFP6Q0
         P9UGyNL0M9kioOyHuhXMO+ltzX8aBwRGGvG6+VZCmYd5eZ5Fjt+gY1og+iBO/kCFzRc5
         nf2w==
X-Forwarded-Encrypted: i=1; AL+hErGCAVP+44D6iIgRpY+zdrzDY3wv6F3Q5yghfXWeAavKWTiUDJ0yw4Nf2Bmh6kgD6xcjqn0MCr1ebaLsL/w=@vger.kernel.org
X-Gm-Message-State: AB4q+uFAG5vzMKoI91RDddNa1fXMCBydQQWKsSJQrUQ1QBLh+SptbXTW
	PIX7G50q5A900Rf30XA7po6m/0NQVWrCpv3PmTRUUdUAn9ZZluaydH769CcwN2pUPnXzCYrAZGx
	lA/OeVItiTVVaizsTgWyg9Kpld7snhjVeu9iQOSIXzdxiclQ+Zl/nuTm5vdNCyiuhtNni/Oxvlv
	5i6Bw5yseSoRZas8fUWwKq0pg8wYOup7BQnLbi+jdA
X-Gm-Gg: AZFdTZda3hnp24U6PEIu4nt8nWQse/ggBgckNsnvSnrRf5xa6/NG/dEonAQcTJIN/iv
	UQLBAhxfEkPydemfcpjxt+eIwDEseyDbg6drPDvITkVEtB0dZu6KMe5SytZFDIII7NR8Zhhz2sm
	0qL3bUwkvbKAcvEvCEN54wNLmkfmcps5AbXRBJEumUvSgYxEAFLohVKqll
X-Received: by 2002:a05:6512:3d0c:b0:5c1:57ce:d4b4 with SMTP id 2adb3069b0e04-5c5054afc50mr19318e87.2.1796925901179;
        Thu, 10 Dec 2026 10:05:01 -0800 (PST)
X-Received: by 2002:a05:6512:3d0c:b0:5c1:57ce:d4b4 with SMTP id
 2adb3069b0e04-5c5054afc50mr19294e87.2.1796925900699; Thu, 10 Dec 2026
 10:05:00 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-b4-s32n79-mru-msi-v2-0-1a6a67d990c8@oss.nxp.com> <20261210-b4-s32n79-mru-msi-v2-6-1a6a67d990c8@oss.nxp.com>
In-Reply-To: <20261210-b4-s32n79-mru-msi-v2-6-1a6a67d990c8@oss.nxp.com>
From: Enric Balletbo i Serra <eballetb@redhat.com>
Date: Thu, 10 Dec 2026 19:04:48 +0100
X-Gm-Features: Aa3M54onM4J-Ch9XfvE2RH88sQZuXI_iQE2ss_qn6Icj38s--vjUGfimGYMzl9w
Message-ID: <CALE0LRsPj=NBapLaDqcX=Uwv8f8zYgGSz+XZy14WFczz9PtHpw@mail.gmail.com>
Subject: Re: [PATCH v2 6/7] arm64: dts: s32n79-rdb: enable the MRU MSI controller
To: ghennadi.procopciuc@oss.nxp.com
Cc: Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	Jassi Brar <jassisinghbrar@gmail.com>, Frank Li <Frank.Li@nxp.com>, 
	Rob Herring <robh@kernel.org>, Sascha Hauer <s.hauer@pengutronix.de>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, echanude@redhat.com, aruizrui@redhat.com, 
	Radu Rendec <radu@rendec.net>, clizzi@redhat.com, NXP S32 Linux Team <s32@nxp.com>, 
	linux-kernel@vger.kernel.org, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>, linux-arm-kernel@lists.infradead.org, 
	devicetree@vger.kernel.org, imx@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ghennadi,

Thank you for your patches.

On Thu, Dec 10, 2026 at 12:57=E2=80=AFPM Ghennadi Procopciuc via B4 Relay
<devnull+ghennadi.procopciuc.oss.nxp.com@kernel.org> wrote:
>
> From: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
>
> Enable the MRU MSI controller and its eight MRU instances on the
> S32N79-RDB. The board uses them for the MSIs of its NETC endpoints.
>
> Signed-off-by: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>

Tested on S32N79-RDB. I locally enabled the NETC IEP18 node
(status =3D "okay") to exercise the MRU MSI path end-to-end =E2=80=94 ENETC
interfaces come up and network traffic flows with interrupts delivered
through the MRU MSI domain.

Tested-by: Enric Balletbo i Serra <eballetb@redhat.com>

> ---
>  arch/arm64/boot/dts/freescale/s32n79-rdb.dts | 36 ++++++++++++++++++++++=
++++++
>  1 file changed, 36 insertions(+)
>
> diff --git a/arch/arm64/boot/dts/freescale/s32n79-rdb.dts b/arch/arm64/bo=
ot/dts/freescale/s32n79-rdb.dts
> index 897ba24ac03a..1a679079c0ed 100644
> --- a/arch/arm64/boot/dts/freescale/s32n79-rdb.dts
> +++ b/arch/arm64/boot/dts/freescale/s32n79-rdb.dts
> @@ -47,6 +47,42 @@ &irqsteer_coss {
>         status =3D "okay";
>  };
>
> +&mru_msi {
> +       status =3D "okay";
> +
> +       mailbox@0 {
> +               status =3D "okay";
> +       };
> +
> +       mailbox@40000 {
> +               status =3D "okay";
> +       };
> +
> +       mailbox@80000 {
> +               status =3D "okay";
> +       };
> +
> +       mailbox@c0000 {
> +               status =3D "okay";
> +       };
> +
> +       mailbox@1000000 {
> +               status =3D "okay";
> +       };
> +
> +       mailbox@1040000 {
> +               status =3D "okay";
> +       };
> +
> +       mailbox@1080000 {
> +               status =3D "okay";
> +       };
> +
> +       mailbox@10c0000 {
> +               status =3D "okay";
> +       };
> +};
> +
>  &uart0 {
>         status =3D "okay";
>  };
>
> --
> 2.43.0
>
>
