Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998951;
	b=RpHawZluz47/dimeFVUchbPPit7INf0VmnLLSbl6hg9hPhxcFAKoZPcBt/5GQNNzcMYf
	 +Fv0+ZDkLJtpfn0T41S36YiCKiqYzRWzPieCgMM5k9AWvJWlROolLZkP6wA62NtP0ktqF
	 L2PUy877lVgNADvGViC+DrrMarMJ/crUtvy5JPYhs8IyTXN5dxeiZIOFpm9Uxx/aXzLDt
	 n0BMlWS8gfWCVenTNjZ+NMjoOP5kc4TivkJt0cHqd4zTZMQUqUlwMiz39AGphgymw8iwN
	 gIyzxqlhmHSgb8DuH38ahE8oQtzRMJ1MnVqZwmqzPKG3uLTWZKMM5zfja3Wc4f4WdFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998951;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ut73UuOMhzy56vsghk0IHra2ZnlNRd9hLloCauOBk5o=;
	b=PLIQa7XKptGXPAYclN+CSr8jAu+YFna509sk1zmxy4Wm0tn0L8K9h0Id376Kd6IQu9K5
	 d/798UCOCXF09WjlcSdqK7/F/ytMtqs4qRWHuTFzcu1fh3D/svaBBTTJFSCY46O9OVQsz
	 hPTIstbtvGoEj6H2YJcUVxYJ0kU+MISZbydrzYnL8a1X8rlxn2rsqRYR5wRjSZJbxTe7g
	 7J1AfHMhSX6MeU4nAhLxsBD7V+Wqgka7bjt2Jjqw11gsxy51p5zEWJnfltxJc6uAtEene
	 qef0Uc4qW3PF/PamfI02lJvtuTUckWh7biZ/gJYwGqGYQYTSukB6unyurlztfrtBWLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e0zz+csv;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 880B0606A329
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:22:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 880B0606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e0zz+csv
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1a2761c69fbso1160982c88.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:22:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796998950; x=1797603750; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ut73UuOMhzy56vsghk0IHra2ZnlNRd9hLloCauOBk5o=;
        b=e0zz+csv8mCAp+Mu/Cj3SkqrN1aJTBiSpOqCYOVbKZ2aLNkVx7SkVVM3ntLAPohrLi
         ogOOgUr8fxSd8bMGHsoBczve3sa1+l2+JYCj0+umAWSFVXhrtdRn6yNT49GMqQpgtlFi
         888BUeWS4x1uOxoff90ptwEG8u9aUzq/LZBJ0DAWq4ED3ftOkpK72Lk+neufKouxkzNY
         2o8+YM1b8MEz0vW4WSfDNm/yGe52B0yG3ZTvsprccWci/2yqsMtxkj2HxIVsSb31bkmq
         wPopJ9rgtxPq+KP9Hx6NpalivVeq3aa3JcVOnlT/oXR+ctlh5eVczFzeXUKNdHjs29Hd
         0BJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998950; x=1797603750;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ut73UuOMhzy56vsghk0IHra2ZnlNRd9hLloCauOBk5o=;
        b=tnAm0bbz7NEXlV6U/rpCo8u9gcubi8ulNLSOFA5ZueCV2C9HVPvI1YW61mZK8zfkii
         PqPW6r0IRCGJnVcEflJUG/UNy0qD61iiHhGcZCpCL+imFBK6tvxoKgmrABg3bH0tVvG6
         u+nivneBp/yoTruokmWKpCrJa30o5RSwyurlWiHqPjqX860KmLSoBBDQNQ5/4Monya7b
         MCHwhtTVv8/s5EcfDI2iJvpDwIM5r6dRfwrJCqh7UN3ejuGA7vpgmKMP078nMe58kJBP
         hSkdZAEu3W3694A2QwnqKC08o2B6hCgFTaZW8EYSdpKort8m2ytQqoOnBkZNIit6YROi
         /jug==
X-Forwarded-Encrypted: i=1; AL+hErFyzdUoJgWGEhJ6bVe++qPLeibHhc4WhA8+O+2SRqhOAvL1aVMxf3xGpVyqYqm1VEwoQV1ZcI7g4+4QoVg=@vger.kernel.org
X-Gm-Message-State: APuU4Z96Dx3hj3V4g0ZfJFfucnsPqy/x4e5KvfrPuYMExihhQrA2oQf8
	hJTLNSXLTY0vUSqGDVacU6iuaszbR9HyH0F8GST7VCzxyW9IAS/R+VcuwqZOLffkak0=
X-Gm-Gg: AZFdTZfnbQ39K9KCoc895+U47mzr8b/ijxHRQfqDECLj2H6J3k5VaLVQ6bG4YQeHrf+
	fW8K5/6G3Wa7BFDeQspwvXFrDRxf7oyGgi+AyzspXTb/Behgh59J2evVxI8ClBOexjnHhDdLQg1
	otDxzJCF5TS0MOsqs8+ASVtlHzOVu8GxwwSCFYW/hujv4tkkXRxiDPlHLDVyHISdqzx+GilVUeb
	j+e9O9TsycrubQoaBWdcB0eZVLSsaFiPejwJ2RG9TkQ8MBNud0BKB4D6IyncISJ97mvIkA0fKdG
	kuXSze7C7fEcLLJ0uqX/dx4AE+JSf/DzsjaK4lu8XTDu8FYRUEn6z47/1IPVKnez1dr7iA3XQFG
	1tetoO5sDhtSjZoPxMMTPPjs9DLzQvoLLiheYRRASZQiHZFP8sUxkuC2CH1tV3s46M/wR1J60fr
	jhhQO6mO62D3Od5OXTtJOHEQY50g5XkRak8u2UUJwULpARMakiCahNIS7W8wQCxjwRTqpeVS1xZ
	st/B4TqCoesIHP75Lezm3+eYCwGnTyY2N4G3tQZaGEUUZyx6p0s1A7PUlf3HQt7jGuA2ndTYUx1
	8aSYMydXmlS1okyFN7FNIdNRTS1xYNYzsOnKYkiQJeu4xrSHTHb96+RMV+oMWx+wtzDlgXk6/bn
	tnqVu9jCvmqf9ljCNfXEUAh8mrCRtGE4/9rJw31VfiVUf
X-Received: by 2002:a05:7023:ce1:20b0:1b5:ff03:a5d6 with SMTP id a92af1059eb24-1b614c1a7camr2515807c88.0.1796998950410;
        Fri, 11 Dec 2026 06:22:30 -0800 (PST)
Received: from localhost.localdomain ([2804:7f0:b101:e75a:68b3:965b:6ae8:f2fd])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c3c203sm7324374c88.13.2026.12.11.06.22.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 06:22:30 -0800 (PST)
From: Joas Antonio dos Santos <joasantonio108@gmail.com>
To: almaz.alexandrovich@paragon-software.com
Cc: Joas Antonio dos Santos <joasantonio108@gmail.com>,
	ntfs3@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] fs/ntfs3: check the entry size of the on-disk transaction table
Date: Fri, 11 Dec 2026 11:22:25 -0300
Message-Id: <20261211142226.51573-1-joasantonio108@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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

log_replay() copies the transaction table from the checkpoint with
kmemdup() after check_rstbl(), which only requires a non-zero entry
size. The analysis pass then treats every entry of that table as a
struct TRANSACTION_ENTRY (0x28 bytes):

	tr = Add2Ptr(trtbl, transact_id);
	...
	tr->prev_lsn = tr->undo_next_lsn = cpu_to_le64(rec_lsn);
	...
	tr->undo_next_lsn = frh->client_undo_next_lsn;

With a table whose entries are smaller than that, e.g. size = 4 with a
single allocated entry (a 28 byte table, kmalloc-32), a log record with
transact_id = 24 passes check_log_rec() and the bytes_per_rt() check, and
these two 8 byte stores land at offsets 0x28 and 0x30 of the 28 byte
copy, i.e. outside the allocation, the second one with a value taken
from the log record. The same applies to the other
updates of tr in the analysis pass. This runs before the read-only check
in log_replay(), so it is reachable even when the volume is mounted
read-only.

Reproduced on b3b75d4f18 with a crafted image (only $LogFile changed)
under KASAN, with both read-only and read-write mounts:

  BUG: KASAN: slab-out-of-bounds in log_replay+0x85f8/0xb0b0
  Write of size 8 at addr fff00000094b7cb0 by task mount/67
   log_replay+0x85f8/0xb0b0
   ntfs_loadlog_and_replay
   ntfs_fill_super
  Allocated by task 67:
   kmemdup_noprof
   log_replay+0x2e08/0xb0b0
  The buggy address is located 20 bytes to the right of
   allocated 28-byte region (kmalloc-32)

With this patch the same image mounts read-only without replay and is
refused read-write, with no KASAN report.

Reject transaction tables whose entry size is smaller than
struct TRANSACTION_ENTRY, as is already done for the dirty page table.

Fixes: b46acd6a6a62 ("fs/ntfs3: Add NTFS journal")
Cc: stable@vger.kernel.org
Signed-off-by: Joas Antonio dos Santos <joasantonio108@gmail.com>
---

Notes:
    Found and fixed with the help of an AI assistant; I reviewed the analysis, the reproducer and the fix.

 fs/ntfs3/fslog.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs3/fslog.c b/fs/ntfs3/fslog.c
index bb8d40bb58696..68a43c389ed9b 100644
--- a/fs/ntfs3/fslog.c
+++ b/fs/ntfs3/fslog.c
@@ -4294,8 +4294,12 @@ int log_replay(struct ntfs_inode *ni, bool *initialized)
 	rt = Add2Ptr(lrh, t16);
 	t32 = rec_len - t16;
 
-	/* Now check that this is a valid restart table. */
-	if (!check_rstbl(rt, t32)) {
+	/*
+	 * Now check that this is a valid restart table whose entries are
+	 * large enough to be used as transaction entries.
+	 */
+	if (le16_to_cpu(rt->size) < sizeof(struct TRANSACTION_ENTRY) ||
+	    !check_rstbl(rt, t32)) {
 		err = -EINVAL;
 		goto out;
 	}
-- 
2.39.5 (Apple Git-154)

