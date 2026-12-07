Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667319;
	b=U8l+/thIRG07zWlfwQqwnxxY2LZWFU6H4V2uWuRkgY5ox85H3FtJqhPfqW9Ed2NMtYYf
	 kNvfSbwiXB8w2zRO07mCYXdO5kZX1cskjAzhYTSC6udwNkqQQpKtqIQ3HASZcQx5W8QSH
	 2tLILtvMrj6L8GqwrNKCtd7BoBB5YxREHh2SBTnq6wL4HeLfNR3qaKWn0upazdvLkAmRg
	 H4rPHzFVdsEj/f2m5zxjxrngWrATa6A0pC5QF3koyuPXDhVEuLgK29yiXT0FAnlLtApWv
	 YZ0nSdodnNQapJouKaxYTIF0JO2hftOAC90W5xVYwT7TnYN+oh2UZltIfKEq7U+84ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667319;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer;
	bh=nWd/rCfyNO4BO+pKQlcHeCc5OH0RPaML28PeW4OTuUw=;
	b=hR62hdeTZRDzq6cRq4pchUYGjHCexzqzIpDiLz5UpRgoYmFHZhMQQFQZu5V1f9C8/7pn
	 OmEdVHQ2ldP0X7n2uMQYA6Wygo3WmxhMLU1VZdgQGjEE+c3ZXk+PrIgWWU01rPv18ET73
	 vBTF6uPe6EpdtKLGBHzAwOGYjDTRDaORlYBPmgO/8Gv7N2pPRZ18cVGXHaylUHUEd9fS+
	 7daBIeE/c/OFA5suyVCg2o72/QC0dMIBD5GTKBrd7laqsyKKWKduCAz6PDHXmqTaeTSgY
	 q1e0r/a0VOqjS/XwpwW7rFMftfmXXPRBsQVG3GeA98t3Gu+WD78Ek6jSU0VAPL7qLtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=uELIKIYl;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16A26606A336
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 18:15:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16A26606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=uELIKIYl
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-93f22a8515eso301972585a.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 10:15:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796667317; x=1797272117; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nWd/rCfyNO4BO+pKQlcHeCc5OH0RPaML28PeW4OTuUw=;
        b=uELIKIYlHgJoAZoughXMOU0bIO9cTFfLT+9VtltGFKlaCXBxI/BQLAzg3MotodvlNl
         hOVhkWTAJKFxXg7cUPqiRuPYyxii0U2jr4hV91wfezorBMDf2wPk/hcgIFztMfMmeqcp
         lMF5KBanYJN32NYAcVBYOkpdnx87X4lKl0jcE//5bVMwQrWdcmxBlcuQjZlcqMONeFk+
         ZY7xDZuopwu0X38FKRHV5cn8/p3C6/geAsIBnFpJCh6b4dBBllL6x3sOcryOe/X2KSNG
         z8mA3XkPoelzLp1zwlRA+f9d4105a40iNiD0FZrfzJbLApq9UBDY2ljuXDVPI74+unks
         LMNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667317; x=1797272117;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nWd/rCfyNO4BO+pKQlcHeCc5OH0RPaML28PeW4OTuUw=;
        b=g02F83nBuIqjzzVBaBzHFYZpAstE8WkHmjw2w5FsA3ccHR7U+3kj4scLPBakD0JtH0
         utdGLnbeGcy/uG/zMWgRQr4w+Cch9pKZGggpmK7Dz7kheHpuv+XC+g/9IxGRBKnhTtNc
         m9Y4hHvPnvzCwObd+uGvAntu4DDRIwlvDAY1HZhH1kbsiZdhrCmkLG3jPxsyYvJT9cAn
         /1XWXam7h9PUqaDN7GylbhbxgkvOplj+wgW8a2qwmYmsNh1tOPzWx8QCCHL+5K5S9wrR
         h+vfQo0dEWt/AaTG7MkEgWodoyc8Y2c1Pm4voTV36rzOn1z5dy8VqZhxGXvoRZ/k6BUw
         s5aQ==
X-Gm-Message-State: APuU4Z/FUKSCXfPYOMPAyoKv9UKmpJcwc8tKWQSz6gBYAgmk8lp8JqqN
	WxEZTMDy34vnrDuE1u8eYCtzaMILDcX/IXDCYl9AfvpIgX0eukdyZyjCtSszjAEu8qo=
X-Gm-Gg: AZFdTZesYRUTY5hs021VhTPFbixWgaBng4fDv0oqt29lTS19FXzq3kAXa57yFAKpjlb
	g+RJD25wKCBPrmrdXJ76+d+6oy2GzeSlvvkA1FHacX4KeHM1HCk5PSuqtxX5Mq3fCu9NbbgmzIW
	jNbBrsOU1XNpzPC9s8uBg7HHdjYp2wwkWc5IXqstfnWVlvgt86Ojjb3khxULsiFDVOP+pa403aD
	/AygsLKO6wSd97qiycWw4di+gRRRlfVCp9VEo1dOD+ANFL2RWZJ9k+C1SNb6gPrhV8+AElZUZZe
	7ZNhwNU9EChugJAYZ1saQwiUVLrpEzQFc5kSl9OLeDKpDTAlVshgRTrcXOGrKbm32gcEjOfsyl+
	Ta2OuUZYgyb6pPQSIGx7bG1agOPsGrI69+BADj7ihHt1mRX8dZbeZpccu9Nkc6RtpYF5qZzzP8/
	QZi6/mxBpbTgRx6o3O8LJTWCgIhRUUS+zKvFfF8kqr6pnTKrIQeeplWBCC0KqiyOGpJXYfCg/a5
	5H7PRk4MNdhyLgx5wg9RwtbUWtBMz6BrcVn22Tu8tH5ydxz9VNqM88hpuGbViwkiJHTPpspe5qO
	dxgVRea3ZAXZsxm8OjAhVKzdVElz6twF2ahirIxQ0i+o8GdLcrfglXEk/CO++O3zONYLONXgzcw
	xGlJIUZc=
X-Received: by 2002:a05:620a:618b:b0:947:8354:c694 with SMTP id af79cd13be357-94a82df5783mr1643579585a.49.1796667316959;
        Mon, 07 Dec 2026 10:15:16 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f49f2c5sm977321185a.17.2026.12.07.10.15.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:15:16 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 07/11] ACPI: NUMA: switch acpi_map_pxm_to_node to
 runtime nodemask length
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Yury Norov <ynorov@nvidia.com>
Cc: linux-kernel@vger.kernel.org, Andrew Morton <akpm@linux-foundation.org>, 
 linux-mm@kvack.org, Rasmus Villemoes <linux@rasmusvillemoes.dk>, 
 David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Johannes Weiner <hannes@cmpxchg.org>, Kairui Song <kasong@tencent.com>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, 
 Jens Axboe <axboe@kernel.dk>, Peter Zijlstra <peterz@infradead.org>, 
 Mel Gorman <mgorman@suse.de>, Steven Rostedt <rostedt@goodmis.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 linux-mips@vger.kernel.org, linux-acpi@vger.kernel.org, 
 linux-block@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
 "Liam R. Howlett" <liam@infradead.org>, 
 Axel Rasmussen <axelrasmussen@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>, 
 Linus Torvalds <torvalds@linux-foundation.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Mike Rapoport <rppt@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, 
 Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Yury Norov <yury.norov@gmail.com>
In-Reply-To: <20261127230128.111933-8-ynorov@nvidia.com>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <20261127230128.111933-8-ynorov@nvidia.com>
Date: Mon, 07 Dec 2026 13:15:10 -0500
Message-Id: <179666731037.2841792.15795392216532420375.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-27 18:01 -0500, Yury Norov wrote:
> In preparation for switching nodemask API to runtime nr_node_ids,
> update the boundary checking condition.
> 
> Signed-off-by: Yury Norov <ynorov@nvidia.com>
> ---
>  drivers/acpi/numa/srat.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/acpi/numa/srat.c b/drivers/acpi/numa/srat.c
> index f5616830f5a9..d7acb2e973a3 100644
> --- a/drivers/acpi/numa/srat.c
> +++ b/drivers/acpi/numa/srat.c
> @@ -74,7 +74,7 @@ int acpi_map_pxm_to_node(int pxm)
>  
>  	if (node == NUMA_NO_NODE) {
>  		node = first_unset_node(nodes_found_map);
> -		if (node >= MAX_NUMNODES)
> +		if (node >= nr_node_ids)
>  			return NUMA_NO_NODE;
>  		__acpi_map_pxm_to_node(pxm, node);
>  		node_set(node, nodes_found_map);

This code is used during __init to actually fill the nr_node_ids map,
which makes this confusing if you don't know nr_node_ids=MAX_NUMNODES
during __init.

That would have been helpful in the changelog.

I doubt we'll ever allow adding a new PXM at runtime, so this is fine,
but please update the changelog to reflect this nuance.

This is another example of "subtle changes" that aren't laid out in the
changelogs. I agree with Lorenzo that these changelogs are incomplete.

-- 
~Gregory

