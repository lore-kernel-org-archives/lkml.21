Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526335;
	b=X3N/uMYiHuqG3nTrQGP9E+SQaGDqB4OHgsoMZDBAs2LMv2IsRCQdfZX0ldvPn5DesmR0
	 5SE8ujYAz5HnwVa1M9x6Mb2ibWR2xPWNepw6Eg9PWa8QQ7uPJlx/0H5iWFpY45izLsdHl
	 FHPHQC3OBcy5SDYaPhKM3HwAXyYMoubLiy31zvCXByJX5ZxBViO1dY9yiCtV8oIXe5wKc
	 XQpFir/TM/cnX/7v6V6Tx4rjTWJ5zIiYreCLS2n+7F0WffIeOlHtKtYTK8oXo5i9RVaLH
	 Cjrq1KUiZHHMj645RqSzk5xKFbdhoe0AHSlFumTL6Px0F6o0NN3PZhZXMlFjLHMehmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526335;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=oTORN+sPK9/maHKL38uJ+kFyMXaHCiRDtaw5bth7BvA=;
	b=hxP3d8K99maRcJKtTDa17sDaEXUIcY2PeGPu8SLOSNbR4AMNTvRdaYboq04Z+6OwvD2l
	 IuBLdXkK8CwQNMSGX6X5XA/S2YG9TaMda4X75fhNglkBDlTkWd19vkbVJeQ8035sLrphm
	 rkT9M5Q76PDgoqqmcENlDL7nTO7/YeM6+Mdrdny9eC2RY/ZbUEKfSSZ2F3ljkuNUOK2fl
	 UvPtl+nnf593hvam7UvGZ4zvrVGn/XwXuP9hMAPX7YC5kgqkGM2EL3pz3NMeZIGPrnJK4
	 ZrpGRdiZAq2OrBGi4XpELCGWLBvKcYxLta/wwIxh9eA/3BHEyrnlixyhWnrzxigon4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=WEB0nJf2;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B0F2606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:52:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B0F2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=WEB0nJf2
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-949589c1495so87663385a.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:52:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797526334; x=1798131134; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oTORN+sPK9/maHKL38uJ+kFyMXaHCiRDtaw5bth7BvA=;
        b=WEB0nJf2qjBWjbxmgMI0JnDp8UT3BzB9tNKFCmCxNkmkw/qEnso1tKmBcLh/9LCQvn
         Gg3Y89pByn5OaJJvRI3ndhanzSIdXhZ29sBikTJzKQwGeM+FWyLLNDLxS0FJEso7+Dz4
         thaFI2VzRheKgkzCVbSkLhj782MBdipksPCJ4DsaigcGQaWe5jBoQGAGElYYjwZCD17U
         AGA5bNR//DsiuIDbu6nydmDFdrJzZ1bo4IflvGr9YuRxurUh2M+RzoHPQcqOxpoGvN0k
         jIp5NhxNK+wHZySYSF2ogyUPVLzgIhjQy3iaQ7C/sv6uCplPWpUaQdBG9OmCdLpi74B8
         wnbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526334; x=1798131134;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oTORN+sPK9/maHKL38uJ+kFyMXaHCiRDtaw5bth7BvA=;
        b=XBlSXzFkDV1NnP9B/2Sk+FzQ8+F0XyalShFKSbvVN/mLbWcerpbchtKZztKqbgksFt
         vzj+bvzbVgLsvLbpTY+vZSNE28r2y6NMg0oeBU8zWyqIA0unJC7eJXp1DF8/tS8atvp/
         5I7Nz5B3u1eCJl2FnEVIPUnjPawnXOBQTgCwhW/jPoh4SC3/dIdr58Ma7iguCOCdTLKG
         IKM5SkYJzlpG5s/r+8ktIb7askll3bG1Ud96xBtROjFrJh6CR0zvBGFLXYycy7SKaITG
         1SwuUorcu6PPEtBGH5Odju7PZrzLQ+BS/RFVVuTsb8WcTMckRxjzKGWwGwZtduWjI+W3
         /psg==
X-Forwarded-Encrypted: i=1; AL+hErFEAoTUXH/mhLgVidK0iuuJv72y0BICSk3SsN8DhUKKX4DgP92I1aF/6qhWA9egOqwCOK9ufgtV7h5emjE=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0dd4sArtTsaDCyge1xkC9jggEygXO75zuBCDd9FTmSt/cfKV0
	XdYf73r5SSFsbXQIU3wSOZY6/BZa8H7WkEx8z0zd1y01+u+QBAOarBtZ2g62Qnd86nI=
X-Gm-Gg: AZFdTZfo0GJr12j7f8bBmUHZ//JDmhR7dWp3zkrUvW7Vg1w20wGJ0xMyx5ROr1vyCpT
	lOeREYTkmC/+LPQGnZGbGAoQqbC1Iljf80VKlXh4TVGwSnna59LfvNDDU6kSd3GRmxv1yEQUPY+
	YFGMQTI7mZDwuPSMsms39ozBmKaf0d2KijUTBd2N8Kryxm/JXrJC2gkp0oW2FPULJ/yX+yPWRVL
	aS3Oq65P6byZGTkXD3RFztewwHxZ6AfN2acUcA98p8OdNbq5V6vKjQxmlG7VeRa5reTWekMMH38
	QTrK4qx9/UkqEpWOHEApDRApQyuXI4xXdV4VeT1yniReIzB9AWsk+0c3M03J8gFsVurh2PE+TsP
	qgJ8Gep4bh3B9vDy6SWE1AVnAhVBDrD3CB3wVcsWPrpYaDfXrj4WZ201i+Me8z/joy6gVw8oJ5Y
	2MvirLNogGnArfEBuxXN+LBmRyp1L6k7OP7eIs4k3qHYW7Gsi82B5etoEuyVWm8r7grJL+U3VU+
	PTTfdUn7Nw70FbBX3klUacO9NY9KkQhwmpg3xRYTw/VFqjXQIPj6clD6AoeL542T/J7U6SD/dU0
	V7DndifT8ILL8knJ4h+8MB+WI0NiViQA7eBEXKtlhP0QXRmt/dlSArPbtilW1kCFXAdCIUHJvdn
	Y/BVCQgrZx/OcNZ3KY/kV/0O1ulg=
X-Received: by 2002:a05:620a:ac08:b0:94c:bf77:50d9 with SMTP id af79cd13be357-94f11d04f38mr322248285a.18.1797526334225;
        Thu, 17 Dec 2026 08:52:14 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f269e10sm449920085a.40.2026.12.17.08.52.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:52:13 -0800 (PST)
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
Subject: Re: [PATCH 4/6] mm/mempolicy: check the output bitmap size before
 rounding
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: "Gregory Price (Meta)" <gourry@gourry.net>, 
 David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Arnd Bergmann <arnd@arndb.de>, 
 Feng Tang <feng.79.tang@gmail.com>, Michal Hocko <mhocko@suse.com>, 
 Wei Xu <weixugc@google.com>, 
 "Aneesh Kumar K.V" <aneesh.kumar@linux.ibm.com>, 
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Shuah Khan <shuah@kernel.org>, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, 
 stable@vger.kernel.org
In-Reply-To: <20261217124627.500509-13-joshua.hahnjy@gmail.com>
References: <20261211-mempolicy-fixes-v1-0-25d5529aa0d6@gourry.net>
 <20261211-mempolicy-fixes-v1-4-25d5529aa0d6@gourry.net>
 <20261217124627.500509-13-joshua.hahnjy@gmail.com>
Date: Thu, 17 Dec 2026 11:52:13 -0500
Message-Id: <179752633302.2329398.3391106635218851222.b4-reply@b4>
X-Mailer: b4 0.17-dev

> >  static int copy_nodes_to_user(unsigned long __user *mask, unsigned long maxnode,
> >  			      nodemask_t *nodes)
> >  {
> > -	unsigned long copy = ALIGN(maxnode-1, 64) / 8;
> > +	unsigned long copy;
> >  	unsigned int nbytes = BITS_TO_LONGS(nr_node_ids) * sizeof(long);
> >  	bool compat = in_compat_syscall();
> >  
> > +	if (maxnode - 1 > PAGE_SIZE * BITS_PER_BYTE)
> > +		return -EINVAL;
> > +	copy = ALIGN(maxnode - 1, 64) / 8;
> 
> Nit: Not sure this move was necessary but I guess we can skip some
> unnecessary calculations? (But maybe same for nbytes?)
> 

it's just code cleanliness.  compiler should produce basically the same
code tbh.

-- 
Gregory Price (Meta) <gourry@gourry.net>
