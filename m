Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433673;
	b=3NiZX9/GqrVm80yashR22S0oy1y7azcvfcQ5iQ1aqbJ2lJzOVrjRtDTWsKWdtNLfRd3a
	 EeKQrRAK9dbZj/vwE5665ANQuZbx6+CyO4qvBbI1Neuc8/UxURwhhQjabbQOi69H4UfKG
	 wyoBnofNoyfKw+r+hG/DyidJT2OqzUY8K0XMVgffIxuqm0lyNs6CrXzfejl798gMkYo2a
	 VNbpnIQWAntcynowIVx7eL6GB5t4s54sEqhxjHB5E4BSVsfgV3Sb4Q2kG+ZuSgmxEdtWH
	 teWedBTdFQcpNrs7m6Ipo6qnKMdmmjk7yjJxyQ+H9ThwSTs6Io5z1DcjW2IqUDJMvPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bLBPAi4smT7BI3/kzSXBmQZoBIfEjuofxtIsglqZC2U=;
	b=LEdRyGKXsnnRKX+J+frl7LCT4LXSdjDH9sWMN4/dVgoHoq0nwyKixC6UMFi5K9c2GNpr
	 1fEix3HX5SdjAizxhk3rbREwJFnzhaLAQ7teiEfpLlyTjnNHYwnzOn9p8hnR5265Xr/5A
	 Y8R+USCSub+kgpxVD8zFzfLDnlaYV++vO3z8sJEv56wNx3DmhsgPbzdC/CRCEBGsWXN5y
	 0nm7PYI0nnjyayQC/+xDZGM6uuboyREzhlHENfIBue6ZRe4xxszXVutlL3QEEaVQbW2JK
	 NsYRsWDWhpI1k2LYLYRrBs2m3+zs7TrSuBsPO/a1QorgN7qQyqeWanblCc9QGdbvbSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S+AvYgoo;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1959660A381C
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:07:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1959660A381C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S+AvYgoo
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-33e48934fa8so462817eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:07:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797433672; x=1798038472; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bLBPAi4smT7BI3/kzSXBmQZoBIfEjuofxtIsglqZC2U=;
        b=S+AvYgooSs7dKuL6emELhm5cEzlyWceo6g4w3TqsR99TXIMIHRFkGtnbvMe1hggmZJ
         UN+6ThRDPdb0yaA2u+RDFq4lke/OSc/ylDTpndrebSkgMQp3PeoTmjKc/CUkW2dqpy7e
         4WwY7qQid9IeULCF0EWXnlzo313KxaYw571EtukFh5wmd2FqKy/R/Ifw6f5vnfJkDYxr
         /to8mfT8mGb5ea/CQrnARTsIRhFFnmc+fGhrd4rlVrhD51jW9BhU0GqurAs8EMgYZGZe
         RT3mbU2GalKnvmVx70NlKmFd/o29Ip9JsHEwgZQ0SWkZcqZiL19kmxQFgEzj5T+50tbN
         Lb+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797433672; x=1798038472;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bLBPAi4smT7BI3/kzSXBmQZoBIfEjuofxtIsglqZC2U=;
        b=t3kw56xEiST/eJLPK92vIY3/UUQPPUCVM0R8+FpHmzurFlrVPHOOwqSlflf32LWCtl
         Mp0Gj0541ngwBJ6aOPI1bA5p+iIw9RpZOwM7UqINfYmFnGlDgUhVxlsi6fpxo9jTjlwu
         cJJf10fsXJhzc1kV04dXgrfeWa8IVX2H35tfWnq/Xj9LBYU3ymEBGeCvz7AcynRUWTc6
         bAPiBapfVvZKjPXJQHKCWKvkzzu0SbDqX0NxELe65imDh4tUAKu6qP5JNLTbjkU5xtRZ
         N0gfH8FxZZxUSQCweIJPaA70bgE1tEBoPLBhyatVhHQBgf3HOspK3PitzMxiBTh4Pq9A
         BjRg==
X-Forwarded-Encrypted: i=1; AL+hErGYKlmNp4O93AXnYfvT3+nryRWg47WtO4t3JqoV73KLP6LBK89QUnwxq/N/P7XXHbnjSyLnvl+Pt/wsy6Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMBAGbfleuLIYzS5kwR2qahH1e7C3xHvMjv+OtA9Bfn/1K//QH
	LDXIJjtY8HTjbKdlDOSdDpF9IO83qESsy+DPqyKF6rshD0XCvrCNMdZN
X-Gm-Gg: AZFdTZdHTpXZjAsTGfIfsCIop6ESnVBWzTZe1hLcTdSj7RUPIs97qBHlKfLxVNZotJ6
	wEVcDNGLAPWtekQOzkwDOxrICD2irDogfYGDam7q6UR/rTWGV2cCR7PbXNRHvJZyz1n7d4j7k5c
	YgroMnGjd2XwlpKQOJ0ubNceaJOhYPuOFJ0CtrDiJ171Gp/IIIMJO3sAE9KwSQXttJAo2yknoev
	0/WYafcj2Nu/fHhe5ShlKVt5r6P/d7uMNdWYjErsC0vwcPcMrK8UA8EhlV58HtghGmKkeDAfBm2
	ZW6nZmxMt39l4RM43LHjR7UphHSX+k6KRAKnkCl4XJwFuDNpdlkBpxes4cNso77AkBY9MQt/eln
	MO3bTlNPmjzgLA2FjMiZ/UuGHzxdGZmOgTg5We8UnWLtLeJlFhLddHe2cTf54jiPTGkuLuoRORu
	Lr2glC/RaWg65PSnjZDJGM11K05UVqTg/jpYjK1ZBgzTOthdj2Q9tfxHQxf3VjUNIRtIA8NyKju
	YLgEGKtOn7V+KWGLY05UnlK64jNC/rEyaUoS+Liz1HQCS69lboRXgMYC4NYMWDkE17ZJDLAsdZx
	CYajOlpoBtPSoCOrhoxLbx7gUh5QXO2hGytpx0TH3Pk2J1wPTFOIUarb9KRLVMEbYvIpWRgRw0W
	bPjVJY0dXBjrTpJFffKn0qkCUgchRtwk2g5/10jiXIaVcmE5SHt5yG3U2mRo=
X-Received: by 2002:a05:7300:f68d:b0:38a:4b1b:19e with SMTP id 5a478bee46e88-38a542fd011mr4015249eec.24.1797433672254;
        Wed, 16 Dec 2026 07:07:52 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a6622fc84sm273477eec.23.2026.12.16.07.07.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:07:51 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: jlayton@kernel.org
Cc: cel@kernel.org,
	alex.aring@gmail.com,
	viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	tytso@mit.edu,
	adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com,
	neil@brown.name,
	okorniev@redhat.com,
	dai.ngo@oracle.com,
	tom@talpey.com,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com,
	mjguzik@gmail.com,
	zhaogongyi@bytedance.com,
	hi@tychen.cc,
	linux-fsdevel@vger.kernel.org,
	linux-nfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dennylin0707@gmail.com
Subject: [PATCH v6 09/10] filelock: enlarge the shared delegation bloom filters
Date: Wed, 16 Dec 2026 15:07:29 +0000
Message-ID: <20261216150730.96063-10-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216150730.96063-1-dennylin0707@gmail.com>
References: <20261216150730.96063-1-dennylin0707@gmail.com>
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

The filters now receive recalls from F_SETDELEG as well as nfsd. With
256 bits per filter, unrelated inodes can be refused after a modest
number of recalls.

Grow each filter to 1024 bits and use three 10-bit slices of the 32-bit
hash as indices. This raises the two filters' combined size from
64 to 256 bytes without increasing the number of bit probes per lookup.

Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/locks.c | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/fs/locks.c b/fs/locks.c
index 1e7795a430d4..16c387fc9adc 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -1500,8 +1500,8 @@ static int posix_lock_inode_wait(struct inode *inode, struct file_lock *fl)
  * unless both are empty of course.  This results in delegations for a
  * given filehandle being blocked for between 30 and 60 seconds.
  *
- * Each filter is 256 bits.  We hash the filehandle to 32bit and use the
- * low 3 bytes as hash-table indices.
+ * Each filter is 1024 bits.  We hash the filehandle to 32bit and use the
+ * low 30 bits, 10 at a time, as hash-table indices.
  *
  * 'blocked_delegations_lock', which is always taken in block_delegations(),
  * is used to manage concurrent access.  Testing does not need the lock
@@ -1512,7 +1512,7 @@ static struct bloom_pair {
 	int	entries, old_entries;
 	time64_t swap_time;
 	int	new; /* index into 'set' */
-	DECLARE_BITMAP(set[2], 256);
+	DECLARE_BITMAP(set[2], 1024);
 } blocked_delegations;
 
 static void age_blocked_delegations(struct bloom_pair *bd)
@@ -1575,14 +1575,14 @@ static bool delegation_hash_blocked(u32 hash)
 		age_blocked_delegations(bd);
 		spin_unlock(&blocked_delegations_lock);
 	}
-	if (test_bit(hash&255, bd->set[0]) &&
-	    test_bit((hash>>8)&255, bd->set[0]) &&
-	    test_bit((hash>>16)&255, bd->set[0]))
+	if (test_bit(hash & 1023, bd->set[0]) &&
+	    test_bit((hash >> 10) & 1023, bd->set[0]) &&
+	    test_bit((hash >> 20) & 1023, bd->set[0]))
 		return true;
 
-	if (test_bit(hash&255, bd->set[1]) &&
-	    test_bit((hash>>8)&255, bd->set[1]) &&
-	    test_bit((hash>>16)&255, bd->set[1]))
+	if (test_bit(hash & 1023, bd->set[1]) &&
+	    test_bit((hash >> 10) & 1023, bd->set[1]) &&
+	    test_bit((hash >> 20) & 1023, bd->set[1]))
 		return true;
 
 	return false;
@@ -1621,9 +1621,9 @@ void block_delegations(u32 hash)
 
 	spin_lock(&blocked_delegations_lock);
 	age_blocked_delegations(bd);
-	__set_bit(hash&255, bd->set[bd->new]);
-	__set_bit((hash>>8)&255, bd->set[bd->new]);
-	__set_bit((hash>>16)&255, bd->set[bd->new]);
+	__set_bit(hash & 1023, bd->set[bd->new]);
+	__set_bit((hash >> 10) & 1023, bd->set[bd->new]);
+	__set_bit((hash >> 20) & 1023, bd->set[bd->new]);
 	if (bd->entries == 0)
 		bd->swap_time = ktime_get_seconds();
 	bd->entries += 1;
-- 
2.43.0

