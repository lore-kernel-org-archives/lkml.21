Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797333806;
	b=EGqfcpd2A0FCzTey6conyy7/gS0nj8AopypBgCZO0qalo1C8w9IB7YZd3tBm54F7daUq
	 UGvpg9eSV4kFDpZVyzJFG4Prml0YTdZIlIC6g4ry9+NcSPAL7YpoHzwCesyew7glrBW53
	 Fz1ZUPH32+KL01Sv5sxjtRtBvK8vuwvI1aJ+7EMSC96jC2UQGdWklkZwSG8OZHBJY9am4
	 k1aPBepQFo32nd1nXRM1ev4oi3gx2nWdXqAd0DezcIVBx3XIlLfiQrMScx5NyyH21F7Vk
	 6TxIMZFA/i5cyhcO3aZ3VknErf93RmhykDaka4cNKFXVN7b2aE6g52shcCQBbQr6l9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333806;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=yy4tkluEA7h+pf60h4rmUTuKbexdNykwWQ1Cw82W4QE=;
	b=g6q1aBjl27bigA/sgAmClTm74nXLtiNtY1XLX9o6xNeN17AqBoCL7DaGUxYwjatIH6+N
	 24qH+wR9OySN8GhkhDl4UUg/YTAQISsSBQJ2FodUSSjI88+YjVKaisurXr4SSphKQ8xp6
	 UcwEzjFudJcSUXNy3VO6ph+3HshvvPWMB++/0Fg3ecp4KbtJUNQpgS6QQ/ZlspinOyyKj
	 2OMGJZ25ax9k4sHdPBqF+NDmpxnhKu2obUL9al1biHXniYogOhGljdt/oAMmk/fKDqysb
	 h8JUWLhLoGQjDwCRTgVQvw3HSyaUZjXMbvQVrVIjv3ipu5VwjvCXbb1u7aQ7YcnYTOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="B/LBimF2";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE8C1606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:23:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B/LBimF2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB3291F01568
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:23:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797333806;
	bh=yy4tkluEA7h+pf60h4rmUTuKbexdNykwWQ1Cw82W4QE=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=B/LBimF2Tm6KSq67u1Hv9o+mfzrAKf4LzSItaBqouzsyzsUnrYi2EhR1Fbsy+N+0e
	 zWdH5CchhTJ3TFCL3ngYrdz8C7CAFvO1rcjP6HLqKVpXz/0CU+ZjdvyrmjnAuMKi/y
	 JAh2r3PdOAsj+dvoxyBPCu17G6qmT3W5HHsJAghoA+f8Iq5sT+zcIB6sgSg3t7muV7
	 KNYSz4O8OmpAwFCZiN4dMjuFVfsWLQFOnziVIO+SDdG7QAe6jQfXo9xxp2zyNy5bHz
	 bfnTAmzFToiu37pV0WAKMQvgCidUn/nX2oLfn51ce+SVbsdY6l0gB48ghNACMkzJZ3
	 irTffUHBYUxUQ==
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3b023d545d6so5528631fa.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 03:23:26 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEYhwOfw/8FjzKSbBTkW4jsU8j9QPp5Ai2uRmiDlnrU93iNkABreQ7F6FnUSwKODdy6p8wqD5m83ySd4G8=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3cyQRZOFkZxUcttKqc5Tzumh+0W6ErRxmydn3tnYK6XkgG1OO
	cHaIc2JKzJZhr1uSS9lBHRPJe8AxamXwWXddMW44p1mY+RTYdifccadGbIap8EGsHiIRAIqYOE4
	LsDU79DHHxxksZAbHz9U/wTDEo9Us0fU=
X-Received: by 2002:a05:651c:1468:b0:3ae:6450:ba8a with SMTP id
 38308e7fff4ca-3b4c208b6aamr23992291fa.10.1797333805081; Tue, 15 Dec 2026
 03:23:25 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215-rock5x-remove-uart-from-console-v1-1-944c7d6df7e9@pengutronix.de>
In-Reply-To: <20261215-rock5x-remove-uart-from-console-v1-1-944c7d6df7e9@pengutronix.de>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Tue, 15 Dec 2026 19:23:12 +0800
X-Gmail-Original-Message-ID: <CAGb2v6773pQeU1kYPxrU5kybhTTrM3CerBxsfJHz4uaUDo=-=w@mail.gmail.com>
X-Gm-Features: Aa3M54rc_seKgWI3yTBM6FOHdrFp7D5gjOxcaI9c7sTJk5tWsxmYHZcTFjFtP0U
Message-ID: <CAGb2v6773pQeU1kYPxrU5kybhTTrM3CerBxsfJHz4uaUDo=-=w@mail.gmail.com>
Subject: Re: [PATCH RFC] arm64: dts: rockchip: Disable UART2 DMA on ROCK 5B/5B+/5T
To: Freimut Diener <f.diener@pengutronix.de>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 7:17=E2=80=AFPM Freimut Diener <f.diener@pengutroni=
x.de> wrote:
>
> Remove the DMA properties inherited from the SoC device tree
> to avoid unnecessary DMA setup for the designated serial console.
>
> UART2 is routed to the debug UART pins on the GPIO header of
> these boards and selected as the serial console via the
> stdout-path property in the chosen node.
>
> The 8250 driver deliberately disables DMA for kernel console
> ports, resulting in the following warning during boot on the
> ROCK 5T:
>
>   dw-apb-uart feb50000.serial: forbid DMA for kernel console

You are pushing the operating system's decision into the device tree.
Doesn't seem right.


ChenYu

> Signed-off-by: Freimut Diener <f.diener@pengutronix.de>
> ---
> While UART2 is designated as the serial console in the board
> device tree, it can also be repurposed as a regular UART, in
> which case the DMA properties would need to be restored to
> make use of DMA.
>
> Is the designated use of UART2 sufficient justification for
> removing its DMA properties at board level, or should these
> resources remain described regardless of its intended use?
>
> Avoiding the warning requires the separately submitted 8250_dw
> patch [1], which is currently under review.
>
> Tested on the ROCK 5T with both patches applied.
>
> [1] https://lore.kernel.org/r/20261214-8250_dw-skip-undescribed-dma-v1-1-=
6557b6dd6617@pengutronix.de/
> ---
>  arch/arm64/boot/dts/rockchip/rk3588-rock-5b-5bp-5t.dtsi | 6 ++++++
>  1 file changed, 6 insertions(+)
>
> diff --git a/arch/arm64/boot/dts/rockchip/rk3588-rock-5b-5bp-5t.dtsi b/ar=
ch/arm64/boot/dts/rockchip/rk3588-rock-5b-5bp-5t.dtsi
> index b8d90936fc20..44770b2b6b37 100644
> --- a/arch/arm64/boot/dts/rockchip/rk3588-rock-5b-5bp-5t.dtsi
> +++ b/arch/arm64/boot/dts/rockchip/rk3588-rock-5b-5bp-5t.dtsi
> @@ -1013,6 +1013,12 @@ &u2phy3_host {
>         status =3D "okay";
>  };
>
> +&uart2 {
> +       /* Disable DMA for the default serial console */
> +       /delete-property/ dmas;
> +       /delete-property/ dma-names;
> +};
> +
>  &usbdp_phy0 {
>         mode-switch;
>         orientation-switch;
>
> ---
> base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> change-id: 20261210-rock5x-remove-uart-from-console-87affcf4b125
>
> Best regards,
> --
> Freimut Diener <f.diener@pengutronix.de>
>
>
