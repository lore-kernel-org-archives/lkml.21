Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374952;
	b=wPEVuCunDzlAGx7Q1RypDmVKL5YG0cFG5aiHhiY7fPYxVVWUIV7FnVGfRaHyEOWKaYAg
	 gMJZTgaRvuZ5JJ+5FDcehvH6SW+i0J1nosuzwNuKUbMe8G5/CKMzvEAa96JNFzaY0BNEs
	 rl1yuofrihS4WWjLUSHzFYfUE129PuerC//J+0ZxtJC7Q9o8Fs3BlHnx8fAiIbtrZgTfx
	 dHAaSZmXaDnSc2Lx5ywoDF5AQFAKXT8GaMDBItpFaxMF1Xp6smnaxR+NRdre79aKB9fCQ
	 XUUZ/R7XOQTuHQ2qavqXTC+nXGtfCV/EsYXmQLpDSexJPenPikw7k+YDUw+LVSY7lgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374952;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7pDwzjr17WQ9aUnkTHfItLY1s/LURmngYIa7Mvqu3cw=;
	b=1Auo4PLaInv1SLf+k8bD8Rwy6GL4ZTnw+64GvJ2pkg7vUpf98RygqrTA1P2SYslRTHh2
	 nZzr7wORn7Pi4BtJ1IhHug89fuJbp7MImyRLGrduXHH5IYAdqW8P841eMAGwZ3XEtyfax
	 b4OhdP7NGyeCLDXC1y/m/4LAe7yviyF3ow/Z/4MOQ1MUWT9B3palIZomsgHUPlOEko+M3
	 lVIycHrEpASs2U3KUBLY2oZx6+/4t8XU8D/76ytBUiFg2F5x04VpCNkAtObmkS8nzqyOx
	 O0108VvweP3Bs24oclC1ISfradJFlpqA1h5hZwKpeXuuAPXbXqnLTbOW/uw+yibVcJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=gN9nkOCn;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B19A0606A338
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 09:02:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B19A0606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=gN9nkOCn
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3ae691283ecso436384a91.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 01:02:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796374951; x=1796979751; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7pDwzjr17WQ9aUnkTHfItLY1s/LURmngYIa7Mvqu3cw=;
        b=gN9nkOCnTghuHm+J10PMOb9k57qknPW4IFskJPwbc7aQST6/j15mf6ZhP4b0FBt+xY
         KLX1Sq+pa3QyAAnm8m9rHL7J4NiW8Upw4XSfMordLNlMpy7GcsTKB+ixWMf0h6iOsWVl
         ZnLuyqviMLrkbCXneMdnVv1UTdfPSESBoMMddlFV2oyylFZlUf1ZUMPUx60ssV77jcuA
         4nhjASGUfPmn4zXZ4t9HGejhht4zoSy9V2UcOW+s6Ia5mxD2uQIG0QF/nof8soNmcDUI
         8o55sK4pvm75VriADwGcGjGKx+i+T8SjWbNm7SxFhG7fTpAtdIgXFt1Hbul21LaKVXxH
         IkdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374951; x=1796979751;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=7pDwzjr17WQ9aUnkTHfItLY1s/LURmngYIa7Mvqu3cw=;
        b=BEAVkjvXv45uGHUm8900aQuIJeYKNMfeE32y/ErYiqb++gJobOQ/rqURmH+RtbYWCY
         AjQv8UTc5ZqIuTYBroKE6Mb2owsmecyaw7l4trOUD6bvAN7Dq5jZ81hop5HxUj4aYK4N
         M3KcNE8To3biGohMCVmauByQ5gPaiHS+NZ9iTtG++f0ptNZbmj3vqkxVhZ237QiJQVuO
         MX9IE4STw0Vf4uXMgJEWkL0SkJy6rRi/spitaKS+OU6UV0xL6MuH6ctL1ZLHji5oO8uo
         MDNIb9TlDwq2U/7urqYF6yyNpBy1HZSyTh2MY7TPWPciWlBxSHH0eoumdO4bshg7xdZY
         3C8w==
X-Forwarded-Encrypted: i=1; AL+hErGAiN6LSoNUN207l0W+0VQbNqMHwKQCSlhDSbJWjLO3C0uVUi/c037LaXXPxtR2Knx0jkVMAHGc+nReHuo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/17QMhcjMaEeizTX5IV3+CcWIEPNxyHOn3UhIVzdT9vU6iLCNM
	fahJVSTbqUoYZopwsqJG75iexf6XEsgHlVvX15CCzHltXlM3kyQamBG9ieDgTGjtsgk=
X-Gm-Gg: AZFdTZdD7XP5F4k9KS/qqN8V5r9BnTZFuNFAJaRyQIN5WSQV4LXSzRBuciCO1JeBtHk
	aIthvHApEmkbAQuL/eDlHkaBl3RK8lGdSNDupCHojMmg8Tow/X+AeBLKCZ+VvxKDgMKYCqbsZke
	UNP9/IEWj6LDQmtwgMg6azEQS49/WeHBec/Ptbv/BLnWn91YctQJVHP3ekt+3QBiUnDslCrg7BJ
	9iEFQaPAMSz9jlEbmLPXoJ+uBXiOW0K+8ZjRBji4RjvOZOmWEzxuBibtgxx738GeahFJ6xS77dc
	NbmfCx2NmMpecW6aR/4TGf/mmq8y6lNvaXBH9bh65Rnzz3iH4ST58/RlpoNnKGnD0Y5H85srdUl
	Kgthg3GnprL4kMzyXjKTdhmrVU2E+HiKChviRiCsW5fLRPBWYgxb4Ji5OibcTRRbRopUrxrw8QQ
	IsAes9w47ZrKc3SmrElDz8dmuVcZGMAspb5YIq7OjZxxkTf10X9m5aroB9iroEQmJYfpso1xeBJ
	OJDfoDUQfuoz/PJzEzAACoQQisY6rhR3eRF3g/Vg8nYOmxzOHLVPL+Z19pMfJr8l712x/O56U0i
	IWloyPW9pRbt49lKNNrO8eO9TGKivAQgZq4cFGWd7cOMbWmao7ag1hyQYemB1BuhVT8=
X-Received: by 2002:a17:90b:4c02:b0:3b5:32db:130 with SMTP id 98e67ed59e1d1-3b5e0619bd3mr740139a91.13.1796374950639;
        Fri, 04 Dec 2026 01:02:30 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843862sm8255173a91.2.2026.12.04.01.02.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 01:02:30 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	dennis@kernel.org,
	tj@kernel.org,
	cl@gentwo.org,
	oleg@redhat.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	bjorn@kernel.org,
	pulehui@huawei.com,
	puranjay@kernel.org,
	broonie@kernel.org,
	cuiyunhui@bytedance.com,
	dave@stgolabs.net,
	david.laight.linux@gmail.com,
	jszhang@kernel.org,
	tglx@kernel.org,
	conor.dooley@microchip.com,
	thuth@redhat.com,
	ajones@ventanamicro.com,
	ben.dooks@codethink.co.uk,
	rkrcmar@ventanamicro.com,
	samuel.holland@sifive.com,
	zong.li@sifive.com,
	debug@rivosinc.com,
	seanwascoding@gmail.com,
	andybnac@gmail.com,
	menglong8.dong@gmail.com,
	cyrilbur@tenstorrent.com,
	wangruikang@iscas.ac.cn,
	atishp@rivosinc.com,
	apatel@ventanamicro.com,
	arnd@arndb.de,
	nathan@kernel.org,
	nick.desaulniers+lkml@gmail.com,
	morbo@google.com,
	justinstitt@google.com,
	qingfang.deng@siflower.com.cn,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	bpf@vger.kernel.org,
	linux-arch@vger.kernel.org,
	llvm@lists.linux.dev
Subject: [PATCH v12 10/10] riscv: select HAVE_CMPXCHG_LOCAL
Date: Fri,  4 Dec 2026 16:58:58 +0800
Message-Id: <20261204085859.42277-11-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261204085859.42277-1-cuiyunhui@bytedance.com>
References: <20261204085859.42277-1-cuiyunhui@bytedance.com>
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

Select HAVE_CMPXCHG_LOCAL so mm/vmstat.c and lib/percpu_counter.c can use
this_cpu_try_cmpxchg() for local counter updates instead of masking
local interrupts.

Suggested-by: Davidlohr Bueso <dave@stgolabs.net>
Link: https://lore.kernel.org/r/20260826010748.zphu3wh2hlm4t4o2@offworld
Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 Documentation/features/locking/cmpxchg-local/arch-support.txt | 2 +-
 arch/riscv/Kconfig                                            | 1 +
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/Documentation/features/locking/cmpxchg-local/arch-support.txt b/Documentation/features/locking/cmpxchg-local/arch-support.txt
index 127e8159adaa6..c9811fb5ddfd4 100644
--- a/Documentation/features/locking/cmpxchg-local/arch-support.txt
+++ b/Documentation/features/locking/cmpxchg-local/arch-support.txt
@@ -20,7 +20,7 @@
     |    openrisc: | TODO |
     |      parisc: | TODO |
     |     powerpc: | TODO |
-    |       riscv: | TODO |
+    |       riscv: |  ok  |
     |        s390: |  ok  |
     |          sh: | TODO |
     |       sparc: | TODO |
diff --git a/arch/riscv/Kconfig b/arch/riscv/Kconfig
index 5d1bab5ff3316..11cbc682bd628 100644
--- a/arch/riscv/Kconfig
+++ b/arch/riscv/Kconfig
@@ -163,6 +163,7 @@ config RISCV
 	select HAVE_ARCH_VMAP_STACK if MMU && 64BIT
 	select HAVE_ASM_MODVERSIONS
 	select HAVE_BUILDTIME_MCOUNT_SORT
+	select HAVE_CMPXCHG_LOCAL
 	select HAVE_CONTEXT_TRACKING_USER
 	select HAVE_DEBUG_KMEMLEAK
 	select HAVE_DMA_CONTIGUOUS if MMU
-- 
2.39.5

