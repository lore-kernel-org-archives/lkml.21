Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590647;
	b=w7j4DKdcRB5oqWmZEyPb0mD77HiZbp6ebmAV/SYIIn+q5OU3EMqJX4LZYx3B851B+pDL
	 j0T635c4dM0qBcbacabJr48zoE3VkmxXh6DTkCI+4Xhs6PJE2gzhXdAj/ehidRhw2xgeU
	 KZmpMIy6u6RnDoNP92UiaEW3umNd2K6awW9H4BNBGeO88YFno5f1mYibZ6Zin1dmCXin1
	 EfdBlHcAf324KB4BbrNpJJWnqpgAS6mi1Wd6+POSeLsXvb1KqPFu24YNuX7Irsm3+T/yU
	 qXnZYpbyMKHbArOPwDhqfWCG6C+hWAElnCb9UIlcuNJEy9PNCiPeao6LOnYOwElMmKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590647;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4v3iq0uTqWrgmg5/pa3SzIzPtQUNYMnz0RQPm7UnQqM=;
	b=fx7yGnsWu6L4asopXnjmoddXMsQFjBTPAa1fhtT9UINqTDoQsHC5rgkdq0JokYuzky1j
	 uKtVCdn8uYlJu97nMT8k/IRp0uaKpouVDwrBCG6ujl1Scg5U48Iim+xmsnJE5xImgtvwQ
	 9PrbiBHXYc1FECOAy9D8D6h0pHjkhEC0bS6aRJFgHXXZj0JjRZ3dYqaSgwVGVi0nKc710
	 XLsXtztYHIEHpRkF32oADT2AioE9cEs+EqR6PO2YbYix+3j923p64RWDBvW7zL/cZ4WO6
	 AoPnpd8bp6/+JrJRxRSoXn/o5B89kwdZFXKvFNJUmQuDxkBti3Jfx1S0/CARmlNGSkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kOmfq2OG;
	arc=none smtp.remote-ip=74.125.229.5
Received: from mail-dy2-f5.google.com (mail-dy2-f5.google.com [74.125.229.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29E22606A696
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:44:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29E22606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kOmfq2OG
Received: by mail-dy2-f5.google.com with SMTP id 5a478bee46e88-386a9c93b4eso1074836eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:44:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797590646; x=1798195446; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4v3iq0uTqWrgmg5/pa3SzIzPtQUNYMnz0RQPm7UnQqM=;
        b=kOmfq2OGOCAdHWEBjDeVk034lQqKL/WZqrLhhAsGP9gZ/tQTmh6VbCejxkErNJgiph
         WaYZiv20XQspBDWJGXIVXLLlGOzlT6qjnrTJ/LvjZxxPyzpMwoEbzTzwHWHQVKam7j3e
         p9pC87FaRGTZ6EMHJPQKGCKSiW5EgdwEPdU58/+JD1quxR64r+h4wMN/rOVFNVSh0oyz
         iRxIf7FGZtPJL3RAo3/xZ0dcKf4nTiwdQcTR6YLA/EmOTZzFSfWV7v5KdaWBxFvro3zk
         X4fBU/YPfogvW8mOqFm+ZHYVS6s5XiGDSgf89Wj8Q9GbjjT43A1kNGi/5yGlpHL5YkyK
         5XvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590646; x=1798195446;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4v3iq0uTqWrgmg5/pa3SzIzPtQUNYMnz0RQPm7UnQqM=;
        b=tCT9VbH5yv2Rx/48nJrWDVvkKkcS6kFkZuEov0+sRFDJwRzLnJjSycKdgGywrRUCX1
         CiJwn0f//3sM7WrvnI/J0mPB9EvYVhOFf9saf7pKqaNWqEycrd4pmhOauHhlrMY0tGdA
         T4ueDBKGGJavD9XpHwSiBP2kIInmir09CFqTlwTQpSkMpWhaG+CV5V8dhM6UxvrvxjP6
         cjMyYqv7BEFb17hbzrm6GejaVmfaeuIP/yOxqZTr1w0eUyPf4zz9hqxJB+0feZNwhWlN
         ea0Ekj4b2KpShvPpdnoOMv9T74wqOu60Lh4OrhlXO9DHwDj2Eu3vaInItA7nB+0wbBzX
         CkqA==
X-Forwarded-Encrypted: i=1; AL+hErGrBnw/wVAbxcpdwBRf8S22NY74Dp4xJ+NW+GzYFEX6zB94WhhdUWnor1tdndjXIui4RumXVLhDpaEvoCM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHroi2lzI0qLNetUqp7fcw5l4VPqXFfoTPzGnR//424Cu2NwUQ2
	zqTG1bqhSGb/5kUJndKDLAEwAiMXQxDMLDvVkUNtha2mon5PPgqoKCUu
X-Gm-Gg: AZFdTZd+Ald93HINQ4h1hO2EL+qLFlwXH1VUMUP8PQvvSYDu5L3upeqDaSEpyLSnY0u
	+hUK0zGt4zyMDY9DAjwSMObt0Cyxg8WVeFaHfZ2dqeZknfklQ64L40SY1cMI8wZE53WhUk6lh7U
	A0q45fBcBMmo9wna//iIXzZsxECacLTiAyqAlrtbstXiUnHJl27XjBVjqYMXddSJ2Cny9vOcigR
	on0J3trPa9HVotrx8MJo1Ox5GcxGI5mc2dxXsOW3obgh00gcIF00bkr2Nfy2wslL6rbN+vDq98B
	lBih+A90f2mIAjAcn5NjT9xlqEC4+xsWejBONoUBj6uZVdi7EzAEX5Sjo4qSMawAm2Mf2pEuzZQ
	FipSpZ4vSP5V6Gcm0Pu0jZ7ES53RCxArVLWZmjRlLqaNxwq6WExa1s7U14kzOhKUxt+hfISPEoN
	GaHzZUPryBjGNcoDDNSe5+bTCMHsIGlVXiAlNSNMEDZd10FsBxDpyuYs9zAEyCsy8taTFYC1Czd
	Jpb00JSVN3tJuNnHDdoHScl/ZE0O362cC9j6I1kQIYP55YGmwfkkC3V754XksP2RlMJ5iS0lGF1
	lhe9PvtJnpiWURQHJ9t1kV7Hh3sQ6/UFna+d4kI7JoPLinrMX1N0/dToEL6kCWbKlj7WEQ+O0c9
	Vn+iACunrjMNlxQFMPuwQZyKEezyReapM4TwlxOsm+L81uf7vJgrFjBChiEI7
X-Received: by 2002:a05:7300:7b91:b0:386:b4a1:d92a with SMTP id 5a478bee46e88-38a721ec95dmr6798544eec.1.1797590646140;
        Fri, 18 Dec 2026 02:44:06 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a58a6dfcesm21884803eec.18.2026.12.18.02.44.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:44:05 -0800 (PST)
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
Subject: [PATCH v7 02/10] filelock: age delegation bloom filters by elapsed time
Date: Fri, 18 Dec 2026 10:43:47 +0000
Message-ID: <20261218104355.47010-3-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218104355.47010-1-dennylin0707@gmail.com>
References: <20261218104355.47010-1-dennylin0707@gmail.com>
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

The filters inherited from nfsd are swapped only once on the next
lookup after a quiet period, and swap_time is reset to the current
time. If more than two 30-second periods have passed, entries can
remain set longer than intended.

Age the filters on both lookup and insertion. Swap the filters after
more than 30 seconds; after more than 60 seconds, clear both. Advance
swap_time by one period when swapping, so a delayed lookup does not
restart the interval.

Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/locks.c | 28 ++++++++++++++++++++--------
 1 file changed, 20 insertions(+), 8 deletions(-)

diff --git a/fs/locks.c b/fs/locks.c
index af00c9f6ccc9..502d2ce2b35a 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -1515,6 +1515,24 @@ static struct bloom_pair {
 	DECLARE_BITMAP(set[2], 256);
 } blocked_delegations;
 
+static void age_blocked_delegations(struct bloom_pair *bd)
+{
+	time64_t age = ktime_get_seconds() - bd->swap_time;
+
+	if (age > 60) {
+		bd->entries = 0;
+		bd->old_entries = 0;
+		memset(bd->set, 0, sizeof(bd->set));
+	} else if (age > 30) {
+		bd->entries -= bd->old_entries;
+		bd->old_entries = bd->entries;
+		bd->new = 1 - bd->new;
+		memset(bd->set[bd->new], 0,
+		       sizeof(bd->set[0]));
+		bd->swap_time += 30;
+	}
+}
+
 /**
  * delegation_hash - return the key of an inode in the delegation filters
  * @inode: inode to get the key of
@@ -1564,14 +1582,7 @@ bool delegation_blocked(u32 hash)
 		return false;
 	if (ktime_get_seconds() - bd->swap_time > 30) {
 		spin_lock(&blocked_delegations_lock);
-		if (ktime_get_seconds() - bd->swap_time > 30) {
-			bd->entries -= bd->old_entries;
-			bd->old_entries = bd->entries;
-			bd->new = 1-bd->new;
-			memset(bd->set[bd->new], 0,
-			       sizeof(bd->set[0]));
-			bd->swap_time = ktime_get_seconds();
-		}
+		age_blocked_delegations(bd);
 		spin_unlock(&blocked_delegations_lock);
 	}
 	if (test_bit(hash&255, bd->set[0]) &&
@@ -1600,6 +1611,7 @@ void block_delegations(u32 hash)
 	struct bloom_pair *bd = &blocked_delegations;
 
 	spin_lock(&blocked_delegations_lock);
+	age_blocked_delegations(bd);
 	__set_bit(hash&255, bd->set[bd->new]);
 	__set_bit((hash>>8)&255, bd->set[bd->new]);
 	__set_bit((hash>>16)&255, bd->set[bd->new]);
-- 
2.43.0

