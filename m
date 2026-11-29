Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795995002;
	b=sjvfjrTfVVCMxRC8coq9TeT3ndZOEBnI44lv5mzD0WjVclP9/MqIecggmiXVWQ12C/U0
	 fmP4ByWCXKHd0EZDzLgN6gppoVq0atn4IReE8ntp5fVa/rIFnrjiwIhwFgq+o1vWILG3c
	 bdXxYDT1tMQA+M3eVPQOYBtCa0Uef8DJXIXU/gkf6h6p5F1L13oMWCMl9cTsHLEoMlAVn
	 wG+i3uEkRI/qQhvTZgbRt6ShxpzOrNwtZ5DVz2dzb0yLAKHQDQzZemO6dILJfFhDMH0aO
	 bAebNYumNSqcMrNytQ05pDfRFQTUADt8cz1URWM63dsD0rkhVxlkHjpR0DPdmKiQARQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795995002;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xkQ/w8bDc427BFy4Cqsq1Zn0v7yjG7r2sHfHcBhCjJM=;
	b=y3DBc3kqiuS+Jm107S5cQFy2jLggA2ENPxxRSGfj9cFpSkzxcCV1rZk2EK26bcty3Srg
	 oSLUyeMpA18QJ+J7ymm8XDmhwy1A6kWWt1VeEnMAVMzSoisDM5FNxseqis4viTUl3Nb6g
	 UpAthSFjemj/3g4jgUE8hgDG9/USbcwKzw5sNe/m4mAfQBjZlMvPDAEspg8Ow/P+7+nOJ
	 TBw/toradLY7lGnZhukrlxooDVYi43QJ+BInrDnba9wfkXfU576oFuAttbODVp7v297sF
	 5EgAb10O7uPSF1ZJUCEQRS51qIDRKPnHUYr0lPtj8RgkpJSshnLfMf0SSUGBNZ1cSfA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BuzP3w97;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00444606A325
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 23:30:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00444606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BuzP3w97
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b40f4d4b5dso4211902a91.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 15:30:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795995001; cv=none;
        d=google.com; s=arc-20260327;
        b=Zr8rGfXIrJYmJbkucHgjNGZKtkyqMumqhruFdE+5uIJd3szgJrO18DfrKuzVmJHEZG
         nN7zPfUzocMDwM5/5SNyyVMlx3+oARLnjGqkKWFJu5A40O+0Ehl6hkx/V0BTWuUIw+Zm
         /+1wHo4r0qpmVpayTsfR580ENwuK7HV88nhHIHLNTSO1o7LQ+eLoddhmpp4scGNVkOJj
         tfFWzOzD3RYHYK4yRbleaa8qfVwuMahj4vUnTKikuH9icgMyfCy/UZ+id3wecVmyofvm
         qOo911hbNh592HZ20BuIU5ry0OHqpCz9u+A6u0U2Lz13PhCUlcYzoTErzsu4iwYxIM2N
         TaBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xkQ/w8bDc427BFy4Cqsq1Zn0v7yjG7r2sHfHcBhCjJM=;
        fh=SYaD41tY/Vjw3rd3tnffOXHXZA9fABlRC0wb9dgCaTI=;
        b=F6s3MK8AQMVphhGBb5JrjVxyUEsfSq6zB2soqZ81vr01yMZtkodTnYBC6Oz0JdO3tq
         a/LkuNs6yUr4WmwgOn82V0B3EcnxRXXqiVocBhujzzhkJpxnCavENYVGI9s9f13osnzv
         9oPnGV1W2B8x9WNRqIxuxIFfpAslIWvm4BUici6u3AYcMhLLtUTOb2/u3NBoq0VHXwVQ
         MUTyjOK+jaTsbgsFUnYWRabbMr1CNDA1WlShymNRdKHSokzkqCkxAX3ndwxtNXJpWX5x
         XPCXn0KhT0us7QGYOZFKlnLb1PBgpO+XBd1VF3AcNOQyOtb+B8u8oOzGKvcnmEXdJk4O
         iBIw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795995001; x=1796599801; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xkQ/w8bDc427BFy4Cqsq1Zn0v7yjG7r2sHfHcBhCjJM=;
        b=BuzP3w97GMFVl1PCtxnjZlvPkGnFhCbg/C3V1YRLk5BTbk5UeWCL3l8aFr+159XN6C
         isUn+bYKF+tns2dtPGeC8MX9v0E74Ypic0yG1XKuzFmFjyt5b4SPnYzOXMti7lX/N7Zv
         LJhgMu07LPUye6laJsHjzpEl2DeRUTA8Avz/50lMHviRWk8f0FHKtdqLt0PoLEjksG+v
         xaNAzmLQ2hYxD7xvwXwSQahFJqVETy+p/KrTheRWp9VMI8n5AhkNiopgFMqlK4Ajys90
         L++7nNjuNE+J0PZR17hwTF779Wr6EKTxYAQL2f8vXbguvaEXlspZzAxEZm5cGtWDSm2e
         N/HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795995001; x=1796599801;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xkQ/w8bDc427BFy4Cqsq1Zn0v7yjG7r2sHfHcBhCjJM=;
        b=sWrAItLbpxk25aPSMIRHOD4N8fjrpeI1Htp/ZSbionqwAfK7/caBnJR1g9yVLJm7mz
         9k0O07tB8U9ZpbjnGhRmGDC/10Y7hWlul+OohB2q9cbvLutxWmj60vPEVytLynPd7N0G
         KupNrsije06x1hom5eVKrGxbbKLvtOX4AgArHqVx+YIaEhdTuZwcHfrkD5gvq68IC95v
         wchIIKT1l/5U4WgjRmWfwYp92LjmJL4RaYD11LRY6zypMwWdLY08tQP23cLp7PmuVgyS
         Ir+XH/GEsDhRKQ8XFO56OXYbxdF3cMhDiJkz7Qfqlch0h3F1OALg3vGCI5SZ0+rNo9yD
         NMEQ==
X-Forwarded-Encrypted: i=1; AL+hErExD2/fC72i9LpYSODanst1MyU0GFdYZIMJ9KUtHiG8/iLoa2pOAWJK1bGGfSKy++NzuCGKrxAvXYs94lM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9uc+6/NcqzluPG2SwhLMuVMl8K5H93S6Of0HyjgUjt5dpO8iBA
	EYpBIkn8enWzwqOz/gP2Lg5MuykB14Ie9PRVTNK/wvggUPF0cEr6hAMBBwScQWJ4iS1/pcAoLpS
	BkwJ0A5im7AURg+tr/sa7dhI50Qi3LtU=
X-Gm-Gg: AZFdTZdscSjLRSywsDIsVRXjDKQYdb6XMfh+reoOEi88Pg5Zhh1dT9q7hKeh9Ja5Egl
	N0mjPAGjuHFkH9JwUjZ/AspNpDPTnCYpgGQTa4d2SCzbGbF9u3BGmag84V7+QoS+wudLU1DT5ap
	JKRvovLzveMCzS+vcUsV6JV0ocxAi2u71g2F4ixvkthuV+VXTypCqBMbBXEhbppRgWWhZubxfdF
	M2K7Jvn8T0TNEB/1Irkes7H1LXrV4JbL/bj5K5blfTL4QVP60RFYxw6unAL9m4LdDfGd8fPRs7H
	iWrV4YFsGW1/ZtHFiCC0madBk5hMecg9+1rQA+jwX+y9mUVySeGw3GX1HAgb3YacQMI1UxPCIL4
	dXQmPYIfK2nDI5Ddm4bG8TjKYRZ7NtMpEDFqS3P/3Ic1OAPPp27GG
X-Received: by 2002:a17:90b:3148:b0:3b4:9a2:9a45 with SMTP id
 98e67ed59e1d1-3b41c92eb40mr33738585a91.45.1795995001266; Sun, 29 Nov 2026
 15:30:01 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124215048.42074-1-pmazzini@gmail.com> <20261124215048.42074-4-pmazzini@gmail.com>
 <1eb33e7a-38ba-43c1-bf8d-477d75071e7a@arm.com>
In-Reply-To: <1eb33e7a-38ba-43c1-bf8d-477d75071e7a@arm.com>
From: Pablo Mazzini <pmazzini@gmail.com>
Date: Sun, 29 Nov 2026 23:29:06 +0000
X-Gm-Features: Aa3M54pi1yg-loozNxx8ThrV-hhdP2rvoQcAu6qc60Mg9aWbfdqQZjPkvGPYZyc
Message-ID: <CAAxh=jvRgZMXVNQXiYU7QtcwFKn5=KcnU6W0wgM1B1n39OHt5Q@mail.gmail.com>
Subject: Re: [PATCH RESEND v3 3/3] arm64: dts: allwinner: a523: drop the PA
 GPIO interrupt
To: Andre Przywara <andre.przywara@arm.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-sunxi@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On 11/27/26 17:11, Andre Przywara wrote:
> I think that deserves a fixes tag.

Fixes: 6b81aa0c8a4f ("arm64: dts: allwinner: a523: Add missing GPIO interru=
pt")

Thanks,
Pablo

On Fri, Nov 27, 2026 at 5:11=E2=80=AFPM Andre Przywara <andre.przywara@arm.=
com> wrote:
>
> Hi,
>
> On 11/24/26 22:50, Pablo Mazzini wrote:
> > The PA IRQ bank is not implemented, and the driver now numbers the IRQ
> > banks from PB. Drop its interrupt.
>
> "the driver" probably refers to the Linux driver, but DTs live in a
> different world, and are independent from any driver implementations, so
> this is not a good argument.
> The real reason is that the binding changed, to only count implemented
> banks, even though this is not explicitly stated there.
>
> > This reverts commit 6b81aa0c8a4f ("arm64: dts: allwinner: a523: Add
> > missing GPIO interrupt").
>
> I think that deserves a fixes tag. Backports are somewhat questionable
> for DT patches, but it helps for U-Boot, which would import tagged DT
> changes only.
>
> > Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
>
> The change itself is fine:
>
> Reviewed-by: Andre Przywara <andre.przywara@arm.com>
>
> Cheers,
> Andre
>
> > ---
> >   arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi | 3 +--
> >   1 file changed, 1 insertion(+), 2 deletions(-)
> >
> > diff --git a/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi b/arch/arm6=
4/boot/dts/allwinner/sun55i-a523.dtsi
> > index 85ef492ffeae..fc4d714a96ea 100644
> > --- a/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
> > +++ b/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
> > @@ -129,8 +129,7 @@ gpu: gpu@1800000 {
> >               pio: pinctrl@2000000 {
> >                       compatible =3D "allwinner,sun55i-a523-pinctrl";
> >                       reg =3D <0x2000000 0x800>;
> > -                     interrupts =3D <GIC_SPI 67 IRQ_TYPE_LEVEL_HIGH>,
> > -                                  <GIC_SPI 69 IRQ_TYPE_LEVEL_HIGH>,
> > +                     interrupts =3D <GIC_SPI 69 IRQ_TYPE_LEVEL_HIGH>,
> >                                    <GIC_SPI 71 IRQ_TYPE_LEVEL_HIGH>,
> >                                    <GIC_SPI 73 IRQ_TYPE_LEVEL_HIGH>,
> >                                    <GIC_SPI 75 IRQ_TYPE_LEVEL_HIGH>,
>
