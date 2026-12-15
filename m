Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350373;
	b=qgcxy2Ne+pzn/QMKS7hJMIzPtVkpXbg04DOR0dr2Pnl4VsL308rURuTTpJlzxWKpdSG+
	 88/4LhiRj0Yru7AkeGnkHyN0YYoz/j15KtG5SPzxPTd5G1Jcfa7DYBnDt7C89PwTik+hT
	 aOz6c9GX+tbruWDOBthSZwIH3ANLY+w/G4a2FgQ2LOn6HHs7MiszijdJeXspQAEwMk0wG
	 G39uKuRoK88uxQHlFtapz4ShYpSHcOUKd1zfu1bX5PbBBAGpk3uVBfJmrHRaYoebAkrHw
	 K4KWw25sEc+Eo3qdV+tqkQ8q2gG423rfPtujePtVmAOYqjy0JKkAL88Si3c8DjIUsNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=tuSwrZ61WglyUaXln+JMX4zbBC17O6W1FwOIa6/n4R4=;
	b=MWySjndUMdAiPeL77oWHiF7G15VCQMNOhLx2Rq7Wrg2Q9WwkmbYbKUjW4hV5b+xppvXJ
	 sIN+opemXOOLC9z6I1RdUU3AeS9yaJ4Z7pOXMJPuEjNRpWKZEg+ggh3NoLHV+yTldQDf6
	 I+8Ai0FneHk/qFn20Y//s0nCKQclsaDCS5BGRwdOvqMTdgSuok54h7lzZCyP5CTlhyrL3
	 uWdVK+YarFHfb9n/LC9Nq8VHf5zPwb69u03otP8kZvAfqpoNynH/UKOJRVaNF8IHNGsfl
	 s2fcm4s84rli9RycIMr3APX0WkyTvDKWgali0+2THozP4sr+uxzCBTi12oDE7LzFE8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nlcUXgpA;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2F15606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:59:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2F15606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nlcUXgpA
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-3874cf7625cso1257013eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:59:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797350372; x=1797955172; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tuSwrZ61WglyUaXln+JMX4zbBC17O6W1FwOIa6/n4R4=;
        b=nlcUXgpAgIG68a+n1bE1fwwUZ9w4NYx47zV9KG8C7WttmRCVzzP6nWhwWbJWP2Dz9d
         H8MI2F8bLhhk8yDKFJ69VdSaNHfDcP4RH/tLyvB60FudXZu6B6oUjCPbL/AXitTQ3JXH
         8RMRAgQfWXD1QGG+YkEzDqJIsqx0reeXV0OVNSkPHJ7f24rvlrDGPPX5mKvU7LdbTX6R
         G5z/uZtIgt77iShlqZLqd9rrowJFoMcof9qD4GSXYn9bjWESP2ysMlqragTjIeEBlKNE
         AiZHVC26smRCNQABjleHe8l3loafwgf63KUcD5eMdhIt6ucNq4xtytBafq2MKqyrnxEO
         wgwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797350372; x=1797955172;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tuSwrZ61WglyUaXln+JMX4zbBC17O6W1FwOIa6/n4R4=;
        b=diwhdcr3Yo1dJ1/2jTqAaWiptJVL3GGNSBwvRfH4O0qSE2PQWvn4Y7c48RxdCKVC5X
         gFOfdkCwoqwTOjKmIfT+j9mjHd8tEO2viduTdeR/f/dojb/nk6Fq90hfs9cHNyciZPGy
         e535/LqltQP9yw0cdV9BZjWrkyUZKicq50mD1kIs/KIBPUFpHqmGE+NX05Iu5ApvNM/8
         m7OPiAxwYTvzQiKVhWSt+b4DqG9xG8zyW98xyjeDADBau0Om4uHlx0hegF8WOlSZeGOT
         XC3dSSSrdc1OyxlsWchoa5wxRQPgB8mwrUh+yRdAvzeYTtX5R2ntMCa+cwFSLU2Vvk0N
         Gi0Q==
X-Forwarded-Encrypted: i=1; AL+hErFwUYZlQ7Z7PsmCz6cxfksOUhmwRBruTjjip6njcAJ22JHg9sxZSFTNQI8caZBXGUJNqar9NQPjlNrfKPw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHn6htbYHmPgPi/+nFfy6wm//5oIJWKOyL35fIJQEtN391qUQx5
	F0ctBn+yRc5QEBgJ9UVIEIOJ55iH9YQnaWhg59an3DX1bnCtOEcvHVhb/GuH9P06
X-Gm-Gg: AZFdTZe9u0Btv625nmpyvEBfYzlhgb502JijJI2P0vgAJ21xOkUk8MTeYGUUjZR58IR
	9tsI0wZA3BXDH+RHyzl4lx2M6osWme4rZvJRi0IFdK3GoH2hZXOUsZsnTAWdscF6XFi4qxif+Qi
	iLS2E/f8Gc3gN8EHtDaBThRHS9bdn73zszFjylbLvzi/1cbJRjCodL0xoJM2Ri7ftbY2FB5rTBa
	WUQFyfFSGaURorbnPqe7SwM5V+nUF3KyjFUe7ArokYePsDpJGDa6J5UOfNiT4LlOnCIn2aOZIAb
	K6AzWU45Y5fhLnEQUzn1VsBSyDTMVPZVMv1w532Zj/+ztBuP1A4C4fXt4aQONbhtx+cuMTrQIa+
	mU/hhPb1ozXUQ4r6IvUHw5DxGSQzfNu6WjawRL1J6L5iNtk82Piqp4zJLAayRPMqgpEdlr5v+LN
	lYwXxj5TWO07Jfof94QJyLUFYKrON5MYzpzu+1GTLeYItSMHQXa1YbXduInooK4BqW6ToWsWVQY
	+pdynLyLAA7T1m91g0Vj+9ZxOi24e69vMXmiz//ndNNqN+u6MXLraTGeMpxXJEVzo3tepu6BvD0
	n3Plp4iSGRDit7ZKLeclwV0ejgUUxtE1JT3p3iC1BI4wpg0BK3vcgO0wWCsJwLs=
X-Received: by 2002:a05:7300:80ce:b0:389:d38e:935 with SMTP id 5a478bee46e88-389fc964ccemr12073888eec.29.1797350371690;
        Tue, 15 Dec 2026 07:59:31 -0800 (PST)
Received: from fedora ([177.73.136.69])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cdbf8sm5289434eec.6.2026.12.15.07.59.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:59:31 -0800 (PST)
Date: Tue, 15 Dec 2026 12:59:26 -0300
From: Pedro Demarchi Gomes <pedrodemargomes@gmail.com>
To: xu.xin@linux.dev
Cc: david@kernel.org, akpm@linux-foundation.org, chengming.zhou@linux.dev, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, deliran@verdict.gg
Subject: Re: [RFC PATCH] mm/ksm: use checksum to speed up page comparison
Message-ID: <ayFPL1YcNKscI7vK@fedora>
References: <89e64c5d-f317-413e-9fa3-9b7e0a7f0f5f@kernel.org>
 <20261214021439.204482-1-xu.xin@linux.dev>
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
In-Reply-To: <20261214021439.204482-1-xu.xin@linux.dev>

On Mon, Dec 14, 2026 at 10:14:39AM +0800, xu.xin@linux.dev wrote:
> > >>> Configuration:
> > >>>
> > >>> echo never >  /sys/kernel/mm/transparent_hugepage/enabled
> > >>> echo 1 >  /sys/kernel/mm/ksm/sleep_millisecs
> > >>> echo 100000 >  /sys/kernel/mm/ksm/pages_to_scan
> > >>
> > >> Given that the default is 100, and sleep_millisecs is 200 ... and it is known
> > >> that frequent scanning is harmful for performance, what is the real world impact
> > >> in common setups?
> > >>
> > >> IOW, do we even notice / care?
> > >>
> > > 
> > > As described in the KSM admin guide [1], the default values for pages_to_scan
> > > and sleep_millisecs are intended for demonstration purposes rather than
> > > production use.
> > 
> > Well, I argue that
> > 
> > 	echo 1 >  /sys/kernel/mm/ksm/sleep_millisecs
> > 	echo 100000 >  /sys/kernel/mm/ksm/pages_to_scan
> > 
> > is not for production use either?
> > 
> > > 
> > > At LPC 2023, Stefan Roesch described the use of KSM in a production workload at
> > > Meta [2] and presented optimizations such as Smart Scan and Advisor Mode, both
> > > of which have since been merged to reduce KSM's scanning overhead.
> > > 
> > > This RFC proposes a complementary optimization. KSM already computes a checksum
> > > for every scanned page to identify frequently changing pages and avoid
> > > unnecessary stable and unstable tree lookups. Reusing that checksum as an index
> > > into those trees can further reduce lookup costs, lowering CPU usage without
> > > changing KSM's behavior.
> > 
> > Yes, but the change is not completely trivial, so we better make sure that the
> > change is actually worth it in practice.
> 
> In our small embedded device use cases, we actually configure KSM in a similar way.
> The goal is to finish 2 full scan rounds as quickly as possible and then stop ksmd.
> On embedded devices, we generally don't want ksmd running continuously in the background;
> instead, we trigger it during specific windows (such as off-peak hours) and expect it to
> finish scanning rapidly (e.g., within 1 second). Therefore, this patch has strong
> practical value for us.
> 
> As for the patch itself, my main concern is whether the union overlap between the
> checksum field and struct list_head list is completely safe.
> 
> > pedro@fedora:~/tmp/linux$ pahole -C ksm_stable_node ./vmlinux
> > struct ksm_stable_node {
> > 	union {
> > 		struct {
> > 			struct rb_node node __attribute__((__aligned__(8))); /*     0    24 */
> > 			unsigned int checksum;           /*    24     4 */
> > 		} __attribute__((__aligned__(8))) __attribute__((__aligned__(8)));       /*     0    32 */
> > 		struct {
> > 			struct list_head * head;         /*     0     8 */
> > 			struct {
> > 				struct hlist_node hlist_dup; /*     8    16 */
> > 				struct list_head list;   /*    24    16 */
> > 			};                               /*     8    32 */
> > 		};                                       /*     0    40 */
> > 	} __attribute__((__aligned__(8)));               /*     0    40 */
> > 	struct hlist_head          hlist;                /*    40     8 */
> > 	union {
> > 		long unsigned int  kpfn;                 /*    48     8 */
> > 		long unsigned int  chain_prune_time;     /*    48     8 */
> > 	};                                               /*    48     8 */
> > 	int                        rmap_hlist_len;       /*    56     4 */
> > 	int                        nid;                  /*    60     4 */
> > 
> > 	/* size: 64, cachelines: 1, members: 5 */
> > 	/* forced alignments: 1 */
> > } __attribute__((__aligned__(8)));
> 
> To Pedro:
> 
> Could you provide a deeper analysis on the safety of this overlap? I will also
> take a closer look on my side.
> 

Hi,

IIUC, there should be no issue with this overlap, since struct list_head list
is only used when the stable node is part of the migrate_nodes list (i.e., when
stable_node->head == &migrate_nodes), whereas the checksum is only used when
the stable node is not part of that list.

Furthermore, in cmp_and_merge_page(), the checksum is recalculated whenever
the node is in the migrate_nodes list, avoiding any potential conflict with the
overlapping fields.

Thanks Vladimir Vdovin and Xu Xin for taking a look at this.
