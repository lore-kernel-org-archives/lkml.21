Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796954111;
	b=CXn30TYYcm7lxCVVWMiPyz58nMOImJErwFZYg28OQdimUPlg1UexVoclFfb2lFiKA7PQ
	 JaoHz97qzPoqIvWU4Izb/T8FCPAn8zTVGY5me5PXGdEaCgJn9sNhOIWgY293d9gCLunu0
	 2gvhnL8JvDSGsycAET73fquNKDRXl0c8Zi+oojjbds77U5Bqywx2OAmc6a//8F5YfnSgu
	 mhOu0vrREj3d8ywMdnr2GzWIl4+W4FSXtePbSPMkcvFpc6R33RSUF9YlTxLnlKUn2mBU2
	 qMNYTVV5IVUAD9353bSdG7JGeXXvvofLIvuM/sxFr09gzVcWvQJNJ3eFURvRvGX+Yzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796954111;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PRanIbnR3hDKXDqF2sjaTsV+z06KtG7Egr5U+ihPVUE=;
	b=mMdXrQKw5D9b2wrc0W3nFxlBdA9dXSs/vPkxPr9EZZFLX+xH1MknZQ+h3g8uksdMN2UQ
	 Et3ytCoFYWGWmKq+QcJ5iEWjIaF0/ryfoSwTZmhlZy8d9QlDksq83Iau//ypjEPwIcKv6
	 6dca0Ij7XjDRsBd6wXinqqzm/ShgSygd/xIjJdWzlrAjKAjb44s8+cWlJQv9TL6AAqkHe
	 TMZMKWfaBy5RD0c0oajVTE4Sbcm/SBSuwQ2fh3ugq4R/J6QrsBB6qQcOdYt/iWZMsJL/l
	 htNl8fJxhVLuIHBzXQSKxQxcTW2aXdXSdb7p6ifbNXiOsfzBMHaMjpyRYPqTmf6LVnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yOODiDzH;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20776606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:55:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20776606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yOODiDzH
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-949589c1495so35841385a.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:55:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796954109; x=1797558909; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PRanIbnR3hDKXDqF2sjaTsV+z06KtG7Egr5U+ihPVUE=;
        b=yOODiDzHR79ZmlT6QbikbtXUST4xqMGF5oH4TRbO/3KkeYSCkigg/6CRB0i2T2ZrpG
         cSRHE0Kdt7Y7oJ5D9Yd2U4wrstOlw/V/uBAV9IuaX2GuWyiZpHPfxaF9CnaVEKtvKbUr
         SeBYlDyQ+jMNEPiGj3migbzAV3g/73RSTLniPUBEguqZQMXgOVhfVkz7Oy0HfaP2N4es
         zbG3cg03hY5zs9KBeBH2UGfrYwXzhcD2lemGF1KKD5tOUqsaB9JAUgTUwliXsKz0NRCJ
         zJ6kmuP2uyB8lOd5zQhc32s10i2SIMeQakK3mb55dS/lZgnj+JHK3Ks1yMp7RPXPq1OG
         GRzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796954109; x=1797558909;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PRanIbnR3hDKXDqF2sjaTsV+z06KtG7Egr5U+ihPVUE=;
        b=ENWopsK9+xYc0FMKKL0ve5LFl84EAieKlWZBqOo4bUXzzf2qDIwvwgHnDic1WB/Piq
         3kcMiwN52tu4JbyxfWDIzg9sm+MkDQ6g9vkffkUKi4hh4I3Gev8e08BtWC7yCYVHmkyq
         gOeBUo1QT/0zMyndLfmf9BzBlhbroNdEGx/IxQHj5OcOmMwYtqn02hRonvvVfd8W8WrD
         7YFHRRejSFBa8cmCaOo7UmIAu/9KVPMxLkdxFnxObqtxlxzsBS0+SEIVF5VpxHAnEDZh
         mfUKZeAT1eGcjlhaSM72cZh1vXt1zj667FmdzR6JEm0B7AdqKIuI/eWudzJv8Om8JwAi
         1Lzw==
X-Forwarded-Encrypted: i=1; AL+hErGxMO3EufjHagZen79s3dIMeFqtXOxuFKvlHFivtKEIb8io9JllQN7jVx4EPOru0bHgfdzd47JX1vBziLY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+XO+ExE9ZxLb/0FDS3CobvDt7sXrwzXzX/cbgaLKgcnWqDjpQe
	8HZxnQZ5EQEb5DDLb7/kQaGaZ4j4Rd3AeBDB2M733qcV5kz64eZ3al6s
X-Gm-Gg: AZFdTZemylRKCnDdCYvH5MWjE2Nh9tA+Tk6ef9X2wu2Wu+0sp9pJYectkwKBuC+9Ha/
	lP643BLDZYGlLVg874aTxonLboxGIBoTGHYEwH02wMxROuRjW7UOR0FxQROATBH3Joj78lMkdeT
	bt9tYnwkM9FPOhwcV5IAf+Y5nt1PNlrIFGi9bOdtqqzzmMp1nUabIr8AocAHOO8vuhgC/MDzz4o
	xsUPqphmaQZkYTW0JwQs4keM+t51FFdUHoR4pO9IO1ogJXnUsnJO9KGzt6JaRvsC2X6KVwTc5BY
	cCo8mTVjwLmlJSyKPfZ8oSIjjFl0okKtCvviXW3OjAKjfL4VscUsrCT4GEdpn1rkw9Z1TFfY0CJ
	ZRl8KqDa3gf2CnIsJEtnGn499E5oo4nfbgrrLiaoOuc3raygbYDrtNswn8m37eenBsZOoVl59t1
	uYrvE8lmsxTzthGxN7BRA0dXCkhGz8dSJZqOdewbtGnWb/My1wSAfbNeZax70pLewLwlINui81C
	MxN1fuSpQxeOwzl13ZlKNU8LXbQuB+aVPWNjquY1hsII7YfSR7nXjKUWGPDEPpgyJGnJFgMizES
	IUme3fyUrSLqJ8JDDi+kQvMUr2NPiNuYEF8bLgXFNundG/MFyL3QUD9bK5TPfqPqtO3+YR19JnR
	9ShREtGkh1bw3PJ1tJnc1dBESBN5TQYj07rdvkCDNAFsvVO1Jt/Aj10A=
X-Received: by 2002:a05:620a:7084:b0:947:90cc:f151 with SMTP id af79cd13be357-94ae6b0c64emr156422785a.7.1796954109158;
        Thu, 10 Dec 2026 17:55:09 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([71.18.96.12])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4c01c65sm106127685a.24.2026.12.10.17.55.06
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 17:55:08 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Masami Hiramatsu <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	x86@kernel.org,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Huacai Chen <chenhuacai@kernel.org>,
	linux-trace-kernel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-riscv@lists.infradead.org,
	linux-s390@vger.kernel.org,
	loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>
Subject: [PATCH v3 0/2] rethook: link the node before replacing the return address
Date: Thu, 10 Dec 2026 17:55:00 -0800
Message-Id: <20261211015502.55084-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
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

rethook_hook() replaces the return address of the probed function with
arch_rethook_trampoline before the node that holds the real address is
on current->rethooks.  A stack unwinder that runs in between, from an
interrupt or an NMI, finds the trampoline address but no node for it,
and the stack trace ends at the probed function.

The fix follows the order that Masami Hiramatsu asked for [1]: save the
real return address in the node, link the node with ordered stores, and
only then replace the return address.

  Patch 1 adds __llist_add_local() to llist.h.
  Patch 2 is the fix.  It moves the store of the trampoline address out
          of arch_rethook_prepare() into a new arch_rethook_set_return(),
          on the five architectures that have rethook, and links the
          node between the two calls.

Testing, on v7.4-rc5 without and with the series:

x86-64 (KVM guest): return probes on 44 functions, call chains sampled
by a cycles perf event for 60 seconds.  Chains cut short in
rethook_hook(): 415 of 120527 without the series, 0 of 121677 with it.
The kprobes KUnit test and the kprobe, dynevent and ftrace selftests
give the same results without and with the series.  A KASAN and lockdep
kernel with the series reports nothing under the same load.

riscv64, s390x, ppc64le: cross-built with gcc 12 and booted in QEMU
(TCG).  The kprobes KUnit test passes without and with the series.
riscv64 and ppc64le were booted with v2; kernel/trace/rethook.o,
kprobes.o and the arch rethook.o compile to the same code with v3
there.

loongarch64: build-tested only (gcc 14.2).  I could not boot it in the
QEMU that I have.

Changes in v3:
- Patch 1: the helper is renamed to __llist_add_local(), has a
  kernel-doc comment that states its rules, and returns bool like
  __llist_add() (Steven Rostedt, Masami Hiramatsu, Sashiko).
- Patches 2 and 3 of v2 are one patch (Masami Hiramatsu).
- __rethook_find_ret_addr() reads the list pointers with READ_ONCE(),
  which the comment of the helper asks of a reader.

Changes in v2:
- New approach, as suggested by Masami Hiramatsu.  The placeholder
  values of v1 are gone, and the stores are ordered with WRITE_ONCE()
  and barrier(), which the Sashiko review of v1 had asked for.

v2: https://lore.kernel.org/r/20261207195038.15302-1-evanfengff@gmail.com
v1: https://lore.kernel.org/r/20261127184037.71903-1-evanfengff@gmail.com
[1] https://lore.kernel.org/r/undine-1796530688909648146-b5c7d6691b4b3d6f@undined.local

Found and written with the help of an AI coding assistant.

Yifan Feng (2):
  llist: add __llist_add_local()
  rethook: link the node before replacing the return address

 arch/loongarch/kernel/rethook.c    |  8 ++++++--
 arch/powerpc/kernel/rethook.c      |  8 ++++++--
 arch/riscv/kernel/probes/rethook.c |  9 +++++++--
 arch/s390/kernel/rethook.c         |  8 ++++++--
 arch/x86/kernel/rethook.c          | 10 ++++++++--
 include/linux/llist.h              | 22 ++++++++++++++++++++++
 include/linux/rethook.h            |  1 +
 kernel/trace/rethook.c             |  9 +++++----
 8 files changed, 61 insertions(+), 14 deletions(-)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.39.3 (Apple Git-146)

