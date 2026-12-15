Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322378;
	b=3REWghrytPotcV38Oc7pNSo3UlOeMZ/7y/4y/JGTMPa5TiWVk/b7x15+JwHW0vIgHjl2
	 mpZWEfU6XYVWJltDtc3vtz5Urs8wlR1BZO8g16KwoXG4CxusRRMzV46D6FUNSlK/xgSDQ
	 jC4yza4Vf9PD+vFPyJ8P7FjbRdU58W1hQrW0WXVPb9UdskMuoJnLspzOQc+zOE5moVwzv
	 5KD/duFePW/QsiLJMV56cqjQdCt8GzQjtndpiY+SusFROLJ/tcaTDeWfG1q6XoRB4fQca
	 AI+7y3BFXZfK7s5rT0YvDXm8+iVyEfPkqOI+mr4SGa0baDOnwmjHlUd56s2XE3rchEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322378;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=79BDhdGfAwfe/Bx5daL8URSbQUvMVJ52X2nPAhvWNN0=;
	b=Ra1BSnRX9OHlVYYrbuLZoh9ffgW0IJM8ZrNM0fJUwG3xiGmKN6sXZ5Q+4v4goxrA+vsZ
	 GXSvmoXvq2RaQMgAoFitI4kLRH2Uh7bScPlj6i1/LF45ZyXC1HPKZ5UbsBlqwGPrr1uRA
	 G7K9uhwgZ5/GqW5oPG/ocYqeNsmPRpT29Bm6mGgcOBa1rs+G2Bo1945SDhcxIYMzMe++X
	 4mCs04uZ03HiufFdbKuvWcq4ocgWGCVN+4/OCtyoUlMdYqbMpEky5iQlnKCz8aPLP/0od
	 LbgLmnTvUWnFgSOpFjosgTCCfvTOv6nXwK2W7eVhV3Qu8xq8/6iSIitQ3jGM6mjAWFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DQH+GLN+;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDB9860A3837
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:12:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDB9860A3837
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DQH+GLN+
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-386e226acaaso45179eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:12:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797322376; x=1797927176; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=79BDhdGfAwfe/Bx5daL8URSbQUvMVJ52X2nPAhvWNN0=;
        b=DQH+GLN+WbThNXhxERBxKyFZwHeycot9MmMRdDcJiIef0eta2EEvjXtErJ61stP4QZ
         /p5XHbt1KhpIp6t3gVYFXxIzH1rzqIhU+AKMAoz5FtLRbIJiAFelmf2KA3p/RGCUoKrB
         vSw4MUaTRnISv1o9rKOz98G8oZzFT6QWYb/q/ufalP2sNHJ1KCovEgUcM3lxk4TLd7iI
         GUtB+7hCDOD31mWSSUJzgo2T/XE/3EI5IpnVXMoM2nH6+C8BMrK3kdVtW35iZFNUgPzd
         8aR11fTFb1MSzfgsHtXPcoSqk1qY2jBiyHrzrBqYu6nYl3KA1e8NiuNchGRxuKHgVhzS
         dxFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322376; x=1797927176;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=79BDhdGfAwfe/Bx5daL8URSbQUvMVJ52X2nPAhvWNN0=;
        b=jPMdcERQxWJXnv+3HN6fCEF3bHmxjof4XFTN/CH7RhcMCJ8ws6CdTe1fGlq7pmbXYm
         ejD+ZiUkku7mnD5XYGNc9XRZSiDwzSjc+7STtJn6ywHWt0BB7+geyHzW/IyzuZh0zWdd
         kTb4TFK//u/IBXTA/zvx5GxrLBFCJOUAZL8tMxErg40bYU0m7w5CtMBY0fjyz3uUIgcK
         +yn8zmGhKNO/gcNZ9XrixJbR3Re9Rk1hVjMc6c+0HJKFQo4PQ1lwOR1ZQF3yIc1cluQG
         a4JajlM5zkz9mEjEq/nCV6y3ClDFmm0Dw3kmCNT7gaMDWFJfq7VcTy36Nq9SZvuajRmU
         Ss4g==
X-Forwarded-Encrypted: i=1; AL+hErGeP1HErarD/B85y1Xtjalcxp5grmDmHNTHA29F6w1tNe8NxRe7OvdqrKP2fSoLhooomP4lb0Z7KxVCrbs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCZ7hXRZ4z7jeyqegROJFn1JfRt+7pAhp7XEDgwyDQo3xQH1Ro
	ogvQRC1RTMG66lmuq8/KiV8ozlknlLUODgPvhw0xDRwcmkISGwlahmcu
X-Gm-Gg: AZFdTZeUYHQ7z+hYUYZ37Juisl8PW3V0QpB/LTUZwIehIsjskQ/tT3k4sLfo80moXfI
	hOO45IULte1LXj/Xmr7iwUR/n4GuNINGXRNqS5Q1Y0jMDRfW4ovOhCjRV69lSn/pJ/P1pqFvrLP
	0BT1vjGIkRhF67rFLpO1uvElcNkWxjjrX62H3S/M6KAHTKe+f1WUmSSdc6EhaV/IwuMbUkJXJnv
	w8MlBr5+9AyURBwCl4/Ze2a9IInu/tOmjrVQLRjcPbR9gi52rLP2qj3ABOHrkXixceiuJ8/oa0R
	XQEiBy07nuOJg+58Ued4mxVKtSzUmQa7p4x8gBhsL+Z+AZ6NZ3DM2oUHuh0VdQbl6WLtI3o6oSf
	dHVcuXzPNxy5cnGh58VVvYTKNtYOp7YWnrBgiOAXgcrnbL6YTcoFFys2my3Rc1mL2l2mSSc6Hja
	sDqLMR3JrEhjEvCMFPmwBRtZkuxB7TTUdDFN8mI5/b55jBxr18+EZ2rEdYQGnXDBlMsxIjowebk
	vvVuuu3efODbfkkc6D7xYegwN0vqjaaSLN3Aayk+wl32HdSHVsxy5b+G5wQToH02pDLS8nUT2NO
	63tNTcIoeEU1reger1EkBaH2kdWKoLOEFH/swNfTYGoR18zfavzsO/NZJ4PzxWjRkB4upBn2n7S
	1GYCdKIhsdtkK+/pNtk3W2NFSyROvWj5V7GNiTRYHJOIM/mB/6nfZ36rwZYjBUfWTKdZBadQa+r
	4VY907
X-Received: by 2002:a05:7301:9c95:b0:387:702a:f166 with SMTP id 5a478bee46e88-389fc949f5amr9807028eec.18.1797322376056;
        Tue, 15 Dec 2026 00:12:56 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm3340554eec.8.2026.12.15.00.12.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:12:55 -0800 (PST)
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
Subject: [PATCH v5 9/9] filelock: enlarge the shared delegation bloom filters
Date: Tue, 15 Dec 2026 08:12:31 +0000
Message-ID: <20261215081231.96219-10-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215081231.96219-1-dennylin0707@gmail.com>
References: <20261215081231.96219-1-dennylin0707@gmail.com>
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
index 6675aae2c105..e9de9830368a 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -1499,8 +1499,8 @@ static int posix_lock_inode_wait(struct inode *inode, struct file_lock *fl)
  * unless both are empty of course.  This results in delegations for a
  * given inode being blocked for between 30 and 60 seconds.
  *
- * Each filter is 256 bits.  We hash the inode to 32bit and use the
- * low 3 bytes as hash-table indices.
+ * Each filter is 1024 bits.  We hash the inode to 32bit and use the
+ * low 30 bits, 10 at a time, as hash-table indices.
  *
  * 'blocked_delegations_lock', which is always taken in block_delegations(),
  * is used to manage concurrent access.  Testing does not need the lock
@@ -1511,7 +1511,7 @@ static struct bloom_pair {
 	int	entries, old_entries;
 	time64_t swap_time;
 	int	new; /* index into 'set' */
-	DECLARE_BITMAP(set[2], 256);
+	DECLARE_BITMAP(set[2], 1024);
 } blocked_delegations;
 
 static void age_blocked_delegations(struct bloom_pair *bd)
@@ -1560,14 +1560,14 @@ static bool delegation_hash_blocked(u32 hash)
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
@@ -1604,9 +1604,9 @@ void block_delegations(u32 hash)
 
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

