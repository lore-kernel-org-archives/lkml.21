Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798803162;
	b=11hDtIUq6X7q5M3epT92wqflF6RDRz6InNdeSEhnTA0EojNdHjotDPVhZ9Oh9WUsthue
	 w7sLQiabOsz/xXpRPSrhG3skjXvyJ9wCllsYPjzVrle7FZAxakEQ/t4VB6ohniCyf7m4c
	 eIiG7JiukalLIwncPKvLg/KFsck1NGKLR0Rk2uRStnccB+NqZUFGXC3f8X2ebMsIkduq7
	 SIKV0v9FkdZOmIyasKDwRH4gQotI02wrPb44/wqm05+zBYXUDcbIszguI5EWm/Gx6JXdB
	 UF8MdLFTrvhEI57039nEDTneQPJkJi0pX6P5w78fqqTfEZWyL7M0Wjxc1wgXsQ8b2Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798803162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wdP44yJo5DZHLZE6WSy/Imy6GcAvswMLVToyZ7aOb6o=;
	b=T6VnHCSiZPMM6bwrVhyvlQBzK3EOKQWD42nTBH46LjELRllGn/lsXIJfJLV6XdGD5r5g
	 Tj9idPZf88DWHJ+hi7KkKDLUqwCC2E3QLmIsPsbpYVpfNSIfeDyJZnZDR2gBaUPl1gptd
	 6AM7GYgloDD48tlfjdK5b5nOIBRy0oerqc0HQUd6deb5YqJXFdA92S2U66tAZQTfnHyw8
	 e8VEtWa2VI7Oc51kpm6uprfn0kdgnkJSu18A4g7FHrdVXIqyfBe1AVm/VIGUiqPLiQ79Z
	 dCd91w9ZnOyAlROUyVuJtlSTK972QK/CUSl5HMJw9BeEuLKd8rY2InolGrq8vRBaryw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gGXrFhJX;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17FF7606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 11:32:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17FF7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gGXrFhJX
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f7470ce351so80492875ad.1
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 03:32:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798803161; x=1799407961; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wdP44yJo5DZHLZE6WSy/Imy6GcAvswMLVToyZ7aOb6o=;
        b=gGXrFhJXC0kJuKG6tCGYuE7i3RfDO+TSztQdeAfpq0PWAHWNr/Ilib+gmV4/rtXbpC
         0bZsYDOcPWqQbNovEKrtoDmYaO42bxhQcV1PpD9/YLUmSGhrNqQZIY7UnfbE9tbJ55ac
         I4m0c/WHgQVAGvVQ9lJRAvynFsQ/XkbXBcDwf78aSggejewx2vsOOa9NixS+Xkg46+Il
         zXiGOqTY51VA/Wwz6X1pAzvp0SaQOSuiKx3M03/2zIQ/npEaZuZwlEjpLbh6s5njdzx/
         NIyg4dO/UYd/qUJZ5kOoyIvtHZ5VV5cQPvrF93gCBgRmMvN9LNVubm8aVQqjOkdwznDe
         v8ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798803161; x=1799407961;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wdP44yJo5DZHLZE6WSy/Imy6GcAvswMLVToyZ7aOb6o=;
        b=PX+EPepYY8UmiWLR6EIWh7cK4p2iTsgu3nmS8z5wA6SHVBH6c3mNTe25nIWnfzADjh
         gS4tKbULW8yDQ+5xtBSjaLtdwf3dnurUuT3SLsL/pBrWf4vrGeZNL8xGy6DBdLcGt7kH
         1csejUfq1dfbUZIcF9baEd5X0QQhfyRy0GRTZoOwM2l6kk5LrRDSgIFCpwUQd6Cvy/WP
         7k5Tg+40FetNG+G2493dpNyFq6vshJ23qosYQYo8qklVDLdx0TCK8+R0eb23Uc1GvNYS
         pILh5On7z0SDjlTMO6bVD7iEZZk9ZnUVXo1W80bqQ7H/pxsCJrOUc/RbcjrJJqHs5ISD
         41rA==
X-Forwarded-Encrypted: i=1; AL+hErEReA/hDWinso3fTDIQloFocrsvOuVCQFSDKRMATlLsYbEMd8I6tIOale/18uHAaYKu5PkswBAZeHN5v7M=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/XnLsULOV0xk2SwYRmF31ww8q/M2iQPbrIDzWdJOhZOSm5LOX
	PVAIGT9nSKQJFEVTyGoZcd5Wxf3uUoQV2bVnBQSK8JmFTN4xY62lRxj1tPOA5qXxF7c=
X-Gm-Gg: AZFdTZekz7GLa9p/7UAHNoRJdovF+s9VQTxVDcHPPUZJFrxLPTXeI/LXTfISfNYgr6u
	SftoJXoB3KG+640rdDAt15RaLUI0WOQb+lnAq6ij0o3xvh0Cb595+v79o1Lsgx/L8Sr+wA6+6jr
	k/6fOzs9QeJ2l4c6XXx0R5ooZNofwzOwPhHfBUEC6qApo/inbC3R/heeYcMSRmI+G2Byx/yZiDO
	FSlgQ97Dhf2e0yc9e61WX7qkJ/zUK2VKPvMafk3CYLIaY4QvmAqTRhrhB+NE76WTogbCr7g1VX+
	lbyraNsCq13z2QPnu2fA+mjG623VwnA/P9Ka1xGAbxHjaXn0J4AKMFi8jjimh9inTr3mt4TJDeK
	z0o0t484u7OAz7yJRpJZQsAM+94xoyRzJhpHz5hj/7H4mifl+DzrVw40CA8XRLG44tLqrLgETe2
	mnzX+TWeOFYe/MWbeM83lGV8yR7pXGDRNGkm08jqTP0LzV1JMNV3tbvN3bynRi955MPg9GSiYYl
	yguG+QCmOj1qzQolyeR3SwAG6GYvVnRMHvhnJ4WuQvxMXBLD39BMLSjgvTqTmYbWZaiN8tAgz2W
	V9uaScPdknUQmBfb6h+EJ/WUtJnP1f6y15GrcLjtisYaCujvfvRn2vNNmC1BsbMP1gj0btKKMpX
	hAV2MVD/6qC4ytYs1w9+6
X-Received: by 2002:a17:903:2285:b0:2f0:6a92:721d with SMTP id d9443c01a7336-2f772375286mr284610255ad.36.1798803161315;
        Fri, 01 Jan 2027 03:32:41 -0800 (PST)
Received: from localhost (60-248-16-127.hinet-ip.hinet.net. [60.248.16.127])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623aa64sm28245751b3a.10.2027.01.01.03.32.39
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 01 Jan 2027 03:32:40 -0800 (PST)
From: Chiachih Wu <wuchiachih@gmail.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>,
	Chao Yu <chao@kernel.org>
Cc: linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org
Subject: [PATCH] f2fs: fix to not free an in-use nid due to duplicate NAT journal entries
Date: Fri,  1 Jan 2027 19:32:37 +0800
Message-Id: <20270101113237.93070-1-wuchiachih@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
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

On a corrupted image, the NAT journal of the current checkpoint can
contain more than one entry for the same nid. f2fs does not handle such
entries consistently:

- f2fs_lookup_journal_in_cursum(), used to look up a node address,
  returns the first entry of a nid.
- scan_curseg_cache(), used to build the free nid list, processes all
  the entries, so the last one takes effect.

If they disagree, a nid which is in use can be added to the free nid
list. Once it is allocated again, the new node replaces the existing
one, and the file or directory which owned the nid is lost, without any
error reported at that time.

Let scan_curseg_cache() skip a free entry if it is not the first one of
its nid, so that it agrees with the lookup, and set SBI_NEED_FSCK.

The bug was found by fuzzing with Papora. Claude Opus 5.6, an AI
assistant, was used to analyze it and to write this fix and changelog.
The fix was tested with a reproducer on x86_64 (QEMU) and UML.

Fixes: e05df3b115e7 ("f2fs: add node operations")
Cc: stable@vger.kernel.org
Signed-off-by: Chiachih Wu <wuchiachih@gmail.com>
---
Reproduced, and the fix tested, on f2fs dev at ec4bfec84a86 (x86_64 in
QEMU, 2 CPUs) and on mainline at a79543c10 (UML). Not tested on real
hardware.

xfstests on f2fs dev at ec4bfec84a86 (UML, 3 GB devices, default mkfs
options), quick generic tests and the f2fs tests, 678 in total: 387 pass,
284 do not apply to f2fs or this setup, 7 fail (generic/131, 398, 571,
603, 689, 786 and 787). The results are the same without and with the
patch. generic/615 was left out.

A reproducer is available for the maintainers on request.

 fs/f2fs/node.c | 22 +++++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/fs/f2fs/node.c b/fs/f2fs/node.c
index 3ddf5d7ad..7f4cfe691 100644
--- a/fs/f2fs/node.c
+++ b/fs/f2fs/node.c
@@ -2543,13 +2543,29 @@ static void scan_curseg_cache(struct f2fs_sb_info *sbi)
 	for (i = 0; i < nats_in_cursum(journal); i++) {
 		block_t addr;
 		nid_t nid;
+		int first;
 
 		addr = le32_to_cpu(nat_in_journal(journal, i).block_addr);
 		nid = le32_to_cpu(nid_in_journal(journal, i));
-		if (addr == NULL_ADDR)
-			add_free_nid(sbi, nid, true, false);
-		else
+		if (addr != NULL_ADDR) {
 			remove_free_nid(sbi, nid);
+			continue;
+		}
+
+		/*
+		 * NAT lookups use the first journal entry of a nid. If this is
+		 * a later one, the nid may well be in use: do not free it.
+		 */
+		first = f2fs_lookup_journal_in_cursum(sbi, journal,
+						      NAT_JOURNAL, nid, 0);
+		if (unlikely(first != i)) {
+			f2fs_warn_ratelimited(sbi,
+					      "duplicate NAT journal entry for nid %u, run fsck to fix.",
+					      nid);
+			set_sbi_flag(sbi, SBI_NEED_FSCK);
+			continue;
+		}
+		add_free_nid(sbi, nid, true, false);
 	}
 	up_read(&curseg->journal_rwsem);
 }
-- 
2.43.0

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
