Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795985911;
	b=ribp5PwCHnoe47JvINXXmZIGw9P/gGfVmw+cx4dpd83PfADk3+YCkevHH6gjoq7J0ZsN
	 4IGJ10StiklaerBhr8e93LW90AbDVDBXLIT+qYvn/VH92O3YG9FuZaXXMvAyBWiyPFPgm
	 E9+gO4VL/RQ3u8eULy/+QX7Ehbna6tmtzCyInrajzveDEhi/HrsCjITFLosPHJKq4KWTT
	 lDE1Basb0RZvBTkYRJtc3r3cS5QFCRyedSflPYrSnbNR5lD9e+1n6NFBML/+kuZNWWmU5
	 VEnclHcqXtWfMDivAwF82Kv/o+I0YhTL2lkLOecymkQqvn3siZHikPALyJUsLeX9HSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795985911;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=EtOP1vdwfxryVb/tJEfCPKft4mqde4nAMMOSFL6/wvw=;
	b=tELNHI+jwulyxHX0UFgvECKSnlJ+/wFz6Zd20hZqs3JrG/65HW/uEYx/x4koSRlI7YHL
	 nEn567EWDDT/B+p+eKbd8Z1eZVBYOAgshg/eEC55x6sDZqY+J5HKUUHYfmZx+3Jw+L7Nu
	 gdOh0gV5QCURYpNKQCg+2y2ysYvnQOlNI7lndLsgZxeLhwzyXRRLty5ztTVHeYK12nKpW
	 Q1DYKxjCnV21paQJ6eufWsT0c+3NSqpRamvr0uvxRxQv/SpiniC/okYkkoDRyVA5KvmKp
	 BwtnTkF+UvjvzD7OWHUzd3uILpuSlNWjpMOp85LgHGo6xN6CtF3ZHaD2oEb8BfY5CDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mmJ+4CZF;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C576606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 20:58:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C576606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mmJ+4CZF
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-48e47347279so5931656f8f.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 12:58:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795985910; x=1796590710; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EtOP1vdwfxryVb/tJEfCPKft4mqde4nAMMOSFL6/wvw=;
        b=mmJ+4CZF1p28FSjbt6fClUvWUjjPMLgt9HmLl6sHfpnrdx13GYHJ0Nx8d/dGUFMZ3m
         TzZJH6V/5oIAnnwXh0RI0/RUEv3KqokdZJuyHfoPAaQsGtAfaW8zCQQUuri9fcVG4hDF
         La1GfkTCJM9srP6Vb2thmjNwi8Oh0PdpCHXHJL907y3l6nquLdFkZYCORVyXxIBXVd0B
         k6Ej+7qmd3zuesI/fcxU/EEeSkRNxm4/nE3yyxhuq8Zxv++breQZ+Nf9gMYuaenk6TDV
         9X6Wu65RyXENrKpHqmx6ytmuO4MprJnrtXYRGrlA0jkHUjEFrp3iwR4ceY9ikrubI+0C
         9CGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795985910; x=1796590710;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EtOP1vdwfxryVb/tJEfCPKft4mqde4nAMMOSFL6/wvw=;
        b=xD2YzO4bbXtVs00m5De7NmKRrsot8tHMhvjeajN7dcigl8pmhU3b0AccqjPCCagdyf
         SN0XLdgnPETO8CBtoZoRwIaHH4it7wqxzfUSB2y6m2h5k0KQXTcDEbjeuYM6UrSkQMZH
         JsHuTumi47/RzbBInFcb5lJWnYZlmZ8C7Zm+GtHnykVUOYaNqKW6o5MmrnA6jv0FTJrP
         E8vKvMiuSxASVm/At5iYhhtkZzD2h5x/mG8aBw0AOE4ArXysjaHoHwh2k89pkK/ImTVb
         p+U0NEafr8vgMOncqYpqrRRrAoWEcRA0RCu25WCrr5Ex8RTjCyHJLAzsqmCmk5bRLWiz
         /OGw==
X-Forwarded-Encrypted: i=1; AL+hErEwh41YhPMgPuSb9DKcPnTU2ZWofxhXTM2ftn2oSsuH7jkosOxG8kqmXnZU1cPEHKXH6CRZ6rE9lQW1UQQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9LpKaCZkMN+r0hQ/sxxrxPbpQoA9aRt0IjaM6svoA3u8QnMKEg
	NtRWaWL2hN/iMs2sGpb9M+c/vYA9tZcTKU4XWECl9ftYxDuzlmNYh3PX
X-Gm-Gg: AZFdTZeilIBGke39rU1aBuSK8QRl8YTBkQTB1+7ffc0K8YOq163vhv6V2J/ZdXsF71y
	PSKFJHYmJ6R+FxBn4qRZknKweq/rNC+Mhl5Kax9R6pdzXaLMUWCLOSgxJC5Ad3H8fn6MLtn+UOG
	CTOE7HIXAJYc2AZePOKcu5htNCzK/aPOQDidlexb0XWDGepCrsReow1lwEmE8bR2UZI1da4PVu+
	0uQpyoKrCRNpQyHiFNEqzDoLrSt2QdH0wK95gYXMC7cVIaUYWcoJOfGQ1aX89cCB/UuCZFehFHo
	QN45hQkq+joeoObWnHWOtxTLTgggZyhiPRrrKfPyWIFgI6599NYjyqBOa7V/cyXfEEDvNopNJZe
	AAhMUlrhhBm3H1kif7z++5o55+q0L981FQcjEHORUKtuyVFsxUWN3VxhQT7OP7xOlxhbrIVhl6n
	4QDTYxiHX1z3PaY4usvF3tmf973YgCEZlF7ynikIRrJC6NKjMXp2d/mIiByRjUMPGs8HCaM3CIA
	qk+pq8Tyg/3fExnU7U5ZAZSHvDHLpRxYzkp6Hh0GaiqBoSQrbI3SdY2eu/LbYnL7kwikfIJU4fo
	/k/aNK/96OcFLgzAjQ2KW3uz
X-Received: by 2002:a5d:5f52:0:b0:4b7:adf9:409f with SMTP id ffacd0b85a97d-4b9384f26cemr29868229f8f.49.1795985909477;
        Sun, 29 Nov 2026 12:58:29 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6bb989e3sm61751180f8f.52.2026.11.29.12.58.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 12:58:28 -0800 (PST)
Message-ID: <3593414a-266e-452d-9725-f7699f6976e3@gmail.com>
Date: Sun, 29 Nov 2026 21:58:25 +0100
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
Subject: Re: [PATCH 18/32] mm: consistently check MMF_UNSTABLE when populating
 in CoW mappings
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
 Chris Mason <mason@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-18-f66094116801@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261129-fixes_core_3-v1-18-f66094116801@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/29/26 11:06 AM, David Hildenbrand (Arm) wrote:
> The OOM reaper and process_mrelease() zap private mappings of a target
> MM, including CoW'ed anonymous folios. Re-populating these page table
> entries is bad: it will look like a memory corruption to anybody still
> accessing the MM. For example, a read fault could map a pagecache folio
> where the process previously mapped a CoW'ed anon folio.
> 
> We must consistently disallow populating page table entries in CoW
> mappings if MMF_UNSTABLE is set, and we must check under the page table
> lock.
> 
> We are still missing checks when populating empty page table entries
> in CoW mappings in:
> - filemap_map_pages() (fault-around)
> - do_set_pmd() (fault-around, MADV_COLLAPSE)
> - the vmf_insert_*() helpers (fs DAX, drivers)
> - UFFDIO_COPY, UFFDIO_ZEROPAGE, UFFDIO_CONTINUE and UFFDIO_MOVE
> 
> Let's fix it by adding these checks. To avoid duplicating code, add
> vma_may_populate_pgtable() and document it properly. Also extend the
> documentation of check_stable_address_space().
> 
> Also fix the check in finish_fault(), which must really happen under the
> page table lock to handle races with the OOM reaping correctly.
> 
> After reaping, populating page table entries in CoW mappings now
> consistently fails (e.g., with SIGBUS or -EFAULT).
> 
> At some point we should probably consistently just use
> vma_may_populate_pgtable() when populating; also, we can think about
> checking for the existence of an anon_vma instead of checking for CoW
> mappings. We should also make __oom_reap_task_mm() check for
> vma_is_cow_mapping() instead.
> 
> This has low urgency, as the target MM is about to go away anyway. No
> need to CC stable.
> 
> Fixes: aac453635549 ("mm, oom: introduce oom reaper")
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
