Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798887326;
	b=UbhL5dywTcc6304cb8gJa6xt4yP1Q1IKj46bidUInapANVjhn9Rbc5Vk920VpdgaQbYs
	 2+Le5Lvq7+F9PWbb1KFFCRvaEMXw9AW/RY35EmZ8P/s+hrhpeHF0Yy+FHAqNHpLWbUXXy
	 CWyWQ9D8uJ3uobdUC5aatrP2ATP2cvVbpP2sBxVUIMLStlPnjj3toGCUXvxzatWeGSC7g
	 DxXPu71vNxWdhyLfpsi97IFt+/Xyl09eW3GXj9/eeTU4CWJS/4v6LoMNkv0/GhsAh29Gj
	 MiS0djJu6e//vhFBTNgiVOfJUCGYxJYbmUiZuEzAuXAzlsRBCNl7WqQWmTzS1MJZbTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798887326;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=C6VYflCbVNkZ+o+oHOuMtMv1iKH3VlekKJwE1eEvDqU=;
	b=MZT6JjlHxdGbbljQK9JSBDgs94EEFnTg9gxWrxZy8RxWOy17Yzhx1+a+pJTYH7M6VlWo
	 m0WDM+BKanOsFchwcoxE7Ypn47w0EZTVXMn3oekbcEtt9bQ2cBdt4Cbz21V7xSmpG0Zdc
	 OwAHCYM2kA0u55k5xyPIh+DzBUsEa//J/4K5gqHCSONv8QduTBi4I/iXoBB5GQ+Qr/JB6
	 uNRQCtCg8U0I04SSqJHt6rEEuZdakd09XSe+eS22Wwrx5gtywNEnA8Dstm+J4TXRYCToH
	 UDyr3ZjYS6CxhTxDHPT4N8PQXpWKC2HURYp/Gt7tXILYIBM6TYZr1IvcdUnFJfKa5xQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IJOGj32j;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=KOzhItDB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB9AA606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 10:55:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB9AA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IJOGj32j;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=KOzhItDB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798887324;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=C6VYflCbVNkZ+o+oHOuMtMv1iKH3VlekKJwE1eEvDqU=;
	b=IJOGj32jZBts7FwX/4c6VYJqKxXIv9xwTe3u4pLh7iCacdz41K6IJwmV3La5yBr5YXtAw8
	o34BGG8+wUR+T6oqkJHgCYDIf1HdLb85F93FI+IbjYeAwA5SbOSZlxCLXdrhi/kS/C8SoP
	7ubjoK4bkEBruW+VBXc0TU5HXd9l5lU=
Received: from mail-lj1-f200.google.com (mail-lj1-f200.google.com
 [209.85.208.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-642-JQE3gnlMNyWknwmr25bg4A-1; Sat, 2 Jan 2027 10:55:23 +0000
X-MC-Unique: JQE3gnlMNyWknwmr25bg4A-1
X-Mimecast-MFC-AGG-ID: JQE3gnlMNyWknwmr25bg4A_1798887322
Received: by mail-lj1-f200.google.com with SMTP id 38308e7fff4ca-3cf80e82046so1856551fa.0
        for <linux-kernel@vger.kernel.org>; Sat, 02 Jan 2027 02:55:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798887322; cv=none;
        d=google.com; s=arc-20260327;
        b=OR89Bb2pV/hfj+b6oZhu+bFwlWW1VTQoAswda+z4slIHQAw+rLhMiMdrH7NVxwDv7E
         MA1szFXW1d2PxZu82VqxNSWS2kvsuvpeSj91SqIM/XeV8DtINZvY49l6MaUN3yXLD+l7
         YXuqHHiDtJMGV7yZMys4xmaJht2YTSevOozOQ7RFWMJeZoLI+tiQ3GdFhdQvJ3sHUJKu
         Dk6rvZ9E7/gScpMT/NLjtwBddqkg2QeKORFoYTUzynRp2G/t282rxq63LBtIglDBuphX
         mECB/6zK79hK3qEZEjUn13fqlF7o7px+MMMWBf97W0ANiC502dv5LgBI1vrbKOvaeTHj
         tLmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=C6VYflCbVNkZ+o+oHOuMtMv1iKH3VlekKJwE1eEvDqU=;
        fh=qkWvNzP6/kNnJacb+RxBpwcpw35I+7esHjuKuPREVaA=;
        b=O6pCuxzclIxjvjTOLZsjOIFvU5svz3xG0GKgy+CU34cjd9B6/BxlpIR0Et6ba1gG+Z
         W0vQm4eb4q75SnoOKfIw4APdvgdSi0XJKXP6kQLL2rHjMUviN6MsfuVqqKntkojR3Gr8
         X762foj+Xo6lDy86csreFJN5S/Ng1on83nyJjEm1SmiLbDJ5toXLNmKPsckUb8XvCns2
         U5siit+xCGQDVYcvgaxKPx9DQ1+Z+yUNAR6Mlpt0adLN8KxSzCPuUAJnW+1+rghwl51h
         adQUs4/anVDQuw1ODX7JekiMd6I+5Nb8OtrKA3s0fzR4UoUVvv3Nqew9X73+P0dQDL05
         t4wQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798887322; x=1799492122; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C6VYflCbVNkZ+o+oHOuMtMv1iKH3VlekKJwE1eEvDqU=;
        b=KOzhItDBRLxvlkXUENsPaBsX9kPuBXXEw9GtlxxScY6AI9Jvo+TIlhhUkw9gOCTryT
         fEx+bvJrExWT7S6nHIPotdfskl+O1yOLYSAne4HyFd7tTXjq4mPp3CZN6EnsY6K8/iyc
         a9XbwOmidb01fU4kUpx59T///AT6qY2mrFBI/agQwtXt6NJ+z+Z0PhEPxYqTspWNxkDb
         g1hVdkqNBJu7g+nvhZSovitFigrxC9BIGZGhpDJ0mf0PAEzHD7gnEUPIzlDPLf9MU8tg
         PttQqAiUyn7dzTGpefXPJtYQX5hpFmYTOgzOkcs/gJHBv8FEsvx3ippOMW2nBwLK6yFp
         iQqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798887322; x=1799492122;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=C6VYflCbVNkZ+o+oHOuMtMv1iKH3VlekKJwE1eEvDqU=;
        b=jQKwwd7NmpV27WP8ZSZcHO21zqvkGf7qE+mFPGRQn/B5H4+NUwtKSKD9mEPEBRgyly
         lJy8elhoG2LtxgOFUL6s3MFII2wR4AS3SmmzODJ7AnXtJhg0PsEQQqpj+SXmRdq4kSMC
         eGIeLFURS91lQ0hwh7o4itg0rlu/uT0ktFs4GlQFmlqtmXgPC9hXujwHPnBy+sxWx/5X
         lcV2elIkca/Httipr3bpgnuuTHSEahrQ4pa+GlkA264AerayYAZthtdsrrSBOXPPmqd4
         OrRTRP2Vf4ZMKyYbS7yXNkSFTbENKEEr5VeExmHlkuoxYO8mUO8biek8Ca88Tyswriuy
         kHcg==
X-Forwarded-Encrypted: i=1; AL+hErGtBMO1b66Z7Twp9pFzm8/+Pdmp52mQpUqeILtJpmDLI7g72ooQLv6htt2XtChw05oCfgT2ML/sV2c15DU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxicOnspYFDXXin7pIBVJFJou+arn6y3gOkJHMcCozHTS/n2Mg
	WhZNoTxmZQnUwQK7vPGhJmd7NITe6ybp2hxzm0fJoKuqhnePWANyDkAk+tOWmTtFkoUD0LZXQJU
	/itcHjfTdSM1Fy3/X2I4RKl/cVIMfCG2vrn2a04VbYynqqxB822z8Toj/CAk0rHeb2MUdtR5UV2
	Rx3T78sUnxjddVmbtkLEJcbmsZnqlzrom57UcctYSwXYxoAI3s
X-Gm-Gg: AZFdTZdoS2oSa0dR+4U8fr1CxGRxiwMG8KezWJ4uJb0d/2VhGV8Em9sfPY9A7Q3yZwz
	o1qaUycrKI0cmF7gEkOt5vYr6DwhhF6KkNF7M1NZ9S/2jdGzPhQovenijM7XU9YGy6BakrJgY7v
	gJSwnsX+9tA3hABsL89wjlBsuzdSBdX5XACFphQ3IDADGswyfLtDFgcYQyXPr1/+7vitWb/D/Tu
	3A4n8u0HF//3BJMhbO0sTbzyCtkyAhVSaa+dOd+JYsqjm2CIXBvhw7DltU1GyGAwb6u3AzKsM2Y
	PC+1FjHruOJ+3+tL
X-Received: by 2002:a2e:bd8b:0:b0:3b0:318e:2c9b with SMTP id 38308e7fff4ca-3c24edf96abmr61203981fa.0.1798887321772;
        Sat, 02 Jan 2027 02:55:21 -0800 (PST)
X-Received: by 2002:a2e:bd8b:0:b0:3b0:318e:2c9b with SMTP id
 38308e7fff4ca-3c24edf96abmr61203941fa.0.1798887321371; Sat, 02 Jan 2027
 02:55:21 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179785665395.729657.2275395529584538916@otcaix.iscas.ac.cn>
 <sashiko-outbox-281642@kernel.org> <179790806011.1290947.16853237642610163805@otcaix.iscas.ac.cn>
In-Reply-To: <179790806011.1290947.16853237642610163805@otcaix.iscas.ac.cn>
From: Andreas Gruenbacher <agruenba@redhat.com>
Date: Sat, 2 Jan 2027 11:55:09 +0100
X-Gm-Features: Aa3M54oMVzU_hsXPaxJSR4AUTlZ8HgcQhuJ591ex1Y7snDi4pG6b_k40KVsfpVk
Message-ID: <CAHc6FU6SwZnJzceXd7yNAJsZnH2H2LO=OO6UCA0nevaRputPmw@mail.gmail.com>
Subject: Re: [PATCH v2] gfs2: pair clear_and_wake_up_bit() with test_bit_acquire()
To: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
Cc: gfs2@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 22 Dec 2026 at 03:57, Yang Wang <wangyang25@otcaix.iscas.ac.cn> wrote:
> gfs2_holder_wake() clears HIF_WAIT using clear_bit(),
> smp_mb__after_atomic(), and wake_up_bit(), while gfs2_glock_poll()
> checks HIF_WAIT with a plain relaxed test_bit(). Callers such as
> gfs2_upgrade_iopen_glock() poll gfs2_glock_poll() and then inspect
> HIF_HOLDER and gfs2_glock_holder_ready().
>
> On weakly ordered architectures, the relaxed test_bit() in
> gfs2_glock_poll() does not provide an acquire barrier to order
> subsequent reads after observing HIF_WAIT cleared.
>
> Use clear_and_wake_up_bit() in gfs2_holder_wake() and pair it with
> test_bit_acquire() in gfs2_glock_poll().
>
> Found by static analysis and manual code review. Not triggered at
> runtime and not tested on a GFS2 cluster.
>
> Fixes: 6802e3400ff4 ("[GFS2] Clean up the glock core")
> Signed-off-by: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
> ---
> Changes in v2:
> - Add Fixes tag and remove hard-coded source line numbers.
> - Use full author name Yang Wang.
>
> diff --git a/fs/gfs2/glock.c b/fs/gfs2/glock.c
> --- a/fs/gfs2/glock.c
> +++ b/fs/gfs2/glock.c
> @@ -326,9 +326,7 @@
>
>  static void gfs2_holder_wake(struct gfs2_holder *gh)
>  {
> -       clear_bit(HIF_WAIT, &gh->gh_iflags);
> -       smp_mb__after_atomic();
> -       wake_up_bit(&gh->gh_iflags, HIF_WAIT);
> +       clear_and_wake_up_bit(HIF_WAIT, &gh->gh_iflags);
>  }
>
>  /**
> @@ -1541,7 +1539,7 @@
>
>  int gfs2_glock_poll(struct gfs2_holder *gh)
>  {
> -       return test_bit(HIF_WAIT, &gh->gh_iflags) ? 0 : 1;
> +       return test_bit_acquire(HIF_WAIT, &gh->gh_iflags) ? 0 : 1;
>  }
>
>  static void __gfs2_glock_dq(struct gfs2_holder *gh)
>

Applied, thanks.


Andreas
