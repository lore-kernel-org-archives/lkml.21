Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798887334;
	b=S09ChzqZvbSAmsac9XHU8Uu51+DYWT0GU02RXgL6/INFsoJ2Jr+xOPWy9ryZXlMXlECO
	 4ky3sJTic2ywFyn52fCBVpG7BgkbLLfdteyN46nG2LbDXTn2xihnXDZulHwnBXq2sFOYi
	 jV+w9sqnsYJkBwmhneHoanbvqf+s4HZ03+vUH4udbUEKVRiIVVnkPtQlKg+EWpcvuvzsY
	 cJrEMO+uWE4AuHQ474PwdMimqzbyxTdDDCKWn6HZzAUc5FgmVMzkYr6i4FmSFM9SaO22i
	 PyZw74zIuGq/LpsgZpmGkcwnVKEUWdhLZ7HxYNf+OyESm6sDHliERdgM2jQGhdUuDNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798887334;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=i2AiIFcCjNQQJdWz8XaPUTA8mg6ra7m1sKPr2DekEGg=;
	b=xOb8OuZs0qZ2xkpjAXk5W3vYSRUBIeSyGrnEzD+aJ2+tMsA8x5ryJr01BHeKy4yEPD+Q
	 G0Itiozql8o4OfbO8N1nXuHuz72tQkLQxLosNKeSozP1jlEvwDqBt7U2xQ6w4q0oR2CMa
	 LvQNVkJRTBniSyCdGXvPQpDGV3wfJYuitjTsv+oJJIyUo3xDkQU+dk6hw2ePp8h9ZYpCP
	 T528JL7a/Py1inYP08xsOssYf8FjUF46MLWPqVwRHdyGD/4LeMcQxDzoM6kgVOV15q8wz
	 8f7ew5MRi19/8FQL4H7O+GbDMaIjo7kb6WKmtn+wRnhQA86JPHV32t2YT1ldtcs1WZg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ALYUUx69;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=HwhaBxrR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C41AF606A684
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 10:55:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C41AF606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ALYUUx69;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=HwhaBxrR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798887332;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=i2AiIFcCjNQQJdWz8XaPUTA8mg6ra7m1sKPr2DekEGg=;
	b=ALYUUx69Xjx7OAa+nzQVltAUMTXDhReW1ErUbyuvzYnVCMXgARsV1tU3N6SU7Stm9j1vbt
	ZhGvjUMfYpdgbNPz+W0TOT8u2FOaKoT6BDha2l0Bhvn8AErT7E1/7xBx1lYwXTYNwtLJRz
	hUIs4J7VIDAMc/uVapb4rlQOhO04Kzo=
Received: from mail-lj1-f198.google.com (mail-lj1-f198.google.com
 [209.85.208.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-679-3nKUCXKcNc2TuBNtlDlp0A-1; Sat, 2 Jan 2027 10:55:27 +0000
X-MC-Unique: 3nKUCXKcNc2TuBNtlDlp0A-1
X-Mimecast-MFC-AGG-ID: 3nKUCXKcNc2TuBNtlDlp0A_1798887326
Received: by mail-lj1-f198.google.com with SMTP id 38308e7fff4ca-3cf7f63f7eeso1704911fa.1
        for <linux-kernel@vger.kernel.org>; Sat, 02 Jan 2027 02:55:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798887326; cv=none;
        d=google.com; s=arc-20260327;
        b=ZGB6YvWjkOL+K6kB3+0F9GuFwzpY5Nsk/+DJfBpKRoAe5DDdYJ8J/NzmrRNHOWspQZ
         pl/5tz+1hshp/lYBpHhMuWrgl34VijMuyYJpcifmQiKAe7gIhUYeITl7CRPgYWb2FfLG
         StgVH04faxqpahyndsjwqko2nlg02P2tbki7O6snmNKsQNOovEakzWnVOZntzLR4aX2V
         943ky1cB9sO+AhaQ0KMjAzcchsDh83E9+o7GRDJRk0DUNZ4ch2DPyD+o3HzXl1jMmw/A
         NmyXtsxCimKWX8WoFH5u4FJ+3Dzy4rRFi2VgXoeIx7gMPniAU6BoFIFz2pVEm70/1VqO
         7wag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=i2AiIFcCjNQQJdWz8XaPUTA8mg6ra7m1sKPr2DekEGg=;
        fh=ISRrAwL5Qmpyv6zcwAQFZFHfVl77VVrP7aLQF1rK0ug=;
        b=TqT1jfFf3vw1I+qceNB1/Qr1dUyxMaIC1/OSQlp2FcKCHgFQa66rogQKaKnWP14gX0
         TuAGxxg5fNcW/39a6Vyjrqlx4CtPzlHlw28Xard6QBCnU6nTDLq+Imf/AZHJT/boDD3b
         MOo4bwGLqx1gh5IGSq1D9iXP5kiRLyB0hp3vzq78JXj6rPbxX0JPSbGzeZ8h41q7Qz9X
         DGnfZgCxOlKjseEwuOvjCQ/8YRf3B0tFSoSCyYBCmjXpEZA/nbw4mUaaRvVoaeXljrnk
         9FdHSx8fULEMX/8BKvAfKlpW10gkz1rfW6T3Hw9QUhhZou7Z3pFIxPAKtVsvra+n+Vq9
         Vnpw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798887326; x=1799492126; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i2AiIFcCjNQQJdWz8XaPUTA8mg6ra7m1sKPr2DekEGg=;
        b=HwhaBxrRdCX/TM7LnddanRjUF9bnX0IA6C2kHZvuf4ZdvkzaxDvAJ46a8xNlD1Y+bo
         5lsVnxPC0U9foVaXlXNH1mJYSD6MdHh5b/7sSnB/uTLlAa2slgF6UJEHZ2zN3vW/m+Pi
         BtQtpoh46y7iRanVqqrtc+WpIHMgldKJwGlD3Ha5FmJZzLRmI7X0ASomsz4xsqsfQHk+
         Y94KilEo/y3zgGK02WqWJfh5ZnCrKbGgsxhd6a3tRNdWYbS4g0fV+ZgS8qRFgP3LswyI
         v1jrubEXbbJoFSeiJkWLG1YGRMHXkqNpvwqpfQyd8j+g1dzyf52P8z90qaFQYk8VlFZZ
         PxIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798887326; x=1799492126;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=i2AiIFcCjNQQJdWz8XaPUTA8mg6ra7m1sKPr2DekEGg=;
        b=sJNAhHmVszVn8EEEQRL3M1rV+115uKaaWkJzf88zG82XvGqydSRL3OPBRaLWj4WwYH
         Dr9Mc65IeVj4suyPoKBbokTWadUxwnN0INMa7O+EMe0gIjjAtNfgDEWaibGjw0sK6I9l
         Dj4sJpxr5ami9w5EAFnjJYENpGHaUSrQbnMOz9/2YMwRgltrql8zSS6vH7ntQdairp/P
         v25uo04kpZUKnUfzSHr56JGc8FCOvq4B5CsavuQlmaZmYg5UyIb+/ReQwibA7R8Zh14o
         /gyMMJgk7DZYiFbRyQKGH6iiuJ2LGuJjPLxWECsaLOvQw/A5rLXs58WGYnYZYYt1Hywr
         NGhA==
X-Forwarded-Encrypted: i=1; AL+hErGvs3MKdQxdR1sEY6IVqXrNx+9Bs5eSO8OQ+G21XNw2Kx8h/hWWlMm9FFol7tqfPCIZX3CARcZ/wjtZq6M=@vger.kernel.org
X-Gm-Message-State: AB4q+uGhB3eArEHB+VRfzjk7NGFqfe1kJjn9yjwrvqSJYonJ/pzV8e3y
	vdSkOl3yGQ3lMPtkFLvw+41+i5VuIA/g5bSviuI7H4etKz2fu8GvFsLGOCYXf+pID1MPU/kENG+
	av2tdGLkIaUyByxD/iH4sHnD6HNii3jtr57megO5W+pZ18jOsetQvrgXlOXK1z1xO/d9tUusAzM
	r7iu40259lpdjv15NL730nLGL3ILwaI1pzqHnq/XKp
X-Gm-Gg: AZFdTZeC9bT1BIzEVuLN8iBxiKPLSgakSs3TbTdQ0cqdmIbjx+elHUtCbPEatLGwTFW
	NzS02OU3/nC/nXz4bMgib2f9vD2oDjHuger4cqOgFFlfWkDnt/3ZR8K6Kac9fMCMGuKl/q5g4S5
	IxsaMHVJaKESHQRgRq85cwieeJCxJCBQcUu5ZljFuBlrmqqVDKDmjUcobrdfBf1maP586BoK8aN
	Sv9sHKlYUyhBzk7tT3ujmjWh/7b1QrZlAeuOia6fMlj65ja55zDO+oXtgPFuPcdOkqAI4AOqego
	p7r2RuNQfkuoqopr
X-Received: by 2002:a05:6512:110a:b0:5bf:d063:61a with SMTP id 2adb3069b0e04-5c5a4013650mr9408323e87.59.1798887325670;
        Sat, 02 Jan 2027 02:55:25 -0800 (PST)
X-Received: by 2002:a05:6512:110a:b0:5bf:d063:61a with SMTP id
 2adb3069b0e04-5c5a4013650mr9408318e87.59.1798887325264; Sat, 02 Jan 2027
 02:55:25 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179782946959.3834726.6501716882243598480@otcaix.iscas.ac.cn>
 <sashiko-outbox-280949@kernel.org> <179790806011.1290947.11915082894303818708@otcaix.iscas.ac.cn>
In-Reply-To: <179790806011.1290947.11915082894303818708@otcaix.iscas.ac.cn>
From: Andreas Gruenbacher <agruenba@redhat.com>
Date: Sat, 2 Jan 2027 11:55:13 +0100
X-Gm-Features: Aa3M54q6PxtsohGQsb7bl323-wH8NwNE0tdisPj53iNuW4lrVq_42ScguMSdyEQ
Message-ID: <CAHc6FU5ac+_S3j4WzKg=tvA9J6FqYYbPq=x18EbA=4a-xYKaMQ@mail.gmail.com>
Subject: Re: [PATCH v2] gfs2: use clear_and_wake_up_bit() in gfs2_clear_glop_pending()
To: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
Cc: gfs2@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 22 Dec 2026 at 03:57, Yang Wang <wangyang25@otcaix.iscas.ac.cn> wrote:
> gfs2_clear_glop_pending() calls clear_bit_unlock() followed immediately
> by wake_up_bit() without a full memory barrier between clearing
> GIF_GLOP_PENDING and checking the waitqueue. On weakly ordered
> architectures, the waitqueue_active() load inside wake_up_bit() can
> reorder before the bit clear and cause a missed wakeup.
>
> Use clear_and_wake_up_bit() instead of open-coding the barrier and
> wake_up_bit() sequence.
>
> Found by static analysis and manual code review. Not triggered at
> runtime and not tested on a GFS2 cluster.
>
> Fixes: 4fd1a5795214 ("gfs2: Get rid of flush_delayed_work in gfs2_evict_inode")
> Signed-off-by: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
> ---
> Changes in v2:
> - Use clear_and_wake_up_bit() instead of smp_mb__after_atomic().
> - Add Fixes tag and use full author name Yang Wang.
>
> diff --git a/fs/gfs2/glops.c b/fs/gfs2/glops.c
> index 2597e1cf2..d2f680eb1 100644
> --- a/fs/gfs2/glops.c
> +++ b/fs/gfs2/glops.c
> @@ -273,8 +273,7 @@ static void gfs2_clear_glop_pending(struct gfs2_inode *ip)
>         if (!ip)
>                 return;
>
> -       clear_bit_unlock(GIF_GLOP_PENDING, &ip->i_flags);
> -       wake_up_bit(&ip->i_flags, GIF_GLOP_PENDING);
> +       clear_and_wake_up_bit(GIF_GLOP_PENDING, &ip->i_flags);
>  }
>
>  /**
>

Applied, thanks.


Andreas
