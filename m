Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280064;
	b=btI8MvSZP+U0QDrB0UQAngnp/yUTFuwtxTrQbQ6IOBBvMut7ZTvZS2w3j6JlazVI9NVs
	 2UgU7c3P7fJpe2r6IfP/ZxxyScFcR9x659DUNl+1Z6Ei8dVBbTdiQQxIqw+u1Ip6p+b36
	 HxaZ+v/+1VZUtBGgYN55QVpyKOdikWcH5HCPniu9dJwvUzmkXac9FMPMDVGj0GDxogxB3
	 Md/SwYUF5UZhYFz1vabevBfP9uoulLT0YjpMuejKCJAOe761MsRkWef5ofo8+yQkTL1y+
	 ICdBAMpbbb+5YFpBA4OXLo9jlmnvyPtDymc2l70PAFvfnopxvHk6P7RByZ2abZfCyQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280064;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=vc4NwFSwCx78Xnesp/RurB26Z5Km0xW73UrhK8LERNQ=;
	b=hZlEbhB/nE9fmCx9f0xnlGYa9e8BQmJE5orFkv1gneH3oEv4bZaqoCgSpJSiEJQdbQAo
	 kDuDYyZGMEChSwrT+ngHXwCp+dl5rjXX1IcOBbw/I6ImsZIpD1L/66QMZTE+gbAt3Q+LW
	 PsApqdGe0ySPJYasP8nrYar/HQNaHW+hS0z2XquGWU0Zq+44omxoRSAI9csyubAohTgT4
	 n8+tY/av5VYBaDQvyglfSfOPMAxhylyKodFm6V7yGtqR/5GPK9suk2vrqgzfReHh8HAb6
	 DaR/XiSX3nyN7J98FiS2Q0PcVs8QRwsR8GQPGqhehBHLNb1ZFy+RDt9pNilnrsTdYvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Ryo7fmZ2;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=l8dCpI81;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EA28606A6A6
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:27:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EA28606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Ryo7fmZ2;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=l8dCpI81
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797280062;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=vc4NwFSwCx78Xnesp/RurB26Z5Km0xW73UrhK8LERNQ=;
	b=Ryo7fmZ2u50sYkqcT9leAH8iMEZseV6+fyeju5ZxVf+Xu1suBcKflIVhASJr9bmX8ZcOrc
	ph1rkqJSvGV6LCi803YthLefY/tWkS0DaQunhfNuBrzSO3S1hCsMkp3tBaBjMmLPza1wkU
	bN0NVIWyTPXfFCnZpwSlrsWEJVXMoq0=
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-446-MCi9yrXLP-SHPoZsy5yNWA-1; Mon, 14 Dec 2026 20:27:40 +0000
X-MC-Unique: MCi9yrXLP-SHPoZsy5yNWA-1
X-Mimecast-MFC-AGG-ID: MCi9yrXLP-SHPoZsy5yNWA_1797280059
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38355b03cb8so4731759eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:27:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797280059; x=1797884859; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vc4NwFSwCx78Xnesp/RurB26Z5Km0xW73UrhK8LERNQ=;
        b=l8dCpI81GnL9rMs3DLHdmX9kknr+YB1HHs+X3rYdkm0jGUj/aX8oEyViXT52nmxG/N
         pGKAUwH4FSqDI01GR8+bRHvSrtR+l7bWVN6pzr3AsXhmuPcc5zfAueRp7on6FX/oEv/7
         3bHy+elosVLf+iVjz7Eukm+JWOAPNTqFrCtah3mL4rMHCGFycreC4UC20QDbAzj6Dt6B
         mDh6vf1Xm2Fzcj2J5/AeVkeUoS6W0u4aZYjy46ssLjnz8eR/uk/G9CtfzNquF408L3yo
         VxUYoiWEywUzcvJNwiiW6BCL68UAnqoipwQeyFzm410rGcTLBAbIZDuwXdwWj58P8XbT
         rZwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797280059; x=1797884859;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vc4NwFSwCx78Xnesp/RurB26Z5Km0xW73UrhK8LERNQ=;
        b=qxTVTs4JrQ/EXTVouvac0rzjnMexBHjNm2HY8CJDN0A6FReFKIcOrj4c4hf4qJUmgQ
         G0vsIPSiA+iztwhvoQMhsJwc13imtmUij4bjCLMIuFyYhUH38Ai+z7x1UWmjCpbWaFUl
         RPVB30uyptw7YIhO1HU/bzek4k1kszvApe0COoo9tl8eX6pMUVIMZdACcshamUZbUIoI
         9VdJ9gkIWzEc1/8lahnTEP9Hl6ZJwEVHxGyujOWXojyruZjHCPU7QZlZdieShaDXGj2M
         s/rGpOp4Xa4m3cqd5uhwMqH4ZLqL7QJAJxA8QXqJ6N3VP3DsNE5l43PNoi7fUHw8+t9G
         C/wQ==
X-Forwarded-Encrypted: i=1; AL+hErEcC48sCSLkPDE36lrZkRCi1gVbt2U8j+99GKX23vUY9slE2MU6VjdFu86RhslEE5px6X5ZVQ+Pb4d/6n4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFWFLfc+qgiH1vpdLzN1edIY+L+XKsGWDOgQUxcQ/oV5NaTPeY5
	mq4Atwcey9W966KZ96DaYv/c0U8oDrmfKskeRhTCjyA2CHX8IfK1KMAVZVxX68tlLkvWfWLMILd
	fK09mLfRyi/JIefWEp783Hmg/f9RRMUSwqNgCCpFBvzs9lSPOryXO0maZU6EJCeSH9A==
X-Gm-Gg: AZFdTZdQrWoOSt7AmHwt+JKwsz0cOAGvva4G1hGPFkK4ms2SWogB3T/4sksmzc9E8Gg
	XfKpAVeyYwYRwDzgzz7Zl9biOiUeulnGoS6iohA0Spfo4locenpt60IYN0hyc+K2068MxWaJ+uQ
	nO1xhGR+oj/3iSfUCRsCd7OSgHDWx5i8OHXqH310yuapxrYJmplGK1hqHGSocTOhA8bLrIQ5VNC
	gb2wmO5kahFiQ71+1jhLTHJb3ehqAbaKcqAzPgdZPsYQRBL15S7qsu5dUcsaEoLe0L/lAP06AAu
	q1cIAz2pZGzkyJr4JdDKy0i43X/EPpCRTrGqfCtYSU3TiP9xsxzRKJ5ZukEAueR4HwOTP2OLEA9
	RcvXLJrCNfXRtRqEnaQnmV3NZWTszLdH0flEH1ydWkCPM
X-Received: by 2002:a05:7300:4346:b0:386:9ffb:33b4 with SMTP id 5a478bee46e88-389fc98c7c6mr9091362eec.33.1797280058874;
        Mon, 14 Dec 2026 12:27:38 -0800 (PST)
X-Received: by 2002:a05:7300:4346:b0:386:9ffb:33b4 with SMTP id 5a478bee46e88-389fc98c7c6mr9091289eec.33.1797280058223;
        Mon, 14 Dec 2026 12:27:38 -0800 (PST)
Received: from localhost ([142.188.212.246])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abd14sm31250691eec.13.2026.12.14.12.27.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:27:37 -0800 (PST)
Date: Mon, 14 Dec 2026 15:27:36 -0500
From: Peter Xu <peterx@redhat.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Miaohe Lin <linmiaohe@huawei.com>,
	Naoya Horiguchi <nao.horiguchi@gmail.com>,
	Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>,
	John Hubbard <jhubbard@nvidia.com>, Xu Xin <xu.xin@linux.dev>,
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
Message-ID: <ayBROI-tE3jTwiUk@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <20261214-cleanup-inactive-mm-maintainers-v2-0-01225afefe67@kernel.org>
 <20261214-cleanup-inactive-mm-maintainers-v2-9-01225afefe67@kernel.org>
 <ayAC7-5MFPK4wEyk@cmpxchg.org>
 <ayAS-KtHz67wcL-3@gremlin>
 <ba689d57-ead6-437b-a807-9fe896747bf0@kernel.org>
 <ayAgcJRaH1a0eI_T@cmpxchg.org>
 <25a5eda4-2793-4e50-9e9d-729790478af0@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <25a5eda4-2793-4e50-9e9d-729790478af0@kernel.org>

Hi David,

On Mon, Dec 14, 2026 at 08:58:32PM +0100, David Hildenbrand (Arm) wrote:
> Let's see if they manage to even look at this email :)

Just to mention, not responding may or may not always mean people didn't
read emails at all.

IMHO, for this specific entry, if we have the sub-maintainer saying
explicitly some reviewer is helpful, I don't see a reason to remove it,
really.

If a sub-maintainer cannot decide a R: entry for one's own submodule, I
also don't know what a maintainer can do.

Thanks,

-- 
Peter Xu
