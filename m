Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796078364;
	b=ENjXWuvmicGqO7wkiQu0x1eClglFYi3EWpc9rd3AAM9VI6v/SCU4TxqcyphXzhPPOl/S
	 ZQAk4AAFdcvzfED7lAB5Vs4awZT9H4baRDDab31UmCxyW6JCv6zgaGS8N6qKRSfRHMGEH
	 w+q5ezjuyA49w8rjuCvIBBUvTx5PKj5aNEHH2pkb+S43G9vvsgWzUvKTiFFfMj+VYBH93
	 eMOI2iXlrFJQ8NGP1edO63hxwLs5UhqHUB6Kpy7mKsxl6JQirrlTQci2XUKMhIK4qOcd4
	 BaLyUborKVettSgT1XKWsavk4GBMv56ao24DKEcJ+PAG6VU/X4XmGDn3T/g5bb+wRhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796078364;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=ynDgQ5WT6rrdNz6vxQlu31p8kOxZ+EwMip/fj/jRMWc=;
	b=rGa9CmxIbvnEeGBKqMkU7KqF+bIIfTlJ4DcKPLcigZWMekNh7V3P4rpOZdwps3ZW2dmP
	 vFshepR8FKQ3a6ca8t0ADYa/EQzOWIf1ovnBlJm5S08Wc0qu1YS78icTDrw+jLXipEYks
	 8H7YJbId+KmyuVHCycZUWyM7UipOO3mNaMZcSq2Jm6efTWn6q/OFImsX/TPTpduP3Il8Q
	 CB5LaBEiIeRNh0VpDcDItMR7OOqxcWspI6uMMvWpVM6kThZxA1xGDxJVFWj8s9ePd3U5E
	 5qN06gpO+SiqYgGnZYTLPK6vh5SurTciucyfwYWfP1MJbJzKygQ9D3DBCWA7pVSpK9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=YoLHdAQA;
	arc=none smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09335606A329
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 22:39:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09335606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=YoLHdAQA
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-9213922de73so96473496d6.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:39:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796078363; x=1796683163; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ynDgQ5WT6rrdNz6vxQlu31p8kOxZ+EwMip/fj/jRMWc=;
        b=YoLHdAQAGxCUW8cXKrps9qBYavWh63CY7Q6Udyx1N0bbP86/AJsME078k9CTI2uOUp
         XqnZ7nO9KFyO7BkHSIUAfDGnMQyanPA3MB/A2a6JaI+T7t6hNnDmXlNlWea5v0xGLkkk
         K1/NkVArYvDPjOvE30fQZwumCyc9DV7N3Z4+eMCpioxpGJDssQKvKOLYUqrZQpvtXJg/
         XmCEex2YkXcBPf/1LwbMrraoKx0HEh/pPqfypZ4SVrSr09halswcj5B59wWkSMZcNI4T
         J77oqPMfiNLlx/jUAFPkpvnk0d3aN7Os3QciMuv7XX9QdKVUrg7U/y6wvw5GdHROd9K3
         FXEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796078363; x=1796683163;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ynDgQ5WT6rrdNz6vxQlu31p8kOxZ+EwMip/fj/jRMWc=;
        b=sh8fqOFjde8VzZLv1ahEMwHOp9J/djXRXUc+wwz18T7dGrQS3LgIdCkRDzRuiqrkcy
         ve3d0tapJzdR7wca8RGTFBLkd0ZpWYsnxbn7Imh2T9wo7MAEQUU0ZvvbSu3ALIdTpoFB
         OYdzWf9bU81M5v0ToluDjzmgJ3Iuyn4Wp4b089EEnUN4G8A5Tyz44UUyVLlgfAigf1S5
         MR12c2UTD5KV7JoAsWXHFrJfimG7JseKcyD+Jx1iaTMuomO0vpZrCfdA+G40+BavUMN6
         cgedShyUvOxcg0tmFHjvrZYq2lfpJGBUb+yK9ZGRnErT2Fqu7zwSvimLx365wMXs5FDb
         JJ4g==
X-Forwarded-Encrypted: i=1; AL+hErGbCzUtK1g65Cyb3b1eLPx8F3pBfFL00z97pqW5HIPPGuddHRFVSdKq95UNa5c7wPxukGHewH+ziyqCUK4=@vger.kernel.org
X-Gm-Message-State: APuU4Z880bBacTro7mlwmLPHo1T8daT5JviybkMW74NtxKGTiRoKvlCu
	JiEpI5Fe0+k3ZMWupdRXf55iUhl0FcgqyYodevohrtV3GTzw218zLcLCY3EmaaiwNCg=
X-Gm-Gg: AZFdTZcV8gNRP56ZXqfKb8cnnpCg4bvugNRr+Jq3yW1R33wN0URQ0qWK53q++5X7C0N
	ED6uLDFAU9bGyQBIk8Ds4xN126w6oXUQk0tA/aK+tvkYP0Bc00VC1r2OTA6rUjg5B1RaEb2OHPr
	e6l5Q4AtuJstAWvK5ji7dR6Uiak7VZPR1I1QoDtDFIrdTOaeOeKpcSOG2XMvB+06NvvIvhFCQNP
	kgu3yh3DGnmcFF5dhhX6+iVNiW/naXZdKu050nBVNGgPnM3Fs0P5/fng69SWqZaVgiJFBaABLSW
	dbUOK3Xm+Prd8OEMgzDJyAewU85RyFAZmdB9Go2S9O9HafOKD6RDlEpnYQoKdT1v1sJnLzv4dps
	iPmdP5yk43jUVY5EDBRRHWIKSwRsz9okWy63M5AxpzKTpW9GZnSf4PnOJl+/ARDkzmdMRmVwnMn
	VOKfIGug3VBBwhsIwS1/J7/Gyyt1kzXn6M2tKUxyJ12+4pmhw5Ng0Z3jEfWPtn5BmwdY3ynSqB/
	J1DzWppwOsFJ/fvs/IdAvPSB+Qm9CLgXyjljOtoZqs5O9uCKwzCgYjMrvBlXyMy6rLfUlu7ROMX
	1w8bQGrlPjGIkmV7Zl0Ap/TpmuO21+GgvNsUTK1CGuKCcoylNwKrwlk7JaYPFYSUC/+cL9MAS27
	fzBtz9zQX+LbwYEpBkYxytsne0R0H
X-Received: by 2002:a05:6214:8616:b0:91c:7a04:e7d with SMTP id 6a1803df08f44-9213498ae90mr668582796d6.4.1796078362782;
        Mon, 30 Nov 2026 14:39:22 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349d14d1sm308309456d6.18.2026.11.30.14.39.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 14:39:22 -0800 (PST)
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
Subject: Re: [PATCH 04/32] mm/shmem: fix commit limit bypass with very
 large shmem sizes
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Hugh Dickins <hughd@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>, 
 Kiryl Shutsemau <kas@kernel.org>, Manfred Spraul <manfred@colorfullife.com>, 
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
 Kefeng Wang <wangkefeng.wang@huawei.com>, 
 Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, 
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>, 
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>, 
 James Bottomley <James.Bottomley@HansenPartnership.com>, 
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>, 
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, 
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>, 
 Christoph Lameter <cl@gentwo.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, 
 stable@vger.kernel.org, Chris Mason <mason@kernel.org>
In-Reply-To: <20261129-fixes_core_3-v1-4-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-4-f66094116801@kernel.org>
Date: Mon, 30 Nov 2026 17:39:20 -0500
Message-Id: <179607836008.412063.11366741692063526398.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> VM_ACCT() uses PAGE_ALIGN() on a loff_t, a signed type, which overflows
> for sizes in the last page up to LLONG_MAX (MAX_LFS_FILESIZE on 64-bit).
> 
> With the default shmmax and shmall, userspace can trigger this through
> shmget(IPC_PRIVATE, LLONG_MAX, IPC_CREAT).
> 
> Consequently, the resulting negative count makes __vm_enough_memory()
> succeed and lowers vm_committed_as such that it will go negative. This
> effectively disables the commit limit with vm.overcommit_memory = 2 for
> as long as the shmem file exists.
> 
> Let's fix it by avoiding PAGE_ALIGN() and just using DIV_ROUND_UP_POW2(),
> which cannot overflow. We now reject such problematic sizes with ENOMEM,
> like any other size above the limit.
> 
> On 32-bit, VM_ACCT() can still return numbers that don't fit into
> the long that __vm_enough_memory() consumes. However, only ftruncate()
> to 8 TiB or more, through an fd obtained via /proc/$PID/map_files for a
> shared anonymous mapping, can trigger that, which requires CAP_SYS_ADMIN
> or CAP_CHECKPOINT_RESTORE. So we'll leave that alone for now.
> 
> This has low urgency, as it only affects systems with
> vm.overcommit_memory = 2.
> 
> Fixes: 09cbfeaf1a5a ("mm, fs: get rid of PAGE_CACHE_* and page_cache_{get,release} macros")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

reproduced with overcommit_memory=2 and some crafted shmget()'s

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

