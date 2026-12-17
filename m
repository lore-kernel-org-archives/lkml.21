Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513810;
	b=jb6GpsHGAOUv6r3tcfvuMPUXjrx40MWUQw/16g5OD7g9lGDMH8W5iRi4SOqc/O8SJ81f
	 IXdJHV2i6N06KCy3LKXafwfo9IKX8JlaWXJcWr9W0O5Ip16gVvAE8SQlprLjLcnp+90Hc
	 A5yKPtf7vQHzzzJCmE+7naiwy5jg/kPG87MYDxtH+ux2xjo6ihnqhSI3ZybeOuhm/WVQa
	 3cp5ZO9Z85383aW2r0/dkRNcX04Wt4soq0UzwtG49ZYooKkwn4/dFFNNz5IGftaN5AJHj
	 IchN/Gyef+EaJeep+MPWUNF6wv9cCAW4Z2cKGDd+DpGr78hlVzD0/vuX8uGxX+E4qhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513810;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Drfl9ZONSrNTY26DspSFd7+V8Na+F4x/8ysItHDfNik=;
	b=CVBkEXwQkftHH2Ftl6YDhRYFYs3EQY5zhns807wKxM37j/TIiIHWneaDoPVQfBa9i389
	 VvDnuZGEcHWRi2WUhLaEKByYHolrCOXUHm5WjuJ3RSdYoWY+3m3nVXcGblt02MczpJpGS
	 mSdIk3spSNjQ5zQ93QuRwb0nCb12/L2K9xI08UvHnBSLcMoVfMKviiD72BQXQyHvhHxb6
	 VJPOztfttDrcCIAdYCSZMcpxwHj7Pzhmv6kqbmblNsUVoaPJwv5Ki/6uWktG9R0bbnNWk
	 SOkGMAHlFFMYvRNeNDwHJdGsNTtqrzKGFYn4LKlY+IQzbl49eFIUEmclDvsyC/C8fGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QgeQSllU;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BDE6606A32D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:23:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BDE6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QgeQSllU
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f52b18e736so5241635ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 05:23:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797513809; x=1798118609; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Drfl9ZONSrNTY26DspSFd7+V8Na+F4x/8ysItHDfNik=;
        b=QgeQSllU+XeMOeES1FlBus/HU428hIvQhO79LzZL5ArHZAZ+iju4Ri4w+qPunRqqMe
         ZAja3tZAJR1OwZ2oVFXDISH5KR8lIR+DoNK/MIW/zjNclP51MTW7loOlzTf6HnQte96F
         mwfyoPVdL1jx2zRDQR9e2TaeaxoEBvVGPbxuAJyerDCz/4qTHOva3iuA+dc/6XGL//jG
         B+qv7Em+DjaM61ql7FaZP3eHE+Rkb6puA42dCPIkC8RXO5LfpuN5n/lTEWAarVOo03tN
         zLsU26ZZyL6uA76MRuA+6fm8KSjC1V5TilSvw0PanA++cE8BKO/yUxGv6RneoXM67q9F
         D2LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797513809; x=1798118609;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Drfl9ZONSrNTY26DspSFd7+V8Na+F4x/8ysItHDfNik=;
        b=TyFWAZruQX5NVWtX4pxbNVBcHSswzc0vVO8z6haCm+BfqmqIqksnNtthzqfy/y+qRA
         BI2KFwP0vSF8FkBu7tYg24Qu1Aw1YYP4koHnxjEiQKwNLxKS6JcdYcQxptYdKzqg4nqk
         93Ueg4JnC/mSegGZj9+8Yz6p+qg+XWaL9+eDmnEIqdVusmMjsPt0R3z0HWW8aZRjVJE8
         3SPslX3S6hAbGXJA9nPNkHmRKQIxnTxo/vGsgDdFDd2L3FXMP3owBmyT7Dwi580TzBYo
         n1GjP5CjvGyA6D9hFxjddnWfqBd2ruachSy8la7xdJkNNFixariu+o2H1+vOPmJJvFN+
         T8Dw==
X-Forwarded-Encrypted: i=1; AL+hErEFMoothQvHBUr7oi6A34p/Y8sYREPQgxpDfyFC6gz+mGVk23bkZZ45v6Wc8mgT7Rm6XbYFvPBLAxiXmwE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXC5FsvsL+J/XwgwmwD2+lK8mdOFf2KdMXgQ08ynZSUZSxdWST
	vKzbPXBqnKMlnGNJNCOqvzvDBR5Mf4pjpHtdh79hG6FGi5VhYhSyt7zK
X-Gm-Gg: AZFdTZfz+tr1R2qLag0deNXJtRp8K/lTHrzHpQZwd6Cg/+WMJLAmLev6cOiyi0/XC27
	F+q/R12nhMXIDX71WvfImKtJuRG++mg9WgM4qtV4aLp0sZXhDsnmY0bsXvoTayq7ZYRSp50Wiri
	+MTphdJvGs6KP03/U4olFN0yli8IB4nHtjG65XWdAvTKvHHfS90oOjw8flDvWNcQ6G2vGMjx8vC
	9zrYVGoCz6VTH0j1oPFkjHqeQadFrzv5ao2Ffia2kmZ2HBlHKN+mD3qQ5ArLYdLK0nkhkSX4Wlb
	ptNE3rSz28Wy/30vfdyLPqrGMgiTGPeI8H7NyGRieQAP5TXqNoCRtu8hJBYWi8FEBB9G4iKoHx4
	6wS1TPYihiaAvLoJ4SFZfgd3voeSCts6uwHEj+xIzBz1cwUmYm4VB4Z2+KYzf5Q4OU+HTrqNAyM
	Qcm/12Nll//cycRND3NsAi7JxstKV5O+n2OzWFfUmiuAT5ScI0QqMV3bnBUJGTBFRoWV8VPCk/F
	oDQY3j6i0Hwfx62FmTLF8gZ8Jw8nlt8p+FsWUjiPJGraBP+nQZ3xa16NtKuzhjDpHZHElI3Mv5R
	t5sRI6IKeYvu4mE3KEN6ex97tyl69TnBM8cHLnO9sqkiE9dpnrLb2VObLLR/zvLCW9drKmIg+13
	QUoA=
X-Received: by 2002:a17:902:cf05:b0:2e5:98d7:8202 with SMTP id d9443c01a7336-2f548b6eacemr17534745ad.13.1797513809342;
        Thu, 17 Dec 2026 05:23:29 -0800 (PST)
Received: from localhost.localdomain ([103.150.184.35])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e389csm77834065ad.6.2026.12.17.05.23.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 05:23:28 -0800 (PST)
From: Liu Zhenlong <dragonliu2018@gmail.com>
To: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Leon Romanovsky <leon@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Liu Zhenlong <dragonliu2018@gmail.com>
Subject: [PATCH] mm/hmm: avoid per-PFN fault checks for uniform requests
Date: Thu, 17 Dec 2026 21:23:14 +0800
Message-ID: <20261217132314.76063-1-dragonliu2018@gmail.com>
X-Mailer: git-send-email 2.55.0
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

Most HMM users request the same fault permissions for an entire range
by leaving pfn_flags_mask clear and setting default_flags.  The huge
mapping and hole paths nevertheless call hmm_pte_need_fault() for
every base page in the range.

The existing early exit on HMM_NEED_ALL_BITS does not bound that scan:
it only fires when a write request finds a read-only mapping.  A
read-only request over a hole or an unsupported VMA gets
HMM_NEED_FAULT for every page, and a huge mapping that already
satisfies the request gets 0 for every page, so both read the entire
input array before the caller records the fault or fills in the output
pfns.  The PUD path does so while holding pud_trans_huge_lock().

When pfn_flags_mask enables neither request bit, the per-PFN input
values cannot influence the result: every page resolves to
default_flags, and cpu_flags is shared by the whole callback range.
Evaluate the fault requirement once and leave the pfns array unread.

Uniform requests then avoid the array entirely: drivers do not
pre-fill it (the reason default_flags and pfn_flags_mask exist), and
HMM does not read it back.  Mixed requests keep the per-PFN loop.

Link: https://lore.kernel.org/all/20190403193318.16478-8-jglisse@redhat.com/
Assisted-by: Claude:Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Liu Zhenlong <dragonliu2018@gmail.com>
---
 mm/hmm.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/mm/hmm.c b/mm/hmm.c
index 2b307992f86c..5c989710269a 100644
--- a/mm/hmm.c
+++ b/mm/hmm.c
@@ -152,6 +152,20 @@ hmm_range_need_fault(const struct hmm_vma_walk *hmm_vma_walk,
 	      HMM_PFN_REQ_FAULT))
 		return 0;
 
+	/*
+	 * Unless the mask enables per-page requests, the pfns input values
+	 * cannot influence the result: hmm_pte_need_fault() only tests
+	 * HMM_PFN_REQ_FAULT and HMM_PFN_REQ_WRITE, so every page resolves
+	 * to default_flags and the shared cpu_flags.  Evaluate the request
+	 * once instead of scanning the array, which spans 512 entries for
+	 * a PMD-sized mapping and 262144 for a PUD-sized one, and is read
+	 * even for holes and unsupported VMAs where the caller faults or
+	 * errors out without writing the pfns at all.
+	 */
+	if (!(range->pfn_flags_mask &
+	      (HMM_PFN_REQ_FAULT | HMM_PFN_REQ_WRITE)))
+		return hmm_pte_need_fault(hmm_vma_walk, 0, cpu_flags);
+
 	for (i = 0; i < npages; ++i) {
 		required_fault |= hmm_pte_need_fault(hmm_vma_walk, hmm_pfns[i],
 						     cpu_flags);
-- 
2.55.0

