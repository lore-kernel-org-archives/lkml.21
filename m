Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869713;
	b=u5iol6h6UH2Cxj63uqHOcYLUYmtjpLjqCkO23kh0i9G1UlVfnngwG8hH55DjNl9nUrGD
	 wTt59oz3jHhvPNlpUk/tgrqVvW6GgA0NguB+A7uDmUWVwAVHcBkqrGKBnLpa7UdkrHt1+
	 g3ntXq1bLHV0D6ort3+VFTQJkCHVngDJnwFnJmIXkY10P4SyUmeLbTnFErWEL2cKuTe2n
	 iYeF69sxDakscp6Mhrn3DF6LcnPEDwC8BLOqNIyKY2JGDtlmqnmhlix7X+Oupikhi+REr
	 nbiVOdVurx9RF+bfRSrpX9pViqK0KgO9JKzDCE8AOeyz+QZi9cXL8PnYDLPwBe+K1Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869713;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JSfKs1uTJ+JEBv0xNo7FveVph/qd/qYxTTVHV7b8lBo=;
	b=Ef6xxmZIUJ0Sl1T07ydQhXcmJJZ4AXoY8nEHN5Pich3yLNOISl/Jlm0qHnYApLJ4PYoL
	 L2pUcVurDXmlMwurahdXN5MszyyB5eeiQ22gI11fKkdTEHyiL8200AnwsmUzSOenyWp0M
	 0832vxvNbIRVlHB8uob5uSTddMS2xRcABe37n/euEViNXOeRy4NVqMZzKdwVOSzKvACC7
	 pBq7RWn7vfKFkFp1uw8AyCLClCeKxRg9EjJ8530jECsH4yfi6qEyhuVPgUANKeOuJvMl2
	 DBF9bgcX4Z581mtEQo49xGVVI65m9A85ahc6H0Nz/Iv8KDPlDhXQnREylQ4RR86uGVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=QBG7xyRU;
	arc=none smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96C3C606A6A8
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:28:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96C3C606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=QBG7xyRU
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-91e7fc8265aso18428786d6.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 18:28:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796869711; x=1797474511; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JSfKs1uTJ+JEBv0xNo7FveVph/qd/qYxTTVHV7b8lBo=;
        b=QBG7xyRU/gxs5m4xNZUZ6ozItSHDFKKXAd5qUkgcYcBmXUB1vqN0wmoruhLPCwb/oP
         Afq1F7N+HvDSQnsBzhY1uZU0a/azKYqvbQqZUxNQxET4mpXVmyHK2Yliftefk9QZzPhe
         LkyhdFggvVqFpFRZb/PWEDlDwwlLknknfR3/QTbU6moBVuJpF4hT3zRHMqdeNZh6BYca
         Gfz+7DrkhKkmocKMySNKLYjjS9nPtPXhJixLQuC3eHwSm7FBK96zLkq6JCJ+Pl6+3+IV
         CI+oy2tx7E5aDoR8M8xppm/aa50Snm2IR5UdfaNxWAQHstT3euO1e29F6A81u1JX9/1M
         9+kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796869711; x=1797474511;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JSfKs1uTJ+JEBv0xNo7FveVph/qd/qYxTTVHV7b8lBo=;
        b=nnQnRFYKLTdTBMrlfIB+DybUp1Ihgm5nHmFzy1mf7x6yfHCmJNxT/5lgGfk4O8XT5m
         CtasiDgioyf+FiRSAJrbl+nmR3XR3uHcWMop1gsZ6pJqXtxGiEiyx07XgqZUAB3cStr1
         zFfG6aD9H8dj44AQHlNT7k0uiPYl6CNJO/XGHfspE0DL3L9X/y6APgl84DwZLZ32/f2K
         ZAMImDk+oyzG0SaoyAXifTtL9750MG4E3VqqsRHJSSpC6/mJg7Y4YF15MxcMA78PvSMd
         RBl9Ln4XTaU49lIJNmj1f6YRADo3WzIT+Taz3nKgG4rGc1VoS0f659NBGxLaHz4u2Sv1
         HhEQ==
X-Gm-Message-State: AB4q+uHKzWioIZxKFnf8ty6kRRocMCr1uu0l6KmbJ2qWHH1Am7T19GeG
	YcaVBZQK1vYhrz1rDKkWqw19e3UcYzikts8DNQylzgjfzeXyrbM74aUXhk9ZhkB1Dmg=
X-Gm-Gg: AZFdTZcKLtcBkfzENWtNDsHyvCA0rwZ7z+6RqH+SuBtIcPJoK5LwUX8sPF+Kl7FTNPl
	T2qM5OwwFcrM4GulfOfq2YWzJGjviguQZ1s/TnAtLKjnmZZ2NqfjtoMD3ETrS+20sOfg11Ma/ow
	k7c2to8jlkzJis214K7tFg8pFmI2FHyTOvupxFmecQsfiwRG0bDWaIwMQQUbKZT1fTcsWkxW/Q9
	A7oLhIgW9F9ndH+QchHD1DrHXC1/MKc51kFhjOZsIBTqS+1GD5YyVvpvtrPFqrYSDageFy/5KF/
	FE6T3tS2mcKZiSipLxgjNtH0Ege/J4s2h8v2MUqqABXxORxLZ2TlDlbz7Jb/7x9vBEsmLxhqgcb
	If1QlLF/JKoLY0kzlLgOWsUFkBAyBXT0FjYgLd9l/LMDmEp+gvm6YNxga0kT+9TdGk5EEQkb1+1
	vjZ74hysQOwVQH6YmIR3ygj7W8+kItivJTtWae92aEEUoI7Wx2UVcpekgJkOKwNtv4uJjwJrEV8
	iPDZyRF/dBxns5JeNaB0QqjwpdrJofa0xQ8d4KI2TrI7nekG6GnO9oFYHtxBDBnoBrDub3CUORi
	sssIva5GeD0UN33JLV0ELG4zEszMR8igkabK4prufV6W6mP567oLFpEKLYnHddZSJ6Xuzfo8Xg2
	+lxA79zA0XrXNLvfj2hPzFavN9S0YFe9aWfxn2lJysH3E/RG55g==
X-Received: by 2002:a05:6214:f25:b0:920:fb64:e76b with SMTP id 6a1803df08f44-923c36aa758mr77574406d6.28.1796869711485;
        Wed, 09 Dec 2026 18:28:31 -0800 (PST)
Received: from gourry-fedora-PF4VCD3F.home.arpa (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c3126023sm31384066d6.12.2026.12.09.18.28.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:28:31 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org,
	kernel-team@meta.com,
	david@kernel.org,
	liam@infradead.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	mhocko@suse.com,
	mingo@redhat.com,
	peterz@infradead.org,
	juri.lelli@redhat.com,
	vincent.guittot@linaro.org,
	dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	ziy@nvidia.com,
	baolin.wang@linux.alibaba.com,
	nico.pache@linux.dev,
	ryan.roberts@arm.com,
	dev.jain@arm.com,
	baohua@kernel.org,
	lance.yang@linux.dev,
	usama.arif@linux.dev,
	kas@kernel.org,
	akpm@linux-foundation.org,
	gourry@gourry.net,
	joshua.hahnjy@gmail.com,
	rakie.kim@sk.com,
	ying.huang@linux.alibaba.com,
	matthew.brost@intel.com,
	byungchul@sk.com,
	apopple@nvidia.com,
	ljs@kernel.org,
	surenb@google.com,
	shakeel.butt@linux.dev,
	pfalcato@suse.de,
	jannh@google.com,
	shy828301@gmail.com,
	hannes@cmpxchg.org,
	yu.c.chen@intel.com,
	yujie.liu@intel.com,
	raghavendra.kt@amd.com
Subject: [PATCH v6 8/8] mm: use VMA flag helpers in NUMA balancing
Date: Wed,  9 Dec 2026 21:28:05 -0500
Message-ID: <20261210022805.3519876-9-gourry@gourry.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210022805.3519876-1-gourry@gourry.net>
References: <20261210022805.3519876-1-gourry@gourry.net>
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

Use vma_test() instead of accessing vm_flags directly in the NUMA
balancing code touched by the preceding fixes. Keep the existing flag
predicates unchanged.

No functional change intended.

Suggested-by: Lorenzo Stoakes <ljs@kernel.org>
Link: https://lore.kernel.org/r/aq1FDhy00epXXtgd@gremlin
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 kernel/sched/fair.c | 2 +-
 mm/migrate.c        | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 3e1faacca6c8..22ea7f0c6636 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -4386,7 +4386,7 @@ static void task_numa_work(struct callback_head *work)
 		 */
 		placement_scan = balancing;
 		if (placement_scan && vma->vm_file) {
-			if ((vma->vm_flags & (VM_READ | VM_WRITE)) == VM_READ)
+			if (vma_test(vma, VMA_READ_BIT) && !vma_test(vma, VMA_WRITE_BIT))
 				placement_scan = false;
 		}
 
diff --git a/mm/migrate.c b/mm/migrate.c
index 1b54bfccb584..0996ab4c5e96 100644
--- a/mm/migrate.c
+++ b/mm/migrate.c
@@ -2792,7 +2792,7 @@ int migrate_misplaced_folio_prepare(struct folio *folio,
 		 * See folio_maybe_mapped_shared() on possible imprecision
 		 * when we cannot easily detect if a folio is shared.
 		 */
-		if ((vma->vm_flags & VM_EXEC) && folio_maybe_mapped_shared(folio) &&
+		if (vma_test(vma, VMA_EXEC_BIT) && folio_maybe_mapped_shared(folio) &&
 		    (!folio_numab_promotable(folio) || !node_is_toptier(node)))
 			return -EACCES;
 
-- 
2.56.1

