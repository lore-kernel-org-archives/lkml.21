Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385512;
	b=hTG7zhS35cLIduf9OGmGfGRsdy2rMmbTRuGGwBlsxjoMgok80+6ltXIFSy3fuY326BId
	 t3emBCj3pjiI2uOo8EmPGQ24Ajlolnc33fdqKKz3340JyFrPWI8vf5kmDuoBI8/hoHiMQ
	 c2hR+JNmRNjlq/g3OfXgW0JtuAUjNqg470A7w5wxkNuu0dDWCjOIFJWCGkwxEDV65K7US
	 6kee855F+L2K5Eyp3dWEJINd8TYk49E3YhHUtRDVpH1oDEmNeEPwedAI8SD3tZjDAm9ho
	 usekEv9PHKmgZbXD9ssopvEcQBDCfHN4vHON+Tzsd0WZGmx3vHMQnXftaIcY9Xh7vxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385512;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=62h6+STNa3szCy3HrqwHwAFdp6PerEEVEzS9QoC/f9c=;
	b=YXWUFhfPRJn9aZ5TGfAY5YH+D+eUlo0DkGyW36yr76gANudW5v3ZlMDUAgDMedDstTmA
	 pN71bQWuJcyHCngnJCBie+IArRA28qIWZVpChirDsiH+llgKxxu0r7AoAfz1/lvIoa5qD
	 M+m+tlxfSrlgE1OWrHumETsVCiJBB4c2T4c7n/glElkjo978vkRJdMoFih3pD/T54ZzH2
	 Tb1xQQKKVWM0gLTUFCjyaLIf4HsW/9YKVrDb2jXWWsGM50cXRbDtkis6TY0ZYDXbYQyA7
	 wqlL9ZJQFvqiyGsHdK6QlARxrQlfMzGytyxaZrQp9Ve/A5IR1NLOJmUg/saQqDIQDBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SVGSinNu;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A886D606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 11:58:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A886D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SVGSinNu
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a2153c8525so5732635e9.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 03:58:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796385510; x=1796990310; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=62h6+STNa3szCy3HrqwHwAFdp6PerEEVEzS9QoC/f9c=;
        b=SVGSinNuXzoFuI2jq2EEZGtaUOevcSwtiEAYjcHLXqHzJs7C0KKSkfdPb1xoMx0mHU
         /XN2WgB+3a9DsIOnw78cftc7/fnqSGQA8AtLZAFYjc7EC/mU4JFlemtB22apjbf3Gf/i
         Q9xXGFYatJx8oHgutuBHIvj7Nfg6yC/5yI+RGgeIGxhHYXJwd5mutrN35KFEmZwCwxk0
         7slAQf1Vp+k0X5nXygbncVc3H/mHpeLxX9rN9OSKl9tGXpiZxMZMpRhBrJRLk17TC/db
         Mp+xxobAqLF+Os677eLBffu3pPWFXu2i/9fkmo9+Z/I6osXcvTBCUD25l6tRueRdo4MI
         +mMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796385510; x=1796990310;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=62h6+STNa3szCy3HrqwHwAFdp6PerEEVEzS9QoC/f9c=;
        b=FFMo6OE2RP1cUD8Te6sOCz57qLCGvyUr6VNtmfaVvSRlGOv33Li9T+I1Ud4M2fhlx6
         29AxAW6orizP5t4GXU8ttuGSnKAD0XoerfTaNwnUnqZgbhbQn1OqFwZK/Wf1OH1VH0KU
         aJHCcIOJZAeN2bdLs1bP1Dpn5/sgHF2PlMQOCJfLLHmt/EbddcQs+xSI0gHX230Cv8Yn
         b0G8V0Ywhkp4Y7BCBT4bYJ9vJ2HUWuM9JHHt/XgtmFtDRPvuTZHPXE4yYq8ec0bl9ZfF
         JhhU68JKcN0m2RgybVPwqnd7Us8JALTwG1AiqlLwkfcH0HXE2ZPQuxzSrPt+mgOVeUMa
         RHAA==
X-Forwarded-Encrypted: i=1; AL+hErE0ejBm/oiiHi1vdAbn5CIOYVWHJIUwmUQHSjYEb9lVvevyS0/JbIQhx/Z31plYUncL/3ETtPXtuNlJ3m0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9mLZEVt02QTr+yH+ICQpYmk09t4pzArA3keOEM1aqI46GHqval
	jX9XYOfokvWJe6XzgYaydlMKEo4ZoP7iTCEcoOmydfZD16i+YnsC65xo
X-Gm-Gg: AZFdTZeZEvvzlGWVgzQPjmr67M4WKDqVtB41rMBcTNjIBn+/8TU3EinfvfSA4gUg6ik
	kkwPFlLyo1f/fPCZn7c3cvKUSwiGHw3wncPlBgtyCUm8XuPx9TDM8JtftlPP2YuI0vheU2cp+oW
	zS/kqCA2h/MjlIeqBNmpRxBApw6EsD8NOmsi2xKfz2X63jCNg3Wlx4GsFx2o0MTrrtkL0KV+KQ+
	n0bZ4hbVgWiESNDmcNxe2RxCXG68VVG161C9Od50DpClPfbLH6HN9qqopbPU3bDg+51vwdOtXHJ
	2+j7rQUWNaYBI+xcwZ4oYl5stOw2jcJNdB+4MgKa8bjG+lEl/7UScj2+LlCjoUPSImzffKw5lzr
	eKa2VJulne+nOEaRVX09KAy9oQZDsHcCCMrb4Ykk9Z+ucppgDFtp7i+CY/L4gD+miUt7Oi+kAAB
	0SL079vqhqqXJ7XyDlJO9THQNGFpBDdvVO3cxBW3RLoSHub5jjlEQ2FUwPDieMyap4nQC8KkQvj
	F1JAa5k2ha2DTKNMPY5psfPtkLzD+6gLcJUpv9MvKQTya3jp7XtYRI6wMaF1ZRHJZz7Zez/1SIV
	0OzR9DkHw3v9EAyIZHqcgPpSg8QSScnHRGtLRy3GxEi5/etR7Djg8f8xxG6aGrvnOKsfjGBb71s
	Y
X-Received: by 2002:a05:600c:34d0:b0:4a1:e6a9:4086 with SMTP id 5b1f17b1804b1-4bbeb602533mr30376805e9.0.1796385509866;
        Fri, 04 Dec 2026 03:58:29 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea25cd84sm48432435e9.3.2026.12.04.03.58.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 03:58:29 -0800 (PST)
Message-ID: <01912241-753a-4a89-bd8d-49c5a870be3d@gmail.com>
Date: Fri, 4 Dec 2026 12:58:26 +0100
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
Subject: Re: [PATCH v2 33/35] mm/hugetlb_cgroup: track in-use folios per
 cgroup
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Hongfu Li <lihongfu@kylinos.cn>,
 Jinmeng Zhou <jinmengzhou22@gmail.com>, Mina Almasry
 <almasrymina@google.com>, Davidlohr Bueso <dave@stgolabs.net>,
 Naoya Horiguchi <nao.horiguchi@gmail.com>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Mel Gorman <mgorman@suse.de>,
 Hugh Dickins <hughd@google.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Dave Airlie <airlied@redhat.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Andy Whitcroft <apw@canonical.com>,
 Roman Gushchin <roman.gushchin@linux.dev>, Barry Song <baohua@kernel.org>,
 Andrea Arcangeli <aarcange@redhat.com>, Lorenzo Stoakes <ljs@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Shakeel Butt
 <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>, Guillaume Morin <guillaume@morinfr.org>,
 Yang Shi <shy828301@gmail.com>, James Houghton <jthoughton@google.com>,
 Rik van Riel <riel@surriel.com>, Harry Yoo <harry@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Axel Rasmussen
 <axelrasmussen@google.com>, Peter Xu <peterx@redhat.com>,
 Sasha Levin <sashal@kernel.org>, Kiryl Shutsemau <kas@kernel.org>,
 Christian Brauner <brauner@kernel.org>,
 "Steven Rostedt (Google)" <rostedt@goodmis.org>,
 Hongbo Li <lihongbo22@huawei.com>, Gregory Price <gourry@gourry.net>,
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>,
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>,
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>,
 Alistair Popple <apopple@nvidia.com>, Andi Kleen <ak@linux.intel.com>,
 David Rientjes <rientjes@google.com>, Joern Engel <joern@lazybastard.org>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: linux-mm@kvack.org, linux-doc@vger.kernel.org,
 Gerd Hoffmann <kraxel@redhat.com>, linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, Johannes Weiner <hannes@cmpxchg.org>,
 Chris Mason <mason@kernel.org>, Jiaqi Yan <jiaqiyan@google.com>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-33-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-33-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> When offlining a hugetlb cgroup, hugetlb_cgroup_css_offline() walks the
> list of all in-use hugetlb folios of each hstate with hugetlb_lock held
> and interrupts disabled, to reparent the folios charged to the dying
> cgroup. With many in-use hugetlb folios, that can keep interrupts
> disabled for a long time on every hugetlb cgroup removal, even for
> cgroups that never charged any hugetlb folios.
> 
> Let's fix it by keeping in-use folios that are charged to a hugetlb
> cgroup on per-cgroup lists, so offlining only has to walk the folios of
> the dying cgroup.
> 
> Process in batches to not keep interrupts disabled for too long when a
> single cgroup has many folios. Use batches of 32, like reclaim does with
> SWAP_CLUSTER_MAX.
> 
> This has low urgency, as it only matters with a lot of hugetlb folios;
> let's not CC stable.
> 
> Fixes: da1def55919f ("hugetlb/cgroup: add support for cgroup removal")
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: add lock checks, add HUGETLB_CGROUP_OFFLINE_BATCH, simplify
>   comments and description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
