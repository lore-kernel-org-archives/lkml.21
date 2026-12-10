Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796923044;
	b=ahv7kh03Ql2XC2G09Z0r5PJ7vhmoZ/bjFXIb8QJV5LeLoB+XExK/K9K/oYe8FtHDQZtQ
	 2YZp+FaTwPmdPvuq+FNAjECMXT6ZteBT38lQled+PgvKD5aFsW2645fnD41Qd06GCvgjC
	 gq4O4UVQx8gQkIp/7XeEjtjZL3hnkyZ+r+Rtt13iTDgSdvKisQWlcvT/tXIXo96Cm2tCT
	 6pmBjZ9SGjLyqmDB5NW+P4uF6q7aTitKXKAEWV04U0FF0EPwltWuBFCB0UkJ7D1niEbRe
	 wI0qF1fE0QOsBPc2qyySk7obzwRbfiIH8/+LdkOwsdD3ph0kb8Xv2tCjiQStJCEI1TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796923044;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=iJt9qeEX+9+fSKaG2alg1+f66iJuSu6Wxoq0cSLtDRQ=;
	b=kFySivnWWP4YV2g/R6jKokAg0BQopaTsc5h9bOpGGNFlimdkEUTggtu1O/iJuJsFukwT
	 0sBpSjXzIgTlAc0xdG30PVfs1G8asOCo8YmjfPnBvgrgi+Ihgm3I1i8MoC1WZ5YR9IwmI
	 8OV7dBgB/1n0BZzl1kZhgAEys2SOa8hgI6lSMKxn8YL627Lrk56EmQOnm+haF5Ktc+c4g
	 hT1XmiOFpM0f6hdYgew5oWF9d+flcXzu/H2iTz7do/2yasmWwGadszy5ZVAgdSOYKfW5w
	 dUYTGR5vfM25thTCIgXp8AlkSf0IbVEQvG5MdV/RiLcMOyBoNwasZuvfwJFjY4RnRsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FzE5Nyna;
	arc=none smtp.remote-ip=74.125.227.128
Received: from mail-pj2-f0.google.com (mail-pj2-f0.google.com [74.125.227.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1005E606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:17:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1005E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FzE5Nyna
Received: by mail-pj2-f0.google.com with SMTP id d9443c01a7336-2f14313e64eso10740795ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:17:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796923043; x=1797527843; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=iJt9qeEX+9+fSKaG2alg1+f66iJuSu6Wxoq0cSLtDRQ=;
        b=FzE5NynaQyLtlTEDuYBfQw3xHmppOpCeGMXQt+ZjOT2HNUFM1x2+nqT/+zmmtngOXN
         bXKvE7iZUFy7Bo1XNDM+Yf7YqAeBvleb4eHaghH7o0S9rCRINtNxgsydNqQ2eRPZvBVR
         DtvY5ImDPFHuZ//vzJtUF6KU4tr2HPmz00BzW54DF7bBMq6HDn1fNaxD5BUy+UrFEt07
         Y6g/rqYajEZBNwpKSfjcR0bRaMqReQXDLNjLqBSIRJ5Ij8cVzYV7JFW88jhVre43SYos
         /6QcLUUIpkebGGOsC1FurV1xio3YWBKjEusL8/L2h4mpLAcKzpcq6lzhjni3Awdy/GL8
         HaWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796923043; x=1797527843;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=iJt9qeEX+9+fSKaG2alg1+f66iJuSu6Wxoq0cSLtDRQ=;
        b=ShntZzIZe9VJmb1fPhkR1peV9N5hr3wyfeJDTtqv6f4/bDG0EIhumG3Z/XJ7M86wk1
         EZQpPCg3iYzEW4RewNsHY0YqJe7PGu3eSX1iP2b2kQdJVGMfNIW1ddPqOwUyn9sdZjGw
         UW1fp4Ew0vEpAwVCn4UVev62ZKFf/1ztovWMbQbHZnSRu0TODxy6u90wCGBV1lw5YrMy
         b9JgqJ7Ybby34yoNkJESxq1JJviqItM3VGUflEewnoarPsWhBDJ+k6W7+Ttqjwh+DJx0
         GLDsgWN1D+zlKVhVTbLdKaU8CoNlJnIC4HyUmoYXLlDsNKjY6kBGZJjlM78HK6QXs87D
         4k/A==
X-Forwarded-Encrypted: i=1; AL+hErEmi+abilB95S3xZ8uWd4NJmEyrUZToSUfooazHS8t6mKXwuNL8NAI8px3Au2Z747bVPcUQW5KQLfuOkdM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFAgwEfrAb66DWEQhNxMQpkoM2YKsjLb/iziCFnnD7J/+smvAyY
	GXQIUw1xe7p3CFaeJUMWUipBWzoIUXi3ldQP0Img8OlBNIv5u0gClwtJ
X-Gm-Gg: AZFdTZfPYyYiMlN4Ed7tc77e1lfqbhDjgO6iapF7Uxhh0ze8QeLWJ/i9JPgBqRQ1jm/
	dlza+XUeZ56xVbJqGPG8O1/PavU2uZyYZUuT3CgJmsw5jKkBrdWNfT1JvuP3mzXlANfgt0KVSbr
	HzJy6mSt7/c5RJNTxmuXERDb7Iwrymb2a1LOJEuRSphiMDSVRHRR0iFc1zewOE2Bp5/exVpPhAh
	xtmAQh85h6ZaHaeqTItY5jC4jHT5nQAOCyZeaMCvLaq9vYQ8xCp4+QgcAWi3K7I52V6kxTiXc3+
	izeRio6AeN61XzNJeZkY0W4syXuFzwO+rkMqdbHu66+w4N0HQLBZcz4mh50SihQda1PTS1FA6C1
	J7SJ/tFKomnJmqyXXdzFZ6bTdE19UPLmIJPkahNnwPMeeZ1iVuokg9QsSxhk8Azd6qmh/zFTUoL
	/pUHcyEQsqr9Q9TpnLP0+MhM5w/1ccD/7FqRpjKXTVwNjyuHZTgWcZOR+vZEVYZF6j+WMLXSbcv
	Mly3PyVnBlr8uZr5imSXBYLvupSn6jfPKxDpsCAF3Oa9vOahtCXxjce8nWbeYiyB5UcSVGxFOWW
	04C0pxPrsvamCC2bpj00XXhBIyJGOKITM6Lv0oSD45PFGcGGBeg1yM4YC7lNXAQXisLKr4c/vOV
	1YaFnYfO/bYwti3aIgwHYST4XUNXSnzF2qgNChfpBlnvAIVS17Sy9pOA2RpfMQBv/8/Lfx9Tx
X-Received: by 2002:a17:902:c950:b0:2f0:3647:6224 with SMTP id d9443c01a7336-2f47bb161a8mr432145ad.61.1796923043104;
        Thu, 10 Dec 2026 09:17:23 -0800 (PST)
Received: from [192.168.50.20] (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f3b31sm43461625ad.60.2026.12.10.09.17.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 09:17:22 -0800 (PST)
From: Aveline Noir <jm5905938@gmail.com>
Date: Fri, 11 Dec 2026 04:10:25 +1100
Subject: [PATCH] mm/mglru: clear the idle flag on explicit folio accesses
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-mm-mglru-clear-idle-v1-1-935825d3a967@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2NSw7CMAxEr1J5jUUT8b8KYuGkbhvUBGQ3CKnq3
 UmA5RvPPC+gLIEVLs0Cwq+g4ZEKmE0DfqQ0MIauMNjWHow1LcaIcZgko5+YpFwnRmt2vTsZOu+
 PHZTlU7gP76/1evuxZndnP1dVbThSRieU/FijGLc56Uyuyv6fYF0/9fqESZ4AAAA=
X-Change-ID: 20261210-mm-mglru-clear-idle-214fb81a957d
To: Andrew Morton <akpm@linux-foundation.org>
Cc: "Jan Alexander Steffens (heftig)" <heftig@archlinux.org>, 
 Mike Rapoport <rppt@kernel.org>, 
 Oleksandr Natalenko <oleksandr@natalenko.name>, 
 David Hildenbrand <david@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
 Kairui Song <kasong@tencent.com>, Wei Xu <weixugc@google.com>, 
 damon@lists.linux.dev, Suleiman Souhlal <suleiman@google.com>, 
 Baoquan He <baoquan.he@linux.dev>, Michal Hocko <mhocko@suse.com>, 
 Yu Zhao <yuzhao@google.com>, Shakeel Butt <shakeel.butt@linux.dev>, 
 linux-mm@kvack.org, "Liam R. Howlett" <liam@infradead.org>, 
 SJ Park <sj@kernel.org>, Brian Geffon <bgeffon@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, linux-kernel@vger.kernel.org, 
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Steven Barrett <steven@liquorix.net>, Vlastimil Babka <vbabka@kernel.org>, 
 Barry Song <baohua@kernel.org>
X-Mailer: b4 0.16.0

With MGLRU, folio_mark_accessed() returns right after updating the LRU
refs and never clears the idle flag. A buffered read of an unmapped
file folio leaves no young PTE either, so page idle tracking and DAMON
paddr monitoring miss the access.

Fall through to the existing idle clear for MGLRU as well.

Fixes: ac35a4902374 ("mm: multi-gen LRU: minimal implementation")
Signed-off-by: Aveline Noir <jm5905938@gmail.com>
---
Depends on MGLRU-FG v9 in mm-unstable.
---
 mm/folio.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/mm/folio.c b/mm/folio.c
index 367627e85b31..3b6ca2b20d1c 100644
--- a/mm/folio.c
+++ b/mm/folio.c
@@ -396,10 +396,7 @@ void folio_mark_accessed(struct folio *folio)
 	if (lru_gen_enabled()) {
 		if (!folio_test_unevictable(folio))
 			folio_inc_lru_refs(folio, 0);
-		return;
-	}
-
-	if (!folio_test_referenced(folio)) {
+	} else if (!folio_test_referenced(folio)) {
 		folio_inc_lru_refs_fast(folio);
 	} else if (folio_test_unevictable(folio)) {
 		/*

---
base-commit: bdfd830645466a1dce3e4e628132e6d3476bda08
change-id: 20261210-mm-mglru-clear-idle-214fb81a957d

-- 
Aveline Noir <jm5905938@gmail.com>

