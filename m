Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796826181;
	b=3nkBjFDtOjTkaX9RUd+SDZbfFK2hveFOrqcJOCi10n6yr8XthPC+LSTOjRsAzV4GnP1g
	 1c7u4038iWgybrhM4MNCFLmEdm9h3He3Mi4tPGUcJC30tTm/0kEHS6WP7eZhRunK6hmhT
	 Iwe50lRIuckpxFTurzMGOZtGoFsWKgvtnSPVTep7i68KfG8hiP3TxPTQ9zSgE+Ba/ddes
	 mnM5bSev0NDYkMyZ3pbFjMx2nS1aOs4bH7qNOYsnMftHyYIoVYa84V1lLOyoc70FzZf4g
	 deSgeVYvN5ypLMlHnIkc4Dp2k6NATtP4ToN+VIEED0ud2/TLvqCbfz7dQRbP+M5N2Bg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826181;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Mbn3uCs3F5Cauk4c25Elj3lr5uCMTUJHJ6dntm8PKQo=;
	b=zGUhXJ14/bRzO4odTGOEteKmq0vkBefJovwnVjBsevoawyOn9fVTXGy7cKhc4S/TQxTA
	 De86pFUhS7jwpbMnKdKjv04AfF5urqpWrE1JTp/X+Ijgzcbt2uZQQQSJKCQgQ0/RO926S
	 UuceQHyRZ4ZpOv/CDkUGB3gv5fVhEhQTNJ/20MvfLPdn1/0KYHKQ/M2OZExRBZXRMJh6O
	 tvTO8eixdTs3AsgfAubFWi4M9ZmOyTpPPA20GvTywhqaCW8zljy/EsW6ztuu6aSjrX+oe
	 BkfRxACrnrHxwro5ovCsQRGACJPWtMx0yX/0dZs3bJiMZ+QWpEwysEif69jtpNBvLUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ToSuyM3j;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01D09606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:23:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01D09606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ToSuyM3j
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso1235328f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 06:23:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796826179; cv=none;
        d=google.com; s=arc-20260327;
        b=bczxtrfjKlBcsYtS5xq3igtjogDSYGnbwp1LA5cS7gBTntgkC9Q8L35xePSL1oqLw4
         QgVYRZYq6uhhDrLKNiHZMUunlZYOTqpveJSkEU6QiHr2NNVOtXvjjCh5FvBc7E37othD
         +b1Vq7sJHPibVtg7vewxD1P4dH/wLTospJ7xm/lT2zFuyUYZu55nqlw/ZgdqK29MFr+O
         r8PLIyLQ1DD2Dhql5ERJfb4b3J2Ge2p/T+jW/rXsv78AlQ/n38djiX1PDX5peBrCGP0Z
         icq8RflSsEsMpG+j8HuGn3ZvwKqY0qHIvmhkgp8SDcPUi/20TcPWcxVJhD+TSrCmZwwf
         obNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Mbn3uCs3F5Cauk4c25Elj3lr5uCMTUJHJ6dntm8PKQo=;
        fh=IDUdT2kz2cRKJ5bjcv1Lua7sHLgoNekatybDMmoov4w=;
        b=aAY1LEVIE1mjMImNrAt0ntcUp/rPkj99aFCoJI2oe5GaGOjY6T1jLPWk9SylDwSgrh
         s0KJKC1JL0Yq9wnXzZXvyTCYfL+DjBn/Z0C55hVWuukUm/1gWE3Bx9O5ENJIDLKcvEW9
         ibgVEh/VS7tDMYr5ukJzBXI0Y5B2p/5+FlX6MS5Z0I6uueczgvImkg/6+2/jhUzFaYk1
         Xk56YlD5Seogr5dnTDBEnVJ8YpNiGmxNX2V09WrAvI0Nn6RuZrUaK6nTl0o7gAErhHoN
         0McJiuiURaxp5XH4jVU7jYVaVkEk8P0e5336KpQggaW7UVbetGoJaB4WN43CbdAY7yfS
         GtoA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796826179; x=1797430979; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Mbn3uCs3F5Cauk4c25Elj3lr5uCMTUJHJ6dntm8PKQo=;
        b=ToSuyM3j5LXPjT2RQ/hkeOfzKbzCYomwSTABLQKivOn2olT8bcY4kzldgEYxbpR/kg
         3E/WKHSKMep+I/x/bO1ep74OcCzu3o4pQ9I8kpYb0HQ0lMY0322wMn7LgtrjtEWXvvDX
         OxVtzZErdeq7LQKhee4h8s/MoLk5uAgqHneP9Vl2JqvtqRo0PGTuMAT5rhNc7RFwyjIQ
         g9ZrpC5DDDAEBX9PXj1u/uIwg6UAprwKsL1LCWZXH25LG51JKBEoHc/O0wiHpOe2/7vM
         gFH7LZSV9i3a/8rGmerij8eDRaat3FEjoy5qs7Prw/vJu69m+NKhIO/X3uYqNtIEiNtW
         6qrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826179; x=1797430979;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mbn3uCs3F5Cauk4c25Elj3lr5uCMTUJHJ6dntm8PKQo=;
        b=dJ0q0EoxkQDbBkfulULa/xSNCiSCBuUJ2fRmP+81KQSPIN1Rib02+72rmBOtiXN/ei
         c6jSjgE1b5T9SSO+96tiHF1T59iIdkqZJ1auRs85meqmseXQV2IYQNbMPvkV9d1pRF1N
         ZxirlJsAhOO+7WxnVqK/fqWHS9ItpuCLWkm0lvyNtWm0xzrqv82ey1+/Uu09Igv9/DRo
         He0xpCnbI8kpF9sAUP6zzTZYOCVnnvJlhfxh8z7Yo840sUouopnf5MKQgq1jDznT7Fad
         FdWRciee3Ej9/MnE7XZK3Kh77jZCfqEpJSNy8/SuKta6hn7FuR/wDQcwu6sGep3ecF6a
         Osog==
X-Forwarded-Encrypted: i=1; AL+hErHEWXlVAATqYeZkW1LsO3Xvh7NMXFc44gTtTI0PwuAiOvgaIMrDGayq+e6neT/HFtBxR+ooevpdV+VCDf4=@vger.kernel.org
X-Gm-Message-State: AB4q+uE84MWR1X60AinK4Pk4sw8RgwT75+4uGgcnxfSECv9+eDK+m4I1
	UTktRZiGjKOYTsDTKfuFDqwkApiIszM6lTq5her60rUbUZ39e87cQIwXUJ0upXvZNLc6L0Pz82X
	P4aE9ykGRDtmIoTzE6YrSfUG7RpLWQJU=
X-Gm-Gg: AZFdTZeZkxjWAGMOlHgTrKBwyy8J2DRadQl6VvFGZXGPDpCzpLajnRgDk0PC/Fn1fVr
	0mJKOU5GUWCLKrPALURWl3BpIMAXsemViu3S29QNznRG4LcgoeHUkelcLjsJpk4PawnSd+jstIk
	uo84P6/YONmxTrHJnzWDkFUVgIOxYCLFJzXvFbt2W3p7zN7B1g1HTUFixHRlRq3Mp1WWxgketQn
	so1VLpc3Bn2KVULlvjqmlcZ/s1RzUKePDmbLF32t3oxNSt+ha4T+2pZiA3WPQNj2gUM43w5SjBv
	rz1Z4ndyyp7ddhWho4g5ngrgtr8xGvp8G1IqzMO8iDig2WL3u4nuGRnn6SYEvYtgiWdJZBKHFgT
	F7VStQsB4yO6vgmIu2qSvBRr+C3xCx7KoD/wxYJ6DqSaqYkDVlVCubrUAyv/3BoqVes6mW3SNb+
	oy8CIhbSn+MDTmO+MZKRjgsAgVubL7towFdQOkK8cQ39m3mz9E1IGzJA==
X-Received: by 2002:a05:6000:288f:b0:4a7:1fca:e537 with SMTP id
 ffacd0b85a97d-4e046cc5205mr5537930f8f.9.1796826179262; Wed, 09 Dec 2026
 06:22:59 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208222554.1468689-1-yosry@kernel.org> <20261208222554.1468689-2-yosry@kernel.org>
In-Reply-To: <20261208222554.1468689-2-yosry@kernel.org>
From: Nhat Pham <nphamcs@gmail.com>
Date: Wed, 9 Dec 2026 21:22:47 +0700
X-Gm-Features: Aa3M54rCojWywuaMATnKtvovEihSOkpHoko5vhKHU1l4wWEofIZ8jBo94y0iSO0
Message-ID: <CAKEwX=N1dwxF9aF+DKHB1f33j_2HJ41L4oLve9fO=dOHMzCb0g@mail.gmail.com>
Subject: Re: [PATCH 2/2] mm: zswap: Add folio_memcg_zswap_writeback_enabled()
To: Yosry Ahmed <yosry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
	Harry Yoo <harry@kernel.org>, Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>, 
	cgroups@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 5:26=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> wrote=
:
>
> A couple of callers of memcg_zswap_writeback_enabled() hold the RCU read
> lock only across the call just to pass in folio_memcg() safely, which
> leads to annoying to read error paths.

nit: annoying read error paths? :)

>
> Add a folio_*() helper that takes in a folio and takes care of holding
> the RCU read lock.
>
> No functional change intended.
>
> Signed-off-by: Yosry Ahmed <yosry@kernel.org>

Reviewed-by: Nhat Pham <nphamcs@gmail.com>

[...]

>
> -       rcu_read_lock();
> -       if (!memcg_zswap_writeback_enabled(folio_memcg(folio))) {
> -               rcu_read_unlock();

Yikes did I write this? :P
