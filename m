Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523087;
	b=OldFyafG7CbA0dFC3eflL8kVVhs/CPSXIqLWMK3725qQtDxIudOMosYMoGr36J1hiuxx
	 aXRYqMiPYEu3yGkijoqH9XAheOenzsy+MnaLLz48ATRGJNfyk8I/lgtN7kIL+rE0hQfey
	 CIChtWzcEOXcc8oXDjXhdFRnChy7T1Sf3DE8IGIQ4URF4VYEOOqnTdg1r4y/hKu0xzc4o
	 hTl31O2HCTX0vMjK/1xyT7Rl7USkfHT8teUXaw0RYDB4+QAETIfx98tXbNzZ6OSfESkq/
	 BTZW9thQaYO57HrMQ0f1APkV4PkWdkfJvzuAGS5hV0Tq8Q603n7d9UESD/DBIXdD3wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523087;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=FCsWBM7uMwIQ/6VTu0XixeWGTtRlcWS8L7r+8CScrsQ=;
	b=0vhneJvEv9ReOPQZ6bvewQg5Mzo3IVdAzaXdGRvXkW5h8rZNRNKz+cabolakuxL2KFgB
	 BZ1ouPM15FITcz7BzgoldOevZlPWnxlspANp6k+IlccTe1ixAefx6cxQHQMdjWveV3KAC
	 iUPWe14WoYgZaXP22jUMR5ngGeHf7L8lKwNDjPzV3le7/Sg3P15aY+Y7eq67loW/jvyeh
	 s7HaBNIBikQT1NWa2nnGYrfeY4+cO4saIcHG7AFHznpaAG8LvWg8OZTIjAjkpgoKavF5v
	 V6SYfVNykwFufaw2d29O4DoP+6l9C3TW4M3FnTJ0y1++VxQhCkFMnHt/rVAitjlBcTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--surenb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XA5DX4GS;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43E5F606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:58:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43E5F606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--surenb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XA5DX4GS
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-33713e5e6daso1145421eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 07:58:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797523086; x=1798127886; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FCsWBM7uMwIQ/6VTu0XixeWGTtRlcWS8L7r+8CScrsQ=;
        b=XA5DX4GSJcVlJmDpSqvHuc3RD5H6M84mCfAZ1uSveKlAwSbzGV6WmiqEFJQmxuEgvD
         ccUMozJcDqZ5lGgr+dLm4LSK+ax4LpPIJU49CqDZDY0vgwPFipp9aNnuB6EGea5RiLoU
         nt9U5g/fIWdSL5k9WclkdPyU0AKscSahZrxPciM5ExFvSzZwHq5lAIFNBwC/ASo5Xj2D
         xTWta3K0KmeVpD4JdaEqW8KB6I26+QM6yrkK9nGPTmFFDUZOOR2iSuDsFIUPSI5skgXF
         D4lew42WpXv3+daN5LulI9DQKKc1HnTEl8HUL4JGsUG5lU2WaW0BwseKqL8Yp82C+p1p
         /38Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797523086; x=1798127886;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FCsWBM7uMwIQ/6VTu0XixeWGTtRlcWS8L7r+8CScrsQ=;
        b=AK0iIVg4oV+7Rktg1xUKdMQmHTaU+PGGCBSeH0vBmispu3f73QyPi1QMT2nT/qld4o
         19G2ukTTvaUfYzNqkvjF5bG5BCv1I4w2t9gkz2rFqgg75jtDSjRSHtpXcE3IXBekboK5
         8eFxG4nO/Wo/JgXeqpUiJJR2HzbIsqwaiphi2vsbIYYRU/0fxjRJYMs5y6cQy7rQvCkJ
         kiGsQA7hK/MtC0kjDMs/58K9HTm2J+Ds1mUnLdqJNXBp7yNe85Gl0VOi6n5qzMIRnS8m
         P8oqS6QXBthA7QMof2+l6HqAnMAbYwo9enEoQtBbk8rHIdYnjqRzYXzoDf2FNbMUdecU
         j3QA==
X-Forwarded-Encrypted: i=1; AL+hErHTw5IXpB+q891H+m/BvMGNVuGQCJyZw1NFd3z2zWoVCrt2o8y5YnNdAbLd4KZXJwxbQGTGJd78EDkzGy8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWyvkUv/iuv4g4mTPxaMw0vCW1WjOa+4O2E/7WTw9wwgbrAN7t
	NdDjxSOZxVJ3edNlq2QB9HuXMCWLSS2LQIcmsAjF/FeFWTMF1qeqm9Gn3YNzFtXHHBMTlcVnlv3
	8z8a17A==
X-Received: from dybmf41.prod.google.com ([2002:a05:7301:929:b0:389:e6cb:b515])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:5408:b0:386:a193:9afa
 with SMTP id 5a478bee46e88-38a725a4c13mr2751427eec.11.1797523079755; Thu, 17
 Dec 2026 07:57:59 -0800 (PST)
Date: Thu, 17 Dec 2026 07:57:51 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217155756.3506853-1-surenb@google.com>
Subject: [PATCH v2 0/5] VMA locking API cleanup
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
- Consolidate VMA locking code between walkers in fs/proc/task_mmu.c and
  BPF's stack_map_get_build_id_offset_sleepable() by introducing a new
  struct vma_read_context and vma_read_context_*() APIs.

Changes since v1 [1]:
- Added Reviewed-by, Tested-by and Acked-by tags, per Lorenzo Stoakes,
  Chuanhua Han, David Hildenbrand.
- Changed vma_start_read(), trylock_next_vma(), and lock_next_vma() to
  return an int error code instead of an ERR_PTR() VMA pointer, per
  Lorenzo Stoakes.
- Added a patch to handle !CONFIG_MMU consistently across VMA locking
  APIs.
- Renamed struct vma_read_ctx to struct vma_read_context, added
  vma_read_context_{init,is_mmap_locked,mmap_lock,lock_next}() helpers,
  and converted fs/proc/task_mmu.c to use them throughout, per
  Lorenzo Stoakes.

[1] https://lore.kernel.org/all/20261214022125.150073-1-surenb@google.com/

Applies over mm-unstable.

Suren Baghdasaryan (5):
  mm/vma: do not drop the RCU read lock in vma_start_read()
  mm/vma: return distinct error codes from vma_start_read()
  mm/vma: handle !CONFIG_MMU consistently in VMA locking APIs
  mm/vma: add trylock_next_vma() for iterating without mmap_lock
  mm/vma: add struct vma_read_context for VMA lock or mmap_lock readers

 Documentation/mm/process_addrs.rst |  18 ++-
 fs/proc/internal.h                 |   8 +-
 fs/proc/task_mmu.c                 | 144 ++++++-----------
 include/linux/mmap_lock.h          | 169 ++++++++++++++++++--
 kernel/bpf/stackmap.c              |  80 ++--------
 kernel/bpf/task_iter.c             |  57 ++++---
 mm/mmap_lock.c                     | 244 +++++++++++++++++++++--------
 7 files changed, 443 insertions(+), 277 deletions(-)


base-commit: 0e0e2f5d12322892964a2717c1b63ab239d6ec71
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

