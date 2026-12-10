Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796929742;
	b=15HK9hSP1NfiLFDWPCj2YzmG3K4XDs4T4fWfTeLVMOqMy1Z0IwZtd30/gQT3hocem/+c
	 TIsrT4Htm8RTI7vwftyLSCKiw1iDMts5xWqHYJOUdRy4f7RDIWa+y6TZ0tVR4nQUhY/Yj
	 NU7Y/OcfOMmt72ew4uFoo0D8bkrJl2kxIOwX6ZGnzEC6hqTFlqlI5kcHUdscIELbMzniS
	 0bB/6kWCT3pdqG7IWmTOhBMAUzGNjuLzw/TAjAkBdMxwb2LWe3EjwPVffcJTlV+xJUKpy
	 ojVoGog4aHxyWL1/d+jhm/dsO4GliALlQC3MH6jhUNMEynC6N/INQ+G1QRSnV3c2CnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796929742;
	h=Received:DKIM-Signature:Received:Message-ID:User-Agent:Date:From:To:
	 Cc:Subject:References:MIME-Version:Content-Type;
	bh=5gTXIkYNT8bBBZrznKLvEkrCab+5Srwy2Ui21KoT36k=;
	b=Vz400Xu1DcGHCuYAni2nny9BgQBVxejbM8tqIlMhFGffvOErCrauKOc16nmpFj/bZH1e
	 Jg6gxpnNHxhKONPSbN0Tanlp67GJFWgrEIkR4ls8B8E2LgeHO3nyBhMXPBDGjp8euLxU7
	 MysimWY53uK4mL7DiV7qP9EGzFTDjMDut5zeUT7GxzXaTSRwhALVJlUKjH4D2cqFuWhTk
	 HPOPAh7uJDShLApAMktFBlEQPsU34dVGYZsipYGRK9jizsLmUGk2wQst+F1bbVJNU4/CX
	 P5jZfqh2ty+irbhRRbjx0yq9ho+6xdu+dbtQF2T1KODnMAMr1I15VL4hBXTeOcS20/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mL7dxuxd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57C68606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:09:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mL7dxuxd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E51251F00A11;
	Thu, 10 Dec 2026 19:09:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796929741;
	bh=5gTXIkYNT8bBBZrznKLvEkrCab+5Srwy2Ui21KoT36k=;
	h=Date:From:To:Cc:Subject:References;
	b=mL7dxuxdHSisRQHV+ztDag/pWtuXq8ktE6cM4qsX3TMY7ojJGH1TGBEo85mz64PgL
	 imik7hC+1k6Pb/U1aBZ/+365b+GN3E3R9IoV6bKMNKOsbay0KorZRQZb53pEKckQ1y
	 uE/C2/N2PF1lDi9I2WqrDEzVxGR40fU1cSLQEpo2aa8goHVb5UsRFR+szzBgCJBP4W
	 3s/vmxLX8uthGao9KGuwEVW/Ti+Vs3Tpakn2K4+/3DCIhaJvvyA9LjfiPvpscMRn9J
	 ORBtIGruPQKSm4Cs3BK9qONDhHK7L6D70brXBqMwv0ZMXbTLAlHjbBv/VBIw/lkCyf
	 E6e4fnlJqVS3A==
Received: from rostedt by gandalf with local (Exim 4.100.3)
	(envelope-from <rostedt@kernel.org>)
	id 1xbjVl-00000004BDl-1BEH;
	Thu, 10 Dec 2026 14:09:01 -0500
Message-ID: <20261210190901.110837429@kernel.org>
User-Agent: quilt/0.69
Date: Thu, 10 Dec 2026 14:08:14 -0500
From: Steven Rostedt <rostedt@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Zhenwen Liang <zhenwenliang@google.com>
Subject: [for-linus][PATCH 3/6] tracing: Order var_set against the variable value in tracing_map
References: <20261210190811.689824017@kernel.org>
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

From: Zhenwen Liang <zhenwenliang@google.com>

tracing_map_set_var() stores a variable's value and then sets its
var_set flag; resolve_var_refs() tests the flag with
tracing_map_var_set() and then reads the value. Nothing orders these
accesses, so a histogram trigger on another CPU can see the flag set
but read the old value (0 on a fresh element) and record a wrong
user-visible value, such as a wrong latency. This needs two events
with the same key on different CPUs that are not otherwise ordered,
so it should be rare.

Set the flag with smp_store_release(), test it with smp_load_acquire(),
and use WRITE_ONCE() for the clear in tracing_map_read_var_once().

The problem was found, and this patch prepared, with the help of a
formal analysis tool we are developing that uses AI assistance; I have
reviewed the analysis and the patch.

Link: https://patch.msgid.link/20261205132441.3471472-1-zhenwenliang@google.com
Fixes: 2734b629525a ("tracing: Add per-element variable support to tracing_map")
Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
---
 kernel/trace/tracing_map.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/kernel/trace/tracing_map.c b/kernel/trace/tracing_map.c
index d7922f40dbe2..035527f991d9 100644
--- a/kernel/trace/tracing_map.c
+++ b/kernel/trace/tracing_map.c
@@ -71,7 +71,8 @@ u64 tracing_map_read_sum(struct tracing_map_elt *elt, unsigned int i)
 void tracing_map_set_var(struct tracing_map_elt *elt, unsigned int i, u64 n)
 {
 	atomic64_set(&elt->vars[i], n);
-	elt->var_set[i] = true;
+	/* Pairs with smp_load_acquire() in tracing_map_var_set() */
+	smp_store_release(&elt->var_set[i], true);
 }
 
 /**
@@ -85,7 +86,8 @@ void tracing_map_set_var(struct tracing_map_elt *elt, unsigned int i, u64 n)
  */
 bool tracing_map_var_set(struct tracing_map_elt *elt, unsigned int i)
 {
-	return elt->var_set[i];
+	/* Pairs with smp_store_release() in tracing_map_set_var() */
+	return smp_load_acquire(&elt->var_set[i]);
 }
 
 /**
@@ -121,7 +123,7 @@ u64 tracing_map_read_var(struct tracing_map_elt *elt, unsigned int i)
  */
 u64 tracing_map_read_var_once(struct tracing_map_elt *elt, unsigned int i)
 {
-	elt->var_set[i] = false;
+	WRITE_ONCE(elt->var_set[i], false);
 	return (u64)atomic64_read(&elt->vars[i]);
 }
 
-- 
2.53.0
