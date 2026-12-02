Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181354;
	b=wlaOi8hAtFCOmbfhAcf2MhuXtElFQ8JTpX4eGrBhK6D2v8jONkYfoBlIivEl96vELU3F
	 mfh1kc8v2xUZLgyitYHW5Yt9GoA4Ls3mXjNK7EZ/Evg5LhHRnkQvL8VPHj2rbkPyQCWyK
	 WeJlYIkcLtD6H2Mb9fXnNIPY0FuJ03g6ycKCiqz9ZZ28RM4CFqRVtYxTiB0s4xdGW6s1E
	 vRI7xBp1sxivqWsCwc1YEBUnH0qaQ9YV2MEQQ2Mb2GulivFEYPJiZ1yC2U5UZAV3ZNhY9
	 3bPfreyYCYYpUs7hJR1icO8a9VFB7aB/pcrLmjQGw1o4QdKdTjai6GfcLdGQ2RfXgvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181354;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dsMOg04HCvvGHQ8TTJc5OfUZe9JCoJtmcuYMuIaaQJo=;
	b=hQ1GllSV70+uA55kNcHuNHzCod+EFphtiM71PNmYIAiWH4tAJiKH77Hj53+njMvNqJnO
	 3vWv4hW1wW+GcJTcgBeCt2SSCJUWtxfdNVpFTD0l2s/8ZxQjR5Ek94UkjoS0kJKzgxtKh
	 tsAKKbZT8aIchlS/7x+h1QkYdZB164r71qRa+pcLVMZ+t78yB/1VYFehoJQztHCRnwAX1
	 MsG80ZpjEEoNGyS5H5qxVY3WVlKLPHU1+QZlqjjs0wHoP4lP6mUEPkO+CvjhIj9ipG7t6
	 Dwqc89J3zeagu+iQmAPClDWcVKSRzMb4ZnUGSNixD7bfkAfhdtZTGYzL3zizSMh3yfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rRkowtHk;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11D9C606A334
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 03:15:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11D9C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rRkowtHk
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso153527285e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 19:15:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181352; x=1796786152; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dsMOg04HCvvGHQ8TTJc5OfUZe9JCoJtmcuYMuIaaQJo=;
        b=rRkowtHkji6yV8+GTv/AFyDKEXrXYr1AqbDuypCMHxfAtwx5bbLuUQdL5f82+TTy8/
         JUgL81PaWEVuOPZc2A+nNXyAh0+C4z6JadTlA/KB0Xsj3Ud1pZeWg12a29mhoe0pc3eG
         ePcdaLI+F1kt9cdHEpOkiVNrp1hnJBmbCYaHsHp+MWAQO5HerPCPhRCW693LFDxSUNtC
         G97Bh+9zFyc867d/zI9vcFViMr8N79QS/lBa6gfWxQYheMOacDzh7tbrscJmMKjVygR2
         eC6yxNaxtqMBDV8CkI6RtUfeQITVFGfEOGhYqTKC5cN0tymdGKHrJW8pGrdzHQZNL7E/
         l0lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181352; x=1796786152;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dsMOg04HCvvGHQ8TTJc5OfUZe9JCoJtmcuYMuIaaQJo=;
        b=kP++Tq0+Jb3nADGQhNXxU5+ORhFGYnd9YO0eFJRuKL9dj3HNhfDWpvbf+R3qUSOYjU
         mqgXLTkmUqQgAYlf26f8RQBw56Lo8K0pV4bFbyVrA5VKInQvN+oWXKGX9d3v9VcCX1g4
         dashEf4UR1+03gHzi7h4uB1suFc/nBH3OPWMjHQ2nbw/tqff151DHshoivJAA6UnBgjk
         0thfK2+1CONSl260DhSXi0sZJAr9ITNoj+Z9dltwOinpWnqY3DwiUlnmuTtRB3khdz3m
         43pfHeKMOw9GxW5+7TX+78Q6XQQAUTMvLoTmYXUeztSFtKjjOWgMjdYSFtuvW2egVWiO
         ZovQ==
X-Gm-Message-State: APuU4Z+e5HhlgYISKNwaOIzVYSpkYUnfCveZOMN2lhyr/sVUoR5ySc6h
	IsnPzHi7UVopBbnpIBh7ZyyZNMJ15KDFqa+e/HWlrNMoKFDpUfa7sIgwY8zYax/gDeaXtW1j
X-Gm-Gg: AZFdTZdIk7Z4rwcMlnBzk5rWGvOacYXdTMQbnSi62OBVHGH5fldXjtFi727sF31T2iX
	xoYXn41RiClRo+KbZfGHEgEljHNaj0l42uhFlx6Ge0Mbik+7UerndJ3gwU5eiPxcvS4K6lWB/ih
	qX22kIgZS8rExZY6sn4BMiZbIbrY9lEoR89xh8+B39CeV3XQLebFAnb3eQ/pUD8xJ/2xHB4NSoY
	oBrps/8VegJk63WFK8Zyk3uGlBPzn9jGuFG1JMiFwal7S5mp4jY/OrL3XpIld1Eciee6QImLxOK
	SCj/CMvuDlLOKYXDIIPpme1DjeCOwR2NbqRMmMjh1pTWKVGlhcoVtYG/ZpFSYu4XDweHvG9M5UO
	/NRJKjGxoeB4xgKzbxDZcd+5/NW8wIhlUndoiqtMXKYv04GpAe6RcJqnrqtui1BA6twwgB3e5Rf
	fg/VKLB4Df6gZTLKeFuWfuu2WHbTE1GLEzPyDmEQLFdrt9FcpvSDQ22oMV3BDdLQP7JXXF/ZaE9
	yIekpOAkVC1kQ2zMWSLfXRSKOpPjlvrotD7xCPVUHE7rZ9TbLBxYorHd/dT8d4HndtuZbOXXROi
	6pv5jDHrsRmEIvVy1egfIg5cZ+2iKX43Eh9SGA==
X-Received: by 2002:a05:600c:8b83:b0:4a3:59c9:a747 with SMTP id 5b1f17b1804b1-4bb8880642cmr733921005e9.17.1796181352425;
        Tue, 01 Dec 2026 19:15:52 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb4341sm73334766f8f.4.2026.12.01.19.15.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:15:51 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	Ryusuke Konishi <konishi.ryusuke@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	linux-nilfs@vger.kernel.org
Subject: [RFC PATCH v2 06/22] nilfs2: Test PAGE_SIZE at run time in the rec_len conversions
Date: Wed,  2 Dec 2026 03:15:09 +0000
Message-ID: <20261202031533.1665444-7-ericcurtin17@gmail.com>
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
constant, so it cannot be used in #if.

Replace the #if (PAGE_SIZE >= 65536) blocks in nilfs_rec_len_from_disk()
and nilfs_rec_len_to_disk() with ordinary C conditions. The compiler
still removes the dead code when PAGE_SIZE is constant.

No functional change for compile-time page sizes.

Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 fs/nilfs2/dir.c | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/fs/nilfs2/dir.c b/fs/nilfs2/dir.c
index 7686ca9228fc..afc05387f946 100644
--- a/fs/nilfs2/dir.c
+++ b/fs/nilfs2/dir.c
@@ -38,21 +38,19 @@ static inline unsigned int nilfs_rec_len_from_disk(__le16 dlen)
 {
 	unsigned int len = le16_to_cpu(dlen);
 
-#if (PAGE_SIZE >= 65536)
-	if (len == NILFS_MAX_REC_LEN)
+	if (PAGE_SIZE >= 65536 && len == NILFS_MAX_REC_LEN)
 		return 1 << 16;
-#endif
 	return len;
 }
 
 static inline __le16 nilfs_rec_len_to_disk(unsigned int len)
 {
-#if (PAGE_SIZE >= 65536)
-	if (len == (1 << 16))
-		return cpu_to_le16(NILFS_MAX_REC_LEN);
+	if (PAGE_SIZE >= 65536) {
+		if (len == (1 << 16))
+			return cpu_to_le16(NILFS_MAX_REC_LEN);
 
-	BUG_ON(len > (1 << 16));
-#endif
+		BUG_ON(len > (1 << 16));
+	}
 	return cpu_to_le16(len);
 }
 
