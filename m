Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798293020;
	b=mWzROcwGieaG+2ohgRN43yjnKKyLp+YuVwJtJZa7FZ2ClRwhUGMMq81XmPm7diKvFHWq
	 DfEoAS+s+4k3cX+O7L7KRTcQcgwoEb9zjwc8P6W0KzHxQiqIl3TUBnDqU0Cf64OVZc2tl
	 2915WR1TtrBsRcw+zuJUYkq2lM1ylCuqfM8CkAgfIQP9dYd6Egcf+GZE4pEsDZvW0ypt1
	 QjKu+SXrbyYncg7PYWVraNVILGqNw4xb5POInlYEpiwOxFK2z+u9M+VWt+k0ud354rBrC
	 FLwnvOxCLgRX59k0uJoq4Jjrcq00x1wFKGvaaxaGmCDE3oSLj+a7xbr68iZZPoeE2Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798293020;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=U3XxiXMqqAB+vHRb/7BrgIY0KC9jTwA8roAH1qFTnIg=;
	b=Z5yuG62L1PK7/ZWCaa8JBzkmmxqJ8CiYf9y1WH9784NQu5Wi8A5ASZ5/1Uu6mHLOAWFn
	 Oij/QTMAdD8faJy5/CebCysx+QMU6s3N2ddmMHK45ZyfA/6HBljVOlrN0kb4shZDAqvaJ
	 p0CEp6RVgL6V6SlaDK7++EKvH7oHsV+M5E7yjS2Xlis1nIuymY4UKKB+skdwoJ3mI46cR
	 Dqchy/QU818tjN55l8FoAFelcI8TfW37IyRPc2CQ5wdKKzFH5qjjXId+wsbBYHd1Ww5gS
	 aqT5qqw7NWc+GBuiHaGFV05OQAulwwtc0peoAPHwebaZ0jz62P32gw7Wak5ahnWMHvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vinarskis.com;
	spf=pass smtp.mailfrom=vinarskis.com;
	dkim=pass header.d=vinarskis.com header.i=@vinarskis.com header.a=rsa-sha256 header.s=protonmail3 header.b=JCNx0BOp;
	arc=none smtp.remote-ip=109.224.244.119
Received: from mail-244119.protonmail.ch (mail-244119.protonmail.ch [109.224.244.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 673CC606A31A;
	Sat, 26 Dec 2026 13:50:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 673CC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=vinarskis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vinarskis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vinarskis.com header.i=@vinarskis.com header.a=rsa-sha256 header.s=protonmail3 header.b=JCNx0BOp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vinarskis.com;
	s=protonmail3; t=1798293016; x=1798552216;
	bh=U3XxiXMqqAB+vHRb/7BrgIY0KC9jTwA8roAH1qFTnIg=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=JCNx0BOpsXF9Rfd0glVi7EkBQY0YikfZkJuPIX8YvnazWTQHSwtiXOx4QGdQlTRmG
	 FNKGWMmqKx7UWX6Z1IupvFjvRLNQkFcImzbCu4wUxTARsn6oOEhQMb8dMPSmdm+02i
	 Vx26LYssSx1U0WkA37m75AS0O4sCI2pBLLAvFiPZTZgUArc5BZuNHC8vYOGfDYK4s/
	 SxFIg23w+fJmNrbpqKaeYQGOoaG3VEtchJ3DuqDEk2eqNTWODjJcYoYJy+rzOfLQDV
	 WWtw4Tua+9OtxFmFO6mGIkeqeh/m4YnnJUKUjBAiYGzMPgmG3yxvH2bPLiWnEAFVnE
	 sVCm3SY7RR7jA==
Date: Sat, 26 Dec 2026 13:50:10 +0000
To: Liviu Nicoara <lnicoara@thinkoid.org>
From: Aleksandrs Vinarskis <alex@vinarskis.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: x1e80100-dell-xps13-9345: wire touchscreen power enable GPIO
Message-ID: <js9cgnIV77Amw1Mj9LiufOPQ19bKTj7P3x5uC6gaRpK84KnqEkIlMbhIUfXR32Ik7atr_rg9k-BnUVxuBKIJOxEjM93G1w7aiAYCmRU8bg8=@vinarskis.com>
In-Reply-To: <20261226130851.25985-1-lnicoara@thinkoid.org>
References: <20261226130851.25985-1-lnicoara@thinkoid.org>
Feedback-ID: 158356072:user:proton
X-Pm-Message-ID: 2a2b0d9e85f2eddb1094eb178495be757416724f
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
Content-Transfer-Encoding: quoted-printable


On Saturday, December 26th, 2026 at 14:08, Liviu Nicoara <lnicoara@thinkoid=
.org> wrote:

> On the Dell XPS 13 9345, TLMM GPIO 75 controls the power rail for the
> I2C-HID touchscreen on i2c8 (0x10). Currently ts0_default pins gpio75
> output-high permanently, leaving the touchscreen controller powered
> across system suspend.
>
> Model gpio75 as a fixed regulator (vreg_ts_3p3) with startup-delay-us =3D
> <5000>, off-on-delay-us =3D <100000>, and regulator-boot-on, and wire it
> as vdd-supply on touchscreen@10 with post-power-on-delay-ms =3D <200> so
> i2c-hid-of powers the touchscreen down on suspend and brings it back
> cleanly on resume.
>
> Signed-off-by: Liviu Nicoara <lnicoara@thinkoid.org>
> ---
> Tested on Dell XPS 13 9345 OLED (ELAN 04F3:4216 touchscreen on i2c8)
> across short and 8-hour deep suspend/resume cycles: VREG_TS_3P3 binds
> cleanly, disables in suspend, and touch input resumes with zero
> i2c_hid_of errors. Combined with disabling five UEFI-enabled unconsumed
> PMIC rails in qcom-rpmh-regulator, overnight lid-closed deep-suspend
> drain dropped from 0.60 W (29-minute run) to 0.435 W gross / ~0.37 W
> net (3,474 mWh over 7.99 h, 0.88%/h; per-patch share was not isolated
> separately).
>
> base-commit: fe13a9e3e62e (qcom/for-next)
>
> diff --git a/arch/arm64/boot/dts/qcom/x1e80100-dell-xps13-9345.dts b/arch=
/arm64/boot/dts/qcom/x1e80100-dell-xps13-9345.dts
> --- a/arch/arm64/boot/dts/qcom/x1e80100-dell-xps13-9345.dts
> +++ b/arch/arm64/boot/dts/qcom/x1e80100-dell-xps13-9345.dts
> @@ -279,6 +279,24 @@
>  =09=09regulator-boot-on;
>  =09};
>
> +=09vreg_ts_3p3: regulator-ts-3p3 {
> +=09=09compatible =3D "regulator-fixed";
> +
> +=09=09regulator-name =3D "VREG_TS_3P3";
> +=09=09regulator-min-microvolt =3D <3300000>;
> +=09=09regulator-max-microvolt =3D <3300000>;
> +
> +=09=09gpio =3D <&tlmm 75 GPIO_ACTIVE_HIGH>;
> +=09=09startup-delay-us =3D <5000>;
> +=09=09off-on-delay-us =3D <100000>;
> +=09=09enable-active-high;
> +
> +=09=09pinctrl-0 =3D <&ts0_reg_en>;
> +=09=09pinctrl-names =3D "default";
> +
> +=09=09regulator-boot-on;

Is regulator-boot-on required here? Confirmed working
without it.

Otherwise,
Tested-by: Aleksandrs Vinarskis <alex@vinarskis.com>
Reviewed-by: Aleksandrs Vinarskis <alex@vinarskis.com>

P.S. Just curious, was this tested with or without EC driver?
I wonder if EC kills power to anything else besides touch row
when entering suspend.

Alex

> +=09};
> +
>  =09vreg_vph_pwr: regulator-vph-pwr {
>  =09=09compatible =3D "regulator-fixed";
>
> @@ -932,6 +950,9 @@
>  =09=09hid-descr-addr =3D <0x1>;
>  =09=09interrupts-extended =3D <&tlmm 51 IRQ_TYPE_LEVEL_LOW>;
>
> +=09=09vdd-supply =3D <&vreg_ts_3p3>;
> +=09=09post-power-on-delay-ms =3D <200>;
> +
>  =09=09pinctrl-0 =3D <&ts0_default>;
>  =09=09pinctrl-names =3D "default";
>  =09};
> @@ -1360,12 +1381,6 @@
>  =09};
>
>  =09ts0_default: ts0-default-state {
> -=09=09disable-pins {
> -=09=09=09pins =3D "gpio75";
> -=09=09=09function =3D "gpio";
> -=09=09=09output-high;
> -=09=09};
> -
>  =09=09int-n-pins {
>  =09=09=09pins =3D "gpio51";
>  =09=09=09function =3D "gpio";
> @@ -1381,6 +1396,13 @@
>  =09=09};
>  =09};
>
> +=09ts0_reg_en: ts0-reg-en-state {
> +=09=09pins =3D "gpio75";
> +=09=09function =3D "gpio";
> +=09=09drive-strength =3D <2>;
> +=09=09bias-disable;
> +=09};
> +
>  =09wcn_sw_en: wcn-sw-en-state {
>  =09=09pins =3D "gpio214";
>  =09=09function =3D "gpio";
> --
> 2.56.1
>
