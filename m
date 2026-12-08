Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746351;
	b=F/ePnqzga9vcJwb+7fNEg4CnegNdZDEV3A5I0VIWBreTuuuQApjkuF2pEHWEPH+Eaoo3
	 JvaqLiWvk2JbINWR7O/gPCUuYHWG99MmlYre1hym6o5HEz6so2FtJX7tXiFBqJHxfPiud
	 AkXABn9ufXR5XDsEhZhm8l6qBVCnTbY9SAMye4EYVaMTaJNXau23hnMVt9dZ1xKDDkpi6
	 WiZf9fMp5ThZdi5CDHB1iie/arCXR7qvigyI6SdxFDMANJ2cStMwpvuoRu63F/F9Bj1En
	 YapakbiUYO4P8Qrx6NygaT1InBbSqsdp9Z0MtNEulbopHdSZjr0dppuqTdQIPBEcrog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Date:Message-ID;
	bh=z8Bv0G2y1rGovSowRoRmko4MqyZeV08AGumqpFMGmio=;
	b=3Gz790At0qLXh552P74vEAzoqx5v70BGFnvgu43lLsn/JdQCD8Nn/wYOAXDbpK947t0U
	 iAnxyTWgeNGvRjzrIqhOCTJPizK45m8admz/9ddMRoO4B0kAhVjB9+/QCogwRhufqCGtQ
	 Ut/9sTly7HZqfykMi44jKJgY09z2U8orZqGf2z8Qqg+etSOtfaTwg+WZvW7mR3hzTrzYX
	 JOrTbO+7oLFRNfJXlkNZcu5FXVOp048FBtWXoxZgTt2h4qokepu2jsssf4mqRpOAYN/mH
	 cbTVWy/TWkje1etL+A3kZ0/zDbNslLxOot+pCn9G0c+t3Rhdr+lzFGChKcbgLVS89+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hL3NMYDC;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04577606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 16:12:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04577606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hL3NMYDC
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8b271e573adso2235025b3a.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 08:12:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796746350; x=1797351150; darn=vger.kernel.org;
        h=message-id:date:content-transfer-encoding:content-type:mime-version
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z8Bv0G2y1rGovSowRoRmko4MqyZeV08AGumqpFMGmio=;
        b=hL3NMYDCqTg+OVTGsSFmt6OOQRAJjlFfy8y/bgje6rcnCRt2cAndEdQfWhWFx5uBcO
         y38OWt5fMYUMPc//r3pQL3JdoDt//rDuX/ACAdlEH6rVLULJ6LVwvJOmT5gTklkP/4YE
         shy9MhQn3jlPrsGSevVNA+hNfUdEMrTMPZkbmLXWMPqxgEO6svkunHNGV2JYijeJSpLy
         ASfQn001YdqIKJqT4JeVn35AqOTcOdfxFV6MzBHBlI7qbZkSIFGXJJGiyfxvmuIjqDdM
         JIffS8lAsWKwLOJ1At3Iq7EGtEGfHKwki/79sfOMSqUwVQ5GoVCeWfzh1BBy3u/7tvMz
         HPhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796746350; x=1797351150;
        h=message-id:date:content-transfer-encoding:content-type:mime-version
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=z8Bv0G2y1rGovSowRoRmko4MqyZeV08AGumqpFMGmio=;
        b=vjwr10/vMPXbcUZAk4QtnaprFkr8ElmRqOQFwvuqb5UjHXKoshJ3pHbOAcIacwHcaf
         XPfuv3J95W3Pzgdv6chHwZDiiBk0ZvfcKXxOPDqfopXsRpg0ZIJMCZTK7iGYsBmwK8Al
         6RvxXbMVTfu/pc2Z8hXdVkqVIFzySVZ7/gcnJJraPQQKYIjOYvOQkAr5DENv8tVG/dA7
         gRJD4tCVpc9bEoc03rrnO2itM98D7uJrPUPLGS/EzyjCLklfiF60dgU3GQcNCinKMAg2
         D/q77cCZ/3wAILbK3td2EPNYalo8kjBTGLuAQVzLxjokyCP+4HdtzAhjy+AAkkxPE8Bp
         gigw==
X-Gm-Message-State: AB4q+uG1xxVBeIbqHJnQxdoUZ9ayJlCfWQac7TpBtKyq6wl3dctJve3x
	441WAQkVnB7Gjc6EWUlmM7ueNePPI3M173rVpG9dXEo7mG/TL/syemuzGsxY0g==
X-Gm-Gg: AZFdTZe6bq1ur136OXk8yFuslzZpC+g1mWDYaCtGu6b0UFI/Vh3axpq9GbXc3Z16Bu3
	LzvBKCQwFEXe7vhnLw9N0auyoGzwpf79Z00HKQ0rS6JT4LM7cinQaurkdrh5jCmHtQILp+AW+Gf
	JMqu5J+0vyb1g/DLjznn/DdfZxQ2WFY9Vwi30J7yCeqdWb2677uz7RNlux0a52oavwLbHGqoanu
	nG6ZlaHj+RhLrp8q+lXRA6XGiZfP3KPtEUs47jKrcdBUtqjzBK3YPyNrbKGLM/AR2RJi/KbM3sy
	UQrQVMAi7+l3fTITtaNQ9SeS6sQNTyVOmk+d8y4VILKDNJMQl+0ayhl/R/JtCtgdc37wszzdrOg
	4cCMIel4uB7QTHvv5kIRmNbDb9mef7WEVI0CmWqc/Ji43lARnGXo0xaK3pE1L37wIPCDU8ODdPC
	IvCYLVfdG6JrlQaz3WFCiE4nt28NM5AhCqmfK80OPO3FjMoHGCjWHoES77MMdRon4wcdkHiC8vk
	sU+J2atfCMi8ErvW4u27rrw3Sx3ztS6qs4oL8U46t16G9Br4qPTCQius2H9tqEpmsNlHnRXZX5n
	UPuTVRnAPVLLq/q+Z1hG5rZVneBK19XmTTJnWcZxhWTWlBb+sC9QyBdsUHhCLhW3x4/H
X-Received: by 2002:a17:90b:17cd:b0:3b3:c998:6d6d with SMTP id 98e67ed59e1d1-3b5e0628800mr13746446a91.47.1796746350242;
        Tue, 08 Dec 2026 08:12:30 -0800 (PST)
Received: from [169.254.42.106] ([113.200.174.37])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bde0d4dsm4999461a91.14.2026.12.08.08.12.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:12:29 -0800 (PST)
From: Zheng Shuhao <viennaoffh@gmail.com>
To: linux-xfs@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, hch@infradead.org,
 cem@kernel.org, djwong@kernel.org, hemanth.selam@gmail.com,
 shinsj4653@gmail.com,
 syzbot+e7f24354da9f7915bc54@syzkaller.appspotmail.com,
 stable@vger.kernel.org
Subject: [PATCH v4] xfs: fix slab-use-after-free in xrep_newbt_free()
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Date: Wed, 09 Dec 2026 00:12:22 +0800
Message-ID: <179674634279.5596.6057552254007214678@gmail.com>

Hi,

syzbot reported a slab-use-after-free read in
xfs_defer_item_unpause() while online repair was rebuilding a bmap
btree:

  BUG: KASAN: slab-use-after-free in xfs_defer_item_unpause+0x116/0x250
  Read of size 4 at addr ffff8880132c127c by task syz.0.0/5327

Each new btree reservation stores an autoreap pointer to a deferred
pending item. If deferred work fails while staging the new btree,
`xrep_newbt_free()` can reach its `junkit` cleanup path after the
pending items have been canceled and freed. Calling
`xfs_alloc_commit_autoreap()` there can then unpause a stale pointer.

The cleanup path is followed by transaction teardown, which cancels any
remaining deferred items. Remove the superfluous
`xfs_alloc_commit_autoreap()` call from the `junkit` path.
Keep the original `xfs_alloc_commit_autoreap()` implementation
unchanged for its other callers.

Testing:
- The focused reproducer triggers the reported KASAN use-after-free on
  the baseline kernel. With this patch, it completed without a KASAN,
  slab-use-after-free, BUG, or Oops report; `xfs_repair -n` exited 0.
  The trace recorded one defer-finish error and one transaction-roll
  error.
- Ran `xfstests -g auto` on the patched x86_64 kernel in QEMU. The run
  traversed 1286 test IDs, with 10 failures and 282 tests not run. Every
  failure was also present in the recorded baseline or list-empty runs;
  no new failing test appeared. This was not a clean full-suite pass.
- Reran the ten failed tests with the required device-mapper support
  enabled. `xfs/310` passed; the remaining nine failures were shared
  with the baseline and were due to guest networking, the known
  `generic/794` EOF-gap mismatch, xfsprogs manpage-output mismatches,
  or the reproducible-image mismatch in `xfs/841`.

Fixes: 6bb9ea8ecd2c ("xfs: log EFIs for all btree blocks being used to stage a btree")
Suggested-by: Christoph Hellwig <hch@infradead.org>
Reported-by: syzbot+e7f24354da9f7915bc54@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=e7f24354da9f7915bc54
Cc: stable@vger.kernel.org
Signed-off-by: Zheng Shuhao <viennaoffh@gmail.com>

---
v4:
- Follow Christoph Hellwig's suggestion and remove the superfluous
  autoreap commit from the `junkit` cleanup path.
- Keep `xfs_alloc_commit_autoreap()` unchanged.

 fs/xfs/scrub/newbt.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/fs/xfs/scrub/newbt.c b/fs/xfs/scrub/newbt.c
index 584076b2a6eed..d7de07296edfa 100644
--- a/fs/xfs/scrub/newbt.c
+++ b/fs/xfs/scrub/newbt.c
@@ -514,12 +514,11 @@ xrep_newbt_free(
 junkit:
 	/*
 	 * If we still have reservations attached to @newbt, cleanup must have
-	 * failed and the filesystem is about to go down.  Clean up the incore
-	 * reservations and try to commit to freeing the space we used.
+	 * failed and the filesystem is about to go down.  Clean up the incore
+	 * reservations; transaction teardown cancels any remaining items.
 	 */
 	list_for_each_entry_safe(resv, n, &xnr->resv_list, list) {
-		xfs_alloc_commit_autoreap(sc->tp, &resv->autoreap);
 		list_del(&resv->list);
 		xfs_perag_put(resv->pag);
 		kfree(resv);
-- 
2.43.0

