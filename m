Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797409994;
	b=wFqIqAZIhfXRiYla+6IYusw7YtyU34G0gSj7zJYdt3ocW+CO0NojpdCKxJ39GivlvN1B
	 V/FSDu95Lk8Wnvj3XTQNfSIfUxpZYHPusI9nf0GHDq/DqOWRbfV40ReFxyFPfj2lZyezZ
	 FK24lAVsjHx5RNPKly02JX93JaBxEtg/sukCT+ZUpZaRp0ZDYg/WYfut9qYWRth14I6jT
	 cwf21R/V7RqjRNZpQ797ABdF13RVez6O7WGrYNBDP9U37lPaNlij4mKcadfzTgkNaOrax
	 Y2vcJ55T8u3Eg31z53+GEMBnrIbbjqRxyw0FeK2AjdyGzYgc8sH9U3jeB/vs7i1b0zA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409994;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=VjlaFKP9K16QF2XRQP0Hac4xXuNNyA/1vL4Srdlm1A0=;
	b=1zeWfgUdCfX3KyxdqoATtDUi2rE1ciYoCoKaZ32KnXiKCMD3w5L87jNmzlYx1WmR7UyS
	 oc2IEm6TjSkTYBCW3KWa+Te77pHz/bAe4vLH8kaHg4Sbs4YLo14U692v57wvLOmTovJ5c
	 dXpDG+zpKpnOlL3a/rwnLShNo8sJTrggNz2aDMbNjDPT9SHmhgZg86aj/TW3HRM6WA7oq
	 nkLaYo/pjRk4qfCETEroQam8O3oikiviCmle+JkOXmcNwbW2X0lijYKbQAEz6yAHyWpzm
	 Jh8kkdw6gpdu8NbOLmI8BpjJHl/H8lyEwVKTDde1KsSdWskiuqYugVKbcnq4bXsiW7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=g8eSBDOe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10B8E606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:33:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10B8E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=g8eSBDOe
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5688a6079fso152466b.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:33:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797409992; cv=none;
        d=google.com; s=arc-20260327;
        b=MAF3u3YH2PZUMC1/Rp5CdlBocwTs9xxMbe6BmPZUzdPuRO1qErUEwSo9t4ZMSv/Skp
         KTv/ESY/ru+NoBCqfhggGbmAQ5gkrUKlKsd896xktpmNyDrOdF+AdO08sfAC/lTxK96C
         F6fzgJU0aRNvivMwBWwAqiKVPejw/0RgFufVGbrtqYs2bJDvfPqES5qIpXg6GgIEPjOK
         XnVyHkXGKwXMkfbpj0Ym/1gf/ikjtc0fIjunPjSRGXSPXZO9dOqt7zwwsL7IYKWbN2SF
         bfYAp9Hy2Aq+cdekcszpTthvuq52aqlvUwWM+iM63CKRyFj0TMY6f31W93svnvbexu5R
         q0Vg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VjlaFKP9K16QF2XRQP0Hac4xXuNNyA/1vL4Srdlm1A0=;
        fh=vM4LOLzjqX6UBrnSJJ3JYvQhKXVoQVMw/rN9XH2WWH8=;
        b=fpmSG2EhNNtXr+3GSZUyzbvBG7RnpDTeZfEXrLGsEu5n39L5Sl1M0sQYEzDDfKCJXp
         ujYYCHHVEnAL+ePsrCDvi9aPAe7s94kUx2N0HupZ7PyP02/hitWWiprnblTEr7zCrfk1
         s3n+YGzCQ4R/C8Sxo+q7EmFWlxQ9256a52BxJkWvYanZJ3K2PH6l+OPmEYZbX6M0ZSb2
         mI3+96OVUuHb+S3IE8gpmwRlYoG1F07roQSSzCmH3TA2PhNRpnvEm8sVDvSsIteRIFCG
         SWqxAqGZ/ViAXWqhKgP+ehdPvXnbSkLzuMIioV49sOAoS43k/CeYkpJPFsNk/UHEcK4K
         34Fg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1797409992; x=1798014792; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VjlaFKP9K16QF2XRQP0Hac4xXuNNyA/1vL4Srdlm1A0=;
        b=g8eSBDOe7BSCVLMiMck6x7NWu3mrQxZLCLXlTPXXsqdv4RkHAUnPs0u6UoCiZazk7f
         8nzfIQuvRaKGEQk6LbyWqANd6bmC+SlvO8GkjS+mBV743iVUBYExmfBPVhx1VqPZnnOS
         ZrR2EK6cpjU303UAydi54XA4AW1a53dmGRtrhOdB8yfoXHyDkzEpKuWk+9xraWPL2Ngz
         okobNTv0AxzibHjWZBD8amd50n57Ak7kgGANgwb7ycYn8kT02gfCwhDVymrpeoHP/RFE
         lRrzN4yVRc3PMxSMBPaNEdIfn8E1TNi4qsiRDCY6oaatdhxlGtzs+fz6KefVRueBawLq
         Qs4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797409992; x=1798014792;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VjlaFKP9K16QF2XRQP0Hac4xXuNNyA/1vL4Srdlm1A0=;
        b=Fy3QPLF/1orqlopanUhr0yPnqFwd+OL18by9qiUj9EzUFWsCeGTS/LETvux6QhKhPN
         bw+MRO8YTPrzHY67JqYiqn28O0j0cGhWmnbjmh7ghbWeZhJBVlo4cZc3Js+z5k8I3AZd
         dX3GMrD7fK1lXoYAsGhVqF1ajqqix1lxHyRKJu0nTaNTz83YxpdUyNCnDpdqYbxuh4oE
         DkO8WMIZgQvtnpaix4IldLT33KIXdc86Lo2RABgYgFiYQojFPZSs80Cd10lvohgIHE61
         I0AA0hbk5Jlp/+6LO/zSs51AuAoLf3t4T/7HBGXLkt+xrxx1ddvV8VT9afovMQ13GboO
         eZFw==
X-Forwarded-Encrypted: i=1; AL+hErFOcNJtXb+U+KFpm+UVc7wkd3HlABWSrB8hmWcpAsI747mQPG4ZtwXBtIpFBG48Ksi1eqrBliNSUz75+tY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGEiEn79blB4VqBOXOR3wxkBqISxJIaqhGIdNS2kyUjQ9YxdmT
	mvuPQvK/r6IBU/6NrF9mey6ppnUsM48ukVyTsOaOlcLObySURl+nvCy6n0qpbHMTI/kB5Udp6tw
	o+hb3j83fNpx5NFtf1ukXzjCxMSMZcgSyEvieDakVFw==
X-Gm-Gg: AZFdTZe81ZPqD/WLXHXVeI2P6uzDDuhr9RyZ5VNG7m8elMm3tLauhqrD0f0hHZjg35m
	VmQbfdo3p32NbNv4Tci0iUHUqpidQ9tKJvP5sX09REl+rwutSA+oFwHA8eF46oiXBuFiMUwzAa+
	gQJQJL+gHcpvVx7iqMhzLf3C0GG4UD+4NUEVnmaEuOe2B2BolbIKD3n7Y/+3Qg33ExqV3LzeEHA
	W1ipX7dedVhHKDwtBN7e2aCd/ga+z8ShldLBNnKfvecSfzkCETR/FXEMs2o3BYRHr1KPAlQHsB1
	7LVVrxj1WVJU2CU2yJpKKTaplIzq0IeOKGch+7EQwEqKaPHfr/4Lg8QnPZA0DOD1SzF3roUDhX0
	wITlHMMWwGmvDHgIxxfP+lns6yWQWBNiuBZZqxpBuCVQD/aMochd9c8zgIAlp5um0IfmBCsdAdP
	ffpRBRov04opCWmQ==
X-Received: by 2002:a17:907:944b:b0:c55:a2bc:f847 with SMTP id
 a640c23a62f3a-c5674a79d52mr112905366b.0.1797409992279; Wed, 16 Dec 2026
 00:33:12 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <6b204aeb.f2bb4143.1bef7e.878e@mx.google.com>
In-Reply-To: <6b204aeb.f2bb4143.1bef7e.878e@mx.google.com>
From: Alexey Charkov <alchark@flipper.net>
Date: Wed, 16 Dec 2026 12:33:04 +0400
X-Gm-Features: Aa3M54pQ830Q9mz0MZJQLNbSEk6yfSYmqludUd5nsor4Dyl52w6QssTG_4D5GMQ
Message-ID: <CAKTNdwHmi=3jKMuZBzWEVKMOvSD=zt_3Lde2OdvgjtSTQ_RdYw@mail.gmail.com>
Subject: Re: [PATCH] arm64: dts: rockchip: Fix USB Type-A wiring on NanoPi
 NEO3 Plus
To: Nikolay Vostrikov <anergo@gmail.com>
Cc: Heiko Stuebner <heiko@sntech.de>, Jonas Karlman <jonas@kwiboo.se>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Nikolay,

On Mon, Dec 14, 2026 at 7:59=E2=80=AFPM Nikolay Vostrikov <anergo@gmail.com=
> wrote:
>
> The USB1 Type-A connector on the NanoPi NEO3 Plus is wired to OTG0.
> Its USB 2.0 data lines go to the OTG port of the USB2 PHY used by
> DWC3. R3922 pulls the ID pin low for host operation.
>
> The USB_HOST_5V switch supplies this connector, but its regulator
> is assigned to the separate host port used by EHCI and OHCI.
> This ties VBUS to the wrong PHY. Move phy-supply to usb2phy_otg
> and configure DWC3 as a fixed host without the extcon reference.
>
> Fixes: 6782665f70d6 ("arm64: dts: rockchip: Add FriendlyElec NanoPi NEO3 =
Plus board")
> Link: https://wiki.friendlyelec.com/wiki/images/a/ae/NanoPi_NEO3_Plus_260=
1_SCH.pdf#page=3D15
> Signed-off-by: Nikolay Vostrikov <anergo@gmail.com>
> ---
> Hi Heiko and Jonas,
>
> I based this change on the Rockchip v7.5-armsoc/dts64 branch.
> The schematic for PCB 2601 shows the SoC connections on page 7,
> GPIO4_B5 on page 9 and the connector and power switch on page 15.
>
> I tested the Type-A port on a NanoPi NEO3 Plus (RK3528A, PCB 2601)
> with OpenWrt on Linux 6.18.67 and with Linux v7.4-rc7. Both kernels
> used the standard USB2 PHY driver. A DN2101 enumerated at 480 Mbit/s
> and an RTL9201 USB-to-SATA bridge at 5000 Mbit/s. I tested hotplug,
> SSD reads and a reboot with the SSD attached. I did not test the
> Type-C data path.
>
> For these tests I kept the VO bus active to work around an early
> boot failure. The separate RFC is titled "pmdomain: rockchip: Keep
> the RK3528 VO bus active". This DTS change applies independently.
>
> I built the DTB on the Rockchip branch and ran dt-validate on it.
> The only W=3D1 dtc warning concerns /soc in rk3528.dtsi and is
> present with and without this change.
>
> I used OpenAI Codex to help compare the schematic with the DTS,
> draft the change and commit message, and check the UART logs.
>
> Thanks,
> Nikolay
>
>  arch/arm64/boot/dts/rockchip/rk3528-nanopi-neo3-plus.dts | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/arch/arm64/boot/dts/rockchip/rk3528-nanopi-neo3-plus.dts b/a=
rch/arm64/boot/dts/rockchip/rk3528-nanopi-neo3-plus.dts
> index 26f7aa4fe1ae..24bd7ce98760 100644
> --- a/arch/arm64/boot/dts/rockchip/rk3528-nanopi-neo3-plus.dts
> +++ b/arch/arm64/boot/dts/rockchip/rk3528-nanopi-neo3-plus.dts
> @@ -78,7 +78,7 @@
>  };
>
>  &usb_host0_xhci {
> -       extcon =3D <&usb2phy>;
> +       dr_mode =3D "host";
>         status =3D "okay";
>  };
>
> @@ -87,10 +87,10 @@
>  };
>
>  &usb2phy_host {
> -       phy-supply =3D <&usb_host_5v>;
>         status =3D "okay";
>  };
>
>  &usb2phy_otg {
> +       phy-supply =3D <&usb_host_5v>;

Why phy-supply though? If this regulator only feeds the connector's
VBUS, you can use a connector node with compatible =3D "usb-a-connector"
and vbus-supply =3D <&usb_host_5v>. It doesn't really power the PHY,
does it?

Best regards,
Alexey
