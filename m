Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797373007;
	b=pg2HNMm3vaY60n+lcoU6sN/OXSmCOVhBFtbJbEkBQmLHhmAOOW/0dUxsA8myKODYfjNI
	 EZsgff+1TH9LK2HvorBoU7ddKs8b22tOzjjYnzYdcv+7N1xAui3eQE2/Cssiav8upiu9K
	 /zo3L+TbjUAnPpLbVIJaFKfSFml5sOU+k4JLM0EuoMS9wROUK+tbBBOIVKaPuejExn+Ae
	 l06i/gZAbamt7cDUM95vXVCn48DdORqyh4lmZ/hFyUajEAu4oCzyOq6UI3bN/PuJtXeby
	 CJQ60tvEPZTvg+IeJ4IkKmR3AiUKg8y0ouLKoZPT2r0deaSDs3tyqdenk12aAHAAp4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797373007;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dGvcv2mkqWAYRkCjQMMAPAPSvrGVRWquddgm6/bxfPQ=;
	b=0AccbNuLj8AuI2f2bXzHGqUEbTUoNHMDQBT2j644EcVNaJmgK5XuRF2KUhggTlGEH/Gt
	 7iJzvf0aYZ6jwfB/1SFRANbCtceUhWFLomqNNDsNV2IdsaGnCgQUOzNwECDEw/TdNmj6u
	 05S4U2nZP98ZSzrAaw17uFk6bLbXpBUAu8fu7BbVz6rpMmZFbXzDRKXmTGGKazF+qRliM
	 1Hf3Kwa3UhI881+DCQqk16TbLFF8zICmnzc5yMUFqlFdiRyvYmf5lXMjrlc2QIYKkCroQ
	 NanL8M9jYKcTpAmiGCjgQ08yIp4EvoCxHqcZSK+uViqQvYmrkkzuuH/QzugivsBgc2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tpH+URkH;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A5E1606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:16:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A5E1606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tpH+URkH
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-55f19d45cf4so13252401cf.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:16:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797373006; x=1797977806; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dGvcv2mkqWAYRkCjQMMAPAPSvrGVRWquddgm6/bxfPQ=;
        b=tpH+URkH5RW9nlPne0zo8TmStnfKa77M1+kIFUGc8FLl3L5gsf5yaMcl7PxS/BRR89
         VTNKWhI3eFzsghWF8Je968hx3d4V2S+WbuID+tdAhkDtzRVLZrimKa9ZvWbiqdf2fNrs
         HTr4DnV1zeZVoN+l+AXFMLLlDC4p1BiwDDbX/QM2GkrrTUfjyOdeOX5bH87DxLLi6Q20
         NNzhdTsYVwgqK7qbqYg5liA59GHCfW0zo7I9FfoD3HLHeJMKrFg3cs/kjcL36z0UnlHe
         IdvGKPMMhHOdCnb2aAAHH6UzVy8gu14bJaidsZmBEu2FLFaaMIADIBC58zFYoOVMoMS/
         ocTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797373006; x=1797977806;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dGvcv2mkqWAYRkCjQMMAPAPSvrGVRWquddgm6/bxfPQ=;
        b=1eNDffSqBGlwKrQ6lxyh6FlA9HPUoVvCIHpAfTxLCkGO8Wf41dTFMMXcp3vmZR6Ow4
         UcCcjR+94NDveVXtqHBYL1s/g5Tpz5dfTZpKodbmi50BRTsxmrmsQKN4ldtzmVcRFxJ/
         fJPPkd/ZLWpkJT4kXR2700qE/nUzwKrfp0WTKo4sSH4c6NjJfwYIjKcmVrFGZqny0Y6w
         M3V74Wc/Qkmmk/pSmNYRuF/1NXuCJSg/L4ux2jwc5Uw3wlI5rEk4ttYg3Z9v/QpCf5+I
         McfvMHzqV5XR+sgOCo3afe4J0TQTO12wRbXO6yOFhbYSIjfgZwQhZSLB5+TI73yX4L/l
         1Gxg==
X-Forwarded-Encrypted: i=1; AL+hErGvcI4wcYdLHM/vWkgxi4ShnigK1lDpG9x8/AS38klfdAjLo5uLmpD4n1DXm8njPSLv9QoonTWxZGG+tSM=@vger.kernel.org
X-Gm-Message-State: AB4q+uENAjQaeDZZtd+JTwZQpeAPLt5Bs1vblwNUPIHAO6MzdFGYwwvF
	5+IGS3JgLilAZtjO2Tm5L329KTrP3P7WCP4i++DMAP/s5lLNWZd6qDzS
X-Gm-Gg: AZFdTZfJ/as4PJG3jkc4X1EZyjh8PtHp0/+D2i2m6hFt7yNOkcFRmahtabtoNz0ErvS
	9AS3UZHuKQmOgdcq8t85js+mkNJcq2Jj4y+7ghmliCZnU4i+bC893BZvto8vACHsmBQgNCOcZJV
	tPO/RoKLUbRSq2OCv27IN3VCCTe34B6Wl8SVrVTAZWzmG0DmzIzn6vnszmUsIo0dq9cYLMtCZe3
	9NAO8Vx2YTKWJaqJ83uMUBRrZXnCYrDQbj9JP4jcBDV0lvma4pKWDMfLUt/m8afRwnjQc9wbzE6
	L+HBkeM2xvVLa0fvPgErP9fanxbot4yK9jabQ0KG5iiXGtfc+9I7po/8APINgFzAqijUPf3W/yt
	JeSTgkYzY0nweYPmiEAR5WomFKceuzpsNysYL44+a+QjRGt6m0jQg4eIVwP1nCjDBor8WrsAkDp
	3qNGqMlEtlgU+Jd3DP4DmJYJf+tL8Oymebah1jINS9R4K+DXlTmcOVCaXqxMSr6LOwGhWu8TfjP
	qnNAovSNxxQMCc80f2ehEncngvUv7Xzzo2yYnVyWqvA9DGr25RyOibKnYrWhf0qtlUtCL4nJwvk
	1kgNIe46Ae7gKriz2drOTZcx5yCtFO4gm9VKmgnWRF4XT+vV2R9paZx5AUmEYsxnfIRgYuTgsQx
	Ae3E6QoTBblw6nidAyFAZ4HrZtkirZydEYC2IMAvUGWp7K+g=
X-Received: by 2002:ac8:6897:0:b0:560:2a64:ee7c with SMTP id d75a77b69052e-5603db20b2bmr13428371cf.7.1797373006198;
        Tue, 15 Dec 2026 14:16:46 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e08702fsm4820591cf.7.2026.12.15.14.16.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:16:45 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Masami Hiramatsu <mhiramat@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>
Cc: Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	linux-trace-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] uprobes: Fix 32-bit offset truncation in find_active_uprobe_speculative()
Date: Wed, 16 Dec 2026 01:16:43 +0300
Message-ID: <20261215221644.79-1-ndokutovich@gmail.com>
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

find_active_uprobe_speculative() computes the probed file offset as:

    offset = (loff_t)(vma_start_pgoff(vma) << PAGE_SHIFT) +
             (bp_vaddr - vma->vm_start);

The shift is performed in unsigned long before the cast to loff_t.  On
32-bit kernels pgoff_t is 32 bits, so mapping offsets at or above 4 GiB
lose their upper bits.  The speculative lookup then searches for a uprobe
at the truncated offset: if a uprobe exists there in the same inode,
handle_swbp() treats the trap as a hit for that uprobe, runs the wrong
consumer, and emulates or single-steps the wrong saved instruction from
uprobe->arch instead of delivering SIGTRAP (or handling a real high-offset
uprobe).  If no uprobe exists at the truncated offset, a real high-offset
uprobe misses the speculative path and falls back to mmap_read_lock().

Use vaddr_to_offset(), which casts the page offset to loff_t before
shifting and matches find_active_uprobe_rcu().

Reproduced on a 32-bit i386 kernel with CONFIG_UPROBE_EVENTS=y: a uprobe
is registered at file offset 0 (on a nop instruction), the file is mapped
at offset 0 and at 4 GiB, and an int3 is executed in the 4 GiB mapping.
Before the fix the offset-0 trace event fires and the int3 is skipped
(child exits 42); after the fix no event fires and the child is killed by
SIGTRAP.

Fixes: e0925f2dc4de ("uprobes: add speculative lockless VMA-to-inode-to-uprobe resolution")
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
Cc: stable@vger.kernel.org
---
 kernel/events/uprobes.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/kernel/events/uprobes.c b/kernel/events/uprobes.c
index 747c680b1f6e..5c089c3fc660 100644
--- a/kernel/events/uprobes.c
+++ b/kernel/events/uprobes.c
@@ -2484,8 +2484,7 @@ static struct uprobe *find_active_uprobe_speculative(unsigned long bp_vaddr)
 	if (!vm_file)
 		return NULL;
 
-	offset = (loff_t)(vma_start_pgoff(vma) << PAGE_SHIFT) +
-		(bp_vaddr - vma->vm_start);
+	offset = vaddr_to_offset(vma, bp_vaddr);
 	uprobe = find_uprobe_rcu(vm_file->f_inode, offset);
 	if (!uprobe)
 		return NULL;
-- 
2.43.0

