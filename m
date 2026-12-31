Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798733963;
	b=v34YMqmLfON5rjC8MsHIbjUD9S70HuvuSDVfoROLnXS8KM3ll1w4ZzzJLeb2ZSO+L+w6
	 N8mr74Z+cwa0EkfuMjg3ilurXXx1ZznOKD+Ds07ddfKmWCJaW8WNiURKpqNgFKr5xkiEs
	 aelH2DqQf9V1MhjRpqN2s7f64M/zCKRrlwMHNCnvHAOVElDSQkxCVXvWThxoK6ccH2H8e
	 c3/tyvXLO1XUDM3OkmOqLgqZIFxLJ875Pw/28sZ6i/VpS0hGHu4GzxhnGFMUwWWHD3FW3
	 2igB0RGWvmhnzlAKgmCdJ8V4nNJG+YGmuA0VZONw/Ipaobptk7B9N1uR/x14wkwZXmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798733963;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=nGcpHf+JWsKBOa66IiR5aHqacHKMivfs29DkOwpXJkI=;
	b=VbgSMQ4OHb2ngJMk/IerOmCgDDTVBmcDAAew7LAfocA+JdquG5K7rw0xE+m3Cn8a8hqo
	 EqzajSE4VmlE/j7xHsbai/P4ocMshO2sBMuOeh4bEdachGdqE4HAGyvp9/dtOFbXVtSYD
	 CQ6fHB4x9yXcsjOsNJYcyVh2SsjP+PP2xt2Zfo+wafQMhmDRA7/vOgMqAqmfkhNe7VAiZ
	 6r5coT4SgCT8Y/lMnrtQfnKOAuFGwDLdO5gGPy6VpSOwd+j53b422eJG4c8wvhd1PQpfs
	 ejFYjZxjC0n9laswovgKY3DPy9XYlxAKb70Is7wKmvi3wtWQgzCTmEmzXPKjFTvax6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zqoIQWWx;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B827D606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 16:19:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B827D606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zqoIQWWx
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f7726a6457so38227065ad.2
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 08:19:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798733962; x=1799338762; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nGcpHf+JWsKBOa66IiR5aHqacHKMivfs29DkOwpXJkI=;
        b=zqoIQWWxwcd9sATwktj27pyhqFQpqkLKoAA+La29pT7fYHy7w86a32a0TtXT5VuMym
         KWas5axpY5fs4pCx/czR2RDeYYtlgR8gBsYZTrcGsIIGGxPAtpnt3YOPRmWPZ7dlKOl5
         0jKwaT6Og/mAo8154TZfPx4VfC93eRKmcwZkXntVP3GteutujB8dHoHNCOg29i/b9i1b
         sa1CVFznREW61MKsCjuDdE1EJAkdLDHP6BOLe3cZNK2DFViGEpYItNaUvah7X5KC0ULL
         v5UMLwWcWr7I/ccB4/Iu4AcTgX3qFaRY4vipDmm2GE1fjf5LuA43QEDqqfJYDmOkprlZ
         +y5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798733962; x=1799338762;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nGcpHf+JWsKBOa66IiR5aHqacHKMivfs29DkOwpXJkI=;
        b=c4eYrnBd3diehFOsGGxgjQQ1YWCdCVFcNvuUEYr6Z3STQ0ZigRpp0fJIOb7beZTuOZ
         3oNUOsOMcP04SMIrrdtQ52vdKr37wy1KSYPnuCFvvAWn1oVhRGsBgN7tmZpIYgrAlDHF
         gVqXgdQakE3+wDdx1AV13zu+53K3TAoTOH+kIAAHbs+XkooIcPY62QMcn3v0QbOUgxiG
         Tb2flE2SkyxPw82gk9A3s5l2RsjX9rM9IxYOt6shWD0SQZjr+OTYVdG0h0SH5stvE6LV
         PLn5X0Q9qPmF0UuYJAIcYv0Fco6zWRGKS7lz7jjboLrQ/OUurcGYFpH+o74jtIuVuDUA
         ABqQ==
X-Forwarded-Encrypted: i=1; AL+hErFdFFPBt3fDjShyxH6LDpo7J0+OYmdJBv6GbSbJA3vcWAAiHWIuRuRbujvsY+SYX8ZQqKadPemqenRUdwQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHc0ZkaN875WH5Xrm4vCMieHh02xk/hr/hfo+eSFISPYKCx1Lwv
	MW3pn+dDw6mZJJ2Ikp9wVJ72M9gLXZsN+lPfBIxCX/Q5d7qWDRRif9pn
X-Gm-Gg: AZFdTZcwpShf/ftcOGMCF5Ayax3NzbHmVL+H2Lzyh12F7kGaSUAh4+Snty/pHG0fztx
	Ht7MpBqWnLAQVX35eZduTWq+I7Rw6/fkHE8v//H7Z08J9H+y2q+X9B1oC+79Vj3dTYdSS5sWTR0
	SULBKSWE9dDJFtVLc6dwFImo0rWCF5fJOgcobcJ23QyVk9LICI+zCeUhgNkx5x/IcD0MpMUNXRc
	5cja8smJ3m9MYkh+WRwt0seWkS4PxGktbZp+IPJzd82xkjOZr4AX5pWyz0nJOJ+VD+Std5OA8Gl
	skQkMrs9yDl8g2oOVY8EG56Xmb9BT86wJ6uyqOuIZYoA3ybjiYJvBOxIHy6WySs0ib8vTEsB/Cc
	y8RFJCtuVJJXBXJmw5ve91mjrqyJkFv4EUyFZAdEfoWeegWP9xvW3D9jRCoR4xjOO5pd7/j1Ieb
	KeFeSHxJyPSMeq0mz3ZJ17V1qBQjLQn6Dye3pPTHcvoYEDYqpME7Q9DI0piBU/XJH/n5sQxqt0y
	2GfC/HThODk+xyYmsJsUSnjLI0dd4n69UTx6OOUi9hIvQ6fR1vvHj90bWIeSPrZmqjPN9Xlyt11
	Jrq5SC2Lgon944coi66iuYiS6jM9ITUza20xhanIJ2+gX9cioijLgDRejvKASCnXr/qbjg==
X-Received: by 2002:a17:902:ec8c:b0:2f5:1ae4:1a1d with SMTP id d9443c01a7336-2f772305b70mr277276135ad.56.1798733962043;
        Thu, 31 Dec 2026 08:19:22 -0800 (PST)
Received: from [7.249.250.249] ([124.70.231.38])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59abee659sm251400595ad.46.2026.12.31.08.19.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 08:19:21 -0800 (PST)
Message-ID: <31c145fd-3594-4f67-8592-b43ae75ea8c4@gmail.com>
Date: Fri, 1 Jan 2027 00:19:12 +0800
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
Subject: Re: ext4: silent zero pages in files written near ENOSPC (7.3.10,
 delalloc + dioread_nolock)
To: Julian Sun <sunjunchao@bytedance.com>, vlad@drpetric.com
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu, jack@suse.cz,
 libaokun@linux.alibaba.com, yi.zhang@huawei.com, ojaswin@linux.ibm.com,
 linux-kernel@vger.kernel.org, Zhang Yi <yi.zhang@huaweicloud.com>
References: <CAJuH0wCpN=QLvc-XeCst4ZKXCug0YWRMdvNxs+nttQnoT3P-BA@mail.gmail.com>
 <20261231103156.2993071-1-sunjunchao@bytedance.com>
Content-Language: en-US
From: Zhang Yi <yizhang089@gmail.com>
In-Reply-To: <20261231103156.2993071-1-sunjunchao@bytedance.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/31/2026 6:31 PM, Julian Sun wrote:
> Hi Vlad,
> 
> Thanks for the clear report and reproducer.
> 
> I reproduced this on v7.4-rc7 and traced it to two issues:
> 1. ext4_convert_unwritten_extents_endio() falls back to zeroing
>     surrounding blocks on split failure, silently overwriting live data
>     written by an adjacent io_end and marking the whole extent written.
> 2. Uncommitted freed blocks (s_mb_free_pending) are counted in
>     s_freeclusters_counter immediately, allowing regular data and
>     non-reserved allocations to drain the buddy bitmaps below
>     s_resv_clusters and trigger transient -ENOSPC during end-IO extent
>     splits.
> 
> I just sent a 2-patch series to fix both issues:
>    https://lore.kernel.org/linux-ext4/20261231102756.2988662-1-sunjunchao@bytedance.com/
> 
> With both patches applied, your reproducer passes 25/25 rounds cleanly
> with no dmesg errors. Please feel free to test if you have a chance.
> 

Hi Vlad and Julian，

Thanks for your reports and fixes.

AFAIK, there have been quite a few regression reports on this issue [1].
The problem was mainly introduced by ea96cb5c4ae3 ("ext4: don't split
extent before submitting I/O"), specifically:

Issue 1 (i.e. the one you hit here): After ea96cb5c4ae3, when splitting
an extent at endio fails due to insufficient space, zeroing out the
extent corrupts other I/O within the same unwritten extent range,
causing data loss.

Ojaswin is trying to address Issue 1 by marking in-flight I/O ranges, so
that when endio hits ENOSPC, zeroing is avoided for unwritten extents
that still have in-flight I/O [2].

Once Ojaswin's fixes are merged, the probability of endio
unwritten-conversion failure due to ENOSPC will increase (Issue 2), and
this also exposes two other problems. Issue 3: It widens a pre-existing
problem, an inconsistency between the buffer_head and the extent status
after conversion failure during endio, causing subsequent writes to
succeed but the data still not to be persisted. Issue 4: exceeding the
quota hard limit also increases the probability of endio
unwritten-conversion failure.

I am currently working on Issues 2, by adding ENOSPC retry and by
deducting pending space when calculating free space, so that the space
reserved for metadata is not exhausted by normal allocations.

Ojaswin is also working on Issue 4 by allocating extent-split metadata
in nofail mode.

As for Issue 3, it is relatively independent. Yuxiang recently posted a
fix patch to the mailing list, which is still under review [3].

Please see the following discussions and patch sets for details:

[1] 
https://lore.kernel.org/linux-ext4/d400205a-0d3d-4ec3-a916-6c0a085841b4@linux.dev/
  
https://lore.kernel.org/linux-ext4/20261230143000.417029-1-kurath0307@icloud.com/
     https://lore.kernel.org/linux-ext4/20261225213152.13218-1-haru@ten.jp/
[2] 
https://lore.kernel.org/linux-ext4/20261220-ext4-endio-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com/
[3] 
https://lore.kernel.org/linux-ext4/20261230064411.4064260-1-kurath0307@icloud.com/

Thanks,
Yi.



