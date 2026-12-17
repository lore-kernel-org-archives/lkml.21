Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797521295;
	b=4jKh5j4rqxwtsHQvh76tkal2hcVY1lE0VvHyUhq/SlCs5Jhx/Xigl8qnlHkzuMf1dKAK
	 KXUOj6H9BHdhoCb9qQxGG2C7iWCmtqu3eeNfhmQQbscZonQiRIl5QWr8KDyCr2y0SVOi1
	 8aER0j50z0sOdf+3OVlAlLROmXmF6EOFlDn3dE4aclJQ8PRhcS/ego5Oe5py46lBJA7a7
	 2tm0CxEKefHt8UUCto6nYC3GusOaTDX8tNYFfWX3T2RGKCJHntgteUHLqwUAGBXtN2J3D
	 z1gnAF2owZ7GRQIaNh8A4Z0zNu+nwTZKsRmEENNvuNHn0AR2u5QY/RiUx1Sd34ZkD1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521295;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:In-Reply-To:References:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Ch1rDQiWCAUzNgQbuP8F5vS2DJxDg2OU04nBaxoOebg=;
	b=MqbDbjooyiF4OHsnYSNbW4FPRT5WVWZ5cervvBnckXYno9JubnX4C5CA/xFsg3oXUhHK
	 8fOiZlGwCT+d2vFjy6uSQIfYSiTM/Uwch3mGAh/WzqQlnCI+f2uYgo1iipxGD4DTZOPuF
	 jbhqrVi6aal0ipz/56YkC40UXF5rDeomC3MNHOaiJ5X+o2DZUxN+bNfJSTrN39F3SRASn
	 16fM08AHRXiQ83+s1Qje7V1iHr/ERTCfzhLR+wiAAEERM+maO+2iaGgHK67ki3tLF1Jul
	 fbi8BsdFgXpBZiUTaiq8RU2qm5BCNGzS7mzZ/+9A1e3h1w9P4ntRe9fwQyQBW8YwdhQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=QqlkJKCD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1D2E606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:28:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1D2E606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=QqlkJKCD
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c5235be7be9so131090266b.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 07:28:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797521293; cv=none;
        d=google.com; s=arc-20260327;
        b=YCCiHJpf3mqIbOrsAiMhAEV3OLK+xE2t1ISQpB2LnzSWx5aDhqHuIlcPFRXsuk4aqe
         e1EFlmNbzjXEqRsCYXxAGAINAmVxFB1pgkyUVkFnR161JrYL0qnNi5NwMdv792gok53Z
         2g7lCq1U63B7JWO52uHI9AdSxJneptFXIi4lSuU0ZB5cNcrSMvNBS/VinsxYeL1J+pX5
         EWWKK4wQoyZ6Isq+TKQjynahA9f8kDsOFBENGM/X6DWU0F3jyjEhy6KeBuGBJdzveWU8
         mVazBs2IPJQdlOue71dFMfguyMYnK+Dznc1UPFUUeKEEgW9FWoQ30V7oQ9XPcYYq4/Su
         Szig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=Ch1rDQiWCAUzNgQbuP8F5vS2DJxDg2OU04nBaxoOebg=;
        fh=0wuCndt/kN6lTa5JV67YCY/J1R1OBxQ3Z3hT54do43o=;
        b=g8DuILgt+dlNhCsKNJXxHqnkX795jW8ndDjLH5mkylnFlKteRwbTkwNYvVSA2GGxen
         tpk1AFIp89ZZfhlQ5VUcxbVlz3Pmj7x7RCD3tumutQld1weMMY/HzoCVmFD9GhQe+PDZ
         VesXVoGDu+YnyeaqmomzxHKXsPvnD2IVm/wmgPnosIYvjOeF+gttOpEUgW38qGw62sv7
         j+bUzP9DeVtTip+mxnljv9Kl5jD5DDJT5W5s9Vo39MYqqym4wAI0cywO9ztz4MwjsFiA
         I8mouj/pXnY93hZq2jK3SUnAwkq1yI8RY5Sa1WpoMR2mygvKjSrwHxNAaT1bSZk3cx+u
         Hhhw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797521293; x=1798126093; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Ch1rDQiWCAUzNgQbuP8F5vS2DJxDg2OU04nBaxoOebg=;
        b=QqlkJKCDGgZ9dEEWvPRY3AY9S9MvpzXfokP47N2CnaQ1txdn7eAO21KGjOUPhCgfxp
         NPv0qpgWb5U1OCVOVwkwl1zEw3acBFGjWHt/8M5m1N16kyF510O1vMKV+JwVUms5TUKM
         4Z8HzJl4YIS32fgCHAa6y+pEW0XFF0LaPX054=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797521293; x=1798126093;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Ch1rDQiWCAUzNgQbuP8F5vS2DJxDg2OU04nBaxoOebg=;
        b=vXX5uWgUSotVVhUvEh652804cNwSC3vcBQM/0aEwHYg86DRbdgdQyQI7CGitcfSsjy
         TwxranT3sNRWvhq8tN9kVqVKA4VSnWEqUzignsyN6WQizFCQaLKVH30+oJARC28QPjcp
         jvej8m44+DjUPJYNlyIJaD8atAKEAdJZ5Fdq0kjiSTsioxN+w1bH3pQ91Bs2LB4GM65I
         Uir4+kJ0IE4SDHDfsQebpkIEfjy3GlLnzsEkZKlhq0gN/mjNXEyjvtOI3NXKdvO168Zd
         uyyI4fZXcTdxu2T3KDEonUK/DBb2YOkZMkfQku7TSo41bBR2NB0gn/0S+7vA0Be4IcC6
         SvhQ==
X-Forwarded-Encrypted: i=1; AL+hErH5GlQrETGj+cwTMrN5zFanegKspvhX6ZW23qvD7tm2T5pA7i/US5Iimsd6s2ZR9fLeD0rK++7uCo6Nayc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvFPwOKZneMtSykx38qKOH1j0RMMwWm+5IPesFpKw+QTVoOe7U
	d+yXTA7rbHMiJzOKLpsE8O+cmGX1WFzbnfj4kqvJeuqicenbF95/JfjdNzNxJkDUH4/1Mxio3Nz
	NJzVw0jWHdkzyO+l4I+ZDPpU56Lz6dvxEH6p1qoOs
X-Gm-Gg: AZFdTZce6UlKXi2Mos+kgyL80z9CC1nou/a4O9sAR0NeB27xrTbnM+Acduz8RixvBWO
	cUwfTfv8eKzHDrdS4Ye7XkERz6Vx8kgPwthm9OClfEgkkIwLaZZQq/oBffjmi/WYeQdXc7X6HNG
	H4TgAwX9gv/Gh4csKaM08AlJyLchRm/Pk7V7TONUJbIplreYL2vkl2MnUQMZ3YxLe688X0dCo2N
	TkO4nl+3OzVDw7yGOb2jtkM9zun+SAPWlDP5C4YITZavI2dsF0gGJpjMaAQxfqnipb0YJpX7ceK
	gHKk7aavT3RW600eBTlbOVbBQ4UwJDgFbDAuEoxd2Anz8gqYegpLYl+nONG2mH7ftgiyFm9shcF
	5rKacS76oKlNe7Zf8NySYnWZF7G/uo6M/v7R3501Fwvqzj87JC1g3DSIbcT+f81tx3KYBGBk6LI
	GFb3U8Vs+bol1vzqoR
X-Received: by 2002:a17:907:7b8f:b0:c56:8583:6322 with SMTP id
 a640c23a62f3a-c56a3786fcdmr166444666b.39.1797521293036; Thu, 17 Dec 2026
 07:28:13 -0800 (PST)
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 07:28:11 -0800
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 07:06:28 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261204153756.1926794-2-dianders@chromium.org>
References: <20261204153756.1926794-1-dianders@chromium.org> <20261204153756.1926794-2-dianders@chromium.org>
From: Simon Glass <sjg@chromium.org>
Date: Thu, 17 Dec 2026 07:28:11 -0800
X-Gm-Features: Aa3M54rn3HaNNaLogjks03d_nb2FNVhTod-R8O1qDhIzFpACuYhVe6Y5avw5K3E
Message-ID: <CAFLszTjCecy0G8vtqhYuiWEXpPVxG=+vRiQ5GgZRj49QEFXdPg@mail.gmail.com>
Subject: Re: [PATCH v5 1/8] libfdt: Check NUL byte before memcmp() in fdt_find_string_len_()
To: dianders@chromium.org
Cc: Devicetree-compiler@vger.kernel.org, 
	David Gibson <david@gibson.dropbear.id.au>, Simon Glass <sjg@chromium.org>, 
	Conor Dooley <conor+dt@kernel.org>, Devicetree@vger.kernel.org, 
	Konrad Dybcio <konradybcio@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, 
	Brian Norris <briannorris@chromium.org>, David Laight <david.laight.linux@gmail.com>, 
	Julius Werner <jwerner@chromium.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	=?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Chen-Yu Tsai <wenst@chromium.org>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 2026-12-04T15:36:37, Douglas Anderson <dianders@chromium.org> wrote:
> libfdt: Check NUL byte before memcmp() in fdt_find_string_len_()
>
> In `fdt_find_string_len_()`, commit c954f9dd8357 ("libfdt: Speed up
> fdt_find_string_len_() with memchr()") bounds `p` by `last = strtab +
> tabsize - (slen + 1)`, so `p[slen]` is always within `strtab`.
>
> Check `p[slen] == '\0'` before `memcmp(p, s, slen) == 0` so that
> candidate `s[0]` matches whose remaining length to `'\0'` is not `slen`
> skip calling `memcmp()`. On a real 855-string (11,259-byte) Qualcomm
> DTB `dt_strings` block, this cuts `memcmp()` calls during table
> construction from ~187k to ~14k (~20% faster overall at `-O2`).
>
> Suggested-by: David Laight <david.laight.linux@gmail.com>
> Assisted-by: Gemini:gemini-pro-prerelease
> Signed-off-by: Douglas Anderson <dianders@chromium.org>
>
>  libfdt/fdt.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)

Reviewed-by: Simon Glass <sjg@chromium.org>
