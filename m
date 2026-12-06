Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796596436;
	b=L2/P8pvbcqj/kOIkGQwc8W4AZdfNwqsoEtgVsdYLKBQhHTSqpjmHSoFJTvgfMb9HsatC
	 s5TAl2AJzQyGBrw/4G2S7ypA2s9xED2HNNoAU1996vODXCUi3src0XFJdN7Nen0c5j9HE
	 SvaI+SI9XsftWtTph6MWkITvAzbAHtZsPXDxTs8AmzPTEs+MH/jyDRXrxoXHpBnD/p57j
	 dsOphXE5730cN6aiKkVXm9R4OYZb8FxTrWF1OkFeh95Rne0Wg/LDeUKg3gqTQr+ldzQ1R
	 Wkiyfy9RTcf4i+/MmH/Br2TNQprgvHKWm6m3d7ek2Xta5XSOlm9M4O3TrzXCpjrJAYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796596436;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=BA/vbGtD5ap4muy3JzD8LasAnC92En7I5TeMOLswM4U=;
	b=BneM8emQ6+Kpu0mqNKcxgubDcOGu0LVqbwRD0iqB0t4HAQAAGRFUeCKZRkUc7bqehSTT
	 8Ns1Pp1q9tV+4ReqEhnqVDT0cjSOR8PXTEWrMHz+V5KOQ0tIRo+8TfdFaQAym7aGZCKA9
	 kUv3PEs7NS8odVuDwl7fwXmRqZKJ8iszA6vUll0NQM7+NZ7uw+eEbs6njhrm7bqkf0psW
	 qIwixiQRaIzn0qhKAvY220W9TphaxkRWBPG858WYkPBQNeA7upczg+3W4g+4bio8zumBK
	 DjuY65/TPXasDkMZV2EyWW3nUZ3YPOUJoOOY4u0fdGGa+BaQoAARzdE3FVnMWnjUiGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=U8lThDVm;
	arc=none smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEBB4606A33B
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 22:33:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEBB4606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=U8lThDVm
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b4d543b6b6so14571987b3.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 14:33:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796596435; x=1797201235; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BA/vbGtD5ap4muy3JzD8LasAnC92En7I5TeMOLswM4U=;
        b=U8lThDVmfbo5AFRptjgB3d5cKRqXPis+de3UCvTpxTMlizG/nQp75zxjEdqi6tsLU0
         Gu0MpdZQ4pt1BZYOdOQBqkvXh3Jg6hTdlIcx9OSJHG+GBTnKExzvuCbKWOK0+Blpb7JN
         9ss0HNJesqvdSokVYZnzb3y+dQ0eAtOBfUtcE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796596435; x=1797201235;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BA/vbGtD5ap4muy3JzD8LasAnC92En7I5TeMOLswM4U=;
        b=GwBAq0b6NZAt0RSwuT5GUWZ/8Vlz8kB4wRGk9W1s16y3K0qi6I+QftpAsChuLtcx4Z
         IDFOzDznKBInrky/YcDJkeQV6Oc/iuu2LeUwd5HaGcZ0XsU/ap0Yo7kL+FoJgGMUvxJ8
         Yb5rUUBMRYkdRXQogX+XY3wzR6sN/CwRVJ+TPng71Du3QghG5lKwY37LXuk/QYsd/EBZ
         HRwKtFQS7HQ4JXbY3o4opI5NVqdK9xpjCX9iuoUmnuwieytvVO/qlzy6h+V379ftLHX6
         neFhI+2KMaES8+zEClbxssmoFcZaSD/0eYQQlwJDMG87p28x2By31FmBBa9IfcVLtyHF
         3BVQ==
X-Forwarded-Encrypted: i=1; AL+hErHhdxOuEIp45NpY/XWFmsbsxWY2tQtlI6TH1wYr/leLg028VHbS3TY2KvuD1CJ5IBoyYkRRmFWwDB/34hk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHJ812uGOc2ymY7ZQu895W09rBP8feZsHMcT35T9pen9eBoNDC
	HrGtMl+ctXNuudM7sF9dwtVMQeE8lhAsj1oaxIOTwXLQ4wggChj8HttwAoePqz/34MU=
X-Gm-Gg: AZFdTZezLYEmhGm8ksk1peAPC5JbXOcoq6diP4u8uFiwuSrAMCCfj3Gr7T/cpB8kKxX
	CXs8ExxM0pj/v41v8VfxrpGBI+NCAsufJ6nwIf+K5hfhrDrEyhFfN83rBv45W2mD3iH7jVbBs3v
	v0NEFepZ+G9tZm/syZY3UwoePKn11HYnTZVOyymbMNnMSuCgKjhKkDmUBPqI5dpoZKb7QKExz1B
	H/Iq22Y9JaANZUAHROqMOEfi4ytFyIR4dPgsROtbm7G7p7xMVORGw54XcP3jRQv8xHzw9qXkqtg
	TAqNujwZM+XwVxdd3FomLhRf3Wi/ccCnmY5KcZOiypFOqZWYfyx2zdeN2wKy77Vk5/Kj4e57QP5
	LbMYei6fbcZ4QgRB0hwMVvxlCA408vLh4V2zM0RzMT2mEFxcM75SYegH1H/ydnhLC1jOaDset4f
	oq9t614Z0Z7HAu2UmujxzV/QpebDuzhnc94f8EhwImqqaxkdoErB4kBT2EgQYeKgcddJ89DRD1v
	WSClaKrqHBrK1m0bBcoMIs/0ItqcoZO5pzAymHGN3p1Oo6f8+G0rL5ZPDXEAyoFPmpkRu6McSuE
	/Afm8uc8Ye8s2IisBbxykRaRg7fy5Rv1p+3kV2R4RjcnVjxBqrJLAFiOOfTjU2ERACEb7GfNcmC
	pwA8gbY1bthqOmf0GsNVH8CH3WFlhBwBYgD+YTS0rEvcj3yArrEyhu9/GAx3Hes1AiHOG2tC6mj
	+v1SeYIuhJsmIMHd5qTyCyViyud9YCWRq1sGRlmKggx0HdRaJ3lEldI6rBgxWXFGNoeo7zYq7JU
	uiVYKPVYWo/tfgTiW3ZaAM=
X-Received: by 2002:a05:690c:3391:b0:8b3:8d8:e997 with SMTP id 00721157ae682-8b660d7ad20mr36366847b3.81.1796596434911;
        Sun, 06 Dec 2026 14:33:54 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b66042fb79sm37595697b3.4.2026.12.06.14.33.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 14:33:53 -0800 (PST)
Date: Sun, 06 Dec 2026 14:33:51 -0800
From: Chris Down <chris@chrisdown.name>
To: Johannes Weiner <hannes@cmpxchg.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Chris Mason <mason@kernel.org>,
	David Hildenbrand <david@kernel.org>, Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>, linux-mm@kvack.org,
	cgroups@vger.kernel.org, linux-kernel@vger.kernel.org,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Dave Chinner <david@fromorbit.com>, Harry Yoo <harry@kernel.org>,
	Hugh Dickins <hughd@google.com>, Kairui Song <kasong@tencent.com>,
	Matthew Wilcox <willy@infradead.org>, Muchun Song <muchun.song@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>, Qinyun Tan <qinyuntan@linux.alibaba.com>,
	Vlastimil Babka <vbabka@kernel.org>, Zi Yan <ziy@nvidia.com>
Subject: Re: [PATCH 2/2] mm: list_lru: charge per-memcg lists and XArray nodes
In-Reply-To: <20261204173929.2355221-2-hannes@cmpxchg.org>
References: <20261204173929.2355221-1-hannes@cmpxchg.org>
	<20261204173929.2355221-2-hannes@cmpxchg.org>
Message-ID: <axXiz0f-iq6HvQXU@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

I've also tested this and it works nicely, so:

Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>

Thanks!

Chris
