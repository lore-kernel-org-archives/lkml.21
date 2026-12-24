Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798105460;
	b=X83Hj8i/b4OwLG2ZRT52xBSFNGDMG5IXTMH9K940JpisexJhZgz4nvdB/nqfmsRGd2y8
	 JYEMoIjGi4un4GS2+fJtZUhI6jsHryOnAyajqn/oaOva9YYWj+mNZyWi3R2JBrCUhJ74o
	 /8OiApXLGS7JERWbAvhV6MtRW0LJqlNCX6VNr1GYEn6olFuPRrO+ovtsSmcfOAXtL1oqL
	 W1/JhSn/j1dBgPrGP+CGBm8xCUOmaD4FiOBl5fQmiY4AOUPV9sMEbRY7Nbp4BAvUIVQTP
	 cU3f7KPLM/JPPCZ3eElQcqmG0hCjgKvEwo9+pRVFK1dtrtIn7NVfdhykFo6Afgrh6ig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798105460;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=5B2v9P2YYvMQQQRKLPI0q2cx+y4U4v0r+SwglqmTgQA=;
	b=JAiq0THhvFRUMH+67r/ijW45QwIAWeauVz0p/078ouKGqr3oKkSHixyTtEImOEFlSQXD
	 cWclSfXvX0dFmYTm8T0vKdH6bQbQnPpX7v9PR5yVNhK9HEHF00vYhYJXFIpaiAxchhgyj
	 5Ffdh0O7JbOPytDIIOXesFRFpiix/FbnNU9mhmDzrOpPh4BxdlsOQcvkWPk6N6cBWKQfX
	 5ajf8ZXxekBs8vAZ6Rb7OL2B2F7us9ZMfILvD6xMzo951qu7q4FkkJmJ8NTIIvoGXBLsV
	 N6vua4ha4Ieb/blIg86vZqD1YEakKbm2pL51EBBvyqUdauh3/s+r9Ry4aHUoAUcrgQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=owM8nLkD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43456606A337
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 09:44:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43456606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=owM8nLkD
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-55d91978838so2849801cf.3
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 01:44:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798105459; cv=none;
        d=google.com; s=arc-20260327;
        b=on9WnXu6I1MFnOtZkoN/Wpcnrlb4gs8JVb9UVSVh191tJYZPp3aLlpGTuP+xXdmlOX
         9flW2vQL5JRi9JCi51/8oldp4ibbVb5MhVB1wS8XrBwb3JcKitW0nn5cR04wyV1GOhkM
         hHY2Nwsg2m5VOB4FAYjCFjmjBKPAdRUNGa/XtmeFA5UOECddcfm9dv4E3PLWqx3U9Zhh
         2RX7qdhwJiHKMg/mDoYldrE4rkuzX30lff8gU3njPtfGPHyNqKvfME/VATr3lsokVHEE
         D7lpgpaIl1BeuEQ4VHaplqbqW1aLRiuklgqObnhRQzigm3krm4/1G1PfJp3GLZftQht0
         kaww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=5B2v9P2YYvMQQQRKLPI0q2cx+y4U4v0r+SwglqmTgQA=;
        fh=GIlWFGAvfM96tU+pvrnFWyEKwKNBvPQGLqfYyF2TG7g=;
        b=pNys3qLohrQS8paPBaRuN5CXpihAxtGbdV0e62dzdm80EVkHIqEngIjaHCc6BzWYzT
         BVPZXuuOApPVtqx13VijJH+NYz+Pb0+pQyz30Orx/lrJjIAeLaJbBXoUyGihrQvRiMO5
         LjeSgBCcOxArP/gkxemzqQCSJlukF79ZGHnImZmIGaA1N8pj8lkFQY+Ofp30fUNb9xYf
         FPA9xfLzeZ4jMiWsM9t5rll+9pkK5dv9L1ixh6+oqZdYGpyqxCpWm2O/Y0HCnfHG7lQ/
         oixrMWdnjxYW12lio4FcjwNK5qC9ZYBqJbDQffYD9Ij5DsP73faYrOX1YPrCi5hU+qRc
         GOGg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798105459; x=1798710259; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5B2v9P2YYvMQQQRKLPI0q2cx+y4U4v0r+SwglqmTgQA=;
        b=owM8nLkDVGX6Q3gDYRjrISmHvljB9ZckHf2JY+VTiHVyYSzNMqjCIlSuzgMdbkglo1
         hV07IhfaHXK/i6Oiq+jZJj4IMbKgdHYDCuoSVOFlwfM9So/DfLsxnJpoOL1/+TZq+mdd
         IiGZK10WarhQRwLFeDYlrVuFhKsIAQqDu1WBZ0EZTH/EUiQVFRR6N/XJqxSLNcCq3yTC
         TU1psZ8C6AkXFPhw2AVDu3GAQ3pE99LVGs+qTsT7aEh2AtPW7IsHwYJKUrhTEir6Uuoq
         Dh4XNcNI9HCKvH+IYzF5JWYDYG7MRiGsA+ev53pDeDc51Dytsf3LuUpUt53Ws50qyA5R
         OBpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798105459; x=1798710259;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5B2v9P2YYvMQQQRKLPI0q2cx+y4U4v0r+SwglqmTgQA=;
        b=Jo58cf+dugH2vImpgulxXc6VgL26wVJH7L9EsIw26SvmbzeLSMv1YpU+fUf0Ksb+16
         SuEpJvi2DIwFkLYLhTI3c6d7gB1BCp4V3nwhCfHZ/lwq2/XXleV5O9hvZ8HS7VSLqJXf
         FJUIOiHkYlZwO4HMfgqCHrsi/lOOVfrWyLofa29t72m7OcHYZOumEPL+quU+ZdPB1KPm
         LJ29lNoro5fjntly8p9+K49c96oune0/tOD+Hb8aGyN6M+Te3xRcwuB/wlhwjZCsMo6B
         Te/8R7uO345FShhQkYu7TP4F486DPXQt5gSbligRSgY0IMZwGZEbQ2tMGSO5SDkyFhDK
         vvZw==
X-Forwarded-Encrypted: i=1; AL+hErGUVE7jLl6q+IMAlpUzp625Yus3UgTO8jjNd+x7fxGgT+lZvyUx5D0tSNUWRI2c8518XqiCxe6D2KX1gJg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwEd1KEZmcK1gUnswzBT5ZCz+pl/RVN2KaWE1kTPyRVOFkJTUp
	YM6NVNAeA1g5xPZpnTi+QZGe8q6Z9IDkSma2ioSOmeanVxu0b6m2J+PgI5QXKjVUXsdp3wYBQ29
	VYcDWytf6fVYKiBMx08Nk8AvzVrjgLz4=
X-Gm-Gg: AZFdTZew/IZuiEdFNxdpbUDzQgOiZnJsqXMUlRhlRpUF0ITCHVIJJFEjH/ifx7lKyvu
	TMvN+jPp+XD2fjcH7lhO1c9eqRBBgDEN+bDFKU0Jl81V3EHEz8a1WgkjxfPw/TZZH0K3Bimk2Ew
	w4554vjBSAN0pd+kbdKzoejc/CTITTnWOtMGMV/hMl//Zwg+PJPUTRrZEuCH9CUE2XwcW9OoMbQ
	owP6JoKgn9l+8Y6gEMcsjRSp/SUc4wBvIedReSN7z/bIkVMYjK4aG2SsZ9sfVPRwhmk31mc0Y+2
	3H9NoPCSfkeCy0XwvLQJQiFNQ6uCZ1iUOH8RmGWZMHan5gMslZKtkEyPQIkIeBjLOu4cYUvNByZ
	9tGiTkoROXO1OJPJSLvRNCAl/KpYpAu8O5QNpi0bKGD8aa1BdHkP9DTntYw==
X-Received: by 2002:a05:6214:860e:b0:921:de0b:11b1 with SMTP id
 6a1803df08f44-9249fb1b168mr174419396d6.0.1798105458991; Thu, 24 Dec 2026
 01:44:18 -0800 (PST)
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
 <CAEsGsFnOomk53qAh4h+Y7oBvnjXay-5hBZt3mmcQbpV6t3uVLg@mail.gmail.com> <5516705e-6ebf-43e8-b923-c6ddad5bba39@amlogic.com>
In-Reply-To: <5516705e-6ebf-43e8-b923-c6ddad5bba39@amlogic.com>
From: Mayank Raut <msingh2127@gmail.com>
Date: Thu, 24 Dec 2026 15:14:08 +0530
X-Gm-Features: Aa3M54qzbLWvOmVdlRsC79JBEU1BfY6Rm_DBv9c2pkguVfgRhh6cP43jhdsfi0I
Message-ID: <CAEsGsFm5Ptp-f2s3D4m2G75yqF8=W7s96ia4x4m0S5dxjM+ByQ@mail.gmail.com>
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

On Thu, Dec 24, 2026, Xianwei Zhao wrote:
> SC2 can reuse the existing pinctrl driver for the new architecture,
> pinctrl-amlogic-a4.c. You only need to provide the corresponding
> bindings and DTS changes to support it. There is no need to add a new
> driver. You can try it out locally.

Hi Xianwei,

Thanks, that is much better. The per-bank GPIO registers on SC2 are laid
out the same way as on S7, so I'll move SC2 to pinctrl-amlogic-a4.c,
test it on the board and drop the new driver in v3.

One question before I do: SC2 bank A only has GPIOA_14 and GPIOA_15.
They use bits 14 and 15 of the bank A GPIO registers and bits 31:24 of
PIN_MUX_E, but the driver maps the first pin of a bank to bit 0. Would
you rather have bank A described as 16 pins in the DTS, or a small
driver change so that a bank can start at a pin other than 0?

Mayank
