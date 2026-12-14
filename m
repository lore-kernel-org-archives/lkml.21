Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797222018;
	b=B9j2nOM9RCC05BBDPETyi86q+3qBTL2MdRZoYVI78uhBjUHj2/WCk3eQplLZNkDjSigB
	 ha+TD+pvDG8HnzGRAWAQHrCYhyn1w/uGZ0amp8NuiHBR4O/G13gbof7mvTtZDbI8APIfm
	 KLyGS9v719rr2kEEikvC2rKddLiFBqwUxLnQgd1qCm52BtUzoKYsjE/TbZ6azFBAHSfVZ
	 E2wDLgd+5senclXv8kyrPMH/g85JPfusOZuax8oJM5cIc87qLV5Ny0FhLGVmCFDKO2vfe
	 jZGszyXHlq+JWegrxTyXAK77rV2zw8kxKbd/PLrUP1UAgqOt3C97gmUjzWw7fUQOr0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797222018;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Nmifenju3zOQPhTwyI8CXz/wLts2WXZJLiFk+qOEgwo=;
	b=2oDX8oCPv3p42K79YWChP8ab9pb7OCvlsdHZNmA+zkDeTqJZ4At1aNCiADlyHc0eqgLl
	 zIE08osWg/ac/0wNX3Zjf/I/A8mTfFZzSo5nSY7v8OVecLioWi1h/wRlmE1yz5W4ps19M
	 HHUUMPMavyqcw4GsMrAFNx195NP1hkQRUHpoaHdV5wLX0juurPHwBna1bVUTCSsNp5N4+
	 +uR4Weh8EGQ3LmYmmShdhtkZMHt/JAnQgWrDKFf8WIiZdIxG8cKDkxx/luc863uRqMvS+
	 7uE/DNxprBpcd+4TZBk+YM6orD21jNNCfugVXMbE2KGHpw9hxMSXEjs4pDpJHYZ7Tdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0g22Bv2g;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 821FC606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:20:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 821FC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0g22Bv2g
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f02b9c1f6fso15521735ad.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 20:20:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797222017; x=1797826817; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Nmifenju3zOQPhTwyI8CXz/wLts2WXZJLiFk+qOEgwo=;
        b=0g22Bv2gVcfsHGluNjSf2x/C8StmCkyzNH9fivMLl3e74nrbh97JQ41N8CbZGyNTW6
         gJK6wHy9yzBU5LBONp5ZIw72NsN2Ra5e4038bRUJ2kGbXUBUOTqLQ6HwgGqy2E2w7LBS
         PpeujE0LtGXpmGXwnnfHFAket7eppae8TUqdHwq39/nOqBj4UNckN/ejukAA/4UK5p7R
         mqmjUMShGwW9auRImOKZ8gMpn2xOnwzuvy3MVzsf8/Rmetmh6fEa5E/OXgwTCi6sYv1u
         fElobZz1Pm2BJcfapqGYjYYzrietpEhi/7/AXEsZS/22C0Dj7ofjNSbkygpHgXKSGVOI
         PhXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797222017; x=1797826817;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nmifenju3zOQPhTwyI8CXz/wLts2WXZJLiFk+qOEgwo=;
        b=IdJKifsPRaAxL3l/cLxT6c4RfdiHYevEr5YvDlS77Rpl8jMazqlynAw9wME85k454G
         x1ymvfQ/0LKP2rJnJJuxpBIGyY+mEpIzqYs5BxzD1URFCktHPVBQv+BRKUM12O8ojIlJ
         Aj68TwibArAXmCoEJSsm40ajAJbVIs6I6B8W7shZJee81vLfBm8Mj+NI1cxQheK0RkFD
         ogRRlR1eLo5JX28DALcflKs5C5BjhLUOEXKpzKUcyUhSjyz6ZnrWO6oAbVp0nGS/mgeq
         Vvp9mB9WP68I3ZPwSPLSZH5LwGUXvVY+n168bSyNaKTB1kb+jW23dC1Y3GT2gRS+3Snd
         uhZA==
X-Forwarded-Encrypted: i=1; AL+hErHewBxK4QgCPN9rUA3slsok1nA1sGj9bc7fP+JieocW0kmFRe87tsejVrKoqN/6gH44CjtMTljd+blZAIc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHsiXv9jZLvLrTkFxwqYXu8N7UF1ZHXg9wuS8CMsAQzmaNtwNoe
	RRvTqJUGMDv1P2GSxWu2G4iWUMqftd6KtPUlRITwH7iOI3pcLyrHdLiz
X-Gm-Gg: AZFdTZf/BFjsErCdMR3Jm5g8D56yLJ0jLJ92EzjwwGhoVJOtEZxeyYt0EjdzFsjhbT2
	H8bcRH8JETqaVRE2i1w7ttCTXOeMrKvK6PdWIfHAsFuxcH+fXe1kWiFdI6UcqlX6XuKIc57Lp9X
	HkE3GjxuQ5P0lO5aVsQzDjh6zg/iakSeZatKqDA5PvGdcwgnd5pmCqcoHxvhvVG5jNYDaG9b9P0
	e8CN+vv7PZZHq3gZT+yhE9dX5Dm3fyaWATfdx5hgLMp4vBv80LDqCSRjJLQlurnajNZwCMigJ/6
	2BGL1gDrKnkbll1dVFMS2pubMkItT7EniFbIyquvZzibCmZZ/EeCl27k4HoaagAH1NUk2R2Nx+J
	VC5xioYJ+LMUZANosi+hZSRNXbAQymTLPMO0lHqIDkcFJulQ5KOgNOdfmenb9C1SS2W/2VDlE9M
	wGibJdtmJ5trog7C8yXV5xcN+u6YUCMv2wg4kkuIdV+JHwbwV9vgMf4TsqS6dijF710ZxsLUKW5
	W/qa+dwqsA15mqRtNxDx0Vq9Z+IPJYzWynM8sunOiSJVWOUnXHpnde3yEEGej3v/yNZYtHk0sEx
	TJ10qLKXk1Q4R2Pg+pCOHmetNYxIS2zcsuoNQIuaq55pGh24SXGeudZNAFWsyc2XPvw0FtD5ZXL
	W+5f8Mf/onmjI9D9hBBEsoVk4N4IsF1eIXgB5ESvcVFl81uLFlD8sQqXMw/AIROvGXA==
X-Received: by 2002:a17:903:2311:b0:2f3:eff1:1e1b with SMTP id d9443c01a7336-2f49ad0e1d0mr40405155ad.43.1797222016801;
        Sun, 13 Dec 2026 20:20:16 -0800 (PST)
Received: from localhost ([137.23.55.188])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b30b201csm28480905ad.27.2026.12.13.20.20.09
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 20:20:16 -0800 (PST)
From: Aditya Merchant <adityamerchant08@gmail.com>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>
Cc: Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Suren Baghdasaryan <surenb@google.com>,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH bpf-next] bpf: Account the map owner allocation to its caller
Date: Mon, 14 Dec 2026 09:50:05 +0530
Message-ID: <20261214042005.3319-1-adityamerchant08@gmail.com>
X-Mailer: git-send-email 2.50.1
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

bpf_map_owner_alloc() is an inline function in bpf.h that calls
kzalloc_obj(). With CONFIG_MEM_ALLOC_PROFILING the allocation tag is
defined where the kzalloc() macro is expanded, so this allocation is
accounted to the helper's line in the header and not to the function
that asked for it. /proc/allocinfo after a program that refers to a
BPF_MAP_TYPE_PROG_ARRAY map has been loaded:

        64        1 include/linux/bpf.h:2754 func:bpf_map_owner_alloc

bpf.h already notes, for bpf_map_kmalloc_node() and friends, that such
allocators "have to be macros for their allocations to be accounted
separately (to have separate alloc_tag)". Make bpf_map_owner_alloc() a
macro as well. With this patch:

        64        1 kernel/bpf/core.c:3014 func:__bpf_prog_map_compatible

This was noticed during development, when compiling bpf.h on its own,
without the per-file KBUILD_MODNAME, failed in this function: the
allocation tag records the module name. It was confirmed, and the fix
checked, by booting x86_64 defconfig with BPF_SYSCALL and
MEM_ALLOC_PROFILING in QEMU and loading a socket filter program that
refers to a program array map; the lines above are from those two
runs. No kernel change was needed to reproduce it. The BPF selftests
were not run.

Fixes: fd1c98f0ef5c ("bpf: Move bpf map owner out of common struct")
Assisted-by: Claude:mythos-5.2
Signed-off-by: Aditya Merchant <adityamerchant08@gmail.com>
---
The form Documentation/mm/allocation-profiling.rst describes, a
bpf_map_owner_alloc_noprof() helper under an alloc_hooks() macro, would
do the same. I took the plain macro because bpf.h already uses it for
the other map allocators and it keeps kzalloc_obj(). Happy to send the
other form instead.

Built with GCC 15.2 and Clang 23.1: x86_64 defconfig with BPF_SYSCALL
and MEM_ALLOC_PROFILING, no warnings; allmodconfig kernel/bpf/ with
W=1, no warnings before or after; arm64 defconfig kernel/bpf/core.o
with Clang.

 include/linux/bpf.h | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index 2b2d7df14575..415283a909ed 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -2749,10 +2749,11 @@ static inline bool bpf_map_flags_access_ok(u32 access_flags)
 	       (BPF_F_RDONLY_PROG | BPF_F_WRONLY_PROG);
 }
 
-static inline struct bpf_map_owner *bpf_map_owner_alloc(struct bpf_map *map)
-{
-	return kzalloc_obj(*map->owner, GFP_ATOMIC);
-}
+/*
+ * This has to be a macro for the allocation to be accounted to the caller
+ * (to have its alloc_tag there).
+ */
+#define bpf_map_owner_alloc(_map)	kzalloc_obj(*(_map)->owner, GFP_ATOMIC)
 
 static inline void bpf_map_owner_free(struct bpf_map *map)
 {

base-commit: 54e3802a0d7f58b8f0c0a79a58d01814961da899
-- 
2.53.0

