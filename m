Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269243;
	b=mf8vftbDPNfkXq3o8PkJDIa0D4pkvq0MsTaMOE00PU3Qe3HOu4YaTVdIMziSeiLz0Atq
	 RxlcMO2cDAsxqFcc47iCHDg4tUsWHRtNvQKgyyp2yzlRkdJ9stOifI96dRMaahpjB0af2
	 MsSQtK3/OVvpdKy2sx4biNW9Hhev+0ZrdboLObchnCnYCwBu+yCIFSxxIC4OOD+kOxq21
	 QqWoLpoy6iNfJ0DdUnFfIF12sQTMN8qGkU3jIDcv0MWtnHjfuo6S7OZlT/MqctfVgbBkL
	 mxpAs4p8ytqjSv0TXnp2xkc7zliNSItfXVEvSAmWoGKxp3I9O3YZ6P3Y5DEbYqz2JgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269243;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=jquPJ/w8RfUDB0myR6zUJoSTqPAosGY2BIKv0JnDbe0=;
	b=0vc4ouhJZZ+7rZeMb/fI9Fm3qlz8vpwsmL8FcZ6HK6AivYlCOzEVWlDCLaPYwo0Kg1Jl
	 aWO99aGMEkSQbo/mCycQwpP/WyQra2KU9cw5j03fzktkHkhD/xTdNKMdancEjX3UAfwJV
	 NQj/oAw+N0Mr9Txy5+wB3ZwlleDlVQfmFMLlUpwcLcVA/946gdHDYCWTqr+jkxGK+P0e1
	 7hyMX7t9VIlPLNWNxX7+vVvEwQABkeuh007PhuQ+URtZWqJ8j5jRM2glF2VYR/YLC1eWd
	 u5mvlBg3unYrOeZqKvbOE6v0oQfPZ0aElBxSNU4hFhHrUp9JFXC9h24xa64GcnpDZvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YOzUe6pj;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8CB1606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 03:40:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8CB1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YOzUe6pj
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso9267361a12.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 19:40:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796269242; x=1796874042; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jquPJ/w8RfUDB0myR6zUJoSTqPAosGY2BIKv0JnDbe0=;
        b=YOzUe6pjdHYWGb4hRvpqcKrW9BGSHFRhctpj38iEFhsbpHjNixXjE4vhzi0wOHVy9c
         qgVry78v5LqWL2GXkOVlKTmM1j6+9HXeRLlK6xui+37cNzk+8xCFEbzHz99Uale+2AgF
         ds3BWlQVyRquwCKerNf2+3s5l5BCKA2eBXfopD6A3hLm6L2bgOMiwiKi7r9YGkZa6e47
         mvvna/kDoLBRkTcK3/JQI44lTxPFSOjbK6SM7AzKZ570oIuJtfQUAvPdCU24FoH/sH04
         RsN2hAls5QrN8vUheGcYq0QidoZMbIVVyFig2F5100rQEefYzAKoujLMxXN5/GhX4c9S
         XQpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796269242; x=1796874042;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jquPJ/w8RfUDB0myR6zUJoSTqPAosGY2BIKv0JnDbe0=;
        b=kxja10Myqg73GbzyAV1LafpbeGUua9StzxHDxP6HjVEuqsraYy04eXIUtTPyaIFHNW
         sFbNkVwWERx+NuMMEeA8Cvt3Mr4Q+PWDpemEVyms1vNlnz+9bbnqsHB0eKX8cuKwlf9W
         kkhW+Z+JQekOEcqXEXr7e2yyNXWvt9AduZMvSwBVyqVhZugnXlPpKndxtFwCxibtxxu9
         3BU6h2+Y5KLvxX7ak9GWa4Z8Je0oQv9WF68V3afIQsGF+ui1WLkJRz5eQWJjcXnKPObV
         42mWd9T825EufECIk2c0/eBQAXFLZ7HCc/ZSmX111Goq1eqGvnwGNWIbqytR4FnZwIus
         lMfA==
X-Forwarded-Encrypted: i=1; AL+hErHzV82QQQ9DHOQKiKXwiFViMAsMxs5HemJvhak1Uo4FYSmYv63s42TZJk/htaFpbZ546XAn53gI8m0LD3o=@vger.kernel.org
X-Gm-Message-State: APuU4Z+vrAt24XB6llqds9Dl4BXdR81UqGnKahzKIcxpLQJAtdk+nQ4p
	SRSec+DAIoWAE1EcDn5MkGQ/zSObwGhBcLIPMrODpPwUAO/jXEI5CJp8
X-Gm-Gg: AZFdTZffi92IR/zxhpQDXRpLRsRYIKOUtjPYx+V7YjJ8wv7ZhxwzyIRyNoUZhrKLJP5
	30CQ4W1oGWz+WDPYManalGhAEUT+L6e3wJ+BubdlWWx3UQkOJKAtLAFsrZGk6KvLQ3EmO71+0K3
	23puJyioHWRrK/tLm1qm5QQfTv2NXMN6wG38EopMYEWGg/jkK//uuGv2v2bMgYYkspiM9gHboOX
	d/25vePg3+kFxRUW2G1HqHK9Je7I27RTKtdM41jgKNgVGkbIkxSlzDj8yYgFOo8hzT6o9VFKn9s
	roVoZYnSCHxZHldJvfZ3/i3+dA6f86jvKJvb+2h2A4I+TxqXpyQg3WJzfRVxbUwPxNM06sQCNmj
	TobhmR5rP0K0hPMNFYHjCIS6qEM5U2W/pmyPLFQ7D91tRvo+RYzJH5DlgQaUyWojBZa1hRjEEUv
	IzMj+BFbgfodxu7ylRDYXeQah//CNs1HtcfgTLlNmjlvFygUGdYIF2Z0DXjOCDuhE8X/JhQm3cj
	gVyertBEk8KUTulsQOmSp9LQ2bU20FehOI9t8cHzelzdFNjTMrYFFpsDuE8kdzQxIVY2GufB1fl
	O8wVU7oYsPs4RmdNv4k8gBQUzS42d24iNWp4QjL4WAG8qRPTzC5snw2TAXdvLlBmoQkwKMc67P1
	iShOfXiUCZLPFOfnzNUhuYPs5qv/xYuUaCA==
X-Received: by 2002:a17:90b:17cb:b0:3b1:3598:f881 with SMTP id 98e67ed59e1d1-3b41cb20b9amr44375467a91.53.1796269241565;
        Wed, 02 Dec 2026 19:40:41 -0800 (PST)
Received: from localhost ([153.61.198.246])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d02ba46sm22199456a12.21.2026.12.02.19.40.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 19:40:41 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 03:40:40 +0000
Message-Id: <DNASAX68PUUX.3L29FR0XD30E4@gmail.com>
Cc: "Daniel Borkmann" <daniel@iogearbox.net>, "John Fastabend"
 <john.fastabend@gmail.com>, "Andrii Nakryiko" <andrii@kernel.org>, "Eduard
 Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>
Subject: Re: [PATCH bpf-next 3/3] bpf: Move branch predictor flush out of
 pack_mutex
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Xu Kuohai" <xukuohai@huaweicloud.com>, <bpf@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
In-Reply-To: <26a5c907d23cecb956f46f4bb07d229e85e6b907.1796223449.git.xukuohai@huawei.com>
References: <cover.1796223449.git.xukuohai@huawei.com> <26a5c907d23cecb956f46f4bb07d229e85e6b907.1796223449.git.xukuohai@huawei.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, Dec 02, 2026 at 07:13 AM Xu Kuohai <xukuohai@huaweicloud.com> wrote:
> With the flush moved out, packs can become dirty while it runs unlocked.
> A flush therefore cannot blindly clear dirty flags. Instead, track a
> global dirty and flush generation pair:

> -		if (!pack->arch_flush_needed) {
> +		if (!bpf_prog_pack_is_dirty(pack)) {
>  			/* Clean the stale dirty_map if the pack is clean */
>  			bitmap_zero(pack->dirty_map, BPF_PROG_CHUNK_COUNT);

This is quite heavy and it takes back what patch 2 gains.
One free during the flush keeps the whole dirty_map of the pack.
Say pack_flush_seq is 4:

  cBPF alloc                     free in the same pack
  count = pack->dirty_seq = 5
  seq = pack_dirty_seq = 5
  IBPB on all CPUs               is_dirty: 5 > 4, no bitmap_zero()
                                 pack->dirty_seq = 6
  pack_flush_seq = 5
                                 is_dirty: 6 > 5, no bitmap_zero()
                                 pack->dirty_seq = 7
  next alloc, no clean area
  count = 7, IBPB again

The wait for IPIs is preemptible, so the window can be long.

can we set dirty bits in alloc and clear them before IBPB ?
cBPF allocs hold pack_flush_mutex, so they see clean bits only after IBPB.
Frees and eBPF allocs don't wait for it.
No need for generations, barriers, bpf_pack_find_area(), fallback_pack.
A small cBPF alloc has to wait for a flush in flight though.
eBPF is back to first fit, as before commit b72e29e0f7ee.

Against bpf-next, in place of patches 2 and 3. core.c builds, not booted:

diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
index 3653a2e..27cf96c 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -1186,7 +1186,8 @@ int bpf_jit_add_poke_descriptor(struct bpf_prog *prog,
 struct bpf_prog_pack {
 	struct list_head list;
 	void *ptr;
-	bool arch_flush_needed;
+	/* chunks that were in use since the last predictor flush */
+	unsigned long *dirty_map;
 	unsigned long bitmap[];
 };
 
@@ -1209,6 +1210,12 @@ DEFINE_STATIC_KEY_FALSE(bpf_pred_flush_enabled);
 static DEFINE_MUTEX(pack_mutex);
 static LIST_HEAD(pack_list);
 
+/*
+ * Held by the readers of dirty_map. The map is cleaned before the flush,
+ * so they have to wait until the flush is done. Nests outside of pack_mutex.
+ */
+static DEFINE_MUTEX(pack_flush_mutex);
+
 /* PMD_SIZE is not available in some special config, e.g. ARCH=arm with
  * CONFIG_MMU=n. Use PAGE_SIZE in these cases.
  */
@@ -1235,16 +1242,16 @@ static struct bpf_prog_pack *alloc_new_pack(bpf_jit_fill_hole_t bpf_fill_ill_ins
 	struct bpf_prog_pack *pack;
 	int err;
 
-	pack = kzalloc_flex(*pack, bitmap, BITS_TO_LONGS(BPF_PROG_CHUNK_COUNT));
+	pack = kzalloc_flex(*pack, bitmap, 2 * BITS_TO_LONGS(BPF_PROG_CHUNK_COUNT));
 	if (!pack)
 		return NULL;
+	pack->dirty_map = pack->bitmap + BITS_TO_LONGS(BPF_PROG_CHUNK_COUNT);
 	pack->ptr = bpf_jit_alloc_exec(BPF_PROG_PACK_SIZE);
 	if (!pack->ptr)
 		goto out;
 	bitmap_zero(pack->bitmap, BPF_PROG_PACK_SIZE / BPF_PROG_CHUNK_SIZE);
+	bitmap_fill(pack->dirty_map, BPF_PROG_CHUNK_COUNT);
 
-	if (static_branch_unlikely(&bpf_pred_flush_enabled))
-		pack->arch_flush_needed = true;
 	if (!bpf_jit_mem_is_rox()) {
 		bpf_fill_ill_insns(pack->ptr, BPF_PROG_PACK_SIZE);
 		set_vm_flush_reset_perms(pack->ptr);
@@ -1264,11 +1271,16 @@ out:
 
 void *bpf_prog_pack_alloc(u32 size, bpf_jit_fill_hole_t bpf_fill_ill_insns, bool was_classic)
 {
+	/* Flush only for cBPF as it may contain a crafted gadget */
+	bool need_clean = was_classic && static_branch_unlikely(&bpf_pred_flush_enabled);
 	unsigned int nbits = BPF_PROG_SIZE_TO_NBITS(size);
-	struct bpf_prog_pack *pack, *fallback_pack = NULL;
-	unsigned long pos, fallback_pos = 0;
+	struct bpf_prog_pack *pack, *p;
+	bool flush = false;
+	unsigned long pos;
 	void *ptr = NULL;
 
+	if (need_clean)
+		mutex_lock(&pack_flush_mutex);
 	mutex_lock(&pack_mutex);
 	if (size > BPF_PROG_PACK_SIZE) {
 		/*
@@ -1277,7 +1289,7 @@ void *bpf_prog_pack_alloc(u32 size, bpf_jit_fill_hole_t bpf_fill_ill_insns, bool
 		 * safe because cBPF programs (the unprivileged attack surface)
 		 * are bounded well below a pack size.
 		 */
-		if (was_classic && static_branch_unlikely(&bpf_pred_flush_enabled))
+		if (need_clean)
 			pr_warn_once("BPF: Predictors not flushed for allocations greater than BPF_PROG_PACK_SIZE\n");
 		size = round_up(size, PAGE_SIZE);
 		ptr = bpf_jit_alloc_exec(size);
@@ -1295,32 +1307,20 @@ void *bpf_prog_pack_alloc(u32 size, bpf_jit_fill_hole_t bpf_fill_ill_insns, bool
 		}
 		goto out;
 	}
+	if (need_clean) {
+		list_for_each_entry(pack, &pack_list, list) {
+			pos = bitmap_find_next_zero_area(pack->dirty_map, BPF_PROG_CHUNK_COUNT,
+							 0, nbits, 0);
+			if (pos < BPF_PROG_CHUNK_COUNT)
+				goto found_clean_area;
+		}
+	}
+
 	list_for_each_entry(pack, &pack_list, list) {
 		pos = bitmap_find_next_zero_area(pack->bitmap, BPF_PROG_CHUNK_COUNT, 0,
 						 nbits, 0);
-		if (pos >= BPF_PROG_CHUNK_COUNT)
-			continue;
-		/* Flush not enabled, use any pack */
-		if (!static_branch_unlikely(&bpf_pred_flush_enabled))
+		if (pos < BPF_PROG_CHUNK_COUNT)
 			goto found_free_area;
-		/*
-		 * cBPF reuse of a dirty pack triggers a flush, so prefer a
-		 * clean pack for cBPF. eBPF never flushes, so steer it to a
-		 * dirty pack and keep clean packs free for cBPF.
-		 */
-		if (was_classic ^ pack->arch_flush_needed)
-			goto found_free_area;
-		if (!fallback_pack) {
-			fallback_pack = pack;
-			fallback_pos = pos;
-		}
-	}
-
-	/* No preferred pack found */
-	if (fallback_pack) {
-		pack = fallback_pack;
-		pos = fallback_pos;
-		goto found_free_area;
 	}
 
 	pack = alloc_new_pack(bpf_fill_ill_insns);
@@ -1330,21 +1330,23 @@ void *bpf_prog_pack_alloc(u32 size, bpf_jit_fill_hole_t bpf_fill_ill_insns, bool
 	pos = 0;
 
 found_free_area:
-	/* Flush only for cBPF as it may contain a crafted gadget */
-	if (static_branch_unlikely(&bpf_pred_flush_enabled) &&
-	    pack->arch_flush_needed &&
-	    was_classic) {
-		struct bpf_prog_pack *p;
-
-		static_call_cond(bpf_arch_pred_flush)();
+	if (need_clean) {
+		/* The flush below covers all chunks that are free now */
 		list_for_each_entry(p, &pack_list, list)
-			p->arch_flush_needed = false;
+			bitmap_copy(p->dirty_map, p->bitmap, BPF_PROG_CHUNK_COUNT);
+		flush = true;
 	}
+found_clean_area:
+	bitmap_set(pack->dirty_map, pos, nbits);
 	bitmap_set(pack->bitmap, pos, nbits);
 	ptr = (void *)(pack->ptr) + (pos << BPF_PROG_CHUNK_SHIFT);
 
 out:
 	mutex_unlock(&pack_mutex);
+	if (flush)
+		static_call_cond(bpf_arch_pred_flush)();
+	if (need_clean)
+		mutex_unlock(&pack_flush_mutex);
 	return ptr;
 }
 
@@ -1378,8 +1380,6 @@ void bpf_prog_pack_free(void *ptr, u32 size)
 
 	bitmap_clear(pack->bitmap, pos, nbits);
 
-	if (static_branch_unlikely(&bpf_pred_flush_enabled))
-		pack->arch_flush_needed = true;
 	if (bitmap_find_next_zero_area(pack->bitmap, BPF_PROG_CHUNK_COUNT, 0,
 				       BPF_PROG_CHUNK_COUNT, 0) == 0) {
 		list_del(&pack->list);

pw-bot: cr
