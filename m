Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126570;
	b=jMrLh7IL16CipWDsmAzQa8C/Bq8euryxOSpQwl8fxENhgMc3qdHug8V2WFC7yf8wDj8r
	 MI215bWf67yTaCSyF8Yu/9aCxizNJTQlWfOwkthxqPUYCXWyPBkIy2nowdBFL+9e3hi00
	 dy3McIaHYU5SW/PoAYdvN7tD9BLFBRZuHu8SwPGvkZFE4O08ifhYjbqWrpLcy6qxniSX1
	 u24Vuk0sBsmh2z57CkwZ8Smif/+hV99zKtYuWZbJOxWq+ZGrtsITM4YCn4bark6I1R2y5
	 RTI2MGGeYnItDomto3nMHjP0XlY9j2t3DCBa+OAmHw57h5L6wGnYFopuc1n99BTk3KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126570;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=PFLXXNGAhlMn2SkemVFES+9JO6OwNT/1b+ah0hEaj4w=;
	b=D6cna/R+p6N7UQOf8uP6lwmFX10ppdDUxX0FXbC5jN9PMKpjtb3diK9XRQu7+Y8uL5y8
	 69JGPDEnZpAic0FemQm1knF33AZ+V6nzCJWvnyTDj2J5Gn6s2wlIkuLPHXUzqVMm20EQT
	 5jbP2BryWSRBms9z791xqY0vaQXorSmvpGdl5TZLxB15S23RMRUqFyWsv4TystjvwSAn3
	 uCw+z1wuEH4bK2HAqjMHOxK2c8VhZ60b5v4U2WxYOADWXWPhvqQHLVQjd4zW/jWh/SvIs
	 zg4L6wAr0j6vbx3dBUxxnXeCfknMHIhKFwubv/vEF5h9/5FNUSYmnNKOxXx2vXWJIHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EtTLn1fs;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94721606A329
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 12:02:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94721606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EtTLn1fs
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-491971ac844so10153580f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 04:02:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796126568; x=1796731368; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PFLXXNGAhlMn2SkemVFES+9JO6OwNT/1b+ah0hEaj4w=;
        b=EtTLn1fsB4TodKzU9wnVd0cgnacPhGlnTkkrn3Waw21q6zoYpJM+OKyCZYkEs5I/OA
         kbxkI3HbbeGGDKQeh/jDKy1gjOC0PMUpj/vp+B9f621mtbZpbGIng8eV9EEi2rF0CCs8
         bYdyOQqCCTsMocb65vmkc36cmyEtVw9FYBTaL05KgLg2nb5yHyo3AqQt53xQAIVP72f8
         4EzWrKcQ9MiQ/0jdNMXJATr4N/Est9o/X0XEe5gYzDylp1RudOmCc0MtkRxbNoHgtDq9
         PsLCPprNIptq5efjqNZWIjxmyL1WS9uuwR7s6OEmh1J/BfnIHmJWcLklA0bwb0Kt/jlr
         HRaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796126568; x=1796731368;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PFLXXNGAhlMn2SkemVFES+9JO6OwNT/1b+ah0hEaj4w=;
        b=gXdyEbScgqlDgLWIkytvQaiAZ5/tAUSpyto2HqQyLm5xteS7lqlqDRFpMwzf9vBsCk
         IEsVsoodZkC4Do5MbOxf6KhbjaiCOB9tbhumD4hqVIDytzH67haXwAIVjF7naag8zvGd
         BJtXKOIxfE6TfWT8hl2E5As6kU6isRYAntXAGmqoFqjFvkVXNuJ6YUV3FBxqKn/kJ/9v
         farDEZ1h7stBqws2tnxinpgD+pxzHrycvbNVXLrtcVAG97PmHC8dyiK18qKWB5uMReAZ
         bHsPrXZpLk4LkR/kjWR+wr1KIeepszOAzh/SeYkL/5vySYgjofC7QUIYdUf370JXSjdD
         pubA==
X-Forwarded-Encrypted: i=1; AL+hErGw2Ll98glfIStZKTObLNE1V8+exy2g3BIPjcCu6EBhG2nc1ZqU4ISIhgzkFRWLxtA9zvQox9IeAiUqbJs=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ezYFdsHcUP8+t6l7OV36ttRYFlJdzoavxWfg5sWnlWUvcOxMj
	6ELrGmerN6A5GrXOni+y9Ek9mrTu8c2rcocopTwgrGx5Hxwus01tVn5/
X-Gm-Gg: AZFdTZdHLYnDrdkWZjVNb5SZvm0xX362/0aqodHXqlRA83uIIo5bOLzuzRL7wPaYHPR
	EItu/CDS92NxpMHw2XR0yPdRELj6sxYhG6bo8UcoazllNIxO4EPBypDIji/Hx8WAorqcQMjupus
	M9vSmAffiCJZujVDaXML7PcTu4wue3DIUrYQgN3B0b3/MNI3rUxAc8Ua0/T50MCnHtbaZqvpjn6
	toEuDpguKGjCqIX96NXJ/FHt4e8MhYkmJpcTS3rb/C6YfPOdxTscXqdy/yurKr2Qpn0Q1m8QqE0
	PKwnrsowICisXIy+MxP7KWn0C+z1VMP8B/PtE5YmiU2MQTqMV5LlPnpu5SlBHivffANhiLl7WLy
	og/eyVNDeocBJGc3AovzRaUJx595RfiSp7Tvdq88A/o1FQIJVIaVF53PGvmltdfjgHnSE7TGKbI
	O2C1jNIi+EKVQQkv2gIbiYiL2LqM4j0Ip0e4QUNKx5FK2Z073cZQgO0jOB5ueAujiKYfdO8bvOf
	uy8x4FtqI5hX2AeQNUWTl8wk/KJZIWH+Ev7mmDd96xzemh6TIr6OmB0QtzyNvLj2D5M/SRAOaBk
	OreHZlIqDJQL/HUdvOo7fD9SMvqmYTA+mMkS9P2ZHHUG1NW4q6kgPwY=
X-Received: by 2002:a05:6000:26ca:b0:4a7:8406:1e6f with SMTP id ffacd0b85a97d-4abb0c5d691mr65772785f8f.17.1796126567785;
        Tue, 01 Dec 2026 04:02:47 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a68048esm74100747f8f.29.2026.12.01.04.02.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 04:02:47 -0800 (PST)
Message-ID: <499c2776-eb2f-4419-8a89-baae30224a7b@gmail.com>
Date: Tue, 1 Dec 2026 13:02:42 +0100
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
Subject: Re: [PATCH 15/32] mm/huge_memory: don't map huge PFN entries if the
 arch restricts PFNs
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
 <20261129-fixes_core_3-v1-15-f66094116801@kernel.org>
 <4db79aac-b8bd-4dcc-ab19-9008eeb8fb74@gmail.com>
 <fcaeaf27-b0b8-437b-a7e9-dcb31c37be63@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <fcaeaf27-b0b8-437b-a7e9-dcb31c37be63@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/1/26 10:54 AM, David Hildenbrand (Arm) wrote:
> On 11/29/26 21:41, Jose A. Perez de Azpillaga wrote:
>> On 11/29/26 11:06 AM, David Hildenbrand (Arm) wrote:
>>> change_huge_pmd() and change_huge_pud() temporarily invalidate huge
>>> entries, for example during mprotect(). The invalidated entry is not
>>> present, but still contains the PFN.
>>>
>>> On x86 with L1TF, we invert the PFN of a not-present entry, which for a
>>> PFN at or above l1tf_pfn_limit() points into the lower half of the
>>> physical address space, where RAM might be. That's why
>>> pfn_modify_allowed() forbids such entries for unprivileged users. But
>>> we never check it when mapping huge PFN entries.
>>>
>>> This was not a problem as long as only DAX used huge PFN mappings,
>>> where all PFNs have a memory map. But vfio-pci now maps BARs, which can
>>> be at or above the limit, with huge entries.
>>>
>>> Consequently, an unprivileged user with access to such a BAR can make us
>>> temporarily create not-present entries that point at RAM, which is what
>>> the L1TF mitigation is supposed to prevent.
>>>
>>> Let's fix it by not mapping huge PFN entries at all in
>>> vmf_insert_pfn_pmd() and vmf_insert_pfn_pud() if the architecture
>>> restricts PFN modifications, and fall back to PTEs instead. We clear
>>> PTEs instead of invalidating them when modifying them, and mprotect()
>>> already checks for PROT_NONE PTEs.
>>>
>>> This only affects old CPUs that suffer from L1TF; not worth optimizing
>>> for.
>>>
>>> This has low urgency, as it requires a CPU affected by L1TF and access
>>> to a vfio-pci device.
>>>
>>> Fixes: f9e54c3a2f5b ("vfio/pci: implement huge_fault support")
>>> Cc: stable@vger.kernel.org
>>> Reported-by: Chris Mason <mason@kernel.org>
>>> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
>>> ---
>>>  mm/huge_memory.c | 14 ++++++++++++++
>>>  1 file changed, 14 insertions(+)
>>>
>>> diff --git a/mm/huge_memory.c b/mm/huge_memory.c
>>> index 0b4834f843c73..38b16333d3987 100644
>>> --- a/mm/huge_memory.c
>>> +++ b/mm/huge_memory.c
>>> @@ -1732,6 +1732,13 @@ vm_fault_t vmf_insert_pfn_pmd(struct vm_fault *vmf, unsigned long pfn,
>>>  	if (unlikely(is_huge_zero_pfn(pfn)))
>>>  		return VM_FAULT_SIGBUS;
>>>  
>>> +	/*
>>> +	 * Disallow huge mappings if we cannot reliably temporarily invalidate
>>> +	 * them later.
>>> +	 */
>>> +	if (arch_has_pfn_modify_check())
>>> +		return VM_FAULT_FALLBACK;
>>
>> if I'm not wrong, that only checks the CPU, not the PFN, so
>> drm_gem_shmem RAM pages lose the PMD mappings too. is that okay?
> 
> I'd say, people running on these old buggy CPUs should have other problems than
> benefiting from huge PMD/PUD entries for somne odd things.
> 
> Not interested in adding more hacks to core-mm to make that work. :)
> 
> Long story short: I thing this is just fone.
> 

okay, then:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
