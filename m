Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796342701;
	b=NFI2UUChJ/HRLFDmjWM/rog5+jAhQxI65iv+OuGXYxWtT6lEoIRUC4pLWgwnijNIWjpW
	 7c1lCw3s330V+3xzY7nQM2TKGXnexSY52bTU/lUgIDX+d50Jou6FXmvPf61OyzAXcs09F
	 FNWjohuNfFs9PGYeoKV+ACDyNkS+Y6KFDnNNfd9Msj71JfSSCjhf9c0fJ1Mgz16CMztQ2
	 0YC2ghUPPPhZ4XFM+l7SAXhTpAzUSmZQ6d5FRWFfaM7ChlDbCg+6/J3AK7H6V2W7wpPxw
	 izwDLpDEooQJ8H48tpX632ZAEGGtRLgapbVNgdhnBaf+RNJbUYAyMNh54F5OqamyE5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796342701;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=BVhLFxYxZTG26CxDUcUOf6tI0b3ZiPA9l69sbjVHRr0=;
	b=rFP5wBOoE0U1lJtpQGnF7aCrZYKAA/TiAbI4rygmxG0jyTZCKfel6pGODe0Cw0SKYeA6
	 2Mdq3ew8mmDlHET7B6YG0p/sm8u4OzXRt1aZdAsMT3S1goQDPQN2WQ4QIURrjjRevglSq
	 Sb/4hxzFrWvHs+V8ZUv5QKQOkv3vum8SWjpa8ufN8Vu5fw0Uli1M74r5wXkfyGoMHRqqH
	 +sYohsucXNh2sWWYPyQAwTVFhIsjZlXv5yqFchiu1Q1p9Ay0bJb7pkaAD+7y6QcziWia/
	 uLUkVhuWoe+eGBSs3HLXz0z8v3U3m4lSkEFb6rY7+eHk5lDwghnD6mOkuq8cJ47WqGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eksWCMW2;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=eYL0k+bS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAF13606A332
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 00:05:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAF13606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eksWCMW2;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=eYL0k+bS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796342699;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=BVhLFxYxZTG26CxDUcUOf6tI0b3ZiPA9l69sbjVHRr0=;
	b=eksWCMW29x0ufetEnaNrGszNTgeCvqHOPTjy4HtKlndBEVVgmzFcbOeU1NJyun7WlyQji5
	L7SdDYQ0w8TmIYLutW14VZ1F3XUO2PKian6c2YWIsNG2zzEONrx9okjVEbJPoqIW8+r8mk
	JxI1t7Q+t7QRDtgIhIhd6/qPxer/HCk=
Received: from mail-yx1-f70.google.com (mail-yx1-f70.google.com
 [74.125.224.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-55-y8jKG9D6M-eF1pju8E9ddA-1; Fri, 4 Dec 2026 00:04:57 +0000
X-MC-Unique: y8jKG9D6M-eF1pju8E9ddA-1
X-Mimecast-MFC-AGG-ID: y8jKG9D6M-eF1pju8E9ddA_1796342697
Received: by mail-yx1-f70.google.com with SMTP id 956f58d0204a3-67994010b21so809833d50.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 16:04:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796342697; cv=none;
        d=google.com; s=arc-20260327;
        b=EGlHbnAha5bftf45RUnIAR0PS1TIsWTfxNiwQ7Z3JdF3EcKOW72cbpRPq7umKe+c2H
         ag/0P2t5JhGDHsqiIYQyqra794DQfD5TNa+pwmr4Bu+UwbmhdfYO1Pvrb1ZKD3avqUU4
         OTJe1h0GC78Gy/r6T/on45mx+LhXbylxvY1vyfl6ar5eq67+1exyk5+bI6M03/E5/OYd
         ia1r2KShVcGYsizGnF16NDCMW/2tzg4+loKZfL9stE1oWpRS5zZgyCD67TYKkzSkO4VQ
         tk8iOgNO+fzFQM+TEJOvBFKHi/LUetUq4suVfyJ72S36ahutlFLiisywHIcDJiPbqoiI
         4BRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=BVhLFxYxZTG26CxDUcUOf6tI0b3ZiPA9l69sbjVHRr0=;
        fh=rSlwqjq9wo/wEAIpd+0NDRPq2LCbwZ77gwaPpsYFGqY=;
        b=DkthfZHuspE3LHGf4f3TBkrUta4XDaaWFaWvWVvPF9dvkzDqxI3eyuJ0cHQW0IRi6D
         7kJruLLRVzVFbCRizOFGKL0qrmMk5t3EvPOvEpT9WOKn5Ens//G40No/0G5+6VVjPXhR
         x8JqwYPNTwsPssPfjT52MrYkqMvcsLDGKahsdQuvrhZiO59TFxD6nUNtqWJwi/d9NG+r
         OKa2LYC+71dIYFIoJfAvaKtHvo7BwMYQIz/cSTt8U2blJjkoXWmW4u4uyAXcTCuQwmTU
         UTBmyql3BgfIbBZCo5QkHdpSAbSM3hwWHXLGWW0O9POHRD0yUhm/acnvN9CdtAq/dgvr
         Uh7g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796342697; x=1796947497; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BVhLFxYxZTG26CxDUcUOf6tI0b3ZiPA9l69sbjVHRr0=;
        b=eYL0k+bSnEtiG8gGW6LgX4VDFP3YbPB3p3X8byIJ0qp+F6PvSB+HPtdhH8eLjZ40Au
         MV8y4Tz6l6LCUVRf5Mr8VoAD4udsGPzYxFC4dbLCfriY55TBLacdByQBTgbZ1CkGEWr1
         VJuL2LnJRM8SZgiMFKjjNjXEFXe9+NbgKzNPx2c/RpLdX1rpkaufr642RBujQsBw9gml
         XKE2mc15hPzNh7cQWczo5lyo+q9khN3lPMUxhz41baMcACJ4FrxttAHOwRw2koqqbw9j
         gBYOpAa0wOnwYqkf0DAB0H0QoJ6vBrgc6Gljpg3hvLg657JLTZgztCAvtAdP0XrMqlHT
         I5cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796342697; x=1796947497;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BVhLFxYxZTG26CxDUcUOf6tI0b3ZiPA9l69sbjVHRr0=;
        b=Rt9JJndbJHjjwKXOiEwxlvK3cMOnlVWxbu0vu1xVSBI0p3oO4NWdNMKjGbfxSduVoJ
         wPEQO1zPN+v57CxLwhLbHYTwLfh8JVZBGL6bNcBSnlg4yeVjIg0kXRqzJVC7rHUw6seL
         Kj3+bhsFQPcLWVO1UuFnqYRDYZnzbUQ6sf7//v5dQNW9v8pY+vFhSrfkKB6DfX0mqKqK
         Zb/QpJEDwvKJ3h6GUqacGYWyVz55IbCNM+FQW/WM2x+KV+z098gWmtwVi8RBMXc5TiBA
         Jc3Y5gli+18NfHz8X34yGGjTedBP3PaHmYFlhFYItcLmvyR2OY6zK0w44oTskJt9y7CM
         ILVg==
X-Forwarded-Encrypted: i=1; AL+hErEqjl7olAChz6EdSDXjD6mFv4JDIsW/tIDNm1zla8cvVLKLw04ZkH/qCEWxBSPmPuKhyKJ2lcBH6QlMGZ4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9n1+7jFBRTWQPzuOM9pjr1a7I5ImUqIjZ4f4X8kGXj8VslUs4a
	XoLwsq1UcCSpeiinh/Ye9LRRZQu/Zb/HE3CGWOokO0AUsPN0SeMO8JYMhWnGpXCd84UOKfugVtv
	IwyAd8VDuWt6vqhp8/8qmsbuDQpcIRLTb8zHclX9lcPPFkekpntfhfPlIemmOYq+gh/SCM26Up4
	ikOtHgfuUWEBoR3UflUU7WXy5BdWbLNVZENN2mwa8NXGmgBTxP1UE=
X-Gm-Gg: AZFdTZd6NpK8yfD0IwbPxWeKq9MHRglvdsEKNGC8gvvk/e5ofynjEXgm06G9rytYIQt
	vYxJ3swctZwCMaFu6cQPxv9RVHdCS6/9gRBhMPzBUUEENXKl+fQk0qpqX9iUvBz5OKhKs1CMe9G
	Ey0lpIbpB5aha3WXnQqjAy9lkPpdzZtcnIhgBFaaiz83X2+xg8KYu3iYrXqn995xq6sTeOkweMm
	30WHlgFOtkTH5TTGZ19XwYqvFjTLLeQGyaM5mrxCvUrNw==
X-Received: by 2002:a05:690e:169f:b0:67d:b6d4:444 with SMTP id 956f58d0204a3-67f7242cecbmr263838d50.34.1796342697159;
        Thu, 03 Dec 2026 16:04:57 -0800 (PST)
X-Received: by 2002:a05:690e:169f:b0:67d:b6d4:444 with SMTP id
 956f58d0204a3-67f7242cecbmr263816d50.34.1796342696625; Thu, 03 Dec 2026
 16:04:56 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179632380570.3852104.9882872917590234700@skku.edu>
In-Reply-To: <179632380570.3852104.9882872917590234700@skku.edu>
From: Andreas Gruenbacher <agruenba@redhat.com>
Date: Fri, 4 Dec 2026 01:04:45 +0100
X-Gm-Features: Aa3M54qsmAq1HHodAOcGklhTZy5VlhCFCPgqSp9FfF5VG30_oEcxF42iFA7SZ2s
Message-ID: <CAHc6FU5Oqp5daz5FamOJ=MiCAX2n65FgTXJLid9W03SAa=20TQ@mail.gmail.com>
Subject: Re: [PATCH v2] gfs2: validate log descriptor tag counts during replay
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: David Teigland <teigland@redhat.com>, Steven Whitehouse <swhiteho@redhat.com>, 
	sashiko-reviews@lists.linux.dev, gfs2@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

On Thu, 3 Dec 2026 at 20:52, Kyuwon Cho <kyuwon.cho@skku.edu> wrote:
> Journal replay trusts ld_data1 as the number of metadata or journaled-data
> tags stored after a log descriptor. A corrupt journal can advertise more
> tags than fit in the descriptor block, making the replay scanners read
> beyond the buffer.
>
> Validate the format-specific tag capacity and the exact descriptor length
> before the replay-pass check. Besides protecting the tag scan in pass 1,
> this prevents pass 0 from advancing with an invalid or zero ld_length.

I see where you're going. Shouldn't revoke_lo_scan_elements() receive
similar consistency checks even if it doesn't overrun any buffers?

Thanks,
Andreas

> Fixes: b3b94faa5fe5 ("[GFS2] The core of GFS2")
> Fixes: 18ec7d5c3f43 ("[GFS2] Make journaled data files identical to normal files on disk")
> Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
> ---
> Changes in v2:
> - Perform the length checks in pass 0 as well as pass 1, as suggested by
>   the Sashiko review.
> - Add the introducing commit for databuf_lo_scan_elements() to Fixes.
>
> v1: https://lore.kernel.org/all/179620509057.2012504.1338760759852960966@skku.edu/
>
> The issue was found by an LLM-guided test generator that we are
> developing as a research prototype.
>
> A reproducer is available on request.
>
>  fs/gfs2/lops.c | 15 +++++++++++++--
>  1 file changed, 13 insertions(+), 2 deletions(-)
>
> diff --git a/fs/gfs2/lops.c b/fs/gfs2/lops.c
> index 657edd406dd1..61cc39db4437 100644
> --- a/fs/gfs2/lops.c
> +++ b/fs/gfs2/lops.c
> @@ -790,7 +790,12 @@ static int buf_lo_scan_elements(struct gfs2_jdesc *jd, u32 start,
>         u64 blkno;
>         int error = 0;
>
> -       if (pass != 1 || be32_to_cpu(ld->ld_type) != GFS2_LOG_DESC_METADATA)
> +       if (be32_to_cpu(ld->ld_type) != GFS2_LOG_DESC_METADATA)
> +               return 0;
> +       if (blks > buf_limit(sdp) ||
> +           be32_to_cpu(ld->ld_length) != blks + 1)
> +               return -EIO;
> +       if (pass != 1)
>                 return 0;
>
>         gfs2_replay_incr_blk(jd, &start);
> @@ -1000,13 +1005,19 @@ static int databuf_lo_scan_elements(struct gfs2_jdesc *jd, u32 start,
>                                     __be64 *ptr, int pass)
>  {
>         struct gfs2_glock *gl = gfs2_inode_glock(jd->jd_inode);
> +       struct gfs2_sbd *sdp = GFS2_SB(jd->jd_inode);
>         unsigned int blks = be32_to_cpu(ld->ld_data1);
>         struct buffer_head *bh_log, *bh_ip;
>         u64 blkno;
>         u64 esc;
>         int error = 0;
>
> -       if (pass != 1 || be32_to_cpu(ld->ld_type) != GFS2_LOG_DESC_JDATA)
> +       if (be32_to_cpu(ld->ld_type) != GFS2_LOG_DESC_JDATA)
> +               return 0;
> +       if (blks > databuf_limit(sdp) ||
> +           be32_to_cpu(ld->ld_length) != blks + 1)
> +               return -EIO;
> +       if (pass != 1)
>                 return 0;
>
>         gfs2_replay_incr_blk(jd, &start);
> --
> 2.43.0
>
