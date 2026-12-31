Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798684265;
	b=BifB80R+pmQ+QaOtXJtZhOOXkeXqHNEXdJCQNOyMqkcOovmf9uEkrP6+4aS2DKbnl3OV
	 eBLtlvfFKGRi+szt7OoQBRYwbNAszqNkE1xrsq9CeFzbKL2tBdwVvwLNAdCy6o8V9Z8NA
	 XnmHpvJtW/0tekGLUfCJaBkHVwCKX2tWcnxdIPGWnQf00jl3yJdxRhsbPOQ83cIADUf0S
	 VBpg/xzt7boQ6ilKO1iuie33QLtut1B1bOMnMJBsMLtqLaU430cKuoUphqzPpatm8LAyC
	 yoXVaBcHTmavE9qgrb4U6KaRl1O65qBhnTJhg2H8UAzhD+sJHv8K7jDIaEKchL+wOqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798684265;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bkYB/rR/2ALZbHjeLavR6TenE97iCjJlnTmtmeGeaMo=;
	b=vuf42RFSn0b33T5Pz08MYRGzc0GM+g6aLyADmeQInapYnDY1/QvYYFUgGEogloKy58z5
	 x07Jx7eeoSKR53ddZrNTMJkRUucPNvNi6B/jA3HbDFJMudS8YGHvv+LnVUC+Yud+Afyra
	 XnYpilZuBI5QApT6lc8YTSZwo79mjwdxq/gRNUelcsY3BQ2eS+IKMxO5xBJknzhj5oJH5
	 cLIbukdiV3mIgz7xVdgHFLCqMRmACbaCqXclE0hJdoedaot/5nm8QpJ9rAcdgY/JtaL/l
	 NhgdD0ekLB7rnv6VVwkfVoflLe+eoBb8GEp3oa6gMWF7iekpRS3jzAFkTXtKC6RlwfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5813606A690
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 02:31:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5813606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 37041fb804c211f29a56ed5b684f684d-20261231
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:a18e5b96-feae-441b-ad0d-ffbe54944958,IP:0,U
	RL:0,TC:0,Content:0,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:25
X-CID-META: VersionHash:7db8b62,CLOUDID:894cc0e5b0dd564a0430b545e37f8120,BulkI
	D:nil,BulkQuantity:0,SF:102|136|865|898,TC:nil,Content:0|15|50|99,EDM:5|-1
	00,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,
	AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 37041fb804c211f29a56ed5b684f684d-20261231
X-User: xiongweimin@kylinos.cn
Received: from xwm-tianyi510pro-14imb.. [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <xiongweimin@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 670964175; Thu, 31 Dec 2026 10:30:59 +0800
From: Xiong Weimin <xiongweimin@kylinos.cn>
To: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] mm/cma: use debugfs_create_u32() for order_per_bit
Date: Thu, 31 Dec 2026 10:30:59 +0800
Message-ID: <20261231023059.1446106-1-xiongweimin@kylinos.cn>
X-Mailer: git-send-email 2.43.0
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

The CMA debugfs getter reads an unsigned long, but order_per_bit is an
unsigned int. On 64-bit architectures, reading the field through the
generic getter can also consume adjacent bytes and report a value that
does not match the configured order.

Register order_per_bit with the u32 helper so the debugfs read uses the
field's actual width. Keep the existing file name, permissions and
decimal format.

Tested by building mm/cma_debug.o with CMA debugfs enabled.

Fixes: 28b24c1fc8c2 ("mm: cma: debugfs interface")

Signed-off-by: Xiong Weimin <xiongweimin@kylinos.cn>
---
 mm/cma_debug.c |    3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/mm/cma_debug.c b/mm/cma_debug.c
index 523ba4a0f9f7..c25ed495cb73 100644
--- a/mm/cma_debug.c
+++ b/mm/cma_debug.c
@@ -170,8 +170,7 @@ static void cma_debugfs_add_one(struct cma *cma, struct dentry *root_dentry)
 	debugfs_create_file("alloc", 0200, tmp, cma, &cma_alloc_fops);
 	debugfs_create_file("free", 0200, tmp, cma, &cma_free_fops);
 	debugfs_create_file("count", 0444, tmp, &cma->count, &cma_debugfs_fops);
-	debugfs_create_file("order_per_bit", 0444, tmp,
-			    &cma->order_per_bit, &cma_debugfs_fops);
+	debugfs_create_u32("order_per_bit", 0444, tmp, &cma->order_per_bit);
 	debugfs_create_file("used", 0444, tmp, cma, &cma_used_fops);
 	debugfs_create_file("maxchunk", 0444, tmp, cma, &cma_maxchunk_fops);
 
