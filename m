Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798826504;
	b=KMBUROLN5fYI7DX4ybtgWLG4bGZTBu95M8ff/4ULVWqQFBxYG3Xqf0ODO1N6Trd4p0ws
	 X0Y2vg8setsBuLtBO77teKsg77m37/gmLiPl/PvteI1/hTSYbLC8XwvtUq4wmA3n65DKo
	 5MieFj2QR3jsIs91w9hnc0LK+JqBZRITeAv6Fs5jKjjNbkPl1rlQZr1PQS6MPad3ivQhH
	 nQAH38ux8J9Os0HSw2zjjk7/l7v8HqeLC5A3o/6X17zEt3Mrx/NZ5bTkFUHtaiWsOt8Ls
	 KS1xqxyMzZNX5kcRht6vDonZmd62nIj1u3NZ7vdhHro/nG1PDrGz1bsZuLNMrPNeziw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798826504;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=V286j627QRBomiKYKZsT96j2YLyoffC5DofhElggQlE=;
	b=uCOGHIxHdbGsKBFRo8khdPV8q/UodqHz2q9U/8mQfjt0H/bA5XMnx+wfV59pxULWQ56f
	 FIw1Y1s8M+L7xqPcFiPPXsmffh1NxyQgFto8Yn++uBQk9MtoXLdqeOvfd+fYKSXoqWYiK
	 0JhlDITZ+b3yDoHf5njr17owqkEUAJC3TFtF/dj4yqMYw2EU7LiGViyaiXxonoLKPuHLT
	 rbL2dn8L+7yA7dybpuYM30gB9csRyAswTy++2yFElw9OgQGMxCg7wf/ctXZ3Hjs6TSM2z
	 gF3/VjZBLnd3QG1ZsZDHKSmcpPUZ1sE2kMX1fF8PLEX1EuQO0js45hrhHVOfWc7gpgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Gn+5FDHJ;
	arc=none smtp.remote-ip=95.215.58.39
Received: from out-39.mta1.migadu.com (out-39.mta1.migadu.com [95.215.58.39])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 650F8606A683
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 18:01:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 650F8606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Gn+5FDHJ
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=9Y8ikfGfZ5GooscWSxk4lju2H8QzQszTP8Vn2XvhK9Y=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798826501; v=1; x=1799431301;
 b=Gn+5FDHJm70jxha5VjtmMAfCpRftWPLw3igOjgQVZqutIxnaAy/4+fU+d01Su6CqTozCX66K
 vZycO+SM8bNSZBa3xHQWIs8GdMMlhnCRhUDbdFKAQ90SC1Um2XeIW3xnkcorMh0Laa+pY7WqWdT
 xMT6TBTeVodjelbyk9p9UxV0=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id ee22d644487e7084;
	Fri, 01 Jan 2027 18:01:41 +0000
X-Mizu-Trace-ID: ee22d644487e7084
X-Migadu-Flow: FLOW_OUT
From: Bradley Morgan <bradley.morgan@linux.dev>
To: Kees Cook <kees@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Mateusz Guzik <mjguzik@gmail.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Bradley Morgan <bradley.morgan@linux.dev>
Subject: [PATCH 2/2] fork: drop unused tsk from alloc_thread_stack_node_from_cache()
Date: Fri,  1 Jan 2027 18:01:32 +0000
Message-ID: <20270101180132.2483710-2-bradley.morgan@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270101180132.2483710-1-bradley.morgan@linux.dev>
References: <20270101180132.2483710-1-bradley.morgan@linux.dev>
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

alloc_thread_stack_node_from_cache() takes a tsk argument. This is
useless because the helper never uses it, so drop it from the helper
and its one caller.

Signed-off-by: Bradley Morgan <bradley.morgan@linux.dev>
---
 kernel/fork.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/kernel/fork.c b/kernel/fork.c
index 00d5595d58a37..2a2ff1549b272 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -213,7 +213,7 @@ struct vm_stack {
 	struct vm_struct *stack_vm_area;
 };
 
-static struct vm_struct *alloc_thread_stack_node_from_cache(struct task_struct *tsk, int node)
+static struct vm_struct *alloc_thread_stack_node_from_cache(int node)
 {
 	struct vm_struct *vm_area;
 	unsigned int i;
@@ -336,7 +336,7 @@ static int alloc_thread_stack_node(struct task_struct *tsk, int node)
 	struct vm_struct *vm_area;
 	void *stack;
 
-	vm_area = alloc_thread_stack_node_from_cache(tsk, node);
+	vm_area = alloc_thread_stack_node_from_cache(node);
 	if (vm_area) {
 		if (memcg_charge_kernel_stack(vm_area)) {
 			vfree(vm_area->addr);
-- 
2.53.0

