Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796926271;
	b=udJcuz5I90RyB2sx07D16VlCR/tN6faLM0oYb2n4YalvzjOXnmP4NPQ9I+SGRd44WlBt
	 DsdC0rURnvdnfXWxYvfBtKC8tykI3VBXMPlUUheHI/+6XTFroZx6AIa3xo09zA5sLLHUf
	 ldl8QfhJ/ClUzMt1tAiTS2svUBstCJVHBgZF+TujnZZcrLhZR/7nDZGWM+ass5l6yY3S9
	 qwbzV8A9Cx2KGG/Zwp3bO+uAJ8yvEQJBTv+I+JHxiiZFIqVQEa3YnZ8N3E4YBRVJYagbc
	 op03BZbfPUyPxoZtnumOUJ3FobeninhBAQ3JDpRWKBzL6zx122KTReg47/OnpvOa1QQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926271;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=kryhTstT7d8Hu8RSRGJ9j0FXKUt38jMlXFQwrevh5No=;
	b=XfTTLit8Xoz9PxGZPDDfBNs8vUvKy+a3Qyp/mzS/VPuYURA1v5orvPgLeTS6rpxq5ojZ
	 4zucB2wKn5ZRw5jNZJQf7n/hG5esfO+Ks4UXVkpO3w7KW+i4zlfP3OBy7lw/gKgPKxGen
	 TuqoGNe1RJwIgVbbG5bdvP17I7TFMcrBm6SjrfDImCePxa2p0Iz37YdQUJYZCDvmtZ/dR
	 o/BJ9bI/pl2049A6ambLN+z6YBMYyT3mG+4xcmBA51CciRe6NTCNLKajMfNGaqNAYAEwF
	 AxR+CF0GALgckd4AYZS4NWPp54nSgC0AIoTxvQiMg1s2IegrXSh+upUEZDMzSXL/3zg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Dazdr0pU;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ADsuDURr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3452606A689
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:11:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3452606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Dazdr0pU;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ADsuDURr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796926261;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=kryhTstT7d8Hu8RSRGJ9j0FXKUt38jMlXFQwrevh5No=;
	b=Dazdr0pUIUuDVrrsrroTMduPczsqqGgE+x2E2t8MVKxWIQ6+RONqhXopVQtTPSxfTF3CUa
	1PkBAquPLyhYa7kFkcIA+LFL3cEFObQ/SaE3OBc40Czk4B3dtf09UD94JfuOndvOZACEgs
	Hgx+90m2H308H+yYr0FYRF5P/mFfuTc=
Received: from mail-lf1-f70.google.com (mail-lf1-f70.google.com
 [209.85.167.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-571-yzQCLVZ8PfSauqRVdLz3Nw-1; Thu, 10 Dec 2026 18:10:59 +0000
X-MC-Unique: yzQCLVZ8PfSauqRVdLz3Nw-1
X-Mimecast-MFC-AGG-ID: yzQCLVZ8PfSauqRVdLz3Nw_1796926258
Received: by mail-lf1-f70.google.com with SMTP id 2adb3069b0e04-5bff2a0a112so185954e87.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:10:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796926258; cv=none;
        d=google.com; s=arc-20260327;
        b=BGHy9Rm5+GoZE4fi6GOdsQBgCic8wUnUBlqg/LVI5DeX2IpkTXng/tX+6btLnTUYmv
         ZnBjd0/L+ezuG21MIDF9xuDk/X1DQzFBvL4bKna/VM+Xo7Hm8MhPcYdcwMBUunMbQIqg
         dLW0MivctnxQh5LIxZv0oghnNnLqAPLNbsUI6OatV75MeOTxXyFrzk49oFA/jpBdsSWv
         ZNjvz861tvHokvR9jyMJvfl6K3Cq/R4pbpIS9Im4M3QHjfwOgBtwTtfwEPa7Wbj7jUFr
         7lvIOes1FGPLqJMVVoree9SbNC6ncsTvsxZWgvp4GzP+AZ4kVbYykFLU4H81f8Vs7xml
         nrxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kryhTstT7d8Hu8RSRGJ9j0FXKUt38jMlXFQwrevh5No=;
        fh=Aa/1VNcnh+dk49AABtE5YOYhIVSiKq6vkPy0lEIVxbQ=;
        b=orGbwS+zRegUptelIU1UouKiE+ll56dGbT2YtRJdH5bz3O2MCwcYvcM/+zjMfvk3AS
         Z0jK+vu1j+kkv94P1eh4cBWm8vuKd9ZDlwO93ZySp2sdbMNpIEiwSUcmT1WE6l57h0aV
         OTFNAwLxkgo92+z/5lHANRLEsBTMk2c0sGbN7DCSIjZjFcgrDhPUvFqew14z7AJzeoE7
         UAXWamJO+sRCr+E3dFWahkshZ2n2hpXJiNkV9XwwCVoFlmsq/oM9fba9St6a7sYqqckh
         6DP42+6uPZBvvu41pYeAwNr+LnSUgdMPRBWDTIVLZR9Jz+xXiNfFSU+sh+tL1BS/NR1C
         zGJA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796926258; x=1797531058; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kryhTstT7d8Hu8RSRGJ9j0FXKUt38jMlXFQwrevh5No=;
        b=ADsuDURrwg2DtJ9LKVCKq2QesxhgcI+RW1/aVzhIMe0YNaxUXcPV2m8X/ZzrWH2XNF
         n9QBCJWRlRifRZMNZQd9qdB/odR2MWK/ptrxFgoNsLZoPasvnV/XQOgeA4edYsOkIiwH
         nrwAKsgTQxwzPqeIKMgHNugfE24JUoxk0T3bpewg86RnNKIICyw/qV25+FOKpQmsY2Xb
         IX1ceeudS+ZrgKiehOUKNLP4SHiAxJvDol/SqYU7/Y33+o5TRRtgbGOvrNnuDtg9c0qo
         1A2T13qNIpVf+J4g1DZPxaOyiL5GJuufMX4CB66sglziJga5HNCg4sNsyN80rinjK5+F
         XrNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796926258; x=1797531058;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kryhTstT7d8Hu8RSRGJ9j0FXKUt38jMlXFQwrevh5No=;
        b=qV88CUfqlh6ljjwjTPm6LJcr/sdOJBg0fr7SHvPQB+eENuE6VAJ6W+9BpJ3ko5rhzA
         meFfTjh/J3j9xn8fAOjx9pK5UwkU2ml+Og01+2C83lkrLlZ1Zr6X0kU9F9zjSwrntAAA
         3obxg40y5a4+lSWozcaIe3puNA59AnQc9eoGxePQii2+bHXgKxhA3ZSs0IC8ZnSd0NWX
         SU72RFE+nh1Mwnn4QVIqwtSSg3HsLxuReZAqyP8UtI7APVlAWlEUqDvnrpS6ceOB2vd7
         rR2v8ns/9QUtyignTyp82T3I9JORQf6etmq/v/OuZpNlixEYZrmNWr/CUpntA0cVdrSa
         upXA==
X-Forwarded-Encrypted: i=1; AL+hErGb1r8KPcT5Ii1dolr79HLsnVIww4k324wPa7TJs33zILXoEVH9aHneGiY08KYi+iEmTnid0FfV3lnkFKQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGrAXmxb6AZ5ulqRQwKWntN98IuXLF7LyF9P11Kwf4WDp1tdsQP
	HcQA2io8lBEFRsU3qx3OKwZVAdqo7lNWoDTeXKihNH+7Mhs/M4zRKSuBlRcPLb3/W+izNtR/ZKW
	oHb3UFxsFDOcFhUNmcb0nHnfig3XBlLpS4H/iDE2U35lKuXIdITwk3d/8Akqt5RayU61+foim5V
	/JarL3c72Fj+6dABW+if+7hI1luEYJ3cfNEhJUIWDZ
X-Gm-Gg: AZFdTZckuWtn1iv5EHtXOSB7yZ7bbigUZ/vbmYS6rP3kt0eVwW/Cr9UxshsG0R0TFtk
	Cu3HxyA58NgRU8jK1nc29dAu0ke7vo9AF3jSfLWNBOK267Ra1x+uZ1pC6H1qnNRsh5d825fe+sV
	gVeuk9SYE8cbd6RxazwIqW6ALCkHRRCyFlP49xatwJ9osHFZLqWx/3K7QZ
X-Received: by 2002:a05:651c:a10c:10b0:3b0:19ed:2bfd with SMTP id 38308e7fff4ca-3b2ab573a4fmr23771fa.1.1796926258307;
        Thu, 10 Dec 2026 10:10:58 -0800 (PST)
X-Received: by 2002:a05:651c:a10c:10b0:3b0:19ed:2bfd with SMTP id
 38308e7fff4ca-3b2ab573a4fmr23681fa.1.1796926257830; Thu, 10 Dec 2026 10:10:57
 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-b4-s32n79-mru-msi-v2-0-1a6a67d990c8@oss.nxp.com> <20261210-b4-s32n79-mru-msi-v2-5-1a6a67d990c8@oss.nxp.com>
In-Reply-To: <20261210-b4-s32n79-mru-msi-v2-5-1a6a67d990c8@oss.nxp.com>
From: Enric Balletbo i Serra <eballetb@redhat.com>
Date: Thu, 10 Dec 2026 19:10:45 +0100
X-Gm-Features: Aa3M54rj-gk4TWS3OvNoN6YEQnxaw3gEzAnxem0k6zi3pNAhMT_u9F6bO1bRf8Q
Message-ID: <CALE0LRsrC3Zupr6TLJ_7cxVz6DPxJefPTXO9ehjWdpgVqwONwg@mail.gmail.com>
Subject: Re: [PATCH v2 5/7] arm64: dts: s32n79: add the MRU MSI controller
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
> Add the MRU MSI controller node with eight MRU instances as its children,
> four from APS0 and four from APS2, each with its register space, SPI and
> register interface clock. The other MRU instances are not part of the
> node.
>
> The node sits in a new bus@40a00000 that covers the APS MRU address
> range. The controller node and its children are disabled by default.
>
> Signed-off-by: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>

I tested this on S32N79-RDB with all the series applied. Those nodes
are enabled in a follow up patch and  I locally enabled the NETC IEP18
node
(status =3D "okay") to exercise the MRU MSI path end-to-end =E2=80=94 ENETC
interfaces come up and network traffic flows with interrupts delivered
through the MRU MSI domain.

Tested-by: Enric Balletbo i Serra <eballetb@redhat.com>


> ---
>  arch/arm64/boot/dts/freescale/s32n79.dtsi | 97 +++++++++++++++++++++++++=
++++++
>  1 file changed, 97 insertions(+)
>
> diff --git a/arch/arm64/boot/dts/freescale/s32n79.dtsi b/arch/arm64/boot/=
dts/freescale/s32n79.dtsi
> index 65cf65e82832..7d36c19d1f0e 100644
> --- a/arch/arm64/boot/dts/freescale/s32n79.dtsi
> +++ b/arch/arm64/boot/dts/freescale/s32n79.dtsi
> @@ -12,6 +12,103 @@ / {
>         #address-cells =3D <2>;
>         #size-cells =3D <2>;
>
> +       bus@40a00000 {
> +               compatible =3D "simple-bus";
> +               ranges =3D <0x40a00000 0x0 0x40a00000 0x2000000>;
> +               #address-cells =3D <1>;
> +               #size-cells =3D <1>;
> +
> +               mru_msi: msi-controller@40a40000 {
> +                       compatible =3D "nxp,s32n79-mru-msi";
> +                       ranges =3D <0x0 0x40a40000 0x1100000>;
> +                       #address-cells =3D <1>;
> +                       #size-cells =3D <1>;
> +                       msi-controller;
> +                       #msi-cells =3D <0>;
> +                       status =3D "disabled";
> +
> +                       /* APS0 mru1 */
> +                       mailbox@0 {
> +                               compatible =3D "nxp,s32n79-mru";
> +                               reg =3D <0x0 0x40000>;
> +                               interrupts =3D <GIC_SPI 705 IRQ_TYPE_LEVE=
L_HIGH>;
> +                               clocks =3D <&clks 0x10a>;
> +                               clock-names =3D "ipg";
> +                               status =3D "disabled";
> +                       };
> +
> +                       /* APS0 mru2 */
> +                       mailbox@40000 {
> +                               compatible =3D "nxp,s32n79-mru";
> +                               reg =3D <0x40000 0x40000>;
> +                               interrupts =3D <GIC_SPI 706 IRQ_TYPE_LEVE=
L_HIGH>;
> +                               clocks =3D <&clks 0x10a>;
> +                               clock-names =3D "ipg";
> +                               status =3D "disabled";
> +                       };
> +
> +                       /* APS0 mru3 */
> +                       mailbox@80000 {
> +                               compatible =3D "nxp,s32n79-mru";
> +                               reg =3D <0x80000 0x40000>;
> +                               interrupts =3D <GIC_SPI 707 IRQ_TYPE_LEVE=
L_HIGH>;
> +                               clocks =3D <&clks 0x10a>;
> +                               clock-names =3D "ipg";
> +                               status =3D "disabled";
> +                       };
> +
> +                       /* APS0 mru4 */
> +                       mailbox@c0000 {
> +                               compatible =3D "nxp,s32n79-mru";
> +                               reg =3D <0xc0000 0x40000>;
> +                               interrupts =3D <GIC_SPI 708 IRQ_TYPE_LEVE=
L_HIGH>;
> +                               clocks =3D <&clks 0x10a>;
> +                               clock-names =3D "ipg";
> +                               status =3D "disabled";
> +                       };
> +
> +                       /* APS2 mru1 */
> +                       mailbox@1000000 {
> +                               compatible =3D "nxp,s32n79-mru";
> +                               reg =3D <0x1000000 0x40000>;
> +                               interrupts =3D <GIC_SPI 735 IRQ_TYPE_LEVE=
L_HIGH>;
> +                               clocks =3D <&clks 0x12e>;
> +                               clock-names =3D "ipg";
> +                               status =3D "disabled";
> +                       };
> +
> +                       /* APS2 mru2 */
> +                       mailbox@1040000 {
> +                               compatible =3D "nxp,s32n79-mru";
> +                               reg =3D <0x1040000 0x40000>;
> +                               interrupts =3D <GIC_SPI 736 IRQ_TYPE_LEVE=
L_HIGH>;
> +                               clocks =3D <&clks 0x12e>;
> +                               clock-names =3D "ipg";
> +                               status =3D "disabled";
> +                       };
> +
> +                       /* APS2 mru3 */
> +                       mailbox@1080000 {
> +                               compatible =3D "nxp,s32n79-mru";
> +                               reg =3D <0x1080000 0x40000>;
> +                               interrupts =3D <GIC_SPI 737 IRQ_TYPE_LEVE=
L_HIGH>;
> +                               clocks =3D <&clks 0x12e>;
> +                               clock-names =3D "ipg";
> +                               status =3D "disabled";
> +                       };
> +
> +                       /* APS2 mru4 */
> +                       mailbox@10c0000 {
> +                               compatible =3D "nxp,s32n79-mru";
> +                               reg =3D <0x10c0000 0x40000>;
> +                               interrupts =3D <GIC_SPI 738 IRQ_TYPE_LEVE=
L_HIGH>;
> +                               clocks =3D <&clks 0x12e>;
> +                               clock-names =3D "ipg";
> +                               status =3D "disabled";
> +                       };
> +               };
> +       };
> +
>         cis-bus {
>                 compatible =3D "simple-bus";
>                 ranges =3D <0x4f200000 0x0 0x4f200000 0xc00000>;
>
> --
> 2.43.0
>
>
