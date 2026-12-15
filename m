Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322371;
	b=nVU0UhlwXG0qykjwW/8oc1YiuLw2l8s9tbs9jWsaj1E1IEKURFt6eT/8tkc1KWvQgmbu
	 ljfS4QU9GbB3jKY+M8ro5/TIC4l0TKOILWh20zkQw8Jv+VisggXRMyW2TR6PzKsostt5w
	 NJWiVNpHRxavmVHp+JKx8DUOC1mB1Eo/g8k01a8UZCKRNzI53KpflbSsIjBDVhQF6lhVr
	 6tXhWs3m1E00UJQaZ/jQjXAHuuL8iHm6v72BGChT3YNHgc6VcA2h78IB22Zgvv3qOPI4O
	 utS8EG8J336yyllatU8PkqbhNdu7+6f2gDowdUfTJ37xrc6bOl+/yxjuZBjrYhS067A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322371;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2gmd+6Rqml973Af8ddaWW2LCdO4nAjPaCHZ9cZQLFcI=;
	b=DFiysGAtgSnaBi9j89y/jBvqjiotwcKD9qgtjPPX5SXPPnYCwj/pHhLI/SIxhQviPvhp
	 zH00xzch2hKB5RiajfrGftTcP7E42vdafqB8cdL6HUEYtTYrHT4gG2vklsX9TjGPrZDh0
	 hvEokYSyx539ivDJzVzX231XHNAN9pa/oh/ovw2FKfd9zk9/KtJ72Y/pcjQxsvX1dLG8k
	 nH7MucI9jvlnxfwUhMeWXGNlAbTItKHu6wwEcxuN0ypfBjyXC2J7HgYJym1nex67iNuUC
	 8vPVCoMzupoCtfft4XfzktX/UOz4+JvtucGy4DB/5q/iTAJvxPSh8ndofASoLt6SAhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o2nMS0kH;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C74DD606A32D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:12:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C74DD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o2nMS0kH
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-36a6ce64b95so102842eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:12:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797322368; x=1797927168; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2gmd+6Rqml973Af8ddaWW2LCdO4nAjPaCHZ9cZQLFcI=;
        b=o2nMS0kHgeSJgzqdtax052dBvbcW/u2qu2VSEwC88gL+YGaOpoRpDsohF6CDrCWH/p
         adxfbcCUVKAMgu525g0k1KDJdTeTpImCgAOSIakq1/YaQQ88gkGoJ1qxr1+60fnmYzgY
         j/kL0jAJq7n6tyldZnmJ0I2lBb8dHiZKf3I7ANdREp8OMkyyAoUmvjjIz2vGulJZGIOW
         UfA+7d1k4C4MqzgLrWXQSsX7Q7ytKj3MC/pYONlyJh2hEtPQ2+S2fnj47xVQ99W1kcnD
         PAxtO+/OlxFJRmfYxdrERd3ETYZKycMPMrLmy7dyYYG64PpXLoRDXsp9Az9J89g5jTPZ
         4jMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322368; x=1797927168;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2gmd+6Rqml973Af8ddaWW2LCdO4nAjPaCHZ9cZQLFcI=;
        b=IPUBAzAn2PPhAl9a+3qwKWXhxRP934rWrz+H9ZDv7Mf4KMD7gaHDrYTAYZ9mjs7VCU
         h43jskb/8CXb0C1MbPLoOW7twEyyxqInCXsnUzdTRtZvSFrdwarwVECOYh2lIpSF/6bg
         9dr9+v8f65P21Tf3RZxmgKsu8ipV1Ibfl0dCIYdVUTDz27FltvzasG2m1pWMGt3jZ0Tl
         iL3oXWx/CpKI+oxQspV+jtf0Lyl1hLZDtC94fwGAcfcJ8Vym91lEhzkALtH+GtTMCVRW
         FvRha0/UzJOPOXIpZ4HzO+GNFp8/OFRTgtxD2Djg1KCtPAMvvU8WStmERYpuO8sXIAWG
         jZ1g==
X-Forwarded-Encrypted: i=1; AL+hErEmAkdCdkMv62rpYuWRYcNuN7z09aZHAqXgxjaQNFlbHqH1uiP3+Gu4RL7rmRb07VS2QSn2/2i82Bohcwk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBBRb3ap41seYTwxx0f0kVxeW1pyJD2haHKlUJ3Meta86EC1Sh
	7/gaO0zeBYHH9EVD0QQjSNBwTQ4fIF22JWLHJvjzEGwaYKQBBv92jd0y
X-Gm-Gg: AZFdTZegHd4IbGt4YTh0Lbx2nMVODjH2KB/vSoSgFpXbAxLmWFXv2XqyeN8J3emQg5C
	gIRvohE4Hgx0FoYNOG6fA/uW4+XDtyzFfc9NWj233WTczo5vFnxstO6h4jMlgmqi/lAjnMYYKWc
	O4KAv9IZ5WVQApM6Fc1Am8W98Wl/n2MFoJTH5Ec9c/N9DW0O1LrT5cGi18dOk4uWnK0tGcLalfb
	dRFDnpuho9tKgZuMGyXoxKfgUNRuSQrN85aI+SHluh53qM2JC75jOeQdPCPFY7uvfzB6qFmKbND
	AJgN74xJvtJp/gFoIao1q+CRmz1KqQ2t5lozNINihhuwGcYEoTFpkxho/cm+jij8EjuHyCM5cU3
	rn7otdkm3sfBA/3opqbU4Lsieo9jtwinqDU4R2VijcVwdR0dzaGbH8VYrkTzhznDbaNDFvE18JG
	K3bLUT4eqgA1R1vRHOQ9FhMG5FjD8uES2I/uzNEgIU0w7l8AlfD6FWqPsSxhXQp5bI6q6T6sasF
	8UrcGNGG+KfutT97z33R62f7EueGjkEsvJDf5gnBv3JqHobEsDymbou+BtmAiW8LvrbYdEg/8Vz
	O6xSMEZ3Sxnv7jY7+3w5FphDkOGp8i4NJDin/LMEdbGpZSOGkakAaHDbhfv3Xegskh/pEIDGhOj
	XM6o4ULCXxE4vhTbBN784x+f74u00MARQs77l+qGJGT4CGLNXhsBllwFuRcYEt6GsON8tqGOncf
	4G8Z7J
X-Received: by 2002:a05:7301:578f:b0:387:4ed9:405f with SMTP id 5a478bee46e88-389fc961ba1mr10401905eec.24.1797322367763;
        Tue, 15 Dec 2026 00:12:47 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm3340554eec.8.2026.12.15.00.12.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:12:47 -0800 (PST)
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
Subject: [PATCH v5 2/9] filelock: age delegation bloom filters by elapsed time
Date: Tue, 15 Dec 2026 08:12:24 +0000
Message-ID: <20261215081231.96219-3-dennylin0707@gmail.com>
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
index 2030f1b5f994..3435f012195b 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -1514,6 +1514,24 @@ static struct bloom_pair {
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
@@ -1539,14 +1557,7 @@ static bool delegation_hash_blocked(u32 hash)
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
@@ -1589,6 +1600,7 @@ void block_delegations(u32 hash)
 	struct bloom_pair *bd = &blocked_delegations;
 
 	spin_lock(&blocked_delegations_lock);
+	age_blocked_delegations(bd);
 	__set_bit(hash&255, bd->set[bd->new]);
 	__set_bit((hash>>8)&255, bd->set[bd->new]);
 	__set_bit((hash>>16)&255, bd->set[bd->new]);
-- 
2.43.0

