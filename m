Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796587673;
	b=P/4mpi+zzvJ3QJs6UfUYx/h2nsIkxCFmzQWBrzmNOWKiy0WBmMzBkpbfvokpRUYnbiq3
	 v6+mCHjy5uKbXhZGJsFq8RuEWmXdTLeA1NwuB+eRCMQ7CfefLQO9KRd10v4gjv43Atznj
	 uxbshGPNmnk/Fqro666ALoAPWcTbMYlHVERMt9ptGbhV2O4FIwe6T/I0lvPiNRlgQpXVg
	 YAqPXpjk3C3ErFZ/aBknw9jmVCiwsqTIX8HjsJUuOSHZDyagfElwdmpCC3PMSqwxLGOh6
	 gRNuGEa2UjnyY95VSBADYXrsuO3O+Mevs7DWPbKtd3uYYBvpAbvxHgglKMe1M3OQ4lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796587673;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=F7YR3gHa6HmUIK2gRdWdYMbgvYDxzNxD5zI3y/C8WME=;
	b=LStfMkDUPbuZEhYnBs32DD6uA05JU1estcnWXuEdT9yFjBzJD6EmYhFA/oheRdvOIeZw
	 BOs7RYMejijLL7eVgJ1si+2+ZDGZRrMLSeQgUNhi2hQwru7WuM+wxEswxjGtYileC+XbK
	 Bvp7nxQK91QUC9E6744qOmWIseJng0czJ2M6N1l4dhndnJY/lXViNEjkzBzLuqc9z0HTQ
	 InohRXYamr+P+IyljG9ZMmz8jpcWZu51hVMSPAP4/ZJO9kOdRPnC6jJbAlZwA+lOT1VIa
	 j1YytPTPIuoYBTHajZFBGAP3yWnLM8YeoW/qWH+DBHJTqbr8rN2HGA3KCmacqdTw/zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.177
Received: from mail-vk1-f177.google.com (mail-vk1-f177.google.com [209.85.221.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06403606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 20:07:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06403606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vk1-f177.google.com with SMTP id 71dfb90a1353d-5f03b2e8479so58834e0c.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 12:07:52 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796587672; x=1797192472;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=F7YR3gHa6HmUIK2gRdWdYMbgvYDxzNxD5zI3y/C8WME=;
        b=b5GDtck8aSGoJdl298InaZkPI7XYgWvCqJyd/QBnhKADy+kqZHOXNG4Bpi/t5uSZ+f
         qCXpPlV2gCYCrTBKQDvFHgpWu73QYxku102qB+esNmAEQWZ9SXIIIa22GJp2C7VsV44m
         z0RREVnqSdVfRecmtxXQLdjBgc17ptE28PCNEztx/mbPnvPuaFPWwQfFTj/jwJKyfygq
         bBAnBO6T+ozI4qgeL41rUvRANiszSwjmQbq6NO764R2COAytbpDjFWkGz5hT8ymh9urg
         eJg6ZvTDdA8zjYvFKh/AnchgcRrkwuU+2Funr8VstRsSh2ipJ25TmMbaNCdsqD9KUFIR
         vhPA==
X-Forwarded-Encrypted: i=1; AL+hErHVf+nyPg2dUSuoxiR4f4Loa57B+rXz6LvkIfmoUqxkDny50gpFU92Z24T0Ey8ynMlPUQamCFE4WmZ8UMc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9HOwyHo2gtW28z8oSDLgARzWPK4OEaZaTrRJQWZoe6gcifBCwx
	nxyIMB4/cg3256S9b5knpaT7rZfy+hwHtxagiBqXxRJf8vYNQc+uJ/xlRYKiDRij
X-Gm-Gg: AZFdTZdTgm8VLn7/Wt39HPRO6izxS5YEIqLB3erOqVL7c7b/D3vnmyhxk05cohkP9Cc
	kbo0Jgo/J/c85xBfStnlyneEqMAQ1L/hMH86vqjx2+rA1OoFhXNdhmXFIBTavh25F0yJsA/UW+l
	LT0Pi4vEsMA1mTg7HOQLtbesQK7tKx0OZeNVZCAjuHvh8j++VGiyNT39OtRiPg0wXH6CXlVbDMU
	JfqCs6f3VV0m3qNSUX2rzxtePN8ead3XjTMJzONC/7Dt6EVwbH18d5aB4A9TBYff4PyGIXRbMlb
	DwzXyplJVg2A/w8wmWvWxrJ1KLAuYStjgTpyAq+2dkxCdtK6fWirhbsJrZ+PbxTfs5CmZCV2SJO
	dTWSwdxZlga0wznBfi6etMUji/hg0d32BU4V8w8GQTsPa6S1cpzQxpmZoDiEcVGMFv7rWhGjKHH
	wv6wC2RhaUoBqUI60exTEEPp+PdOAYR7tATgj2uRGQZxkcoETVNtXOIJFPMlrr5YCfS+lI0rxgj
	QQbACGXGAOa++7H8AVzvIWx7Bbi6T2YV2OzSaJBNyiNskvVm9+EbhTnAQ9dfmT3QPwoZ5NCW7/4
	cKfCD6AIx/ttXblAhqJTVfv94ot68EDBET/vNJPE0nsqPH8XhG3t2fhOi7QK4yXM+g==
X-Received: by 2002:a05:6122:1d03:b0:5d4:1193:73d3 with SMTP id 71dfb90a1353d-5f01cfc9eb7mr6941608e0c.14.1796587671957;
        Sun, 06 Dec 2026 12:07:51 -0800 (PST)
Received: from mail-ua1-f41.google.com (mail-ua1-f41.google.com. [209.85.222.41])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f01d1fe5a2sm5003863e0c.2.2026.12.06.12.07.51
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 12:07:51 -0800 (PST)
Received: by mail-ua1-f41.google.com with SMTP id a1e0cc1a2514c-99e0082c434so460631241.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 12:07:51 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFE2WjoyfRSGPAF92ZQpKo2//Sw7t6HGv49vmtSViPuPnHpqZp9Ek79GuLjwB5HSn5+/oF9+fXWhAXUaVs=@vger.kernel.org
X-Received: by 2002:a05:6102:a53:b0:7d9:9d68:1bdf with SMTP id
 ada2fe7eead31-7daec813eb3mr8005802137.31.1796587671619; Sun, 06 Dec 2026
 12:07:51 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261119123558.2108296-1-daniel@0x0f.com> <20261119123558.2108296-2-daniel@0x0f.com>
 <CAMuHMdUA2qqbEbxQ7M7MvL6ZO=D4iocn+QhCpfSBNiAWiRnRWw@mail.gmail.com>
In-Reply-To: <CAMuHMdUA2qqbEbxQ7M7MvL6ZO=D4iocn+QhCpfSBNiAWiRnRWw@mail.gmail.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Sun, 6 Dec 2026 21:07:40 +0100
X-Gmail-Original-Message-ID: <CAMuHMdV26AY8O=0LafWJ9Jg=W6oABpOMi2vaKASxgBCv9K0+Ng@mail.gmail.com>
X-Gm-Features: Aa3M54p0TEAersGcvQKX8ysTNGB18d_27ivkqscd0zFUUuLUfnaqRtbQAOhvIko
Message-ID: <CAMuHMdV26AY8O=0LafWJ9Jg=W6oABpOMi2vaKASxgBCv9K0+Ng@mail.gmail.com>
Subject: Re: [PATCH 1/4] m68k: Add and use wrapper for FPU inline asm
To: Daniel Palmer <daniel@0x0f.com>
Cc: gerg@linux-m68k.org, linux-m68k@lists.linux-m68k.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, 6 Dec 2026 at 20:57, Geert Uytterhoeven <geert@linux-m68k.org> wrote:
> Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>

Oops
Reviewed-by: Geert Uytterhoeven <geert@linux-m68k.org>

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
