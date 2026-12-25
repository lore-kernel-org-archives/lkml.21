Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798199082;
	b=d6Jxq0Qc1M8dW9IUm9jmtoHokbdotfArEs/BjG+LHybu4zms4qZFsw3NzkdI7esmEVYN
	 ZmTKFshRbimhTLqWpz8QhOB4hTXXW+q4aO3+oVIlnLyFcOBuklNGNAJH4CeLF4ApcWNsi
	 H4k46NhcRweld4nmzGAIrKGHifQgBQnSyQ6mlNoEqWsjTd+C9N6qa5yHy8FhNpsmBM8Jm
	 y0FzOIgapG3M6b9vgnYRFGzqFSu9PBQq04mqfizta0gjpz40J/cCLrzjsURQM3m+mhpFg
	 1+aG6xHaLk4E9XOb7OomctZbuT1a8nFNcNWmfRwendwKzXVyYzI4qfOz+XNXhGVVlOg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798199082;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=236pgPFYkTpabrl6U8VoKPf9vXGuhqHX2OCe25z4S2Q=;
	b=SEtobpKTkQzMWlju7z20S08Weyw4xTmy7TYkuklU3OER7GxhqZK459yAhXlVkbAMefOP
	 lU8Ps3JihPVWZvAgYyEKaBq52I5W6r8GdAL2TbWIU1xN/XKYn8jDfGAeGToeW2hg5luvJ
	 we5kHKpoaMHvnE+mSVztZeF2EB/K2BCXCy0VYGx+qEBMtpamdEcsSOQT/Vaw29Oaf2LmZ
	 9VHkXhjYKNBK16u3mMji6DP0c5a6ATFvwPYR0JtJu+/CGpzrWht56W6WjUbgNIGXC6YaL
	 +NJWTeYtQyLiS5VpZTGVHyzSrEQ5bw8R11/ZwEikIqTg/3vsVQQP+3ntKH8xIr/mx5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t0kjXERZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACABE606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 11:44:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACABE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t0kjXERZ
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-954a626bf04so56885185a.3
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 03:44:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798199080; cv=none;
        d=google.com; s=arc-20260327;
        b=egUC2SKfkT1XaQ9+gCjgLjMsTGhd2LLSs6SSEYuYNtHjSkcnrEybEwr27OlIy6FHD9
         4Wt6lPiGEnst1Ox9yEVf0OeXmfzDXAE7JZM944G/2D2Hz0s1cC06ol3pVlF3UhzmotlB
         PyQ/GUGGXtmT0n5PXCMBO1BKGcEEyfif5h4xwAC/K6fJKnAcCRCUwKj4dmloOIivEusd
         QolA80G05d+uE1r9HGGHqhFUnWozXgb/zmAjpOcc69qmY0MnMVLyRUfG56yGBNxFi9ks
         JFhJNnLJuPmOgU4upoT7DdzwUQX/vQALU4fsZgg2VECLApQWeZxuw5UB+qu+KiSsBej8
         dPXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=236pgPFYkTpabrl6U8VoKPf9vXGuhqHX2OCe25z4S2Q=;
        fh=pc7rXLqbuGuUKBOpnmoiMCqMgmNBw7/pKIEnmr+f0mw=;
        b=SbdkIg7CMYHdIG+ZP0VjtPNx7uCH5WxIJD/ecnong+ezDGattQVFDhL/aaWVqkv3US
         UFULbyrLIWoskdeA+Yd6jRoRCwfwgP3Reiuq3beUupU5TeRQxFsEfS72Du0c4iVl73/3
         6ri4Jx+smmS4OZcNoAygz8SzOtz4qxxw5qDkex19Qcq8jzO19m0q9ghjZM7EDBDcaY1e
         jP+52JsS2ceGUuwmGtOF91SsUE+iwbxDK8EVBGyFnsrMyH1PAfxUg4XoiYLET395CTlC
         IkrB/KyYFPUwYJf/O4fD/s1Zdl1i1LxAJ4+JwYcoGbpArHgrXSZlbJEOQ7sb5taPhdmH
         Hf0g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798199080; x=1798803880; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=236pgPFYkTpabrl6U8VoKPf9vXGuhqHX2OCe25z4S2Q=;
        b=t0kjXERZ8yBI7OoNd1CF2Hqbx+LcbxTORAsT/7sWnL7O073OBpldq2YfEGNZJkEcBR
         p7Cr41QozwHbnkDxbRCxzNxiHwAhOp+gtfCOMoN8i2Uu19Ndu83v+rFprLXhWRsb3vUs
         94k0w47WRxGD/6LLipDUvB8vH9UVDP1ugnXMOVSQQVPsL7OGDP976c5O3SOd8CWLx+c9
         fienc4Dd7o3Sb8CmPaW4aQV/InT+sVc/fZxF2Mg7cwEC5piyZE28DwhLRuKh8XYbcPre
         UzxB54r34YZ7NMcu3WeiPhgDAOZOxfPPOmHiDxq7o2V9uZCt0iZj09fhdr1IlFNiyNVZ
         EfIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798199080; x=1798803880;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=236pgPFYkTpabrl6U8VoKPf9vXGuhqHX2OCe25z4S2Q=;
        b=GUDm1qtHc5cp/GHs1PSQn4tujWtAq+1skB3vst+Et8/fbRYvioG17O7xgPowZ6TDKg
         e/A8qa6m8fSDtzhiaLr2KxVPBuGm2CXkHx6zYPYXZlTEmd6hJVUi1GViMa0RiMJqSVvL
         EddGl7k0j9sbBa6i8jbVlT3OrNci8n2bySMVZA3QM0GkdSCbdkZ8akfX9W1+mTvxezSZ
         2jmN8QZXeBv6jRymjU/Kfp8kahWhIcjZuV83CmfdaIPR18BVQM4KnWUElge10K7efgjH
         5ogp/5QQnuAzoTM9Hc6p9Ei7Qhwr0tAyw1Ed3p6cXliOVkwzrNKLw2waH+OEFl3UXJa7
         eqsQ==
X-Forwarded-Encrypted: i=1; AL+hErElK7TDU8YvPp4zdeZNswfyO3YlwzSflQ0XXyqUmWewePGX9Hn80JJ2jvTPT/A/pETlxPS9MdK17c1JNHs=@vger.kernel.org
X-Gm-Message-State: AB4q+uF576sQ/vdtWTrVDGzJVmMWrUuh0MNEgV/gRGJGLWDAlRtn96mA
	TycjVur7NT6n9YPCv9TTz+hNf+lXFMKHD3fm5lel4vmB7QGoc8rpPea9Qw3rmtih0ZpvUDPmv3r
	Ot04BTnpRFzt19eynDC4u5Pdy8Lk1lnE=
X-Gm-Gg: AZFdTZf9O03Lterne2bOO2ep/zVabEJSxk3kM/AGaxEtknoq1xPFo07Q9Ap2ZraIYcU
	9cWIPXJpJEqd/g38Q4jotH23Tx6OeQkQfTdOJ5OvVm/2JTcv4aTagdZJIa7QyKwu+gbdfAhlqa+
	5gjKUzoZ6PXSWJ1cbalow6qUUaeC10c2LfOMfmfNnFd2FYYsRBbVD9tRTWmb4yZtWlxIptti4+3
	RWuqSHQumi07FMfIzyYVkaIff0jldrhfKBETJxbbaBCfpYh2aI6cEmN9lVxvzurkWIUiwbnmi1V
	VJm5reAfRfyb123r7/DzJ+cCHnuE5Lq4VMtogtck7ip1hRd2AIuMRwbD0ioUVMTdDp3dWN89IZ2
	K/tfA0QGXT6O3uPFBlVH+EWFXcRYeeh6NORI2i20YeUwjWvUcZm3rD1/e5A==
X-Received: by 2002:a05:6214:c89:b0:924:9436:54c2 with SMTP id
 6a1803df08f44-9249fcb1361mr284185596d6.4.1798199080612; Fri, 25 Dec 2026
 03:44:40 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222-sc2-pinctrl-v2-0-1c5966113162@gmail.com>
 <20261222-sc2-pinctrl-v2-1-1c5966113162@gmail.com> <20261223-bazooka-mantra-61d57d5ce88e@spud>
 <CAEsGsFnOomk53qAh4h+Y7oBvnjXay-5hBZt3mmcQbpV6t3uVLg@mail.gmail.com>
 <5516705e-6ebf-43e8-b923-c6ddad5bba39@amlogic.com> <CAEsGsFm5Ptp-f2s3D4m2G75yqF8=W7s96ia4x4m0S5dxjM+ByQ@mail.gmail.com>
 <2263aff6-6cac-4bfd-968e-fd695f9c3f16@amlogic.com> <30369e77-376a-4886-85b5-172b65022905@amlogic.com>
In-Reply-To: <30369e77-376a-4886-85b5-172b65022905@amlogic.com>
From: Mayank Raut <msingh2127@gmail.com>
Date: Fri, 25 Dec 2026 17:14:30 +0530
X-Gm-Features: Aa3M54rL_fV2zXcvSHLxbevE2UxNM-GfBw6TYtcv5jbtWUtAXa4buq811ECYwds
Message-ID: <CAEsGsFkyTuq8BYta2UGiQ4wYDUE9YiMcbvAHp1xBsu3OyAaPew@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] dt-bindings: pinctrl: amlogic: Add SC2 peripherals
 pin controller
To: Xianwei Zhao <xianwei.zhao@amlogic.com>
Cc: Conor Dooley <conor@kernel.org>, Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, 
	Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Bartosz Golaszewski <brgl@kernel.org>, 
	linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, Dec 25, 2026, Xianwei Zhao wrote:
> This brings us back to the inconsistency: GPIO_A14 would use an offset
> of 14 for pinconf, but an offset of 0 when used as a GPIO. That's quite
> confusing.
>
> Therefore, I would not recommend making this change. Keeping the offset
> starting from 0 would result in minimal code changes, and we could
> simply add a brief explanation in the DTS comments. What do you think?

Hi Xianwei,

Thanks for looking into it. I agree, offsets from 0 keep pinmux and GPIO
specifiers consistent, so I'll describe bank A as a 2-pin bank with the
datasheet names in a comment.

The registers still need a shift that the DTS cannot express: pins 0
and 1 of bank A are bits 14 and 15 of the bank A GPIO registers (bits
28-31 of the drive strength register) and bits 31:24 of PIN_MUX_E. So v3
would add SC2 match data with a multi_mux entry for the mux offset (24),
like S7, plus a per-bank GPIO bit offset (14 for bank A) applied in
init_bank_register_bit(). That is about 45 lines in
pinctrl-amlogic-a4.c, and nothing changes for the existing SoCs. I'll
test it on the board before sending v3.

Mayank
