Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797265284;
	b=VZNwN7JWXj2PBQFYOMSMiDBizXamb4J0SGJZuZEoJ0b+2noPiU3tGlgTcs9+xTi9Kwu+
	 QY/FNXEDtx9ZyD9KBdFElpC8Z+JCzOwgkqfv2I1vCoCmVW6XTwob2zIIzq0cn6g/1Yqob
	 4gx+oPoD+R4kLcVZG5+muk3Pd48WiCqIEZvAVKa+tSubstNyOkSoHHjY7KIO08zKK481L
	 PQGrDQ4bpKeKhkl4cDM7uBClUjxcNQEQIR8lH+SqmV1OY5uGW+U8AaK9RdZ1sy7CSaQzI
	 thIJrvbleVBtBwp/LKLgfMOPxzJlZjvdSGXbU2AEZfYLuMvs9zV/fjkILUWPcY+nSeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265284;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=1TBphNJxpf3W+5/QIVzrWTK3biff/NBRH4HtGO7D0qc=;
	b=uHwjgInOhR8czq20sUrfbbgqIH9ieArHczYs/lf4dNRwEsoZvVm6JhaBGEEioJLJ/vnu
	 07B98dbm6zv/YwiSTvXsLf7ZCLXNfI4zXAwQar+4AhZNFWAjXW5aQ4ISgclw7nlzYL3IZ
	 E950oo+BIOgTvjFYqh5GzCIx1DMsNSbrGJmurjh+XFmP73Fb3BymmEiEI3nik7UPaRxhM
	 X5505LSscc9FD+euylr98VlH1SeU24k24nWd2Zxu+eFwOYhbuBdt95Mzm83+i8Yfu7OIb
	 HbJzsCV+lg/SwLsdKjRbLyLVLrmorRP8t5WHTJ/N5zWkkmPOiIFoZuvp220eVMhkXhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=D7UEmf23;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32485606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:21:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32485606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=D7UEmf23
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=1T
	BphNJxpf3W+5/QIVzrWTK3biff/NBRH4HtGO7D0qc=; b=D7UEmf23GXl2wLSnv0
	m2I0byeu6qcRkpTRCotLkK4TlOJTszPciMrBzY09Fgpp0owsCgPMZdF0yRl2dJkz
	/w32kbI5C6STG6h29X4inM1h5jeQy9lIms9ecgXc1WtAfy6y1UWaLiwFESVK2IVs
	XlbTWctqatMxt/46Ls4zQtnBE=
Received: from user-ThinkStation-P920.. (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wD3p14nFyBrq_qkOQ--.38721S2;
	Tue, 15 Dec 2026 00:19:52 +0800 (CST)
From: Forest Huang <foresthhys@163.com>
To: Johannes Weiner <hannes@cmpxchg.org>
Cc: Forest Huang <foresthhys@163.com>,
	security@kernel.org,
	Suren Baghdasaryan <surenb@google.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH] sched/psi: honor Landlock capability restrictions
Date: Tue, 15 Dec 2026 00:19:51 +0800
Message-ID: <20261214161951.951902-1-foresthhys@163.com>
X-Mailer: git-send-email 2.45.2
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
X-CM-TRANSID:_____wD3p14nFyBrq_qkOQ--.38721S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ArW8tr1fuF1fKFWrXF4UCFg_yoW8Zr1UpF
	ZayFnxta1kGrW7J3yxuFsYyFW3uwn7Jr47XFZ5Kr9Yk3Wak3y0qFWayr15Wa4UZr4fArWF
	qrWqqrWIq342kaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRdwIDUUUUU=
X-CM-SenderInfo: 5iruv25wkk52i6rwjhhfrp/xtbCzwiyuWsgFyh8XgAA3a

sched/psi: honor Landlock capability restrictions

psi_trigger_create() checks CAP_SYS_RESOURCE by reading the effective
capability bitmap in the opener's credentials. This bypasses capability
mediation, so a task whose Landlock policy denies CAP_SYS_RESOURCE can
still create short-window PSI triggers and start the privileged polling
path.

Use file_ns_capable() against init_user_ns. This preserves the existing
opener-based delegation while making user namespace scope and LSM
policy part of the decision.

Fixes: 97c8386f1d74 ("landlock: Enforce capability restrictions")
Signed-off-by: Forest Huang <foresthhys@163.com>

---
The patch was prepared with assistance from DeepSeek.

Environment:
- Base commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
- Kernel: v7.4-rc5-103-gd06ce6f1eb5e, x86-64.
- Compiler: GCC 14.2.0.

Testing:
- Unpatched: two independent boots retained the short-window trigger
  that Landlock denied, while the unprivileged and allow-mode controls
  behaved correctly.
- Patched: the denied trigger was rejected.

Reproducer and logs:
https://gist.github.com/ForestHYS/8d87d3bce4b322edf7ef050ce0cdd6c5

diff --git a/kernel/sched/psi.c b/kernel/sched/psi.c
index 7c5381423..00cbd8bd3 100644
--- a/kernel/sched/psi.c
+++ b/kernel/sched/psi.c
@@ -1346,8 +1346,7 @@ struct psi_trigger *psi_trigger_create(struct psi_group *group, char *buf,
 	/*
-	 * Checking the privilege here on file->f_cred implies that a privileged user
-	 * could open the file and delegate the write to an unprivileged one.
+	 * Use the mediated capability check so Landlock restrictions apply.
 	 */
-	privileged = cap_raised(file->f_cred->cap_effective, CAP_SYS_RESOURCE);
+	privileged = file_ns_capable(file, &init_user_ns, CAP_SYS_RESOURCE);
 
 	if (sscanf(buf, "some %u %u", &threshold_us, &window_us) == 2)
 		state = PSI_IO_SOME + res * 2;

