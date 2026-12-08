Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.234
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796697049;
	b=YKX0jT+L43MQF+/eRPahdAMA0pR1GNR69oMo4XyUfEvT1q6brCZ3aXLWeJvI9YUMeCpY
	 UT602DZXGjCrwZQDE6cuFUkqLca7RGAhh6Gn5ulnceZ4Gu2WEJGHJ5MXnPFc26+KE4Wx4
	 nKEE3ekfnjajTXwhoFGU8HWfHcmQx8HXOaTTloWi9xJwPFqZzrJvXGEU4RcYlky7mGJOy
	 P/bdApcYWRljHh1lJ/2t4eJu0WludQvQZxK6soDf+WimmQOY6vVWI/ALktIFtIb6zMxsp
	 je+2g8Gc/4qOC2pMHILjm5eUiZN2M6A8GcSYpDEBJvgvID2qaoQgiXzWFU4fx4eQO7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796697049;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=nYNp0Porsux7HsgIWSpL2U32V3/H5TlKXCpD+SGjmms=;
	b=43mikzNzujrFFIrNGGRzPRF+RRnzf2z+NJTbvUqyGcZ3UTTZtqbl04EOQPBRgabCpXYd
	 U1rA54m05Th6CdXbNzzLwxbe7XPL3qKJsQ93oaffbSmch6fZLgSwLxkhDgKH6fta5IQbq
	 VncdzNtfa2We2CSK06mvWhaIWKFa3g5qVnFQoHf8uiJ0DG9rcd4dWrlo1IZY2yBML9e0h
	 JhzeC2Fwiig1wPGbh4Gb8cf3MWVROk7iASAIRDUcyzev3gVXjuChkRSZ/JnJwn/4f/47I
	 02Oj+sXpb9DHIBa8SeZJwaXyes9oaN7djrFOmBhC2hHSbs/qLkETW0itJpw2yhAv0lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fTRMMJbz;
	arc=none smtp.remote-ip=91.218.175.234
Received: from mta0.migadu.com (out-234.mta0.migadu.com [91.218.175.234])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E664E606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 02:30:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E664E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fTRMMJbz
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=X5j+WIjR5LPuMfnlJwpiUHlUweWZ8S+wL4bxw582bpM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796697046; v=1; x=1797301846;
 b=fTRMMJbz7renL8NFbTPR1tbT63ypgBqKloAB8zutk4Hn6Xi6qdIY4HM4LE3tJvHY4ZVfLA6q
 xAV5bx9CldC8R0pkR6BXlSyFjJGQax6Cb3v6piv1iiA/Ml1lbwThVVTIKun73zIJzMRprrc1J85
 tn5HKPQW+fzPCiY2fw8EUSGg=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 1cce0eecd0494507;
	Tue, 08 Dec 2026 02:30:39 +0000
X-Mizu-Trace-ID: 1cce0eecd0494507
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
To: Zi Yan <ziy@nvidia.com>
Cc: Qiliang Yuan <qiliang.yuan@linux.dev>,
	"Gregory Price (Meta)" <gourry@gourry.net>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Mel Gorman <mgorman@suse.de>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Valentin Schneider <vschneid@redhat.com>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	Kefeng Wang <wangkefeng.wang@huawei.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/8] sched/numa: Placement signal for memory that NUMA balancing cannot migrate
Date: Mon,  7 Dec 2026 21:30:29 -0500
Message-ID: <20261208023029.3779574-1-qiliang.yuan@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <CE04EB11-F03F-4C45-A5BC-F6950AD2B9C0@nvidia.com>
References: <20261206-feat-numab-series-v1-0-2af21ad24718@linux.dev> <314B1CAB-97D6-4783-87A4-2069EC03A0D3@nvidia.com> <179666043235.2841792.13416252302668729373.b4-reply@b4> <CE04EB11-F03F-4C45-A5BC-F6950AD2B9C0@nvidia.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, Dec 07, 2026 at 12:34:14PM -0500, Zi Yan wrote:
> On 7 Dec 2026, at 11:20, Gregory Price (Meta) wrote:
>> On 2026-12-07 10:13 -0500, Zi Yan wrote:
>>> It is unclear to me how these “counted as faults” accesses can guide NUMA
>>> placement. It sounds to me that these accesses are used to identify
>>> tasks for your NUMA placement policy. Basically, you are trying to
>>> 1) identify which tasks are accessing DMA pinned memory, and
>>> 2) place these tasks based on their preferred node. Am I getting it right?
>>
>> My read of this is that since these pages are ignored, the preferred
>> node becomes the default placement for the task.  If these pages had
>> incurred faults, it would have migrated the tasks because the accesses
>> are highly concentrated there.
>
> OK, it matches my understanding.

Yes, it is about CPU placement only; nothing is migrated.

The samples do both of your steps. Counted into numa_faults[] like
hinting faults, they make task_numa_placement() pick the node of the
pinned, hugetlb or DAX memory as the preferred node, and the existing
preferred-node migration and numa_group code use it unchanged; that is
the reason for counting them as faults. Patches 5-7 then mark the tasks
whose samples mostly hit such memory, and keep NUMA placement and load
balancing from moving them out of the lowest NUMA domain around that
node, since their memory cannot follow.

>> this seems... reasonable.  Though a lot of the sashiko feedback is
>> essentially "this is a highly inefficient way of doing this", which
>> a brief look at the code seems to reinforce.

Agreed, the sampling walk does more per PTE than it needs to, the
mmu_notifier_test_young() call under the PTL in patch 4 above all.

> Maybe we can relax commit 03aa8e4f2732 to still allow faults on these
> DMA pinned memory and use the faults only for task placement.

For pinned anonymous memory that works in principle: drop the
folio_maybe_dma_pinned() check in folio_can_map_prot_numa() and skip
the migration attempt in do_numa_page(). That avoids the wasted
migration cycles 03aa8e4f2732 is about, but every scan period the task
still takes a hinting fault on each scanned page of memory that will
never move. Testing the accessed bits from task_numa_work() gives the
same per-node counts without changing the PTEs or faulting. I have not
measured the fault variant.

It does not extend to the other two cases:

- hugetlb: task_numa_work() skips hugetlb VMAs, and there is no
  prot_numa path for hugetlb, so hugetlb_change_protection() and
  hugetlb_fault() would both need NUMA hinting support.

- DAX: vma_migratable() rejects DAX on purpose, "DAX device mappings
  require predictable access latency, so avoid incurring periodic
  faults."

That is the regression Gregory is worried about as well.

-- 
Qiliang Yuan
