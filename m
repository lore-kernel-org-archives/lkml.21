Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798438639;
	b=2575l+zEgZLF9c/IY4fNFlj+pCRcvaoYqoUfZ5p8wjoTHcedz4WbUsV3q2VwMnKVk7F9
	 9Upddfb1oL8oJSr0Jna0/VVp/Noopf679acufR2Rq6zP1qDk8gYiG5iybqE3QnhnIyXLL
	 smtVwI5jSHSCjr45jHPA9umJuqHw+UKOW4wnbgaKPduuvBuSLUyzWjuijct1PgBZrHjnE
	 yNr+kfbaI1ql0wXZ+bhz4e782EBNs1m18N7igO1mft2jjzcmXqL7OxOE8j4StducgQ2h3
	 PYv84jCzJO5lG98jUOlW8RVkTpMNdMGPjnjpDKiCaV7z/FGqfrny3XUAmLzTkihDpIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798438639;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TYTBicPDz3r4n5pF7YfguQLUnuKfNz9i7YG/QUIlIk4=;
	b=T6bw9dgCelRJzSwejlX5Upf6MpLEDF1qbU94KxehtXWOHp2AuWuWENMUU65PY0lR3Ith
	 UYacGus4v39/mfANUC6YJDNGkbZv1nr9ojAIsvZGMbUoYikr9PfX4cR7UyGihSfUGu5R5
	 1lCaXCgin/XMtKSoeycbReLih4dVbkAxMxrCgIrgCQ3cGUnXAC8OgP5RXxkI2M7ZBfdDn
	 28KDYm4H3E1Zci2+ZA9oWls3ashz1boB17XCQqRzPjlaj1IKalukEdkMrnAeik8bhxtld
	 xjRgOC24N8AvFpz2Tgj+5nl1A5Od9nT3ZYsEvUcBVr6/sXRAg5SRtTeDsPlQWVKmT2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lhWtTDIR;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E2FD606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 06:17:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E2FD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lhWtTDIR
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b9c5e97dbfso2945705a91.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 22:17:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798438638; x=1799043438; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TYTBicPDz3r4n5pF7YfguQLUnuKfNz9i7YG/QUIlIk4=;
        b=lhWtTDIRVfqfaGl1G52EaZ6/s0mdzo/vUxwzaAueH26V3tVPNT2Bt/7EI4Wm7rRMgW
         HJLQhJiGMZ5kpmA17l8QTTE4zZ7I9+rN3pqshcmoDrnID86s+xZV7EIJOSQ97ODCpi9K
         f85qtgVi2HPaV/R1ytUwEv7yXHrAv6mpYAX29N5FXljRMPzauqOd7vPtYydQle1J332z
         UvBQ6V4DejrY6vQZEwjtH4GSd4Lb100cyXVI2UTIWCvd9i0psYiflUsw5QsN1NK0sWZg
         aSRz1Q/5WFdR/E4YTbXijq6bXzSA9Q6Si7wRVSiYKoaw2zMz1k9nUx0Jma4m5yhWlYvh
         7yKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798438638; x=1799043438;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TYTBicPDz3r4n5pF7YfguQLUnuKfNz9i7YG/QUIlIk4=;
        b=M2ywjjYUfkqoY9gLGurKWSSkwTtFX8iPEekCYKvkK3J8jrUBekxRxvGzb+m+Tt3me5
         Eoyo2eiO32XHDGSJY+cs7LZH/zJNv8dm0Fv7WsN4jvLuKC70s3cz2aoEwJFFdOJ6njkd
         Suadc5xZQxt/0a4VFxg1u/cOhQqidxMsECYIni4jylCk3oWFz9G3rFpYL/TaRQfcmzbj
         byTiMnfIODVNglUALZ4c/vSFLO+MNQnMUflWjExLOuECmsZ6BubEkHdFTWg/qtfgbQMP
         Sjwdh6fZvxafVbD7LWrW4S8IXVEQ//Rk+HHf29pOk4FqfXEBUmapVmFe4sFJYpjTBQUe
         eCRQ==
X-Forwarded-Encrypted: i=1; AL+hErFt7dGrJ9F9ks8WeDHgzsoWpV0HOTXw4J0tE6c39R8oAO3KWRvJC5j0aKhjF1sEHNa4hC37LXUQ0ZbWUO8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGrGTUvf61VoO3fkP1r8ZsDoUHhKbOeA0a7s5L5VeVhgsIdqx80
	xgLa0s0IWTdlgzi+2FK8KQ2wYyOEkNpqoK/4c4njilX/meNX5ax6r11n
X-Gm-Gg: AZFdTZd8aPxwCU/K0XWbceJNRTHIxIJB81jEomJb/HnLpvty5pK4ORDeOSZtVV1CqqG
	DtEU8cUS5xDblGHgpClUsmnFA6w+JLLD8MHZERD44G8iDyizaJfZ3U3cCLL7S+3Vt6x1TTAgNkZ
	fb8hC4p7AW4L1NTR8wOPwbVp7/u3ZK/44vY4e0F8Dxs+qxWeGXVvNxy/xHa1EO0CLUmy3UkOnz9
	qMadfAJ/NyKwvW5E1EBWWS4OWZ9tOIdUw6cvImjkp6g+CBCPv5+0QjTp7PnLb6XFIBRDcvGopso
	wYF/gbc9wO8VndoLXGq2fymcZkOlGuFk8T/OCMJb8MsbkrHfuBBkxhmFRKXYLwI/GbFuf9+TG9g
	F6EpM8AIN6imh78hrBwxAASvyKPktxC/CMX+Hhqf/NdCB3JbHXymkq2WJf9n/Y1SrZMG3+TRwXf
	cA/jy3KHwMu8W6/QAu7oyZYEvFPOv1jY76z/A1aLQ83GMvjdrX6Gih7MGkreSyo1d0HyZ+rnTxJ
	cwlbHW6p9x+EotDqEGCqFVRuMntadEzZ8ZvfT54AlS+9pLOttxVfOb3ZtZz+Dyhe1VYWMyCMZGP
	U9EU6RNzsRHfuCkXu3dBzwoQkQvEv/VON+kfJwtL6KM3x8o4nKMYXZ/J5O3X11yj
X-Received: by 2002:a17:90b:2807:b0:3b9:b938:9035 with SMTP id 98e67ed59e1d1-3bbbb7de9b4mr15651973a91.57.1798438638330;
        Sun, 27 Dec 2026 22:17:18 -0800 (PST)
Received: from ustb520lab-MS-7E07.. ([123.124.147.27])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d142a3dsm18924076a12.12.2026.12.27.22.17.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 22:17:18 -0800 (PST)
From: Jiaming Zhang <r772577952@gmail.com>
To: Alexander Potapenko <glider@google.com>,
	x86@kernel.org,
	kasan-dev@googlegroups.com
Cc: Marco Elver <elver@google.com>,
	linux-kernel@vger.kernel.org,
	Jiaming Zhang <r772577952@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] x86/kmsan: keep CPU entry areas contiguous under KMSAN
Date: Mon, 28 Dec 2026 14:17:11 +0800
Message-ID: <20261228061711.2548553-1-r772577952@gmail.com>
X-Mailer: git-send-email 2.43.0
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

On x86_64, KMSAN maps addresses in the CPU entry area to per-CPU shadow
and origin arrays in arch_kmsan_get_meta_or_null().  It calculates the CPU
number linearly from the virtual address:

	if ((addr64 < CPU_ENTRY_AREA_BASE) ||
	    (addr64 >= (CPU_ENTRY_AREA_BASE + CPU_ENTRY_AREA_MAP_SIZE)))
		return NULL;
	cpu = (addr64 - CPU_ENTRY_AREA_BASE) / CPU_ENTRY_AREA_SIZE;
	off = addr64 - (unsigned long)get_cpu_entry_area(cpu);

When KASLR is enabled, init_cea_offsets() places each CPU's entry area at
a random slot across the 512 GiB CPU_ENTRY_AREA_MAP_SIZE region starting
at CPU_ENTRY_AREA_PER_CPU.  Dividing by CPU_ENTRY_AREA_SIZE then produces
a random slot index instead of a CPU number.

Passing that index to get_cpu_entry_area() accesses __per_cpu_offset[] out
of bounds in cea_offset() and dereferences arbitrary kernel memory as a
per-CPU base pointer, causing a UBSAN out-of-bounds report and a kernel
Oops (for example, in get_desc() during UMIP emulation).

Disable CPU entry area randomization in init_cea_offsets() when KMSAN is
enabled, matching how KASAN skips memory KASLR.  Calculate the offset from
CPU_ENTRY_AREA_PER_CPU in arch_kmsan_get_meta_or_null(), reject addresses
outside nr_cpu_ids slots or non-possible CPUs, and keep the lookup O(1).

Fixes: 97e3d26b5e5f ("x86/mm: Randomize per-cpu entry area")
Fixes: ce732a7520b0 ("x86: kmsan: handle CPU entry area")
Cc: stable@vger.kernel.org
Signed-off-by: Jiaming Zhang <r772577952@gmail.com>
---
This patch fixes the issue "UBSAN: array-index-out-of-bounds in
get_cpu_entry_area", which was found by our modified syzkaller.  The
kernel config, kernel console output, and reproducer are available on
Google Drive:
https://drive.google.com/drive/folders/1_254fNElKrnwat2fkWA_GmED4PzGHs5h?usp=sharing

 arch/x86/include/asm/kmsan.h | 15 +++++++--------
 arch/x86/mm/cpu_entry_area.c |  3 ++-
 2 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/arch/x86/include/asm/kmsan.h b/arch/x86/include/asm/kmsan.h
index d91b37f5b4bb..fa347e5918ad 100644
--- a/arch/x86/include/asm/kmsan.h
+++ b/arch/x86/include/asm/kmsan.h
@@ -13,6 +13,7 @@
 
 #include <asm/cpu_entry_area.h>
 #include <asm/processor.h>
+#include <linux/cpumask.h>
 #include <linux/mmzone.h>
 
 DECLARE_PER_CPU(char[CPU_ENTRY_AREA_SIZE], cpu_entry_area_shadow);
@@ -29,18 +30,16 @@ DECLARE_PER_CPU(char[CPU_ENTRY_AREA_SIZE], cpu_entry_area_origin);
  */
 static inline void *arch_kmsan_get_meta_or_null(void *addr, bool is_origin)
 {
-	unsigned long addr64 = (unsigned long)addr;
+	unsigned long off = (unsigned long)addr - CPU_ENTRY_AREA_PER_CPU;
 	char *metadata_array;
-	unsigned long off;
-	int cpu;
+	unsigned int cpu;
 
-	if ((addr64 < CPU_ENTRY_AREA_BASE) ||
-	    (addr64 >= (CPU_ENTRY_AREA_BASE + CPU_ENTRY_AREA_MAP_SIZE)))
+	if (off >= nr_cpu_ids * CPU_ENTRY_AREA_SIZE)
 		return NULL;
-	cpu = (addr64 - CPU_ENTRY_AREA_BASE) / CPU_ENTRY_AREA_SIZE;
-	off = addr64 - (unsigned long)get_cpu_entry_area(cpu);
-	if ((off < 0) || (off >= CPU_ENTRY_AREA_SIZE))
+	cpu = off / CPU_ENTRY_AREA_SIZE;
+	if (!cpu_possible(cpu))
 		return NULL;
+	off %= CPU_ENTRY_AREA_SIZE;
 	metadata_array = is_origin ? cpu_entry_area_origin :
 				     cpu_entry_area_shadow;
 	return &per_cpu(metadata_array[off], cpu);
diff --git a/arch/x86/mm/cpu_entry_area.c b/arch/x86/mm/cpu_entry_area.c
index 9fa371af8abc..bd7fe0073cb3 100644
--- a/arch/x86/mm/cpu_entry_area.c
+++ b/arch/x86/mm/cpu_entry_area.c
@@ -30,7 +30,8 @@ static __init void init_cea_offsets(void)
 	unsigned int max_cea;
 	unsigned int i, j;
 
-	if (!kaslr_enabled()) {
+	/* KMSAN relies on contiguous per-CPU entry areas for O(1) lookup. */
+	if (!kaslr_enabled() || IS_ENABLED(CONFIG_KMSAN)) {
 		for_each_possible_cpu(i)
 			per_cpu(_cea_offset, i) = i;
 		return;

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.43.0

