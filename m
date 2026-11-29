Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795984177;
	b=z/MUFd69y30KMZefe4S1/xRoX+0fIve5hQwivkfpDR+mTLFqeoaI8A3+52y4eeaVwbDV
	 xdCWUac3Yj2ZbGac9UJNZDZYqvi4rf0T0ENJr71Dj9ViOmdGm2BcM/URh+J3g6K5pzjQK
	 K1oAu8ggyGVnpRfs1DiMvd2HZk2atGp6DKuu0rklL13o68zVI6cEKHEsnDjRrKENB4IWi
	 0o+89ZeAtGkwazvkVrdIhG/IbSslatWjMr+jv0g+tq28vmMbWw3nqao00etmIS+lpfEHQ
	 3FPEBTtUezR3xZO38gxRIJKTVLCs+GDPlzhYeZHgItIfj0Lb7oLalCdjykdaK2y8rhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795984177;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=TNboyudNu0fBR8wqDvgFEIhig6kvxylklVzDkKClRBA=;
	b=VSVJ6zzlGu0SjcpZjrhhWXGFGHjepnkW+okeigfgonU8Nynnc++rhtqpEKs7jRvYOc7U
	 rVCzgp/mJJ+VUMrvyaAZUP4lNLScZnqEQMlhUj4l4cZv0fOaCdVBXpJob5+7jCwUR2AVc
	 qphYlptqX65HNbAEAvdmLOYoXx8ozJDf3cWI0g9KLJjVI65lkADP50XFSTSqMViepIbOc
	 60L9nmFYDmkZgKAtW1xOCSLZwaNu6w+Yc8ZK0WuOupWFbJ/jjlwawb1RfrKwwTqJaNnMs
	 s1IBs2xSV6g90Rg+M+CroRKQswpyeDtdUzY/Y1IcszRGEyBbvV3noAp0OW/9AattsKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z58pQDRb;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C757606A325
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 20:29:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C757606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z58pQDRb
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-49412eb1474so6448371f8f.3
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 12:29:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795984176; x=1796588976; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TNboyudNu0fBR8wqDvgFEIhig6kvxylklVzDkKClRBA=;
        b=Z58pQDRbARREsUCu+3K4zrj9lGqfF4smcbj8+MQTHmq/zBm+ZPM2QhsvS1jeGq/tnf
         J6FPyLlrwJtSkGT4xY4U6XhSxjTDrM2tTkZtC3LpwgPTDwzS5yB6ivyzvFOwk2FD4ijT
         WD4Q8rlw+4lgA49/xHmrI5iKedue4texHT0VowNglixMa5H6nYerH6MqcjeMV2W8tEsq
         wKWMos6+2fEHZU+6S1FfOm9yj0IJBT5I+m5ZoQUxTaMStSGXu2jRLT4UDabLKECV5Z4M
         gAPVQkDjRZBEWY/Z7cdZqa5d+MbNeFExkfI8hgdigho8WUePm9yJuaj88ZheRhUU0xIf
         yN4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795984176; x=1796588976;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TNboyudNu0fBR8wqDvgFEIhig6kvxylklVzDkKClRBA=;
        b=BztWEh1LGbVxTPNW/NrP8LRaW1k++VA0+g8giJl0LHDJFgo++O9bNDNV2GrjiSXjSJ
         AMsTLvm4Tr12DYGhYwzV7eP3rW27hKfWul998ACg9yrmP72fYZntKqwLxy1t6luRuZPr
         rVtGqh9gW8wvlPHlvVbjsXuLVPEN5r5+RdtKt5kMngByTmpPpHnoWZbIVU4u8ol4yUhl
         +NPcx3bKSmDAauBaTy1Y5/1d7W/8SfI6VkOMaBjPBXXo/EXL7dy8xWfgff+sdOc0jGzp
         lGaA+wIMvsGrojzR0bu5OuS2tc0+V9OippSzs7jzFUf6h/3sUpYmt8gPlxmFPXg+/6xB
         GV5Q==
X-Forwarded-Encrypted: i=1; AL+hErHYc2hDphbIPA+MyLVDWBjsw77e9iPs1+Jnp6fLnYqRTirzPxCarPBjsoNs/07jZggpro2Cau+oRit2ZZo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/+me3hTnfD1GaNNiHl7OylCZZ/0t6wJJM7nAuxVRbdtwqWZnMh
	GBzfg34rpM0G8HM1MbYcnBiT7vJ3vO7xUM+nH070JfG2w5UWZFpEHuGL
X-Gm-Gg: AZFdTZdgb2J2eBWAEpfzPuXEfIAcXtgKEQMUo+/Q9SrqtG+6jQSR4lAuM1aAft6C0um
	wXLgjMZLn5Za0ScARLfM5J8SS/tIsQ6bdW3P0NwWUoO1G8iMJYX7y+hqhlLUwKoP+admquvw3pa
	3f6GmZ0pLqb0oEUy+1Idn+bRREvNNJ1MP0xdYTJuJ4c/gwCc7gYl3S/20EejBxJXhln0rX7kypn
	6At4u+kyljb3YzU16mGNMIEeu8SjE/55ydP3TNBglOnK3RlaqZSCaFFOACeegk/l+UV9LNqr0dV
	mJ4tCh/3Mu58unAdmDKZx9U8lcOGd7YmS8VCRvnfAJkSHotgXfCdzFk8rsWid3Q+1mhW08Sp04W
	H3w1n4SY0afpWhlDiQkxjNnf8cvL9vce2bBJGqF5D2XM2JXAk6CRN3YS6DhyA1Yie8zq8yxZiIc
	/sxXS7s7a9eTs4nVSFtULiDLNmmRzbnHcQRgjA78V3c0LFeD2LkrMvu6NiXzLp4jwsvzYp4Cah3
	rXWOf/kJ5iW5dV2lZxNXThByNkDZCtiWJzbZkeAF3N5r7itJW68x6tL8Zfo4qvvwfB2cvB1akDC
	0uLxTXvkbS+gzB7xSpfMzPGs
X-Received: by 2002:a05:6000:481c:b0:4a6:d298:832e with SMTP id ffacd0b85a97d-4abb6d04fbdmr57320250f8f.45.1795984175656;
        Sun, 29 Nov 2026 12:29:35 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b10b5f6sm56593387f8f.34.2026.11.29.12.29.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 12:29:34 -0800 (PST)
Message-ID: <834f8d8e-902f-433d-8cae-bc543fb2a457@gmail.com>
Date: Sun, 29 Nov 2026 21:29:29 +0100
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
Subject: Re: [PATCH 13/32] mm/khugepaged: stop MADV_COLLAPSE on a fatal signal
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
 <20261129-fixes_core_3-v1-13-f66094116801@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261129-fixes_core_3-v1-13-f66094116801@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/29/26 11:06 AM, David Hildenbrand (Arm) wrote:
> A task that gets a fatal signal during MADV_COLLAPSE keeps collapsing
> the rest of the range. Consequently, the exit of the task can be delayed
> for a while for a large range.
> 
> Let's fix it by checking for a fatal signal before each PMD, simply
> breaking out of the loop. User space will never see the return value,
> so no need to return -EINTR.
> 
> This has low urgency, as it only delays the exit of the task. No need to
> CC stable.
> 
> Fixes: 7d8faaf15545 ("mm/madvise: introduce MADV_COLLAPSE sync hugepage collapse")
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
