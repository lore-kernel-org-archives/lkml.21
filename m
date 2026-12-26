Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798319240;
	b=EX/EbxE4zyla5B+IpJqwBqSusHfKWJYB49yK3aT3qdk88T24bsN7Ida0B5EjMENzv/5F
	 V2pqwGXmVLWOLvcc8R3piXYKEvpVx4f1QGpb2Uq97tBWqVhlBUv4VYgkVXHR39VEhOi2d
	 ddhA0q7DnW0ZEGCd0GWzOQib5aOiMe0aR54NTyXjOGaet3mBHHobSZyxTy4Td5YXmmmuP
	 +gITIHvmMiFegfkeQ3aJaW6wivNpRFRYD/sXtHA/IkTIQD70f5CG1reu5vHh34DEOXSof
	 4i3sTNgx3KHFBZR5J2kdqfRCCbaWS/orBaq07Q95UBiT/hC368xFTbi6xsUVGBBHzkQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798319240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=PigpHAishVSYNusd+ZiRJ/56IGB+raJBFOwaz2xAIoI=;
	b=Jzq+7La6cs7bBvRnZL94h/F6nPlBQM8f7Oz6DSec4rwMs3Wqd6zHyE+LH+vnkzxchaFX
	 lysHv5EqzM7BxarQ2NE0Tn40ChdAWUTQlroZqeLdLq1dty0XwH7x85PEoNY5OO/OnSFVV
	 GmjdTgsooPCwoUth5bzf6f1FOQIVqjKkUyYRx+uxfIfZdDK83SZ5kVekUCijSd9XMwcIs
	 ua5mnwH7KqiZomFG+TbFGsfzJ1jcLn4aUEzeZDFsfDWFYr+iM+bwmhNg/7P+nxyEl3ghv
	 lJExyLhDqEa+j01t71BgMlM2BdYlmaaMUDEwgshfvPfBglHQbsU0UhlfcM88CYxgDlA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AitpDUmZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.169
Received: from mail-oi1-f169.google.com (mail-oi1-f169.google.com [209.85.167.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E178606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 21:07:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E178606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AitpDUmZ
Received: by mail-oi1-f169.google.com with SMTP id 5614622812f47-580417d2c44so2447237b6e.1
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 13:07:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798319238; cv=none;
        d=google.com; s=arc-20260327;
        b=fT/FBU6evuFTQXt3CROTnJdLS3+hgje1A3e5KGvVjSAoSiDylhgIx2dE3O/voUCLno
         TaSfYdmHnzuBXUY0CigfpsUk0BpQBZbNHb+qd9XHPAtpSVuw+5pvSqLSqpXkvitMLHon
         9yKOkrc7IB30Kopd2KSWH1SbRENDq+Aln4VNqKreHjAO8134ZXkdkQQEIiSTZBJDvcTj
         WyEmdoVRdAUvWBZrJwRaJp0Qej90PRZt6W88PI8z0d3LqZwdduRQ5gqKKZcP9lWC/XfN
         zQ4LKuWQLv7yKnmzpkXm/3CqzcKCPcan21KsWLPsGRUkE8v0aw6GhMxcSVGPML3dZ4eh
         6AZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=PigpHAishVSYNusd+ZiRJ/56IGB+raJBFOwaz2xAIoI=;
        fh=eEvEC9VFc7hQ+YlM+ke2HwmZoP2lUAQGKMipmgd3mio=;
        b=qiTCrGEl4HJ42pBE6C6uuOIHBzx6HGMohPBG5fsIDpO1nTvABpd1DgG2+sd0CJHQu/
         txG8fg+3OL59Ux87//D+A7jmgSIMVma1WBof8aiHdns7HjHX3GLmTa4EeYhGMsOb+2sB
         SH26YETl9aPaynvyHFhEejw66bz0UcJd3qWsOXZlpkRXBVXgDtwKoO3jMNSAPEQB+5Lh
         B0GhHXLqT2y/jSdDb0n8wiu+YT2U2EbaN0fcakTKBELj8KKsdTMizj43lAGVN1mqycta
         fOmsii8XnlreD7J3ooyY1l6uSq/SkeSBpDjemO1umukp02d2tng9tCHq/0ZGSQZJ5I9P
         9Vbw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798319238; x=1798924038; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PigpHAishVSYNusd+ZiRJ/56IGB+raJBFOwaz2xAIoI=;
        b=AitpDUmZmM33Ky8VVtwqAADCPbspLMD8vuwgHhue41xpGrYVZPltsO+DZsJsVyb17i
         klWs5obpHPzzL4VNBEnXaTZuPAeVht97zd7wycFbxCTQ73ONvIQtOZZO5eOmaQ+1V4D6
         gKBq+Wqvfu1Hd6egBh/AqLUw/H0t8uzAgjvvnwLeABEf15bI5iKHIeSz1ucTX0tZgae5
         i5NYadFGNGnWYF1SLy4i7gHNsuGkffjI/da4HA+8DqZG+PcTNyL4VCIu1LXohUl1rii5
         fsv0hWUBAIEzugUCdRy757snkVqWFywd4722QX9EKMN3B6TUGT3pmrINTo9d/pkCpbTf
         FVXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798319238; x=1798924038;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PigpHAishVSYNusd+ZiRJ/56IGB+raJBFOwaz2xAIoI=;
        b=WhrO0eE62IlbGhdcUyhL1rxzb6qx8Ngyv7yUYcm6hvx9HJLQLqG2RI/7nVt9BWAa45
         Z4+pvyeFKxOjvku+7tx/vzUQWDpxkLUNjAOfW5iWsmBB6xc9fQvI/SsI/bAPBo6KKIoy
         35o2FFXsuYhYGx72wJXiIaaRZjUmyIacB5yfGlWqMRIs4IrQrZdhBYk1/rszgzafLm4n
         dKsuiRfKumD1Njg/ejMlgjj52w3uU+U3ZrvE6tVIl6MhV5SuXNFFuU5EaB4XQO8+54jm
         a1K3MkpDlFFoFh2b9tl7Tw2PkZnRCsnGCDtd8MFIHs2COLPDSSe/6VYYwOxsJY+28Kha
         VLNA==
X-Forwarded-Encrypted: i=1; AL+hErFGDo4HVe81DAmN7c7tdfAIQTfdSvHX/ES2ox3E6NWIB83RVsw7s2lI2JzXv2jh8EQ6KBLIg+eKGKvzUT4=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9iPLj+TQ8kuniFRettiTf99f5zxio1/BZfDIWLj41eLRntis4
	t+fYpgKGbi3gfVm1BD0SoCFikmgY8UbDwRvLleQJfA2qfqtS9sQVR20WVqfX7YW5tODwaETp+gV
	N0c8DUNmbsGiiUOm/E8bnyxapfaUSyJY=
X-Gm-Gg: AZFdTZf3222Z9sjH5eo0C+1bM3vOvKrsy8DyPZNLl2StbcfkMKywyTY8h8s0whRiTfP
	/MmuiHl6SJYnA3xc21U5CRC3sgHALxa0jT8EWQTmYbSAfqyL0aUgALe7PqwDzHmV3Z4NJ6xCt8R
	dSjfNybtgiSy1NmsDlfJipwC5pjqN/b1rarQQb9PC01122aQaopzXCArYzKmUye6tLp047N6SGh
	mYmkHjRUPUIeru84tWCLo2TPYW649Mw/33LI9y9bzUMdBHoo/vX3KWe1osyMHjSiaZcz0/3HA4I
	oZ5j3maukBYcafWBwEbQ5AZ1GdPPhGyeCw26MvvkJ1/gm+OJgsCxtXX7Cbrn1hupm2BGAuuB3MC
	QqDnxehhR4wXIx3pkLbQwek7QWAPzvlgKFeLKH+lhh6grYXPyEOZ7ciLFHSMdM1a8YFjaIN7BlH
	zd6389SUUFjx6hnOp/
X-Received: by 2002:a05:6808:10d2:b0:589:6b54:fa9c with SMTP id
 5614622812f47-589a3974c2amr13884023b6e.58.1798319238539; Sat, 26 Dec 2026
 13:07:18 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221-sp11-5g-dt-v2-0-88a5dc3ecf74@gmail.com> <20261221-sp11-5g-dt-v2-2-88a5dc3ecf74@gmail.com>
In-Reply-To: <20261221-sp11-5g-dt-v2-2-88a5dc3ecf74@gmail.com>
From: Dale Whinham <daleyo@gmail.com>
Date: Sat, 26 Dec 2026 21:06:41 +0000
X-Gm-Features: Aa3M54qDVbk5Q9z-BqJM4ZF_z-CeaKksT_fVJyCaOaXyUOVYkzyRMnywnuRwfCM
Message-ID: <CAFcmK8iynhF3qQFq=Zf_du446G9S4eaR0YVPFH4_HxT-wr_oaA@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: Add Surface Pro 11 5G (LCD and OLED)
To: jimmie.lin@gmail.com
Cc: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 22 Dec 2026 at 02:55, Haipeng Lin via B4 Relay
<devnull+jimmie.lin.gmail.com@kernel.org> wrote:
>
> From: Haipeng Lin <jimmie.lin@gmail.com>
>
> Add devicetrees for the 5G variants of Surface Pro 11 (Snapdragon):
> LCD, X1P-64-100 and OLED, X1E-80-100.
>
> The 5G variants have a Snapdragon X65 Modem (SDX65 17cb:0308) on pcie5.
> UEFI powers up the modem and leaves it running (gpio221 VPH load switch
> and PM8550VE gpio4 power-on high, PERST# released).
> Windows does not power it on from ACPI, only off or power cycles it.
>
> Describe the pcie5 supplies and pins in the common
> x1-microsoft-denali.dtsi and model the VPH switch there as a boot-on
> fixed regulator, to keep modem power and the power-on line as left from
> UEFI (same behavior as X1 CRD, X13s, and SP9 5G). pcie5, its PHY and the
> regulator stay disabled in the common file. The LCD and OLED 5G board
> files include the corresponding non-5G board file and enables these
> nodes, to keep pcie5 or modem rail enablement out of non-5G units.
>
> Also add EL2 variants similar to other X1 boards.
>
> The pins match the Qualcomm reference design and verified against
> Windows ACPI and UEFI state:
>
> - CLKREQ# on gpio150 (pcie5_clk), pull-up, 2 mA, from the PCIe5 D0
>   power-engine entry in the DSDT.
> - PERST# on gpio149, no pull, from the PCIe port helper's per-port
>   reset list.
> - WAKE# on gpio151: ACPI exposes only a virtual interrupt for this port,
>   so this is the reference-design pin.
> - The modem's VPH load switch enable on gpio221, 4 mA, no pull, as
>   left from the UEFI.
>
> Tested on a Surface_Pro_with_5G_11th_Edition_2077 (LCD): the link
> trains at Gen3 x2 as under Windows, the modem boots its own firmware
> into mission mode, and with the matching MHI MBIM channel config it
> registers and passes data over 5G NR.
>
> Signed-off-by: Haipeng Lin <jimmie.lin@gmail.com>
> ---
>  arch/arm64/boot/dts/qcom/Makefile                  |  4 ++
>  arch/arm64/boot/dts/qcom/x1-microsoft-denali.dtsi  | 71 ++++++++++++++++++++++
>  .../dts/qcom/x1e80100-microsoft-denali-oled-5g.dts | 24 ++++++++
>  .../boot/dts/qcom/x1p64100-microsoft-denali-5g.dts | 24 ++++++++
>  4 files changed, 123 insertions(+)
>
> diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
> index 9072da5c3848..e5ba2478587a 100644
> --- a/arch/arm64/boot/dts/qcom/Makefile
> +++ b/arch/arm64/boot/dts/qcom/Makefile
> @@ -570,6 +570,8 @@ x1e80100-medion-sprchrgd-14-s1-el2-dtbs     := x1e80100-medion-sprchrgd-14-s1.dtb x1
>  dtb-$(CONFIG_ARCH_QCOM)        += x1e80100-medion-sprchrgd-14-s1.dtb x1e80100-medion-sprchrgd-14-s1-el2.dtb
>  x1e80100-microsoft-denali-oled-el2-dtbs        := x1e80100-microsoft-denali-oled.dtb x1-el2.dtbo
>  dtb-$(CONFIG_ARCH_QCOM)        += x1e80100-microsoft-denali-oled.dtb x1e80100-microsoft-denali-oled-el2.dtb
> +x1e80100-microsoft-denali-oled-5g-el2-dtbs     := x1e80100-microsoft-denali-oled-5g.dtb x1-el2.dtbo
> +dtb-$(CONFIG_ARCH_QCOM)        += x1e80100-microsoft-denali-oled-5g.dtb x1e80100-microsoft-denali-oled-5g-el2.dtb
>  x1e80100-microsoft-romulus13-el2-dtbs  := x1e80100-microsoft-romulus13.dtb x1-el2.dtbo
>  dtb-$(CONFIG_ARCH_QCOM)        += x1e80100-microsoft-romulus13.dtb x1e80100-microsoft-romulus13-el2.dtb
>  x1e80100-microsoft-romulus15-el2-dtbs  := x1e80100-microsoft-romulus15.dtb x1-el2.dtbo
> @@ -596,5 +598,7 @@ x1p42100-lenovo-thinkbook-16-el2-dtbs       := x1p42100-lenovo-thinkbook-16.dtb x1-el2
>  dtb-$(CONFIG_ARCH_QCOM)        += x1p42100-lenovo-thinkbook-16.dtb x1p42100-lenovo-thinkbook-16-el2.dtb
>  x1p64100-microsoft-denali-el2-dtbs     := x1p64100-microsoft-denali.dtb x1-el2.dtbo
>  dtb-$(CONFIG_ARCH_QCOM)        += x1p64100-microsoft-denali.dtb x1p64100-microsoft-denali-el2.dtb
> +x1p64100-microsoft-denali-5g-el2-dtbs  := x1p64100-microsoft-denali-5g.dtb x1-el2.dtbo
> +dtb-$(CONFIG_ARCH_QCOM)        += x1p64100-microsoft-denali-5g.dtb x1p64100-microsoft-denali-5g-el2.dtb
>  x1p42100-microsoft-sp12in-el2-dtbs     := x1p42100-microsoft-sp12in.dtb x1-el2.dtbo
>  dtb-$(CONFIG_ARCH_QCOM)        += x1p42100-microsoft-sp12in.dtb x1p42100-microsoft-sp12in-el2.dtb
> diff --git a/arch/arm64/boot/dts/qcom/x1-microsoft-denali.dtsi b/arch/arm64/boot/dts/qcom/x1-microsoft-denali.dtsi
> index cc7cbd46c0d7..a545ee86234d 100644
> --- a/arch/arm64/boot/dts/qcom/x1-microsoft-denali.dtsi
> +++ b/arch/arm64/boot/dts/qcom/x1-microsoft-denali.dtsi
> @@ -324,6 +324,29 @@ vreg_wcn_1p9: regulator-wcn-1p9 {
>                 vin-supply = <&vreg_wcn_3p3>;
>         };
>
> +       /*
> +        * Switched VPH rail for the SDX65 modem, only populated on 5G SKUs.
> +        * UEFI powers the modem up and leaves it on.
> +        * Leave its power-on line (PM8550VE GPIO 4) untouched.
> +        */
> +       vreg_wwan: regulator-wwan {
> +               compatible = "regulator-fixed";
> +
> +               regulator-name = "SDX_VPH_PWR";
> +               regulator-min-microvolt = <3300000>;
> +               regulator-max-microvolt = <3300000>;
> +
> +               gpio = <&tlmm 221 GPIO_ACTIVE_HIGH>;
> +               enable-active-high;
> +
> +               pinctrl-0 = <&wwan_sw_en>;
> +               pinctrl-names = "default";
> +
> +               regulator-boot-on;
> +
> +               status = "disabled";
> +       };
> +
>         sound {
>                 compatible = "qcom,x1e80100-sndcard";
>                 model = "X1E80100-Microsoft-Surface-Pro-11";
> @@ -1016,6 +1039,24 @@ wifi@0 {
>         };
>  };
>
> +/* SDX65 modem, only populated on 5G SKUs which enable pcie5 and its PHY */
> +&pcie5 {
> +       vddpe-3v3-supply = <&vreg_wwan>;
> +
> +       pinctrl-0 = <&pcie5_default>;
> +       pinctrl-names = "default";
> +};
> +
> +&pcie5_phy {
> +       vdda-phy-supply = <&vreg_l3i_0p8>;
> +       vdda-pll-supply = <&vreg_l3e_1p2>;
> +};
> +
> +&pcie5_port0 {
> +       reset-gpios = <&tlmm 149 GPIO_ACTIVE_LOW>;
> +       wake-gpios = <&tlmm 151 GPIO_ACTIVE_LOW>;
> +};
> +
>  &pcie6a {
>         vddpe-3v3-supply = <&vreg_nvme>;
>
> @@ -1258,6 +1299,29 @@ wake-n-pins {
>                 };
>         };
>
> +       pcie5_default: pcie5-default-state {
> +               perst-n-pins {
> +                       pins = "gpio149";
> +                       function = "gpio";
> +                       drive-strength = <2>;
> +                       bias-disable;
> +               };
> +
> +               clkreq-n-pins {
> +                       pins = "gpio150";
> +                       function = "pcie5_clk";
> +                       drive-strength = <2>;
> +                       bias-pull-up;
> +               };
> +
> +               wake-n-pins {
> +                       pins = "gpio151";
> +                       function = "gpio";
> +                       drive-strength = <2>;
> +                       bias-pull-up;
> +               };
> +       };
> +
>         pcie6a_default: pcie6a-default-state {
>                 perst-n-pins {
>                         pins = "gpio152";
> @@ -1309,6 +1373,13 @@ wcn_sw_en: wcn-sw-en-state {
>                 bias-disable;
>         };
>
> +       wwan_sw_en: wwan-sw-en-state {
> +               pins = "gpio221";
> +               function = "gpio";
> +               drive-strength = <4>;
> +               bias-disable;
> +       };
> +
>         cam_indicator_en: cam-indicator-en-state {
>                 pins = "gpio225";
>                 function = "gpio";
> diff --git a/arch/arm64/boot/dts/qcom/x1e80100-microsoft-denali-oled-5g.dts b/arch/arm64/boot/dts/qcom/x1e80100-microsoft-denali-oled-5g.dts
> new file mode 100644
> index 000000000000..93d6a346e063
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/x1e80100-microsoft-denali-oled-5g.dts
> @@ -0,0 +1,24 @@
> +// SPDX-License-Identifier: BSD-3-Clause
> +/*
> + * Copyright (c) 2026 Haipeng Lin <jimmie.lin@gmail.com>
> + */
> +
> +#include "x1e80100-microsoft-denali-oled.dts"
> +
> +/ {
> +       model = "Microsoft Surface Pro 11th Edition (OLED, 5G)";
> +       compatible = "microsoft,denali-oled-5g", "microsoft,denali-oled",
> +                    "microsoft,denali", "qcom,x1e80100";
> +};
> +
> +&pcie5 {
> +       status = "okay";
> +};
> +
> +&pcie5_phy {
> +       status = "okay";
> +};
> +
> +&vreg_wwan {
> +       status = "okay";
> +};
> diff --git a/arch/arm64/boot/dts/qcom/x1p64100-microsoft-denali-5g.dts b/arch/arm64/boot/dts/qcom/x1p64100-microsoft-denali-5g.dts
> new file mode 100644
> index 000000000000..d62c329f9c10
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/x1p64100-microsoft-denali-5g.dts
> @@ -0,0 +1,24 @@
> +// SPDX-License-Identifier: BSD-3-Clause
> +/*
> + * Copyright (c) 2026 Haipeng Lin <jimmie.lin@gmail.com>
> + */
> +
> +#include "x1p64100-microsoft-denali.dts"
> +
> +/ {
> +       model = "Microsoft Surface Pro 11th Edition (LCD, 5G)";
> +       compatible = "microsoft,denali-lcd-5g", "microsoft,denali-lcd",
> +                    "microsoft,denali", "qcom,x1p64100", "qcom,x1e80100";
> +};
> +
> +&pcie5 {
> +       status = "okay";
> +};
> +
> +&pcie5_phy {
> +       status = "okay";
> +};
> +
> +&vreg_wwan {
> +       status = "okay";
> +};
>
> --
> 2.56.1
>
>

Tested on a non-5G Surface Pro 11 (X1E80100, OLED) to check that moving the
modem bits into x1-microsoft-denali.dtsi doesn't affect Wi-Fi-only units:
vreg_wwan, pcie5 and pcie5_phy stay disabled, GPIOs 149-151 and 221 are left
unclaimed, and Wi-Fi (pcie4) and NVMe (pcie6a) come up as before, with no new
warnings in the boot log.

Tested-by: Dale Whinham <daleyo@gmail.com> # Surface Pro 11 OLED (non-5G)

Best regards,
Dale
