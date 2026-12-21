Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.176.110
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861482;
	b=ynZYFyxys44VLLjJOFB2naq6Ir6f8d2wIA5JGTMXVD78uyr5YMCCWXMDKRR3NFRcNBFR
	 X+xS3R8kpOzeGpcSBNhwVq/ZWizezPtscFihGeylxT+j/1m+dJM+biPdrYMfpkusaO3z0
	 A7VmbVZMZI92YhFxT9gpi4Hu4gJ/k5SZRZXtCXupu6F+wPYkNPwRVV0S8c48wDbqRI7en
	 mSLSmHe0/cdlYBuj0BITwT+gtdti7zePuBFX0YsmGPmU54dHi+jPXrsLaWZaWrt12Fm/R
	 9z74xXqBTk0QbF+HnnlHVuRhZ5pB8PR27KRbkDVcEp+Sol8HWzJLNQqHaqqppGDBMEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861482;
	h=DMARC-Filter:Received:DKIM-Signature:From:In-Reply-To:Content-Type:
	 References:Date:Cc:To:MIME-Version:Message-ID:Subject:User-Agent:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=+Xf1/30sFcai7oaCDifpab5tLJs/rTQRgXid5VhJl2Q=;
	b=NRHl7t8HyAeTjaQaxkaMVEgsTSyof5zoMosRyBK2PSwYKoIBR4Lo7dbSWFLE9DE1d5Yl
	 V+sX7gXkP1hVLWW8Wpr9xACCG8Yz5rFlMB/ZOfrYwBYkM4Si0Y6azY0wg+Y+Ow652Cege
	 wrOHpV4u1vCSXpBLeuQdtnrVa1cxAgozFbdhtGfLEoNQUDsYF5laHNC4BxksrKAQLFUPE
	 0W2fk5Pk+ytq4iIQQuQAmyeZRjh57WI7Hn/NMkieVBzGy1ce1VHxzZhxyMnOJtAJeSQw0
	 1GDAYsi6wwOpCYnd6CCO6alHoFj0U5/wmcYKHQFOdxlPsUHAd84K4nNZcNw8m4swCiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=manjaro.org;
	spf=pass smtp.mailfrom=manjaro.org;
	dkim=pass header.d=manjaro.org header.i=@manjaro.org header.a=rsa-sha256 header.s=dkim header.b=Km4nkLwH;
	arc=none smtp.remote-ip=142.132.176.110
Received: from mail1.manjaro.org (mail1.manjaro.org [142.132.176.110])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03731606A31A;
	Mon, 21 Dec 2026 13:58:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03731606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=manjaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=manjaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=manjaro.org header.i=@manjaro.org header.a=rsa-sha256 header.s=dkim header.b=Km4nkLwH
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPA id 783DE3F15E;
	Mon, 21 Dec 2026 14:57:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=manjaro.org; s=dkim;
	t=1797861473; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=+Xf1/30sFcai7oaCDifpab5tLJs/rTQRgXid5VhJl2Q=;
	b=Km4nkLwH4oXoUpHKj4xsrsRJ66OHq4LwzLm8J8h7NyLTcM684k/Qm9Ou6D2NnoRyXOwrDo
	LIYLeAxmzgTkt5HKnn54PPhq1g0pkfz2sZYdsNZdR3kVejkDJOxHoRG28jrZBWcBPOCQdW
	+ZJ7sdayWoOlIu2EW88cyQL5W4ELO3Q7zYcibGA0Sg/8YeeW0YbcaYQGKDcPy5IOgybyDH
	Kznmuq9mvjlbt5u+fgfz/vhSF0tYe4PlwKdSC5WPSM98yxzjjZ4bwTgTHhPGNvzXuSXudM
	M4C0wq2xttj0vNVT3vv81oRu2t769Nv7RF4RCQJgcZ+wzDqMVbFiBMBiqC4tkw==
From: "Dragan Simic" <dsimic@manjaro.org>
In-Reply-To: <20261221115714.99826-3-midgy971@gmail.com>
Content-Type: text/plain; charset="utf-8"
References: <20261221115714.99826-1-midgy971@gmail.com> <20261221115714.99826-3-midgy971@gmail.com>
Date: Mon, 21 Dec 2026 14:57:51 +0100
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, "Heiko Stuebner" <heiko@sntech.de>, "Rob Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>, "Chaoyi Chen" <chaoyi.chen@rock-chips.com>, "Jonas Karlman" <jonas@kwiboo.se>
To: "Midgy BALON" <midgy971@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <e1a31f6b-4c24-3202-7256-36e02cbc17ed@manjaro.org>
Subject: =?utf-8?q?Re=3A?= [PATCH v11 02/05] =?utf-8?q?arm64=3A?==?utf-8?q?_dts=3A?=
 =?utf-8?q?_rockchip=3A?==?utf-8?q?_rk356x=3A?= Add the NPU and its IOMMU
User-Agent: SOGoMail 5.12.12
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: None

Hello Midgy,

On Monday, December 21, 2026 12:57 CET, Midgy BALON <midgy971@gmail.com=
> wrote:
> The RK3568 has an NVDLA-derived NPU at fde40000 with its own IOMMU at
> fde4b000. Add both nodes (disabled by default) and the NPU power-doma=
in
> child under the PMU power-controller, in its own VD=5FNPU group.
>=20
> The nodes live in rk3568.dtsi rather than rk356x-base.dtsi: the other
> SoCs sharing that base (RK3562/RK3566/RK3566t) have no NPU, and would
> otherwise inherit the (disabled) nodes.

The RK3566 also has an NPU, which is described in the RK3566 datasheet =
and
in the RK3566 hardware design guide, which can both be found online as =
PDF
files.  Thus, a different approach is needed while adding these nodes, =
until
this applies only to the NPU variant that's found in the RK3568.

The NPUs found in the RK3566 and in the RK3568 seem to differ, based on=
 the
information available in their datasheets.  If these additions really a=
pply
to the RK3568 NPU only, then it's fine until the RK3566's NPU also beco=
mes
supported, but I'd still suggest that a comment is added to describe th=
e
nodes a bit further.

> pd=5Fnpu also gets PCLK=5FNPU=5FPRE: PD=5FNPU contains an APB NIU
> (SRST=5FP=5FNPU=5FNIU) that needs this gateable non-critical clock.
>=20
> Besides the SCMI compute clock, assign the CRU CLK=5FNPU to 200 MHz s=
o the
> NPU AXI bus clock comes up at 200 MHz rather than the 12 MHz boot
> default (ACLK=5FNPU=5FPRE/ACLK=5FNPU are pure gates fed by CLK=5FNPU)=
.  CLK=5FNPU
> is listed BEFORE SCMI=5FCLK=5FNPU on purpose: =5F=5Fset=5Fclk=5Frates=
() applies
> assigned-clock-rates in order, and CLK=5FNPU is a writable mux, so
> writing it after the SCMI clock could reparent it away from its
> PVTPLL parent and clobber the firmware's clock configuration.
>=20
> The power-domain deliberately carries no pm=5Fqos: qos=5Fnpu sits beh=
ind
> the NPU NoC, which is gated until the domain powers up.
>=20
> Signed-off-by: Midgy BALON <midgy971@gmail.com>
> diff --git a/arch/arm64/boot/dts/rockchip/rk3568.dtsi b/arch/arm64/bo=
ot/dts/rockchip/rk3568.dtsi
> index 2f42bf26f..1801202f9 100644
> --- a/arch/arm64/boot/dts/rockchip/rk3568.dtsi
> +++ b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
> @@ -8,6 +8,36 @@
>  / {
>  	compatible =3D "rockchip,rk3568";
> =20
> +	rknn=5Fcore=5F0: npu@fde40000 {
> +		compatible =3D "rockchip,rk3568-rknn-core";
> +		reg =3D <0x0 0xfde40000 0x0 0x1000>,
> +		      <0x0 0xfde41000 0x0 0x1000>,
> +		      <0x0 0xfde43000 0x0 0x1000>;
> +		reg-names =3D "pc", "cna", "core";
> +		interrupts =3D <GIC=5FSPI 151 IRQ=5FTYPE=5FLEVEL=5FHIGH>;
> +		clocks =3D <&cru ACLK=5FNPU>, <&cru HCLK=5FNPU>,
> +			 <&scmi=5Fclk SCMI=5FCLK=5FNPU>, <&cru PCLK=5FNPU=5FPRE>;
> +		clock-names =3D "aclk", "hclk", "npu", "pclk";
> +		assigned-clocks =3D <&cru CLK=5FNPU>, <&scmi=5Fclk SCMI=5FCLK=5FNP=
U>;
> +		assigned-clock-rates =3D <200000000>, <200000000>;
> +		resets =3D <&cru SRST=5FA=5FNPU>, <&cru SRST=5FH=5FNPU>;
> +		reset-names =3D "srst=5Fa", "srst=5Fh";
> +		power-domains =3D <&power RK3568=5FPD=5FNPU>;
> +		iommus =3D <&rknn=5Fmmu=5F0>;
> +		status =3D "disabled";
> +	};
> +
> +	rknn=5Fmmu=5F0: iommu@fde4b000 {
> +		compatible =3D "rockchip,iommu";
> +		reg =3D <0x0 0xfde4b000 0x0 0x40>;
> +		interrupts =3D <GIC=5FSPI 151 IRQ=5FTYPE=5FLEVEL=5FHIGH>;
> +		clock-names =3D "aclk", "iface";
> +		clocks =3D <&cru ACLK=5FNPU>, <&cru HCLK=5FNPU>;
> +		power-domains =3D <&power RK3568=5FPD=5FNPU>;
> +		#iommu-cells =3D <0>;
> +		status =3D "disabled";
> +	};
> +
>  	cpu0=5Fopp=5Ftable: opp-table-0 {
>  		compatible =3D "operating-points-v2";
>  		opp-shared;
> diff --git a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi b/arch/arm=
64/boot/dts/rockchip/rk356x-base.dtsi
> index 1a4562df2..76ffb110b 100644
> --- a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
> +++ b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
> @@ -512,6 +512,15 @@ power-domain@RK3568=5FPD=5FGPU {
>  				#power-domain-cells =3D <0>;
>  			};
> =20
> +			/* These power domains are grouped by VD=5FNPU */
> +			pd=5Fnpu: power-domain@RK3568=5FPD=5FNPU {
> +				reg =3D <RK3568=5FPD=5FNPU>;
> +				clocks =3D <&cru ACLK=5FNPU=5FPRE>,
> +					 <&cru HCLK=5FNPU=5FPRE>,
> +					 <&cru PCLK=5FNPU=5FPRE>;
> +				#power-domain-cells =3D <0>;
> +			};
> +
>  			/* These power domains are grouped by VD=5FLOGIC */
>  			power-domain@RK3568=5FPD=5FVI {
>  				reg =3D <RK3568=5FPD=5FVI>;

