Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673045;
	b=oRGYi6vCaKa+G7B8L++P387K8C0dS7RoDYJTVS/izYU8pOceRsKbBtcb1hwE9TmV1Ykm
	 ovkNhVwCwvrQkjUZf68Hj7Qhr47gpHOF0PbJqBFcvKtk2YSf8xUEUyOjFRcg4XuY7U/Bb
	 kkt+A1soKmNX0/DMvMj8JLX83L+asXtae/fFqsT7kX/yKJNy/lb06CAvL5EJL12+aUbY+
	 +ue2D3uc7xqZvAzUVE/NzQj7YkX38r6bVzI1gLtpipen++fW4EGq39K9UkLImdB18xbKC
	 rptCtVzfC+43zJrWlM/eRGAwtLzfKJ33QD270G/QqhvVz91kKp2ZtRdlQkSDGVOqaBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673045;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RbdX7tD51oKiojYgFZspGtelfGwA+/qbLT671zSZH6I=;
	b=VGxb7d/2uGitIP/HNacFDn5Y89J7LwD2CTkl7vtLGomNqDB9/YHXKL70YnuHNNpOPRod
	 pPch9uuiGlfhWoY5b8s1Cmco5RDNe+aoziHouv9iXO3wJrpVos5guGjwfPIlgy54dQv2g
	 hgcJy2uYNa+waNSvZafgpBgTUke55r7zzXlbkcFoVTR4TaYyBzAxt+vppmbNFhOi6/xNW
	 AIyV9mwRqLiAX5d2u2+/+jnM1Y91RSdj2azyOyznhAFOm8tK8PwnrJH47AN5k/lge/Q/E
	 IbH0CcWr7r3du5sOtk14t8Jrsa4yMpiue/lJJvHbhlzBTjVX2JJsZSFHXlzJaLhhj3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I6Z+QMTn;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE1BC606A32D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 19:50:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE1BC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I6Z+QMTn
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-930c0f9c1b1so413180285a.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 11:50:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796673044; x=1797277844; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RbdX7tD51oKiojYgFZspGtelfGwA+/qbLT671zSZH6I=;
        b=I6Z+QMTnFpN0qrj497qBDa5qfRJS8cP5Wpa4Ghx+sbrXWv5cDDfPZBmARYzzpi12ON
         D1pusOZConLXQVNc76pfNrbs6gO0/p9zNJDNwWuPt4Sj9d89rS5vpYtTr/E2Z2hzgEL9
         VERUVeLqM6HHmsoHq4Tp5RRthhQDjsAMwgCJuNAPto5MV8fjkiowOx8OlfJGDgWquQYF
         /Zfrx9bE8YhWdS4RJM0oiruf/B+lO222slLSX5pKiF2teVQITG0WJUmVm/uhfr8eG6EQ
         fWiiEJsNFiEoKKOSekq92ONTQt2kMRJAxjz5+LGndSGfPMYkruAG3CeRay1O/GFOWTwB
         DEcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796673044; x=1797277844;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RbdX7tD51oKiojYgFZspGtelfGwA+/qbLT671zSZH6I=;
        b=Eq4JC2R0aaobmKne50vAui5nALgxAhd4gZuEvxgf1AhF9PbzYwdUxB38iPxZn5UvqA
         mxxfBMR+/p1eAlYgQwKs1p1/ilaxjRaX4REqNi9d3rbG9FyLQVFMgRJ7GXCdeHCvynRW
         XaNBnq7nCxJ+5apk0xSmQfOvLXRxE3ecSwDXo67m0ek1WSEaYDGPGAPCD+ctFBw48bTq
         gWlO/5X6H6B/qfFiTefQEaZptn1pmj0Ttwkfhq+EmHnSHOmCtuWNDo83x5I1Z2VfH8gx
         o9v9LJ0eQeri4rkHH5x4CJ6bYCGnIMvCfuaod+/SJQfBAaAm3yKWPm+gKdTyttznsedd
         Hdsw==
X-Forwarded-Encrypted: i=1; AL+hErHu48CRGMur3hp0PkFSIJgXltlXd7hXtoo2PiUfv1fVkCBPIiTWirqViV/L3J+lMSPzxyyB0T7GYg7rg5Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z8lfwmlR4MArj22fE3zrd+unS3Xrn+vM4DIK64Li5GE34H7x/9C
	eHSLows/SHtdmcIrVK/sqSTiN4gCD2CIlO5s1NAg+PwekjO0QIqGuprC24+7lbP9
X-Gm-Gg: AZFdTZf6a4DXw6CdaB8O2h0PJNYHVTj35/T6+8Eo/9Mzt0Ra5OuQCwUI+04DC0Wl3c0
	9nnxdzg4QeEFBnFSdl5Wz9tcWttCIcGoRLZBV6WaN1ySGhO+OT9gKasvLYrdskzU2wA//VFrxzF
	yBJTpB4xNDAra286ks7MGBzDtgoGEE+p93qmjHRGWDiA3tn2LpFR7V84rH5Wwv90z/q9YnU7MtB
	+cDAuv9nmv9fUo2eS6FS+KzBjbLGPWWJMTBmynvb2XOxdNi40riAGjdDkZCpnFqS1oWb15h4lbO
	inOJlSjKUV0EL7g6SIeikiVW17dCz4+fVERHuD6THUeL7RObdmBhqlcBf55rw9s08+WqudtGo6K
	6ZHbsElawqnhLlWTTIQhbiFuJvB7+kM0zLCV8YKMgkaz5LWoMn5j6hb0CTxukQVJWYCeyHRahrB
	8CBz5V7cIDP2q0TFM597itpCsnuIjH1qB2sqZ4FW6uXwcF7NhO7eTuSFgKxz4zs9xy8JOf9P+t1
	dJ7Pmn+rHRyauHadUjUQ0gxKdh1zl0BgYl21rCepW8RUw789SZA8KfL5sRWvDMAwTqPDzFy40lQ
	rkJ+KyBRk/VpBIuT6DsRf1/EKHnDrkul/VTw52OMwfwjn+rzrL4V/tm5NN7/hN+/Bd8hzJ8h57B
	/aXW8b9LpBReGGOCoO3udWRM180JEz/BdXiN+Aw==
X-Received: by 2002:a05:620a:a209:b0:94a:a844:6481 with SMTP id af79cd13be357-94aa8446542mr493712785a.26.1796673043545;
        Mon, 07 Dec 2026 11:50:43 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([72.29.204.230])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f51b655sm1001366585a.40.2026.12.07.11.50.41
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 11:50:43 -0800 (PST)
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
Subject: [PATCH v2 0/3] rethook: link the node before replacing the return address
Date: Mon,  7 Dec 2026 11:50:35 -0800
Message-Id: <20261207195038.15302-1-evanfengff@gmail.com>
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

Version 1 linked the node first, with placeholder values in it.  Masami
Hiramatsu asked for a cleaner order [1]: save the real return address
in the node, link the node with ordered stores, and only then replace
the return address.  This version does that:

  Patch 1 adds __llist_add_ordered() to llist.h.
  Patch 2 moves the store of the trampoline address out of
          arch_rethook_prepare() into a new arch_rethook_set_return(),
          on the five architectures that have rethook.  No change in
          behaviour.
  Patch 3 is the fix: prepare the node, link it, set the return
          address.

Testing, on v7.4-rc5 without and with the series:

x86-64 (KVM guest): return probes on 44 functions, call chains sampled
by a cycles perf event for 60 seconds.  Chains cut short in
rethook_hook(): 214 of 59777 without the series, 356 of 53630 with
patches 1 and 2, 0 of 54696 with all three.  The kprobes KUnit test
and the kprobe, dynevent and ftrace selftests give the same results
without and with the series.  A KASAN and lockdep kernel with the
series reports nothing under the same load.

riscv64, s390x, ppc64le: cross-built with gcc 12 and booted in QEMU
(TCG).  The kprobes KUnit test passes without and with the series.

loongarch64: build-tested only (gcc 14.2).  I could not boot it in the
QEMU that I have.

Changes in v2:
- New approach, as suggested by Masami Hiramatsu.  The placeholder
  values of v1 are gone, and the stores are ordered with WRITE_ONCE()
  and barrier(), which the Sashiko review of v1 had asked for.
- Patches 1 and 2 are new.

v1: https://lore.kernel.org/r/20261127184037.71903-1-evanfengff@gmail.com
[1] https://lore.kernel.org/r/undine-1796530688909648146-b5c7d6691b4b3d6f@undined.local

Found and written with the help of an AI coding assistant.

Yifan Feng (3):
  llist: add __llist_add_ordered()
  rethook: split arch_rethook_set_return() out of arch_rethook_prepare()
  rethook: link the node before replacing the return address

 arch/loongarch/kernel/rethook.c    |  8 ++++++--
 arch/powerpc/kernel/rethook.c      |  8 ++++++--
 arch/riscv/kernel/probes/rethook.c |  9 +++++++--
 arch/s390/kernel/rethook.c         |  8 ++++++--
 arch/x86/kernel/rethook.c          | 10 ++++++++--
 include/linux/llist.h              |  8 ++++++++
 include/linux/rethook.h            |  1 +
 kernel/trace/rethook.c             |  3 ++-
 8 files changed, 44 insertions(+), 11 deletions(-)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.39.3 (Apple Git-146)

