Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796391130;
	b=HK+VQOGBfPeQBoEfFpPOf2F/llVtZqiHgkm1R2HeDHds5kBkWSlIR/Qn7wDaAB1N/eYA
	 BbFF9//E749ffoqwoXPTWhDm2DwuuLJHzQe8d3AmIQehJdIZPR64Ov7qe/+mGWXKrHU+h
	 60up2boK+IeTsoY4ZAIBNJDPzVE6EKXfSIWBC5K2WGvK9Npcx7eIq6QKOgJunbKP8EYrT
	 Z4vXyndE0zTU4OAdMADXU3nZ1zRl+/GdY3nV7Mfq/j0M8N1EFMbQEWWyt2XxvVOFqAwHZ
	 DxrgzUkGPfdgZXwJb4VkX0HeewuRg27XCc0h9qYJNl+2shT7KefyGrNXpzAuUuiHdag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796391130;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=N35iJXXzHgtLyZFnASmQr34nbhhlPzHcAErIraT8g9U=;
	b=wvmvB1Lut1Tb3Zu/1mEv7Pf1lG7xDXA4LIB84P33OTy1Foi3HsqGH/SXn57cTz/UKStr
	 K66qoBi9eChXBG2zn1Td4c15nFyswZ+8lbZBYthhgZjRdzi2rig8qp9ocCyCicNYGhbit
	 KulFhrnQJEgJoQk1eamvoeYihcSVbTNDgQF80PQfbVe2JsEFOUWhf+sRxArWgteQoPxO2
	 oSEDCuR7/S/OJfZ/Dj94q8sHGL5FR47eGKHwV3o/kiQI0/0Dvca2qlx17zPmMrxLutehs
	 6WUndAaTYQFtK0OyrYE1wkqscK0eWJ/1lv5vQnfinm5vYXogf3+IuBBJG03H/Wz+Jtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=r6+XOyY9;
	arc=none smtp.remote-ip=95.215.58.131
Received: from mta1.migadu.com (out-131.mta1.migadu.com [95.215.58.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B328C606A687
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 13:32:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B328C606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=r6+XOyY9
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=my9uD77m6GcN68AmjCJD9CZcsoc5E1YQ7e4U/UNpkg0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796391127; v=1; x=1796995927;
 b=r6+XOyY9g+NgID34fQNi55/mBmuiK+3ItL2z17NMvMUsJm3Gy07MEnjXXYIzBBggA085p8KA
 VeQFYj95iw5zPUgQXwn6KnmA8KigyoWf+tqV6FXqIPe0/OaGv29cZHdsWYz2dS4LtBCWXZ9lgzm
 R2Hkxez+eVQ6QjoZ2r3XFl4Y=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id df975fd7877a1d81;
	Fri, 04 Dec 2026 13:32:07 +0000
X-Mizu-Trace-ID: df975fd7877a1d81
X-Migadu-Flow: FLOW_OUT
From: Andrew Jones <andrew.jones@linux.dev>
To: linux-riscv@lists.infradead.org,
	iommu@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	tomasz.jeznach@linux.dev,
	jgg@ziepe.ca,
	jgg@nvidia.com,
	joro@8bytes.org,
	will@kernel.org,
	robin.murphy@arm.com,
	pjw@kernel.org,
	palmer@dabbelt.com,
	anup@brainfault.org,
	tglx@kernel.org,
	kevin.tian@intel.com,
	fangyu.yu@linux.alibaba.com,
	nutty.liu@hotmail.com
Subject: [PATCH v8 3/6] genirq/msi: Add msi_msg_set_addr_iova_offset()
Date: Fri,  4 Dec 2026 14:31:03 +0100
Message-ID: <20261204133106.664239-4-andrew.jones@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204133106.664239-1-andrew.jones@linux.dev>
References: <20261204133106.664239-1-andrew.jones@linux.dev>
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

IMSIC's MSI targets are mapped into one contiguous IOVA range and only
the base IOVA is cached in the MSI descriptor. Add a variant of
msi_msg_set_addr() that takes the target's offset from that base.

Signed-off-by: Andrew Jones <andrew.jones@linux.dev>
---
 include/linux/msi.h | 25 +++++++++++++++++--------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/include/linux/msi.h b/include/linux/msi.h
index a4613de11960..2f672a58bed8 100644
--- a/include/linux/msi.h
+++ b/include/linux/msi.h
@@ -303,22 +303,25 @@ static inline void msi_desc_set_iommu_msi_iova(struct msi_desc *desc, u64 msi_io
 }
 
 /**
- * msi_msg_set_addr() - Set MSI address in an MSI message
+ * msi_msg_set_addr_iova_offset() - Set MSI address in an MSI message
  *
- * @desc:	MSI descriptor that may carry an IOVA base address for MSI via @iommu_msi_iova/shift
- * @msg:	Target MSI message to set its address_hi and address_lo
- * @msi_addr:	Physical address to set the MSI message
+ * @desc:		MSI descriptor that may carry an IOVA base address for MSI via
+ *			@iommu_msi_iova/shift
+ * @msg:		Target MSI message to set its address_hi and address_lo
+ * @msi_addr:		Physical address to set the MSI message
+ * @iova_offset:	Offset of the target's page from the IOVA base address in the @desc
  *
  * Notes:
- *  - Override @msi_addr using the IOVA base address in the @desc if @iommu_msi_shift is set
+ *  - Override @msi_addr using the IOVA base address in the @desc plus @iova_offset
+ *    if @iommu_msi_shift is set
  *  - Otherwise, simply set @msi_addr to @msg
  */
-static inline void msi_msg_set_addr(struct msi_desc *desc, struct msi_msg *msg,
-				    phys_addr_t msi_addr)
+static inline void msi_msg_set_addr_iova_offset(struct msi_desc *desc, struct msi_msg *msg,
+						phys_addr_t msi_addr, u64 iova_offset)
 {
 #ifdef CONFIG_IRQ_MSI_IOMMU
 	if (desc->iommu_msi_shift) {
-		u64 msi_iova = desc->iommu_msi_iova << desc->iommu_msi_shift;
+		u64 msi_iova = (desc->iommu_msi_iova << desc->iommu_msi_shift) + iova_offset;
 
 		msg->address_hi = upper_32_bits(msi_iova);
 		msg->address_lo = lower_32_bits(msi_iova) |
@@ -330,6 +333,12 @@ static inline void msi_msg_set_addr(struct msi_desc *desc, struct msi_msg *msg,
 	msg->address_lo = lower_32_bits(msi_addr);
 }
 
+static inline void msi_msg_set_addr(struct msi_desc *desc, struct msi_msg *msg,
+				    phys_addr_t msi_addr)
+{
+	msi_msg_set_addr_iova_offset(desc, msg, msi_addr, 0);
+}
+
 int msi_domain_insert_msi_desc(struct device *dev, unsigned int domid,
 			       struct msi_desc *init_desc);
 /**
-- 
2.56.1

