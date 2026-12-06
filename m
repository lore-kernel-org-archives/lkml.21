Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796583739;
	b=4r9SKqbepL4lV2ZA8cQXKyS4Rp13f1jXSEyTUCXDnSvMtYDRpY4KEyfL8Ywg+ACu26wI
	 8byqFn1I6d08x+Vrkbph+huUoNusBN51xnXB8b3JxmeFJ/2DQKhtYkvCny/AwBRQqSoCK
	 QgybclPZTAM5RcxKjvJgXUTAIFkhWOc7n5nKAS8LDgSq2z6OdCQf1zq114dq1wFvr31yi
	 fDXbchtZU6Knf2EEmCc85+rCCghP2v5cY2HxQWR3IyxqX1ewgZSpffBfLXoqbIk662NyL
	 p9ruQPQI4a1ZaFo7ZomEAFMTgqFi6o6rfpSN54JmOeZZtxRDLgKmYttaoTFWymmFvjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796583739;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=GnGaVyaJ0kAc51tgqkB+unSRlsyhLOZgrRkuAp8DKH4=;
	b=jzkqRIV1FVokGr8+FOb2o6vktpu0Vs2hqQwJ4zKeA55hc8q1mYMFuRybWpS0mBPcYNlG
	 ypDg6xZJLa5WkOUBy5Kq5BpC5R4tWE67ZkaipaQhCAPPwNPy9rgcQ/uHcUnuKp+woK0hM
	 L32/orqqWR536EUIJ5HDUZsceJv9Z6bSO9Vzt9Nh+pbsblcax5K9tOyX47hqY/FvVoM2i
	 5X2vh1RHVhoIGGevAMtGzZTn6zlu2OwdINeRHs1yaSMTZXKNy2JxwOtDKe/WKMB4+96So
	 NpNqof5ljWML1uOWypf57XIn6dktZP0INF8E8js/eez2UL1AOtJ7KsBulQOQ+lZ5Mjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.176
Received: from mail-vk1-f176.google.com (mail-vk1-f176.google.com [209.85.221.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C8C0606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 19:02:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C8C0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vk1-f176.google.com with SMTP id 71dfb90a1353d-5eae1276409so928632e0c.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 11:02:19 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796583738; x=1797188538;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GnGaVyaJ0kAc51tgqkB+unSRlsyhLOZgrRkuAp8DKH4=;
        b=Y9YmDHHN5JoHr2l1eW/eluvT55Inp0TDAyn8roMKNVlKaoPHSJNH9JfRRPCIZd+OcE
         JyfLfa/JNLTFWBB76sKnmsK2eJz2+fxqBYi79cnqzbv2m1I8wL+/1x4aGb6Abv3rnjtB
         GkFoiG2DvXbW00wzg+oQ+vBvI2GCwTMMR1Ac6OZ1zHNUS9/5mVgZxxI/P0+7QsqidQKY
         /rw3ZBspKkASTHYjp8DGpb990hZZyHa827ax2OfB4DpN30K4k1EPZrCVJ99n6JxwzK7A
         KnV6J91gBMPyyGEiFzOjqBov6dixvLc+JIw5+yluaaHG7s38lpaRzXaXuzQQfhu8OhPB
         3JsQ==
X-Forwarded-Encrypted: i=1; AL+hErFIOSiCO5TGwHJvDqgmhcpecwtJc40APV5TwMZpy7M2sQlIQ+ypz5JrK4yUyfZ9q/vyU6HrGwRb40XD4eY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZNk0fv+1qOS+kw513k4Ws/wsnoN9sI3zYJzHbGeQGGgpJBAH+
	laB1Gwx7LtQk11yc45m0V868sWXCte5qhTDS8nWTzkvTZPJu1riJhn77JiJgrjNK
X-Gm-Gg: AZFdTZfchd5pXUNpIxxWBPdxoGnJL5xo6sBLMugiENXYBBsaYEDjzKZaLyjNd6A0Nei
	YpL+hMhUnVuanKsEs/Uerp4pmNuynwRSCDR5BzLD7VANySLlGq7NK8pHVInCbh3hDjEUPpqqdxM
	bHOCoETGxJCk+krjRUnzy2sfbhwJYWshuimhWCu0BLVN5l3ou4Cx3wal1sDTVfxD1ZWZQ9WC/BR
	SNBttONYr6hkhvP66jems4ohGsb9XK6VoO4dlp6iAwMWs/7DEBPyi7sa2LcOLUZdHq2vkcO7twD
	YXmOT7pevOdEFZPmawlJLyIT2K8144uK4eef8niuK448szJPG6er5kR/jSQ0yYp5Xej4jOGIdtH
	Wd5tNXijLyaRyTl6GZHyk9ySPrkARj6naG4voTU6+71B37iBUxt96FHpVjhQ91cqQ6AAgRDUpmR
	Y3rPQaCTZp50fKK49h6qsJ3qNBsh6/FSSTskp5/pF9J3OQON0sBxV2A2rQaAtEuViw5YxUdvBo0
	3QOIj/vJvxKs4WhG0xzMb8VKHsvafKEgi9ZUd4GwMT3tjBhL7+QwSeX7Jicod6mYdpHp2LihQ2n
	uxscRusqyDcCZqgnxJlQNm67cigNZcRayENM4AnjqSVxz42UzBmZQYVNJ82sa9fkIHWC8g==
X-Received: by 2002:a05:6122:4201:b0:5f0:3c86:b775 with SMTP id 71dfb90a1353d-5f03c86b8d6mr336040e0c.19.1796583738469;
        Sun, 06 Dec 2026 11:02:18 -0800 (PST)
Received: from mail-vk1-f173.google.com (mail-vk1-f173.google.com. [209.85.221.173])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f0354d5201sm1372285e0c.16.2026.12.06.11.02.18
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 11:02:18 -0800 (PST)
Received: by mail-vk1-f173.google.com with SMTP id 71dfb90a1353d-5f03ccb1e11so16180e0c.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 11:02:18 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErExQVKuib1+i4DcLFhfnKcTMxRD8RC0DZm6Ep+zq8MxYbCPQstdwtKytCy11CJ+VNoZtXHWGf5CifZmXr8=@vger.kernel.org
X-Received: by 2002:a05:6122:6b17:b0:5f0:3ce7:832d with SMTP id
 71dfb90a1353d-5f03ce786d1mr172912e0c.22.1796583738072; Sun, 06 Dec 2026
 11:02:18 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261108134501.404852-3-blum@kernel.org>
In-Reply-To: <20261108134501.404852-3-blum@kernel.org>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Sun, 6 Dec 2026 20:02:07 +0100
X-Gmail-Original-Message-ID: <CAMuHMdWpyaOxdqSQuRUb64uKCdMLUyzaY2q02r7Vupic7zOi7A@mail.gmail.com>
X-Gm-Features: Aa3M54prFA0rRAaJvrMU45NBWSl05pNdZO84v_Eet8fHGI7ZabHkhJ2bzj0UDcc
Message-ID: <CAMuHMdWpyaOxdqSQuRUb64uKCdMLUyzaY2q02r7Vupic7zOi7A@mail.gmail.com>
Subject: Re: [PATCH 1/2] m68k: amiga: Mark sine_data as __initconst
To: Thorsten Blum <blum@kernel.org>
Cc: linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, 8 Nov 2026 at 14:46, Thorsten Blum <blum@kernel.org> wrote:
> sine_data is only read by the __init function amiga_init_sound().
>
> Signed-off-by: Thorsten Blum <blum@kernel.org>

Reviewed-by: Geert Uytterhoeven <geert@linux-m68k.org>
i.e. will queue in the m68k tree for v7.5.

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
