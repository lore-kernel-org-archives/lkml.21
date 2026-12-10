Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869710;
	b=ivzhxsB82OfT58z4Mh407k80+KngToDA9201tSTo/S3+FCY2kwS1OCjsTE3biVC0JIle
	 Bq4XSWyqzzvBOO/TCZ92yI2d4GVe5vDBEV/bc1dGNDYxa0AiyvFtCOKBnX28jhfxEWoi0
	 b5cmvX5wvVd9TrUKiYkrcI0V9bZoPJj0R3q3ibuX/EzmMdORPFO0zZbHl2hEGBMgJNV7G
	 8yFq6i+V+8JpCBR+dRz44zJm7fAzbZA/CD0lYYSISw7UZR7RbID2Ea6Q3rSAsJ75Ua0q2
	 elhZOQDJ/gVKBM2SCHN1F6W2hTDanQauY4wrnrLgQreS6acEAC1qfIXdLNB2kpWPVHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869710;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BwUkJRvLIV6KhXNwslzE1CtGxWMTxcnGaNHUGv8tmDE=;
	b=gg0e9dtBl6BvHbUjlZm69OFNprw4q/QkdNrNXVRzoiwspnkiksFUKmodWXQ5vRJCfznZ
	 qCR0/h+zxwo3OdhryIFiAwPrZ6zhms0/yhcdhyzJ3kll7fCOkM5NxAuW3RRL7r66KvnqN
	 NCSnro8xcBBVyVgAKJ8Vb8eDqhYB5e7c4QL7/sXZAoWF47UhPJFukXf18kIE4B/Ec9tEE
	 TNiN557wCr7fEjRRCuY9MTXRTa+apjkk9lVe9tHKaI5uQhnTw4NtSF3O9hr6HFSr0ZMdr
	 amQkLjXv+AnrHMbmSMbCKVM1gwQI6+kGwluXp5ox1A/v4Le1R30OtpuZP9XUYZCi7fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=jk6f6hM5;
	arc=none smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28989606A68A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:28:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28989606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=jk6f6hM5
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-91c847584b8so5397326d6.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 18:28:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796869709; x=1797474509; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BwUkJRvLIV6KhXNwslzE1CtGxWMTxcnGaNHUGv8tmDE=;
        b=jk6f6hM5O5md4+zXTYCe4fL6xTzHw5uvX551QNiHs9vzBBWxaMc3jSNXfaY90ty2IT
         BSZ23pNYHD1z65+8BocV/tkDQFPbMjWOM6R6EjQdOeRzghBI+kivlkNBt0LfIDYDOu3u
         3d6i3JV//qZXDuTEDobnjTdJxClfobxKEODCK1htePlWv0N4FfBYldKUVcgMlIm15ANB
         MfjWwZLAYg2Y4LnWgP5OuZnv9Vkizrz72HO2EOIX2t9LPFjh488Km4dp40XsVyHdMojY
         37HjyrBdoOHf2hchnFAt3HLnZs2dhNh20GqS6e+abbzlUatMkKM5C3XUo7QA6sqOMwDa
         s6tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796869709; x=1797474509;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BwUkJRvLIV6KhXNwslzE1CtGxWMTxcnGaNHUGv8tmDE=;
        b=RulebvNMOtEHQmAfY+x8axgNIV5pRHj6IQ/nI4+bCHckmulhWHzgGtqUBGP61yWir7
         YZcXjCWlrNQYSo2Oe8uhlHrGX+MUOaA+nhV0qAHo+Bal1aBF98sjVHYf/WPD/5FSTyLz
         mXaBNbplwKf8yfgEuLWpRHshsoft6DrPalp+L1B2OprOhrz6guNzZ+im79W+W2ZPDnSQ
         9NT5iSABqY6Pb43RudciqUWnbA2chEUXwS3UM7I1o+c+5VfnSAeKuft9IiOla2Lfx/cR
         c56Q6KEncvy55SDCQPRfaGvRgOfZuKIzl7lEdjE5VcyVSN022Ba+08UqbMSEueK4USNl
         DmcA==
X-Gm-Message-State: AB4q+uGEnqy8D8yAqqnBsKywZxVaR1cEOFX+AtZfTA/oHECMLzmxHA6h
	yoqbruX9uc0D8UMhr0sZhL6rfnQyuygV1wYVQS6eXU2Ik1pyXlgfhtL201kCSHAw2gM=
X-Gm-Gg: AZFdTZf7EDLbVJC91RuH02Uumtpb9gQkczgdYy7O4UCySZ7wV30ijYKs4E6LjeVGJlk
	1To/yfuigeuGWaLx8ANKrDyRrkOn3dvfOSe6L2ohrxnOKQ7CMf7BwH2ojm5fdVQNmLkkyzCJrCI
	NMQ59TQnnfMSXP6ot8QT1ZESumFjZuUmuzbQHeIX/oQb11aZ/ldOPmcIJKOJ5GK1xIhmIJbrIki
	Xu+5uCAQHAY69iumZ3q4BIUnm2IgLmdntsB/XCeaD+Y5ofyP8+NDqJV1nNjvdkTRgouYml0eZtM
	l89y2F6I8UWUI9GVex2Ba0UJGNuYVePV7pvE/xevEqgXcL7kh3pyuhugPAE9RaVLhytcsbzruGn
	nlo4DkltUwFDeq7Ot0EvFCgWsGVpZKyV2CjrxCFPLpqZcwnb/tHb9jWqTeE3Gc1SIeEsVEVYOeF
	3pm+KDo/6WP4B/exX6dEhOpEPkano0OvrdhKWGDW5C1zk8K7rAYjqy9zxLzZY8fmfWCrJ7WHxGK
	HHKdWc8nVHkCY1hFucrX2W6uGrdohTs3JmAUHH7JAx8xGoQpd84mT0ut/u4Qh2/yVFeZPXgB0Cl
	NJniK+1sCmuNpV3PsdsY8BfaB9YhHyGxfeWMuFLPq/ZG+VTMBmo7D76gO3qAqkL9SPJZmVS6F2b
	tLrv8abf81+Sh561ubr35IwUDc7cw
X-Received: by 2002:a05:6214:5d0c:b0:920:f523:a79d with SMTP id 6a1803df08f44-923d267183dmr26407306d6.12.1796869709080;
        Wed, 09 Dec 2026 18:28:29 -0800 (PST)
Received: from gourry-fedora-PF4VCD3F.home.arpa (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c3126023sm31384066d6.12.2026.12.09.18.28.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:28:28 -0800 (PST)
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
Subject: [PATCH v6 7/8] mm: use BIT() for change_protection() flags
Date: Wed,  9 Dec 2026 21:28:04 -0500
Message-ID: <20261210022805.3519876-8-gourry@gourry.net>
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

The MM_CP_* flags are individual bits expressed as open-coded shifts.
Use BIT() consistently for the complete block.

No functional change intended.

Suggested-by: David Hildenbrand <david@kernel.org>
Link: https://lore.kernel.org/r/9b5e1573-6fd8-48a5-a274-a6e7ff83d2fe@kernel.org
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 include/linux/mm.h | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/include/linux/mm.h b/include/linux/mm.h
index 69375ccb7b40..558dd55329a8 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -3673,21 +3673,21 @@ int get_cmdline(struct task_struct *task, char *buffer, int buflen);
  * because something (e.g., COW, uffd-wp) blocks that from happening for all
  * PTEs automatically in a writable mapping.
  */
-#define  MM_CP_TRY_CHANGE_WRITABLE	   (1UL << 0)
+#define  MM_CP_TRY_CHANGE_WRITABLE	   BIT(0)
 /* Whether this protection change is for NUMA hints */
-#define  MM_CP_PROT_NUMA                   (1UL << 1)
+#define  MM_CP_PROT_NUMA                   BIT(1)
 /* Whether this change is for write protecting */
-#define  MM_CP_UFFD_WP                     (1UL << 2) /* do wp */
-#define  MM_CP_UFFD_WP_RESOLVE             (1UL << 3) /* Resolve wp */
+#define  MM_CP_UFFD_WP                     BIT(2) /* do wp */
+#define  MM_CP_UFFD_WP_RESOLVE             BIT(3) /* Resolve wp */
 #define  MM_CP_UFFD_WP_ALL                 (MM_CP_UFFD_WP | \
 					    MM_CP_UFFD_WP_RESOLVE)
 /* Whether this change is for uffd RWP */
-#define  MM_CP_UFFD_RWP                    (1UL << 4) /* do rwp */
-#define  MM_CP_UFFD_RWP_RESOLVE            (1UL << 5) /* resolve rwp */
+#define  MM_CP_UFFD_RWP                    BIT(4) /* do rwp */
+#define  MM_CP_UFFD_RWP_RESOLVE            BIT(5) /* resolve rwp */
 #define  MM_CP_UFFD_RWP_ALL                (MM_CP_UFFD_RWP | \
 					    MM_CP_UFFD_RWP_RESOLVE)
 /* Whether a MM_CP_PROT_NUMA change is for promotion only */
-#define  MM_CP_PROT_NUMA_PROMO_ONLY        (1UL << 6)
+#define  MM_CP_PROT_NUMA_PROMO_ONLY        BIT(6)
 
 bool can_change_pte_writable(struct vm_area_struct *vma, unsigned long addr,
 			     pte_t pte);
-- 
2.56.1

