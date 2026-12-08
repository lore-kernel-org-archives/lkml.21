Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.143
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747843;
	b=yK1gJxBLnrE22AZo2+Wj34PPCw+JTBNMChDRcZc22jHvoJHBjklM8Mmnns/CYlyzFzF+
	 q5Sm3A4WFwIyN/0jWeW1pyimmD6b1alBIfNWbtJ7iY0t2P0jqGmFXkjUKKQCNTLFC5j2H
	 DqaAbbkfqw6MVxaT+TNCMU1mLmyZWrmSThPP7JxaJyTflDRHYqaee5Z5uvNm6+CxyZ7GC
	 K2XjtVGK4szz4BWADS8p8GvlQC/RPqLm1Sg7VZSw+yuolguncay05GhJeETT5r/iX083A
	 dBAPebKxy4ph6VBNk65irMGKxBBoaXH76Itldub+AWxdzwiZLfI1+ihQkSglcCmFnPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747843;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:References:
	 In-Reply-To;
	bh=gIhq6PQVwpOfbWIzQSwNSkccDSJlPv8T5q5jQH26PJU=;
	b=PmwpIZIpiIXi7M4jB95RgOOfXtzzZdVCfBzAP0ORcHq+4TrKeA5EMHzolVRTBz8foO8A
	 hKzbzZg/Je6Re25SL7uRN0mPtOAlQpQpTwLOHeLpX+Rk1wS1KHMj8bTmxC9pW5pg+EAUk
	 cShF+g6Od9RUiDS3WnvaWSG+VDNiTTWVOEXBhIEQ3uuzWps6JVVGi5mX7T1tnnxJ4RwKP
	 EEAZ5ctaKaZ+ni7qTd/67qbCedQ5GBCw8yWdjC8bPpnqktJsz14J7Rpbh4P9XvJv6s55o
	 R3gCDipMUvSEOUaYhLurZm7Ij3pFAVwtrURoY5wTzqpX+JgpgmLbeiEo+/Tm5U6xU8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cknow-tech.com;
	spf=pass smtp.mailfrom=cknow-tech.com;
	dkim=pass header.d=cknow-tech.com header.i=@cknow-tech.com header.a=rsa-sha256 header.s=key1 header.b=HGphNT9O;
	arc=none smtp.remote-ip=95.215.58.143
Received: from mta1.migadu.com (out-143.mta1.migadu.com [95.215.58.143])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F38B606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 16:37:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F38B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cknow-tech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cknow-tech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cknow-tech.com header.i=@cknow-tech.com header.a=rsa-sha256 header.s=key1 header.b=HGphNT9O
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=oyIqPptLVaJmpR+msUbXzt5kb5Fj3AFcJodBPg9Wv4A=;
 c=simple/simple; d=cknow-tech.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796747839; v=1; x=1797352639;
 b=HGphNT9O8OEhRW2R0GcNL7FOuO0Ui8gQwt5TH1hX96XnAFisiAcbirz14JWscSqDg6tgMW/t
 NaV5VnwFRvTk14EXfK4uJCa5OYHCQ+7wRmF4g5XFDJw3tyrMsafwB2GjWqKEYM4U+3z2UU/etuw
 ADYwcwNURJyx++7Tyc4w/sZYAIQ+2fEd/3fgIX9P8o2dpEeXpc+0RmR9ocjA4IyLvflq2Ma2FS4
 AlsiK9fgSmNIWa6Yc5aMwZNb6utbCGVvX+aDes9Rms+H4qx9D1eB7GlI6G/qZ28vrd64sgguzRy
 BS5epozvl5lu2MxNzHryHgkUWkFL4eVzcrr/I2nNmgyVQ==
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 1f7fa42b43066cf6;
	Tue, 08 Dec 2026 16:37:19 +0000
X-Mizu-Trace-ID: 1f7fa42b43066cf6
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 17:37:17 +0100
Message-Id: <DNFHY9NB0WFJ.3R57R3HS33KI3@cknow-tech.com>
Cc: <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>, <shawn.lin@rock-chips.com>,
 <diederik@cknow-tech.com>, <michael.riesch@collabora.com>,
 <heiko@sntech.de>, <conor+dt@kernel.org>, <krzk+dt@kernel.org>,
 <robh@kernel.org>, <daniel.lezcano@kernel.org>, <tglx@kernel.org>,
 <detlev.casanova@collabora.com>, <maz@kernel.org>, <david@ixit.cz>, "Chris
 Morgan" <macromorgan@hotmail.com>
Subject: Re: [PATCH V2 2/2] arm64: dts: rockchip: Add timer node for rk356x
From: "Diederik de Haas" <diederik@cknow-tech.com>
To: "Chris Morgan" <macroalpha82@gmail.com>,
 <linux-rockchip@lists.infradead.org>
X-Mailer: aerc 0.22.1-1-g4d019fac5ade
References: <20261117172842.65346-1-macroalpha82@gmail.com>
 <20261117172842.65346-3-macroalpha82@gmail.com>
In-Reply-To: <20261117172842.65346-3-macroalpha82@gmail.com>

On Tue Nov 17, 2026 at 6:28 PM CET, Chris Morgan wrote:
> From: Chris Morgan <macromorgan@hotmail.com>
>
> Add the timer node for the rk356x. The timer is present at the SoC
> level and is register compatible with the rk3288 timer.
>
> Signed-off-by: Chris Morgan <macromorgan@hotmail.com>
> ---
>  arch/arm64/boot/dts/rockchip/rk356x-base.dtsi | 8 ++++++++
>  1 file changed, 8 insertions(+)
>
> diff --git a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi b/arch/arm64/b=
oot/dts/rockchip/rk356x-base.dtsi
> index 7e23f6983448..3c7178b013a5 100644
> --- a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
> +++ b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
> @@ -1389,6 +1389,14 @@ i2c5: i2c@fe5e0000 {
>  		status =3D "disabled";
>  	};
> =20
> +	timer0: timer@fe5f0000 {
> +		compatible =3D "rockchip,rk3568-timer", "rockchip,rk3288-timer";
> +		reg =3D <0x0 0xfe5f0000 0x0 0x1000>;
> +		interrupts =3D <GIC_SPI 109 IRQ_TYPE_LEVEL_HIGH>;
> +		clocks =3D <&cru PCLK_TIMER>, <&cru CLK_TIMER0>;
> +		clock-names =3D "pclk", "timer";
> +	};
> +

On both Quartz64-B (RK3566) and NanoPi-R5S (RK3568) I get sth like this:

```
root@nanopi-r5s:~# cat /proc/interrupts | grep -i timer
  11:          0          0          0          0  GICv3                   =
    30 Level     kvm guest ptimer
  12:          0          0          0          0  GICv3                   =
    27 Level     kvm guest vtimer
  14:       6468       5630       4939       5619  GICv3                   =
    28 Level     arch_timer
  15:       1684       1379       1502       1342  GICv3                   =
   141 Level     rk_timer
IPI4:        375        585        679        586  Timer broadcast interrup=
ts
```

without this patch, there is no ``rk_timer``, only the others (109 + 32 =3D=
 141).
So feel free to include

Tested-by: Diederik de Haas <diederik@cknow-tech.com>  # Quartz64-B, NanoPi=
-R5S

Cheers,
  Diederik

>  	wdt: watchdog@fe600000 {
>  		compatible =3D "rockchip,rk3568-wdt", "snps,dw-wdt";
>  		reg =3D <0x0 0xfe600000 0x0 0x100>;


