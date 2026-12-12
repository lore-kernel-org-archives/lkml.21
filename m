Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.125.188.122
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797085752;
	b=mSTMrtEphtxSrZZVCf+UEt/SnhaDap5ePpQawop6Ibqi8NxXziYpZuSGYb0zD5aJk+YS
	 63ZQFaoc485X/PgOj0tCe0kkd9lZ7qeYMOOABAdF/RObLd44V9BGBvj6TRQB32hAxHFbG
	 XgyjsBX/5HPwJIYZ+Z0F/F3sMycbQ/nByat8Tiu2l+7vdDGibFq0SsSyhJ4nxol6IYmnu
	 sVQ4CgOGSyLXs4tOThS3Ot7HEp0nLg7MiIKEzI+/TV4bfOlNoqOiJHZDDQnqcIc1lC5KU
	 ReAmOaiYwTqT1jOmDv/+k8yYW4ENdxCjgMI484Ji0lpBwMu9oS9LpCwgzAhl3AQLhPw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797085752;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=GsNdGDz85wcRs4zpunEKekxe7eTVyVM5b9kB8fmbzaQ=;
	b=aAOFS6tu47EjBKfKAF4bcuuhmMYYWVHLRBT0jizYsasr7C7aSqMtMBOzP0OBrUU1Oh5v
	 NR7eZ97pMph7BIZ7XD85qzeLJWYxRj7E+O5PjOLWtIC+wSolK/pfEANLHR7OzyEQWL3dk
	 Y9p7v3tZW6D7pzIYH3Mtpkj7D7k+/mEu5QLRbMjwQe50D1nZkc+MSQfqRIX0zTUWy49MA
	 HgmSPUM0vFZck5pk3ztc/XhvA68TEMRfAPdmaXBaTYOcnz95arJzMY8SKy/cebUySPs23
	 SvZf0p+S4JbjujWypwTFHTHLUCxiMNH8KQnR41Sm0jHRDDHGlSBEL0d89qYG9PZ3oVQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=VcuWnM8a;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.125.188.122
Received: from smtp-relay-internal-0.canonical.com (smtp-relay-internal-0.canonical.com [185.125.188.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 408A3606A32D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 14:29:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 408A3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=VcuWnM8a
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com [209.85.218.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 6EFDF3F5E4
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 14:29:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1797085748;
	bh=GsNdGDz85wcRs4zpunEKekxe7eTVyVM5b9kB8fmbzaQ=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type;
	b=VcuWnM8aSfvZZYwSy6GjTrnKYMqdBGDTkrE5nO71szDtow1N5jIKkyFs1isgaSRFC
	 laV26Bv2nYA0VgOgcH1u4/C0gHBoe/5DZbZ4gIQ8Oqtip5wDk+wR3hqqDaNZUTinJE
	 c8jzpP3TFhcFYRVbWmyjemYAFeFKtYBpGtQ3Fw2sdjQPxMmZhLU0Tskdplw6l16H5w
	 JDQHvjyZYzIxPGcleyYVDpNXcFm6sgOQDOo9oTVqyrzBMkWpks1PGOiNh7L1pXXLXZ
	 7D8y7f+R9xkMD3Ed3eEQmDHOt2HsJ38jlFdh2okLc1zMM+wANKNAHB6KULIZvUGAzz
	 /+kfVdEKGCZUrJ0Dbzp3cgX1bUKG0VmADILq3njvZgsby56W8jkmJn2ZXpbbAr1tWx
	 pbaQNiROYqL4bXS6eDTf2pYOwfvysFBM00BjGjpQqLjdzBgTSOtSD2ZzL9Hilc5xLs
	 gkQzaEEssVix4cAyj+Gt9mOcxTJivzwaiOQ0LUGAMlDMo/gUn9Imya69wYu2xRhuiF
	 WjeJgce0EQiACgtNpZJr8oaBtwjwB8hnJxmFGhO4GLMT6LzpN8/ehiAc6+NRnykokc
	 GC+BWMzc0w2UlT+tB9mzRvgUSXjXjZf+MUF1vw5Wrk8Ss3Xya34USW4iGVrNNJCAhw
	 kghTE3dJGw3pZASv3+WNY8LY=
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c525f9b4ccbso153049866b.2
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 06:29:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797085748; cv=none;
        d=google.com; s=arc-20260327;
        b=L97RiNRFNak6VzBSRoPZdWXzsIk/SZ1UUbeObEDQLU4s4T9gj1VtQVC7uM5XvsqS5T
         EZ8oDJczra3k443+1FWno0uiqNlTLpTue3dNsjLWT7zla6JnjeU4lQ9H2KhFs6oEkZvG
         Kcyxrn3j57yMiPK9/AX3VzsjFTczYsZllCNy8adNwUEnTUAfaETIgZDu7N2MteGn30sa
         PSM9Dmsr9wKsWP072pkQrCN6F2YLuHWTSbvD2rsV6ENr9j/6Bj+F7ICNTekC2FBLqg8E
         T/AAw1HiXFYlLvJOhKblD0r5SawUyTcEy3wVpGegfOFoWPA1xEMIt4mWZpyxeN46hcAt
         +GIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=GsNdGDz85wcRs4zpunEKekxe7eTVyVM5b9kB8fmbzaQ=;
        fh=crc3HkIZz2M9l3F4aYOHdHLuTOcVcoGNNBLnDFG+GQg=;
        b=XYzZQGKhTEQjvDVSz9goDItJgYRhks/9aKO9dUAnEoBiziwDt2C5TEIgN5ro+FC0Wu
         XyJf5Tyyitg/XUg/1Vz+Dw0CkPliCojkmsU4K2CmcjhoDSI91moKzKHQ+Q1jxu1dxSya
         vYcU2CVq+1yXoOjFsernN4/1VrUw7QxYUUyN+CIwuHrCgh5bWPvUvHb4CpsjSBmRkxQZ
         0RtJGEaDXSgKsClTSkuzztkIm+XJspqhdYcy4Uz1fxJdvPMv+rJBPUr0FkW44s0n2F7T
         Jh0oSCT5ZnlIzAQPeTDBGC0jorUnCTAL/19fgdahfGrqvt3EZBVTcLOQByiYDtst4JHx
         TcNA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797085748; x=1797690548;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GsNdGDz85wcRs4zpunEKekxe7eTVyVM5b9kB8fmbzaQ=;
        b=fvThOb7/dpkVTE7xiFSlZUZMqfdOTvK+edMdti8gQaeshHmMll0izPPCJCyWbW+AEI
         FHr3nRj59sdQaTAX+bQMOLy35hsVKHMTYGgEXESx1K9RAmZLiamtyA1pEnRAljIBQGkQ
         vmC+uF/YTEHiwNi+VFgcv9WQkuboKMTlCWyna5R+JrWIZbIA0Hkg+4Xh0HuodspqEWYO
         cwHpBhCgo1jFWo0Jn/RcdbKVhE78dBIGzPjT1Ls68zzW21P5Ist/XM6PiKK959NejDEB
         1P5b/r6QkCM0ES7BrZ6gwvEywBk1DqWRuA0O9tIXzuoPqo/0uPG2iSiZ8KZtBbyNsLZC
         pvsg==
X-Forwarded-Encrypted: i=1; AL+hErHBNsm3EJLJOagOUOrNN2b2XscU8JGmXpk9NfTcGyrRINFQrsIpcEgKLLxHavYd/H45qmWRAEvqyeX6+pI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9IFVoEjWvBR0cle3SJiG3m3W3zcDUZYCwsRf/87mFZs1CvO1sn
	Xx6UusluJTh3pU4okyhNLGnm8gkwuNRfDtLrQQ2bp3DNfx+Qan9oXQhaFmgvRAUXjnxxcPXLIdq
	9m5TJh3681FI3jCpGho1Jr1QnsSHV4Gt7eCxgHAGA3nwkMdaHM11VKcnr7isvPSk/kKd1r4pfiC
	/UtBtQCE70v3ZFOHmEcXck6JeWr2Ol8eiJYuZCK6LPK+/se9C5sCCCQBat
X-Gm-Gg: AZFdTZeSDxirtQ7pnj0nVkJ3aX51gC7NpHDfD9fxOaAfv+1IYMz2Drbqc7/Y5C+EPaU
	4Qpt8Zetnx1zDuXThPqizEWjZZfOlm9xOWlM7XLz9Ebmn+4thXW+ghgyFuh4a/8CPfaRbckWYlr
	GIa64ZGioNZLnjcOahDqMyKyzAMTRDVXwZfC6PRFI17qpcfce11gE418Bg
X-Received: by 2002:a17:907:da2:b0:c54:e214:d303 with SMTP id a640c23a62f3a-c55edb2b297mr130764966b.31.1797085747733;
        Sat, 12 Dec 2026 06:29:07 -0800 (PST)
X-Received: by 2002:a17:907:da2:b0:c54:e214:d303 with SMTP id
 a640c23a62f3a-c55edb2b297mr130764066b.31.1797085747281; Sat, 12 Dec 2026
 06:29:07 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130-hp-elitebook-split-v1-0-6b44d2dde1a8@canonical.com>
 <20261130-hp-elitebook-split-v1-1-6b44d2dde1a8@canonical.com> <axwsSXVMtXMSd2zy@zenbook>
In-Reply-To: <axwsSXVMtXMSd2zy@zenbook>
From: Tobias Heider <tobias.heider@canonical.com>
Date: Sat, 12 Dec 2026 15:28:54 +0100
X-Gm-Features: Aa3M54p_3eYdVBTEQqB0qi7l1OOKAlwBmBBf8iQOPegGM_CefVXFmvpgQ9cG7sw
Message-ID: <CAARv3RTGBAZVmMLDVpTTt79MZaTBPP9LKy=hrU0A0X8ZFuH5JA@mail.gmail.com>
Subject: Re: [PATCH 1/5] arm64: dts: qcom: Split HP EliteBook X G2q into a
 common dtsi
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 6:02=E2=80=AFPM Bjorn Andersson <andersson@kernel.o=
rg> wrote:
>
> On Mon, Nov 30, 2026 at 07:19:10PM +0100, Tobias Heider wrote:
> > The HP EliteBook X G2q 14 AI will also be available with the Kalambo
> > (X2P42100) SoC, which shares the same board design.  Move all
> > SoC-independent description into a new x2-hp-elitebook-x-g2q.dtsi,
> > leaving only the SoC include, model and compatible string in the board
> > file.  Label the panel node so the per-variant files can override it.
> >
> > No functional change.
> >
> > Signed-off-by: Tobias Heider <tobias.heider@canonical.com>
> > ---
> >  .../boot/dts/qcom/glymur-hp-elitebook-x-g2q.dts    | 732 +------------=
-------
> >  .../arm64/boot/dts/qcom/x2-hp-elitebook-x-g2q.dtsi | 737 +++++++++++++=
++++++++
>
> What would you say about us naming this glymur-hp-elitebook-x-g2q.dtsi,
> to avoid introducing the x2- prefix?
>
> Regards,
> Bjorn

Sure that would be fine with me as well.
I went for x2 since that seems to be technically a little more correct
(all of them are X2, not all of them are actually
Glymur as I understand). But I suppose a lot of the shared
infrastructure is already in glymur-* files.

>
> >  2 files changed, 738 insertions(+), 731 deletions(-)
> >
> > diff --git a/arch/arm64/boot/dts/qcom/glymur-hp-elitebook-x-g2q.dts b/a=
rch/arm64/boot/dts/qcom/glymur-hp-elitebook-x-g2q.dts
> > index 1fe26850f490c..5a55b64e70948 100644
> > --- a/arch/arm64/boot/dts/qcom/glymur-hp-elitebook-x-g2q.dts
> > +++ b/arch/arm64/boot/dts/qcom/glymur-hp-elitebook-x-g2q.dts
> > @@ -5,739 +5,9 @@
> >  /dts-v1/;
> >
> >  #include "glymur-cob.dtsi"
> > -
> > -#include <dt-bindings/gpio/gpio.h>
> > -#include <dt-bindings/input/gpio-keys.h>
> > -#include <dt-bindings/input/input.h>
> > -#include <dt-bindings/interrupt-controller/irq.h>
> > -#include <dt-bindings/regulator/qcom,rpmh-regulator.h>
> > -#include <dt-bindings/sound/qcom,q6dsp-lpass-ports.h>
> > +#include "x2-hp-elitebook-x-g2q.dtsi"
> >
> >  / {
> >       model =3D "HP EliteBook X G2q 14 AI";
> >       compatible =3D "hp,elitebook-x-g2q", "qcom,glymur";
> > -
> > -     aliases {
> > -             i2c0 =3D &i2c0;
> > -             i2c8 =3D &i2c8;
> > -
> > -             serial0 =3D &uart21;
> > -             serial1 =3D &uart14;
> > -     };
> > -
> > -     clocks {
> > -             xo_board: xo-board {
> > -                     compatible =3D "fixed-clock";
> > -                     clock-frequency =3D <38400000>;
> > -                     #clock-cells =3D <0>;
> > -             };
> > -
> > -             sleep_clk: sleep-clk {
> > -                     compatible =3D "fixed-clock";
> > -                     clock-frequency =3D <32000>;
> > -                     #clock-cells =3D <0>;
> > -             };
> > -     };
> > -
> > -     gpio-keys {
> > -             compatible =3D "gpio-keys";
> > -
> > -             pinctrl-0 =3D <&lid_default>;
> > -             pinctrl-names =3D "default";
> > -
> > -             switch-lid {
> > -                     label =3D "lid";
> > -                     gpios =3D <&tlmm 92 GPIO_ACTIVE_LOW>;
> > -                     linux,input-type =3D <EV_SW>;
> > -                     linux,code =3D <SW_LID>;
> > -                     wakeup-source;
> > -                     wakeup-event-action =3D <EV_ACT_DEASSERTED>;
> > -             };
> > -     };
> > -
> > -     pmic-glink {
> > -             compatible =3D "qcom,glymur-pmic-glink",
> > -                          "qcom,pmic-glink";
> > -             #address-cells =3D <1>;
> > -             #size-cells =3D <0>;
> > -
> > -             /* Left side port */
> > -             connector@0 {
> > -                     compatible =3D "usb-c-connector";
> > -                     reg =3D <0>;
> > -                     power-role =3D "dual";
> > -                     data-role =3D "dual";
> > -
> > -                     ports {
> > -                             #address-cells =3D <1>;
> > -                             #size-cells =3D <0>;
> > -
> > -                             port@0 {
> > -                                     reg =3D <0>;
> > -
> > -                                     pmic_glink_hs_in: endpoint {
> > -                                             remote-endpoint =3D <&usb=
_0_dwc3_hs>;
> > -                                     };
> > -                             };
> > -
> > -                             port@1 {
> > -                                     reg =3D <1>;
> > -
> > -                                     pmic_glink_ss_in: endpoint {
> > -                                             remote-endpoint =3D <&usb=
_0_qmpphy_out>;
> > -                                     };
> > -                             };
> > -                     };
> > -             };
> > -
> > -             /* Right side port */
> > -             connector@1 {
> > -                     compatible =3D "usb-c-connector";
> > -                     reg =3D <1>;
> > -                     power-role =3D "dual";
> > -                     data-role =3D "dual";
> > -
> > -                     ports {
> > -                             #address-cells =3D <1>;
> > -                             #size-cells =3D <0>;
> > -
> > -                             port@0 {
> > -                                     reg =3D <0>;
> > -
> > -                                     pmic_glink_hs_in1: endpoint {
> > -                                             remote-endpoint =3D <&usb=
_1_dwc3_hs>;
> > -                                     };
> > -                             };
> > -
> > -                             port@1 {
> > -                                     reg =3D <1>;
> > -
> > -                                     pmic_glink_ss_in1: endpoint {
> > -                                             remote-endpoint =3D <&usb=
_1_qmpphy_out>;
> > -                                     };
> > -                             };
> > -                     };
> > -             };
> > -     };
> > -
> > -     vreg_edp_3p3: regulator-edp-3p3 {
> > -             compatible =3D "regulator-fixed";
> > -
> > -             regulator-name =3D "VREG_EDP_3P3";
> > -             regulator-min-microvolt =3D <3300000>;
> > -             regulator-max-microvolt =3D <3300000>;
> > -
> > -             gpio =3D <&tlmm 70 GPIO_ACTIVE_HIGH>;
> > -             enable-active-high;
> > -
> > -             pinctrl-0 =3D <&edp_reg_en>;
> > -             pinctrl-names =3D "default";
> > -
> > -             regulator-boot-on;
> > -     };
> > -
> > -     vreg_nvme: regulator-nvme {
> > -             compatible =3D "regulator-fixed";
> > -
> > -             regulator-name =3D "VREG_NVME_3P3";
> > -             regulator-min-microvolt =3D <3300000>;
> > -             regulator-max-microvolt =3D <3300000>;
> > -
> > -             gpio =3D <&pmh0101_gpios 14 GPIO_ACTIVE_HIGH>;
> > -             enable-active-high;
> > -
> > -             pinctrl-0 =3D <&nvme_reg_en>;
> > -             pinctrl-names =3D "default";
> > -
> > -             regulator-boot-on;
> > -     };
> > -
> > -     vreg_wcn_0p95: regulator-wcn-0p95 {
> > -             compatible =3D "regulator-fixed";
> > -
> > -             regulator-name =3D "VREG_WCN_0P95";
> > -             regulator-min-microvolt =3D <950000>;
> > -             regulator-max-microvolt =3D <950000>;
> > -
> > -             vin-supply =3D <&vreg_wcn_3p3>;
> > -     };
> > -
> > -     vreg_wcn_3p3: regulator-wcn-3p3 {
> > -             compatible =3D "regulator-fixed";
> > -
> > -             regulator-name =3D "VREG_WCN_3P3";
> > -             regulator-min-microvolt =3D <3300000>;
> > -             regulator-max-microvolt =3D <3300000>;
> > -
> > -             gpio =3D <&tlmm 94 GPIO_ACTIVE_HIGH>;
> > -             enable-active-high;
> > -
> > -             pinctrl-0 =3D <&wcn_sw_en>;
> > -             pinctrl-names =3D "default";
> > -
> > -             regulator-boot-on;
> > -     };
> > -
> > -     sound {
> > -             compatible =3D "qcom,glymur-sndcard";
> > -             model =3D "GLYMUR-HP-EliteBook-X-G2q";
> > -
> > -             audio-routing =3D "WooferLeft IN", "WSA WSA_SPK1 OUT",
> > -                             "TweeterLeft IN", "WSA WSA_SPK2 OUT",
> > -                             "WooferRight IN", "WSA2 WSA_SPK1 OUT",
> > -                             "TweeterRight IN", "WSA2 WSA_SPK2 OUT",
> > -                             "VA DMIC0", "vdd-micb",
> > -                             "VA DMIC1", "vdd-micb";
> > -
> > -             va-dai-link {
> > -                     link-name =3D "VA Capture";
> > -
> > -                     codec {
> > -                             sound-dai =3D <&lpass_vamacro 0>;
> > -                     };
> > -
> > -                     cpu {
> > -                             sound-dai =3D <&q6apmbedai VA_CODEC_DMA_T=
X_0>;
> > -                     };
> > -
> > -                     platform {
> > -                             sound-dai =3D <&q6apm>;
> > -                     };
> > -             };
> > -
> > -             wsa-dai-link {
> > -                     link-name =3D "WSA Playback";
> > -
> > -                     codec {
> > -                             sound-dai =3D <&left_woofer>, <&left_twee=
ter>,
> > -                                         <&swr0 0>, <&lpass_wsamacro 0=
>,
> > -                                         <&right_woofer>, <&right_twee=
ter>,
> > -                                         <&swr3 0>, <&lpass_wsa2macro =
0>;
> > -                     };
> > -
> > -                     cpu {
> > -                             sound-dai =3D <&q6apmbedai WSA_CODEC_DMA_=
RX_0>;
> > -                     };
> > -
> > -                     platform {
> > -                             sound-dai =3D <&q6apm>;
> > -                     };
> > -             };
> > -     };
> > -
> > -     wcn7850-pmu {
> > -             compatible =3D "qcom,wcn7850-pmu";
> > -
> > -             vdd-supply =3D <&vreg_wcn_0p95>;
> > -             vddio-supply =3D <&vreg_l15b0>;
> > -             vddaon-supply =3D <&vreg_l15b0>;
> > -             vdddig-supply =3D <&vreg_l15b0>;
> > -             vddrfa1p2-supply =3D <&vreg_l15b0>;
> > -             vddrfa1p8-supply =3D <&vreg_l15b0>;
> > -
> > -             wlan-enable-gpios =3D <&tlmm 117 GPIO_ACTIVE_HIGH>;
> > -             bt-enable-gpios =3D <&tlmm 116 GPIO_ACTIVE_HIGH>;
> > -
> > -             pinctrl-0 =3D <&wcn_wlan_bt_en>;
> > -             pinctrl-names =3D "default";
> > -
> > -             regulators {
> > -                     vreg_pmu_rfa_cmn: ldo0 {
> > -                             regulator-name =3D "vreg_pmu_rfa_cmn";
> > -                     };
> > -
> > -                     vreg_pmu_aon_0p59: ldo1 {
> > -                             regulator-name =3D "vreg_pmu_aon_0p59";
> > -                     };
> > -
> > -                     vreg_pmu_wlcx_0p8: ldo2 {
> > -                             regulator-name =3D "vreg_pmu_wlcx_0p8";
> > -                     };
> > -
> > -                     vreg_pmu_wlmx_0p85: ldo3 {
> > -                             regulator-name =3D "vreg_pmu_wlmx_0p85";
> > -                     };
> > -
> > -                     vreg_pmu_btcmx_0p85: ldo4 {
> > -                             regulator-name =3D "vreg_pmu_btcmx_0p85";
> > -                     };
> > -
> > -                     vreg_pmu_rfa_0p8: ldo5 {
> > -                             regulator-name =3D "vreg_pmu_rfa_0p8";
> > -                     };
> > -
> > -                     vreg_pmu_rfa_1p2: ldo6 {
> > -                             regulator-name =3D "vreg_pmu_rfa_1p2";
> > -                     };
> > -
> > -                     vreg_pmu_rfa_1p8: ldo7 {
> > -                             regulator-name =3D "vreg_pmu_rfa_1p8";
> > -                     };
> > -
> > -                     vreg_pmu_pcie_0p9: ldo8 {
> > -                             regulator-name =3D "vreg_pmu_pcie_0p9";
> > -                     };
> > -
> > -                     vreg_pmu_pcie_1p8: ldo9 {
> > -                             regulator-name =3D "vreg_pmu_pcie_1p8";
> > -                     };
> > -             };
> > -     };
> > -};
> > -
> > -&gmu {
> > -     status =3D "okay";
> > -};
> > -
> > -&gpu {
> > -     status =3D "okay";
> > -};
> > -
> > -&i2c0 {
> > -     clock-frequency =3D <400000>;
> > -
> > -     status =3D "okay";
> > -
> > -     touchpad@2c {
> > -             compatible =3D "hid-over-i2c";
> > -             reg =3D <0x2c>;
> > -
> > -             hid-descr-addr =3D <0x20>;
> > -             interrupts-extended =3D <&tlmm 3 IRQ_TYPE_LEVEL_LOW>;
> > -
> > -             pinctrl-0 =3D <&tpad_default>;
> > -             pinctrl-names =3D "default";
> > -
> > -             wakeup-source;
> > -     };
> > -
> > -     keyboard@3a {
> > -             compatible =3D "hid-over-i2c";
> > -             reg =3D <0x3a>;
> > -
> > -             hid-descr-addr =3D <0x1>;
> > -             interrupts-extended =3D <&tlmm 67 IRQ_TYPE_LEVEL_LOW>;
> > -
> > -             pinctrl-0 =3D <&kybd_default>;
> > -             pinctrl-names =3D "default";
> > -
> > -             wakeup-source;
> > -     };
> > -};
> > -
> > -&i2c8 {
> > -     clock-frequency =3D <400000>;
> > -
> > -     status =3D "okay";
> > -
> > -     touchscreen@10 {
> > -             compatible =3D "hid-over-i2c";
> > -             reg =3D <0x10>;
> > -
> > -             hid-descr-addr =3D <0x1>;
> > -             interrupts-extended =3D <&tlmm 51 IRQ_TYPE_LEVEL_LOW>;
> > -
> > -             post-power-on-delay-ms =3D <200>;
> > -
> > -             pinctrl-0 =3D <&ts0_default>;
> > -             pinctrl-names =3D "default";
> > -     };
> > -};
> > -
> > -&lpass_vamacro {
> > -     pinctrl-0 =3D <&dmic01_default>;
> > -     pinctrl-names =3D "default";
> > -
> > -     qcom,dmic-sample-rate =3D <4800000>;
> > -};
> > -
> > -&mdss {
> > -     status =3D "okay";
> > -};
> > -
> > -&mdss_dp0 {
> > -     status =3D "okay";
> > -};
> > -
> > -&mdss_dp0_out {
> > -     link-frequencies =3D /bits/ 64 <1620000000 2700000000 5400000000 =
8100000000>;
> > -};
> > -
> > -&mdss_dp1 {
> > -     status =3D "okay";
> > -};
> > -
> > -&mdss_dp1_out {
> > -     link-frequencies =3D /bits/ 64 <1620000000 2700000000 5400000000 =
8100000000>;
> > -};
> > -
> > -&mdss_dp3 {
> > -     /delete-property/ #sound-dai-cells;
> > -
> > -     status =3D "okay";
> > -
> > -     aux-bus {
> > -             panel {
> > -                     compatible =3D "samsung,atna33xc20";
> > -                     enable-gpios =3D <&tlmm 18 GPIO_ACTIVE_HIGH>;
> > -                     power-supply =3D <&vreg_edp_3p3>;
> > -
> > -                     pinctrl-0 =3D <&edp_bl_en>;
> > -                     pinctrl-names =3D "default";
> > -
> > -                     port {
> > -                             edp_panel_in: endpoint {
> > -                                     remote-endpoint =3D <&mdss_dp3_ou=
t>;
> > -                             };
> > -                     };
> > -             };
> > -     };
> > -};
> > -
> > -&mdss_dp3_out {
> > -     data-lanes =3D <0 1 2 3>;
> > -     link-frequencies =3D /bits/ 64 <1620000000 2700000000 5400000000 =
8100000000>;
> > -
> > -     remote-endpoint =3D <&edp_panel_in>;
> > -};
> > -
> > -&mdss_dp3_phy {
> > -     status =3D "okay";
> > -};
> > -
> > -&pcie4 {
> > -     pinctrl-0 =3D <&pcie4_default>;
> > -     pinctrl-names =3D "default";
> > -
> > -     status =3D "okay";
> > -};
> > -
> > -&pcie4_phy {
> > -     status =3D "okay";
> > -};
> > -
> > -&pcie4_port0 {
> > -     reset-gpios =3D <&tlmm 146 GPIO_ACTIVE_LOW>;
> > -     wake-gpios =3D <&tlmm 148 GPIO_ACTIVE_LOW>;
> > -
> > -     wifi@0 {
> > -             compatible =3D "pci17cb,1107";
> > -             reg =3D <0x10000 0x0 0x0 0x0 0x0>;
> > -
> > -             vddaon-supply =3D <&vreg_pmu_aon_0p59>;
> > -             vddwlcx-supply =3D <&vreg_pmu_wlcx_0p8>;
> > -             vddwlmx-supply =3D <&vreg_pmu_wlmx_0p85>;
> > -             vddrfacmn-supply =3D <&vreg_pmu_rfa_cmn>;
> > -             vddrfa0p8-supply =3D <&vreg_pmu_rfa_0p8>;
> > -             vddrfa1p2-supply =3D <&vreg_pmu_rfa_1p2>;
> > -             vddrfa1p8-supply =3D <&vreg_pmu_rfa_1p8>;
> > -             vddpcie0p9-supply =3D <&vreg_pmu_pcie_0p9>;
> > -             vddpcie1p8-supply =3D <&vreg_pmu_pcie_1p8>;
> > -     };
> > -};
> > -
> > -&pcie5 {
> > -     vddpe-3v3-supply =3D <&vreg_nvme>;
> > -
> > -     pinctrl-0 =3D <&pcie5_default>;
> > -     pinctrl-names =3D "default";
> > -
> > -     status =3D "okay";
> > -};
> > -
> > -&pcie5_phy {
> > -     status =3D "okay";
> > -};
> > -
> > -&pcie5_port0 {
> > -     reset-gpios =3D <&tlmm 152 GPIO_ACTIVE_LOW>;
> > -     wake-gpios =3D <&tlmm 154 GPIO_ACTIVE_LOW>;
> > -
> > -     status =3D "okay";
> > -};
> > -
> > -&pmh0101_gpios {
> > -     nvme_reg_en: nvme-reg-en-state {
> > -             pins =3D "gpio14";
> > -             function =3D "normal";
> > -             bias-disable;
> > -     };
> > -};
> > -
> > -&pmk8850_rtc {
> > -     qcom,no-alarm;
> > -     qcom,uefi-rtc-info;
> > -};
> > -
> > -&remoteproc_adsp {
> > -     firmware-name =3D "qcom/glymur/hp/elitebook-x-g2q/qcadsp8480.mbn"=
,
> > -                     "qcom/glymur/hp/elitebook-x-g2q/adsp_dtbs.elf";
> > -
> > -     status =3D "okay";
> > -};
> > -
> > -&remoteproc_cdsp {
> > -     firmware-name =3D "qcom/glymur/hp/elitebook-x-g2q/qccdsp8480.mbn"=
,
> > -                     "qcom/glymur/hp/elitebook-x-g2q/cdsp_dtbs.elf";
> > -
> > -     status =3D "okay";
> > -};
> > -
> > -&remoteproc_soccp {
> > -     firmware-name =3D "qcom/glymur/hp/elitebook-x-g2q/soccp.mbn",
> > -                     "qcom/glymur/hp/elitebook-x-g2q/soccp_dtb.mbn";
> > -};
> > -
> > -&swr0 {
> > -     status =3D "okay";
> > -
> > -     /* WSA8845, left woofer */
> > -     left_woofer: speaker@0,0 {
> > -             compatible =3D "sdw20217020400";
> > -             reg =3D <0 0>;
> > -             reset-gpios =3D <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
> > -             #sound-dai-cells =3D <0>;
> > -             sound-name-prefix =3D "WooferLeft";
> > -             vdd-1p8-supply =3D <&vreg_l15b0>;
> > -             vdd-io-supply =3D <&vreg_l18b0>;
> > -             qcom,port-mapping =3D <1 2 3 7 12 14>;
> > -     };
> > -
> > -     /* WSA8845, left tweeter */
> > -     left_tweeter: speaker@0,1 {
> > -             compatible =3D "sdw20217020400";
> > -             reg =3D <0 1>;
> > -             reset-gpios =3D <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
> > -             #sound-dai-cells =3D <0>;
> > -             sound-name-prefix =3D "TweeterLeft";
> > -             vdd-1p8-supply =3D <&vreg_l15b0>;
> > -             vdd-io-supply =3D <&vreg_l18b0>;
> > -             qcom,port-mapping =3D <4 5 6 7 13 15>;
> > -     };
> > -};
> > -
> > -&swr3 {
> > -     status =3D "okay";
> > -
> > -     /* WSA8845, right woofer */
> > -     right_woofer: speaker@0,0 {
> > -             compatible =3D "sdw20217020400";
> > -             reg =3D <0 0>;
> > -             reset-gpios =3D <&lpass_tlmm 13 GPIO_ACTIVE_LOW>;
> > -             #sound-dai-cells =3D <0>;
> > -             sound-name-prefix =3D "WooferRight";
> > -             vdd-1p8-supply =3D <&vreg_l15b0>;
> > -             vdd-io-supply =3D <&vreg_l18b0>;
> > -             qcom,port-mapping =3D <1 2 3 7 12 14>;
> > -     };
> > -
> > -     /* WSA8845, right tweeter */
> > -     right_tweeter: speaker@0,1 {
> > -             compatible =3D "sdw20217020400";
> > -             reg =3D <0 1>;
> > -             reset-gpios =3D <&lpass_tlmm 13 GPIO_ACTIVE_LOW>;
> > -             #sound-dai-cells =3D <0>;
> > -             sound-name-prefix =3D "TweeterRight";
> > -             vdd-1p8-supply =3D <&vreg_l15b0>;
> > -             vdd-io-supply =3D <&vreg_l18b0>;
> > -             qcom,port-mapping =3D <4 5 6 7 13 15>;
> > -     };
> > -};
> > -
> > -&tlmm {
> > -     gpio-reserved-ranges =3D <4 4>, /* EC TZ Secure I3C */
> > -                            <10 2>, /* OOB UART */
> > -                            <44 4>, /* Security SPI (TPM) */
> > -                            <65 1>; /* EC reset */
> > -
> > -     tpad_default: tpad-default-state {
> > -             pins =3D "gpio3";
> > -             function =3D "gpio";
> > -             bias-disable;
> > -     };
> > -
> > -     edp_bl_en: edp-bl-en-state {
> > -             pins =3D "gpio18";
> > -             function =3D "gpio";
> > -             drive-strength =3D <16>;
> > -             bias-disable;
> > -     };
> > -
> > -     ts0_default: ts0-default-state {
> > -             pins =3D "gpio51";
> > -             function =3D "gpio";
> > -             bias-disable;
> > -     };
> > -
> > -     kybd_default: kybd-default-state {
> > -             pins =3D "gpio67";
> > -             function =3D "gpio";
> > -             bias-disable;
> > -     };
> > -
> > -     edp_reg_en: edp-reg-en-state {
> > -             pins =3D "gpio70";
> > -             function =3D "gpio";
> > -             drive-strength =3D <16>;
> > -             bias-disable;
> > -     };
> > -
> > -     lid_default: lid-default-state {
> > -             pins =3D "gpio92";
> > -             function =3D "gpio";
> > -             bias-disable;
> > -     };
> > -
> > -     wcn_sw_en: wcn-sw-en-state {
> > -             pins =3D "gpio94";
> > -             function =3D "gpio";
> > -             drive-strength =3D <2>;
> > -             bias-disable;
> > -     };
> > -
> > -     wcn_wlan_bt_en: wcn-wlan-bt-en-state {
> > -             pins =3D "gpio116", "gpio117";
> > -             function =3D "gpio";
> > -             drive-strength =3D <2>;
> > -             bias-disable;
> > -     };
> > -
> > -     pcie4_default: pcie4-default-state {
> > -             clkreq-n-pins {
> > -                     pins =3D "gpio147";
> > -                     function =3D "pcie4_clk_req_n";
> > -                     drive-strength =3D <2>;
> > -                     bias-pull-up;
> > -             };
> > -
> > -             perst-n-pins {
> > -                     pins =3D "gpio146";
> > -                     function =3D "gpio";
> > -                     drive-strength =3D <2>;
> > -                     bias-disable;
> > -             };
> > -
> > -             wake-n-pins {
> > -                     pins =3D "gpio148";
> > -                     function =3D "gpio";
> > -                     drive-strength =3D <2>;
> > -                     bias-pull-up;
> > -             };
> > -     };
> > -
> > -     pcie5_default: pcie5-default-state {
> > -             clkreq-n-pins {
> > -                     pins =3D "gpio153";
> > -                     function =3D "pcie5_clk_req_n";
> > -                     drive-strength =3D <2>;
> > -                     bias-pull-up;
> > -             };
> > -
> > -             perst-n-pins {
> > -                     pins =3D "gpio152";
> > -                     function =3D "gpio";
> > -                     drive-strength =3D <2>;
> > -                     bias-disable;
> > -             };
> > -
> > -             wake-n-pins {
> > -                     pins =3D "gpio154";
> > -                     function =3D "gpio";
> > -                     drive-strength =3D <2>;
> > -                     bias-pull-up;
> > -             };
> > -     };
> > -};
> > -
> > -&uart14 {
> > -     status =3D "okay";
> > -
> > -     bluetooth {
> > -             compatible =3D "qcom,wcn7850-bt";
> > -             max-speed =3D <3200000>;
> > -
> > -             vddaon-supply =3D <&vreg_pmu_aon_0p59>;
> > -             vddwlcx-supply =3D <&vreg_pmu_wlcx_0p8>;
> > -             vddwlmx-supply =3D <&vreg_pmu_wlmx_0p85>;
> > -             vddrfacmn-supply =3D <&vreg_pmu_rfa_cmn>;
> > -             vddrfa0p8-supply =3D <&vreg_pmu_rfa_0p8>;
> > -             vddrfa1p2-supply =3D <&vreg_pmu_rfa_1p2>;
> > -             vddrfa1p8-supply =3D <&vreg_pmu_rfa_1p8>;
> > -     };
> > -};
> > -
> > -&usb_0 {
> > -     status =3D "okay";
> > -};
> > -
> > -&usb_0_dwc3_hs {
> > -     remote-endpoint =3D <&pmic_glink_hs_in>;
> > -};
> > -
> > -&usb_0_hsphy {
> > -     phys =3D <&smb2370_j_e2_eusb2_repeater>;
> > -
> > -     status =3D "okay";
> > -};
> > -
> > -&usb_0_qmpphy {
> > -     status =3D "okay";
> > -};
> > -
> > -&usb_0_qmpphy_out {
> > -     remote-endpoint =3D <&pmic_glink_ss_in>;
> > -};
> > -
> > -&usb_1 {
> > -     status =3D "okay";
> > -};
> > -
> > -&usb_1_dwc3_hs {
> > -     remote-endpoint =3D <&pmic_glink_hs_in1>;
> > -};
> > -
> > -&usb_1_hsphy {
> > -     phys =3D <&smb2370_k_e2_eusb2_repeater>;
> > -
> > -     status =3D "okay";
> > -};
> > -
> > -&usb_1_qmpphy {
> > -     status =3D "okay";
> > -};
> > -
> > -&usb_1_qmpphy_out {
> > -     remote-endpoint =3D <&pmic_glink_ss_in1>;
> > -};
> > -
> > -/* Internal USB2 host for the Elan fingerprint reader (usb 04f3:0ca8).=
 */
> > -&usb_hs {
> > -     dr_mode =3D "host";
> > -
> > -     status =3D "okay";
> > -};
> > -
> > -&usb_hs_phy {
> > -     status =3D "okay";
> > -};
> > -
> > -/* Multiport host: port 0 =3D chassis USB-A, port 1 =3D internal USB H=
ID. */
> > -&usb_mp {
> > -     status =3D "okay";
> > -};
> > -
> > -&usb_mp_hsphy0 {
> > -     status =3D "okay";
> > -};
> > -
> > -&usb_mp_hsphy1 {
> > -     status =3D "okay";
> > -};
> > -
> > -&usb_mp_qmpphy0 {
> > -     status =3D "okay";
> > -};
> > -
> > -&usb_mp_qmpphy1 {
> > -     status =3D "okay";
> >  };
> > diff --git a/arch/arm64/boot/dts/qcom/x2-hp-elitebook-x-g2q.dtsi b/arch=
/arm64/boot/dts/qcom/x2-hp-elitebook-x-g2q.dtsi
> > new file mode 100644
> > index 0000000000000..b3e02d718150e
> > --- /dev/null
> > +++ b/arch/arm64/boot/dts/qcom/x2-hp-elitebook-x-g2q.dtsi
> > @@ -0,0 +1,737 @@
> > +// SPDX-License-Identifier: BSD-3-Clause
> > +/*
> > + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> > + */
> > +
> > +#include <dt-bindings/gpio/gpio.h>
> > +#include <dt-bindings/input/gpio-keys.h>
> > +#include <dt-bindings/input/input.h>
> > +#include <dt-bindings/interrupt-controller/irq.h>
> > +#include <dt-bindings/regulator/qcom,rpmh-regulator.h>
> > +#include <dt-bindings/sound/qcom,q6dsp-lpass-ports.h>
> > +
> > +/ {
> > +     aliases {
> > +             i2c0 =3D &i2c0;
> > +             i2c8 =3D &i2c8;
> > +
> > +             serial0 =3D &uart21;
> > +             serial1 =3D &uart14;
> > +     };
> > +
> > +     clocks {
> > +             xo_board: xo-board {
> > +                     compatible =3D "fixed-clock";
> > +                     clock-frequency =3D <38400000>;
> > +                     #clock-cells =3D <0>;
> > +             };
> > +
> > +             sleep_clk: sleep-clk {
> > +                     compatible =3D "fixed-clock";
> > +                     clock-frequency =3D <32000>;
> > +                     #clock-cells =3D <0>;
> > +             };
> > +     };
> > +
> > +     gpio-keys {
> > +             compatible =3D "gpio-keys";
> > +
> > +             pinctrl-0 =3D <&lid_default>;
> > +             pinctrl-names =3D "default";
> > +
> > +             switch-lid {
> > +                     label =3D "lid";
> > +                     gpios =3D <&tlmm 92 GPIO_ACTIVE_LOW>;
> > +                     linux,input-type =3D <EV_SW>;
> > +                     linux,code =3D <SW_LID>;
> > +                     wakeup-source;
> > +                     wakeup-event-action =3D <EV_ACT_DEASSERTED>;
> > +             };
> > +     };
> > +
> > +     pmic-glink {
> > +             compatible =3D "qcom,glymur-pmic-glink",
> > +                          "qcom,pmic-glink";
> > +             #address-cells =3D <1>;
> > +             #size-cells =3D <0>;
> > +
> > +             /* Left side port */
> > +             connector@0 {
> > +                     compatible =3D "usb-c-connector";
> > +                     reg =3D <0>;
> > +                     power-role =3D "dual";
> > +                     data-role =3D "dual";
> > +
> > +                     ports {
> > +                             #address-cells =3D <1>;
> > +                             #size-cells =3D <0>;
> > +
> > +                             port@0 {
> > +                                     reg =3D <0>;
> > +
> > +                                     pmic_glink_hs_in: endpoint {
> > +                                             remote-endpoint =3D <&usb=
_0_dwc3_hs>;
> > +                                     };
> > +                             };
> > +
> > +                             port@1 {
> > +                                     reg =3D <1>;
> > +
> > +                                     pmic_glink_ss_in: endpoint {
> > +                                             remote-endpoint =3D <&usb=
_0_qmpphy_out>;
> > +                                     };
> > +                             };
> > +                     };
> > +             };
> > +
> > +             /* Right side port */
> > +             connector@1 {
> > +                     compatible =3D "usb-c-connector";
> > +                     reg =3D <1>;
> > +                     power-role =3D "dual";
> > +                     data-role =3D "dual";
> > +
> > +                     ports {
> > +                             #address-cells =3D <1>;
> > +                             #size-cells =3D <0>;
> > +
> > +                             port@0 {
> > +                                     reg =3D <0>;
> > +
> > +                                     pmic_glink_hs_in1: endpoint {
> > +                                             remote-endpoint =3D <&usb=
_1_dwc3_hs>;
> > +                                     };
> > +                             };
> > +
> > +                             port@1 {
> > +                                     reg =3D <1>;
> > +
> > +                                     pmic_glink_ss_in1: endpoint {
> > +                                             remote-endpoint =3D <&usb=
_1_qmpphy_out>;
> > +                                     };
> > +                             };
> > +                     };
> > +             };
> > +     };
> > +
> > +     vreg_edp_3p3: regulator-edp-3p3 {
> > +             compatible =3D "regulator-fixed";
> > +
> > +             regulator-name =3D "VREG_EDP_3P3";
> > +             regulator-min-microvolt =3D <3300000>;
> > +             regulator-max-microvolt =3D <3300000>;
> > +
> > +             gpio =3D <&tlmm 70 GPIO_ACTIVE_HIGH>;
> > +             enable-active-high;
> > +
> > +             pinctrl-0 =3D <&edp_reg_en>;
> > +             pinctrl-names =3D "default";
> > +
> > +             regulator-boot-on;
> > +     };
> > +
> > +     vreg_nvme: regulator-nvme {
> > +             compatible =3D "regulator-fixed";
> > +
> > +             regulator-name =3D "VREG_NVME_3P3";
> > +             regulator-min-microvolt =3D <3300000>;
> > +             regulator-max-microvolt =3D <3300000>;
> > +
> > +             gpio =3D <&pmh0101_gpios 14 GPIO_ACTIVE_HIGH>;
> > +             enable-active-high;
> > +
> > +             pinctrl-0 =3D <&nvme_reg_en>;
> > +             pinctrl-names =3D "default";
> > +
> > +             regulator-boot-on;
> > +     };
> > +
> > +     vreg_wcn_0p95: regulator-wcn-0p95 {
> > +             compatible =3D "regulator-fixed";
> > +
> > +             regulator-name =3D "VREG_WCN_0P95";
> > +             regulator-min-microvolt =3D <950000>;
> > +             regulator-max-microvolt =3D <950000>;
> > +
> > +             vin-supply =3D <&vreg_wcn_3p3>;
> > +     };
> > +
> > +     vreg_wcn_3p3: regulator-wcn-3p3 {
> > +             compatible =3D "regulator-fixed";
> > +
> > +             regulator-name =3D "VREG_WCN_3P3";
> > +             regulator-min-microvolt =3D <3300000>;
> > +             regulator-max-microvolt =3D <3300000>;
> > +
> > +             gpio =3D <&tlmm 94 GPIO_ACTIVE_HIGH>;
> > +             enable-active-high;
> > +
> > +             pinctrl-0 =3D <&wcn_sw_en>;
> > +             pinctrl-names =3D "default";
> > +
> > +             regulator-boot-on;
> > +     };
> > +
> > +     sound {
> > +             compatible =3D "qcom,glymur-sndcard";
> > +             model =3D "GLYMUR-HP-EliteBook-X-G2q";
> > +
> > +             audio-routing =3D "WooferLeft IN", "WSA WSA_SPK1 OUT",
> > +                             "TweeterLeft IN", "WSA WSA_SPK2 OUT",
> > +                             "WooferRight IN", "WSA2 WSA_SPK1 OUT",
> > +                             "TweeterRight IN", "WSA2 WSA_SPK2 OUT",
> > +                             "VA DMIC0", "vdd-micb",
> > +                             "VA DMIC1", "vdd-micb";
> > +
> > +             va-dai-link {
> > +                     link-name =3D "VA Capture";
> > +
> > +                     codec {
> > +                             sound-dai =3D <&lpass_vamacro 0>;
> > +                     };
> > +
> > +                     cpu {
> > +                             sound-dai =3D <&q6apmbedai VA_CODEC_DMA_T=
X_0>;
> > +                     };
> > +
> > +                     platform {
> > +                             sound-dai =3D <&q6apm>;
> > +                     };
> > +             };
> > +
> > +             wsa-dai-link {
> > +                     link-name =3D "WSA Playback";
> > +
> > +                     codec {
> > +                             sound-dai =3D <&left_woofer>, <&left_twee=
ter>,
> > +                                         <&swr0 0>, <&lpass_wsamacro 0=
>,
> > +                                         <&right_woofer>, <&right_twee=
ter>,
> > +                                         <&swr3 0>, <&lpass_wsa2macro =
0>;
> > +                     };
> > +
> > +                     cpu {
> > +                             sound-dai =3D <&q6apmbedai WSA_CODEC_DMA_=
RX_0>;
> > +                     };
> > +
> > +                     platform {
> > +                             sound-dai =3D <&q6apm>;
> > +                     };
> > +             };
> > +     };
> > +
> > +     wcn7850-pmu {
> > +             compatible =3D "qcom,wcn7850-pmu";
> > +
> > +             vdd-supply =3D <&vreg_wcn_0p95>;
> > +             vddio-supply =3D <&vreg_l15b0>;
> > +             vddaon-supply =3D <&vreg_l15b0>;
> > +             vdddig-supply =3D <&vreg_l15b0>;
> > +             vddrfa1p2-supply =3D <&vreg_l15b0>;
> > +             vddrfa1p8-supply =3D <&vreg_l15b0>;
> > +
> > +             wlan-enable-gpios =3D <&tlmm 117 GPIO_ACTIVE_HIGH>;
> > +             bt-enable-gpios =3D <&tlmm 116 GPIO_ACTIVE_HIGH>;
> > +
> > +             pinctrl-0 =3D <&wcn_wlan_bt_en>;
> > +             pinctrl-names =3D "default";
> > +
> > +             regulators {
> > +                     vreg_pmu_rfa_cmn: ldo0 {
> > +                             regulator-name =3D "vreg_pmu_rfa_cmn";
> > +                     };
> > +
> > +                     vreg_pmu_aon_0p59: ldo1 {
> > +                             regulator-name =3D "vreg_pmu_aon_0p59";
> > +                     };
> > +
> > +                     vreg_pmu_wlcx_0p8: ldo2 {
> > +                             regulator-name =3D "vreg_pmu_wlcx_0p8";
> > +                     };
> > +
> > +                     vreg_pmu_wlmx_0p85: ldo3 {
> > +                             regulator-name =3D "vreg_pmu_wlmx_0p85";
> > +                     };
> > +
> > +                     vreg_pmu_btcmx_0p85: ldo4 {
> > +                             regulator-name =3D "vreg_pmu_btcmx_0p85";
> > +                     };
> > +
> > +                     vreg_pmu_rfa_0p8: ldo5 {
> > +                             regulator-name =3D "vreg_pmu_rfa_0p8";
> > +                     };
> > +
> > +                     vreg_pmu_rfa_1p2: ldo6 {
> > +                             regulator-name =3D "vreg_pmu_rfa_1p2";
> > +                     };
> > +
> > +                     vreg_pmu_rfa_1p8: ldo7 {
> > +                             regulator-name =3D "vreg_pmu_rfa_1p8";
> > +                     };
> > +
> > +                     vreg_pmu_pcie_0p9: ldo8 {
> > +                             regulator-name =3D "vreg_pmu_pcie_0p9";
> > +                     };
> > +
> > +                     vreg_pmu_pcie_1p8: ldo9 {
> > +                             regulator-name =3D "vreg_pmu_pcie_1p8";
> > +                     };
> > +             };
> > +     };
> > +};
> > +
> > +&gmu {
> > +     status =3D "okay";
> > +};
> > +
> > +&gpu {
> > +     status =3D "okay";
> > +};
> > +
> > +&i2c0 {
> > +     clock-frequency =3D <400000>;
> > +
> > +     status =3D "okay";
> > +
> > +     touchpad@2c {
> > +             compatible =3D "hid-over-i2c";
> > +             reg =3D <0x2c>;
> > +
> > +             hid-descr-addr =3D <0x20>;
> > +             interrupts-extended =3D <&tlmm 3 IRQ_TYPE_LEVEL_LOW>;
> > +
> > +             pinctrl-0 =3D <&tpad_default>;
> > +             pinctrl-names =3D "default";
> > +
> > +             wakeup-source;
> > +     };
> > +
> > +     keyboard@3a {
> > +             compatible =3D "hid-over-i2c";
> > +             reg =3D <0x3a>;
> > +
> > +             hid-descr-addr =3D <0x1>;
> > +             interrupts-extended =3D <&tlmm 67 IRQ_TYPE_LEVEL_LOW>;
> > +
> > +             pinctrl-0 =3D <&kybd_default>;
> > +             pinctrl-names =3D "default";
> > +
> > +             wakeup-source;
> > +     };
> > +};
> > +
> > +&i2c8 {
> > +     clock-frequency =3D <400000>;
> > +
> > +     status =3D "okay";
> > +
> > +     touchscreen@10 {
> > +             compatible =3D "hid-over-i2c";
> > +             reg =3D <0x10>;
> > +
> > +             hid-descr-addr =3D <0x1>;
> > +             interrupts-extended =3D <&tlmm 51 IRQ_TYPE_LEVEL_LOW>;
> > +
> > +             post-power-on-delay-ms =3D <200>;
> > +
> > +             pinctrl-0 =3D <&ts0_default>;
> > +             pinctrl-names =3D "default";
> > +     };
> > +};
> > +
> > +&lpass_vamacro {
> > +     pinctrl-0 =3D <&dmic01_default>;
> > +     pinctrl-names =3D "default";
> > +
> > +     qcom,dmic-sample-rate =3D <4800000>;
> > +};
> > +
> > +&mdss {
> > +     status =3D "okay";
> > +};
> > +
> > +&mdss_dp0 {
> > +     status =3D "okay";
> > +};
> > +
> > +&mdss_dp0_out {
> > +     link-frequencies =3D /bits/ 64 <1620000000 2700000000 5400000000 =
8100000000>;
> > +};
> > +
> > +&mdss_dp1 {
> > +     status =3D "okay";
> > +};
> > +
> > +&mdss_dp1_out {
> > +     link-frequencies =3D /bits/ 64 <1620000000 2700000000 5400000000 =
8100000000>;
> > +};
> > +
> > +&mdss_dp3 {
> > +     /delete-property/ #sound-dai-cells;
> > +
> > +     status =3D "okay";
> > +
> > +     aux-bus {
> > +             panel: panel {
> > +                     compatible =3D "samsung,atna33xc20";
> > +                     enable-gpios =3D <&tlmm 18 GPIO_ACTIVE_HIGH>;
> > +                     power-supply =3D <&vreg_edp_3p3>;
> > +
> > +                     pinctrl-0 =3D <&edp_bl_en>;
> > +                     pinctrl-names =3D "default";
> > +
> > +                     port {
> > +                             edp_panel_in: endpoint {
> > +                                     remote-endpoint =3D <&mdss_dp3_ou=
t>;
> > +                             };
> > +                     };
> > +             };
> > +     };
> > +};
> > +
> > +&mdss_dp3_out {
> > +     data-lanes =3D <0 1 2 3>;
> > +     link-frequencies =3D /bits/ 64 <1620000000 2700000000 5400000000 =
8100000000>;
> > +
> > +     remote-endpoint =3D <&edp_panel_in>;
> > +};
> > +
> > +&mdss_dp3_phy {
> > +     status =3D "okay";
> > +};
> > +
> > +&pcie4 {
> > +     pinctrl-0 =3D <&pcie4_default>;
> > +     pinctrl-names =3D "default";
> > +
> > +     status =3D "okay";
> > +};
> > +
> > +&pcie4_phy {
> > +     status =3D "okay";
> > +};
> > +
> > +&pcie4_port0 {
> > +     reset-gpios =3D <&tlmm 146 GPIO_ACTIVE_LOW>;
> > +     wake-gpios =3D <&tlmm 148 GPIO_ACTIVE_LOW>;
> > +
> > +     wifi@0 {
> > +             compatible =3D "pci17cb,1107";
> > +             reg =3D <0x10000 0x0 0x0 0x0 0x0>;
> > +
> > +             vddaon-supply =3D <&vreg_pmu_aon_0p59>;
> > +             vddwlcx-supply =3D <&vreg_pmu_wlcx_0p8>;
> > +             vddwlmx-supply =3D <&vreg_pmu_wlmx_0p85>;
> > +             vddrfacmn-supply =3D <&vreg_pmu_rfa_cmn>;
> > +             vddrfa0p8-supply =3D <&vreg_pmu_rfa_0p8>;
> > +             vddrfa1p2-supply =3D <&vreg_pmu_rfa_1p2>;
> > +             vddrfa1p8-supply =3D <&vreg_pmu_rfa_1p8>;
> > +             vddpcie0p9-supply =3D <&vreg_pmu_pcie_0p9>;
> > +             vddpcie1p8-supply =3D <&vreg_pmu_pcie_1p8>;
> > +     };
> > +};
> > +
> > +&pcie5 {
> > +     vddpe-3v3-supply =3D <&vreg_nvme>;
> > +
> > +     pinctrl-0 =3D <&pcie5_default>;
> > +     pinctrl-names =3D "default";
> > +
> > +     status =3D "okay";
> > +};
> > +
> > +&pcie5_phy {
> > +     status =3D "okay";
> > +};
> > +
> > +&pcie5_port0 {
> > +     reset-gpios =3D <&tlmm 152 GPIO_ACTIVE_LOW>;
> > +     wake-gpios =3D <&tlmm 154 GPIO_ACTIVE_LOW>;
> > +
> > +     status =3D "okay";
> > +};
> > +
> > +&pmh0101_gpios {
> > +     nvme_reg_en: nvme-reg-en-state {
> > +             pins =3D "gpio14";
> > +             function =3D "normal";
> > +             bias-disable;
> > +     };
> > +};
> > +
> > +&pmk8850_rtc {
> > +     qcom,no-alarm;
> > +     qcom,uefi-rtc-info;
> > +};
> > +
> > +&remoteproc_adsp {
> > +     firmware-name =3D "qcom/glymur/hp/elitebook-x-g2q/qcadsp8480.mbn"=
,
> > +                     "qcom/glymur/hp/elitebook-x-g2q/adsp_dtbs.elf";
> > +
> > +     status =3D "okay";
> > +};
> > +
> > +&remoteproc_cdsp {
> > +     firmware-name =3D "qcom/glymur/hp/elitebook-x-g2q/qccdsp8480.mbn"=
,
> > +                     "qcom/glymur/hp/elitebook-x-g2q/cdsp_dtbs.elf";
> > +
> > +     status =3D "okay";
> > +};
> > +
> > +&remoteproc_soccp {
> > +     firmware-name =3D "qcom/glymur/hp/elitebook-x-g2q/soccp.mbn",
> > +                     "qcom/glymur/hp/elitebook-x-g2q/soccp_dtb.mbn";
> > +};
> > +
> > +&swr0 {
> > +     status =3D "okay";
> > +
> > +     /* WSA8845, left woofer */
> > +     left_woofer: speaker@0,0 {
> > +             compatible =3D "sdw20217020400";
> > +             reg =3D <0 0>;
> > +             reset-gpios =3D <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
> > +             #sound-dai-cells =3D <0>;
> > +             sound-name-prefix =3D "WooferLeft";
> > +             vdd-1p8-supply =3D <&vreg_l15b0>;
> > +             vdd-io-supply =3D <&vreg_l18b0>;
> > +             qcom,port-mapping =3D <1 2 3 7 12 14>;
> > +     };
> > +
> > +     /* WSA8845, left tweeter */
> > +     left_tweeter: speaker@0,1 {
> > +             compatible =3D "sdw20217020400";
> > +             reg =3D <0 1>;
> > +             reset-gpios =3D <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
> > +             #sound-dai-cells =3D <0>;
> > +             sound-name-prefix =3D "TweeterLeft";
> > +             vdd-1p8-supply =3D <&vreg_l15b0>;
> > +             vdd-io-supply =3D <&vreg_l18b0>;
> > +             qcom,port-mapping =3D <4 5 6 7 13 15>;
> > +     };
> > +};
> > +
> > +&swr3 {
> > +     status =3D "okay";
> > +
> > +     /* WSA8845, right woofer */
> > +     right_woofer: speaker@0,0 {
> > +             compatible =3D "sdw20217020400";
> > +             reg =3D <0 0>;
> > +             reset-gpios =3D <&lpass_tlmm 13 GPIO_ACTIVE_LOW>;
> > +             #sound-dai-cells =3D <0>;
> > +             sound-name-prefix =3D "WooferRight";
> > +             vdd-1p8-supply =3D <&vreg_l15b0>;
> > +             vdd-io-supply =3D <&vreg_l18b0>;
> > +             qcom,port-mapping =3D <1 2 3 7 12 14>;
> > +     };
> > +
> > +     /* WSA8845, right tweeter */
> > +     right_tweeter: speaker@0,1 {
> > +             compatible =3D "sdw20217020400";
> > +             reg =3D <0 1>;
> > +             reset-gpios =3D <&lpass_tlmm 13 GPIO_ACTIVE_LOW>;
> > +             #sound-dai-cells =3D <0>;
> > +             sound-name-prefix =3D "TweeterRight";
> > +             vdd-1p8-supply =3D <&vreg_l15b0>;
> > +             vdd-io-supply =3D <&vreg_l18b0>;
> > +             qcom,port-mapping =3D <4 5 6 7 13 15>;
> > +     };
> > +};
> > +
> > +&tlmm {
> > +     gpio-reserved-ranges =3D <4 4>, /* EC TZ Secure I3C */
> > +                            <10 2>, /* OOB UART */
> > +                            <44 4>, /* Security SPI (TPM) */
> > +                            <65 1>; /* EC reset */
> > +
> > +     tpad_default: tpad-default-state {
> > +             pins =3D "gpio3";
> > +             function =3D "gpio";
> > +             bias-disable;
> > +     };
> > +
> > +     edp_bl_en: edp-bl-en-state {
> > +             pins =3D "gpio18";
> > +             function =3D "gpio";
> > +             drive-strength =3D <16>;
> > +             bias-disable;
> > +     };
> > +
> > +     ts0_default: ts0-default-state {
> > +             pins =3D "gpio51";
> > +             function =3D "gpio";
> > +             bias-disable;
> > +     };
> > +
> > +     kybd_default: kybd-default-state {
> > +             pins =3D "gpio67";
> > +             function =3D "gpio";
> > +             bias-disable;
> > +     };
> > +
> > +     edp_reg_en: edp-reg-en-state {
> > +             pins =3D "gpio70";
> > +             function =3D "gpio";
> > +             drive-strength =3D <16>;
> > +             bias-disable;
> > +     };
> > +
> > +     lid_default: lid-default-state {
> > +             pins =3D "gpio92";
> > +             function =3D "gpio";
> > +             bias-disable;
> > +     };
> > +
> > +     wcn_sw_en: wcn-sw-en-state {
> > +             pins =3D "gpio94";
> > +             function =3D "gpio";
> > +             drive-strength =3D <2>;
> > +             bias-disable;
> > +     };
> > +
> > +     wcn_wlan_bt_en: wcn-wlan-bt-en-state {
> > +             pins =3D "gpio116", "gpio117";
> > +             function =3D "gpio";
> > +             drive-strength =3D <2>;
> > +             bias-disable;
> > +     };
> > +
> > +     pcie4_default: pcie4-default-state {
> > +             clkreq-n-pins {
> > +                     pins =3D "gpio147";
> > +                     function =3D "pcie4_clk_req_n";
> > +                     drive-strength =3D <2>;
> > +                     bias-pull-up;
> > +             };
> > +
> > +             perst-n-pins {
> > +                     pins =3D "gpio146";
> > +                     function =3D "gpio";
> > +                     drive-strength =3D <2>;
> > +                     bias-disable;
> > +             };
> > +
> > +             wake-n-pins {
> > +                     pins =3D "gpio148";
> > +                     function =3D "gpio";
> > +                     drive-strength =3D <2>;
> > +                     bias-pull-up;
> > +             };
> > +     };
> > +
> > +     pcie5_default: pcie5-default-state {
> > +             clkreq-n-pins {
> > +                     pins =3D "gpio153";
> > +                     function =3D "pcie5_clk_req_n";
> > +                     drive-strength =3D <2>;
> > +                     bias-pull-up;
> > +             };
> > +
> > +             perst-n-pins {
> > +                     pins =3D "gpio152";
> > +                     function =3D "gpio";
> > +                     drive-strength =3D <2>;
> > +                     bias-disable;
> > +             };
> > +
> > +             wake-n-pins {
> > +                     pins =3D "gpio154";
> > +                     function =3D "gpio";
> > +                     drive-strength =3D <2>;
> > +                     bias-pull-up;
> > +             };
> > +     };
> > +};
> > +
> > +&uart14 {
> > +     status =3D "okay";
> > +
> > +     bluetooth {
> > +             compatible =3D "qcom,wcn7850-bt";
> > +             max-speed =3D <3200000>;
> > +
> > +             vddaon-supply =3D <&vreg_pmu_aon_0p59>;
> > +             vddwlcx-supply =3D <&vreg_pmu_wlcx_0p8>;
> > +             vddwlmx-supply =3D <&vreg_pmu_wlmx_0p85>;
> > +             vddrfacmn-supply =3D <&vreg_pmu_rfa_cmn>;
> > +             vddrfa0p8-supply =3D <&vreg_pmu_rfa_0p8>;
> > +             vddrfa1p2-supply =3D <&vreg_pmu_rfa_1p2>;
> > +             vddrfa1p8-supply =3D <&vreg_pmu_rfa_1p8>;
> > +     };
> > +};
> > +
> > +&usb_0 {
> > +     status =3D "okay";
> > +};
> > +
> > +&usb_0_dwc3_hs {
> > +     remote-endpoint =3D <&pmic_glink_hs_in>;
> > +};
> > +
> > +&usb_0_hsphy {
> > +     phys =3D <&smb2370_j_e2_eusb2_repeater>;
> > +
> > +     status =3D "okay";
> > +};
> > +
> > +&usb_0_qmpphy {
> > +     status =3D "okay";
> > +};
> > +
> > +&usb_0_qmpphy_out {
> > +     remote-endpoint =3D <&pmic_glink_ss_in>;
> > +};
> > +
> > +&usb_1 {
> > +     status =3D "okay";
> > +};
> > +
> > +&usb_1_dwc3_hs {
> > +     remote-endpoint =3D <&pmic_glink_hs_in1>;
> > +};
> > +
> > +&usb_1_hsphy {
> > +     phys =3D <&smb2370_k_e2_eusb2_repeater>;
> > +
> > +     status =3D "okay";
> > +};
> > +
> > +&usb_1_qmpphy {
> > +     status =3D "okay";
> > +};
> > +
> > +&usb_1_qmpphy_out {
> > +     remote-endpoint =3D <&pmic_glink_ss_in1>;
> > +};
> > +
> > +/* Internal USB2 host for the Elan fingerprint reader (usb 04f3:0ca8).=
 */
> > +&usb_hs {
> > +     dr_mode =3D "host";
> > +
> > +     status =3D "okay";
> > +};
> > +
> > +&usb_hs_phy {
> > +     status =3D "okay";
> > +};
> > +
> > +/* Multiport host: port 0 =3D chassis USB-A, port 1 =3D internal USB H=
ID. */
> > +&usb_mp {
> > +     status =3D "okay";
> > +};
> > +
> > +&usb_mp_hsphy0 {
> > +     status =3D "okay";
> > +};
> > +
> > +&usb_mp_hsphy1 {
> > +     status =3D "okay";
> > +};
> > +
> > +&usb_mp_qmpphy0 {
> > +     status =3D "okay";
> > +};
> > +
> > +&usb_mp_qmpphy1 {
> > +     status =3D "okay";
> > +};
> >
> > --
> > 2.55.0
> >
