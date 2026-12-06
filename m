Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796584366;
	b=HaMlcZptNbWbGPPRPYC15A6ihtnEBdE3h7GP4ao87LkdbXPQ+Ny9UIB6YCuMckfhCNtL
	 jxQ8s8UYbExErnAO3wcav5z6a3hIeOkPhfBRP5FvwkwWQO7sErpa3rAR5cnoBDxtfJU5n
	 ZEdx4qdggeetb27T03y7KT+7PDgBaX21OgKLuqyuLIJ2sr5Y6CqrskHm2fv9oVqgATIg+
	 FJsrhs9lOT5EjW9cjZzrDugBUS4ejgwoV6Nuju0Gr5KfA5ADZ3PPKjFyuFFCvP6opqcV3
	 K9NwjgcjN86daYp6LNM5m4oO7FvReyehGdcFzZ2Af5rFBj6ljLX/L4CmHRQc/uzSQPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796584366;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=ACeCDnFrx7OJtRfk2LNDXTHd9q3p4XuSddpjiT9liA8=;
	b=0Gzo77VHhlVNl01T+FICY6vMcLBS0lnohPgXu6Xl72NzbQfZ5qSv1zrivqw+3C70iP6M
	 dgz/bTl2dkW/6aojztTL+FbmwXpcy1/l9zhFDSpKGcR32pFd0mWo5A8zDeRPsUU+Xp/TS
	 QAqVlpFO5hmuY5nkzOA+Op/BIBCGHefihnIKsFm50YlH5t6drIDuojNtd/j6dFhe/riYT
	 xGVZpD/PGiickq030xlxQiXIuGmeReUlAeLraryC6hzhE0kEfaDh74ILw1nhVUp6xskP8
	 qF0ZtmfJlvG0TbJfisC2gSFhtgjb5uPHS/zTpRxTOisGUkNIzK44s4N7FkClLCaAZOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.176
Received: from mail-vk1-f176.google.com (mail-vk1-f176.google.com [209.85.221.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B17E606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 19:12:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B17E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vk1-f176.google.com with SMTP id 71dfb90a1353d-5f022572c85so1235616e0c.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 11:12:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796584365; x=1797189165;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ACeCDnFrx7OJtRfk2LNDXTHd9q3p4XuSddpjiT9liA8=;
        b=nCePyANpZzDfKXknavxCHy4pQjNOd2DFrVRJYcEKlHCxod1lbgiU+9YP+0rh9a1vqb
         p2kuO8uCDV59FHHjne2z5Y/KKrno/08L2J4XApHr823EGoD5/EUQtQK+Yf3zxLxdkMe4
         3MMGc+kCIcef6YbKxAOGSf6jRKz2D61og/aTU/zyylZGJQptrXQmuZpKBXdsHM9XKRWL
         tTwVMCYk9EQQuqo/L2t2YmUR+ulgeNX8H6+HaW7dLJCNtN0fn15aF+TW8yTR6U+tOjYS
         oHL1puRz0vyC+OZte4HkQau6F33DHW9rqUPJjC70Ydf491fRvckUfxbNVugLPFIoRXyN
         ZuvQ==
X-Forwarded-Encrypted: i=1; AL+hErE52Cyiwy4tsYq0pBoCGhyqPQUcPW5t/JzP4RU76QJHKbJsf9BC5pRNDxyoCOGaeJ4TdO/lU76E+K/+oAI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpNkAUGIUhMQkfcvqaKCMy42b/d1pIiW4mbFs2FMcEHANyy9lS
	T+Srkd34PHr8M1a2K4GN9KdzDetkzqTYb031q57XvgAnAQevejZMWDdQOLM4oy4F
X-Gm-Gg: AZFdTZdeSdmOPazykX0RkchFKWC0JizeToFKuvmwQ4mFNsbf5BrUto7eD6BQnluTUl/
	oprMVF9WgYjYszusYS1zZvbEhU6x1uvbc7uMRQpSuEBMwikNDx3cLN0GAcoK8QTZP3J/DyU/+s5
	Wah5XBn9RvBJcg+M4EaA8VkMSGViy/Fs6nSaODxkvkLkC4rK1rpSKMu7NQ1h/NfAk8l343BBQpx
	Mql/wq2UuVxCkai3Y0gBgdYIJjy+joNF0nPsuhEgMyqAFGneUt/aEaVQJn+Nugi76BGQZsQCXUR
	0CM42/tZmEFrj8fcta+gyc/LH+D70VPEOgP55A1v/q+HARbiM3pqSbk/i/a3RrF/PlseSTxjmW3
	4AAWZ1mwIYux8nRuFrZyDJ+VJ/LHbK+VsA2EzuUrdqS/O3xVYzS3XTBy//OOuovJEfe97KXYR2O
	wcpyvjIKls+M0+Je3E6Ah/F87CyQUAPv9TREpWDMg41ewVwoW/ld3grKE0X14K7JdwQGCtZlDLd
	190dXKM1174f0TzrNnd8E/uA8zjaJp0zmIfvXA5STEd/Tp/tZTsPLQE/n6Zqbq/fBsWDG9/h56h
	OyeqCCfwoT9uhr3T5KLRojvs5yqZIMZDXtSZ2pKb2ue2NOOiZL84GLJbTfd5XXjGqw==
X-Received: by 2002:a05:6122:509:b0:5ec:bdfa:8f56 with SMTP id 71dfb90a1353d-5f01cfc3705mr7705676e0c.11.1796584365348;
        Sun, 06 Dec 2026 11:12:45 -0800 (PST)
Received: from mail-vs1-f48.google.com (mail-vs1-f48.google.com. [209.85.217.48])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f01d1fe5a2sm4952870e0c.2.2026.12.06.11.12.45
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 11:12:45 -0800 (PST)
Received: by mail-vs1-f48.google.com with SMTP id ada2fe7eead31-7db1ef651e3so49889137.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 11:12:45 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEhUOImOxwuoOOfjDdkwmm/sOcSbBsulQvH1jTgWAzF8JnHQIpJ2TyUSD80JSaZKSrIGfk++UgkQ2hRpp4=@vger.kernel.org
X-Received: by 2002:a67:ff8f:0:b0:7db:d7c:d5d0 with SMTP id
 ada2fe7eead31-7db0d7cd8fcmr2113020137.5.1796584364970; Sun, 06 Dec 2026
 11:12:44 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261106232402.278217-3-blum@kernel.org>
In-Reply-To: <20261106232402.278217-3-blum@kernel.org>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Sun, 6 Dec 2026 20:12:33 +0100
X-Gmail-Original-Message-ID: <CAMuHMdV0m=aFp=Ak5KBhbEBfo35rAV6ZCorCZs4kqjLX4oveSg@mail.gmail.com>
X-Gm-Features: Aa3M54pf88pc0tco4tvZHzxVSQ-qimLs5Z1fp0yQejYbA2GImSMvqb-6tdGBetY
Message-ID: <CAMuHMdV0m=aFp=Ak5KBhbEBfo35rAV6ZCorCZs4kqjLX4oveSg@mail.gmail.com>
Subject: Re: [PATCH] m68k: atari: Reject bare switches parameter
To: Thorsten Blum <blum@kernel.org>
Cc: Michael Schmitz <schmitzmic@gmail.com>, Miro Kropacek <miro.kropacek@gmail.com>, 
	Roman Zippel <zippel@linux-m68k.org>, linux-m68k@lists.linux-m68k.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sat, 7 Nov 2026 at 00:24, Thorsten Blum <blum@kernel.org> wrote:
> When a bare switches parameter is specified on the kernel command line
> without the '=' separator, early parameter parsing passes NULL to
> atari_switches_setup(), which then attempts to copy data from address
> zero to the local switches buffer.
>
> Reject a NULL argument in atari_switches_setup() by returning -EINVAL so
> early parameter parsing reports the malformed option instead.
>
> Fixes: d6713b4091a9 ("m68k: early parameter support")
> Cc: stable@vger.kernel.org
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
