Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798335938;
	b=tT+WI11G5i1PSZHfSSyx8sRpewcau/wxiUIEYkh4yJfgZR43CnmOkxxArgFmjED3Lkec
	 sqow1EAMfiGzW+Kc0dLONiG6pylSrInxsJMMkjD9ps+83D173vHfRrvL+36wG3Icy/Tfg
	 XzFdunzIFYubeP275AzSCtx1Rw1g2MMxNZ8QeT7Qf0BFoe9sIu4AouDBGzYxXaOwjALlD
	 T/QoJeSxkpMojhw3IqxbxraLztzW0mwLh2q4EDN6BQ6SSdvHFhAxeiAt5Lt7I75xm00or
	 tPRhvgzCtFbKFkIsdcucuRJRaWohb+kQG92y+F2UTfWIUN6KXCKI6C2tGNdAvqyJnDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798335938;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=W7pQyFPQTHhxfmyUfnGVtFcjbJbGbvfiuqFYa+z7GTE=;
	b=I/1MDFMTyXhc7XCb92pZD9G8jctcig0kRMH6lyaLMS6tXueJLQVIHdD/pAIfGRU7B3+R
	 oeflU71DXyYlG/9HwQVCBxt4A3O3ygO1iEr5BAj0Gz+hFOsWEGxBtLre2n0iEi+tkhxhs
	 un33zVSUYlrO/Olxb4bl7RRrUe7tMOHnKpe6HT8bkqS4txRPYgI7pJNFYHMY3clkQOURy
	 1ijMa1m1MWOS1zLvHknMIvnZG7rHYj/BMNcg159mfWs5dD/UvOOQqKB/LEj6uHdXUwQbk
	 q8gk5rS9Tligrr416q24QVBDMnIy98pT7npYvNHPn7/3FvEBelVesE63C83XsQFcM5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--surenb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f+84Afxp;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF682606A321
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 01:45:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF682606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--surenb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f+84Afxp
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38aad61c18cso15445643eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 17:45:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798335937; x=1798940737; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W7pQyFPQTHhxfmyUfnGVtFcjbJbGbvfiuqFYa+z7GTE=;
        b=f+84Afxpkrj6ZJ4EmDR/JGopOvo0SpXZ94uFCPT7uUhE7yjvJfkkbJm0KKwy2sFGQh
         9J9QGmZ64g3VqLqGtF3j9wb4xd5y3qDh69ZMl5hIhZt80LXoFhrfR5VVLhxWnkHt/x8s
         p/FXc6y8dKeqHWUYhyDQVTE1B/iXIZ6rtR3Ul24kHrcbIViK9682T29w2vVS2Q3VvZiA
         WXfUjZSOC4Js2dKzc57fC/wWEpc5OEsvjP5zLQjdAs63UXMrTx7mp5Fo8MW/W4PWIKiU
         zb0xdpm8zYbfYLgOf1V037nM1QzFgYEXWEx9pPp0stuNjCVNZCFPREY+yvtTAu9RiSwi
         Fo1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798335937; x=1798940737;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W7pQyFPQTHhxfmyUfnGVtFcjbJbGbvfiuqFYa+z7GTE=;
        b=v5Qar/TQO3503ijpkNBrgJ+idsXd0IljC879rusnC0HmjgW+eJKxQsAN2VimtSoRaq
         Rexxj+iOe7MmZgnC1oTihN2/uZgWxQ4FbfkBiKiQsIBow29zyo3rLhSnMTU0OL+7g88S
         pQHa7OCLC3DrjagmEVKO+HFg2TEZMQPEDrQcleXOmojzQVABeA8RNGcOZcB08xNoiWwP
         tTEgPWNXl1OfkKtweZoSNujqu2/Jdtd3C/Dp/PQFeSD0ZLwpTJC66QodVpw6ET5DzS9Y
         vn2mIIxzC9TP1UUUP4UM5hjC8XjZ4QduXw54z7hqseZeiXElxWB9th1hvh0MaILJgjzQ
         1Kgg==
X-Forwarded-Encrypted: i=1; AL+hErEOPj05CXk2pgEb7UE/5tEWskZNN5mAch8KWiV7gIlbbKFdEb3nzCUW0r/kbYNa7c02pbh76FIqkr5Pouw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHrPCJxOUoTrMTmsapD5617QniyxnGofrQAcizsQkgaumEWZVru
	4KEtwtQh3w3TaAkAQDeno/PzJXTR+zxY+nbK9Ut7aUz/cxv+Zy96Lz6E78VOE00A85cx1cFhaxg
	9mfZDCQ==
X-Received: from dlbqj14.prod.google.com ([2002:a05:7022:ec0e:b0:1b6:68fb:e550])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:6987:10b0:1b6:2b65:a590
 with SMTP id a92af1059eb24-1c9b81886f8mr17257542c88.17.1798335936752; Sat, 26
 Dec 2026 17:45:36 -0800 (PST)
Date: Sat, 26 Dec 2026 17:45:27 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261227014533.2705394-1-surenb@google.com>
Subject: [PATCH v3 0/6] VMA locking API cleanup
From: Suren Baghdasaryan <surenb@google.com>
To: akpm@linux-foundation.org
Cc: david@kernel.org, ljs@kernel.org, liam@infradead.org, vbabka@kernel.org, 
	shakeel.butt@linux.dev, pfalcato@suse.de, jannh@google.com, rppt@kernel.org, 
	mhocko@suse.com, hanchuanhua802@gmail.com, baohua@kernel.org, 
	wangzicheng@honor.com, ast@kernel.org, song@kernel.org, jolsa@kernel.org, 
	ihor.solodrai@linux.dev, daniel@iogearbox.net, andrii@kernel.org, 
	eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev, 
	yonghong.song@linux.dev, emil@etsalapatis.com, brauner@kernel.org, 
	jack@suse.cz, adobriyan@gmail.com, corbet@lwn.net, skhan@linuxfoundation.org, 
	rdunlap@infradead.org, surenb@google.com, linux-mm@kvack.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Fix a number of quirks in the current VMA locking API which make them hard
to use and maintain. Consolidate duplicate locking code:
- Fix asymmetry in vma_start_read() which requires RCU read lock to be
  held by the caller and might drop it depending on a failure. The new
  implementation keeps RCU read lock untouched.
- Disambiguate error codes returned by vma_start_read() by returning an
  int error code instead of a VMA pointer.
- Handle !CONFIG_MMU consistently across VMA locking APIs
  (vma_start_read_locked_nested(), vma_start_read_unlocked(),
  lock_next_vma(), and vma_end_write_all()).
- Refactor part of lock_next_vma() into a new trylock_next_vma() function
  and use it inside bpf_iter_task_vma_find_next().
- Add an exclusive end_addr parameter to trylock_next_vma() and
  lock_next_vma() so callers scanning a bounded range do not lock and
  immediately unlock a VMA past the end of the range.
- Consolidate VMA locking code between walkers in fs/proc/task_mmu.c and
  BPF's stack_map_get_build_id_offset_sleepable() by introducing a new
  struct vma_read_context and vma_read_context_*() APIs.

Changes since v2 [1]:
- Added Reviewed-by tags on patches 2 and 3, per Lorenzo Stoakes; dropped
  Reviewed-by and Tested-by tags from patch 4 due to the fixes below
- Ensured vma_rcu_iter_last_end() returns an address greater than
  from_addr and checked for skipped earlier VMAs on the -EBUSY/-EOVERFLOW
  path via vma_outside_or_skipped(), per Sashiko
- Guarded against 32-bit u64 truncation of data->next_addr in
  bpf_iter_task_vma_find_next(), per Sashiko
- Fixed 2-tab function definition alignment, per Lorenzo Stoakes
- Removed unreachable -EOPNOTSUPP case and added a comment in
  bpf_iter_task_vma_find_next(), per Lorenzo Stoakes
- Added a separate patch to introduce end_addr parameter to
  trylock_next_vma() and lock_next_vma()
- Refactored vma_read_context_trylock() to avoid code duplication,
  per Lorenzo Stoakes

[1] https://lore.kernel.org/all/20261217155756.3506853-1-surenb@google.com/

Applies over mm-unstable.

Suren Baghdasaryan (6):
  mm/vma: do not drop the RCU read lock in vma_start_read()
  mm/vma: return distinct error codes from vma_start_read()
  mm/vma: handle !CONFIG_MMU consistently in VMA locking APIs
  mm/vma: add trylock_next_vma() for iterating without mmap_lock
  mm/vma: add end_addr parameter to trylock_next_vma() and
    lock_next_vma()
  mm/vma: add struct vma_read_context for VMA lock or mmap_lock readers

 Documentation/mm/process_addrs.rst |  18 +-
 fs/proc/internal.h                 |   8 +-
 fs/proc/task_mmu.c                 | 145 +++++-------
 include/linux/mmap_lock.h          | 178 +++++++++++++--
 kernel/bpf/stackmap.c              |  80 ++-----
 kernel/bpf/task_iter.c             |  59 +++--
 mm/mmap_lock.c                     | 342 +++++++++++++++++++++--------
 7 files changed, 526 insertions(+), 304 deletions(-)


base-commit: dc513b992f7a7370eb61ff27f0a2986313dc3b80
-- 
2.98.0.rc2.307.g244b56dba8-goog

