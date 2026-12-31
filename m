Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798687371;
	b=FrXEiV7MUtp4z0b4Ul71/3+nS0XS8ebBN6Pjwsmm6N9gouQKM+JCjTKJw6KWqTiushSL
	 H8KL24ICnpZrF7gDGj4Xu7POdAYCcB/xSboZLU0CGDQa7npCwb4UYZenknCqGZ15XFtjT
	 1xVA/P6z9o+L1OJLIiDu8hIZSo/Po0qYKOcpyjfoq1Z6Xj1tMRjFEUnCK1Vgr7p8UMI8l
	 Y9goSetTYuPIdNhqb+081qOCe3796fu01HqlH3ucmlAIj0MB53jAjV0XMy3OxD3ZkaAjl
	 OzcaR1jFT+GnEHAkvdZbL6wnkt55OBaupEQyf1jJfztR8fInNnHMYBYRee23H5h95yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798687371;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=AxSi47gVh3Jq8Kie2dLV3tuNzC4EhKA0p5ZJmAxUPOs=;
	b=DDBD26ueh21Z4EKnyvf0RwcLD/ctOzmDhuSqQINucDG+fAfip3q/uWrufJI4MyxbVsnt
	 FiWbIDjYpLcTsH8a6tKs+/9WyDhqYVthu0FLBA2GjxqFYPNG8XLgR3Kr9kw0z6P7ihurQ
	 Y6+0FfpWXbpaxYo5WFlPWlaTVyEUbsd3hHdcsVfYcAJFdB8vHVJEd3PE5xz8m4ahT1g37
	 tGtkynHT5alSJJZewppjfyVoHS4s4z2339htI0xowBU8h7c4ZKTRAui6RwDJrda3DwjJ4
	 yU5AVbCGojyEIeX7+MrRVb1BGVT7N89dd/OWs8PQKQggtYrgVV6sRoNUs60xFlTyBQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="BvLI1V/t";
	arc=none smtp.remote-ip=95.215.58.22
Received: from out-22.mta1.migadu.com (out-22.mta1.migadu.com [95.215.58.22])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30143606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 03:22:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30143606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BvLI1V/t
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=pfZdIODVbuocDcGAemotrWoIsBHIkBFzHY+t80z6yW8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798687368; v=1; x=1799292168;
 b=BvLI1V/tO/ej3uJbTaNDaZ5Dolp44mGWp4TQPRT0LDW2doQToGjIHLIgxXWcg7XGzfrh6Yq+
 CkPxbJd5EO6fENJX9XnhWc/0fe/67rxO0wZuPjTEFkXmQzydyOlHsbgc49LmNAiWUVxn6jimLWs
 7Lo+ndMdikpNHRTmwlVcM1zQ=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 73b00636f6eec52d;
	Thu, 31 Dec 2026 03:22:47 +0000
X-Mizu-Trace-ID: 73b00636f6eec52d
X-Migadu-Flow: FLOW_OUT
Message-ID: <fa3d4a0c-577d-4e91-a664-c1d57dba1ecc@linux.dev>
Date: Thu, 31 Dec 2026 11:22:35 +0800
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
Subject: Re: [PATCH] mm/cma: use debugfs_create_u32() for order_per_bit
To: Xiong Weimin <xiongweimin@kylinos.cn>
Cc: Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>,
 linux-kernel@vger.kernel.org, David Hildenbrand <david@kernel.org>
References: <20261231023059.1446106-1-xiongweimin@kylinos.cn>
Content-Language: en-US
From: Hao Ge <hao.ge@linux.dev>
In-Reply-To: <20261231023059.1446106-1-xiongweimin@kylinos.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 2026/12/31 10:30, Xiong Weimin wrote:
> The CMA debugfs getter reads an unsigned long, but order_per_bit is an
> unsigned int. On 64-bit architectures, reading the field through the
> generic getter can also consume adjacent bytes and report a value that
> does not match the configured order.
> 
> Register order_per_bit with the u32 helper so the debugfs read uses the
> field's actual width. Keep the existing file name, permissions and
> decimal format.
> 
> Tested by building mm/cma_debug.o with CMA debugfs enabled.
> 
> Fixes: 28b24c1fc8c2 ("mm: cma: debugfs interface")
> 
> Signed-off-by: Xiong Weimin <xiongweimin@kylinos.cn>

Thanks for the patch. The same patch was submitted earlier and is queued in mm-new.
https://lore.kernel.org/all/DM5PR20MB213466DD20C3082D6CC7BC2AD25E2@DM5PR20MB2134.namprd20.prod.outlook.com/

Besides, it's holiday season:
https://lore.kernel.org/all/78c81b25-b867-4825-babe-329090390415@kernel.org/

> ---
>  mm/cma_debug.c |    3 +--
>  1 file changed, 1 insertion(+), 2 deletions(-)
> 
> diff --git a/mm/cma_debug.c b/mm/cma_debug.c
> index 523ba4a0f9f7..c25ed495cb73 100644
> --- a/mm/cma_debug.c
> +++ b/mm/cma_debug.c
> @@ -170,8 +170,7 @@ static void cma_debugfs_add_one(struct cma *cma, struct dentry *root_dentry)
>  	debugfs_create_file("alloc", 0200, tmp, cma, &cma_alloc_fops);
>  	debugfs_create_file("free", 0200, tmp, cma, &cma_free_fops);
>  	debugfs_create_file("count", 0444, tmp, &cma->count, &cma_debugfs_fops);
> -	debugfs_create_file("order_per_bit", 0444, tmp,
> -			    &cma->order_per_bit, &cma_debugfs_fops);
> +	debugfs_create_u32("order_per_bit", 0444, tmp, &cma->order_per_bit);
>  	debugfs_create_file("used", 0444, tmp, cma, &cma_used_fops);
>  	debugfs_create_file("maxchunk", 0444, tmp, cma, &cma_maxchunk_fops);
>  
