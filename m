Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796818177;
	b=mT1QzEVBRVZCLzewmp7GeO8ZTkYEL5P4yaHUdEIoablOfljmKYH4C1OOGKikXRwmoykj
	 6Ynz3D99U/xHfRRfH94m1Oohi6PCNGlj+H4QS5h4dTqppXyG885nbzCsaWCu0PRj55Atp
	 jxcX0wJ8BlU2aGKOTt4RjVQOmmaYpyrsW8eh+ZQBfvuBVBtxLsYNFbYZdN5/taSDZKxYG
	 ZRgt52RSOFCMmLosapukdx2Ph3CrzwppqiQl3Phv9aNw3ksYrlBNRkCp5ItCb9nwYlekD
	 L5oSz8R892rD5WqYND56ZVujRJt2d6Bl0zYgqMHXhWeNMUIPH6brz/KOUz/Q63wY2EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818177;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=/GIR/Ydb3btO5AhAhmlg8Ks8y03ykQ4OYXKuVpH7ym8=;
	b=PxTWCbmP9fHd7ubt1RnA1vcRRR7PgwlHr2RXVttJagSi1bEnw03pyQe/7IK14ZWGVj2G
	 AC0rhYYK3K5iRe2FiYT6Ij9C31QJQ/b6qz6eD1yBr9v56bDH8GxdMaMEEo4j1qadn70Vt
	 2WxOpGMjEWdaeZa2AfSnS5xLXduN1YIRJi3ul9g0mLm4sktJFkAs8ezIwcjhQ78L5G2Ga
	 SYkK/QMoml4wMEiGYiyey7SHSTeq/9A3HR2bLkO+epYXXtffmuyXSia+Ko/YLT8Rn9lPs
	 b+umh0uobrZOntTbkvI5WXrnFzHD+gvv2AzK480G8dxN2gB83sU2jgWDMs1BI+Z1aTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Hb0d7sH9;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=arzrmgmQ;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AA3B606A338
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 12:09:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AA3B606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Hb0d7sH9;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=arzrmgmQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796818176;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=/GIR/Ydb3btO5AhAhmlg8Ks8y03ykQ4OYXKuVpH7ym8=;
	b=Hb0d7sH9x3tqNN9oXv7kTP73o+us1MCgUhNAAvB47wAueRSKLoJAgu3olfRIF7ob7J/Kl7
	mzzup8v7IqItlczlRzuYZV/iHTecpcYDfoaUEz4Sk4tASfuGQ9ogDk4/9R+Fttf4QiUL0G
	76BCg7tf/cdpvz4QdQXIbOzJ931YMmk=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-310-A_MkwvtIMsSJSI5c0_QUcA-1; Wed, 9 Dec 2026 12:09:34 +0000
X-MC-Unique: A_MkwvtIMsSJSI5c0_QUcA-1
X-Mimecast-MFC-AGG-ID: A_MkwvtIMsSJSI5c0_QUcA_1796818173
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4c6ed3aad4cso390230f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 04:09:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796818173; x=1797422973; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/GIR/Ydb3btO5AhAhmlg8Ks8y03ykQ4OYXKuVpH7ym8=;
        b=arzrmgmQPfCJuyO8cM+sjPdMa3UAFpDdEdOsG+2BKVZPu94Kxl8mzygIdAluRKC/YI
         f696t0aRps/NnW0Haryu//S8iU/dHl35qNQ6pWHy9LPK3smADI1m77kUXyHnExuWHLHr
         nc1J/ISNmriUXcjKXA/2X0O892MIYScgjA/KP3EyvtCYQbA8KjHpaFjllZXhXCGHcbOu
         6RHrkJSdNSyvBszicTGEpAdyv+TUeFD7N0RLKdz/sIqVKD/eUbZIhIbvyP58i9aL+fHI
         Du9ttzwFfRPjR5T/c2Ta9G3CZMzqbqAbxYZD0qhwRRsMh/pDegD+rXEOx+o6eqXYzFUD
         fsjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796818173; x=1797422973;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/GIR/Ydb3btO5AhAhmlg8Ks8y03ykQ4OYXKuVpH7ym8=;
        b=JM9aRZRgAI3Fb0Xlq+IlIboKiQr28QV+S2/Y5QbivRDDDkOmu0gfO2WbFHIOvqElXG
         ZqmENtVxTgcoQlrMEWn48V8eAh8Zr0csteDHIQcwJTcXc/k8+NluXWvxJqwiiIIwnuUH
         s0FucuOF/OG7xl2fBbHgPNQhgTY8dsbZFI1kYrs9qFJVtdjvlolwN7kZAQxt84hZuLbc
         l/HCHNdepksiOerCST5bcHz10LC9GdXdOUlr7oD1dQwXpOsKGaVhoQUINM12lT+ECoQS
         V1Kh3oL8GruSYbSynxXOKgjJnMvR7J2XUfYhSWhEi519ujNJrVM7TQr/XlzS3olPCt5K
         2VpQ==
X-Forwarded-Encrypted: i=1; AL+hErF1DXmsi83UzKeAJkvsKlQzBiXQ1EM9o8R6VwVxqRoxGI1eJseG+tYMVo7FRgSDfdgsKDg3FFt8EON0k3c=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLtYInHzoUcg1eJ2nnJGR7X9ku8ChKq4PJPQC0SH+hufzXp+dm
	JbaDDqUwIuZbYIEk9kVS8O4etP7XjUH/KBYyVbgakXGl8JicUD14Rc2k6SpeuXsn6j6r+EaG9By
	r6bDZl+9ogfCUiZq+KCaDTlp2gITGjOr7MuEoe0BWPuDFwMvEc0cATQbC6qNXKFDvng==
X-Gm-Gg: AZFdTZfi60L8TaO92HNWinZzH4pRWRY4L+vTA8mI0iRp9CQihZlTzkT34/knUJTwqFJ
	MzUo92NWclX9HZP2mrYOTpyvyPfppHwtd+fhDO7zjdU5iHA7zRXs0HIWEsVkHNi6eLw+UlX72SS
	+d8XOYyWYl2XgDsCStghNi5GymD8Vt9S/JCXES8ZvKo8Kirt4wGp951DPXAWvWuEX3IQGiA87FZ
	oX7R/D07A9zxvxj87TB87CunBWSNNu3Tja8beCj0PyB5MCXq0SitaUFgA52PAMZZWBYRkjLLqAB
	hnzY/EIgFm+W1NmBPlh4OBELG/2sLCdUS0ExLp5XapB7quAwS5F9W498mRz+9vPbyB8yFOoOD9Y
	eMqYhwXp7zlHpRpCI2QR+RU0iX8SbgTfqL08QEEV3nwc9s9+5pAb4Hu5HoK5D9jyLA2TFhWs+pc
	YdcN2+Jjom6AgG8Pw=
X-Received: by 2002:a5d:5f51:0:b0:4b7:66fb:b15d with SMTP id ffacd0b85a97d-4e048b6f2eemr4844709f8f.11.1796818173235;
        Wed, 09 Dec 2026 04:09:33 -0800 (PST)
X-Received: by 2002:a5d:5f51:0:b0:4b7:66fb:b15d with SMTP id ffacd0b85a97d-4e048b6f2eemr4844661f8f.11.1796818172807;
        Wed, 09 Dec 2026 04:09:32 -0800 (PST)
Received: from vkuznets-thinkpadx1carbongen12.rmtcz.csb (g3.ign.cz. [91.219.240.17])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be5d60sm6288792f8f.16.2026.12.09.04.09.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:09:32 -0800 (PST)
From: Vitaly Kuznetsov <vkuznets@redhat.com>
To: Yuhan Ren <kh05ifr4nd98@gmail.com>
Cc: "H. Peter Anvin" <hpa@zytor.com>, Sean Christopherson
 <seanjc@google.com>, kvm@vger.kernel.org, linux-coco@lists.linux.dev,
 linux-kernel@vger.kernel.org, Paolo Bonzini <pbonzini@redhat.com>, Thomas
 Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav
 Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 x86@kernel.org
Subject: Re: [PATCH v2] x86/kvmclock: Leak pages on set_memory_decrypted()
 failure
In-Reply-To: <20261208162436.76514-1-kh05ifr4nd98@gmail.com>
References: <20261208162436.76514-1-kh05ifr4nd98@gmail.com>
Date: Wed, 09 Dec 2026 13:09:29 +0100
Message-ID: <kup8q1y1wqu.fsf@vkuznets-thinkpadx1carbongen12.rmtcz.csb>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Yuhan Ren <kh05ifr4nd98@gmail.com> writes:

> In kvmclock_init_mem() (reached when num_possible_cpus() > 64), if
> set_memory_decrypted() fails on the allocated hvclock_mem pages in a
> confidential guest, the error path calls __free_pages(p, order).
>
> When set_memory_decrypted() fails partway through or after modifying
> page attributes (for example, when TDX MapGPA fails in
> enc_status_change_finish() after the direct map has already been
> marked shared, or when SEV-SNP page state conversion fails), the
> pages may be left in an indeterminate, unvalidated, or shared state.
> Returning them to the buddy allocator risks exposing subsequent private
> allocations to the host or causing page-validation faults.
>
> Leak the pages instead of calling __free_pages(), matching other
> set_memory_decrypted() callers such as alloc_quote_buf() in tdx-guest.
>
> Fixes: 6a1cac56f41f ("x86/kvm: Use __bss_decrypted attribute in shared variables")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuhan Ren <kh05ifr4nd98@gmail.com>
> ---
> Changes in v2:
> - Resend via git send-email so the Fixes: tag is not line-wrapped.
>
> Verified against mainline commit 36727e33dc6a ("myri10ge: fix arm64 build
> error"). Verified by code inspection; not live-reproduced on a >64 vCPU
> confidential guest.
>
> Found during AI-assisted code review; root cause and fix were manually
> verified.
>
>  arch/x86/kernel/kvmclock.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
>
> diff --git a/arch/x86/kernel/kvmclock.c b/arch/x86/kernel/kvmclock.c
> index cb3d0ca1fa22..8e68128076a8 100644
> --- a/arch/x86/kernel/kvmclock.c
> +++ b/arch/x86/kernel/kvmclock.c
> @@ -251,7 +251,11 @@ static void __init kvmclock_init_mem(void)
>  		r = set_memory_decrypted((unsigned long) hvclock_mem,
>  					 1UL << order);
>  		if (r) {
> -			__free_pages(p, order);
> +			/*
> +			 * A failed decryption transition can leave the pages
> +			 * in an indeterminate or shared state. Leak them
> +			 * instead of returning them to the buddy allocator.
> +			 */
>  			hvclock_mem = NULL;
>  			pr_warn("kvmclock: set_memory_decrypted() failed. Disabling\n");
>  			return;

In principle

Reviewed-by: Vitaly Kuznetsov <vkuznets@redhat.com>

This, however, seems to be a common pattern, see e.g.

commit 27834971f616c5e154423c578fa95e0444444ce1
Author: Li RongQing <lirongqing@baidu.com>
Date:   Wed Jun 19 19:18:01 2024 +0800

    virt: tdx-guest: Just leak decrypted memory on unrecoverable errors
 
I'm wondering if we could use coccinelle or something to find them all
and prevent new ones.

Another idea here is to do the same thing alloc_dma_pages() does: try
encrypting pages back and then only leak them if encryption
fails. (Maybe we can have an API which does this combo?)

-- 
Vitaly
