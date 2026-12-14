Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260023;
	b=2Uc1fKoj9nVFv9ww00yykUD/36wrrA0MsGq0CbOXS2k1Vf/nemF9fUSgA6npaBu28lBf
	 uI4T1W+cRRhLL6tCp5i+OVtW+rqt28IjlIXriXssVUuI+hRfxQH7Tmy+Xbhy5T/5nR1je
	 cgewspRFHz6grLJ8/UloRmg/558hhs+4O4ZKyU1TMZLn0FAN8Zu7b4N6G4/RLtcOatAHA
	 xUnSkG1GVF9CX4kkapswFJVdR/HiD5TUXMsJJiSQ5han3NPRcbjRc44+sru8D+JUUfe7u
	 mC8pYTBYyGuj4V68geVo1BAq/XxObfV6HunH+9f3E0mCG3sUhMrUk4dY5r297YHug5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260023;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=IFHMrx8NmR4T9oq+HMZMvBFrYKkJ+9udf2wdd1ytY08=;
	b=jhHzPv/WMJTxLdHjIUf6DutHue6EDEDH58GHw18JhpxZORAfHowuS+2FmjIWaMk1PzjK
	 u93Gu+cPVYUtRgB+qDGT5RqMwz2+/Bm7SRKU0NXsVSBqnEunxa09IlB+a6ZYKQnoqkmi3
	 4UfpjujAy3ebTj+G5Ss3QhuUxMBY3StSI+FHCEB92eljW0Bwwv9TyCn4d/MD1jik1MK3F
	 WVqCgQ0bhcT6D6j1s9dPns08Hnplb/5JJdFrOyUxn9pRh65wC5rg3UuuPaCYc62HWEtmG
	 unRPBKkft7nSv08kY6aHSgPhoYirBPQvd58LYUsx1+R8P/PgaS5v5iQ3SHY9+nO4LVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmpxchg.org;
	spf=pass smtp.mailfrom=cmpxchg.org;
	dkim=pass header.d=cmpxchg.org header.i=@cmpxchg.org header.a=rsa-sha256 header.s=google header.b=tKxFqH0i;
	arc=none smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCE85606A33F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:53:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCE85606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmpxchg.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmpxchg.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cmpxchg.org header.i=@cmpxchg.org header.a=rsa-sha256 header.s=google header.b=tKxFqH0i
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-68081eb31cfso641761d50.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:53:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cmpxchg.org; s=google; t=1797260020; x=1797864820; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IFHMrx8NmR4T9oq+HMZMvBFrYKkJ+9udf2wdd1ytY08=;
        b=tKxFqH0i3uTeEtMj5I5Qv2zk996j8Ot3oJQAfQA8zq76bOb1HK1R17TMLvZUZXhv6Y
         QSt5dPufpeTJKzrJtQHWEndLk95LtxqoG++dstKwl1WKLTgsKDvKSqTDAFeGZUzNJ+IJ
         9P/n6mtoZtHNJwdZ8/vDEt5ODIRTHyOAaImSV1noVmLK6ysxaNy98dvB8v0JNPn0HNiC
         Es+zDdeql+etDn98kAf+Mfx7Em5KL3/A1rvLcS4000fX8WLTTK4EnB55pWEMpU6bJZqP
         k3xw012A49L9JmcJ23grytxBhAwMb1OFw9PgskeZOSnPeu8DlMmKQufb0ZrhjZ8d47/O
         0/6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260020; x=1797864820;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IFHMrx8NmR4T9oq+HMZMvBFrYKkJ+9udf2wdd1ytY08=;
        b=Hga2jHARmI2OynfXOJLuUS7JTDgqQgnaLmv3094bPvCREVbAsqceRg9sJhbHFui1xE
         ZSR47RE644Eyda2dFe7u6SQNkxe0NP4sZIMu0m1vjpmAB4fp6DvsfIZicBc/MGKz+7tB
         gZPbxDWZYZznG1HlSyELrEjrIPRnNUaeYJfk+QHWIhrgkaXGMAlbv9btmDxV/0vzjgSL
         kICpbwoLYfV8+YOZ6NxxW4kl6BXsg/I/Dz896vXQKhERTJZhxd6yZ1Y79x10PWEgFsHu
         vvOHZXKZxp9id4jc8JMSk5AFbWIa2ZEx22nuioeyjki+9gMBApoQ1nS1a1f/J5t0iDfA
         FgKw==
X-Forwarded-Encrypted: i=1; AL+hErG3B/NSeodTQGyhoO1asmVkUC6kgdtonGWUbJQVtiA1PKiDA75+GMpaHFH5peL+pbOk5uUDC4YsQx/Q+wQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFZkuKReZNlCSodL7XnnlUbukYpP1HrYIHOlw0BrvONhaE2Y+S
	+AX39ZvOAOVrGTnBZhPKQ7jJOGbWHFGNJbqqNKE8o/goDxOL3i3ZuBkLKWPdaFcpAOg=
X-Gm-Gg: AZFdTZfhW4vaBN2p/kT6T38DxDhENfGjbHtLyTVSd/CCcOpL9KssbFUqzqUX4wdYw2C
	Ye4QaM/Z+rTanE2Q64UUb8gwgQ+HT2/3s6kJT6ZsaQyCNhsWHcffwiOYO1emx3CE0DIJ2BugZza
	nXJtUdcNSfUj2kNfkf4tJHwuQe3ZbexkMl9OgleSCY2Tux0ftv3YYpMBqMvtMixae/dTMBJaCfs
	f3RFrgLOafWQX/W79OzRq46uHDm6W/W14ZrdT1uD5z6DJtytosyyHqWXaeaag145t3NgvmloGFn
	0Hp+yAZ2UnStmwi+Q8yDJYroHvKXEf2rHGqYHBlZxRbzOGOYWEG18azUe7fuPK7cVdpuSFET5Na
	2GC8MbJ8ktzafmjUMxV9THgqpaUOyFnrTpSutoI+zk8f1hv3jh7EenM2JZbHKiTCfefe1MLheW5
	dcZHfUh/LHPjvL0b9tSp97frJiEe6dS9BiZe13dhcgDtyUhBueEtQMQ2ZhP8y58e4m9/fGWW05p
	EtnskOSvfGkMr3xJbehcWy5A7idOCv9eRsCI6PNdddggAMEdLvEQxdkr3pMJLPVlrHXgNdQur4X
	bRNcXbYstjeL5MeMlbaqmwM1TScrURjTMyHq+v6e+/p15EbI
X-Received: by 2002:a05:690e:144b:b0:680:4714:d808 with SMTP id 956f58d0204a3-68067e24e13mr2570715d50.38.1797260020506;
        Mon, 14 Dec 2026 06:53:40 -0800 (PST)
Received: from localhost ([2605:8600:200:dc6:365a:60ff:fe62:ff29])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-68069678847sm3163049d50.17.2026.12.14.06.53.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:53:39 -0800 (PST)
Date: Mon, 14 Dec 2026 09:53:35 -0500
From: Johannes Weiner <hannes@cmpxchg.org>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Miaohe Lin <linmiaohe@huawei.com>,
	Naoya Horiguchi <nao.horiguchi@gmail.com>,
	Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>,
	David Hildenbrand <david@kernel.org>,
	John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>,
	Xu Xin <xu.xin@linux.dev>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Byungchul Park <byungchul@sk.com>,
	Gregory Price <gourry@gourry.net>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	Alistair Popple <apopple@nvidia.com>,
	Michal Hocko <mhocko@kernel.org>,
	David Rientjes <rientjes@google.com>,
	Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Chris Li <chrisl@kernel.org>, Nhat Pham <nphamcs@gmail.com>,
	Youngjun Park <youngjun.park@lge.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Nico Pache <nico.pache@linux.dev>,
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
	Lance Yang <lance.yang@linux.dev>,
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
	Dennis Zhou <dennis@kernel.org>, Tejun Heo <tj@kernel.org>,
	Yosry Ahmed <yosry@kernel.org>, Muchun Song <muchun.song@linux.dev>,
	Suren Baghdasaryan <surenb@google.com>,
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>,
	Rik van Riel <riel@surriel.com>, Jason Gunthorpe <jgg@ziepe.ca>,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 09/13] MAINTAINERS: remove inactive zswap reviewer
Message-ID: <ayAC7-5MFPK4wEyk@cmpxchg.org>
References: <20261214-cleanup-inactive-mm-maintainers-v2-0-01225afefe67@kernel.org>
 <20261214-cleanup-inactive-mm-maintainers-v2-9-01225afefe67@kernel.org>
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
In-Reply-To: <20261214-cleanup-inactive-mm-maintainers-v2-9-01225afefe67@kernel.org>

On Mon, Dec 14, 2026 at 10:13:17AM +0000, Lorenzo Stoakes (ARM) wrote:
> Over the past 12 months 189 series touched the zswap entry, drawing 893
> replies.
> 
> Chengming Zhou - 2 replies.
> 
> Remove them as a reviewer.
> 
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

Chengming is very good. My understanding is that this is to prevent
the situation where people send patches that go unanswered. Since that
is no risk here, I would prefer to keep him on for a bit longer.
