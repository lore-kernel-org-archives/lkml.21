Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796695184;
	b=QqHw8Jr0kcPuitubCat8pixQA8E+44MenuiU7ZxbiHg5n29d03+DThAcfia6w/3ScND5
	 CTQt9/z5moApNfqYlWMQmBzAnaVk+YVLlD7MqA8/RbU/28Li4aYPe2GY7UGF08gSC0oZN
	 2+RdueEIdRgmYYN/jTNAJQimqZD/8T6l5IYP5XGhxySiYgzlWedJWL6ppYu9b8p4B8yx7
	 New3g2/OIACZR/TbbS0vOTbkAT8pWBaIT6gFPeTWkvGJa2ta+n5NYY411T5ME8cIRb9ZM
	 46bUOwAYPo6iwlWDwhoYiOmq/ZEBiC073HHn4J4VAMrp+FLdmIACzGK8UP6uxsV99DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796695184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=+grz4EAWb64rvx01qui40MHwXc0eQBcbWCNT+C5LmSA=;
	b=txgE4cUrAEJyks2THSUuJPRiL0xhSzK4ZXrUCbAU3pSsxhKz0uyxbbUmOl1XO6XKzZuM
	 r6IWggqhYxC8cmAP46LwQBP2E8GHlRcUz90ZAx7xNGK/52tE6B01IP6So008L7d0p5+YG
	 vNrinjQElyAja4zCyyE/32hIR64stI96kdR3LiyCRJnjEX90hQ8W5LixoE1Zq7W5G6lqS
	 JnUo2Z/vXJv4+aAXJhuGvvL1eGEfiWLJNZ8AIrzkEiRW/Yu2JuqGRlkZB1tnUeR8WAR1q
	 NV1P2Wv5tNEfjlc0Y61yodpTWKbZ4TXUtZ0mkmqLthxAAa2oGBV22JctLm6x4DVqZ6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=Tcd+S6Y6;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEAB2606A687
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 01:59:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEAB2606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=Tcd+S6Y6
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-385c497bf94so3714073eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 17:59:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796695180; x=1797299980; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+grz4EAWb64rvx01qui40MHwXc0eQBcbWCNT+C5LmSA=;
        b=Tcd+S6Y6pGwontJqyvAT30zAGDJWZMbLRkalenqEh93S2Jpz8sH9e4aiu0Cd1kGG6s
         g/Hd9yQAamFk1QrWA6R9n6rA37FOBbV7hW9QiB60Y82ZeeFxpvpu1+/YGlJfV25z1ioP
         mBZh/DodJCMG2aQuJ309DS11r21TXVzeFK3Kk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796695180; x=1797299980;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+grz4EAWb64rvx01qui40MHwXc0eQBcbWCNT+C5LmSA=;
        b=xL9pZLAI0/1zathBbmQ0Oi5NYqOKjMa8Thu7QgDNkmR+2I5xYLDasEIxn0QmIGcfbn
         r6KL4WVakn+EtJ9HZ53rJ9aRh6+PIJO2Cx4LJ5lGO1ZO9DALHbrNqTFK1p+I8xPjon3I
         wyDHJPjkqIAoh47uYrRDgGP2hzLairyajhCs7xDAvN18B0wz/kCiEJOkLKc/7kgvMD40
         Xe/JHirQLGxbe+sLuptUX4dFRlOfNJekl8eg1Gqs+YCJiIWiTw6GEC5FJ2tgAQGAln3d
         cx/xbWld8gBCufllrNSEZm2ljj/27Gio2XmUWMjNCoTI82jSj/CnVXiA79TZpFZjJ5ot
         EX8A==
X-Gm-Message-State: AB4q+uErld9Iub6LQWhhpHfh/7Q+NO7x9seYFU8vHM3glJYDy1MohZWQ
	IAENbCW7EbZcCoIHGVJjXLRCk9KRgcEt7h04vPy1txMI83uWMF5XjoHCgEbeZDS4l40=
X-Gm-Gg: AZFdTZeEsevCa10gvYx615bd8zEn7eY5C4wIHYCt2wpQMg0H+v5Hu8wvVHBYlb5tIwZ
	HBSRdaUwcSJkdiGCHb/NHbp8QPrAniitcqcrReNhZmnBMsVhBx3jHvuFNDX7o2rrWPlJEm3N5gV
	Ld6BjV6Sg8njPQCD4YQV6cyUHtA9FGD1bbjoqaPWQ02hhL+bi0kFfH/WW9/3AA1Qg2L/6B5MPHj
	HgOFB3TGPYFwlgIVaawSHTa8Jpmu5F4E2+pAwtNoKfQO5mjG+QCt3sDGObZlDOwGQM3RnhSzDqI
	evg4+1Uk+kkZSZpufW2atjKQmb/GFb6iLsLDfrG4Rcf79H2HV2kiNpqYBORKfnV0NgCnyLFY0oE
	0ejLsZPLHfn1YAvi4uJ8Xt6xdoaztt/5VNbugoe2hClhVwBLezxYjGGWMU+ZZ/RmNAVZm9lus7t
	gtJqeVA76t0tWxRxevkl1fLGmKiRdaUJafsHJy8FmHgtznS3Irte66lh7oGjkCO0q+yWXvYvPFY
	JuRuYCNjUQvMCsndvZmNWcDzMvsvnFqD7mT6L56odhl5m6mou1QwPPDyHjOinceE1JQLbEb1Mx3
	J0U3I1leC39DSOIz4IoIjck4lIt6TOzbZ1h8mQYl8ai12tsa467aQzW5fnlRBiX4/m2A49GkxUk
	Jpl3y/3bnEJ/l02QA5bTMfWGQz5a18v66gmB3Lvek0jjkRNppK5KWC8imgyb4UNg+
X-Received: by 2002:a05:7300:cc98:b0:358:3426:d601 with SMTP id 5a478bee46e88-3875200e910mr12972848eec.2.1796695179768;
        Mon, 07 Dec 2026 17:59:39 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224312fsm47288448eec.26.2026.12.07.17.59.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 17:59:39 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	ntfs3@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH] fs/ntfs3: stop alloc_rsttbl_from_idx() at the end of the free list
Date: Tue,  8 Dec 2026 07:29:35 +0530
Message-Id: <20261208015935.3132211-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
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

alloc_rsttbl_from_idx() allocates a restart table entry at the offset a
log record names (an OpenNonresidentAttribute record's target_attr, or a
transaction id) by walking the table's free list to it.  check_log_rec()
checks target_attr against the entry size only when lcns_follow is not
zero, and the walk has no end: for an offset that is not a free entry it
reaches the last link (0), reads the table header as the next link and
follows words outside the table.  Mounting a crafted image whose
$LogFile has an OpenNonresidentAttribute record with lcns_follow 0 and
target_attr 0x1c, with fs/ntfs3/fslog.c as in next-20261204:

  BUG: KASAN: use-after-free in log_replay+0x5e27/0x8c30
  Read of size 4 at addr ffff888029650c28 by task hunt10/9490
   alloc_rsttbl_from_idx (fs/ntfs3/fslog.c:1008)
   log_replay (fs/ntfs3/fslog.c:4872)
   ntfs_loadlog_and_replay (fs/ntfs3/fsntfs.c:330)
   ntfs_fill_super (fs/ntfs3/super.c:1470)

The report repeats as the walk goes on, and ends in a page fault.  On
mainline the same mount never returns; the task spins in the kernel.

Return NULL, which both callers turn into an error, when the offset is
not an entry boundary or the walk reaches the end of the free list.

This was found with syzkaller driven by an AI agent; the fix and this
changelog were drafted with Claude Code and reviewed and tested by us.

Fixes: b46acd6a6a62 ("fs/ntfs3: Add NTFS journal")
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Needs a crafted image.  Tested with KASAN on d70570cf8003 (fs/ntfs3 as in
mainline c3500c5ef648), and on it with next-20261204's fslog.c.  Before:
mainline's mount never returned in 2 of 2 boots; next's gave the report
above, 1 of 1.  With the patch: 0 of 10 on mainline's fslog.c and 0 of 5
on next's (target_attr 0x1c and 0x1d); the rw mount fails with EINVAL.
target_attr 0x40 (an entry) mounts on every kernel.  Reproducer
available on request.

 fs/ntfs3/fslog.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs3/fslog.c b/fs/ntfs3/fslog.c
index bb8d40bb5869..bf1f00fb57b7 100644
--- a/fs/ntfs3/fslog.c
+++ b/fs/ntfs3/fslog.c
@@ -954,6 +954,11 @@ static inline void *alloc_rsttbl_from_idx(struct RESTART_TABLE **tbl, u32 vbo)
 	u32 bytes = bytes_per_rt(rt);
 	u16 esize = le16_to_cpu(rt->size);
 
+	/* vbo comes from the log record: it must be an entry of the table. */
+	if (vbo < sizeof(struct RESTART_TABLE) ||
+	    (vbo - sizeof(struct RESTART_TABLE)) % esize)
+		return NULL;
+
 	/* If the entry is not the table, we will have to extend the table. */
 	if (vbo >= bytes) {
 		/*
@@ -999,7 +1004,9 @@ static inline void *alloc_rsttbl_from_idx(struct RESTART_TABLE **tbl, u32 vbo)
 		u32 last_off = off;
 		__le32 *last_e = e;
 
-		/* Should never run of entries. */
+		/* The entry is neither allocated nor on the free list. */
+		if (!off)
+			return NULL;
 
 		/* Lookup up the next entry the list. */
 		off = le32_to_cpu(*last_e);
-- 
2.34.1

