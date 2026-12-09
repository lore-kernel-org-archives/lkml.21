Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835643;
	b=BgrfhcNGaXBvvpVsJFHQm/Y4j652Lgt1Do5m77bufp1BBUFzXlHPVRG7bhMG96Xwi/4V
	 2V8OqJQFZwb2+VoF8ujIGQgXlstjynC7Wc1ggVBQYxRGtrQDS+2pNsFTatVa+FKpEZ7sz
	 MUK9dbdVcUGGL+JLSRlE9Ii/9P438LEkitDqJZZSVHhtM4SiKhOjZvf7Bd7ptVTyRMED+
	 jOKxLJF7ieBvGmqfSC+U598L2gbOw4tSyoPJxwnpaOinqepJ+Xq3x7wA93CmceKdRP/iw
	 S5I0wC2LOGpnDfeu1hLHM50qgvHKrqRftH4TsZw29PvN+gEVXWN7ZWcd7YIMLc/wTOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835643;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=yLQ1FhZVEIpZDeZSjOc428385OKhCAjpGltl6IjdXro=;
	b=SD1gO50H8WOLZjaWGesqG56sy6oa0fNZgqD3DC8gjS7/YwN+ZzgL3zYF7zngPwpUewmU
	 Bn8Z6BiYq2JmA8JApfjpk3TzQejMNrZK8OCDuhaMwx3Fso6hf1j5sHhI15ZgpE/jb9h4V
	 FMwWmDB98D/cU4uioIleioQQ35HMkx/DW8Hx+f8UKpjkO0cjVC9XbI4DvUl+5rK/NbV65
	 aMx4xFNSHofCiPvzIexwHKtub3Nbix6vdemibYy5ZieH6MvygEe6FWGR4HWP/aTbyFRbs
	 o/q4kophLnKjJq/ptTglRSmw/UhO4RIZ/oWsKA+LYQsUY5Ur3JjZvSa8aS1r9gJCPDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--nilayvaish.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ke63ELTA;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3EF5606A686
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 17:00:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3EF5606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--nilayvaish.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ke63ELTA
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-3869accaac2so30473eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 09:00:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796835641; x=1797440441; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yLQ1FhZVEIpZDeZSjOc428385OKhCAjpGltl6IjdXro=;
        b=ke63ELTAXdaEu69a5UMWX3SV9EXvc7SicCFaNdINFfcxxzMBYZ/upIYrecyiqdxtIY
         qy6cpOpkin9xANDvwX7jo4QimcixcJ9UKqCq7WOk3CMmXXNpDl3gGJ0ThJEo/Ug96O/f
         xj6TQvmOgP2zf0Bgcvz6uzruJXoAn0AmujfrVQs+IAcQ1WNoNlMwae+tF4fojb4OxrOw
         XJK10sMqiGmZa/3ZkZFOsPxO/MuvrGsl22U1w8OFE+AKWs9hhmwngbhiiYkHS/36cYOL
         eDTN8VTNt9rkq3NFHpVWhe2c+yagSZ67wFhXtJ8uEfRMHWAPw+HfhaB51QV7G8bGz4Ad
         7dZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796835641; x=1797440441;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yLQ1FhZVEIpZDeZSjOc428385OKhCAjpGltl6IjdXro=;
        b=1E4BOvtdJ1evt/6a2GTx8Mu0BNmk4cOWG/CH+1xFyrfJZLsgpMGUHKnmrp1UbR5fLQ
         Iy2aZiqSFumXB7lwQXFkM3QZ0PbYdH5HfKETNbvlfKgNXKDUX3t1eqi4HdPMJlpeDiDM
         ufDrHW5m/RVEmGDGkUonICwduNijNbtgEtHZ9yaBjGuaXQqOQzqu96Y4C7DBqT/9HfK4
         HQ7kC6BTumBFO1KjeiHWBtKbRew497juKEMHNIegiPF9jzo2mTbTo4OYYZz3jdwAvI8T
         MG4ly5mxlneedULCgYyA14UitebfU2d5OrPlXM2Fyq/zA1R53hFiVQ+JD2hYlRdm6HqB
         39CQ==
X-Forwarded-Encrypted: i=1; AL+hErH5jY9MMcQQ2R/lA173bFwbLB3DABejGVEXfK3JiGli1hJI4PDV66MQNSEp4mk0eIKu5mMFpR8AxVkDfDI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmil2pAa9yBcC89e+bDSTV83oQzEXpELoTCzZtMXUdgalYVicq
	Kdbgbi5lTEyNinelgdi/lqrbc71/sYbiDCPabMPKrap+/6eWZ9o5TcX1QlZP+bLyTtON54jyvw4
	WqCg81mP1IrNhe2U1l7OU+Q==
X-Received: from dyclv25-n2.prod.google.com ([2002:a05:7301:6199:20b0:389:abb2:79e9])
 (user=nilayvaish job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:2156:b0:381:5fe2:a079 with SMTP id 5a478bee46e88-389ccaae262mr116833eec.1.1796835640441;
 Wed, 09 Dec 2026 09:00:40 -0800 (PST)
Date: Wed,  9 Dec 2026 08:59:06 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209165908.2656293-1-nilayvaish@google.com>
Subject: [PATCH v3 0/2] null_blk: stop using page->private
From: Nilay Vaish <nilayvaish@google.com>
To: Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@infradead.org>
Cc: Bart Van Assche <bvanassche@acm.org>, linux-block@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Nilay Vaish <nilayvaish@google.com>
Content-Type: text/plain; charset="UTF-8"

null_blk records the index of each backing page in page->private. The
index is only there to work around radix_tree_gang_lookup(), which
returns entries without their indices.

Patch 1 converts the two page stores from radix trees to XArrays. Patch 2
takes the index from the XArray iteration and stops storing it in the
page. After the series null_blk does not touch page->private.

Not done here, as possible follow-ups from the v2 review: keeping data
and cache in one XArray with a mark instead of selecting an array with a
bool, and replacing nullb->lock with the XArray lock.

Testing: a memory-backed device created through configfs, without and
with a 16 MiB cache, on next-20261208 with lockdep and atomic-sleep
debugging enabled. Write and read back 300 MiB, four parallel rewriters
followed by a flush, discard of a range (zeros there, neighbours intact),
an ext4 file copy with remount and fsck, then device removal. Same
results before the series, after patch 1 and after patch 2, with no
kernel warnings. Allocation failures and zoned devices were not
exercised.

Changes since v2 (all from Christoph's review):
- Reserve the slot with xa_reserve() before taking nullb->lock instead
  of retrying the store with xas_nomem().
- A reserved slot makes xa_empty() false, and it is set up without
  nullb->lock, so the WARN_ON(!empty) after a flush is removed rather
  than replaced with an xa_find() check.
- Gather the cache batch with xas_for_each().
- Call xa_destroy() without a comment, and stop erasing the entries one
  by one before it.
- Wrap two long lines.

Changes since v1:
- Replace the accessor conversion with the XArray conversion and the
  removal of the stored index.

v2: https://lore.kernel.org/r/20261126212341.916839-1-nilayvaish@google.com/
v1: https://lore.kernel.org/r/20261124033630.832566-1-nilayvaish@google.com/

Nilay Vaish (2):
  null_blk: convert the page stores to XArray
  null_blk: stop storing the page index in page->private

 drivers/block/null_blk/main.c     | 130 +++++++++++++-----------------
 drivers/block/null_blk/null_blk.h |   4 +-
 2 files changed, 60 insertions(+), 74 deletions(-)


base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
-- 
2.56.1.987.g2ec0ab4260-goog

