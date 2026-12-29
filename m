Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.133
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798516012;
	b=xotZ3ZwqWw+TQatbTe+l/4KP4yxhZ7N3+Yr39Xch/yygQ9F5HsUUCWsKRK8pERGDDDad
	 HSj0Oms/srgtsvKY9+9oiGx4ewPkuYwVTYfMiis7B+F39Jy6n6JddiYZhw++13J+r0gPd
	 /3cYB1CFXAz5ua0x+FvNeNDPagf4UIRrXPrZrZWTxKSElfYzWEaCQeIyBzXusF2St52e3
	 99uS0br2Z5Uy9kgklM2tJdLXeV7uZdcvioTlzI/ZWoQJ6IZun+NsgrBknvUjrxQi4FZk8
	 fJHAF/fVE9IoQUgFoYVxpDA51HLqzYemI2X/wNVQvRPkv3gcmOWLmtRAdf8xYamZYcg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798516012;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:In-Reply-To:References:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=S7Se+4PrdBEdGn/KIH+pLfcFZkv5kAHZl25Tv9Cik2g=;
	b=BS37YxXEvd6APrfeVOPChdCx4LRUPFbpYrqZL0Yqj7zkjY1nqrZIAcgbj0RAEuYZ0yhm
	 Uc07lpJqeruXFguYtxKD/a+O5YcHzYIz5h4edkXZjYLdIlC2c5gL9/hkGP76VwRLrN3+n
	 YAVk7flK30b5dPukPmZD/m3yX4u1Za1iZ0J2gkYNsUwR1WsKoOq9hgxMKYJgdVuJ6Ye+b
	 7wNs2AzXAGFaf/6zmU/HT0BJa2ZoO6EdO7OAOiWFY2oKeR0x+JHP7DGDAf5eJPXN0xjXH
	 S1hA7RltFZ3VaN75lEDcR24QEKeOsVCoA7nTQTB5nFGhYjw0JJxIybQoIgNel54hXCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pjo0qO2T;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.133
Received: from mail-oo2-f5.google.com (mail-oo2-f5.google.com [74.125.231.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BCA6606A330
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 03:46:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BCA6606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pjo0qO2T
Received: by mail-oo2-f5.google.com with SMTP id 006d021491bc7-71e107c5b58so1903489eaf.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 19:46:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798516010; cv=none;
        d=google.com; s=arc-20260327;
        b=HbfnvmkD0U00TPOSE3sNb1Zq10JjpjoyV73tJfP0D5MpcZ4lHRoG8657HPoinMs5lB
         qJjvKdUStoKE5py42KppdMxpWF1uU1RIb01za38RKXiBGO3plWnT5Cch/JlZKLhkvqTn
         HHjqcY6bC1MtJHTitnXC9Wt9niLetGJAiRAJQbz4nPCU8pRdB8AygwAKE+iHi6gf7xI1
         V2F28xR6Yr+02gRy50rGx0gsjCQvuKmBhbmGWdN0BXuy9QSrnLJOEI7BTeNhbNXbxQe5
         SyWK6SweeuwDWmKSKkHnDYI/FlKbIezNf2VGSe4ZSHIpAcW5wDHcReLYJz9wCwSemJ1v
         lxPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=S7Se+4PrdBEdGn/KIH+pLfcFZkv5kAHZl25Tv9Cik2g=;
        fh=83p8UjgROY0LitFKEfbMRTEQIBDWGlA9ucVEb1DBUIo=;
        b=Jks/taZWArwQZZghHXLJE635RgwdRWEc5yN8vKwsPYBIo+9iPcdlZwiGNtIyEli+eW
         k1HJ5HHchC0nNp4ORLkR6sUKDCmrfezu6TkTIeD2jTJGsrNe97WB+X7C3aCAprUACOQ9
         OEaeRQJd9RI7R/QXSI57yLhvnBM7uX49brfusYHX/SYHvbfKlcFZ7Uc1gtBdGhy5KJIA
         MxnrZk2A4penjZlTYJ9xiPf3hV+iVVpaqHeJliPoCxvHBW11B/W6eHMfbgbtLyfAoykF
         pqBK6on8yEfGwKOsL7eHZX6LYI8Mj+BQPPXVkZ8xP85bR8DjUjXOj++pUtADn9qOAlxB
         Vyjg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798516010; x=1799120810; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=S7Se+4PrdBEdGn/KIH+pLfcFZkv5kAHZl25Tv9Cik2g=;
        b=Pjo0qO2T9gtdH00cUFW/lZ+hMsx/PZtUO8ufJDpGQ3XJ8ou2oy6d50PzI0/nTDF8Kx
         QtKew6VMByfaOsSiMABDZ0FUsbajB6+fo4pU6Dm43cX7/zRKoj0A5UXokKWBl7VP1Sg2
         Jc+9W2/ndH7UChzAdJyvQz16hTs/fNV2VAa4l7KAP6/9Vz1X/PmLqlBPSRvnudWHLAfj
         7HnuYS3alPa7uzCIZ8yXjVv3z6Cqu4BlNv9VRBJuG7JdP9XCmxG1X3v7Ntdw8ZOly9f0
         E7gMr9pNNOvLtSY1l/gyZPDDmNk/uHYpA73W3QlXhUeTLF0qeD+Jh2951cw6pArxG1XP
         GA6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798516010; x=1799120810;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=S7Se+4PrdBEdGn/KIH+pLfcFZkv5kAHZl25Tv9Cik2g=;
        b=NwHbiM4rjz90rx/tYGGGDJaKcwULwGDkWZu8BBRhIP9gHTCzG84qbzI0U7swbcUaxt
         8Ru6ug5uGoiHth+yPWGcIF77EIOfiDxIEExGAnPVViDTusXNPq6mMhZOpTHOk/5MDeTL
         tErTUalyzjdmUk7OdCONZfNbbxQBgIblTDWzAQLmXjKkKUzpAONqBN+iaXtYVqzN/OT5
         9bA/fIs4hvt2MmCCq0fciDeK91wJ8bNT7hXrXM7Sbbbvt1o3u3/7f4N9c9gM2q7QQE2D
         zaO/qAEIB+inw4w+dhV2oYeEStc8mIHnNr+7Z9cXWGfjQRb8NDmOjCtnDRghEjJ1I7xU
         qgbw==
X-Forwarded-Encrypted: i=1; AL+hErGLsnkyY8EzdMshZRRF/MBzrUJtshezU5RNheaHqVXnS3lahdLarZ3JRiNPvjEqsw+g3jduJuK9Qs19h2Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQ+K4+DPGuguWrVJEm8hjoxRRQ4arZmMEvJQFPSSPSTJvkH+1+
	Zhw1AG9hpcqyBXgpTQIJzJH+L5pHnGcFQIh3+lC6P9ZaHdxmrRlT1n4btgDXNcb8AUv5V85UmKS
	3qoHC5I/nU0RUD5djm7+wi1fUjiN45hs=
X-Gm-Gg: AZFdTZfsHulZlresk+ADOzg5F+mIjLUPdqJ8NZaw80LXDPDZmY3nH7uYdIAPx3qctM1
	XGuvHRXBDhx7bW2inJL92qyRYr/ml64Q9L8WDlPZ668nNZBIGceTImKwt50skcVZdrm8261pCgy
	1DwKePE+/xmPTvtNQdwjGR7tK23r8gD7Sv2sByOloSsfZOfHSjt7JUXTNfydTc7tlHidqlckqXY
	lN5hjLJjXILKvQvksBCQA4jDftvgVSY1S+gVVBCjlQy2G7cMaMDw/jGgvWTXG1tBhtXSKs28H5j
	chlL6+uekRCusFi3+BLGg77J/HrHaJXJx1hwuegNcsUXwl8QPxwrnEe4bwb8/PY3tnxS2AiCsuw
	za+pqkqTdH9YQE07K/+OQJf+4Z6YpbU1tCKIUBONTYxFpfAHNLA4ZY/NN
X-Received: by 2002:a05:6820:5711:10b0:715:21d1:b81 with SMTP id
 006d021491bc7-73ac85476c4mr11736938eaf.80.1798516010464; Mon, 28 Dec 2026
 19:46:50 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 22:46:47 -0500
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <31d99bd2-4d22-4de4-b799-d218025a77c2@kernel.org>
References: <20261226-mfd-exynos-lpass-exynos7420-v2-0-88eb74fe39b1@gmail.com>
 <20261226-mfd-exynos-lpass-exynos7420-v2-1-88eb74fe39b1@gmail.com>
 <20261228-deft-neon-cuscus-84ef8c@quoll> <31d99bd2-4d22-4de4-b799-d218025a77c2@kernel.org>
From: Jiang Tianyou <jiangtianyou189@gmail.com>
Date: Mon, 28 Dec 2026 22:46:47 -0500
X-Gm-Features: Aa3M54pyi9Q_50Gf2upS_IHq7WU9EAKoXHWSIvWXOl_AtxVaxSvtcyvee9YrL6Y
Message-ID: <CANiBRxc_UueC=EJP=eQG9c34b_+93MeO8+PVKJJoAhVvjZDvfA@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] dt-bindings: mfd: samsung,exynos5433-lpass:
 Describe Exynos7420
To: krzk@kernel.org
Cc: peter.griffin@linaro.org, s.nawrocki@samsung.com, conor+dt@kernel.org, 
	robh@kernel.org, lee@kernel.org, krzk+dt@kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	alim.akhtar@samsung.com, linux-samsung-soc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, mfd@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi Krzysztof,

Sorry about the confusing wording in my previous replies. I didn't
review some of the AI-assisted text carefully enough before sending
it.

I've gone back to the stock G9209 kernel and DTBs. You're right that
the missing gate in the downstream clock driver doesn't tell us
whether SFR0 has its own clock.

I could identify the DMAC and SRAMC gates, but not the SFR0 clock. I
also found that the downstream driver enables DMAC before all three
resets (MEM, I2S and DMA), not just the DMA reset as described in v2.

Does anyone have an Exynos7420 TRM or a CMU_AUD/LPASS clock diagram
they can share? In particular, I'd like to find out which clock feeds
SFR0 and whether the LPASS reset logic itself needs the DMAC clock or
only the PL330 does.

I'll hold off on v3 until I can clarify these points.

Thanks,
Jiang Tianyou

On Mon, 28 Dec 2026 08:40:35 +0100, Krzysztof Kozlowski <krzk@kernel.org> wrote:
> On 28/12/2026 08:36, Krzysztof Kozlowski wrote:
> > On Sat, Dec 26, 2026 at 11:49:52AM +0000, Jiang Tianyou wrote:
> >> Add samsung,exynos7420-lpass alongside samsung,exynos5433-lpass.
> >> Exynos7420 (hardware VERSION register 0x00370100 observed on silicon;
> >> Samsung's universal7420 driver maps the compatible to LPASS_VER_370210
> >> without reading a version register) retains both the LPASS TOP
> >> (0x11400000) and LPASS-s (0x11500000) register ranges, matching
> >> exynos7420.dtsi and sound/soc/samsung/lpass.c.
> >>
> >> Keep the existing Exynos5433 sfr0_ctrl clock and example untouched.
> >
> > I do not see how you kept sfr0_ctrl untouched. Or what is this even
> > about. Your new device does not have sfr0_ctrl, so are you speaking
> > about existing device? But how could you even touch existing binding?
> >
> > Sorry, this does not go to the right direction and LLM gives you all the
> > time wrong hints.
> >
> >> Unlike Exynos5433's CLK_PCLK_SFR0_CTRL, Exynos7420 CMU_AUD does not
> >> register a pclk_sfr0 gate (drivers/clk/samsung/clk-exynos7420.c:80,
> >> 3320-3332 declares the enum entry without a gate). For Exynos7420,
> >
> > Drivers are irrelevant. You describe here hardware.
> >
> >> describe the sramc clock and the reset-only dmac clock (briefly
> >> enabled around the DMA software reset pulse so ADMA can clock-gate
> >> independently afterward) and provide a full example with power-domains
> >> and child nodes. The example uses literal clock IDs corresponding to
> >> ACLK_ADMA (5), ACLK_SRAMC (8), PCLK_I2S (3), SCLK_I2S (1),
> >> PCLK_UART (6) and SCLK_UART (7) from the Exynos7 clock series so it
> >> validates standalone.
> >
> > I understand nothing from entire commit msg.
>
> And to be clear: whatever you claim here that Exynos7420 does not have
> SFR0 is not true. It has. Its address space is almost the same as
> Exynos5433, so SFR exists and it has the same or almost the same
> register layout as Exynos5433. Exynos7420 comes additionally with two
> watchdogs, sysreg and VIC.
>
> Best regards,
> Krzysztof
