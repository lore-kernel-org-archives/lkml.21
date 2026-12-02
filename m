Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181345;
	b=dDg3mIYxLw/4VeuQEE2YvHqd1oZDNevuHSF6Plhxe5C2SeqboHlbJx8+AMSaktAi0GAj
	 YBzmAiJovMygyihcytCWTF19O6/Jeo7LscLXpTqlDZ9s7CvWAuqr4hDV5CegVoE7N1LHn
	 UArU/ogvl6xxrIA43vmj4VvL99osr5DLlUfPXb5Xeyqt46hJcazXhre1rabCMIO0v1Xgq
	 ffqTm2A5O790t5JE9bZSxoYKYjF5h5F76aK4yTe2okzgvSzX6PK5pvlM+YXhOIJA9BnRq
	 hSQkKHazqBEKovvnef1XAKac4bvxbOi8Chepe+bbe0FElp65nkNX98cyfovuuc1c2yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181345;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tN1RXXyqYDHY9ld0yVRuF3toORW8vYiLLgaOT51XP9U=;
	b=UPtrULgK6Lcvh0DEwGpgCa8tadHA3U/bgKyZMfxD2UgobPQVCd6lNNiPcfGNf5ocPvtY
	 nwy63U1Lpevjx0wOsTSPm0Z19bW/fyiBIqTrsqXd/iqHVQhZqqXZG5hXgMlsVgH8Du8IT
	 0ief+8OVD+UMyeq5QMwS1FqND3GBSLg742OxQ2aoKb04xbVeP3EMC76gI0nR+Si89O3Qg
	 VFu4QdOqZC4vPT4bAKJmdLbmS3oSDFNQh0f2DGIiA2PgsiBDs5mdYtXIGnMpYh8jncSg2
	 l3ivbuaUebm1vdFYCYWM9ZhuncHhFsJ0mg3Fq/qBubehoaH5+2QOwnIth8u61nESEeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="USY/8lcA";
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ACD4606A68D
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 03:15:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0ACD4606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=USY/8lcA
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a357b1c649so7059839f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 19:15:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181343; x=1796786143; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tN1RXXyqYDHY9ld0yVRuF3toORW8vYiLLgaOT51XP9U=;
        b=USY/8lcAoyf5krVieZE10ObII2Yxifenab15oI7EZervYxMOa5SwPbs1hDTp/JyQn/
         r7gU57wwLNgB2mDHywzYH2a0E7Pb8bn9hfXyeiB8j7WZtzzqz+p247Ndv/G4WQrC96zo
         DGSz9ArrHLIednJdD+DKyUNMaiN0UkXqzjl2dnh+5xXLthbVLTu8KuijrZXNgiR7bPjP
         j+ir5fzzbJXUXhB9ZW55ZwZy8LPbi4y2Ga8E/ZaxTftSdOY6KEIfg7u7rnFtF91p+QJV
         gxSvXPtNmWTy2bHerMXmC0upIrs+TNtRIrwLOuny5BWedN3h1xhB4FGsVmDzIfL/vTm0
         hqJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181343; x=1796786143;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tN1RXXyqYDHY9ld0yVRuF3toORW8vYiLLgaOT51XP9U=;
        b=absJXl3YxNPLi6XP94Y+jF9aWUew9UlrhQ7x/WyvMr/OK+OHUfun6FlUiDir3gssV0
         pEc2QU+JhBiyrGbj7oqPDaWNUhsfPVwKwOPoNg0R3BLM6PV2o4Pe8vSjSNUh7SCSsGyj
         sJtO7hhHC8vsWMpdF3FXsC0egXR05+BmoI7ZIvX1UQ0I5uZum44R1SnJ1qxa6XgPqC/L
         2HOjbkAK8tERW8uN2W0/gcGSh+eG1m/i5+/FFT+Jx6JstJV8Rk/kVfJXqDNVmbTexcqj
         hwHA+M2+aELjAcwsLVld7/QYk11F9Cr/aha+rOxF+mDsMPxRSNc/+NQEJek/nfEYLzQw
         MpvQ==
X-Gm-Message-State: APuU4Z/iA1nZNN9WcuTZHgDWtfAgSsQ/KEO2SVPMcCW2F8y75Fns4xgg
	O7C4gEFTUO041KKTN0TW779ZtsTH+aVLRyE4XJ/TxNOpsEwO5dTlcfU81ugBmTKiKlrxO4XY
X-Gm-Gg: AZFdTZebSerD1F5mt7UTu28qYt8KGLvVAI5HswdAb7Yxhgk6MFaB7IJvvBUiIJK/4MT
	UAv2GClqbIJWzq2+VP68RT88PGEaqewLFquJeEcuSDhe/24wHhio1D8O/V3IwBqIYSJp9ZKv8BW
	SEd/7rQe9O83N5nEWbFSVmjpJH4toM6NygP8ZyqdxTQyE9l9Octm7aRdgkoROVylab9kz6ERBAX
	2KuE1TvTZnfUNYsTpr2/UCATt5ATeVtNMeP6rkr2E57/HdRCpq4OFcQK+sjk1XqtuiSJ8I0U+rA
	TYbeyCDvsmOSTIz4hVNE2R623kZaJiY+VuBR+7AG7uRIyiekDnZ1q+VsXp+fXez6I6lTehbpIeL
	8HuARmbFwLNEbkD9/PEjxhnrl4iR/XDftHp/EkbgeCoIPTzyqAEJDEavM6Fu3633OG64nBJxe0C
	frpESndDcOIiTzy/YaJu4CuvPRglLkQyU5yr7I4VYzPjykDcx08WDIgVuQ2uM7gvnMuSWZfjWxO
	EMMiMP2FkxOEG0g7ZEI/GZHHxXsOQnlsnNP2SzuXBXXLDHi+ALzqnDsYS2P96DR0xxlJrFO6kew
	A8ZH5HEbNMCeDR8a7yTXZM/Aa2lp5gHdpPzx6w==
X-Received: by 2002:a05:6000:470c:b0:491:ed89:a38f with SMTP id ffacd0b85a97d-4abb04b0a94mr71583899f8f.23.1796181343310;
        Tue, 01 Dec 2026 19:15:43 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb4341sm73334766f8f.4.2026.12.01.19.15.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:15:42 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	Mark Fasheh <mark@fasheh.com>,
	Joel Becker <jlbec@evilplan.org>,
	Joseph Qi <joseph.qi@linux.alibaba.com>,
	Heming Zhao <heming.zhao@suse.com>,
	ocfs2-devel@lists.linux.dev
Subject: [RFC PATCH v2 03/22] ocfs2: Use PAGE_SIZE_MIN/MAX for the page-count limits
Date: Wed,  2 Dec 2026 03:15:06 +0000
Message-ID: <20261202031533.1665444-4-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202031533.1665444-1-ericcurtin17@gmail.com>
References: <20261202031533.1665444-1-ericcurtin17@gmail.com>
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

From: Eric Curtin <eric.curtin@docker.com>

With arm64 boot-time page size selection PAGE_SIZE is not a compile-time
constant, so it cannot be used in #if or in the macros that size arrays
in struct ocfs2_write_ctxt.

In aops.c, use PAGE_SIZE_MIN for OCFS2_MAX_CTXT_PAGES, since the
smallest page needs the most pages per cluster, and PAGE_SIZE_MAX for
OCFS2_MAX_CLUSTERS_PER_PAGE, since the largest page holds the most
clusters. In dlmcommon.h, replace the #if that selected DLM_HASH_PAGES
with a conditional expression, since the value is only used at run time.

No functional change for compile-time page sizes.

Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 fs/ocfs2/aops.c          | 6 +++---
 fs/ocfs2/dlm/dlmcommon.h | 8 +++-----
 2 files changed, 6 insertions(+), 8 deletions(-)

diff --git a/fs/ocfs2/aops.c b/fs/ocfs2/aops.c
index 4acdbb70882c..8c549de9035e 100644
--- a/fs/ocfs2/aops.c
+++ b/fs/ocfs2/aops.c
@@ -663,13 +663,13 @@ int ocfs2_map_folio_blocks(struct folio *folio, u64 *p_blkno,
 	return ret;
 }
 
-#if (PAGE_SIZE >= OCFS2_MAX_CLUSTERSIZE)
+#if (PAGE_SIZE_MIN >= OCFS2_MAX_CLUSTERSIZE)
 #define OCFS2_MAX_CTXT_PAGES	1
 #else
-#define OCFS2_MAX_CTXT_PAGES	(OCFS2_MAX_CLUSTERSIZE / PAGE_SIZE)
+#define OCFS2_MAX_CTXT_PAGES	(OCFS2_MAX_CLUSTERSIZE / PAGE_SIZE_MIN)
 #endif
 
-#define OCFS2_MAX_CLUSTERS_PER_PAGE	(PAGE_SIZE / OCFS2_MIN_CLUSTERSIZE)
+#define OCFS2_MAX_CLUSTERS_PER_PAGE	(PAGE_SIZE_MAX / OCFS2_MIN_CLUSTERSIZE)
 
 struct ocfs2_unwritten_extent {
 	struct list_head	ue_node;
diff --git a/fs/ocfs2/dlm/dlmcommon.h b/fs/ocfs2/dlm/dlmcommon.h
index 58b28dfa8d34..6e16291586b5 100644
--- a/fs/ocfs2/dlm/dlmcommon.h
+++ b/fs/ocfs2/dlm/dlmcommon.h
@@ -18,11 +18,9 @@
 #define DLM_LOCK_RES_OWNER_UNKNOWN     O2NM_MAX_NODES
 
 #define DLM_HASH_SIZE_DEFAULT	(1 << 17)
-#if DLM_HASH_SIZE_DEFAULT < PAGE_SIZE
-# define DLM_HASH_PAGES		1
-#else
-# define DLM_HASH_PAGES		(DLM_HASH_SIZE_DEFAULT / PAGE_SIZE)
-#endif
+#define DLM_HASH_PAGES \
+	(DLM_HASH_SIZE_DEFAULT < PAGE_SIZE ? 1 : \
+	 DLM_HASH_SIZE_DEFAULT / PAGE_SIZE)
 #define DLM_BUCKETS_PER_PAGE	(PAGE_SIZE / sizeof(struct hlist_head))
 #define DLM_HASH_BUCKETS	(DLM_HASH_PAGES * DLM_BUCKETS_PER_PAGE)
 
