Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.222.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797238848;
	b=DvtFaiNCTvpAKU0SiL2RoADyNhfOhgp+my0oGn35mMWpBGDgTsCPGNsOX0fayUo/Vtge
	 tBw9CLpi2HnvDK730lvps1WXpuwPjlCWgEFmugV1J8+uo+6hqI48f3tshdfSkLfYYhJy1
	 U0beD64LFrhb87mZrBt3sVEiaOUlvJ6ACqEJoUfFk29+pOmhBNgTUTwuPkK0DSntvDkqo
	 1IVCIGMvmxLEw9R/cTlVn8fKPmdM97BT9MH+HVyqEhZHdgBtaXi1u/Via6W7N/kQ1i+Gp
	 +D0+flEzVVjLm/3Vz4gYMEth4y1T/ETLywTNl6WVyqFnqcymTVLyAZt4/n5fUnOx/Eg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238848;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=7e34nmnMXI0bM5HOelehneJmJESr+KV/aLvT2r1Ta04=;
	b=M0iufNnfwEv6A4pmgtM0yPajReAK/vdbFi7VQkdmU8n+vdO9O2EhssCtJ3y2DOSDScD8
	 nr4zlh/GFJYZRjrJby+U+WfTjXtzGyn2ddaroXmGgLXLZG+zIH5GQzbprGiXDnaNzcEui
	 1MeXBnVCdHbsE71S5m4173mG81k6XzWWuEwWAA4EA+TRF13hMUPOSvNUsnz4K1At8ccJ9
	 KKpVZwlUoDyeVJkEBhJnlnCsyXbZbWKVyIBrrygvVOISPAJQuoGIXTsZAs6WxZtcoVl8R
	 /j7DA47dscdbuV9q69cKZehQQLKAEFvqozY0PveWXTXAB12zG2EV1L+eCwKZ3jLzORA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K3ONsJIv;
	arc=fail smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C7D5606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:00:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C7D5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K3ONsJIv
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-949589c1495so276709585a.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 01:00:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797238847; cv=none;
        d=google.com; s=arc-20260327;
        b=raVjhnpcxUKfRX4q5gFgOw/ixBe7kWQdiOpT3/MbBImEEp/5X3db4lRjDKwzaeeD3d
         EnXhvFo1KOkPG1Bnh/PKYJyERFAzPpL0RpFCzFp3CnRM47sJTyApW5hBqVI46X3aMO8x
         ecbBWiy8sSn1K3JYCIz2FXeOfVtZCgGoTSeo5RJe1z7XmSvfA3jT3n9sQNO9k2uPeWWW
         lvvjiT860WEpx9XHYvpRQEE5wvAucBVvG4JDHNdzpWwqZOiGfb6TQ0yJPHfWK5L6kR2J
         O4HDOrx5pxUNbspw+2gY9dxC+MJy/5BXXLFAD3bAZjD188Nuole5SvktFl0zrLyAFNax
         4tOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7e34nmnMXI0bM5HOelehneJmJESr+KV/aLvT2r1Ta04=;
        fh=CcyOEVpDiVyFHFetG5ISCdHO/MPUCAxBUfI3xNcBbWA=;
        b=D3CVqxE1WJlWDXNm8DzQ+wI6PkUE8MdjbguNUlpRGjlo18DxvgWKFlaG9RsPn3rFRL
         kZeTf4EXGbeMallZkETwvhBhd3Ey+40dt9F2mH1F/d/6X3cysmpA8VNE5cdqLX7iV2u1
         fZLwl/3N7WNhYh9a4O+gKkENz59mtOwfpHE5hARIbd3ExSwlWr2/jQQBichQVu1LQ85h
         VwqqBw1ymLqX90g5HewxBzK4sAv6FMiA3jR27Eo6LPAnF7ZsoJEMQ/qv2Q5Pl2LXGzyy
         tstyHQlnr1whk1bzpyt6wHcv06JrLk4dp9m4+huIICTWer2yu4gFHhz7k4TsmmtEBXON
         v5Sw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797238847; x=1797843647; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7e34nmnMXI0bM5HOelehneJmJESr+KV/aLvT2r1Ta04=;
        b=K3ONsJIvGj+nsMtiLThg0fdcKFi76uTR5rtfVY60E1mo4xuZMYW6EWurUVRpIuB0BR
         vS2Bg9Fj3SLATcf5py44r0uAqexSyKg7wH7EhiEjGI4cB1ShHNhlEjkVS5qkkZFPbS9K
         iaO8w08kGcp1BDFRUx9W080T0YSST5NGeX4wbxxqV1yEovBsU4toCVjOfmb+pYaBGkvt
         7eMrYuOYq2nsLfPAp+qOsK5Hpiq8Fysb04jNLF7317ZSytmo6/J0gWHigVCuiecUYLI8
         6evkb2hijsmM1roMf6dwIW0qG1TBA9InhovCuzd/kBeTMJIIUeRAMJEdA2aAfJtpt3Dp
         I7Pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797238847; x=1797843647;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7e34nmnMXI0bM5HOelehneJmJESr+KV/aLvT2r1Ta04=;
        b=Sjtdmf4VjKNm223nWc/vwg/duKw4Qyt00RR3rzbCLUEciBiH0a18yXObrxfcAjcSkL
         I7iIQB8Ll3thkpT1JYjq9TyCHNyn9RuXdKHKnlRA2Ww3bwG8Hl8u1QsyfhZcuWTGtL9c
         jBacje5NW0HzCcb4bBM5OiPEagzCYD5jNDULCvNpx8UMzZz74Mkx5D42QdrC5lIuVgKL
         n0xTc3tTKb1Fi38nUvWcCvKqbdMZoLS8XcKqlowQiI6ydPA72I+1JgxRpU2WP6hyo1KX
         8cuJblw/WwYbhERXuaTjNiKiuSeIYP5b/dgTXnrMH9YpyJSD4enc3AOmHyvzMNXR6aMc
         Y56A==
X-Forwarded-Encrypted: i=1; AL+hErHcaLrJxDdC32tiMoaer8iWCtXMBeVpt59xpypAPYF3BU4+mrONizSUR1BTpwMOc0zpoejGNZgCDzLEcts=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Q7i2FLa73tbzGkDPWpFe+0lfdkUPHozTnXtykjGKA/UY6/tz8
	OUMdP81HVh0f+MqdH4PBHNuBfaXyjxo+LkJ7gWeNytuYPfDxJP8PfCtAEeeX8zyFyEZieaeYRUR
	r59ViC4IqI4vKUtO+UJb+QKSdKUoiV10=
X-Gm-Gg: AZFdTZdoPQGiEXF4LvOXkW14R5oYTykG58BKTExggBmo1YPUCOFXBkteZozFEGjpAEb
	RvlzFzPRsPQ9KdfXaRMNpbg8giHyKITL8RUCwdF45MFinzO2H5SK8d3tc6QQeL8mnRusCKSVNup
	LADMCtfRAWbpt4mGtGm4dWMoCv6DAvV49wx9kv4xULM1Fv0c8Q3zXlC6I/XybpMAWlwVZYeOuJO
	ef5oof66VhJ8sK93739kVnExGWxhdVZD2KTwIzrVTOsba3glAfBA3Sj7CI6imRaP8V7wYWzY0mB
	n/5kmI7gji1qNFEVCzWrovXKO/+/G7gxqcntSc+l520Yl9LIhStlyFi8uJIgCCpZDa5evibtR2R
	WnanF+NR9dukZIcfFFfHUL+ZM7XrfHoPk+fn9frN4kUCkT5EdVXnwUvEcJt7tBn80iA2j8n+QkW
	uw7R3OGsjFEApOW0U6GxTny26SDvTazt3WdC9RYAMzc8TcqS4CJJvA9Mk=
X-Received: by 2002:a05:620a:480e:b0:947:7857:bb7c with SMTP id
 af79cd13be357-94b003a7f4dmr1148324385a.33.1797238847003; Mon, 14 Dec 2026
 01:00:47 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214082318.3538175-1-guozh23@xiaopeng.com>
In-Reply-To: <20261214082318.3538175-1-guozh23@xiaopeng.com>
From: Max Filippov <jcmvbkbc@gmail.com>
Date: Mon, 14 Dec 2026 01:00:33 -0800
X-Gm-Features: Aa3M54ri04pWxaW6b2zjwYO-Rw8y36r4sFCLXygSI9zuDSim--c_h3H6bZYd83I
Message-ID: <CAMo8BfKm6vcOJgPwqG=GGiAH9rTAHWODEZDWFKEqodYwh_Awdw@mail.gmail.com>
Subject: Re: [PATCH] clk: cdce706: reject a divider rate that has no usable parent
To: Guo Zihao <guozh23@xiaopeng.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Michael Turquette <mturquette@linaro.org>, 
	linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 12:23=E2=80=AFAM Guo Zihao <guozh23@xiaopeng.com> w=
rote:
>
> cdce706_divider_determine_rate() searches the dividers that bring the PLL
> frequency into its supported range:
>
>         unsigned long best_diff =3D rate;
>         unsigned long best_div =3D 0;
>         ...
>         for (div =3D CDCE706_PLL_FREQ_MIN / rate; best_diff &&
>              div <=3D CDCE706_PLL_FREQ_MAX / rate; ++div) {
>                 ...
>                 if (diff < best_diff) {
>                         best_diff =3D diff;
>                         best_div =3D div;
>                 }
>         }
>
>         div =3D best_div;
>         hwd->div =3D div;
>         ...
>         req->rate =3D req->best_parent_rate / div;
>
> best_div is only written when the loop finds a candidate.  A rate above
> CDCE706_PLL_FREQ_MAX makes both bounds of the loop zero, so the loop make=
s
> no usable iteration, best_div stays zero, and the rate request divides by
> zero at the end.
>
> Return an error when no divider was found.
>
> A userspace copy of the function, asked for 400 MHz, is reported by UBSan=
:
>
>   runtime error: division by zero
>
> A request for 1 MHz picks divider 100 and is unaffected.
>
> Fixes: 0c7665c35602 ("clk: TI CDCE706 clock synthesizer driver")
> Cc: stable@vger.kernel.org
> Reviewed-by: Guanglei Zhu <zhugl3@xiaopeng.com>
> Signed-off-by: Guo Zihao <guozh23@xiaopeng.com>
> ---
>  drivers/clk/clk-cdce706.c | 2 ++
>  1 file changed, 2 insertions(+)

Reviewed-by: Max Filippov <jcmvbkbc@gmail.com>

--=20
Thanks.
-- Max
