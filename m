Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798554608;
	b=CrHfmK7CwvUeAPc586UdhvTVQkvy02V+ESLT/C65flGDdVloP+07QWjoWp82yVy4X4HD
	 Lzmnncazy3X2uJHnLPlkzrbS9pgvDLGJxyr15zsu81gkoHjM3Er3+WtSZM1bvhh/8cCqk
	 Rqj8J2zO8+L6VjWKgNF1K5YwnfPM1DEcnmI+n2SIg9KTgHB8Ndu0d0+FoGTWnZ1gO1SHP
	 t9R3qqB0dg2/+mmMRycO9uIPX9JKhJHxcpE3+/vvF1YgY1Dc8/qoL8nXLiqdAyv2FVT+b
	 R+5SzMiSC7Ak2mlY/MHu4ijeA8JMAh8DRDMS+QSLy2Ql72PZmvMuqjHqGfpFYnTAj3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798554608;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=l1PLZjgiGVWU9zDcabD2DaEt9n1P4y+TUKmdh4y5Tzo=;
	b=aFfdMuwOgm0s51pAIarxvkq8qHnSVwFK5EJj3Y5Nl1+AbLxWAqek7KR2EWGC0SlC54wn
	 80uKWPFcR8Px6iDxt2Dj3fuTUBeR5Ch555UWql6U88gMgp3WEKViJ/FPWZH/3IPLmDMQY
	 /7rETX4OaRRccU3J8DaibgGNJnWEUsuFxtKDV4b+NRNM5s2HxIOLmotuBQq5YXb2c8RD1
	 YWjkfbeWfG8HpBjBzpOFPK1XBbNrIMlJkENbDj5fm6uwcNYh3ln7Tq27xfOeirZDWmyJp
	 OQ99WkobTGf0JLHbPtutLj2hQhyunlAtH9g6CZsBvNNkEjsTlCtaNbfknStT+CkQgBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="wrS/ryEY";
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EE4D606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 14:30:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EE4D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wrS/ryEY
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3bb6841cc91so1003175a91.3
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 06:30:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798554607; x=1799159407; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=l1PLZjgiGVWU9zDcabD2DaEt9n1P4y+TUKmdh4y5Tzo=;
        b=wrS/ryEYMOx6l7NeA3yMxhm6aZCtUTks0o9cPFBzeh99UNKJjICa4DpOEhaj8Ek9t8
         rjqQJQlEtdOPbChzQ3RlW5ENYo+GPWkkTLb8TR58FmhuYibhTUwCFxu1mnnK1FqW+A1u
         USOHU04tM7MCkTtdwQhguMDHL98YPEwTi0lwwCk4o7ifsNnMBS/liHLB0XSnnIywi/Cv
         x+sQrmCEiKiXyPS6+6T3clmkggZe1Htcoalx7rjwV9DfjiVuMxkK1XrIjCZ5es9j1NIq
         W6VHmKAGSyGLhqRUp8i63ml9a95fZwZKoIsR7wq8hlHp9NwusRmPfECjCtz7kFaz6kyE
         Dgzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798554607; x=1799159407;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l1PLZjgiGVWU9zDcabD2DaEt9n1P4y+TUKmdh4y5Tzo=;
        b=aRLl04iFoPMH74qg+8cOBchpTCk1fYuGXHv1VnLONK83uhvwn2ttNG9cdSKXKoO1X8
         nsMYA0g/DzdIdgUSkXkWkgULjq4Iz5nlXtB2Z9VzSNlrYoxCtOYdrmO6yzLLFVLaYuun
         qRNtr/Cl8XAMwc8gA7Hj/vWin5ED71GjlvQovLfuF0f1uRdT2+5mONSkB5+NIxZKa9D6
         D9fPAvpeL0dkV2NasgOmJz3VdCRD8rqDy3sWspKJ+qIyF8o1SiLkl0tXsj241fvczY4o
         EFONS/1HTvMdbrLAt93spqLUwWf9sBJgwj2CVD9xOWLj8Vp/AuqSb2XiufT0+tfurC9E
         34JA==
X-Forwarded-Encrypted: i=1; AL+hErE+cEDL5lv/r60Aii0U1WrG/bnGJEG0G/1xrrqhbLsZP50cffcaQFc8d5C2JHWyQL+68PFlq0FiexMzEls=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2QKH9W7OsWrOoDgd+gAZOvCdxIDKzvhHCSv3Ch/XEWEHaLUXp
	gCt+gE+qF43bsK7eh7h17LmJh97ECN2n0Cvr4stlOp9FeJsCFwIPWgWM
X-Gm-Gg: AZFdTZeESW3ZOz4qofT/3ziQ+oGj1OHOYQl6m2Pi9nuJG7EO7nmqAYLXMC6idgJYrEs
	g5gAoxRmt0+TUjBj+yQnlTq/ePBeJutMX0Y7d4Cqcn/gjZ2K5flovH/Z3u7F0BETJ6F0i5Uw8+6
	cDyoIyf2q91dDXn5JGld4lqReFIh0JaYEzppRQx2T8rNfv5HV+fUdXLvOKlKSGBUUf+ANf1D83p
	wCskVm1nCm7tq5zD8uYogWbRXbp+BuYn428bgqP7+fKTI9zQDM42G/ygPWFVsUTPLKMBd9PSCga
	0RDj3vHBENY/JhoO5DYyov9j/O/i1/mDRu6B+QiisVGf7/UTGMHF1Gjm9b4uOHmHeSIVFqfvnS0
	cPZPxTX7Rbj7tXvTUKGZn545CC89GLIINrjb/SzpY5mF6cqi2UujLg56FXDdE/PtkzqTHKNiZwj
	AVDYv+lH4ABM/L4b9IWpMiRskJfp8M679UuReS19LaxIx/fuZr1/qFMoAkv/Tm/zzEacS3fp2kk
	EBJ1cQ/ZX+/4iR23/OlNoL+znzh9qolNcFcU9PhGAJy75MyKCochZXgD1Pn1/heuRBAxF9YRRdA
	2OF6Drhx18cBZF9BcgpBCnba+CJ4b2YCWwSClHllHOJ/BU0feubte33UXDdaPttc44DXUBY=
X-Received: by 2002:a17:90b:2745:b0:3bb:f37d:efec with SMTP id 98e67ed59e1d1-3bbf37df3f3mr24385616a91.0.1798554607406;
        Tue, 29 Dec 2026 06:30:07 -0800 (PST)
Received: from security.datascience.hku.hk ([175.159.181.20])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626801bsm22744118b3a.31.2026.12.29.06.30.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:30:07 -0800 (PST)
From: Junzhe Yu <junzheyu1@gmail.com>
To: bpf@vger.kernel.org
Cc: Martin KaFai Lau <martin.lau@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [BUG] bpf: percpu cgroup storage lookup copies round_up(value_size, 8) bytes per CPU out of a 4-byte-aligned allocation
Date: Tue, 29 Dec 2026 14:30:02 +0000
Message-ID: <20261229223002.850499986-1-junzheyu1@gmail.com>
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

Hello,

BPF_MAP_LOOKUP_ELEM on a BPF_MAP_TYPE_PERCPU_CGROUP_STORAGE map whose
value_size is not a multiple of 8 leaks 4 bytes of foreign percpu chunk
memory per CPU to userspace, for value_size % 8 in 1..4. The bug has been
there since the map type was introduced (b741f1630346, "bpf: introduce
per-cpu cgroup local storage").

The allocation side sizes each CPU's buffer with the raw value size:

  kernel/bpf/local_storage.c:499-500 (bpf_cgroup_storage_calculate_size)
	} else {
		size = map->value_size;
	...
	storage->percpu_buf = bpf_map_alloc_percpu(map, size, 8, gfp);

The dynamic percpu allocator rounds the request to PCPU_MIN_ALLOC_SIZE
(4 bytes on x86_64, mm/percpu.c:1773) and, on __GFP_ZERO, zeroes exactly
those ALIGN(value_size, 4) bytes (mm/percpu.c:1900). So a value_size of 1
gets a 4-byte, fully zeroed allocation.

The lookup side copies more than that:

  kernel/bpf/local_storage.c:206-210 (bpf_percpu_cgroup_storage_copy)
	size = round_up(_map->value_size, 8);
	for_each_possible_cpu(cpu) {
		copy_map_value_long(_map, value + off,
				    per_cpu_ptr(storage->percpu_buf, cpu));
		off += size;
	}

copy_map_value_long() copies round_up(map->value_size, 8) bytes
(include/linux/bpf.h). The in-kernel comment above the loop ("per_cpu
areas are zero-filled ... so copying rounded areas will not leak any
kernel data") assumes the allocation covers the rounded size, but it does
not: for value_size % 8 in 1..4, round_up(value_size, 8) is 4 bytes
larger than what was allocated and zeroed. The other percpu map types
avoid exactly this by allocating the rounded size -- array_map_alloc()
uses elem_size = round_up(value_size, 8) (kernel/bpf/arraymap.c:93),
htab percpu maps likewise (kernel/bpf/hashtab.c:2711).

Reproduced on c44104f3642d (v7.4-rc3-803), KASAN build, as root in a QEMU
guest: fill freed percpu slots with a 0xBB marker (percpu array maps,
value then close), create a percpu cgroup storage map with value_size=1,
attach a CGROUP_SOCK program that uses it to the root cgroup, and call
BPF_MAP_LOOKUP_ELEM. The kernel returns, per CPU:

  00 00 00 00 bb bb bb bb

Bytes 4..7 are outside the allocation and are the planted marker --
un-zeroed percpu chunk memory (contents of freed or neighbouring percpu
allocations), copied verbatim to userspace. With value_size=5, where the
allocation covers the full rounded size, the padding comes back all zero,
which pins the mechanism. Generic KASAN does not instrument percpu
memory, so nothing splats.

Fix (one line, what the other percpu map types do):

Program-side bpf_get_local_storage() accesses stay bounded by value_size
(verifier), so the larger allocation changes nothing else.
kernel/bpf/local_storage.c is identical on master ec4bfec84a86
(2026-12-29).

The trigger needs the privileges to create the map and attach a cgroup
program, so this is a leak to a privileged user; the exposure is 4 bytes
per CPU of uninitialised percpu memory per lookup.

I can send the reproducer and the full log if you want them.

Thanks,
Junzhe Yu
junzheyu1@gmail.com

Fixes: b741f1630346 ("bpf: introduce per-cpu cgroup local storage")
---
 kernel/bpf/local_storage.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)


  Fixes: b741f1630346 ("bpf: introduce per-cpu cgroup local storage")

diff --git a/kernel/bpf/local_storage.c b/kernel/bpf/local_storage.c
index 2cfbdde..cb0bc98 100644
--- a/kernel/bpf/local_storage.c
+++ b/kernel/bpf/local_storage.c
@@ -497,7 +497,7 @@ static size_t bpf_cgroup_storage_calculate_size(struct bpf_map *map, u32 *pages)
 		*pages = round_up(sizeof(struct bpf_cgroup_storage) + size,
 				  PAGE_SIZE) >> PAGE_SHIFT;
 	} else {
-		size = map->value_size;
+		size = round_up(map->value_size, 8);
 		*pages = round_up(round_up(size, 8) * num_possible_cpus(),
 				  PAGE_SIZE) >> PAGE_SHIFT;
 	}
