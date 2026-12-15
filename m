Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797373025;
	b=RtWi93g/iZ18yxq8psI/6aH6ErXQAK0xRGmHnv5eyvU7m5vf++77C+xeKCzpi6o4sN6H
	 UR/+6GRYlc8zfdW/j0FTxgmkWSPlgETUgHE4oTyiCZcq982MyWPXluZRVY2Rj2x8vxo0B
	 b5iCWXmBh39/h+Ot67EY3sdDi9GEHqqQwT2tPV/G/o6MmtkpLjfaNJWBymB6V9SsE5z9D
	 2iLC9lRiDXh0hSIMvHvogTZS8h1wx5t9MkOeCklOPfjYs1yG5EZVBuBvt2TTXHuf2+44r
	 CPKB/4MqsP003TIxl4IjkuVpqKWKGr0dHXjtuJLXNhkLjenJrJ6IaMkk1sBS7hUF/Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797373025;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0e6WAu7OID0EQR3oug75dJPw1EJIJdnNWlzLpLcBrhM=;
	b=gcqUe71GkvBNZvDYM5BViOmKDkcSbFKZyAed+T1nmgWdNnVcUU1ptxktY41FvMRyMSr6
	 vnJq88Xcn5ka+gaOlAe0xrXKRmU8jTYaCvokcoZbmPIvOTi/agM5g7UNLJ62S0/4X+KKj
	 M3vxknL01X2iXJpAA3f454k2zjHM2rCM8RogwjkHfp8EZhTOmtFfcmHzcyKjEbf7ZhN+B
	 cJbHiky2mpRa5RcpCmNOpnkwyi/cevKXlYDnmLx4Cg924U+xbMrG95iRsOwSjSi1uZEwf
	 TbHVePoQpI1PBWZCgRlJNsPk9N3LeiHRBvK26y9D2qA8VaFsJQgeqLSvuP+onCqu4yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F4TzW8GM;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02AFF606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:17:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02AFF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F4TzW8GM
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55fd54d5d91so11725651cf.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:17:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797373023; x=1797977823; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0e6WAu7OID0EQR3oug75dJPw1EJIJdnNWlzLpLcBrhM=;
        b=F4TzW8GMc2sQdMlrpgU3ou0/+T0d6C9uziAWAawI5ayzaZlh81HBUtB0/HM5VEBZ/L
         lxm+MadOJ8HvystQzWI3lU7kVh1OxoQ0LAOExGA25dktJ3t82/Cct7aFlu8+0LhRGn/r
         TNWY+ucndhcR7GXRRKWnTVOkI8hTl6H7TEKylJ7u5kIIG0pXmmsSuYOa6RT9w9iK3d91
         tBaBA4MmI85VA4+2YPtNG/CoXKmbwatZ35iY94Gkbc/dlQubabpTIyLZTV/AQpzv5Zyc
         dgW+k6KGahyTo89LvHZJ/Ulu42tDUIjWbdjCvLMYyjqE8aPehvY0eAJ78ibZRl4iAmE4
         yK/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797373023; x=1797977823;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0e6WAu7OID0EQR3oug75dJPw1EJIJdnNWlzLpLcBrhM=;
        b=FToiA7dxe8x82qd30oDFDPmS4KL/RAGD1aoqUG+cduXy9f5KEhsLXg8yMU5zeJNsDd
         2n2kzCZXuwM/0ELnBFo6DsBFgOw/4dcpDNmfdo/JCL+xyogcNMCClamjiYqytSMwvz/1
         jY5Vv53DHRTsg9xvQggMYpXEJ/AwY5u1rQUD8AWF8El8FZ+tJOv3zPudF2fi1vNrUFWL
         rb9UoZ6N3NNVwPK7uzk0lq6UvhD/ulMprvP8Hb1hgCotIBhsxQw965uH0SseJ3bvgBSD
         Txr09b/W5noBsw6QS/jJJNOQ24ByardTgHEh+bOHJqAcWZNclbzj+llhECHo/+UkQL2A
         rAiw==
X-Forwarded-Encrypted: i=1; AL+hErEFxoSr8ihsPpbG0OO7CA7H1t1dGO+txKNUmB2k8vtmqYLjdK7yFs2szru5cKQnTNl9K+dnv2SIZoPsKzU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEp6e5XO5XkxPkoWBQshU6nY7ljf0fE3tACVxlBciKGcEiV5MkF
	NYkZcSbYB0wE00ZwOr2dnNbS7O4+chKBYWVtzO63ko2Mq236T1gqn2FN
X-Gm-Gg: AZFdTZcBmJEyFOqLs15tsujC0CrJEQmXcl7EX9jCvtVblbhMOU6JtVTY92JYC5N0dso
	imUCpGw96RWb8fnP7H2HIfNgYHvvrUUiKaijn9aA2CNnmnQrWrduKPqhkfbUPg2Xec+uROVmCw4
	0brIir7BdffhOWXOSpDxqPMgDlD+MjrhFoyfZ7cYCLyZBQOswKGNzgGgRe/RuWVMuE6uHSLh1Ps
	iSr0HH1q/Y9d6odzLiX7wnWkPNBn77YQ9ZNUYuu50uZILW0HqNqwjram/7b88GPuVcXfdsT27FR
	ri9/gFeK5XBa/FipY4amKt7H3PYGy84E02i/crsHCmaWwh9+RK5ZpxPV2C9m/dYki1kdk6W45qV
	4Q5HDCbNaPELXsQfgBk0YskzLKMlOkuTADbV3recKoqXjKQdYMcooOKbL3uAJlfHsvMIHHZPSqb
	x3cktTA3ZW3Xnv8A434Rwjl2ZcQnqMOdr7kIkgwP6FWbvnauRETrlNVvEkGE/M0GASIXwxmbGXD
	Hmv0a88fO4fMDNu9A2WHyzcNETagwCHvUFKOPfmDjjFV5XVWWx8Y2ytO8pyH8scwmXisyT4OBC3
	TGzULfbyVDO4Zn9oTxOgQ1qBq6Lh82JPIXS/NZ9M8Or91nivUlVUL9KgXT/z3AkURdCeheKKO+a
	lod8bs/+muqSnTnFMmzbEviDoqQ==
X-Received: by 2002:ac8:5d48:0:b0:535:1d90:ebcd with SMTP id d75a77b69052e-5603dd93bc7mr13015451cf.27.1797373023000;
        Tue, 15 Dec 2026 14:17:03 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e08702fsm4825181cf.7.2026.12.15.14.17.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:17:02 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Song Liu <song@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: Jiri Olsa <jolsa@kernel.org>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Yonghong Song <yonghong.song@linux.dev>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH bpf] bpf: Fix 32-bit page offset truncation in stack_map_build_id_offset()
Date: Wed, 16 Dec 2026 01:17:00 +0300
Message-ID: <20261215221700.111-1-ndokutovich@gmail.com>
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

stack_map_build_id_offset() computes the file offset of a user stack entry
as:

    return (vm_pgoff << PAGE_SHIFT) + ip - vm_start;

The shift is evaluated as unsigned long before promotion to u64.  On
32-bit kernels unsigned long is 32 bits, so mappings at file offsets at
or above 4 GiB lose the upper bits and the build ID offset reported for
that stack frame is wrong.

Cast vm_pgoff to u64 before shifting.

Reproduced on a 32-bit i386 kernel with CONFIG_BPF_SYSCALL=y: a BPF
perf-event program calls bpf_get_stackid() with BPF_F_USER_STACK into a
STACK_TRACE map with BPF_F_STACK_BUILD_ID while a child executes code
mapped at file offset 4 GiB (pgoff 0x100000).  Before the fix, the build
ID frame for that mapping reports offset 0x5; after the fix, it reports
0x100000005.

Fixes: 615755a77b24 ("bpf: extend stackmap to save binary_build_id+offset instead of address")
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 kernel/bpf/stackmap.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/bpf/stackmap.c b/kernel/bpf/stackmap.c
index f25f5585e578..2d59641083a5 100644
--- a/kernel/bpf/stackmap.c
+++ b/kernel/bpf/stackmap.c
@@ -162,7 +162,7 @@ static inline void stack_map_build_id_set_ip(struct bpf_stack_build_id *id)
 static inline u64 stack_map_build_id_offset(unsigned long vm_pgoff,
 					    unsigned long vm_start, u64 ip)
 {
-	return (vm_pgoff << PAGE_SHIFT) + ip - vm_start;
+	return ((u64)vm_pgoff << PAGE_SHIFT) + ip - vm_start;
 }
 
 static inline void stack_map_build_id_set_valid(struct bpf_stack_build_id *id,
-- 
2.43.0

