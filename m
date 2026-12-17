Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486803;
	b=iJJp3GSiFx74mWq5ESF3qVWbqw1uwbDfE4cMrS4aF9OTisMRRfSIHRMHtHSg2JxX/I/H
	 2E1m/9O7GVOOH4sbUaG7DX6Q6mzGBeaevaR/EZLy14iXxilWoDVE35PrbmwrOWMHWF9WL
	 yCONPZ1yoJr6vPbPqEbua8KrGbtbab4/w3TUkgfh5dTepjJuh0DMMeBa+8T+VVnPqZ94C
	 dSR3rO7kiFZAxHqMsZaYj2bHaz9XLUa40MHvlWK5L4jmQeMVF0hdZ5sGHFObA84btY+9d
	 oRNm8D0UutLwuisT1NkguiEbB1nyhdeUSYp5nB4zP1xbjBV1mP+WqSeB/Cl/4NSJLVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486803;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=IjIbV9xks2DRhRSrlUg7Si/SEzLrMrMQ0yWwd7mcRf4=;
	b=bw4/Hq/yEBIZ9f3vRZqmu64LswLbo9rp8PLnurclxLl2XYmscgBGc51J6u0IH8MreUNb
	 cxr10Xdygo5o9Pb6fp8aUZ6DMg/qJbPLuEgr0kzjz3Zp48QjCGHckeaWsi3CDdED3nn9o
	 u9j9BQsuFdI42Fpn03CYeSXc/CQviCgYIdupheLqGbddlRMoYGcG2XNyF519ASe4epRSM
	 MU0E0votFba/qHBi+gY6YbETxl7JZYmtCahbhnuol1y79wKGV7//csMgSW+C5kgVwHTPZ
	 n+uzjVRT8l6cw7NDZmx0FKnQSdTcFOYnqng2oZv9o3uSLXvs5oTg47Djx2SzEXBCLgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YiFCLaPg;
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B849D606A320
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 05:53:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B849D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YiFCLaPg
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b620482f7dso187003c88.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 21:53:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797486802; x=1798091602; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IjIbV9xks2DRhRSrlUg7Si/SEzLrMrMQ0yWwd7mcRf4=;
        b=YiFCLaPgEuSQzlxPSMB6xqFKvHGKhj24BqPvY0KrKM44ZQDk8yX1a6Unf2QGfdXLgG
         310mPdQ1ujANDWPI8txQXXWIb4/4NPjBT51JNxeCrorf4uEJzIR9noPQq3BG320nvT8K
         ABRUQR7NAPkI2ykj4ibz3rqCvrRHwAUjzO5ql8s3pPOYMqyCTs5qOc4mmiQWBxAc5vlA
         Ryii9ZGyjpnG2zsLOTFU25YC4Pt3TEQm2+U+geENfnNNzU13zq+BYRGDh4p9qVqAOH2K
         7jCjfBLnuC8uIPw4AcRrWDnErcZWzErqZYjdKBSIxwWmckY4bhNgW0HnCJRBAtjUAlN1
         czXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486802; x=1798091602;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IjIbV9xks2DRhRSrlUg7Si/SEzLrMrMQ0yWwd7mcRf4=;
        b=SrNy30TfvfUaIwMrRzJpa8PzdIKIJ0hZmnDU97HxOhE+Wkh0uEsxC37RbGUJFazhLR
         aisM0vbGcPHZlBTdfctSv03Wb2UX31tXk1XzFvWF9SBXWrkM4exL/4XxhOK+lzVfk4Bz
         Hhv4YGMse56saFFGF/We9RQxfzzd65HA5rAZ5B75Wx7OBa9v8Pk6WVjlaJua8hv39Ptr
         dTfNGoE/fOVz5UcVHifVxzQkwBX0e1Pia5RYEnk39tnCKWku5azaqwJCK5Gmnl+V2LxD
         f9n2lu9EuP7x+Bh1R0EX3g9W76wdTrBjX4VVZtdGyU4HRbwzS/bhLfp39iiAbVoyciYB
         rwZg==
X-Gm-Message-State: AB4q+uGG0W3v1FJcN18rmbdJFlkFxa7P0KZ4S4t30uMlzA7URn2ZGw8T
	3HnBo/wwXNYyk6iJjm6AQ6+PnW0slRcN/VpwG9z83d/i8ZkwtPvH4achX87RTsDHlvqshW+WkTP
	8OTwKkxCu0GRNMg7aZGhPqrTDvJ8n/f0ozigM49dTyMRufGic3CnMBB3+KsI5NyjK4VqV5kek3h
	S7xVZ7JzowpjdDemvnV0jpa54fQ75CThxHkF8J5W72DRQVmyPgVg==
X-Received: from dloo7-n1.prod.google.com ([2002:a05:7023:a47:10b0:1b7:716d:d47e])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:b195:20b0:1b5:aa3f:5eda
 with SMTP id a92af1059eb24-1bc0a9dcc3bmr687314c88.13.1797486801494; Wed, 16
 Dec 2026 21:53:21 -0800 (PST)
Date: Wed, 16 Dec 2026 21:52:24 -0800
In-Reply-To: <20261217055226.1748829-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217055226.1748829-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217055226.1748829-10-irogers@google.com>
Subject: [RFC PATCH v3 09/11] MAINTAINERS: Add tools/unwind/verify_unwind entry
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com, rostedt@goodmis.org
Cc: jpoimboe@kernel.org, peterz@infradead.org, mingo@redhat.com, 
	tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, 
	catalin.marinas@arm.com, will@kernel.org, pjw@kernel.org, palmer@dabbelt.com, 
	hca@linux.ibm.com, gor@linux.ibm.com, linux-s390@vger.kernel.org, 
	acme@kernel.org, namhyung@kernel.org, linux-perf-users@vger.kernel.org, 
	llvm@lists.linux.dev, nathan@kernel.org, nick.desaulniers+lkml@gmail.com, 
	wnliu@google.com, dylanbhatch@google.com, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Add tools/include/linux/unwind_dwarf_cfi.h and tools/unwind/ to the
DWARF CFI STACK UNWINDING entry in MAINTAINERS.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 MAINTAINERS | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index efab106fe510..f3375a6beb4a 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -9495,7 +9495,9 @@ S:	Maintained
 F:	include/linux/unwind_dwarf_cfi.h
 F:	kernel/unwind/dwarf_cfi*.c
 F:	kernel/unwind/user_cfi.c
+F:	tools/include/linux/unwind_dwarf_cfi.h
 F:	tools/testing/selftests/perf_events/unwind_user_cfi.c
+F:	tools/unwind/
 
 DYNAMIC DEBUG
 M:	Jason Baron <jbaron@akamai.com>
-- 
2.98.0.rc1.299.g237ac43ce3-goog

