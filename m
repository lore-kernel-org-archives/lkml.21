Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797561520;
	b=moBut2qcvcEKgA9lTRv9jX+DsCjsQftCpFI0fpNossFERSc80XlLwsOYtmdPBVMoQll0
	 4Z7ViQYXcO++mMOe3amn7GxkrlJjxzIoI+7NhEyV1tU6msqufXXziNyFTS+grEmUMS1PP
	 3eRiG1rwlQRddnhULtCF635UALBtBS8cyp5CwWTdMC8R170lxHDTzULFtiKwnyJEUb3NT
	 OUOVBKZwZAXrMXtomhqWi6Ewhr57lWE5maZRez82nnr19vft3wIMp0JJRRbjnXhsz32oh
	 vyURX6asBJEooYFlWK6eYIXnNPxxRY9siAiboMVSYCHsdp2D1tN35AfXL5srVwektEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797561520;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IsEmaSVDVQ7d3PcTYuFIeYXrKMkLD38L8Bq7HnbbG/E=;
	b=XLs0x9AnedICqUuVzKjY/uHkGoavObrH25+0z8r8pi0Gv5YQ+LqPM24mDdcRGRdkzOVN
	 Agt0PKxYVyVGmYTwhWoH3VqLCRxX6O6hGiQ+Heq+U67Om7GbE39+NrDHgdgLxjMH2mMlW
	 qVC7QiSGZKw96dSonRBR19iTO+KMld9lXTw1k+D4nSdpMLtHW40ey94SiOs5kAEn7QZoB
	 a1VTUOyTzELeC2H5kpyCAe/+s3kwP2BL5ULRJ1tR7JDCaggXep1Z3Y/ahpN6WJrnsvwor
	 EMo61Oy7lAJjRiEy2kJny1bxOOHtUu9H6/YXiaV/nOG0pBymOyrmrHAVzXxbNDUQ/Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0K6L6yfL;
	arc=none smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A264606A331
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:38:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A264606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0K6L6yfL
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-92446832f5cso11899516d6.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:38:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797561518; x=1798166318; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IsEmaSVDVQ7d3PcTYuFIeYXrKMkLD38L8Bq7HnbbG/E=;
        b=0K6L6yfLPwHUT0oUwFy9fmSpo7IEsL0XL1usrIeQlWiAiVVBnPMy7VE3D0/bUuc5UJ
         20W5wLyRVitY4Cb2xGoGglKY3E6F4BK7aYq22nFBasHg9hBc/e9W2gJO0gteBuVnm3J8
         sPtBz6zv9Rg8tIgRFULAppLU02V0tEhJOgIG3SmiiicwDFcNgwl2Wl8Ae8UagC+Wx+nu
         6bkzUSoPnOmv+ZICioZuUHUfY3bTwGIgr6P+M+yWQb9q6aTCvVOG8W5mV1HRsU6iLBI1
         9YUaml1uM/rbd5ZGuh0y0mzLnStjZf7Rh9A0Yrbej0yCOvEXAUwy9M/FMyJkQZVtPHQF
         Asrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797561518; x=1798166318;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IsEmaSVDVQ7d3PcTYuFIeYXrKMkLD38L8Bq7HnbbG/E=;
        b=U7vk1ILEjoPDqcY2r3UMe+b+tq3CxP0JHX92fwRcMLbCnRSYJpmDgLwCIePHdAKL0x
         VzqkJmw4kYFrg35INfBi2X/LqEkJx/dYRGcIW3bl/Btk7Ktc+pGN206OXrjZNqx7vQin
         QBXKqzXJ1mz0o5HOO8FjlRCZ2mlnTXoEUiUqyzJrbUtirQSZIg/3ZR6FCRq3ISu7VjaX
         4nR/f8r7jiZPLX9+CMJYfWB9bMl8mpGEzP5ac0hlFXfl5dr/t1ecPa6Qw2xs6aODFBji
         upv9VKKPpEPmWV757ejH/Tw6tPhe75qD8bWNUrgbEWuwgGLV67wTeSQ8Y3dLrTmPDYK0
         eHPQ==
X-Forwarded-Encrypted: i=1; AL+hErFbKBd15Z1oPeIJS5Br4bWKKih2uCelMev7YcAl9GjgusdD9jBb633nm8Jn+TvvUcvVVyd6ntntGISNenE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFvl99prX2yNygVvl6RsS7B3pVPOzu+1E4zq0lLUuHOauCOXZtv
	tEp/h9MmGs76vErDWViv90+7/iTEc3hKx7b0nybGuHKjMwXEvHTxFWxp
X-Gm-Gg: AZFdTZd+xRnfJ8FNgwBTKKCYmU2xURxu3TYsknZxamzfRyi2iYZHuWKwBo8aASUPDxj
	B/WCwDbcovFEv3yQm7pPi9x1EXd8bzql2TUcVx0nn4oEoMUOxquBxmSihAcYKwQM8P4ARso1FAX
	WGj2bS/P6fMqIOVVkCGYfIJqckTMfOtzheT2sm4OsR+H8GgOZipbexORNFE72u+aGqPu0FUVacr
	TfTfQ//2N1tsF3hpqj8sdUU1VAIwENbrxKiPfhfDRaR2PVqTqN9QRAttRNGTvRUmmYGDL4c8HUz
	Tu9ZDR1lmUHZA5BQTDPnbjpA7sENB8KmdjdWAfXueIwLEnDfUcs94kPIk7eg79wCdorxMMEBstl
	4br3uN4iUMn7Wiha7DVpuuM7LyTY9Mnhkk4gTGFb4Y6KWHBw6WNX01fMMHIrkJGmlPHwLccfjvk
	Lv9b2uq760SP6sUHtdVGI6gw/b0RUcCs+7h0kc8pRaQ6hqiiyAqoofL8B9UjYGV8b9ccJE39P7h
	YzDESHBKN72Xgz8/ADsDfDRZWguyw6SKcbzLfRybqjGKRkU1qdM+cD9WNqMOCIW27PHsfVYgWza
	M4+fBplBnnDWysPbIv/zLBHSp8J2SfnvZBYNqnbP9ycscbWxvve9ziPGhOCoA2SXXmm5upccWTD
	J2NbBB6aI+K8mk6yuI+XG8AyjMdI=
X-Received: by 2002:a05:6214:5183:b0:91c:6d30:7c2c with SMTP id 6a1803df08f44-924533a5a08mr81983896d6.52.1797561517911;
        Thu, 17 Dec 2026 18:38:37 -0800 (PST)
Received: from localhost.localdomain (dsl253-046-181.wdc1.dsl.speakeasy.net. [66.253.46.181])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357fa368sm60176526d6.17.2026.12.17.18.38.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 18:38:37 -0800 (PST)
From: Jingbo Fan <fanjingbo1@gmail.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	Thomas Graf <tgraf@suug.ch>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	linux-crypto@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] rhashtable: Serialize table publication with walker registration
Date: Fri, 18 Dec 2026 10:38:26 +0800
Message-Id: <20261218023826.81764-1-fanjingbo1@gmail.com>
X-Mailer: git-send-email 2.40.0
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

KCSAN reported a data race between rhashtable_walk_enter() and
rht_deferred_worker() while dumping an nf_tables set during a resize:

  BUG: KCSAN: data-race in rhashtable_walk_enter / rht_deferred_worker
  write (marked) to 0xffff888006df14f0 of 8 bytes by task 11 on cpu 0:
   rht_deferred_worker+0x1289/0x1860
  read to 0xffff888006df14f0 of 8 bytes by task 64 on cpu 3:
   rhashtable_walk_enter+0xa7/0x1b0
   nft_rhash_walk+0x152/0x630
   nf_tables_dump_set+0x7fe/0xbe0

rhashtable_walk_enter() reads ht->tbl using rcu_dereference_protected()
under ht->lock and adds the walker to the selected table's walker list.

However, rhashtable_rehash_table() publishes the new table before
acquiring ht->lock. This allows the pointer load in
rhashtable_walk_enter() to race with publication of the new table.

Move the publication into the existing ht->lock critical section that
invalidates walkers on the old table and queues its RCU callback. This
keeps ht->tbl stable while rhashtable_walk_enter() registers a walker,
while preserving RCU publication for lockless readers.

Tested in a 4-vCPU QEMU/KVM guest with KCSAN enabled:
CONFIG_TEST_RHASHTABLE (4 concurrent threads) passed, and 3/3 isolated
runs of 1,200 nf_tables set resize cycles with concurrent dumps (~173k
dumps total) triggered 0 rhashtable KCSAN reports (vs. 4/4 baseline
runs reproducing the race).

Fixes: c6ff5268293e ("rhashtable: Fix walker list corruption")
Cc: stable@vger.kernel.org
Signed-off-by: Jingbo Fan <fanjingbo1@gmail.com>
---
Note for net-next: netdev/net-next additionally sets old_tbl->dying = true
under ht->lock. When merging, keep that assignment immediately after the
new table publication inside the critical section.

The new rhashtable_flush_and_free() helper in net-next (4a8e2951642b) has
two similar publications outside ht->lock that will be addressed in a
separate net-next follow-up patch.

 lib/rhashtable.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/lib/rhashtable.c b/lib/rhashtable.c
index 500c45cd1..0713c6c67 100644
--- a/lib/rhashtable.c
+++ b/lib/rhashtable.c
@@ -346,10 +346,10 @@ static int rhashtable_rehash_table(struct rhashtable *ht)
 		cond_resched();
 	}
 
-	/* Publish the new table pointer. */
-	rcu_assign_pointer(ht->tbl, new_tbl);
-
 	spin_lock(&ht->lock);
+
+	/* Serialize publication with rhashtable_walk_enter(). */
+	rcu_assign_pointer(ht->tbl, new_tbl);
 	list_for_each_entry(walker, &old_tbl->walkers, list)
 		walker->tbl = NULL;
 
-- 
2.53.0

