Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796678819;
	b=IYdJBSGre4/2rU/RYbyrMsaR4w9Ix91YDbCm0q5HP1i0lhbjVseaJnTkUwPyUEnRF/ia
	 PlqP39Mmcd9tbpg0sFnHP5RoFQ4dR2E+3U3eQIRKX84+5Z20jF8Sjzkk2FwT2PxsdSsxF
	 LxDT0rzkZ/5R1tH8/C5Am7I5733VoXYgIg07YaWAra8t7KxhhJuicuvrt3shw0WktSWBb
	 QVrZIikOpB2esZwpP6QiQmyWRHI8G9q8EZMOtuBbdChqa3qgJ3qPlsQMpB1eNQD9FecpY
	 1mQAenC321jazo2cRfw/Ou0w6jwoSiXPGiM9fT5k0oXhpKtVKorTTPXsVF/aa9aGF1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796678819;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=VWazz0tGGXjarvba8sqkC02qPkhvWBQU7f8zXzcNn+g=;
	b=dSCMjD6QN9UlIDfW8COqhr+/itpI3Hs+OUik8L/t8iJ8w2wCR1oux6mUUdAAEhbWotoK
	 N/Mi9p/FoYnbRInbaTVD8pib1d4lmgTGH/bY0Muy2REEI282iIUy16qSZcysR5llISYt4
	 9ULzbDsjJDAZmNEFIqO5Bv0HMLRHOf/Ji45Yh+Iy3exuKQOg7qlljjIopFcOafBeYhsDJ
	 kA/KwSQC42Q/9sbKhI3GtNdPZ1hwAJXJyTGnTMhkVQu1QZgIeQG9YCmh9S2HOV7kaPfje
	 EkT9XWjZ0IGonQtMzxILy9tx7toKFXtd+1tVF11Dd18QbZbRiUJpzkPBAODj0oB3Tcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q8aqhiJM;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD7FC606A6A4
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 21:26:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD7FC606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q8aqhiJM
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386c3309469so224261eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 13:26:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796678818; x=1797283618; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VWazz0tGGXjarvba8sqkC02qPkhvWBQU7f8zXzcNn+g=;
        b=Q8aqhiJMmhDvsU9OGDtq+SxW9oY85ZxfshKqz7ESshUIjndW2a+Njkv+kmBfgAaMGL
         3rSrRQ5YqIGmqazMB6sL2fnwxgRhPbOCz2zkUqFc/dvSkUxSIt+jSpJVHn7g5xPCQ5GE
         7O6UrPO9kyO9SjGLMfVnt7r74MufMi+p9XaRUYFgqjR4Hs2jDvSYWtSt5DFY1iHUvs7e
         CXWfn0RQtkn+PaDU1cFWaNIjiTx1zIbijQ3t3v9KmQw85nSYgk9n8yibBZCDdhivLNjV
         8dbO9y2fCNXH1yR1XxjxVfIZMgtcAJOsP0GJVBR556JOLl4JORlx6TwK1AVOUm+3nBSU
         3TSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796678818; x=1797283618;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VWazz0tGGXjarvba8sqkC02qPkhvWBQU7f8zXzcNn+g=;
        b=w0aGycCLKNHhJndDyGXijhD0HLNL7UjBHaXO8NKcZHLccZxJysY6SZTywKBt79JpiB
         cAvhkpWYy7zimDrfLk4of8iHtKK44vjfCLbtyE7oD1qiRk/FOqabtshkxuMTzOWBHK6I
         +bh/Tw0U/IcwHSOhrQrnqL+UcvZLc9ya3y+enNRcBavzqvSQEawh/ucJ6McgD57rduW9
         0CEbtKzdBayuhf23Um5f+5h/4gAteviyaOpYUQ7jUzbVbp2N2+dWj57wjwi/lBTVseA/
         c7EM1vHm/hpO0ZMmF7bs8/KqZnaO4d9jcr+h2im07vVhLXN2Jf/P+P+dimXGDRVSMnpF
         oUew==
X-Gm-Message-State: APuU4Z8y9uJ9q5/OKZS36npjgIptXZSuTYFlM+M6CZ2nolSMm48ib6mC
	P1Ha3Bn9KvgngzygW2TK7W1n7yjolgm8kUjn9l/MtTWHqi6/zgYksOsyVZJi1FfnekJxTRQq1Vf
	YknoUPjw+W39EYchWc7pw7FeZkzzGLotfRykL7mhs3thKJqWoB3+lYOqSCmihJmwgixM8HbECLs
	f+oJgqZTdwI4prwzGsZmNSl3b9X9p+mVb661r/H9NsxKJjyTAfjQ==
X-Received: from dlgj7-n2.prod.google.com ([2002:a05:7023:e47:20b0:1b5:b49b:ce13])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:438d:b0:1b5:c1c7:6a48
 with SMTP id a92af1059eb24-1b5d72399b2mr18509327c88.26.1796678817601; Mon, 07
 Dec 2026 13:26:57 -0800 (PST)
Date: Mon,  7 Dec 2026 13:26:25 -0800
In-Reply-To: <20261207212625.1532012-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207212625.1532012-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261207212625.1532012-9-irogers@google.com>
Subject: [RFC PATCH v3 8/8] MAINTAINERS: Add Minimal DWARF CFI stack unwinding entry
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org
Cc: jpoimboe@kernel.org, rostedt@goodmis.org, peterz@infradead.org, 
	mingo@redhat.com, tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, 
	x86@kernel.org, hpa@zytor.com, catalin.marinas@arm.com, will@kernel.org, 
	mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, shuah@kernel.org, 
	linux-kselftest@vger.kernel.org, acme@kernel.org, namhyung@kernel.org, 
	linux-perf-users@vger.kernel.org, jremus@linux.ibm.com, 
	indu.bhagat@oracle.com, wnliu@google.com, dylanbhatch@google.com, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Add a MAINTAINERS entry for Minimal DWARF CFI stack unwinding covering
the core .eh_frame / .eh_frame_hdr bytecode interpreter and KUnit tests,
the user-space PT_GNU_EH_FRAME VMA unwinder, and the deferred user-space
CFI kselftest.

Also add arch/*/include/asm/unwind_user*.h to USERSPACE STACK UNWINDING
so architectural unwind_user headers on x86, arm64, riscv, and future
ports are routed to the user-space unwinding maintainers.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 MAINTAINERS | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb82fa2..d127c53343fc 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -9497,6 +9497,16 @@ Q:	http://patchwork.linuxtv.org/project/linux-media/list/
 F:	drivers/media/usb/dvb-usb-v2/dvb_usb*
 F:	drivers/media/usb/dvb-usb-v2/usb_urb.c
 
+DWARF CFI STACK UNWINDING
+M:	Ian Rogers <irogers@google.com>
+L:	linux-trace-kernel@vger.kernel.org
+L:	linux-kernel@vger.kernel.org
+S:	Maintained
+F:	include/linux/unwind_dwarf_cfi.h
+F:	kernel/unwind/dwarf_cfi*.c
+F:	kernel/unwind/user_cfi.c
+F:	tools/testing/selftests/perf_events/unwind_user_cfi.c
+
 DYNAMIC DEBUG
 M:	Jason Baron <jbaron@akamai.com>
 M:	Jim Cromie <jim.cromie@gmail.com>
@@ -29285,6 +29295,7 @@ USERSPACE STACK UNWINDING
 M:	Josh Poimboeuf <jpoimboe@kernel.org>
 M:	Steven Rostedt <rostedt@goodmis.org>
 S:	Maintained
+F:	arch/*/include/asm/unwind_user*.h
 F:	include/linux/unwind*.h
 F:	kernel/unwind/
 
-- 
2.56.1.987.g2ec0ab4260-goog

