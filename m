Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796535271;
	b=QoyavYu63OLlmqb7SwB8IIjai6f5AyQnPRmv6WCIkqPyJ3ylFEdO68nYRQPPDXjbo6WN
	 9YEMvUwOM7ws5P0Ck6MOwJKE/+/vsvdZ/RAPg2Q59XisIVdkzgT9r+laO/otsub7T7Bqt
	 l2vqD0cnjTSI78fLdRaQuAEYajI3I8kdsFdIVo9M+wbN+uvC37rQqFSgitNKNUnxaZ6TD
	 czg93yPjLbSzUqX5SQa5GiLVXsd+aNvWtYPv7aGZNZaWxqeApz5HxMChDCJcm7x7+j31A
	 QaVsCIfg7p9MMpESr5zHN/lOsSYvm08IP/2YDKcqNwrzVqg6fkhR2nmUq6ARj+nuERA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796535271;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=isZomD8BdqnJ9S3gwu1VpeUyZo+NsaPLnzChpI45QEU=;
	b=Q0NXRo1cNj/cdsEkqWTd+6b6R+NYzYqDDTicxbk8UIv0CKXGfDmuHwOhNACqMN9hk2m3
	 7dXtB5qKIsQ4yICj2Vm3mpuB911QWv1G7WbfkPGPkJFs7h3iulgh/m7zn1p5115J1UeWY
	 kiZP4LVQjmEzVmc/jrwt4FrtgO/0ygE1YS4MBmXVoOUeW30IkAw1dMQnZVBSjFcyVuTvr
	 YmnSOLxizschK5scfDCQydsXRSzIypjRhkF9vuiZlZJURUTh3zwgBtErROc5/iEUZsWo5
	 WuO/x97m40wN1iFc2Lq1x6IbXz+qnQIxXAAHnLcF8D7pv2YgFHfghHCyFOD/8m2V0kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=AgW40Wfb;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6180B606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 05:34:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6180B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=AgW40Wfb
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-385c497bf94so5714026eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 21:34:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796535270; x=1797140070; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=isZomD8BdqnJ9S3gwu1VpeUyZo+NsaPLnzChpI45QEU=;
        b=AgW40WfbH3AiKCJTE8AVJHO9+bxsgW2tmNPUsmfQgwiHPpAv8kENJOeZnRmgVgN5M5
         WRZuDWSWsk+nd5LrRTUI3X9xyLV11cbRtU8hl1SGXgvtjeB2pQKiM62onysbybeSr+PM
         Jsszc3Z5MqQwWRC2X76Xzpj6YnvglQc0i046k=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796535270; x=1797140070;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=isZomD8BdqnJ9S3gwu1VpeUyZo+NsaPLnzChpI45QEU=;
        b=giLpCcNqSIBESjDpNJ9RqphqU7tazRV2qD6pKcYtqxJX8VDf7ntiVb3qzIYsxvxitf
         xTE36jMpvL4swxJ8bNGnvIPIzZrFYhu8cSPo7nmfRkN4cGeYJHp34BiIR4Ax4VqjkRK3
         CCdyOjYgIofgjHXtkjYr94lHB613Ps9++dOMq6quBbvW8tGK0xsMqlDaBU7DVUyP8tsx
         CB/+OJc3udNMTkEk8OwwihnSxw+L2y2Nrl3JmlwNIYmTEUDGUlBw4zRwB4EfBaTesQCj
         SFVCwaYUx9zfS5/IjBWcVbxBqem2a+o9zCqEse2hlkuP03kqi7TlYOlMe1LDRiENKAsT
         WDLQ==
X-Forwarded-Encrypted: i=1; AL+hErE7zwaL4xcxpQnOzRoghTSEoFDxp8r3G2JjtqkhK0jZRf3GC4ux86pcIP3bKaATR4rCo9L5234qtgIXj08=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdU1LVAh0PN3TFj3cca/H7vh7fldmKshX3GKYyhxua/oIXRyUs
	WWFM/UcWsmM/rvYC5giaYbXVuJfw6B5PvGLXCBgD4GyXD5yskXbiOzFsMc5UEqaOuQ==
X-Gm-Gg: AZFdTZctigD0P8hSETWJmfQ6ruwYbBcXGp5Rfa7w8a0BPOXBFS3fEsin4A+K4Dz+ueu
	aDu/8DslaFLxu9ZDNmDLz+WZQP2Dz8CfTlOfI6xs6BSbPr+/FCWQ32bVLdw0D7DBlWONFAfQeZL
	eIzXr+1dFpO/Q5rrdyaWHstFPalTDwMwAj03wPoKE55pLSaoMN5gQnpxXv3L2aFGg6zzkirIPEY
	WDUTCfo8oT1opbMPS0OUIobLvV+YjtvYEuf8MVwzjozYVNbUrw0f22nVdUkYGIwwG0g2HOEIb2C
	AGTMzSBr+I40pLe11vFSlPDTnIlbD0hAGOo7F3QfmsbCwkBYryHttSVB3T3JpvBVr/urwZ+nO0O
	mB1n2BdSnuIfcxhfxhHatKNIwA6cWPjz6FQZvFGIMoO2jB5d8P5k7YvUHSGds2/9lygLTsYntcw
	optHEiYw6eyd2f7GIhJ+cge7IMMSRwY+Ys1fqomZ926lgX2wyGEfTwJ9gwgcPsVO4MrkSyV93lh
	TM8cno1aX+CxKwn7+lx5T5OBfecn5+NnA9ngELqrjQp9lKSdNPiuumEw1aWtTEDjoJlpWatTTyy
	GQTpM+IW2VsB3MCqKLBlqE1VOkbab33KR4CPp29KE+kLsP+E2s1gBmUoDWJUTjpIjtZcmmqOBob
	4aKA8CSnjSX8EXA==
X-Received: by 2002:a05:693c:2a12:b0:387:4975:eb1a with SMTP id 5a478bee46e88-387521d3b94mr7424922eec.29.1796535270429;
        Sat, 05 Dec 2026 21:34:30 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:b038:d139:bc86:b03e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb368sm40280702eec.10.2026.12.05.21.34.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 21:34:29 -0800 (PST)
Date: Sun, 6 Dec 2026 14:34:23 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Hongfeng Chen <chenhongfeng0212@gmail.com>
Cc: Barry Song <baohua@kernel.org>, 
	Hongfeng Chen <hongfengchen@xiaomi.com>, Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Minchan Kim <minchan@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Yosry Ahmed <yosry@kernel.org>, Brian Geffon <bgeffon@google.com>, Jens Axboe <axboe@kernel.dk>, 
	linux-mm@kvack.org, linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] zram: keep the hot statistics per CPU
Message-ID: <axTzkF6jZLzhC9aP@google.com>
References: <20261123054746.2579253-3-senozhatsky@chromium.org>
 <20261204035642.582133-1-chenhongfeng0212@gmail.com>
 <axTcYGKlBli05jpe@google.com>
 <CAGsJ_4xHMgozbKKShorVBjeh2G+iTjOW1eQskkH2QuvsaCS6-g@mail.gmail.com>
 <20261206052928.1523132-1-chenhongfeng0212@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261206052928.1523132-1-chenhongfeng0212@gmail.com>

Hi,

On (26/12/06 13:29), Hongfeng Chen wrote:
> On Sun, Dec 06, 2026 at 12:58:53PM +0800, Barry Song wrote:
> > On Sun, Dec 6, 2026 at 11:55 AM Sergey Senozhatsky
> > <senozhatsky@chromium.org> wrote:
> > >
> > > How about __local64_add() / __local64_sub()?
> >
> > Makes sense to me, thanks!
> >
> > > Is {WRITE, READ}_ONCE of s64 is going to work on 32-bit arch?
> >
> > I don't think so if there are cross-CPU reads. get_cpu_ptr()
> > only disables preemption on the local CPU and doesn't prevent
> > other CPUs from concurrently reading the counter. A remote
> > CPU could still observe a torn 64-bit value on a 32-bit
> > architecture.
> 
> Agreed.  How about the below?  It reads the counters under
> u64_stats_sync.  On 32-bit this keeps the 64-bit reads consistent.  On
> 64-bit u64_stats_sync is empty.
> 
> ---
> diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_drv.c
> index cadce71c2d2a..820e693f0593 100644
> --- a/drivers/block/zram/zram_drv.c
> +++ b/drivers/block/zram/zram_drv.c
> @@ -106,7 +106,9 @@ static void zram_stat_add(struct zram *zram, enum zram_pcpu_stat item,
>  {
>  	struct zram_pcpu_stats *stats = get_cpu_ptr(zram->pcpu_stats);
>  
> -	local64_add(amount, &stats->stat[item]);
> +	u64_stats_update_begin(&stats->syncp);
> +	__local64_add(amount, &stats->stat[item]);
> +	u64_stats_update_end(&stats->syncp);

I did a combo of syncp and s64 [1]

[1] https://lore.kernel.org/linux-kernel/20261206052927.2499698-1-senozhatsky@chromium.org
