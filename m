Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796583939;
	b=Y9kNQp9pWXFCgsWFnMPPD4oxQSiKbb0Nz7DvCxGns+lh0acYj6LZ2zcHw8dJNdvXZqi2
	 ftqndMznQ4OT5wNQjfu7A7kurlYgEBnSIfF3NAO8BRqP+6sLLzmgGMEHVIgmIXOGPZliU
	 op5FDHL6yBtcngB0bX9jIk77NgtGVn3P891RXivSjiqcH7bQ36VloNJz6cnbT3/ZJB1m5
	 xShHl7I5MYiBo01T/4KdcQQMHPbIhrAK1qE8FRvQHA6dHMyiZRQfXkWWXE+BKVSwgHaMo
	 Ucp4yt+ejJ9vVWNOGe5wEDiLtvgwqDxqQFsO7zR0FyjJNhSxFB0U9NIKS0A/eK6DFTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796583939;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=CPOzWIciHQJzRdN8DiXONE7lwXMJKF4CdGfS6GzEnU8=;
	b=CDEeUF6CV8PEQbmWRfRDaW7AIOn9Kq9gFDvDXgpMFtVNitAwvmOF8CafuYL0icWOKk0q
	 h0DDHs5jzd1j4VJY5/Kyk1ImEaJnovNQG+28586psym7x4yaA//xlGuYiymOz7SwQWi7q
	 Ste+EPEoUvOf9/EB1SLlI36mLRdYJG1AXylnXGDJScITR2R575bPbHye74ocvz4zgWic6
	 TNclh3kMsFNjGXp9MdHXoMATM9czmDRoU5q/DoXgEYRnnr3HOTM6All38ZHVImOK1RHV/
	 BKuaeUoivvdqAWfqUKo6EQdxaJsw1gO++tUaHjRwyDBQlFsh9cTIxtgffPEhb7UeWQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.222.49
Received: from mail-ua1-f49.google.com (mail-ua1-f49.google.com [209.85.222.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45BEC606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 19:05:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45BEC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-ua1-f49.google.com with SMTP id a1e0cc1a2514c-99e1b352df9so611769241.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 11:05:39 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796583938; x=1797188738;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CPOzWIciHQJzRdN8DiXONE7lwXMJKF4CdGfS6GzEnU8=;
        b=hXEVPyBqXdP74yvwlI3KjM6GqJNoEQDkoSVif6PjxsuYkrVAMAHlgXX3UUbpT//cI0
         p+W8cecUGlz8jcpJG0XXaOYvX+gg92jSKgN92uLC9BmenOHYA607EAx43Up27jI2JYZG
         3E7gnhrDMkUn9EvTi3EgzKlAUZnjJ7/Lppu1BrR/iOaUkR2YMWfmuaGAa1EM8wjmDSFg
         mmfxQ+1K0Gx42LJQUoD3h7Yr/lPoeWKePukP+0hC6H7yEczMz6DLIs8SIZ0tWbulqCYA
         iS7Alxp8Up9FatyiwPqJ5MtATZZoAXjiJbNBaNSdF1hYqZDue9UiJNDtsAww5t8ZYofB
         +i5g==
X-Forwarded-Encrypted: i=1; AL+hErFVmERTXQAX+cZtKu7gwnUFaKjrCdtCMATB4gwXaCE++bdpkU7lk1QyyYFaAFFU1ZfoNoXEH3wCv+eIl2c=@vger.kernel.org
X-Gm-Message-State: AB4q+uFTnkBRwype1QfFzlVfZkit9akNg5JWVEAs0M5A5EzaZBmmtEWV
	u+qig1Xv1MsvymnrS71JmpePsMYnxD/xNTIhW/ZAdAE9/36izmQxn6uHuWv+GDVb
X-Gm-Gg: AZFdTZd5Q/oFVKQRXMlHxx/gu3rSiiuBAA7OWfgoh9AZoXxfLVT8OrPDvgcM66FQXrr
	juYgZtnFjNgK0kvAFf4ZBF52xrIcSht76BUDKHkScsKOccZNSx2VLYQfU/6A4xXwV4/3Xd24uLN
	seV1sTjWAdp2ZfRUgy7C5BsCrnaeBMLI5ALK0lRGmpUcKl1nJlP6DVoq8eFe2iQuwUpPlxgVbhB
	aZ6q/t7c3Jred+SU9/Z0RzAedyhnv/BaIhQBjSTPpjoIPouKSqUyIxk95BU7qq4g3pY980neAyE
	7r5341pbYDXi1KYbxiHlfX+2gfMmsBjf1XIjaUMuI7SeNJmtd6IXIrMAzMteMWf+F5SuPN061IZ
	f7QUMcXJEbhawqFnxw/p6aKoMH5lcp2Gnec6lstllbQpEhhbMg9jP4c5A16ZYL2g/wJSlppbM7y
	RyqeN+zvHZclTgE43nBSl/Ja7sN8LmoG8rOzs/HvMA/WDOoUrX9oIjbwSonEcCC56biMoJMkZRR
	v7ER5lIDYDgI1k7640MM8A6uZ1gRqYGd8xq6k2gF+ICkmbb3T7MZS4G9zOkKdUBpnJGzeLb8tZo
	K816UHtbFcIlrlnx9z+EkdNi2kQFtNwvkTvf0sueGpnXRgVKuPzvX14Eicz/dz4A9OPvhQ==
X-Received: by 2002:a05:6102:4ad:b0:7db:177e:8279 with SMTP id ada2fe7eead31-7db177e997dmr905279137.16.1796583938314;
        Sun, 06 Dec 2026 11:05:38 -0800 (PST)
Received: from mail-vk1-f181.google.com (mail-vk1-f181.google.com. [209.85.221.181])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db1f05ca4dsm135837137.9.2026.12.06.11.05.38
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 11:05:38 -0800 (PST)
Received: by mail-vk1-f181.google.com with SMTP id 71dfb90a1353d-5eae1276409so929238e0c.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 11:05:38 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEIQewizrBGNrH8bTvTgFJQe5h365qcgwzWpkvfupgmA8yNCN+yLyyzQH7UMpm/3q61hiT6/e8/wzo11bI=@vger.kernel.org
X-Received: by 2002:a05:6123:12b:b0:5ea:de2e:545f with SMTP id
 71dfb90a1353d-5f01cf9249emr7157502e0c.8.1796583937954; Sun, 06 Dec 2026
 11:05:37 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261108134501.404852-3-blum@kernel.org> <20261108134501.404852-4-blum@kernel.org>
In-Reply-To: <20261108134501.404852-4-blum@kernel.org>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Sun, 6 Dec 2026 20:05:25 +0100
X-Gmail-Original-Message-ID: <CAMuHMdX80EeSXW+SzYs=VcRK=Kk1+4UpLCC+j9Z53K_tKawnHw@mail.gmail.com>
X-Gm-Features: Aa3M54o01DPtmmYNLjdCbT4MJJ-a0e3oMy1NN89kT-T8flES76VXQuVrgFivM50
Message-ID: <CAMuHMdX80EeSXW+SzYs=VcRK=Kk1+4UpLCC+j9Z53K_tKawnHw@mail.gmail.com>
Subject: Re: [PATCH 2/2] m68k: amiga: Use clamp() in amiga_mksound()
To: Thorsten Blum <blum@kernel.org>
Cc: linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, 8 Nov 2026 at 14:46, Thorsten Blum <blum@kernel.org> wrote:
> Replace the open-coded period bounds checks with clamp() and remove the
> redundant comment.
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
