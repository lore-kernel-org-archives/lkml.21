Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501028;
	b=OnReepURR3eFJw9oBj4B2l9iJ2Us7kiCR9Xl66y4qxFowUZ0gjUp/ZWX8HwHnzL9/O3B
	 6Prkv3ziembdDgqb1x+3E4is/AMEj4K/Ao7Hh8wIJ/P7OZK5QAchbJYPOq5mzYGOgqYIR
	 jx9Z5vsKaSBKSO5hP5eb7dfCRh1mAT3E+5jCbHA3fwADeoAIcCbC+Sx2BNspO1WPHmsL7
	 /1HmKPj7UXL8Mx3zJA7jTKgrkUnjYvGCt4QvA0n4RSzrPlJ2lF0Os90uLZijY3dit5Al9
	 f2DngOCSbmZRBl6bDxbWikMKwkawxuUN5qpUTcValymNr8RfFdaHmRxVMB3kyWao61g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501028;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=uzMsUtRTihZgfBlXElW6D/IS+1C2sAulJQfj04MBOjE=;
	b=kq6zBZX3u1CWJGPXWtnA36w3d7WOY9s4iCCyiIdKtUYis1VVynSqoFlMvMFZ0OSEc3PJ
	 7Oc+JGUAbfWUwLFGFHbfVYU2PwzuP+jG60SV7pnf3DTaRBLXTfq+AE0FfhdNG/ZQTCXnL
	 DRdoQDYJoUXqA5iqXoTo4RfpOfUGylsCNt7s/W8HWHoOj5/OdqvYudROdtUJYSJMdc4Rv
	 WAaGPX5z6znOujvuOmO8AMGCDq61IKLr98xZ8FJAVGCz6QHbbrWAGn3US84APvV6jZRSp
	 VM/REUEY5nCHxs02WZjxkanp4vwlYCVXexafe3LvOj7ivpSnH754PHbqSKpjAh4cH4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="a/ELf/TM";
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34F32606A32D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:50:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34F32606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=a/ELf/TM
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso621522f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:50:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797501026; x=1798105826; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uzMsUtRTihZgfBlXElW6D/IS+1C2sAulJQfj04MBOjE=;
        b=a/ELf/TMUA9CUWCez5HhWlOIbNYypZXkmbkMprendKi9ai3Cj3taMHjUrwPme8Tun7
         wrsrCjC5JKK2ltfRK/dAteDy6ccTnVp8eqKwBDWV2n6FuuDa9Iwf6CQgJC/h70Z/AeOs
         smDRS+MeI7kRyF2yXGTIuitVqE0D93ViUlmkqR/AChssa9EA55C9lIomH5lKhaWN1yft
         OtFpC45UbwTS939p1mLwhPvXAx2WZc44Hy6RGxhOqwFEpQy/vZ0WlShkqA4rtr7QNBQa
         KFycvFLJ8pbuA0IZidLZ5CcB/moo0rVDr+RfhUSKvuVTZeSXY1OReFnQBVnH3ic8UxwA
         YMoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501026; x=1798105826;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uzMsUtRTihZgfBlXElW6D/IS+1C2sAulJQfj04MBOjE=;
        b=E8LS25lVa+N/+Ur4Md9eit+zGgy9cwVgyn4PNef4TJhMkoO6qiUHVtY+/b1eFvk/Fk
         3gXvFL2pndWJBx6kgaGHokoR7iHoJczPV/zdx/3piWFdI6J8mbMFzeQILI+PhWJ2JFM1
         rR63W2OsYUZmBfMINvh78vAG5QBoCAw7M5U2syrKxH3LjVMV6qCojuYIcXXv/KkgrLsA
         jxqxc20kRUJLm9Y4MYGBl3n9+kgTomtBPMvh7yIZ9njFcnRVZcqnOHWrm1fWJkb9z1WH
         SGmtqDce5QZEL2D+eDWIhMzTxQNb+cPCiveJibgnzhNX35WRNE0Qh3Bt1vWmhmrw+3fX
         h3uQ==
X-Forwarded-Encrypted: i=1; AL+hErFxjlbOHGZQGbVlL2/qNkppINDITYOobzAXAAIOhtiWrKy6tVFgS1UZ07FDvphN3r+e4hihsABzapLmLWU=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8+f/Yp0SWW6FPmABVafzP+cUxgCo9vEHILzqWIMr1XCtFvoBW
	Puf2Hsvvdb+OVtR9FiQ+E7sJjAE+etGAKiT4Gny+Lshi4XT6lk9G+6EQ9FHyVCVbMJo=
X-Gm-Gg: AZFdTZdj2xQjVdXy+9l46h6d8Fafq5DiwekHWFWM27I3BSKyWwz5vepYd7wlQ1JPgcq
	rKJ5qQAvqDdmTOB5MnMPjHd7ZW433lGaDWYUiN8Pd9eZAPgkKBkr+HPjXUdgAdpeSc16sDP4erc
	cy7EiTAe5j1t3ZyfNsgQUIzLqb36/hAEqCPLbAppXJ8EaQbzFQWRus2IxEqHt55UYUus+3cnAgY
	cFhWECzjGd5yc59mj5Y5nu/nzPESBDxJnkTMOwnYTaC95s4t3K0xRRmnHlq4bEJQZDcUPObrjAT
	JIB5BItPG0dY+foubXLi7luFzbVO1JnxtwEwiwQuUn1ZmIKmn+3XeQ0UDEe7tqqjovGMhrrq+3T
	Tl0m7bIoApdfyaa6N3lhzeKbrg705iGwVVNtVmbgGkg8J15gWpjo+f8IFO8WapbnVuvSlQ+0303
	RgOGBQPDPBBfx6hktfK/P4oW9DbBeHBfekBhiJ8afJULQ6Jmqhf/ErZTH4gI1am2lNq1T5G7scr
	oxjIEXiHAMs70IsjouQZPNj0AEBJrZDju+gFzJqMe29vIHn2mhi+sDJnquyl7jcYv6hofDU3irp
	ctKNM+K4AnmQ+/bsGx+cBRK+pMFUkZPUV4f4zI+5HSTZxdcohEPgB1nISIwKmA==
X-Received: by 2002:a05:6000:2613:b0:492:aff5:da4d with SMTP id ffacd0b85a97d-4eb83cae129mr5659291f8f.7.1797501026525;
        Thu, 17 Dec 2026 01:50:26 -0800 (PST)
Received: from linaro.org ([2a02:2454:ff25:4f10:43a9:ca72:f45c:1602])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41cf49sm10830969f8f.43.2026.12.17.01.50.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:50:26 -0800 (PST)
Date: Thu, 17 Dec 2026 10:50:11 +0100
From: Stephan Gerhold <stephan.gerhold@linaro.org>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org,
	Mark Rutland <mark.rutland@arm.com>, Marc Zyngier <maz@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org, Jack Matthews <jack@jackmatthe.ws>
Subject: Re: [PATCH v2 2/3] dt-bindings: timer: arm,arch_timer: Allow ARMv7
 timer without interrupt
Message-ID: <ayOvyILqoa710rGH@linaro.org>
References: <20261217-arm-arch-timer-mmio-early-v2-0-2e3365a99012@linaro.org>
 <20261217-arm-arch-timer-mmio-early-v2-2-2e3365a99012@linaro.org>
 <sashiko-outbox-274884@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-274884@kernel.org>

On Thu, Dec 17, 2026 at 09:26:37AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] dt-bindings: timer: generic arm,armv7-timer allows missing
>   interrupts
> - [Low] dt-bindings: timer: interrupt-less branch omits interrupt-names:
>   false
> --
> 
> commit 7c0c52f65871d380e893ca37c4e491dbed520e50
> Author: Stephan Gerhold <stephan.gerhold@linaro.org>
> 
> dt-bindings: timer: arm,arch_timer: Allow ARMv7 timer without interrupt
> 
> This commit adds a oneOf branch to the ARM architected timer binding schema
> so that nodes with the standalone arm,armv7-timer compatible are allowed to
> omit both interrupts and interrupts-extended.
> 
> Link: https://lore.kernel.org/r/akKN8EKAOT7GTzdV@linaro.org/
> 
> > diff --git a/Documentation/devicetree/bindings/timer/arm,arch_timer.yaml b/Documentation/devicetree/bindings/timer/arm,arch_timer.yaml
> > index c65e48a155ab6..34364b78fa184 100644
> > --- a/Documentation/devicetree/bindings/timer/arm,arch_timer.yaml
> > +++ b/Documentation/devicetree/bindings/timer/arm,arch_timer.yaml
> > @@ -108,6 +108,15 @@ oneOf:
> >    - required:
> >        - interrupts-extended
> >
> > +  # Some ARMv7 SoCs (e.g. Qualcomm MDM9607) have a functional architected timer,
> > +  # but there is no visible interrupt in the GIC. The timer can be only used as
> > +  # a counter, so the SoC must have another working timer to function properly.
> > +  - properties:
> > +      compatible:
> > +        const: arm,armv7-timer
> > +      interrupts: false
> > +      interrupts-extended: false
> 
> [Severity: Medium]
> Should the interrupt-less exception be gated on an SoC-specific compatible
> rather than the generic arm,armv7-timer?
> 
> Allowing missing interrupts on standalone arm,armv7-timer weakens dtbs_check
> for 76 in-tree ARMv7 DTS files using that compatible, letting omitted
> interrupts pass silently.  It also conflicts with the binding's top-level
> description, which states the per-core timer delivers per-CPU interrupts.
> 
> Existing kernels and other OSes matching arm,armv7-timer fail
> arch_timer_of_init() with -EINVAL without an interrupt, while older kernels
> still enable vDSO clock symbols in cntvct_functional().
> 
> Scoping this mode to an SoC-specific compatible such as
> qcom,mdm9607-armv7-timer (without an arm,armv7-timer fallback) would keep
> strict validation and backwards compatibility intact.
> 

Yes, this is a valid question. I justified my choice in the patch notes,
but also mentioned I'm happy to change it:

> My thought to make interrupts optional for arm,armv7-timer instead of
> a custom compatible was that the timer itself works as intended, only
> the integration in the SoC omits the interrupt. This is somewhat
> comparable to a generic I2C touchscreen or sensor without the
> interrupt line connected where we need to fall back to polling.
>
> I'm happy to make this conditional to a qcom,mdm9607-armv7-timer
> compatible though if you prefer.

I don't think we guarantee compatibility of newer DTBs with older
kernels though, questioning that seems strange to me. Taking the I2C
touchscreen/sensor example again, if I modify an existing binding to
make the interrupt optional, I wouldn't expect having to add a new
"myvendor,i2c-sensor-polled" compatible. It's still the same sensor that
can be alternatively used with polling, even if that's suboptimal.

> [Severity: Low]
> Should this branch also set interrupt-names: false?
> 
> interrupt-names is declared in the top-level properties without a dependency
> on interrupts or interrupts-extended, so an interrupt-less node with an
> orphaned interrupt-names property would still pass schema validation.
> 

This is a false-positive as far as I can tell. The core interrupt schema
already covers this. When interrupt-names is present, it requires either
interrupts or interrupts-extended:

  timer (arm,armv7-timer): 'oneOf' conditional failed, one must be fixed:
      'interrupts' is a required property
      'interrupts-extended' is a required property
      from schema $id: http://devicetree.org/schemas/interrupts.yaml

Adding interrupt-names: false would duplicate the common check.

Thanks,
Stephan
