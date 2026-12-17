Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797548055;
	b=Q6Owkr3GZUVBybva1GGqT+5gexv3TA+9xK0B7SMgrl7zw13TvTmdLUsdVWj4PGYdF8xi
	 z3nCBBcAf9yUdaykLEhbXPX68Uu5co7Kvlu22gz++6v+lLtVMh2QuaeLr0w1bKAYAMrrB
	 EmB/3xJqn5/TVQNm9zEOfur7XggC2mGZcl6iN9wOpEi7MnFLf62it5FfsegOQMN6YVLvr
	 iXXrE4kNPQH1FvzFybQI0Mq16qkfjXDYqoAfuYRtkP64zDz2BDg5XNw0u7fX0813+YeHq
	 ccwG5FZirXJCf9jWLTzDjiK0zYsrtmQ0JranoN379G6QBENl/3L6xEYPTml7mY0zBPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548055;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:In-Reply-To:References:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Vf5ilQtCEfGCKktnFGUc1lwFyJC8IhbDi/cGu1sSCEQ=;
	b=xda+EcoCXY09zVxzRZh2QKxwT92FG8Z3eiBqNuyPY5AZJ7xLPxo7/5oFQSc3Eba0752i
	 9k4taZYI1eRAyYXBaQyCXM4Wp7QQl0NkrytaDN4YCGb/fUgn12h3uM4TbsFnGcXsr6B0q
	 FzAWqTAc+15oaR0GGUwyr/0yyaUAgLSVcfjj6NtJI9mBQJj/m3ooagUJPhKbv91MjgwvG
	 9DBaNBMR7VduiQYnUEKrQVGi/LCtkhci9Eev3GbEREdaH1fuPTwxjZs8ev8MyNI7WvBg0
	 HWMVdlkbgXrEUy716k6SZnu5X7MkwMDw5Rhz+LnCKjOXVzNlO8OwTECzsVSKmBjbQWg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=kzALZpww;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8D40606A332
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:54:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8D40606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=kzALZpww
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b587538a37so1448201a12.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:54:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797548053; cv=none;
        d=google.com; s=arc-20260327;
        b=BUZbPpqM+d3AqL1IzCqonG+7oMgO8B8z4tIRKMcfwwWE8+yphCCANvdB67PTRI0/fc
         yZUqVApCVlOvEQ5VWEr39D2AC/SrPZ5KzsX0QfR3Id+e1xiim9NDpKE3FiE0KiP/4Gn8
         INtPayUgZRnUwtCY8wsbnC/U8Fk2zc+Pz8BCT0JhSd+hKhQ+XhVv/YBrPDQbrYMjNVQQ
         +3sunYCyS0clHv9tiKAVV89ppD89i5ZCoD7gBHgoplseV2MwHUEcw6gw5hU4eq/2Nf7/
         zLkhD6NR/zf0tJWgC0PeQsdoaL9+/KmHMaSjyyrNSslPanhk7zYnN6mKCjKkMZkVWVni
         8qSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=Vf5ilQtCEfGCKktnFGUc1lwFyJC8IhbDi/cGu1sSCEQ=;
        fh=4naSyEdY6R6XW1knRk0wRh+k3OCi5I3FMWEExsiM5bw=;
        b=LIzuoybx4dB7iBtjpwusCrcLsCQty6zkhGCoLdzOV15+vBmqhkuO7yYmtL9o/v7pLk
         azFllXNsq2wKQSszewdBLtlF/awGYAfu/uzBPz9R3VDu4GjtM7H2B6MFOZGgXb6x9RkT
         QY1w8WbO5/r+DZbrBP+JVM4x0OYSuh0kaLWYBcQgl+8MPE6lO7MZ1FKI8NEcmGMSbVE6
         kfbU/INByDpKdFJxqDSxGOLXHUMxsyrigxQFTK+JZwl1VQP/xQBqgok+8YyjLdXG2p8U
         vmghKgChxB4qO2gB8G7+EOiGHNzK42+naTeSLE4rHwh+jG3A8DGA1NPMbXcGBvMHyPWC
         NB0Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797548053; x=1798152853; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Vf5ilQtCEfGCKktnFGUc1lwFyJC8IhbDi/cGu1sSCEQ=;
        b=kzALZpwwX2igAdhmegk95uU/kbEZK4jB+c+aHgu6eBW/EgD5CHFZ82oZQK1yEeSiBw
         /k+WLySBsVXw+EUCWzm1wUWMqehXlGEQKL2OwbgzkQf5UF65EKldg561mWi41ozitFJj
         WW76zoAbUjR44NECFYB03nK2y96bwsn/L/nQ0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797548053; x=1798152853;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Vf5ilQtCEfGCKktnFGUc1lwFyJC8IhbDi/cGu1sSCEQ=;
        b=zqh2BYLnGV4ZwBgk2aYaNDFQ+Q1NsI2WSwCFhacdxey+2N5jE8iZztWqZATpX3suQw
         aZsb1qn5THbbGkTyabIn1w1lkA+28btiFstrAdzCPsxv8/o5B1C6Fb7CIZbebiL3+YX6
         +z2jNahnXHKU8aAE66VUC/aeZ484v5myCkgm4UFfdeo20jsUt6V5qjIE8QOBPo21cvXX
         ViuQDYnwgh6+yzaoY0sDp5NcWlwuPX5cWcRQlJC6eWMEzQDNWAbJy+GiApxL5apSd8eJ
         1OAm7YDvEuA4OX26I/006Lm9nzYZTIPAKiMaf7A+Hr89kigVY5txQx25ri4C2I8bhVFF
         q8DQ==
X-Forwarded-Encrypted: i=1; AL+hErEoEsFcczYQrk+GAUscJwBbXHTUts9vQrStg1DhqXpXqjL0TuUU04UHI8+QlkJRhDUa9PV+Qo5ClZ5WC0k=@vger.kernel.org
X-Gm-Message-State: AB4q+uELCwAXnXc9qtcOUSvVs8etwc0XtP3gK9vM3kPInvZWDTyrREoy
	I8XEZXdd8NsTwb8Bm9tHfny7qCuLx279CyGiR214tzGaeP3duIIgXXGEV4Pi0nS0Gyuk314Dmj9
	5XsuR8D71Vhitr+cTMiCbNTgTkpw5uT9me+6n8FJ8
X-Gm-Gg: AZFdTZfoEEZors4+/xiqXTKtfoYZpY5AnY8Xg5ArSgUJEqnXubXfmruwjZJ4AhrQFHM
	GhTnFCcroLQlq5CjFczZBhXCB8m30679+IIWLRr7+er6JGO1KIWmUZhMWxLN5Nkp6PhWIhKtC9c
	Y7sCDB9fvnSHG0I8IIwx5tVM+jVz0DVAaJ939Opolrd+OEO84Jt2/G+NO3NF94DuwEHSR2i85Sd
	+XBQWmZ+SMnmmQmyfDw2XN/IaJ/Qm5D+rPW0k4mpVbuOofNZqLt6FqFDEiu+pS1Kau8k4dThb5o
	BKNXqc4i/BpiRitZxf3K4iLPGS+uzlusXtv/eMa3v8Hj8RVoRw8+EIA2ekolpJMXNtRXWOcLjs2
	GJC59hFloxnzl6iWr69YTwBYQhTGoVsk3KbmpyYqJg4vKztKdUq6yyIY2xYoGBzvjLypqM8evjt
	xCQ318FdVEOrp4WZH0cQ==
X-Received: by 2002:a05:6402:cd8d:20b0:6bd:304b:8cbe with SMTP id
 4fb4d7f45d1cf-6cb35389f83mr1511266a12.22.1797548053191; Thu, 17 Dec 2026
 14:54:13 -0800 (PST)
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 14:54:12 -0800
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 10:38:21 -0600
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261113130858.RFC.v2.1.Ic9a4337a7740a76d78fb68d3763d36a35a3231a0@changeid>
References: <20261113210918.356261-1-dianders@chromium.org> <20261113130858.RFC.v2.1.Ic9a4337a7740a76d78fb68d3763d36a35a3231a0@changeid>
From: Simon Glass <sjg@chromium.org>
Date: Thu, 17 Dec 2026 14:54:11 -0800
X-Gm-Features: Aa3M54pJZCC0ag0hyH4iy9iVosEW507lPr8ue9MK0YEuFj0Kc-FnAlynzA6OmNU
Message-ID: <CAFLszThFiowUkcT+oxF_jjMVYcEhjBWqqea1YspBaGAQi42Pjw@mail.gmail.com>
Subject: Re: [RFC PATCH v2 1/5] kbuild: fit: Document FIT_COMPRESSION and FIT_DECOMPOSE_DTBS
To: dianders@chromium.org
Cc: Devicetree-compiler@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org, 
	Julius Werner <jwerner@chromium.org>, Michal Simek <michal.simek@amd.com>, 
	=?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	linux-arm-kernel@lists.infradead.org, Simon Glass <sjg@chromium.org>, 
	Peter Griffin <peter.griffin@linaro.org>, linux-kbuild@vger.kernel.org, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Chen-Yu Tsai <wenst@chromium.org>, 
	Will Deacon <will@kernel.org>, Nathan Chancellor <nathan@kernel.org>, Devicetree@vger.kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Nicolas Schier <nsc@kernel.org>, linux-kernel@vger.kernel.org, 
	Saravana Kannan <saravanak@kernel.org>, Brian Norris <briannorris@chromium.org>, 
	David Sterba <dsterba@suse.com>, Jonathan Corbet <corbet@lwn.net>, 
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Manuel Ebner <manuelebnerli@mailbox.org>, 
	Mark Rutland <mark.rutland@arm.com>, Mauro Carvalho Chehab <mchehab+huawei@kernel.org>, 
	Nick Terrell <terrelln@fb.com>, Randy Dunlap <rdunlap@infradead.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 2026-11-13T21:09:09, Douglas Anderson <dianders@chromium.org> wrote:
> kbuild: fit: Document FIT_COMPRESSION and FIT_DECOMPOSE_DTBS
>
> `FIT_COMPRESSION` and `FIT_DECOMPOSE_DTBS` can be passed on the `make`
> command line when building `image.fit` (see `cmd_fit` in
> `scripts/Makefile.lib`), but neither variable was documented in
> `Documentation/kbuild/kbuild.rst` or mentioned in
> `arch/arm64/Makefile`'s `make help` output.
>
> Document both variables before adding new FIT Kbuild variables.
>
> Signed-off-by: Douglas Anderson <dianders@chromium.org>
>
>  Documentation/kbuild/kbuild.rst | 12 ++++++++++++
>  arch/arm64/Makefile             |  1 +
>  2 files changed, 13 insertions(+)

Reviewed-by: Simon Glass <sjg@chromium.org>
