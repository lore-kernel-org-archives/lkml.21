Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796697249;
	b=Nnx6Y9pDfqGXY+Ou13AN492j9T1ork8nk1w9dcAUy+vqPeKTzK6eL+cffk4YjvVqLfQU
	 M7WU1mShvKrDMy6WsMTGIlNndoVZXCqSj5dHBpk5ug3ySPgyyIfPPpVjURg67Ay+pAHpc
	 mNS4/iCJdkRX62HVAUzBxpfzA0MguscYpbYsJxmzSHOaOP0jboI5BhE4FkwDf8bMqQAQm
	 66lnIkn5ZkIYU6mQqoCxb3+vLiE4nAVwT7Z4WqtPUx6K98fs24dbN5kp0wjlHro4I5w+f
	 83b46cQnnB6zkH8W0TM3k/i3eQw6IiZ01kAdcpPAd4gBTiYjfkFuhn8nm/0Ns5HOGzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796697249;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eE4rbZ30Fj9V4nflJU4pyKJgyzn6gXG7vArpd7/XALg=;
	b=EUVUoWWeN5lboyViV7Xvb4hH+HYU0XMc8D13jjfl5eJCn44aYEA3s6OQXeBdNwRYFZJ2
	 Tgtwu4GgWfNo6FJI333mOqL/8QfrG/pzwO0eBDZAwATNsOZubq7ylH3CP8ucyo1kHdUyU
	 Hx0862xKENNHJvvGQB/U3PR/WJ2i3cQ9PVSplQef6x3u9HN/pCKtAs+4Gy6n1LakINdAt
	 tDLgTB8HGwF7HRJKzda6cZ5ysD715MQ4wosTd/ckRbamGW0szae2EqNSvrSAVB87iWBTX
	 Aoo0XW1pquNsxHTeC5x5ncvILkvzbeCs5Sk/VjfEUh9Sguae1qbuYW1c8y29YqthBaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=NSuoZSDI;
	arc=none smtp.remote-ip=95.215.58.181
Received: from mta1.migadu.com (out-181.mta1.migadu.com [95.215.58.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92B35606A686
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 02:34:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92B35606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=NSuoZSDI
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=mv/0Va2qH04jtyF49KSbZDRHUtGrOO5X95kjbhBuGX8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796697246; v=1; x=1797302046;
 b=NSuoZSDI8dnIHoxm3zhJSsu9YwCHrVv+L0IbTDyNd1go+oEyFP6F0mb7gswNMkuPhNMn0vSa
 hcEC6NBzZX/foO0shmD87B926a+jSvqSCV99QReZr7euPECpHVlcn+aRlAN4QG4AmT+xLGb5RVb
 IgBQp6uUFYo2STa9XbiPi5j4=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ce80e763e33370f6;
	Tue, 08 Dec 2026 02:34:06 +0000
X-Mizu-Trace-ID: ce80e763e33370f6
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: Qiliang Yuan <qiliang.yuan@linux.dev>,
	Zi Yan <ziy@nvidia.com>,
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
Date: Mon,  7 Dec 2026 21:33:56 -0500
Message-ID: <20261208023356.3798598-1-qiliang.yuan@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179666974051.2841792.680661504294918838.b4-reply@b4>
References: <20261206-feat-numab-series-v1-0-2af21ad24718@linux.dev> <314B1CAB-97D6-4783-87A4-2069EC03A0D3@nvidia.com> <179666043235.2841792.13416252302668729373.b4-reply@b4> <CE04EB11-F03F-4C45-A5BC-F6950AD2B9C0@nvidia.com> <179666974051.2841792.680661504294918838.b4-reply@b4>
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

On Mon, Dec 07, 2026 at 01:55:40PM -0500, Gregory Price (Meta) wrote:
> On 2026-12-07 12:34 -0500, Zi Yan wrote:
> > Maybe we can relax commit 03aa8e4f2732 to still allow faults on these
> > DMA pinned memory and use the faults only for task placement.
> > 
> 
> I'd considered the same, along with DAX mappings.
> 
> Although that might cause other performance regressions.
> 
> There's a lot of space to introduce huge regressions here.

Agreed, and that is why the series only reads accessed bits: no PTE is
made PROT_NONE, nothing faults and nothing is migrated.

The scheduler side is where a regression could still come from. The
samples can change the preferred node of any task that touches such
memory, as hinting faults would. The new restriction only applies to
tasks whose samples mostly hit memory that cannot move: they are not
moved out of the lowest NUMA domain around their preferred node, and
within it they are balanced as usual. In the cover letter runs, copy
loops over that memory, which want bandwidth rather than locality,
change by -14% to +0%, and hackbench takes 0.957 s against 0.959 s.

-- 
Qiliang Yuan
