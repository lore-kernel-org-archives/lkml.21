Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795981629;
	b=YK4QuV/L/9q4muxbyvfGtx721irliCwLWcfsSBqIGmRvgO2GCPSJwwbq1A7B+gxw+yWo
	 SIysU5QckvLOiXwLkV8OkSZUr10ukCK+oaqhVZfTy2LgQJNyTa0UYF4zJsK+J6N7jn/Er
	 a9bE147VN4TzK2H78gF9Qkak2ntiVhEtWUAGUXLzTfYIjzHzb5GszpB769xXtfjmyvsAf
	 sGTW5I+zXoe/EcaOSIBbe792sU8Nb9Ly5FgbeG8Qvzrf6OFSpVGwDE6mWk/dZM55km1CG
	 iX8oVg/Y3f1zie2SH4A/nny8GMX4J21BZgRB/D5jipb3QBSnclC1JRdJyG+2Fk+oY1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795981629;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=aHsnc2BjhZGn+bM57eTJQD/5QDT5VlnlJgB6tACww90=;
	b=rZjsEUxv5Bq+YUPAPKpZO5Qc19O/hjXYuWHoZpbIr6SzEnjTHx5AV9NLThGUNtjMhwt+
	 vqET6V9LUPzF2/K1zlS+SrY1uWZIwezWm8RN5QdBODH/tQ/CLsKLKAK4I09xHl0nGeN/1
	 jQwFHHbfZKb4/rzy5hB5OhsklJ8FRqD+eOCUaBNBn8x8tWzRo9jfCJ9StVZpAPshdjYwD
	 KNjbWRAfrx5oZ7WfUxC/sYaOAIahdBLqs4hBcmrRn4PqLRFfhqoxoQIqWtlG1MNQnWWJc
	 /0b2L9fgaQswu8nD+9jdvS/YgIlOxwDV4Iatw6zJ7T/9Ch0jDFAEqOYfTdEnYdYE1UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NCEAj1Iq;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6F7C606A327
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 19:47:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6F7C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NCEAj1Iq
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so67022515e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 11:47:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795981626; x=1796586426; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aHsnc2BjhZGn+bM57eTJQD/5QDT5VlnlJgB6tACww90=;
        b=NCEAj1IqzcJEcDnLAzBTXjfuYI149+2o3MnfNcNwYnIlfjp9F63R3F9okw3AKlFKXN
         ukxAxyo9tqESZHKCGok5pU5U0+2PqhkrTuYwLe7wxLmt+BR+8dL0w+63crRVm9gL/TTW
         vt01JW+HrVXgUPACszhdBOgNCIhqBiJua3wpgodSSDZGuuUONlEdZwFZqIWaeQoaWRXY
         50cRjyQSwGymLLdKBNHREkE13toASJii2SgBaJwuCdYHyBEkVRhW9VgK22pSowHbZzpB
         EZ2t6i8ZRwjZ9uMq95LYRzsJnQWt8UKWOvQlgCCzNql3DE6rkRSd/eoW1+D0RZgZU31C
         nuJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795981626; x=1796586426;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aHsnc2BjhZGn+bM57eTJQD/5QDT5VlnlJgB6tACww90=;
        b=YEioIcH8tS3+Yxpglc56SLfo//0lxgv1EO12sdyjmLTYGIzQIiziUVkJ1bUCIO0svO
         PdBoL2ovJQUiteKwI4DR0507xPXAm9sLNIW88D4aPjS9Qy7omPosoG7x5lHZJGWlatOz
         +7kEtZIf45QMWfQtGBTLOUrTtKE1qmyvtATSFa+iBr3VU+e1ibk4ENqwjQeS53c2VQ0z
         NAAwa1aAlpn6WOv0gVbXtDaNuFSTxMKqZ8jfkBOpBbGs+kVYnDgisKggX8MFBnpyTpid
         JQe84QGqMrsDqxFF/c8RzzS6hn7Gz9w8wC1l6PatV9UFhqvYgjj+/8tuyj5taGrHRW2K
         2Jmw==
X-Forwarded-Encrypted: i=1; AL+hErGYbbFaYt+0+96q5xPbvVFva1iamB36lcgqeNkRqjwz7wMRgZCSSSNvh6Vl03c/dzGrfvUUNH2QnWEehXI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ws2km4MjPYwLE/Zivz3m2uCynHtjpdYyfUke9uJLr+oHboeXJ
	ha2ouCieEkmWFaLi3A/GE0gNCAMWeTdMJDTdLps70vT88Z6tZbhh6Eyz
X-Gm-Gg: AZFdTZdphm8syWLwUmHEg4IK7WQCEgS6hQ0cxIEGVHqhrfpbOx5Ft/g23HZaKltpib6
	9RvkZxJ82ItgLEpSWXIY0r8hcPQkdbDQaDifRsfIDynkgUSw1AZSl+JizMOv6f83ONO0i0ethMj
	9fdqakEJWY0FLyb2Mn/+QNYBbNcF0zPT6HOE5bExK/47Hb7wTe9hS05s91yaATYKjCuYRZHGleM
	Zm8X4xye3MZrB8QaHkCAMrmQJ+cAVUW2LCuoCirtGwkaNL83Gt7SH4ai9autA/C0Qida0FyoDen
	M1wKW8OvNgpCwjQN/zyfH8knEeyWU5s976g2Pti3sxoZf2rQzvofNOLvH627aIw6QUBiao6pDqq
	Xu3IDEr4tvMWDPfdSybaE6qqVeS4ysBSzhNFbphONkCO0w9y0HektK7AWBmVbRlUrQPT3BB0kEz
	ByQhobi4P5OMevq/Ar3VPPUJcYzyfZVmByKotPIzFZcoisokvKw8MRE2jxBCpIcz0pOwu+/EzUU
	WRxYmdbYpFUdfTu2sieVis0nelR1igfgZrRsaesaisD9anYPpBAgThvRXV9q1hVEhbj3mB0bJ7b
	KaFbkEF00XLKyMJ9+IhCJwK3
X-Received: by 2002:a05:600c:34d0:b0:4bb:6a5a:7839 with SMTP id 5b1f17b1804b1-4bb889428eamr632363045e9.34.1795981626001;
        Sun, 29 Nov 2026 11:47:06 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853b216esm938688665e9.12.2026.11.29.11.47.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 11:47:05 -0800 (PST)
Message-ID: <5172b365-1e9f-45ee-a091-c5692c80b940@gmail.com>
Date: Sun, 29 Nov 2026 20:47:01 +0100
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
Subject: Re: [PATCH 03/32] mm/shmem: reject userfaultfd fills during hole
 punch
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Hugh Dickins <hughd@google.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Andrew Morton <akpm@linux-foundation.org>,
 Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>,
 Michal Hocko <mhocko@suse.com>, Kiryl Shutsemau <kas@kernel.org>,
 Manfred Spraul <manfred@colorfullife.com>,
 Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>,
 Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>,
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>,
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>,
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
 Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>,
 Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>,
 David Stevens <stevensd@chromium.org>,
 Kefeng Wang <wangkefeng.wang@huawei.com>, Alex Williamson
 <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>,
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>,
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>,
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>,
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>,
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Dave Airlie
 <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Hagen Paul Pfeifer <hagen@jauu.net>,
 James Bottomley <James.Bottomley@HansenPartnership.com>,
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>,
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>,
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>,
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>,
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>,
 Christoph Lameter <cl@gentwo.org>, Roman Gushchin
 <roman.gushchin@linux.dev>, Sebastian Andrzej Siewior
 <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>,
 Steven Rostedt <rostedt@goodmis.org>, Alexei Starovoitov <ast@kernel.org>,
 Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>,
 Shivank Garg <shivankg@amd.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>,
 stable@vger.kernel.org, Chris Mason <mason@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-3-f66094116801@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261129-fixes_core_3-v1-3-f66094116801@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/29/26 11:06 AM, David Hildenbrand (Arm) wrote:
> While punching a shmem/tmpfs hole, regular page faults in the range wait
> for the hole punch to finish, but UFFDIO_COPY, UFFDIO_ZEROPAGE and
> UFFDIO_CONTINUE keep mapping pages into it. The hole punch must then
> repeatedly walk the file's VMAs to unmap these pages, while holding
> i_rwsem.
> 
> Consequently, punching a hole can become very slow if userfaultfd keeps
> filling the range, blocking other writers. Any user that can read the
> file can trigger that through a MAP_PRIVATE mapping and UFFDIO_CONTINUE.
> 
> Let's fix it by making UFFDIO_COPY, UFFDIO_ZEROPAGE and UFFDIO_CONTINUE
> return -EAGAIN when faults in the range are blocked, so user space can
> retry, instead of waiting in the uffd code.
> 

the -EAGAIN approach looks good to me.

[snip]

> +/* Disallow placing folios while hole-punch or a pin scan is in progress. */
> +static bool __shmem_faults_blocked(struct inode *inode, pgoff_t pgoff)

to me this reads weird. I would drop the pin scan part, since only the
hole punch sets ->waitq.

otherwise LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
