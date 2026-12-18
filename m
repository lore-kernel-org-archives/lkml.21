Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585228;
	b=OG+oBB2JTj9g6IiHUqryEcYiHsQRyEFjuOrKPfs5/n1NvvkHm+Ii9clyBV0VzER1k8/S
	 O4P6vxcm7yndIxDElJ2lA0aBfZQtbiHMsrjOHZcANf3Fp37CSN43y+fCbAqgFu8PUYua9
	 GSF8quZyMmK2XoMJAkOTizT8poM5mDfrP740Jra9m7dag0taF3R3VsaTHWgS70uWgMkrP
	 04lrRO/nWRZRN5fRH4vhVM18rjvWxNL+QVtaHFFbglOwsUwli9xC5WBURk6+ZeoK42Ngo
	 Ag+4KZtMNBtjAVgGyO4sROYJw9QLxt3r4JxVTutdnuHeXqrMIQs7V4jLv+wJ11YCqAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585228;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Cc:Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=opK6KF6Foej8ZTGuqtdCcNrFk5O7N9wzZ2pjJ9cRBys=;
	b=TuP5oCB0bsHpvgkW4B/CSlY91xs7DGubAYfBosJAN+YJwqDTj6RU+HDFEDqjsQ3sfSok
	 Jy8v6SfGoJGACFMTI78A+JRwFtpk8pjrzWQJrmJbAp01da/9i5Auus/cPoBx4y6/JqvWt
	 7nd/8kSoQ3N/rYOBPpQVy96O8Ggb8o383bh54elb1SWpRJbScwMMlV+H80k8M+ErDnuc/
	 uu6axZBR5fpHh0v8Rs7XrEipKz8BuNMeBEzlWWQ5cLyKvXFfY6bmnOx2m7IZElE3Ij1yO
	 TrAZN3YcbHvLbXkkZS6uTkamxfi0I3ctiyTLQ8zWcUNdNaC5g/DlApeVd4iJG8+B0yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=NlVW01xA;
	arc=none smtp.remote-ip=95.215.58.166
Received: from mta1.migadu.com (out-166.mta1.migadu.com [95.215.58.166])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4325606A686
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:13:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4325606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=NlVW01xA
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=opK6KF6Foej8ZTGuqtdCcNrFk5O7N9wzZ2pjJ9cRBys=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797585226; v=1; x=1798190026;
 b=NlVW01xA69d+MKrTfUOQvXz4c/z8+g8F2OBBju4OHdRlem4EJ8TxVzNI9/n+TQqCjf2qBMRG
 JfchuiviUtS63YJ9vs8Ps99EdlO14+BkX1xFTg/7YOJC3jCr/FhvPVneqTi79Prq/JYH8VAfqcu
 hiIBrUVecpBPEBoZXlfnNhQs=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 1a947ab31507cc76;
	Fri, 18 Dec 2026 09:13:45 +0000
X-Mizu-Trace-ID: 1a947ab31507cc76
X-Migadu-Flow: FLOW_OUT
Message-ID: <6385bf21-cc24-413a-86d5-217580ec8144@linux.dev>
Date: Fri, 18 Dec 2026 17:13:40 +0800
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
Cc: cui.tao@linux.dev, Justin Suess <utilityemal77@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 Alexei Starovoitov <ast@kernel.org>, Josh Don <joshdon@google.com>,
 Barret Rhoden <brho@google.com>, Hao Luo <haoluo@google.com>,
 sched-ext@lists.linux.dev, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] tools/sched_ext: scx_flatcg: Free the stashed
 cgv_node on cgroup exit
To: Mahdi Alizadeh <alizademhdi@gmail.com>, Tejun Heo <tj@kernel.org>,
 David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>,
 Changwoo Min <changwoo@igalia.com>
References: <20261216200145.99303-1-alizademhdi@gmail.com>
 <20261216200145.99303-3-alizademhdi@gmail.com>
From: Tao Cui <cui.tao@linux.dev>
In-Reply-To: <20261216200145.99303-3-alizademhdi@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, Mahdi,

在 2026/12/17 04:01, Mahdi Alizadeh 写道:
> Take the node out of the stash and free it in fcg_cgroup_exit() before
> deleting the element. Also drop a node found in a fresh element in
> fcg_cgroup_init() instead of failing: try_pick_next_cgroup() can still
> put a node back into the element right after fcg_cgroup_exit() deleted
> it, which the commit above mentions as parallel users recreating freed
> fields.

What prevents try_pick_next_cgroup() from putting the old node back
after fcg_cgroup_init() has installed the new one?

If the stash element has already been reused by another cgroup, the
xchg would replace the new node with the old one and still hit the
"unexpected !NULL cgv_node stash" error.

I checked that disabling the CPU controller succeeds while flatcg is
running, so the cgroup itself can still be around when
fcg_cgroup_exit() runs.

I haven't reproduced this race, though, and it appears to predate
the patch. Am I missing some synchronization that rules it out?

I also tested the mkdir/rmdir reproducer with empty cgroups. Stock
flatcg exited within seconds. With the series applied, it was still
running after 1200 cycles.

Thanks,
Tao
