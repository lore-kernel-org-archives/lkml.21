Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935087;
	b=BWUABWjI1/gBWNHkoOdblrAJ3qSFzoszv7COw+/0iJww5g9g4MCQ/eRSLaU22V74qIkn
	 Nn0WDRSWjwNR5cLi4pELdAPmp07YeIqn0oL6bNG5G0V2uRuSdiA+ZokqC/ZQcdfj51/cK
	 v/mDlankU9E1byMFVvf/orhcLoigWkvbkl7e1JSpnsQ9auEEXuiF9SKViPz2X87vHFOsE
	 LSLoxc7mACv9mXZ3m4u0uwobgFUvXN37484eCLhaEa0dg9tyxu45Yy94xhOSeVo3fid5D
	 2vuZOb22GSo31sE5AbVXK7zyflhVxNuhrSo7jP7Mjv0cBxIj2L2IXI5w9F73kULwKnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935087;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FgTQ/LvyZ7vpRJUgMlsDRjbNduI35r9aZlFDvsHcROc=;
	b=M0ZLU5nb1l5tNuF/woiNjDDPNOhUZo3mlVflY3RpCbGgZFipr4Ev6SaEYdnj9chwVla+
	 SwGZmCfqVnUsoouhhe0hgs07aRrq3l2ygfy3ePNeNe4zvOVowVnwh4bQURn28V+lGbaic
	 WJLnVsq/6fkzDkXJSU88JD4v3NHByWdfHCdvkDbVAApYXcGiU6dQKju7UnhdCl1rHPXBw
	 NdkrGqdzxGXwt3IgwRxnT0P7C+Dm/P//Lik25qKDnrv5NxsnhSOrpXUumhFb3zd1ILOaw
	 3zvQTRgrxWE8OGLFgJLSTtJpTu2tA11AaSL5O3cYbst52bM2KhZgZkLQJa8S2IM2IWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="nBwDZJ/+";
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74CA9606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:24:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74CA9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nBwDZJ/+
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b59bcb3301so576639a91.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:24:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797935087; x=1798539887; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FgTQ/LvyZ7vpRJUgMlsDRjbNduI35r9aZlFDvsHcROc=;
        b=nBwDZJ/+sBtcmHd3IgPSQI2VzPhfwYiKLeK8Wk/35XfPEjRq5+KJynhe9knTU4+3Pt
         /82SJ0DevAavUdMm0Gwdbn/L2zCaRVAKA8ofyvojAzi7uq6hCn/tUempWUatB/iWIapG
         MmNzbpEVRLpTWU9tmEd6pzhL9EIumEva5cPuGFvs3sVXZq4DWJEwAQWDysBc8oanfXHv
         eBoC6EfodOWZ8yGt1eGhmECqzPDdi/mAXquwupczxt3yg63G2DvWbjJKigaF7V46Cw3I
         MbfOGxzj+E3j6g31uhUHu8AKVcNCNLlyOD6q/L6TJtGblfvnR+f9kQOhV1hzYci2Oc83
         rlOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797935087; x=1798539887;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FgTQ/LvyZ7vpRJUgMlsDRjbNduI35r9aZlFDvsHcROc=;
        b=AQsGrM/JaFuTBUlqsjTxAGZE8YT3hgI3hnbcx6zpQSSh8j7M3JOEoYDreR9eTGB8Zm
         55Aeq4ywutu/gyGL1BCkuYNXftgHl/VlSJUoKTlGLiOe/iqP6f1+EdoaRh8zbKLX5IK/
         Ol/0sIpYNut1v7pnFQCLXPzVS+ALDX8hdBlQTkZmHCYGq5euEYPyFKS7H6S6BCbcF3R6
         ZBPDsuwm+Jut3Cc3GYMFg5Enex7MAFtUQM9CepM7qtQEz21y1Z/MAx1r84rGO5ChlLBl
         jyMkGevY3B9hlVRXN8Wy5/iT24fdXcRNYe80nz2eKlJa6PlxyTe/n2gn8B4p+dwEeCXM
         sEQw==
X-Forwarded-Encrypted: i=1; AL+hErGiVmVLtEHYGeBGfiSCTl4pLoDmM1hTJyAkoFq1POGA204/+p2zUEfpyyiKn+l8EluXrtJ/Hl6SlHLRGrA=@vger.kernel.org
X-Gm-Message-State: AB4q+uH85+AILHf34tOvydV6bKuE2oheSu1MvCv9dmCe5AmMxAO8RmJY
	6Y0OnkMlAOMlMnJasbnVEXcdQMfhbo6jkoPqiHpFuCLRK5LF4SQ5e+eK
X-Gm-Gg: AZFdTZcBmQzg+afHbgUh3fpUd4qyU0XRaibS+6Pj7A01V+oNxTJOdi28YgNcC/oj2ty
	a6d1xMm1AsjIqXk2+R1vmvK9Uj8H+VoppG+d0clsLM24ONUvLun7Zm4+9TlqPZZ+7V86nCBHTDQ
	PyCF54H7hOwihjPzwH4v3KODd5d3RBjab8uG4aXqvcqO3YjH9zE8dzMmHOecBDmb+Ih0NdoLnPU
	ewrMruxn+y2/5bKzKqjLCE+toI7UIUEdInWKeAMrmknBedHr6NY3JpE+W/Wu48vN4INfv82WXPn
	5Nl3QGtUwiRo/3rA8zYoLU0PdLXIbUKpHUdF3+7d9ggugZXrfbZ6SRHA5SAOJyivbf0wmfIFIjG
	ElOuTpTtoj+UQwB4AJ6KVlbco+fCgNHKSLOBf0NtdeEsqboFVbEno8BUX24JeFhO8fbGWBRSobY
	12SqJop/8A7cDzRcrOhZ3HJnUfkhwp77x6RXfXs1AEFHEWFoOEGCbfSDbUY70Tfne6aorrhWZQW
	0aR2U2lhHMeM5Be65pW2BSqJ0GAmEv+pUofHKbiJbGdtvnDwVfmISUn+mdEAeP7GY2K6kgoSA6T
	PJUVrKYwuJuTc+rIyFvIIgk1ErKYU4oUVOXblMnZEyjmwrWClskTnIE=
X-Received: by 2002:a17:90b:39a7:b0:3ae:3e9b:5265 with SMTP id 98e67ed59e1d1-3bbbb4c6ad5mr1014887a91.26.1797935086624;
        Tue, 22 Dec 2026 02:24:46 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7aa48546sm6354912a91.0.2026.12.22.02.24.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:24:46 -0800 (PST)
From: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
To: linuxppc-dev@lists.ozlabs.org
Cc: Marco Elver <elver@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Christophe Leroy <chleroy@kernel.org>,
	Venkat Rao Bagalkote <venkat88@linux.ibm.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	linux-kernel@vger.kernel.org,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Subject: [RFC v2 01/15] powernv/memtrace: Fix error handling in memtrace_enable_set()
Date: Tue, 22 Dec 2026 15:53:48 +0530
Message-Id: <c45a3a6b041660b3ffae3a03023f109d871ca6d7.1797933993.git.ritesh.list@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <cover.1797933993.git.ritesh.list@gmail.com>
References: <cover.1797933993.git.ritesh.list@gmail.com>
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

A write to the "enable" file should either set up the trace memory or
leave nothing behind. If it fails midway, the memory which was already
taken from the kernel should be given back, so that the next write
starts from a clean state.

memtrace_enable_set() does not do that today. The memory stays
allocated after a failure. The next write then leaks it and can also
write past the end of the newly allocated memtrace_array, because the
entry count from the failed attempt is never reset.

Fix this by giving the memory back when enabling fails midway.

While at it:
- Size the array by nr_node_ids, as a node can come online meanwhile.
- Fail if no node could provide the memory.

Fixes: 9d5171a8f248 ("powerpc/powernv: Enable removal of memory for in memory tracing")
Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
---
 arch/powerpc/platforms/powernv/memtrace.c | 21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/arch/powerpc/platforms/powernv/memtrace.c b/arch/powerpc/platforms/powernv/memtrace.c
index 6aa578e6348d..18fd3f03114e 100644
--- a/arch/powerpc/platforms/powernv/memtrace.c
+++ b/arch/powerpc/platforms/powernv/memtrace.c
@@ -133,10 +133,10 @@ static int memtrace_init_regions_runtime(u64 size)
 	u32 nid;
 	u64 m;

-	memtrace_array = kzalloc_objs(struct memtrace_entry, num_online_nodes());
+	memtrace_array = kzalloc_objs(struct memtrace_entry, nr_node_ids);
 	if (!memtrace_array) {
 		pr_err("Failed to allocate memtrace_array\n");
-		return -EINVAL;
+		return -ENOMEM;
 	}

 	for_each_online_node(nid) {
@@ -159,6 +159,12 @@ static int memtrace_init_regions_runtime(u64 size)
 		memtrace_array_nr++;
 	}

+	if (!memtrace_array_nr) {
+		kfree(memtrace_array);
+		memtrace_array = NULL;
+		return -ENOMEM;
+	}
+
 	return 0;
 }

@@ -279,7 +285,7 @@ static int memtrace_enable_set(void *data, u64 val)
 	mutex_lock(&memtrace_mutex);

 	/* Free all previously allocated memory. */
-	if (memtrace_size && memtrace_free_regions())
+	if (memtrace_array && memtrace_free_regions())
 		goto out_unlock;

 	if (!val) {
@@ -287,12 +293,11 @@ static int memtrace_enable_set(void *data, u64 val)
 		goto out_unlock;
 	}

-	/* Allocate memory. */
-	if (memtrace_init_regions_runtime(val))
-		goto out_unlock;
-
-	if (memtrace_init_debugfs())
+	/* Allocate memory and give it back if that fails midway. */
+	if (memtrace_init_regions_runtime(val) || memtrace_init_debugfs()) {
+		memtrace_free_regions();
 		goto out_unlock;
+	}

 	memtrace_size = val;
 	rc = 0;
--
2.39.5

