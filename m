Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796291705;
	b=dS0FolvGuioAdtRP5B0i332sAtkge49unadjmnwmJ3idZGPPJ1SnpNeJ6/3hdU/N/QX4
	 QfOFKbfKjNbW9EqkrMrGwjFeCzBezCpLUnyZN1aoeTVX7PM+rMVAdDS9c6bgCgWZLnipu
	 e1kW03K+qK6HVaKfkchs/xA45HZeeIx5D5dCme4vasSpNJ/sI3TLtEWMEalJ/wg589uBM
	 Xxk4NUrpRBIJ0K61rXf8MrqjeGT2nMyhwkUWdwXwgxWkVLdS0BA5uIl/PH+pRjrEOiaTV
	 u5iiPRJ/oAc62UpEO+7GWmjMP0Cbx64/p3f5GDeWcMXi0ZcXbxRN0UPuIr+g60liRAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291705;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=DuJH8oNIFG77nFLDgeAcwshTnckCrnr1QIaHl68whUE=;
	b=kQZFoxGfkdG98NGOlvoKAoywAwbSA5sI7XM8iQFCWFOxGa1zrHfDb1YbctTPc36bI/x2
	 ljAT/KsRvnANa0FCet3gKJxPWZUzgCSxXZeYx2nWiz13Xyu7wJZVYaTcih4u8SQvnaqaO
	 U5x9YD/pEeuaovZ2xQFM/Fyzq+f1faQOxzcucXhWTKhTGQsaqEpdn1trOnmoc0ZyF8Egu
	 dCpfM1aF4NWBiECF3bDQ7aU9NIdP+MCuJWNF2BdPKFq8cNavUzZAtbKm+8Lqk3RWhwZKD
	 bv7fMshVeP06EC91znaLrjmPDOIZs/SEOqHwE2zxCuHSH29vU8Q7++AHlKOx0APAdZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x+Tklw1J;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E257606A334
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 09:55:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E257606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x+Tklw1J
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cdece95eca4so3053584a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 01:55:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796291704; x=1796896504; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DuJH8oNIFG77nFLDgeAcwshTnckCrnr1QIaHl68whUE=;
        b=x+Tklw1JdYfSuALwkyfpAS1KFioJQ9v1r6ebxCw6JZFoO+v7DgS4NW2UHxwLzLcO77
         yiTpxiL4wJslafouYBg0ah+wQsJApw3yn7ltfitXq0TYsMtFd/Xj71RQjymaMgdFDXcd
         QLrVrSG0jIGMlhPX14mnd0tOpHVF1Mwy343Bglw3dbcVG4wFdGvhDQ5fNKtFHqUHBs9+
         lFpFjDjHQgLg+xhYKMBfT2O0dKac+JyWTUDljf6JudDLg79oEbNXGLGwptLnl+Bs/GtG
         bNG+XTeQCYvNpPGuBSpTo3r7X0JcLMq5XArK4SNWLCWIjH6j3dwcj0OqgSNAh0OUKRsi
         Re+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796291704; x=1796896504;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DuJH8oNIFG77nFLDgeAcwshTnckCrnr1QIaHl68whUE=;
        b=2oXfCMEFQmW8kJphghMWOvtAvJ6FKDiEWbuPrty9VsEaGOLZ7yO8r/R2g0zmJN9oXV
         hhD7CPzaNl9NWqVUf5Yxm8SCJ/reswS3utG14H7BR5sTSoF/RvuRpqtR8dJ1EkSjs/iV
         Zcib+r4l1NpuAARXiNU5A17gLfEeRRc9zUo/+y0nc5ykkZmmRXxNKppZz/qH8JU/mx/9
         GOOGnWBOtq92qvcDxVSDEtPMC2OEJdSStNzaDsri9D+zV5PacAToGT6M722oMokLX8wQ
         aDjXXrEaKVy5qSX45ymOGrEG2ar+nRxXQF0xl2DB6W8GxzuV2FzH1LQzB6bF5eg4rPUh
         7pTA==
X-Forwarded-Encrypted: i=1; AL+hErEswp+whePKMfR+qerDxPfKn1A4TtKsjsewtGtz8Brafu9EE5SG5WookTUV4sz5wH4XH17njwuOQBOAo9Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z+BWiHWHRD/11nPpvofzwLUsMQQvMEaO3DhQMNBUs53zVj6/kv4
	3mXhpYYlVWWuzt0I4LKK9KA5mWISlSTdirjXV9DcFa0GznBv3ZZdpTwu
X-Gm-Gg: AZFdTZecC28TS6lgrJTKAjfkz8RiwYknNemzwm1OsvO69KRxi4pZrhEup40TO0aFBwz
	YnfYVpxk3PQoVKtYZi1qNxYDi9a69X7w6TH6klEo0M8y8VmqeJQEuHQRxfhNsiivCVRm8uSMQLL
	S+r97OF7I2r37FAX0FNohPoQBbbrRZ1mAGyC7/UcNWkFn8sEtgeZmJlDifSfyXlKoEi+GaAv0Yu
	dyLLByeV7tl6h7V2hIs7Yc77S6B2hFMOu7RofMQXaNSrAJ6aOVHDn8Ac+Pi1dT89I/k9EjNoOJ3
	fQbSItnLLGyc/Ye04CIDbYvlYurh4Ze8sotSQqb2YW93V1hsDKxtQsXjpMiAa91sHV/LqCHQuO+
	CMbGCBxKEDiR0Lw0a6YgaHxgcP7ejPTpIzYe6FEHaNhAMIq+twVi+rvKCDxUNQnaizTYXSfUmwG
	hxK7AK0IRiHntS3u3xDJKXBrnWTx5GKzqPdBTRE/DrWbpAm5gyRyOBAUrfHjJTLZekvuywyAPkk
	znLwBk2x1jPm83vJJbrajyAQ61g1E/q05APOTpV6wWr/w/xT9J5S6acCcA6rvKxYzHzx3RtdMXN
	mipT2XuvA2grWujmfE5W7QHbB+yD+crIQXBqd+zOj/oUXoajbQWljduTqLJFSg==
X-Received: by 2002:a05:6a20:244b:b0:3ed:bbab:9386 with SMTP id adf61e73a8af0-4014d35ab9cmr43413275637.42.1796291703712;
        Thu, 03 Dec 2026 01:55:03 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.13])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cdebb45c972sm14888567a12.20.2026.12.03.01.54.47
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 01:55:03 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: Kairui Song <kasong@tencent.com>
Cc: linux-mm@kvack.org,
	Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Muchun Song <muchun.song@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	Chris Li <chrisl@kernel.org>,
	Baoquan He <baoquan.he@linux.dev>,
	Nico Pache <nico.pache@linux.dev>,
	Usama Arif <usama.arif@linux.dev>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Barry Song <baohua@kernel.org>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Vlastimil Babka <vbabka@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Nhat Pham <nphamcs@gmail.com>,
	Youngjun Park <youngjun.park@lge.com>,
	Zi Yan <ziy@nvidia.com>,
	Gregory Price <gourry@gourry.net>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Dev Jain <dev.jain@arm.com>,
	Lance Yang <lance.yang@linux.dev>,
	Hugh Dickins <hughd@google.com>,
	SJ Park <sj@kernel.org>,
	David Rientjes <rientjes@google.com>,
	Yu Zhao <yuzhao@google.com>,
	Vernon Yang <vernon2gm@gmail.com>,
	Zicheng Wang <wangzicheng@honor.com>,
	Tal Zussman <tz2294@columbia.edu>,
	Kairui Song <ryncsn@gmail.com>,
	Xiang Liu <liuxiang.277@bytedance.com>,
	Ehab Ababneh <ehab.ababneh@intel.com>,
	Zhao Zhenzhuo <zhaozhengzhuo@uniontech.com>,
	Joanne Koong <joannelkoong@gmail.com>,
	Kunwu Chan <kunwu.chan@gmail.com>,
	Hui Zhu <hui.zhu@linux.dev>,
	Maxim Muzafarov <maxmuzaf@gmail.com>,
	Tianyi Chen <hi@tychen.cc>,
	linux-kernel@vger.kernel.org,
	cgroups@vger.kernel.org,
	damon@lists.linux.dev,
	linux-doc@vger.kernel.org,
	Ridong Chen <ridong.chen@linux.dev>
Subject: Re: [PATCH v7 12/19] mm/damon: convert to LRU refs based operations for MGLRU
Date: Thu,  3 Dec 2026 17:54:22 +0800
Message-ID: <20261203095442.49295-1-lianux.mm@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261202-mglru-fg-v7-12-5965a96d86d0@tencent.com>
References: <20261202-mglru-fg-v7-0-5965a96d86d0@tencent.com> <20261202-mglru-fg-v7-12-5965a96d86d0@tencent.com>
Content-Type: text/plain; charset="us-ascii"
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Kairui,

> Reset the count instead under MGLRU, with folio_clear_lru_refs(), which
> also clears PG_young.

Makes sense. Clearing only PG_referenced can leave a nonzero refs count
under MGLRU. Using folio_clear_lru_refs() resets the full count and keeps
the PG_young clearing. LGTM.

Reviewed-by: Lian Wang <lianux.mm@gmail.com>

Thanks,
Lian
