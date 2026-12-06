Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796528655;
	b=Ao9guVfJvdouFLFg01dfycAAaQ8v19g4yNPuVvRePOxrgZLm2ROSoM17JX5FKosdbW57
	 GrxPw5QeudZAz/41aRMJi4fhW6IpD3l9KnkHv9GYV+++tCb4XFXMXzUgQcv6q2URxCig3
	 44p8ZxuwQJtTc2rmkZOF+NvKQNK07YiI/DTpUFMQE4PFLHSTqIU+sMdP82lh7UhpSJv/z
	 NJ6yqqndeUE8ShVY4ZRpx+NKrqqbQhDHKKuHPpIv6vMZIMzFsZbBi8Z9d3cL3Wzxqlx74
	 93njS40ahgWCqqM1QEYRSZWccRNIvdSiwt5zG9j1WW7RReqEYu1mqA5009betJ6yISg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796528655;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=EzwrS0Hc+CT4TX9bttaGPkp4E4SQGAa0pPt5Pvse2AI=;
	b=rDrL59dlfjfC259dqhYeQcdXntVycYsFIIM6V5F7TZ2CNiUud0rOFRNLfUCpuKPxrhFf
	 HmdSt0QHvRAC5Jihk+lvFWmkXgzBKSePETlZR4AzXNE4ARb3CQHFcyVcyGFUZjNsO44Ga
	 LnVLA30yaiif8tCTt6aIxN2silhu5ZqGYm4cyQhbN2ny65Ekjv8I+KmJ8SVZ64wg5N99I
	 dbN6tAfXvtdpdmCUI8V+ZUmK/5+ccHENOkT4Waqq9RbNFQbI/UIURbUcAQnhprFHdf3Ms
	 obFU99k/Vvq77U2G+qwyHbAQgO99nyV8dHh5HE1XFoesBIIBdeZXTo0LOPZ9GSe8yFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Di8x6q2C;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53BE3606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 03:44:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53BE3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Di8x6q2C
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-386d1859e1cso2178092eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 19:44:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796528654; x=1797133454; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EzwrS0Hc+CT4TX9bttaGPkp4E4SQGAa0pPt5Pvse2AI=;
        b=Di8x6q2CNV+vPG3oqqCTvNHqJPsLMx7fUxQ48rvVZ+crqk5BxsWhrSKCQoLia8x1ry
         FVIb+0U6BtgNtzSbG4hszmSPXyUpxvb2GW9ygqSCiSjXXWgqxODGshHAWNUbLKXE+met
         ng8Q/ZbNgFTqBIMTUPnBT3SNOaM6jnK/DhrXo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796528654; x=1797133454;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=EzwrS0Hc+CT4TX9bttaGPkp4E4SQGAa0pPt5Pvse2AI=;
        b=2jlAlWDUk5HrKDM/RaDhE3GWauwN1azgcy0TF9kHIcFj32t8+302QPx23hdwtbvm0I
         8Rqh7YMoIgFcqkQFkAUikZ6kpr6iRQZcLDmkiTi21eezVZl2It4LZ+1tsKADgCEBZ++G
         6rrtqW9XqvsNYM+SaFbNlzdgGymm4ja0CPgtJ+EJ2W2lREVW0IJew9guh9lLNjIHy19h
         j3Cvve5WTQaa7aNCa9Znrt3cMpDacjdgRQkAV/vN1mUN0am2BG7u6qEn9Mv+iuNM9JLh
         b5f0EyCayTtVybjNXtvaKEFvX7zwivBXpoMnfBGk0YsOVCj//SxovHqEknfR8YVv97Tq
         Ffdg==
X-Forwarded-Encrypted: i=1; AL+hErEb4li7VAum4q+j8mkw6iTgherIxMIMvreYokusK2ArxwdDu97+EFMhw6evF4L73nAVxWRnmfWjVG4ydIQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGuDgmc5vFdpsFo/5j1srOvwSrjpahq7r2IX5zMfiWasjh+3RpM
	nmr6d/Cl7/f4j7y7gmLC2Tj6tFCQBrjkRzDkb1A4gOF+WOk5euADYdeoO4rrtJKySQ==
X-Gm-Gg: AZFdTZcsrFoHDxBymIfjU5jXpMzpAiWx+9drx2EFv3mydXSts3mwuT269q6DQP90GT5
	ufyZu5bXQHyXdI6tkZrdI/4P1y0XjCa8XSDzbgb6M4VoeelrGKtgJlJiIrp5hvIQV0DO9+4fyaW
	tlN9mBs2RItDpi7O5uVR772uXyaUhAMmb3fkMNVpIa1+isqOEaD0CLUF547W1DNKQmlqRg/gMcW
	g4acDYTF441pOlAntMSk4lgaLVaR8ROiQNlC5Lg6sjdfbTKV0tKZxtjNOfVj8scsBX2vPb3WBK8
	IGsUqYtvZ+jJT8vK2hwuz+l03YdZ7SDSriEkA/Jel/LEXgCdDcYPw4NYq4U2KXBN8SyJsTtYFm/
	t50Eee33whouGcnciTAyeYqYe9I68g371Sr749oCR0019jSPpCUiMUzX84hQpge0AQvaaWr4G7b
	B45S0RWHyZTExfLe7HEGPofqGEFUbNsYxUHp4TepZxMj6B1od7bwxC/43JfEhCcxeIi1ysKUC7g
	FYmJKcye3lfmQV9dnsY1MtP3abPxfoa68/D3/wZb+Ci0hoEH0ANB0fgZ1wGRS0smmwb6LkYi/CO
	HfWb1OHzQr90n5C7UgaB+J2pLdbs9LGQG+fevlVVw0zxqtEbUQN1T5ppPmnUL5eSQgWi
X-Received: by 2002:a05:693c:63c4:b0:36d:be15:2dd6 with SMTP id 5a478bee46e88-38752142073mr6377339eec.11.1796528654376;
        Sat, 05 Dec 2026 19:44:14 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:b038:d139:bc86:b03e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm25622985eec.12.2026.12.05.19.44.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 19:44:13 -0800 (PST)
Date: Sun, 6 Dec 2026 12:44:10 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Barry Song <baohua@kernel.org>
Cc: Hongfeng Chen <chenhongfeng0212@gmail.com>, 
	Sergey Senozhatsky <senozhatsky@chromium.org>, Hongfeng Chen <hongfengchen@xiaomi.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Minchan Kim <minchan@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Yosry Ahmed <yosry@kernel.org>, Brian Geffon <bgeffon@google.com>, Jens Axboe <axboe@kernel.dk>, 
	linux-mm@kvack.org, linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] zram: keep the hot statistics per CPU
Message-ID: <axTZov3HJ7RKrVgv@google.com>
References: <20261123054746.2579253-3-senozhatsky@chromium.org>
 <20261204035642.582133-1-chenhongfeng0212@gmail.com>
 <CAGsJ_4yDdXCprwLa9gv=wWbjUhCnMy1tjYH3mOBx0oHmenjQ-g@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAGsJ_4yDdXCprwLa9gv=wWbjUhCnMy1tjYH3mOBx0oHmenjQ-g@mail.gmail.com>

On (26/12/04 12:15), Barry Song wrote:
> On Fri, Dec 4, 2026 at 11:56 AM Hongfeng Chen
> <chenhongfeng0212@gmail.com> wrote:
> >
> > From: Hongfeng Chen <hongfengchen@xiaomi.com>
> >
> > On Mon, Nov 23, 2026 at 02:47:37PM +0900, Sergey Senozhatsky wrote:
> > [..]
> > > +static void zram_stat_add(struct zram *zram, enum zram_pcpu_stat item,
> > > +                       s64 amount)
> > > +{
> > > +     struct zram_pcpu_stats *stats = get_cpu_ptr(zram->pcpu_stats);
> > > +
> > > +     local64_add(amount, &stats->stat[item]);
> > > +     put_cpu_ptr(zram->pcpu_stats);
> > > +}
> >
> > On x86 local64_add() is an add without the LOCK prefix, but on arm64,
> > which has no asm/local.h, it is a full atomic64_add(), and this patch
> > makes munmap() slower there.
> 
> Right. On x86, an RMW operation can be performed in a single
> instruction, which is atomic with respect to the local CPU.
> A LOCK prefix is needed to guarantee atomicity across CPUs
> for ordinary RMW instructions.
> 
> On arm64, we have to rely on atomic instructions or disable
> preemption for CPU-local RMW operations.
> 
> In your case, get_cpu_ptr() already disables preemption, so I
> think it's safe to switch to non-atomic operations on both x86
> and arm64, assuming there are no concurrent accesses from
> interrupt contexts.
> 
> Hi Sergey,
> Could we squash Hongfeng's change into your original patch?

Hi Hongfeng, Barry,
Sure, let me work on this.  Thank you!
