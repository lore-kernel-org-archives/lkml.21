Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796870221;
	b=aJYtKLvAdIMVJUXch+2IBupDk0pEZfIdHzhCJBhixJ3uy6KhCntTwEf6ru9VYvWqGKUX
	 vO+o8na6+VOicGqkm2NPMEihDN3PZ+9+n0jxM60NsM6eK0a1OmZtq+pp5P6CDc0YKvzDk
	 cRdwjU/FplP26zxFMKU/imW7e8OqcCqDMVYkFpZTek+JY4dMYswJAK8AIHkhp8n0t2hpo
	 qPV+Btw2KQcTBH9ZoOZzo/Gc7G5tvOD6MwQLFoRunq6y6eoWUmRaWEkMnW7v+ygXEnJXt
	 qHWsGK2L734yQTBrXJB/RmjcK8mVxjccZVceAFaIxyVBgR3MtbugPO22zcMiSUI+e5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796870221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=tEzMgrRd3lIxqGd+AlC0P6xbCwydBeUqFUuuybDcViA=;
	b=HwObZhOKN4nxuN/QcwasFJ7sjEl5uXWADvh6OZNTub2pnk9/emYXctZU0mxpQv0gcAg9
	 5N1mkrhhffwplWyZJt1e2QaZzcdFaxd89gR9qeJzz5jI/zOozjD4DXhg9syfZHKuWK9ug
	 M7kqJEFxHDD5J5+lZZbF3PvR5nqedy8F+uZzJD5XZXd8LoOPLivMJP5YTQz7q7iYQKS7A
	 WxvGdPO4R/WxZTV2uHf/oh0rQkYWrb+yGfYri1+X8R4kf2cJNIP6V7i2nE0KIN7oIAvLr
	 R0OvU7TB2AzfcLyTo7yKDLOytwT6+BeYZJVHKGlbs2hT369lXUKj45lrFKJspLKqUOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=WCApAAI0;
	arc=none smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BE0E606A323
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:36:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BE0E606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=WCApAAI0
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b6fc6923f7so22024637b3.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 18:36:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796870215; x=1797475015; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tEzMgrRd3lIxqGd+AlC0P6xbCwydBeUqFUuuybDcViA=;
        b=WCApAAI0tM1k6r88J5YDo7QvpguJyp2Eirls9qi9h4+NA1zOIHL65COwvVU9NIibNL
         Ufb7okqeCWK3m79I904CtvDSc7LN5nB8m6jB+b0sR1qjIheCipOXgH7dvMq6xbznXpU4
         VHbpXYAMqbjLx0btO61c68IsZ0HDwyqlqlJLU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796870215; x=1797475015;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tEzMgrRd3lIxqGd+AlC0P6xbCwydBeUqFUuuybDcViA=;
        b=Cd2sQHLXsEIJmvujAfRjpMS38ORyyOA/6cRUQqC/3BJ4pH8UDtfIeXpQsT2Gt2C27D
         gjrhf3faqIiZdiquuTIwyEMxDm3XWOzN1jFDg9aUDbeYzjpY31Kz7rfLmg+Q8JZWOgeQ
         hcVI35oS/ItkrXsSp1bP+QrMNs4utBi5No3VozJYLv4Ogiuis8jzCaEdGySpMs/o6C5l
         dGcEeA/mVOhce/GqfrqteFlJuOBzvSXTV0KUrJTVbKN5/G+yx03BVtqeyeLbiemUg38Y
         KCBEaFK2pACRX5EREcxcEYUq914ZqGKhqnn9X9Rz4Yr18vcV4cGOwqJjlBiE0yPrHwZ2
         7E0A==
X-Forwarded-Encrypted: i=1; AL+hErHZsqSp76/ge2s1mic8D97EGTqa4EKpjexS9KNQHjPilgwfV46LbKUuCT6SqTd3GqHoXCdGDlUW9Ovn6j8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+q+3ugUwVGomWuPCv9tXZS424gU5WN9A1GcH+BhHcKzeDnGLb7
	dC3cnTww4fKSKG7rl8OKEabgTT0deXo0k5mpDO2ZHclkg9bcsQNJ45bBbvzNx4Aa5lQ=
X-Gm-Gg: AZFdTZcbJLXPozvTZ9DqiVT+3HVWYumXPcyCQGqMhWYPKcgCsygmkKM8IXeib3jHUVW
	p+j72yiioOxNgM+dIn9uAaPBXcFJjh96zqofGU94mItHXJaZ9Tz17nn+tJ8ylXtZvoVAbLdXByy
	bcszog2IDkYF7VhXpKgJ/w2wCEs9yJirnpHXWKpI9XEW4S3hi4L/5RX/ayrtvxhGxq7XmldEb8+
	UBmrelU9DqrMC5txhUeOU98no3E7vw0YYZ3AC+ySyP9PFekFb/9ah1i1mxMhXSbOHUzLJXlfsoJ
	8ipTeCPjWZnIDyOLTm+nVb2E5arKN2exaPgigWfv486awTw/5X7f7tRy58ZmokWTihkJcBusA5R
	xiPk6w4Ycv+2tSSx7J8zvfZwpxCC4b+GY7i4CtY/0bvF4QckFBUnPOGB9eNK/yZ20vGA6tkg9T9
	ajaT5GbTXqFOv53cYoIeGO71GePMPJGaDdqbqzC2jaVBGYh2GJybMj5Puxf2TA4XJhSID6htAyr
	KikxlNotOdXiuLD5WfMB0fmfjk2DJN4AGcfWJz8iKRjq0pqpGiE2XpsOJC/HS3PgBx3+4Xk5xFZ
	lDck58O7eXG56SH6rf+WhyQxq2dyEq4zHdXLQQHBWlb7DOnxdIVlwyCY2pqe9MDudG4eAJKSjaS
	8/8dYtqpvHC8vm51yyR40eabyVc5e3Xi1cyTEUSco6jnkpoL0vM92N2t3KJzBU1AP7BLHMbl1CO
	5Xl7Hy5b7k15babUN3T6VPsncc06ziq+krj8q5BsioccSYUtnIEPQSCvocPgS8NQT8vqkS4HpL3
	lSsqBKXOlHu7BwkpOc=
X-Received: by 2002:a05:690c:92:b0:8b4:f787:a127 with SMTP id 00721157ae682-8b735bacbecmr22805297b3.69.1796870215534;
        Wed, 09 Dec 2026 18:36:55 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366ea58asm18644637b3.37.2026.12.09.18.36.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:36:54 -0800 (PST)
Date: Wed, 09 Dec 2026 21:36:52 -0500
From: Chris Down <chris@chrisdown.name>
To: Avi Kivity <avi@lists.scylladb.com>
Cc: linux-mm@kvack.org, kexec@lists.infradead.org,
 Alexander Graf <graf@amazon.com>, Pratyush Yadav <pratyush@kernel.org>,
 Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, David Hildenbrand <david@kernel.org>,
 Oscar Salvador <osalvador@suse.de>, linux-cxl@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
 Avi Kivity <avi@scylladb.com>
Subject: Re: [PATCH v2 2/2] kho: allow disabling KHO at runtime
In-Reply-To: <20261207-kho-runtime-disable-v2-2-6cd810c34767@scylladb.com>
References: <20261207-kho-runtime-disable-v2-0-6cd810c34767@scylladb.com>
 <20261207-kho-runtime-disable-v2-2-6cd810c34767@scylladb.com>
Message-ID: <axoQRC56lORtFIO3@chrisdown.name>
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

Hi Avi,

This doesn't apply to the liveupdate tree, since 19640f652acd ("kho: use
acronym for KHO .c files") renamed kexec_handover.c to kho_core.c there.
Could you rebase for v3?

Avi Kivity writes:
>+	for (i = 0; i < cnt; i++) {
>+		unsigned long start = PHYS_PFN(kho_bootmem[i].addr);
>+		unsigned long end = start + PHYS_PFN(kho_bootmem[i].size);
>+
>+		release_cma_pageblocks(start, end);
>+	}

13bc8f5913b1 ("kho: count bootmem in CmaTotal") in that tree adds bootmem
to totalcma_pages, so this needs to take it back out.

>+	if (is_kho_boot()) {
>+		err = -EOPNOTSUPP;
>+		goto out_unlock;
>+	}

While KHO is on, kho_fill_kimage() gives every kexec_file_load() image
the KHO FDT, and kexec-tools uses kexec_file_load() by default. So after
any kexec reboot, this always fails.

d5c7c18635fc ("kho: count bootmem in zoneinfo's cma after a KHO kexec")
already fixes the zone->cma_pages part. It looks like skipping the chunks
that intersect a CMA area would cover the rest, no?

Thanks,

Chris
