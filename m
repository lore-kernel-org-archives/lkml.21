Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796227401;
	b=hnwYkNUrDkIWHvjvpKn4lm1Yr45hVxvMMJXkj4JzZnYYdT6iTfv+weH0svGu3wLylJIO
	 PtcMYIMixbQDGeqDEraUYaa6VIXmpG4vEtlmJQ4Cc28EuY5s0EEctxr69ezVpw6xY34WW
	 ZnDumfoPEDWaZA/JWXqmenr2J1Lc0qULYl2/OfjdldMw2eb/qwzxYPJihziPJjHObALEW
	 CzKHi3uXP6FDwQo1J03Od0zZ/vvsrfpf8rIDPDfcxjj8K57jNZjbMfkOTrjiRb5cD5XKI
	 j4H/Ntxp0oDkol2ZRqIonSAIis+8w0BcazBxVAw8gVAnI6Nron9NpnCDeQpHrcRgxyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796227401;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=8ywXiVf9YH0cXJfEYoPqTA5+Fn8xzW+St2luxxsYbxY=;
	b=sKmZYYKFvEfyrmZ5SKsknv0ags2Y5sC3b/PqsuZMTKPouBcvdD9gYvbxeusa58eXcXrt
	 rj/9Hr/ASJJgLrDA0UyNFYRlc9eSBY6VraVCnycwHZa2itfU0lmUYyHqgDu9HOwTf3n5f
	 ++7UyDUfskS4RBrKVmysGuedYImW+4Kx0aehKQz/HN/MX0avfUiCaJgfbBXeW9tGFNYrG
	 4a8Mi7yTaB2s0TOUnmddf5cEj/O93jKaKW2mqLQwQPaQ85ayE+A1M2Z5Mwi7RTSNvS21n
	 eYRzS2yeyBnhgohQye1uQnnM9A9e4GsMBh1hAc100wl5LwfBsxSsbBoL7/gdcSVYwCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.217.51
Received: from mail-vs1-f51.google.com (mail-vs1-f51.google.com [209.85.217.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC6BA606A325
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 16:03:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC6BA606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vs1-f51.google.com with SMTP id ada2fe7eead31-77bf892b496so4725351137.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 08:03:20 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796227400; x=1796832200;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8ywXiVf9YH0cXJfEYoPqTA5+Fn8xzW+St2luxxsYbxY=;
        b=l4mVWRv39Y8E47PsQn7PFxQ5PfJAELf6FjCtO8Aijqd2vodROuz1Y+BkEG2VDS37IU
         JoW1Glp9zqt1Qyu/f0FtgpZ9u+pZyv1xZEGskfpnsC9hz6daTeSrKlYqcrJN/74QA2j2
         0gcwXO0lY39nYt+U4BdXRHC3Tl89T0SlCxUKugcK9ceLbSc0r16Ea88W/ZRHwzYvIstO
         xZ+py+vUBbNyDrpSzue0KOGk4xVG81rZ1/1e0BpTljTGQeGEoIVPt8QhonPsYkJz8TUz
         GRyIE5umIZcT4R4LP0fsvP60+Ct48rtX5XzH+0J04Bg5ra7TkVScfHT262ViTrIYxcdz
         y83w==
X-Forwarded-Encrypted: i=1; AL+hErH9ZoQxs0/+rMswuY9BBHBUU0uV/bMlav3nwCQCDZNfXdaF2CPhu5sOzQNjCNtqUelVWo6GMYb4OewuCC0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+mG6NcXwQnK4FzPhCzPN7kxHMN7/rzjnurHK0cEpy6fyuexLv1
	U2KT19u8WsLy5U0hjaPVVb/WZkrWAT8ONh+BB9hBYQ7cV8OkzlSk3EyYaxMUTvvH
X-Gm-Gg: AZFdTZfrGl1Yluacl/B3HpG1eyZFf9WbxFcHRtvXVv6D3EV/Tq7peHBp+we3GUiEkDi
	eHw3Do+9kC9UTm1ulYAGCXz9GC15mnE5ERZQNJy0u9bHMJS/L2r7uiEADwSlBNPoUhZbaqvJ9iY
	bSCODlyZF4ZLj5kKjfU2RzJVXHTHDblKUI15jLNhR6YkoGY1ldBf7pXNiNzJDz4/usZS9Mk1nik
	kHeNPB5LvB9Qn0I9r4xlENG45Jr8FJ8bymLaD6S0CleF6Zt3sS7ildX5hwben0WB+yT2M9L68YQ
	ZDIXkd4b44zYfQRfd642Bx3MSBPAU13RdOEXhZssVfrYaqJxV3KhSztArBLg7bmeWT4R/wc/NPt
	LUalMXuJoJaxmCb9k9Zg9EDq713AQzRDZEh+81/DnUZQoGGhxTymgC7XesQ8ULsmSWsToBLuMyl
	ZTGYOhGkcIcG+cr97wNd5nPFUOQaApJ6xGYkpLAjbTMzSgyuO46aLdgJLLOTfVyNFTyNqSmlkWw
	SSxSQLkdN4L0RXjjJ61T5ci0gVWjZ6ZS5zwM7o7CfXWoiTdOUnC0y0ai9RGOLFj4ekf7R0VA3gF
	kxyiXr6XL0CHN7wG+X+mVbUSkbtTVqZ+N2dXejxM9l5uno8cZKXCG/AQ9vvk/CbfGg==
X-Received: by 2002:a05:6102:84d2:b0:7a6:a24e:8140 with SMTP id ada2fe7eead31-7d73943a06cmr23096217137.14.1796227399507;
        Wed, 02 Dec 2026 08:03:19 -0800 (PST)
Received: from mail-vs1-f49.google.com (mail-vs1-f49.google.com. [209.85.217.49])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7d6e80cb440sm42246694137.7.2026.12.02.08.03.19
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 08:03:19 -0800 (PST)
Received: by mail-vs1-f49.google.com with SMTP id ada2fe7eead31-7d2db1b9bf2so4480656137.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 08:03:19 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFaNx03BvD4NNBPBvfXKPVfOcywWlLgHPHzqGvCv6pRtL2IJwrzAm4MYkmBm5rtaBGrByzJbXsA2c5GPrQ=@vger.kernel.org
X-Received: by 2002:a05:6102:3713:b0:7ce:645a:13a4 with SMTP id
 ada2fe7eead31-7d7395a933amr26127183137.20.1796227398857; Wed, 02 Dec 2026
 08:03:18 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261009165710.1320233-1-prabhakar.mahadev-lad.rj@bp.renesas.com> <20261009165710.1320233-6-prabhakar.mahadev-lad.rj@bp.renesas.com>
In-Reply-To: <20261009165710.1320233-6-prabhakar.mahadev-lad.rj@bp.renesas.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Wed, 2 Dec 2026 17:03:07 +0100
X-Gmail-Original-Message-ID: <CAMuHMdWNF6HiMUtx-=Wzv516_5MDmyq8qqd+NGyFzHZ1nf1YqA@mail.gmail.com>
X-Gm-Features: Aa3M54pkzx7AZ2DJ5x1fNZT1ScuFfjdMkX9B6vLUyuS46iXyvws2s1uYQfo0BO4
Message-ID: <CAMuHMdWNF6HiMUtx-=Wzv516_5MDmyq8qqd+NGyFzHZ1nf1YqA@mail.gmail.com>
Subject: Re: [PATCH v2 5/5] soc: renesas: Kconfig: Select POWER_SEQUENCING_RENESAS_PWRRDY
 for RZ/V2H and RZ/V2N
To: Prabhakar <prabhakar.csengg@gmail.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>, Magnus Damm <magnus.damm@gmail.com>, linux-pm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
	Prabhakar <prabhakar.csengg+renesas@gmail.com>, Biju Das <biju.das.jz@bp.renesas.com>, 
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Content-Type: text/plain; charset="UTF-8"

On Fri, 9 Oct 2026 at 18:57, Prabhakar <prabhakar.csengg@gmail.com> wrote:
> From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
>
> The RZ/V2H and RZ/V2N SYSC drivers register auxiliary devices for
> power sequencing, which require the pwrseq-renesas-pwrrdy driver to bind
> to them.
>
> Select POWER_SEQUENCING and POWER_SEQUENCING_RENESAS_PWRRDY from the
> RZ/V2H and RZ/V2N SYSC configurations so the power sequencer driver is
> built whenever SYSC support for these SoCs is enabled.
>
> Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
i.e. will queue in renesas-devel for v7.5.

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
