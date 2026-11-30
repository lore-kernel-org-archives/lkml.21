Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796026179;
	b=oFuwNFzbuDKvOI+xMmHqYog17bH+37UFR0u7DXYbUZ8jXQjD6id/wR2wG+bZgmgyrKq0
	 WMqhnF3fzDfhDbaR4v/dWw6dqgscgv1cU+qOJp33FlDczrheL8QsOwcOILgni88WgRSvJ
	 YMaE16N9bJWRRX/KjxsQ6e8lnRIrC6mGgBPG2+PDrTgCbn+xFGjb6Yw2Myj9JHPEkGRF8
	 6SszXJ1rfGUskTCyvmZD6c+ho2lBHnbbEITcgQjpycn9RD8zOi76HybhEooA5ZeFqIKFC
	 m8xuNTcI6O0RJXEahplwe25ryo5nLDncQaUjsvt16+q5WbfGlmFHb7u3ey3vCMby7Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796026179;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JkRFy1i4vhiZVRvGjTT4Ni8Vn8D+hJ416NgGkfqa7jM=;
	b=eybWnRlkY0Ik++9gVBD0YWnWuTi4FS4Auj5CYaoDN/1w0CTMS3hE2Y/Gu0hHayvbRP4a
	 EtZkgiFOkP2tGxrlx5iRSd7Zxunwzk5flacwTTdQwXw3YvfmQI2ti57xdixFIujVOTQPe
	 hvxWdJErTeCNtlbfdL+x8RdX99H2z5/TGU6zHPXvgVlqf9sC2dhtBI9CSZhVM8Y2N7uYR
	 upIkPTnumZkrB4mE2YFThKXelJ/MsLV3VHvrl/O19sMos8aVekWNa7pqgJ874AoyExpEt
	 WzT4gGRBytWvlhVToT1ekvL44Omu0+a5pgehU6K7CVG88S3KMWb0e6twpAqf7V+YMUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TC94hM5P;
	arc=none smtp.remote-ip=91.218.175.197
Received: from mta0.migadu.com (out-197.mta0.migadu.com [91.218.175.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F339606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:09:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F339606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TC94hM5P
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=XlDRvy74yFFv8Q4BX0SuLW6eLTmYQVV57LgbkdQv8oI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796026176; v=1; x=1796630976;
 b=TC94hM5PfZsGbtdgoRvjmzMTFmBEggBJiEJqcGf5DxacjhlewSNud6A0i3k72VSPbwomIItR
 wCR4yqAza1Nf91WJDckuRkmugM4HNJXqkLb999J2zHXyYv+Hy144zPM6uD1dAMfKi5dBNJv2pUR
 XB8Ea+W/C3ATCSSj7s3PVvoY=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d8211244d12b7419;
	Mon, 30 Nov 2026 08:09:36 +0000
X-Mizu-Trace-ID: d8211244d12b7419
X-Migadu-Flow: FLOW_OUT
From: Fuad Tabba <fuad.tabba@linux.dev>
To: Marc Zyngier <maz@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>
Cc: Radu Rendec <radu@rendec.net>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Steven Price <steven.price@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>,
	Will Deacon <will@kernel.org>,
	Fuad Tabba <tabba@google.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 5/5] irqchip/gic-v3-its: Free the page when gen_pool_add() fails
Date: Mon, 30 Nov 2026 08:08:56 +0000
Message-ID: <20261130080856.636755-6-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130080856.636755-1-fuad.tabba@linux.dev>
References: <20261130080856.636755-1-fuad.tabba@linux.dev>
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

When the ITT pool has no room, itt_alloc_pool() grows it by a page and
retries. gen_pool_add() fails when it cannot allocate its chunk
descriptor, but its return is ignored, so the page is leaked and the
retry allocates another page to leak, until an add succeeds or a page
allocation fails.

Free the page and fail the allocation instead.

Fixes: b08e2f42e86b5 ("irqchip/gic-v3-its: Share ITS tables with a non-trusted hypervisor")
Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>
Reviewed-by: Zenghui Yu <yuzenghui@huawei.com>
Reviewed-by: Marc Zyngier <maz@kernel.org>
Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
---
 drivers/irqchip/irq-gic-v3-its.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/irqchip/irq-gic-v3-its.c b/drivers/irqchip/irq-gic-v3-its.c
index 6eb2dbec5f0ed..cb352ce69147d 100644
--- a/drivers/irqchip/irq-gic-v3-its.c
+++ b/drivers/irqchip/irq-gic-v3-its.c
@@ -279,7 +279,10 @@ static void *itt_alloc_pool(int node, int size)
 		if (!page)
 			break;
 
-		gen_pool_add(itt_pool, (unsigned long)page_address(page), PAGE_SIZE, node);
+		if (gen_pool_add(itt_pool, (unsigned long)page_address(page), PAGE_SIZE, node)) {
+			its_free_pages(page_address(page), 0);
+			break;
+		}
 	} while (!addr);
 
 	return (void *)addr;
-- 
2.47.3

