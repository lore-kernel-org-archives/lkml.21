Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797138101;
	b=TIMEPkAPRggdJQrUt2FI/Zuq+Ho1Gcb09Ad01VgouNBW8xOvdaFW8jw2bEUf/BafsvBG
	 MySThizGtNqaMBUHZIauUok+hWYXRSfNc1q2YzR30G/nuzKvaHhbUsEKXmHcpBnhil7aj
	 JDDnGJA2YtQvywvPSqz/1rv6DMwXgle/Bb9Zp25WKMPXDI5SNY89BHX8MlS6Tk5H9Kj3S
	 rJKMUs+1t35IURAuAbxRg9Pbxq3M7m2J7EFs6r5vFOjaccxWRhjcN5ppUpC3Ty5xnwvJy
	 PR/zIAzc+N5UW2jC4ZaHsJP1RLSM5x3aiPKTnCC0WLGAqrWapjbjRx2I4lRZqHsr65A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797138101;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=TEr4Q2xubAOM/gsjIIGr31P4vAefEmFlXn98Qyq2X4A=;
	b=ADYmKCdQ6yODCX4T2R43bUKCQ4lDVBG+bB4+OLm5W5Zr0Dcy19oZWYWtBy/EGTfMzAJI
	 sAAiJZDEzBwhrAdkLHMwGdAehJ1X+oJv8F2piB5uVQq2UEHXd9HC8xoEJbaXGErnkNEO9
	 mSWZhrkin/wMuxDyR4wmQFrk9qrTv1d2WOzMRmpNT3DSKgVXEGnEHk0A4bMdtFH3TIhVx
	 uUljWtRGc3DfDh8zrOdWbLu1C52FeZHrz9qVs8g249gXQCTDWcHrxudhrr//lqwJchJiN
	 JTcniJpdhxBBkrpkrljrhmDv0rXxEkWOmfBVtOiyslqEYJ9Bb8I0jxm4nJtp2bxTxpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZdsZzniG;
	arc=none smtp.remote-ip=91.218.175.16
Received: from mta0.migadu.com (out-16.mta0.migadu.com [91.218.175.16])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D853B606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 05:01:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D853B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZdsZzniG
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=82GZO50Xd98RnNUfaCMR5aVZtZXNlvvCsKJM8Pv9iLE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797138097; v=1; x=1797742897;
 b=ZdsZzniGTuZSzjm6fOMc7t3iDiyQEtn2G9oiUx6LndKkoY/3C32PZtVI8MeQPunsg/K24z93
 7ZjV+gc7/GfRGsKmXTYUTzUC6KOvRSmk+CtnAJIJeOUfiIpWW8eX/nDUg5M+FeYhODeJVa+mxRq
 NTogVlACIWuzfd5DjLXsxoUk=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 1d385c1f7167704c;
	Sun, 13 Dec 2026 05:01:37 +0000
X-Mizu-Trace-ID: 1d385c1f7167704c
X-Migadu-Flow: FLOW_OUT
Message-ID: <d3c30bfe-8b67-40dd-8cc6-e87af1557552@linux.dev>
Date: Sun, 13 Dec 2026 13:01:23 +0800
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
Subject: Re: [PATCH v2 1/7] mm: make page-table allocation orders generally
 available
To: Heiko Carstens <hca@linux.ibm.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 David Hildenbrand <david@kernel.org>, Vasily Gorbik <gor@linux.ibm.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: Luiz Capitulino <luizcap@redhat.com>, "Liam R. Howlett"
 <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Arnd Bergmann <arnd@arndb.de>, kasan-dev@googlegroups.com,
 linux-mm@kvack.org, linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261210115613.2684136-1-hca@linux.ibm.com>
 <20261210115613.2684136-2-hca@linux.ibm.com>
From: Qi Zheng <qi.zheng@linux.dev>
In-Reply-To: <20261210115613.2684136-2-hca@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/10/26 7:56 PM, Heiko Carstens wrote:
> From: Muchun Song <songmuchun@bytedance.com>
> 
> PMD_TABLE_ORDER and PUD_TABLE_ORDER describe the allocation that
> backs a page-table level, but their defaults live in
> asm-generic/pgalloc.h. Generic page-table users outside that header
> therefore cannot rely on them.
> 
> Move the defaults to linux/pgtable.h, add the corresponding P4D order
> and initialization hook, and make the generic P4D allocator honor both.
> Architectures that need multi-page tables can now override the orders
> and initialize the complete allocation, while the default remains
> order zero.
> 
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
> Tested-by: Heiko Carstens <hca@linux.ibm.com>
> Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
> ---
>   include/asm-generic/pgalloc.h | 11 ++---------
>   include/linux/pgtable.h       | 24 ++++++++++++++++++++++++
>   2 files changed, 26 insertions(+), 9 deletions(-)
> 

Acked-by: Qi Zheng <qi.zheng@linux.dev>

Thanks,
Qi

