Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796805813;
	b=y1WcPB72u0KFtR0Wg5V4EmVwhBeNdht9WdfxsWOCWdwAKLz7srkR1vpihQ3PRU3GfOuc
	 aToBzbZqnkyvDq4Vx0Tc9pbVtw+SSjtNyc4zLp7X49vHY1NPufrVZjSXx9SBt/IDaP/vy
	 gKe9vga9JPByHXvEaCrkOL2J3Lr6gt/BQzXYaOX5g+Pf0m7fHuXr726EwCeQehRlr8Td3
	 lFLXwkvq9O9DSPmj4S2LNvBHN1L64doYSeTsQYj12X/k0RBRNa3U4/KJgbMQv9/Zma4PS
	 UGdpwWMPCSWPpkhT/i1oAY/dZWxpFfmTHIa/IYcFaWTZqbIeGaXG+UViNHMJYG0Fa9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796805813;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=1cSYwYDRZ4nNdLdnucoy55bw6LzojpX9agNyT8QX39o=;
	b=pv9jA3O3jF6b3wuCkFVJOPOl0X+U6Dt8riPjKkqF34v03ZOTxABO8jvI3iquHlT8LWVF
	 xWCpeZEOz7uAuF1PJKrmAyoOoKXrM+bXj7Rf71pQ+GaMvWio3SoK3++IsqiAPJA70O2rg
	 Qrzgj2uZInXb+y8Nse5TX0gw0BQd9/z8SSen3FGWlJ1U5ztFUY9d+w5RhtK1txFijxLda
	 45nrS+Ns0+6xuwN1SjWLv+L4uEq1ZUKqNgZFKA3+D4A2MZ5GlaXU5n+SvdQlHmst5xZo5
	 j2Wmf8Ftj1dG10ApwkWs4fRJa+ZJg/CZnts0lJjpX5oBh9qMO8N1F9N+dS5Sa9rMPMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dun5M8cs;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5856606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 08:43:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5856606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dun5M8cs
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso4027255e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 00:43:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796805811; x=1797410611; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1cSYwYDRZ4nNdLdnucoy55bw6LzojpX9agNyT8QX39o=;
        b=dun5M8csJofwV5k/72ql5bLWfilGvaDkKpUWcATzH89RZd1J8F1pwLQrPEHOyXGsax
         H3PPjIXkBAFfkL5cB57iSH56W7T86BL4KmS+UPdU3xJnjE/B1HNFD9Q251+i6Pom3Rqz
         6UvALBIUuobc6evsxEAY2q/mi6EgqODiXZdB5SJLh5XB8uTYcDSbE4DnBqSAPG4yMn0A
         geXWQEKPwVLXAGZeoMBcovR5x2rTrYctO9PE79yw2YOaQUhOE0GPZKaymY6dDw53MEjF
         Th1G3Mb8BrsuaLrbQrUQe/WZXxKsA1fhx8w4sKFies2Ab6fKNlKiVBS8komiq1iRzT+T
         wzfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796805811; x=1797410611;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1cSYwYDRZ4nNdLdnucoy55bw6LzojpX9agNyT8QX39o=;
        b=kq9IF/Ot13n5CR5p2MM+3jX0aJmHQn0Mf5enUAEblJXnK+kV99Q17vxjYX1/k1nGZD
         Qd6augB7F/zk2+az7XGmUpvRP6WVhdySOY3eqL87k5UV7XuKwV63R2ho4F+KbM6Fn3zo
         OcL4n4boR5knzi8JkoWZd0uz9cd2hyH0VEyG37EEvY/z7AmxijjXtF5B+YWDpK4AXG2p
         FkhXmKb9MQQJeaT6minCiME6FQS4olA7S8+XG02CosCTnCb/1NPF/ABjVBimAq7A5411
         BhXF8PklcQxrqPX8CRTa2a6esH1fIV7MYwIvwSsSXrAge2tZcHsj9Z8K7ZP3fOYJtnAe
         KFAw==
X-Forwarded-Encrypted: i=1; AL+hErFvY4bZHsjj1Fgsf3yEM5AJCLNiMFJR5c5J6ZT8RjNSOojYa05mi7/IXlbe1tSN0g4rSs7c+ws3glYeOy0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Md5nKaCbJBsp82YEoHTV8Nus8/4VezZ4CH2t78GUTmjzp8zOD
	EhTCicwbkJ4qSdplEMD85hz/TvP5FKz7po1fUtl+EN+AFQhq2RN4BYUV
X-Gm-Gg: AZFdTZfyoznNh6kRAa6iAiMv2b/Cj6C1V6OeSXunm6xwuPFVLcZ7PTJ5Lll/zjp/Kcm
	cg1M0osXYvrd3s9APbSTk2bir9ZiqDy3m76dGztm2ov2pyZBAPH8oGQMlUxMN+NJ1bf+1BGyTvR
	g3OiHCAczoYmHu0vU7EHsKcPcXZCr8lQ907v8i07MECm0HYwcwpfTM8eLWtfCibmt31gcbq60hg
	eeWH6Zztrzu10Gvu81riDnh4tK5alL23TyymBKyglbbtzIA1LGc0V1bXmr3LS7hoUF9fnyFp2Uh
	ERe8DrYZ/JYZTdGvFs+CNdB1mBxPutaaz2Zaw80VGYr88C7fa+ZiX2XOheOl4EGtuGHuerO4tD4
	EGT0DcvQMF44BvEq3ncoM/TKAzXoyMWVHFuBftF47en9BIQuTJPqRVDPfkFo5tcZ+h+S0wBnFFp
	GSJLt2BQZjx7qEZH9QceDdCU3A42rvAaYLOJ44ZzZBJmv0CNBTSNmcm7mJc3iS9+uEUMTyBSnbW
	tedwREiImrgdZrxqnjNt3fvH0BHBLXFrmMSYc9r9ZtP3his0veWLvM+jopBbEcZURl4r/g4N50M
	nCH/G19Doo9+iCc9oYmrlb6OpAjtjqyokZeKsykRvpk2Xb7AiHzXC5g=
X-Received: by 2002:a05:600c:8b10:b0:4bb:e7b4:31f0 with SMTP id 5b1f17b1804b1-4bc0ec702d6mr41917345e9.0.1796805810830;
        Wed, 09 Dec 2026 00:43:30 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11c83dacsm16417365e9.2.2026.12.09.00.43.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 00:43:30 -0800 (PST)
Message-ID: <342cfad1-c573-4af9-ac9c-79c8238d845a@gmail.com>
Date: Wed, 9 Dec 2026 09:43:29 +0100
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
Subject: Re: [PATCH v2 2/4] mm: shmem: poison the full folio range on swapin
 error
To: Baolin Wang <baolin.wang@linux.alibaba.com>, akpm@linux-foundation.org,
 david@kernel.org, hughd@google.com
Cc: chrisl@kernel.org, kasong@tencent.com, nphamcs@gmail.com,
 baoquan.he@linux.dev, baohua@kernel.org, youngjun.park@lge.com,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <cover.1796799525.git.baolin.wang@linux.alibaba.com>
 <79f1f08b14883e5645f76c07cacacdc1eb0355db.1796799525.git.baolin.wang@linux.alibaba.com>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <79f1f08b14883e5645f76c07cacacdc1eb0355db.1796799525.git.baolin.wang@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/9/26 8:10 AM, Baolin Wang wrote:
> shmem_set_folio_swapin_error() can poison a large swap entry, but drops
> swap references and accounting for the entire cached folio. If the large
> swap entry has been split, the remaining entries refer to freed swap slots.
> 
> A possible race is, initially, S is an order-2 large swap entry and the
> swap cache is empty. On synchronous swap devices, three swapins of the
> same index can race:
> 
>   CPU0 (stale order)      CPU1 (allocation)      CPU2 (split)
>   read order=2; pause
>                          locked order-0 folio
>                                                 find order-0 folio
>                                                 split S -> S..S+3
>                                                 wait on order-0 folio lock
>                          memcg charge fails
>                          delete/unlock order-0 folio
>   resume with order=2
>   allocate order-2 folio
>   swap read fails
>   head S still matches
>   poison only S
>   drop refs for S..S+3
> 
> The large swap entry retains [poison, S+1, S+2, S+3]. Later accesses can
> use stale swap references, and freeing them can decrement info->swapped
> again.
> 
> To fix this issue, validate and poison the full folio range under the
> xarray lock before releasing its swap references and updating accounting,
> as shmem_add_to_page_cache() does.
> 
> Additionally, propagate the -EEXIST caused by a concurrent large swap
> entry split and hole punch from shmem_set_folio_swapin_error() to evict
> the mismatched folio and retry, so that a !uptodate large folio does not
> remain stuck in the swap cache, causing later accesses to the remaining
> pages to keep failing with -EIO and swapoff to spin forever in shmem_unuse_inode().
> 
> This issue is hard to hit in practice, so it's not urgent.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/bug/linux-d56c15f0-6bb7-4cb0-8a5c-716115caab8d
> Fixes: 5c241ed8d031 ("mm/shmem, swap: improve cached mTHP handling and fix potential hang")
> Signed-off-by: Baolin Wang <baolin.wang@linux.alibaba.com>

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
