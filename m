Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796541382;
	b=FIRNoJHa1NuCFAj2uXlrvHkMkMBKQ9LKFo/rtOfYvC/qGjR6pQWXk3MhDtK39u545Byj
	 6GYqt84cBhgVIKIDVKoVwu13xo8HbLNQdaKL7I8Y3s3Sh9k6ttyJucj4He5CWQ4d/Smzr
	 oViCtKiMAvr32RGHrl0XDZ7eqWMAY9VLn70zRknKbPZNaabS2mQcG4h6WjyKlnLBb2VEa
	 Fds19V24gdNp08dwl+61PVTntLqIGJL7HZCoeu3G/KGphD9RPal6BBCqN7qBe7SpRRk5Q
	 Cop2xr55gYpMWwaXzhqrh5HrAGLvQfcWJ6mAGitoHNgGP3mvJAvWAGP7yW6urd1efMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796541382;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=3jy+d9FZRTnP66DSQpvAjTNyGnbWkyPagcLfT6ZCItI=;
	b=VhyDmOJwxzKILsO9+ITfmHmWrfGKN8SlIlzSBrkwMlgeU2JbNOHDFE3Nyhq/aPrL+/iP
	 1aZjltsF66VWBcNC2832EO07rTseu9rot5Jz0/Tgiywk6+OCk/HHl8zUcOCUxG/h3O2R1
	 Kx4UGTkAW1SB56VNkr9Q0/9Ysh9YrQpxCrgEmzy/GPMgpDJXZLU6//DmOBYw8gWldFK4/
	 PtkagjGGfO3hNVwQuB+BGX24joyRbLxOk16AhgDzGDn+J5gu7LxUr9vmHWWgVcHXYkVFI
	 1/lbFk9ch4VcaryCEQNhvk1Qod9maQRM/WWLz9ejemAIPueoqhWckNnL2hmm07/TMvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=D7Vrsojr;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04635606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 07:16:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04635606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=D7Vrsojr
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so2651386c88.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 23:16:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796541381; x=1797146181; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3jy+d9FZRTnP66DSQpvAjTNyGnbWkyPagcLfT6ZCItI=;
        b=D7Vrsojrrz/itpL83O47LNm3d/5BgPxTntHobm/4516K78OAAvAJFEZBturU0T1+j/
         RV67M9QX3v/hb2+QXpUPa2ybB1tXlbsbg1TdeR5yLwO6hzfDVVR7RGiAt9g9dBuMpjQR
         nvC5mZIp3E475+PsokhBtQjf5YSY9vCY5YPr8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796541381; x=1797146181;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3jy+d9FZRTnP66DSQpvAjTNyGnbWkyPagcLfT6ZCItI=;
        b=F3amX2XDsODTVAEnH5ATwRzQjmUmPA+d0Wdg7hlF8C6Ow9s3mUVMzOUB7S/9ipZBag
         A5fdZy9jZA/8lkqF+/w7jQzsRl7GC4z5TYj7Q+vfCG0Y+tk+UPSEBypmEhXlwj8P/E6L
         03UJO2Y/843LZPqCdx4j94Q3HSzTg2wGuyjoGgde6dFN32KTnei+XGPtm01oo8+Mxtf9
         OBBZfHmb7eHmYnyO60Cqgdtiy28kWWj62PX+X8ih8VEJvzMj8AtQ62LJEG3mLhwNULgq
         mXTFT0YbYP5KsVfZKqcgxS+coZQlwR5Paot6xk44GaV8yzSJR5ZRjF3Vwxmq1ipObpVe
         kVwQ==
X-Forwarded-Encrypted: i=1; AL+hErGnAzdNA8d8up/87lNHSGECwltTSBFmCgI7sb5yQ42KS5PbHgjZuiInfbiJb8hTwXcJeIMxac/rR7IVqos=@vger.kernel.org
X-Gm-Message-State: APuU4Z9/AE2S9umXOhFHEnEop9ldOviqa8OYYGLtEOnojfXneQpgrNR5
	EJOQXWvDNjh6H9wsBgBcaKkSbLTTB/8dZSVAyCZqjNYCb6afAlQ54zd1upgsRP4UoA==
X-Gm-Gg: AZFdTZf3d0a4jXMltuEd5WTA50bdhgmtxK1e1OfkyZWpUEHDX+0LVjQqkz2l9vogl/3
	+fkJ3HncVauqLTCJ85LL9oipXtXRXwDXyIoa9ELlthnBJr1ONXdWdv+7Faj2HbgtejjniClem/5
	qzXEl2E9l96BDfkAP10Ph+osZ2t1dRtTL5UMGpDjcwVuW7hTsYTp7AuS+c0CFdkIZFUzedlfx85
	lRPRP+IxtqMMnIFbOwrR4Qu9d7eO6OOBQnIoK/Zh5i0zHp/dHVN/3fqSOVgLhQsBkDIKwWMKtt4
	MXG/Aq0CeX/kiCubm/2BBX87nDL6uZhh3iALKbIFNt/szVaaJ8O/dJ3HS9gnOP71WLTMskGmGk6
	ic4Nck22yZNC38tKolRfNIpdQBfGYALTxYbAtp5GG+IG5FbhXDhwEfFZiYQRXKJU1CFPN64XNzd
	RDtf3Rlz9a42dJab4Cvhl2zKEfnRBX/tmrjGcfVQBSYQwfwW2rf12EX/BZAjs+tOHmKcXVARBMb
	nsgPV7D5CouZbwxum30cK5YYJLr+978U8rVzM+PmVQ2eaJ2zx86eoVxZpL5DzaS6FLFNhS1/ven
	UOgwN8WO+CGyI1FwChLDuJS0pkSt4Y4ueIGft8AdyyEndVCrFqj31SsDCo8iAHVAQZq2
X-Received: by 2002:a05:701b:2052:10b0:1b5:cae0:473c with SMTP id a92af1059eb24-1b5d712839fmr6453769c88.33.1796541380953;
        Sat, 05 Dec 2026 23:16:20 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:b038:d139:bc86:b03e])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d04e7sm23610082c88.1.2026.12.05.23.16.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 23:16:20 -0800 (PST)
Date: Sun, 6 Dec 2026 16:16:17 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Barry Song <baohua@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Hongfeng Chen <hongfengchen@xiaomi.com>, 
	Minchan Kim <minchan@kernel.org>, linux-kernel@vger.kernel.org, linux-block@vger.kernel.org, 
	linux-mm@kvack.org
Subject: Re: [PATCH v2] zram: keep the hot statistics per CPU
Message-ID: <axUK_5bEhkfaJo5d@google.com>
References: <20261124001128.7408D1F000C6@smtp.kernel.org>
 <20261206052927.2499698-1-senozhatsky@chromium.org>
 <CAGsJ_4yBPX1f5rvrcN+OMdW_S+tcWB8A+6533pnn8PYq0HqaJg@mail.gmail.com>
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
In-Reply-To: <CAGsJ_4yBPX1f5rvrcN+OMdW_S+tcWB8A+6533pnn8PYq0HqaJg@mail.gmail.com>

On (26/12/06 14:53), Barry Song wrote:
> >         ret = sysfs_emit(buf,
> >                         "%8llu %8llu %8llu %8lu %8ld %8llu %8lu %8llu %8llu\n",
> >                         orig_size << PAGE_SHIFT,
> > -                       (u64)atomic64_read(&zram->stats.compr_data_size),
> > +                       zram_stat_read(zram, ZRAM_STAT_COMPR_DATA_SIZE),
> >                         mem_used << PAGE_SHIFT,
> >                         zram->limit_pages << PAGE_SHIFT,
> >                         max_used << PAGE_SHIFT,
> > -                       (u64)atomic64_read(&zram->stats.same_pages),
> > +                       zram_stat_read(zram, ZRAM_STAT_SAME_PAGES),
> >                         atomic_long_read(&pool_stats.pages_compacted),
> > -                       (u64)atomic64_read(&zram->stats.huge_pages),
> > -                       (u64)atomic64_read(&zram->stats.huge_pages_since));
> > +                       zram_stat_read(zram, ZRAM_STAT_HUGE_PAGES),
> > +                       zram_stat_read(zram, ZRAM_STAT_HUGE_PAGES_SINCE));
> >
> 
> I'm wondering if batching multiple counter updates and reads would
> help further, along the lines of what Hongfeng originally proposed
> (with the code adapted to Sergey's new implementation, of course):
> 
> +     stats = get_cpu_ptr(zram->pcpu_stats);
> +     u64_stats_update_begin(&stats->syncp);
> +     WRITE_ONCE(stats->pages_stored, stats->pages_stored + pages);
> +     WRITE_ONCE(stats->compr_data_size, stats->compr_data_size + bytes);
> +     WRITE_ONCE(stats->same_pages, stats->same_pages + same);
> +     WRITE_ONCE(stats->huge_pages, stats->huge_pages + huge);
> +     u64_stats_update_end(&stats->syncp);
> +     put_cpu_ptr(zram->pcpu_stats);

I suppose on 64-bit this just saves preempt_disable/enable, as
__u64_stats_update_begin/end should be no-ops?
