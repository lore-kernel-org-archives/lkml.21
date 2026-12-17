Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520677;
	b=ZA3A5Xx0QFZUpecvEqcgTqbUdZGjDPVeLh6oMoGVaOPufPirXFurJJDbEA1L+nwponf6
	 tWXsq8heuB8jDs51/acs3do3ZpgJwyHjoFXojbSC++bkCIzIbaPi6kH9YAjLYTU6fdGXS
	 loIub9d530k46FHuF+8e3nUnSJ2wjtiY7JpO4KzmK+p4/QDH7gZJrWQUMd8IMtgpPcMVX
	 EUPc+L5cAMwN4ur61XKHQolKYDDFR3HR/USZxlBk4ApQ8W78X5PHp2BAZz7CUUa9bqZgy
	 UA9iRzQmfR379zvRUep6RAAgxUpFK8Z91ZFo897GcOCTZ2KyWheXUILZRyaXTpbD4CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520677;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=JEg38gWNkBwlYYbHs8HuhJ9ir6ch9F1SmuHWxGgMjzg=;
	b=wXf97UqWj3oxJBB85OZDzYW9CqFypC2lVxzQJf7ZSD4XZwbBbduLfZbI1AoUkyRjoxB3
	 Lsqly3IAceZIpfWOrIWglgBmdxstD4496atcuCN31PrqSF4i2+2xDeVtM2dU4OOYXI3xO
	 mIfSzGzWjNU1X3Jk1vE0ePWcxVJSHtMa/E3j9bPEPZjec+28fOWrXp8r4omEOyGxs8RLf
	 f9G1V4dRHhuwKBJfyjbwcQ8tAKxTOwYF82cFJK9OZhACdicftpPZrWRgGaHMg0I8hlFkL
	 AP70HIY1nLU4DrLLNXSFCLNbn03dRd44mc7KIq923WyJJzV/qGlHiOsB8U4Nil3IZUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=es1E7FSh;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 989E5606A337
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:17:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 989E5606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=es1E7FSh
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 5925A1A1AFC;
	Thu, 17 Dec 2026 15:17:55 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 2C57D604ED;
	Thu, 17 Dec 2026 15:17:55 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C96B5103C1249;
	Thu, 17 Dec 2026 16:17:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797520674; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=JEg38gWNkBwlYYbHs8HuhJ9ir6ch9F1SmuHWxGgMjzg=;
	b=es1E7FShc2mf0UQQghE0dy+L8+2JSisGyKxnM3rN323V+cyKgdPI3mFj9stWbuA59aHiNt
	cD5X6XEYD+p6uwqrJ7GZtVrzvi+xTgW7x14MoW3Kzt/7N4FpwhR7CVKRBCN4pKH0szfuD0
	jxpO4ViwW8rmjOOS5yGEpJk+Ft9J2s06lEq9KXI+sMWtsq5gaxS+R6i031+7jG0EmzZ8hq
	u+bYs43vNpN0ayrIbYwsnWOCkamE3/7YP4XMooda6hDqyRPoVSs+H7EgoMeHHLiEweBqJN
	LU13lgazAoONP7oDz7p4DLteq3EojtOkBBi+On957CSwsuphoyZq+FO9tYSEfw==
From: =?utf-8?q?Alexis_Lothor=C3=A9_=28eBPF_Foundation=29?= <alexis.lothore@bootlin.com>
Date: Thu, 17 Dec 2026 16:17:27 +0100
Subject: [PATCH bpf-next 5/8] samples/bpf: drop the tracex4 sample
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-drop_kprobe_samples-v1-5-561ac9b1a3b9@bootlin.com>
References: <20261217-drop_kprobe_samples-v1-0-561ac9b1a3b9@bootlin.com>
In-Reply-To: <20261217-drop_kprobe_samples-v1-0-561ac9b1a3b9@bootlin.com>
To: Alexei Starovoitov <ast@kernel.org>, 
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
 Eduard Zingerman <eddyz87@gmail.com>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
 Emil Tsalapatis <emil@etsalapatis.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, Rong Tao <rongtao@cestc.cn>, 
 "Daniel T. Lee" <danieltimlee@gmail.com>
Cc: ebpf@linuxfoundation.org, 
 Bastien Curutchet <bastien.curutchet@bootlin.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, bpf@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Alexis_Lothor=C3=A9_=28eBPF_Foundation=29?= <alexis.lothore@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

The tracex4 sample hooks bpf programs on allocation/free functions and
collect statistics in a hashmap keyed by the calling function IP. The
data is collected periodically by the userspace part.

The bpf selftests already cover the bpf features used in this sample:
- kprobe/kretprobe programs are used as a base for plenty of selftests,
  either for kprobes testing or for other features
- hashmap maps are used in plenty of selftests

Drop the sample.

Signed-off-by: Alexis Lothoré (eBPF Foundation) <alexis.lothore@bootlin.com>
---
 samples/bpf/.gitignore     |  1 -
 samples/bpf/Makefile       |  4 --
 samples/bpf/tracex4.bpf.c  | 54 --------------------------
 samples/bpf/tracex4_user.c | 96 ----------------------------------------------
 4 files changed, 155 deletions(-)

diff --git a/samples/bpf/.gitignore b/samples/bpf/.gitignore
index 7eed1d6c3590..45b89b690323 100644
--- a/samples/bpf/.gitignore
+++ b/samples/bpf/.gitignore
@@ -26,7 +26,6 @@ test_current_task_under_cgroup
 test_lru_dist
 test_map_in_map
 test_probe_write_user
-tracex4
 tracex5
 xdp_adjust_tail
 xdp_fwd
diff --git a/samples/bpf/Makefile b/samples/bpf/Makefile
index 492fd2054865..216ebcafefd4 100644
--- a/samples/bpf/Makefile
+++ b/samples/bpf/Makefile
@@ -12,7 +12,6 @@ tprogs-y += fds_example
 tprogs-y += sockex1
 tprogs-y += sockex2
 tprogs-y += sockex3
-tprogs-y += tracex4
 tprogs-y += tracex5
 tprogs-y += lathist
 tprogs-y += offwaketime
@@ -47,7 +46,6 @@ fds_example-objs := fds_example.o
 sockex1-objs := sockex1_user.o
 sockex2-objs := sockex2_user.o
 sockex3-objs := sockex3_user.o
-tracex4-objs := tracex4_user.o
 tracex5-objs := tracex5_user.o $(TRACE_HELPERS)
 lathist-objs := lathist_user.o
 offwaketime-objs := offwaketime_user.o $(TRACE_HELPERS)
@@ -73,7 +71,6 @@ always-y := $(tprogs-y)
 always-y += sockex1_kern.o
 always-y += sockex2_kern.o
 always-y += sockex3_kern.o
-always-y += tracex4.bpf.o
 always-y += tracex5.bpf.o
 always-y += tcbpf1_kern.o
 always-y += tc_l2_redirect_kern.o
@@ -150,7 +147,6 @@ endif
 
 TPROGS_LDLIBS			+= $(LIBBPF) -lelf -lz
 TPROGLDLIBS_xdp_router_ipv4	+= -lm -pthread
-TPROGLDLIBS_tracex4		+= -lrt
 TPROGLDLIBS_map_perf_test	+= -lrt
 
 # Allows pointing LLC/CLANG to a LLVM backend with bpf support, redefine on cmdline:
diff --git a/samples/bpf/tracex4.bpf.c b/samples/bpf/tracex4.bpf.c
deleted file mode 100644
index d786492fd926..000000000000
--- a/samples/bpf/tracex4.bpf.c
+++ /dev/null
@@ -1,54 +0,0 @@
-/* Copyright (c) 2015 PLUMgrid, http://plumgrid.com
- *
- * This program is free software; you can redistribute it and/or
- * modify it under the terms of version 2 of the GNU General Public
- * License as published by the Free Software Foundation.
- */
-#include "vmlinux.h"
-#include <linux/version.h>
-#include <bpf/bpf_helpers.h>
-#include <bpf/bpf_tracing.h>
-
-struct pair {
-	u64 val;
-	u64 ip;
-};
-
-struct {
-	__uint(type, BPF_MAP_TYPE_HASH);
-	__type(key, long);
-	__type(value, struct pair);
-	__uint(max_entries, 1000000);
-} my_map SEC(".maps");
-
-/* kprobe is NOT a stable ABI. If kernel internals change this bpf+kprobe
- * example will no longer be meaningful
- */
-SEC("kprobe/kmem_cache_free")
-int bpf_prog1(struct pt_regs *ctx)
-{
-	long ptr = PT_REGS_PARM2(ctx);
-
-	bpf_map_delete_elem(&my_map, &ptr);
-	return 0;
-}
-
-SEC("kretprobe/kmem_cache_alloc_node_noprof")
-int bpf_prog2(struct pt_regs *ctx)
-{
-	long ptr = PT_REGS_RC(ctx);
-	long ip = 0;
-
-	/* get ip address of kmem_cache_alloc_node_noprof() caller */
-	BPF_KRETPROBE_READ_RET_IP(ip, ctx);
-
-	struct pair v = {
-		.val = bpf_ktime_get_ns(),
-		.ip = ip,
-	};
-
-	bpf_map_update_elem(&my_map, &ptr, &v, BPF_ANY);
-	return 0;
-}
-char _license[] SEC("license") = "GPL";
-u32 _version SEC("version") = LINUX_VERSION_CODE;
diff --git a/samples/bpf/tracex4_user.c b/samples/bpf/tracex4_user.c
deleted file mode 100644
index a5145ad72cbf..000000000000
--- a/samples/bpf/tracex4_user.c
+++ /dev/null
@@ -1,96 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0-only
-/* Copyright (c) 2015 PLUMgrid, http://plumgrid.com
- */
-#include <stdio.h>
-#include <stdlib.h>
-#include <signal.h>
-#include <unistd.h>
-#include <stdbool.h>
-#include <string.h>
-#include <time.h>
-
-#include <bpf/bpf.h>
-#include <bpf/libbpf.h>
-
-struct pair {
-	long long val;
-	__u64 ip;
-};
-
-static __u64 time_get_ns(void)
-{
-	struct timespec ts;
-
-	clock_gettime(CLOCK_MONOTONIC, &ts);
-	return ts.tv_sec * 1000000000ull + ts.tv_nsec;
-}
-
-static void print_old_objects(int fd)
-{
-	long long val = time_get_ns();
-	__u64 key, next_key;
-	struct pair v;
-
-	key = write(1, "\e[1;1H\e[2J", 11); /* clear screen */
-
-	key = -1;
-	while (bpf_map_get_next_key(fd, &key, &next_key) == 0) {
-		bpf_map_lookup_elem(fd, &next_key, &v);
-		key = next_key;
-		if (val - v.val < 1000000000ll)
-			/* object was allocated more then 1 sec ago */
-			continue;
-		printf("obj 0x%llx is %2lldsec old was allocated at ip %llx\n",
-		       next_key, (val - v.val) / 1000000000ll, v.ip);
-	}
-}
-
-int main(int ac, char **argv)
-{
-	struct bpf_link *links[2];
-	struct bpf_program *prog;
-	struct bpf_object *obj;
-	char filename[256];
-	int map_fd, j = 0;
-
-	snprintf(filename, sizeof(filename), "%s.bpf.o", argv[0]);
-	obj = bpf_object__open_file(filename, NULL);
-	if (libbpf_get_error(obj)) {
-		fprintf(stderr, "ERROR: opening BPF object file failed\n");
-		return 0;
-	}
-
-	/* load BPF program */
-	if (bpf_object__load(obj)) {
-		fprintf(stderr, "ERROR: loading BPF object file failed\n");
-		goto cleanup;
-	}
-
-	map_fd = bpf_object__find_map_fd_by_name(obj, "my_map");
-	if (map_fd < 0) {
-		fprintf(stderr, "ERROR: finding a map in obj file failed\n");
-		goto cleanup;
-	}
-
-	bpf_object__for_each_program(prog, obj) {
-		links[j] = bpf_program__attach(prog);
-		if (libbpf_get_error(links[j])) {
-			fprintf(stderr, "ERROR: bpf_program__attach failed\n");
-			links[j] = NULL;
-			goto cleanup;
-		}
-		j++;
-	}
-
-	while (1) {
-		print_old_objects(map_fd);
-		sleep(1);
-	}
-
-cleanup:
-	for (j--; j >= 0; j--)
-		bpf_link__destroy(links[j]);
-
-	bpf_object__close(obj);
-	return 0;
-}

-- 
2.56.1

