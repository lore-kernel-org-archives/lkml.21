Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797120662;
	b=k4bWTLsHFkyC2s7zKHvlwMZqIwbB2j0xUGx3IFc3fltCh6uUE0s0/5RXQvBFh2xOccJ2
	 bvwl4MWT7aNpM7AI27iTZCH3q1TUlZfeUfmPrW4WmFSWFcpbAzjZhW3rT/NleRS9nAZG0
	 tc1PtfFOfWF8vK057eYLn2dqzNChsgYsVFqobogT7j3QgB1hCb/pWzyaAJoNMFZ2tWO8l
	 ZsogOT1lTSxGFo2n3hmXY9SGjjQN6K8sb7WmU2nz27UFg3LozrjWHdbXxaXSnhjYyPoHX
	 +RtjZrc7Y5w8F4hHGYe/ABDeMisyy2oyfeoPyxUiFLzI8ZRbmtPqFlpIirX/+5POE+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797120662;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=I7OpKlg2KEjizT33XRCqMYtbTEbDZJ+7RTD9pEPm3gc=;
	b=N8yPEx0PmiVIhwUX7o+HqMSVwRUJm69Fzt9qtw/PjL3QG5D/ZdmnbkRmiiUGvyzQth12
	 V5/MqJpIPTt5WgiIOvmGNhKeKQZOGyS9zg5YXuZzUJX57RQBowtLtbaSydTeeNtROUY3d
	 vSWFqSDw2y3pYx81z+VdVxi7iFbyoAv1XqUSTqHy+ShzGSivPOuGnDHNpj8JeVaq9zDje
	 W+vHcYzBOxXyGAg+GeJB/HyAxpsF8/jY3toBzXU5R7lcR08tKPTnldEaQcM29YmYJxSeR
	 8Rk3gl1u81gWC5NndBqlHDYu3CjbAr6ai591dhbQwHe5536gutDR+F4Q2XtOVhEzjgw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=CmHzteGu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37E5E606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 00:11:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37E5E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=CmHzteGu
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b502b9b702so21830497b3.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 16:11:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797120661; cv=none;
        d=google.com; s=arc-20260327;
        b=f8Jklk4W3JOCfLes9jWru6XC9wAx2dtu34pqJIxMWIqv0+p+M4W6OJIuEEba+0rNYp
         eC6Ck2RiXm0Ab+9/wO0/oeJPHoH6x/iyCcS8hj/8PrjlweaNWaARKv1UGES8WNIlus/5
         4atO5QicgqrGIedjdWJ68wJPA9yYTwzPjghUaCKBMEKDU/riBSB8B44SzVHL24t2F08R
         cZOhBilBdLxm7pyu78J+6RG5Rf74VJp759CmIZLRFBUN9LKcKTLDi68aKAa/6rMgNXYh
         S1LnCfyuykQiF8s8mcVs7m/VfQqx5RAobMjaZ/P41yRCjlqlXOMcBDih/ZHZTmPg5ms6
         Aeow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=I7OpKlg2KEjizT33XRCqMYtbTEbDZJ+7RTD9pEPm3gc=;
        fh=JWoAa3eQbaWbOiwOQhvSaNXm7yYbL7ZuD1VY6eLhUDk=;
        b=WwqM/t8oB7ctR9LH9siBV6b4q+SSZuHDmKqMIXiLlABBRrA2axQhUqPR7r0XDVCv7Z
         nMf3+yCuyo+4kgu+dGiFlti2EWHA1XlSdmrlKvflgeuU1mCyxBsZLPcn6Y4fQzBEJyEm
         8Hh6XZO6/NUbKQevLvJSV5H8D4nxI2zJwXSbf5LIKW0gDECBUVStsOHeFj/W4nhvegwG
         Qzm/YG/f25SIDmgOvh5xR3IQHMZlDqjgVihcDYwHg0+IrL3SJ6MK3P61U0DMzsMAOYSG
         cObmS2h+AyEmYakRHc+a9vzS9Gxo2N2RVL+TxcmtdkrXbKdlRtLOyqzHCI72xi2WocNd
         LR1w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1797120661; x=1797725461; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=I7OpKlg2KEjizT33XRCqMYtbTEbDZJ+7RTD9pEPm3gc=;
        b=CmHzteGuRel7FlcJ1aFSzECxPAZTzusePTp+1PoMGd6eyeJJO6DwI6ZrksLDDjFgs6
         HvMpcbQSmo79A2c3/Lj1ebt3iuNet+U1Ity5BDJSBGm0wZEC367jD5f0iIKg89pLH59j
         onr4xi1/UQYErvEcWqNCCogWaZwjh0R/sar6AHsh1KGP3WKNMl42SIrAsbWIrJcP1NFp
         ed45q98M5Iki7leqDXWAcFcgsCDHN6EpEimI1B7JQbicVd4gSXKSBLbq+qenVCiO+O2z
         P0zVXHUd/2WY6oBWBIaJ6bQGZtmqTJqPkXJqk0H63JzOSXrfi+/EVqL6EXzcPYTUGy0g
         U10w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797120661; x=1797725461;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I7OpKlg2KEjizT33XRCqMYtbTEbDZJ+7RTD9pEPm3gc=;
        b=tE9ciYCADuH+GLtZVNhowZALzjRA+DoXM0/su8wAV1R1CjlpzMPoK9kIU+14L4kgOi
         Vix0Vft6oh+iNMRezxR1PswRiFEq7aV7u8TX8y3S1yjmKYyHoomnuyphyPnK/iPnhANS
         w3w38Dy4u/cAUb4AeRZuK7TnExAruc5O/KFa7PqUVlUerZR4xRPTbWIfJnhx1t11BCJr
         MLKuH1WDkRn6T4nWUq2fHMHqBEv3ezGDCG4XWRjlQaaN4pKyxI0SGAfKddlhglFVoF5D
         F9j5sO06cmb9pZ5J3MakBQJdHGom7xp5zjdM7jwHiu+mi7vWzgJs6CTZ9IPd1hueTLDI
         Ef9A==
X-Forwarded-Encrypted: i=1; AL+hErF0faOSO/NbWUVKVGPC2fgR5JqOv689uutFvJl+dLxqpQSAU294slzNQgQpzFR0l1AmweVcIgzEMFDr9CY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGdW88BJIHRK9T0KZWZB3MzCveEqImeZB4e10cAQulJGDMKTE/Q
	DdnvRoWXJLEODTxFcm+F13cHXOGF0/j+my/xWSC1bd+iX4QnJsGzL1O3VClnOOXFfCjrXWs/FzN
	BpkrI0Wh1FbeA+o4sq8nClWyu0urpCOY=
X-Gm-Gg: AZFdTZcAqwE7g6quS3TNPU/M7eIDjmQKZ8BGd5dUzzcV6gpCNsRDo69MuR0RUQcr7fE
	MFduavuAsQ5t8eKbyLhPHLKJ7DjLFOEpYN/6xfpxs08mtkzaCtU0geKjlkAwS1Hjb5uV8k3l9Ip
	S5ov5H0C9dS5SWMqJkCo92oDt0kXVLno+tioknatwnuC5955wtMiqn+a8Rsuxn+QaheMTT6lr9Y
	VFxey1l0QAyKkQE0kddocCqwCVkScdHV+xhkUnp936UE3XX8OEOYjB0uT4QgEQiR+lpt4KHDJWa
	yrnG5lE8HwvxrUxCp52ZLvsGNRT6av/WOP7qbYC+Lw6LoUI8avLwK359cx533qO+EgKmk8R3bZH
	erLHDr0RDZG0qYKw/fKwj/GTmjWTQDKwCiWQP+oumwX5JkFelcYqoLan4+rPLQfnWSxx9ZQ==
X-Received: by 2002:a05:690c:6d81:b0:8b1:368b:391f with SMTP id
 00721157ae682-8b772760955mr11136917b3.61.1797120660667; Sat, 12 Dec 2026
 16:11:00 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-meson-drm-create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr> <20261201-meson-drm-create-hdmitx-phy-v6-5-5ccdf57a6cf5@aliel.fr>
In-Reply-To: <20261201-meson-drm-create-hdmitx-phy-v6-5-5ccdf57a6cf5@aliel.fr>
From: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Date: Sun, 13 Dec 2026 01:10:50 +0100
X-Gm-Features: Aa3M54pH6cKjaepHrXYnZrWUbFekFUpT-h89r_ytCVZsFn7RqKchrjKqAjqiEbQ
Message-ID: <CAFBinCD0DrA_pb8gGDSdNKDHDbXfUYG1eo0Si70pdFY7tfbaoQ@mail.gmail.com>
Subject: Re: [PATCH v6 05/13] phy: amlogic: meson-hdmi-tx: Add GXBB, GXL, GXM
 and G12A support
To: linux-kernel-dev@aliel.fr
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
	Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Ulf Hansson <ulfh@kernel.org>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-phy@lists.infradead.org, 
	dri-devel@lists.freedesktop.org, linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ronald,

thanks for your great work!

On Tue, Dec 1, 2026 at 9:13=E2=80=AFPM Ronald Claveau via B4 Relay
<devnull+linux-kernel-dev.aliel.fr@kernel.org> wrote:
>
> From: Ronald Claveau <linux-kernel-dev@aliel.fr>
>
> Extend the Meson8 HDMI TX PHY driver for the HDMI TX PHY found on
> Amlogic GXBB, GXL, GXM and G12A SoCs. The PHY is controlled through
> the HHI_HDMI_PHY_CNTL0..5 registers of the same HHI system controller,
> but differs in the analog settings, in the CNTL1 enable bits
> (FIFO enable and FIFO write enable on GXBB and newer) and in the
> presence of CNTL3 to CNTL5. On Meson8, the PHY node is a child of the
> HHI syscon, so the regmap is still obtained from the parent syscon.
> GXBB, GXL, GXM and G12A are instead probed as auxiliary devices
> created by the meson-gx-hhi-sysctrl driver.
>
> To support this, move the Meson8 hardcoded values into per-SoC match
> data (register init values, rate table and maximum TMDS character
> rate). The TMDS clock is now only requested on Meson8, the only SoC
> where it is needed.
A while back Neil has shared a diagram with me which explains the
whole video clock hierarchy. I'm not sure if I can share it, but in my
words:
- HDMI PLL is the root of all clocks relevant for video signals
- the HDMI pixel clock is derived from it (via OD1, OD2, OD3, VID_PLL,
VCLK, ...)
- ENCP HDMI feeds video data to the HDMI controller
- HDMI controller creates TMDS packets
- at the same time HDMI PLL OD2 is the TMDS clock which feeds the HDMI PHY
- HDMI PHY receives the TMDS packets from the HDMI controller and
sends it out over the wire

So my understanding is that HDMI PHY's TMDS input is still present on
the newer SoCs.
That doesn't mean that we have to use it at all: even on Meson8/8b/8m2
we can omit requesting/enabling it since it's implicitly requested and
enabled through the HDMI pixel clock tree.


Best regards,
Martin
