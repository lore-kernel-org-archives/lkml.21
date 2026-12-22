Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.167
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972074;
	b=w5lGizx9y0iurYxwPljY71LHmJQRNd2XRsN3FSwWNDKD+cQIW6GzKo7CkHxOc430av5v
	 JqWOh3e+fmABgSOLZySgkPmIgGRCbrBsl/BvixcwCJPZMf8kCgcd0Osd7QoNsYF0fGVkY
	 4Msd9N+PLl/27QoygW5hNfL2qvpAuYntTGtSsPqRFVevGuIhYpuuQSLLPsvNsZbDJCKFi
	 YmCClYXb+6jetilXaUH3XfAmlEObmv8s+hZPPUjelImmrwvH/ndixboo9z4z2EcJzR0HI
	 k66LB+EbqREEM/St1ei3WfNM1Fqk8Oq3qWjQC72yj8UQVAqVukGvflxbxlWTPhsBaoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972074;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=KKLzuD26wZbkj+ivU1nmpUWegfBrlQoCuE0iadI76i8=;
	b=nkqzkdPtMM4iqsCI4jCS8Rt+zq+IuTBGyp/CfIMeAH5GKXx0AplHENbHsN+D/g2hVPH6
	 lRkhHq1gMrsRQ2i7qkwyQ19LQiWf8/P8nfB79G8aGrQtFLH23k+TA0X2ZR150+RUH2+7m
	 6An90MMXLqQUVlc5BWuz9A07Qj/3PIt4pFFIA/10b28gLp5zcw2u7Acp1F7H8te9vtR5M
	 YzaQWP5nBsLKbft5/CneV8cUvaSRMLHrU0Dh3HU73Rr3g8LVPfO3nu229wN3BhRSTH3gp
	 m5PPT2zVA+Sps88Mxw5eexrh6PLRjao+uOGYEc2AV3kgUqtfnwPSy3GG4JDEJ7l92IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JZFbg3KA;
	arc=none smtp.remote-ip=91.218.175.167
Received: from mta0.migadu.com (out-167.mta0.migadu.com [91.218.175.167])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F813606A338
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 20:41:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F813606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JZFbg3KA
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=CGusTMcWL6nIY12rthAriChYC1PMCH6e2p3d7sTHvc4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797972072; v=1; x=1798576872;
 b=JZFbg3KAolrBCwXHld4+jNgAgSs0tinz2MQasmdcFY1jZQUc6c1YFIHWVbtwT880LM9KR83E
 n/cPn1GlFaqdK32IEEMi0azjdFKG2KFI1mdGgBw9/pdyS5+L4XnmienqoPCISY9bui9wlkirF/5
 v0sSbhbnCsM7U7q595Y7HQk4=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ea0ad56b1f96031f;
	Tue, 22 Dec 2026 20:41:12 +0000
X-Mizu-Trace-ID: ea0ad56b1f96031f
X-Migadu-Flow: FLOW_OUT
Date: Tue, 22 Dec 2026 12:41:06 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Tejun Heo <tj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Koutny <mkoutny@suse.com>, 
	Christian Brauner <brauner@kernel.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Muchun Song <muchun.song@linux.dev>, Jan Kara <jack@suse.cz>, 
	Matthew Wilcox <willy@infradead.org>, David Hildenbrand <david@kernel.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Zi Yan <ziy@nvidia.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Nico Pache <nico.pache@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
	Meta kernel team <kernel-team@meta.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-btrfs@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 0/7] memcg: effective high limit that avoids
 isolation issues
Message-ID: <ayrgIugb_TiOEfjc@linux.dev>
References: <20261122024737.2741569-1-shakeel.butt@linux.dev>
 <e151448509b02bacf3661be14d6539cf@kernel.org>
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
In-Reply-To: <e151448509b02bacf3661be14d6539cf@kernel.org>

On Tue, Dec 22, 2026 at 10:31:59AM -1000, Tejun Heo wrote:
> Hello, Shakeel.
> 
> On Sat, Nov 21, 2026 at 06:47:30PM -0800, Shakeel Butt wrote:
> > This series is a first step in rethinking the memcg high limit around
> > isolation. It makes memory.high enforcement asynchronous (to
> > allocation and charging) again and keeps it effective for large calls.
> > The task handles the overage on return to userspace, and also inside
> > the operations that can charge a lot in one call, where it holds no
> > locks or only the locks of the file it works on:
> 
> I generally agree with the design. I'm not too familiar with the mm and fs
> code that the hooks go into, so please read this with that in mind. Note
> that sashiko found an issue in the filemap_read() hook in 3/7, which looks
> valid AFAICS.
> 

Thanks a lot Tejun for taking a look. I will resolve the sashiko report before
sending the non-RFC version after 7.5-rc1 is tagged.

Shakeel
