Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306288;
	b=Nx0ieN6fds7TTUfNFU/9zT1HUlpZgNvGRxj9q0VEnAHshTJqXOGuakJ87Xdz2oRh8EfW
	 Frf9vrUS/KVxG/BAat8hkeq3a9XhCCv3OGntM8bS1HxfQCk42LjJXuVLU4bpKyqbM8t6k
	 xVi5JcgzHzqs0aSbFZKSzoqpTO9qugYcgBPWRNmGIbs/4XI6XV7fcBQSzGJvgl0JOavkM
	 JQjkdLBuXVwjCd8JrsWmEKzke0Q9zXluwWGEHQdyhVbP6g+BfOM9shQ/VPeEGLSmdmq+d
	 Lrm9mO+C4GOtGyicLfOGfXc8xVDWDeOw0rxuT9Xl2ofc23fWXFsxK0t11BaYiR92eWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306288;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gl++RR2K3R+VbYoVvJvOMg7/zRMgpNjSrkU/x8sSgtc=;
	b=EtYRUipCVXmq5bdZpR45hU3hWV/ji0u4LYUZi7AqaaB2AdcjBolze64s68g06z3B0z8q
	 EeZrHegkJ1WAyshIZ8dNI3aFEbMxnm+AOI2qk8ScMjfEQOudj/B8SAxduyMhdKgAAB6sm
	 psfY9/6jfaL3dwGdd72FhvXSzAPCUB6A6Wzsxls9IRjre0P+FaMALWyU5XEExSDgjUP9S
	 N+5XGckA4tr+2BlRBJJjE0wiHpT6Cyr+9abkSlhB4mRVP6eRMT6QWpCKPI0TlvI3FYQ6i
	 H0hgBNgJDiohP7xJ9SP+kGzud2Rbn3LOe2ZFHrW416ShU6VOVB4b5wg2O+jvHEcEydA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gDXJOp+8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCC07606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 13:58:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gDXJOp+8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99BA41F00896
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 13:58:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796306288;
	bh=gl++RR2K3R+VbYoVvJvOMg7/zRMgpNjSrkU/x8sSgtc=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=gDXJOp+8TmZ463RNTIJIBX7YUq3KtEkWZPPqRCHIvRmNZrPL56LLHVue/Th8HaZbk
	 x5VhBhiNvzed6XeA5vAJU+RQdcvEBhOrNA+jVhLPW6noPhEKxYFGuNbASEyvRWSh8+
	 VTJYEWnvyzr+SLf/tenmlhnWhVIEmNFZcyMkNuTjptFCVLcJ4u9fa0y0Mk4VYjnSDZ
	 MELc92l/PAy6U28+Pz/lIoJKeZNcQEtWTh8rddnijAEfIRtQIQN959rbnhU8SxIopd
	 90ni+hoRhbxiZDxfsHt/1K5EkcU7sDW5mDTlXohodL8Cp0vXyjBaURCpmgm+ltPTW8
	 U40ZE3HNZswPw==
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3ae85add4dcso98798571fa.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 05:58:08 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHLx6T/VY42M5jXA0XIyw/tMKTJSbZO9Qy/8FzNf312sN6FEQY+zhy4abtKruzi9laQxHOANm43R+t62Ag=@vger.kernel.org
X-Gm-Message-State: APuU4Z91CW34oGdMyaAobLy1POhPpOG6b7rPgZocJfaS/W5T682D066O
	bi0UpXDPoOUsby/kfT3KRIxKHgV6+WYAP9ywkQaZVwSZnUfMWpx+u1JjUlKLoPf59wegpVDeb4K
	+tFRLKl8SPa9Vcv6CfRBGhxDftyA20Og=
X-Received: by 2002:a05:6512:1107:b0:5bf:c17e:a63a with SMTP id
 2adb3069b0e04-5c1bc7fb7a7mr11971840e87.28.1796306287107; Thu, 03 Dec 2026
 05:58:07 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261001022415.913959-1-iuncuim@gmail.com> <20261001022415.913959-4-iuncuim@gmail.com>
In-Reply-To: <20261001022415.913959-4-iuncuim@gmail.com>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Thu, 3 Dec 2026 22:57:55 +0900
X-Gmail-Original-Message-ID: <CAGb2v67XbFm4AbxLouQ4YBuq-XJe_1cYgEpQgRMTHHS0cDZGSg@mail.gmail.com>
X-Gm-Features: Aa3M54p9vnyQ1KIRoo01iV-VUUn9m0duFydJGk7vFvNOXYSPRBSFYQMQwLfsdHI
Message-ID: <CAGb2v67XbFm4AbxLouQ4YBuq-XJe_1cYgEpQgRMTHHS0cDZGSg@mail.gmail.com>
Subject: Re: [PATCH v2 3/4] arm64: dts: allwinner: sun55i-a523: add I2C0 and
 I2C1 pin groups
To: Mikhail Kalashnikov <iuncuim@gmail.com>
Cc: Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Andre Przywara <andre.przywara@arm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Oct 1, 2026 at 11:24=E2=80=AFAM Mikhail Kalashnikov <iuncuim@gmail.=
com> wrote:
>
> Add the pin groups for the I2C0 (PH0/PH1) and I2C1 (PH2/PH3) controllers
> that used on some A523 boards.
>
> Assisted-by: OpenCode:DeepSeek-V4.1-Flash
> Reviewed-by: Andre Przywara <andre.przywara@arm.com>
> Signed-off-by: Mikhail Kalashnikov <iuncuim@gmail.com>
> ---
>  arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi | 18 ++++++++++++++++++
>  1 file changed, 18 insertions(+)
>
> diff --git a/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi b/arch/arm64/=
boot/dts/allwinner/sun55i-a523.dtsi
> index 85ef492ff..0ec5d19f7 100644
> --- a/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
> +++ b/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
> @@ -147,6 +147,24 @@ pio: pinctrl@2000000 {
>                         interrupt-controller;
>                         #interrupt-cells =3D <3>;
>
> +                       /omit-if-no-ref/
> +                       i2c0_pins: i2c0-pins {
> +                               pins =3D "PH0", "PH1";
> +                               function =3D "i2c0";
> +                               allwinner,pinmux =3D <2>;

> +                               drive-strength =3D <10>;
> +                               bias-pull-up;

Drive strength and pull-ups are board level properties. One board might
have external pull-ups and thus don't need or want the internal ones.

Please move these two properties to the board level.

> +                       };
> +
> +                       /omit-if-no-ref/
> +                       i2c1_pins: i2c1-pins {
> +                               pins =3D "PH2", "PH3";
> +                               function =3D "i2c1";
> +                               allwinner,pinmux =3D <2>;
> +                               drive-strength =3D <10>;
> +                               bias-pull-up;

Same here.


ChenYu

> +                       };
> +
>                         /omit-if-no-ref/
>                         i2s2_pi_pins: i2s2-pi-pins {
>                                 pins =3D "PI2", "PI3", "PI4", "PI5";
> --
> 2.55.0
>
