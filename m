Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798085150;
	b=VLWItJdCabWywO9pQ4zeeCl6Et+kEUrSbW1q2T2Zk48qkUnF1J7shk1eAtZo+kHleQkF
	 Tbb93qT8FmT8z0yrOvT+eHfyRaNPyrrW2Fs7AyxFmNsUXp2O34rQ24LiKrhLFvNDuqhds
	 5topyiugsIQlj31QmGnIFrxHIHa7FuSQNhFjanPw/4dnAXvwwLwYYYjrPy1MAjTgJJ1zE
	 cfFYjGggv8wGnp8zmopuEeDCwnufeCpVpFqyp72JQBq6GV6NnjrgYnYbFwONMC7P+Pgbn
	 ejv2xPwUn7OcRQgJZORcj+NVMAx0zv7Mqc2bMZtqINfCjKNl9erUhqgHSKuZWI/O44Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798085150;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Zm6UjAIkVDlocLVjeqO0ptznImW+DdKyMdVZfKZ7bxU=;
	b=nZQFcqeXV8vzVTOtIOVKy38YXdMz7/ZQKlHs6qAB3ha9FmC7ajLCPZuPW7XYua5V+rB0
	 Pg8pUGjhS28WIQYVRXhuA1C1oeH5uqTMEcIauuEMWprlWXVpt+5F/n5pVK99g08CTzhMg
	 z9gLop/8EyGHg10tG0V/lMs3Rfe6udlpw72x3jdefEQ4pMcJef9Bo15LNhM7OxiEXm+Sn
	 c1xHj3kpal3rH5K7sh0FsbeNU71CiJYppHFxLXmoaSzt7G38ajw9Sp4XDyY9wv+IkqoI/
	 qrHmOJTVMa+poFiqSUI+94hq3NYjwIYRMa/JBHZCIK/UKbJq7NCSSJ+r5VuAHoW10jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=kiADnkjT;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBD72606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 04:05:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBD72606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=kiADnkjT
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so18194455e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 20:05:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798085143; x=1798689943; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zm6UjAIkVDlocLVjeqO0ptznImW+DdKyMdVZfKZ7bxU=;
        b=kiADnkjTBjJi7wZR+s/a8nhSxU2CeDQW4xBWCISDov12BXdQ1T54q1+Pwr2caY+VwE
         38t1yOCSKJlz+LqaUuqozoNhfKyYIcjL8YBFYY5Ozx3ZELG2uGy5ytoCIuk7Lvrlwvyx
         /vmcDYAGQr1sfyunVQKNqQPVnOH6Ypizn0SRt+TCKvHC/6PSmA+v0V4f7jOMC+wB3djZ
         +5oK1w86/F/18nBn/RzZAwQFLtSpNk1ysGRYsa5PIWg93Wi9mcsbgWUq8xXrIFrU3mYN
         BGM3/bytzi1hkr0lgZd8wmX9btLx0E2JFr5ZbBW3lwoAk6mZ5ZnYx7WJOcEph688rsSS
         n+bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798085143; x=1798689943;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zm6UjAIkVDlocLVjeqO0ptznImW+DdKyMdVZfKZ7bxU=;
        b=GATElchrmIrHi2RP3pyZPZAwqzFfojsw+Sbg8LGSUPYzz+QwFbuE6BTwvge11nvNW6
         9H6Q8zegqHRzT5lB005f/IrJxKZ6YT74qc7gj1G3j6H3uCs2OE2ppMY47Zc0QzurJ0gw
         NI7HIUlG9LxXLMOc6MUsLCCj9JOVdGvz6I8vHhIyljLzcaRk254BGlxtIsjBDpVwcbzd
         NmCDUSLLNJXUFZxaUFWKLt9NkYznyBlWqijJ6eBkn9CkhBRJG1ZnXOLmVNbuakgWY8rZ
         atxaYC9AIKIr6CbvwraOQ48KsiRv7+l8Xvjc7DZlCpCCa5uIGUxdBXk9dmVTYkyI1yBw
         yJww==
X-Forwarded-Encrypted: i=1; AL+hErHCMsvX21xg54GOtBV4ogaqKPY7NG6beIOoAs8W1/MSHeycrw7H0pJ0e7OMxXeAaSYCqGZWEWivtITHRdI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFgqUosktO9OI8/vuxKwB/5LAm2jeOIebQuPej/583jb/LAZSWe
	+961C1p9PZdWPFBtivgzjgMDunxj1d/CGKMDIPKrO6eMAzvD3G/FsBY+KKKY309Dn00=
X-Gm-Gg: AZFdTZcbMdVzbnXOh+krIvCGNAnYNFTHJWYw0YSJaq9SMC0z2MT/uahcDbVjjAbfmb4
	FzjMhs28ejhqaR1K031jyPFZGxK98TxAGirKLukp3J7Ml9XGkSKTVwikKdvWythmU0UpR+sGN/L
	BdFLWhzgQv+VuQVIbpn70gJJbwPC85q0E5MylsGuLLSxH5LVqRxJsqE1A7Udu90jSzkAAZhynPp
	53YN1gyj6T6BPLoJYImfFc9+S5frfzGJCRHuu90PxhcpNhm7rQLku90440JKZrvX3YnnNCkrI3P
	C03OPdWdoe90nV+Q2GPDYcS+A1wGhZXPaqHUV8JWbQizIKIFz9RVK3lINWDotsIhc+kB1CsdjOc
	JXclRp+Gi/iI4OfYFc4D3mDL/8NqAM/rMIkvd1j37RWmQiwODhD8YUB9TBNEUEiCDb/d0EyaoKX
	sbWJH5Jt6szT/NS9Zib7mmO+rGxDbwK6aAaW4g2siNasNdm5o7R6hQQc64Yw+oY1al4dR2lJ2gh
	KL8lzeeixnJTqFPXYZN3hcQNmOTxOYk2cYfvcWs0yTFB6xtq0GwnFhYXdrb/m4aVNWmm8EV1ZOA
	1UEjN9lUaGl3+aodUEPRLkZTizXtbxvBCj+IpH4mPirCPLyXafxmq5PPVWa7wwDsHRVD7Cgl49S
	iO00QWkhiMwfcrkZ2N0ckpTp2x2AnGJhCnorjWjftJagZA1zSWT1GjK83WdHnSlv3MeefaPO0kx
	v5Kbyd5lezs9TeYPQn/AuAeAtP6dtV
X-Received: by 2002:a05:600c:6287:b0:4bc:c059:a342 with SMTP id 5b1f17b1804b1-4bdcf891a69mr123428015e9.9.1798085142661;
        Wed, 23 Dec 2026 20:05:42 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7c841951sm19936527a91.14.2026.12.23.20.05.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 20:05:41 -0800 (PST)
Message-ID: <9bc3df02-4c86-4a21-b4de-c233b9759bff@clyso.com>
Date: Thu, 24 Dec 2026 05:05:36 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 4/4] ceph: do not fill fscache for RWF_DONTCACHE
 writeback
To: Max Kellermann <max.kellermann@ionos.com>, idryomov@gmail.com,
 amarkuze@redhat.com, ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261221131950.787808-1-max.kellermann@ionos.com>
 <20261221131950.787808-4-max.kellermann@ionos.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261221131950.787808-4-max.kellermann@ionos.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Max,

On 12/21/26 2:19 PM, Max Kellermann wrote:
> Buffered RWF_DONTCACHE writes still go through the usual Ceph
> writeback path, which mirrors the written data into fscache.  The data
> is dropped from the page cache, but we still spend local I/O and local
> cache space to retain a copy in fscache.  And while that cache write is
> in flight, PG_private_2 is set on the folio, which makes
> folio_end_dropbehind() fail to drop it.
[...]
>   
> -	ceph_fscache_write_to_cache(inode, offset, len, caching);
> +	ceph_flush_fscache_write(inode, cache_offset, &cache_len);
> +	/* the cache would keep its old copy of the dropbehind folios */
> +	if (cache_skipped)
> +		ceph_fscache_invalidate(inode, false);


The invalidation is needed: without it, my test reads old data back from
fscache.  But it drops the cached copy of the whole file, not only of
the range that was written.

With a 32M file completely in fscache, I did one 4k RWF_DONTCACHE write
and fsync(), and then read the whole file again:

                reads from fscache   reads from the OSDs
   1-3/4 only           6                    0
   1-4/4                0                    8

With 1-4/4 the whole file is then also written to fscache again.  And a
128M RWF_DONTCACHE stream invalidates the cookie about 130 times.

This comes from this patch, so it needs to be fixed here: a small
RWF_DONTCACHE write should not cost the cached copy of the rest of the
file, and it still must not leave old data in fscache.

Unrelated to this series: while testing I found that reads with "fsc" can
also return wrong data (zeros or old data) on the unpatched base, with
plain buffered I/O.  I have fixes for ceph and cachefiles and will send
them separately.  They merge cleanly with this series.


Thanks
- Xiubo

>   
>   	if (ceph_wbc->size_stable) {
>   		len = min(len, ceph_wbc->i_size - offset);

