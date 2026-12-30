Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636484;
	b=ySmJErBmAAvASHkYhuUY2RHVl2dBCZKIcJB0ueo0fAoF48uRWHF9bZCJ6oIz0AgPZZmB
	 YrvSmpTTUfamEUSnmfj4X0L/5ekph+7uQp4rBujzCAh4CrJ7DfnfGXUP9Uj6fN+DN1/hV
	 EhAxRDbXki0CMDhEvsPo5oyXhS2gTT1Rvf4hixstKXGU+zs8hyjNop8SjSU2Sfh+gQliY
	 BFk9Ono4zapO7+FgMHu2xqOO6jFPmfh0V1gOoYkz+1PnxufVfStcjaTTzYlj990pfH6Mn
	 1BQwFnq01Gy7PvJXXc5YsJZ3OXjATRX1OUNRD7Y7J1Wqp3CrbYF0gRCIi9iB4R5q8qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iN8Ld5ZpFrqgPJasD39QIk++z+GZUAbWLglaTBoXCOs=;
	b=B4dOndvWyWifCdpCE1X+Fn/KL288MRKzipAl+SXLBesH+5smNyPcn7LJVwuLA2QLmRix
	 KUbUq/CJZpFOV1Hgx79KERxNTdtBJ9afh6KzWqnQDuy/2uKPbQgGAwRiyLAw3HE/3/0NC
	 QmmnxWirA5ZIYVrkhmxgVlCOKNlSNmTDJimG5k23kT8DJdzZd5lz5dgWnvruOm3MR9XPE
	 rZcnfFzJPOq7rTbzf6egk7xwF9zx1qPDOmqotQYZFVbnozAt9OttWWOVLAwDSFkdwjZg8
	 5gx6+SUIwcJ59XjdI+zjU7rzLWVhJ2X2gyQZQn5oN1p5c5l939WoT9GSoLVTT3L42jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=isslab.korea.ac.kr;
	spf=none smtp.mailfrom=isslab.korea.ac.kr;
	dkim=pass header.d=isslab-korea-ac-kr.20260707.gappssmtp.com header.i=@isslab-korea-ac-kr.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=bDHINZL0;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66175606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 13:14:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66175606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=isslab.korea.ac.kr
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=isslab.korea.ac.kr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=isslab-korea-ac-kr.20260707.gappssmtp.com header.i=@isslab-korea-ac-kr.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=bDHINZL0
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f7607efdb3so63855425ad.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 05:14:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=isslab-korea-ac-kr.20260707.gappssmtp.com; s=20260707; t=1798636483; x=1799241283; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iN8Ld5ZpFrqgPJasD39QIk++z+GZUAbWLglaTBoXCOs=;
        b=bDHINZL0HC1F4ZvnjGQzJIi+RgN0R/3GAE4T2JcJB/AZNqkIW9ZDnX+7YCndC/pnqC
         L9OXD6MYxULPTKLNgPUf3S3cp5JeqrqB39NVgi0pHj+QkrD6Y9yIMHHtFjibZTUuTRz0
         xeJjvi5tFMgyjyKIVikTBCu3dt4Qq/aZAwsm/ck4JoFn2OLwKTWchE4E9ceYUyssZuZX
         gaNfQoQR/xZ+M/GyiWYgfI22LSjvR+GRxtx2edNTNidEXrcgmFNvUie9Ii6fAY4djQsr
         7so9XrYy/cPN9ZtTeHm9/zpIFeZcItK4wEem4S8zx6JU6yKB0euuYgHwP6M0VVFdXb54
         nX9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798636483; x=1799241283;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iN8Ld5ZpFrqgPJasD39QIk++z+GZUAbWLglaTBoXCOs=;
        b=dfvUpCI6tJFKKfDHUQNvevEhwE5ZioLHX3SJE/ENcNJsRLtieBVTEAnxubNDpyCYd1
         BhqHcHYdWTd44985+0j6NywzuFFgWznm9J9FAuwkLUjOyVUVxkGwxRtOq8b2lP1ULhfP
         vC0QvuL3FYk/bWnNtZWRC+4eEwWicShmDOecccdAfzuMWnvrweArMQp5fBHV78M3W9st
         uG6siqeAaxeJCCLthoNwcwj/YiQhVKgRHhTelv+QpwFn0+VdftNIq8vXf+YwbWmsD65S
         zKUl3+/JIHN5I1U/0/1qAzUMHcDEHbP0CQYJmEZiazvdtIw2t+SPS8wyqwxlO9Oxtttn
         NhXg==
X-Forwarded-Encrypted: i=1; AL+hErFouP/77z8aJUSURwRub7Bh2H1/ORWBAF9ijXSPWIxAV6dYht9qWJZR5im16EKBChk1BLgIXIm5Ue2ok58=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCU7gpuN5gplNnhtNuqeg7pKCSY1o+5n1D7o7PHt0pU71TCdaD
	aC4MCeZVOFn8W1F3a40y9jeHwQo+1xdsA+QvvvwkdpknJof6Opbzxp3PPDLXdO26J/0=
X-Gm-Gg: AZFdTZc96HOVSb8vXyfFxNcXDsZkrUYtm73zj9EdAFTwxwFpBzaXJYbOlZwhmzzB+LL
	GuqhMOlcb65ie2I8QhDQuAO7FasuRXScIONcrPDZVfPHRLB4nZUwOPxddWdMZQ0OLxFEZkppSZA
	uHAOml8ysqUnhaiyiaLjl2n0Tg6aNMJOBVdk+mwuCTC+27/1fEBPcEIemWi+KX0lkHbvCOY0wZ0
	3OA7VcN9wB6L897OppwcbFUfLTjrIBhUEb8D6gnQagBJjTeERxuTFEetIil85yJIYNx9mf1rEcj
	VzUOXNklrjt4ZpmFOX7ZdkuKRWdh6eOEPr5a+fSeuMORni8hKeSeg8HozidMWtEPGa69dd1DIg7
	qOf9vtX/cmlKMQG2NTKGjne6W4YeRUgcpYX9UROWpyuPrTM8OFqnkE+kvudG9Gy8VS7y0HX+67W
	AKY8cOMDs2qjnQKRHgIlQFsAmA2YuQt0PNsI7SmtKV9z3E9+KmBXRwNtsZqroLG/2fnwmX7Xw/a
	aNNOtFHjJ4F7umH12T/v/8ef+Lef0uOhsAReJdLF1WX2M+EfqytVJoxGd0Uz4qlRaXIjsz0abLJ
	QIYq0lSoGZfG1iRxEJgMpcTgDZntMjPevcCUHoSxXJJzlLXJGdyao1mqEI+QUK5v38/cgkwKqXY
	0CDEmNj2FWk9F5Z6eO5ga5gL2XOrbVOiIXhZwroIid+401DPdoZkUdyKF1jI=
X-Received: by 2002:a17:903:46c8:b0:2f7:61a8:24ef with SMTP id d9443c01a7336-2f7722fc8b7mr227442015ad.15.1798636482580;
        Wed, 30 Dec 2026 05:14:42 -0800 (PST)
Received: from yhlee-960QFG.Davolink ([2406:5900:1044:110c:2f77:7661:db4b:7d2b])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7165f8cd7sm216154695ad.53.2026.12.30.05.14.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:14:42 -0800 (PST)
From: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
To: jpb@kernel.org,
	mst@redhat.com
Cc: joro@8bytes.org,
	will@kernel.org,
	robin.murphy@arm.com,
	eric.auger@redhat.com,
	virtualization@lists.linux.dev,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH] iommu/virtio: copy device-provided probe properties before reading them
Date: Wed, 30 Dec 2026 22:14:31 +0900
Message-ID: <20261230131431.2564190-1-yhlee@isslab.korea.ac.kr>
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

viommu_probe_endpoint() walks the PROBE response in place and reads the
property header and the RESV_MEM payload directly through pointers into
the probe buffer. The cursor advances by a device-controlled length, so
those pointers need not satisfy the alignment the property structures
declare, and reading members through them is reported by
CONFIG_UBSAN_ALIGNMENT as a misaligned access in viommu_add_resv_mem()
and in the property walk.

Copy each property into a correctly-aligned on-stack structure with
memcpy() before reading its members, so no member is accessed through an
under-aligned pointer. With CONFIG_UBSAN_ALIGNMENT=y and a probe buffer
that places a property at an odd offset, this removes the
misaligned-access reports; the parsed reserved regions are unchanged.

The driver only builds on HAVE_EFFICIENT_UNALIGNED_ACCESS architectures,
so there is no functional change there beyond the copy.

Signed-off-by: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
---
 drivers/iommu/virtio-iommu.c | 33 +++++++++++++++++++--------------
 1 file changed, 19 insertions(+), 14 deletions(-)

diff --git a/drivers/iommu/virtio-iommu.c b/drivers/iommu/virtio-iommu.c
index 8f50aff69a28ef..4ace4dbaed5be5 100644
--- a/drivers/iommu/virtio-iommu.c
+++ b/drivers/iommu/virtio-iommu.c
@@ -480,30 +480,32 @@ static int viommu_replay_mappings(struct viommu_domain *vdomain)
 }
 
 static int viommu_add_resv_mem(struct viommu_endpoint *vdev,
-			       struct virtio_iommu_probe_resv_mem *mem,
+			       const void *buf,
 			       size_t len)
 {
+	struct virtio_iommu_probe_resv_mem mem;
 	size_t size;
 	u64 start64, end64;
 	phys_addr_t start, end;
 	struct iommu_resv_region *region = NULL, *next;
 	unsigned long prot = IOMMU_WRITE | IOMMU_NOEXEC | IOMMU_MMIO;
 
-	if (len < sizeof(*mem))
+	if (len < sizeof(mem))
 		return -EINVAL;
 
-	start = start64 = le64_to_cpu(mem->start);
-	end = end64 = le64_to_cpu(mem->end);
+	memcpy(&mem, buf, sizeof(mem));
+	start = start64 = le64_to_cpu(mem.start);
+	end = end64 = le64_to_cpu(mem.end);
 	size = end64 - start64 + 1;
 
 	/* Catch any overflow, including the unlikely end64 - start64 + 1 = 0 */
 	if (start != start64 || end != end64 || size < end64 - start64)
 		return -EOVERFLOW;
 
-	switch (mem->subtype) {
+	switch (mem.subtype) {
 	default:
 		dev_warn(vdev->dev, "unknown resv mem subtype 0x%x\n",
-			 mem->subtype);
+			 mem.subtype);
 		fallthrough;
 	case VIRTIO_IOMMU_RESV_MEM_T_RESERVED:
 		region = iommu_alloc_resv_region(start, size, 0,
@@ -536,7 +538,8 @@ static int viommu_probe_endpoint(struct viommu_dev *viommu, struct device *dev)
 	size_t cur = 0;
 	size_t probe_len;
 	struct virtio_iommu_req_probe *probe;
-	struct virtio_iommu_probe_property *prop;
+	struct virtio_iommu_probe_property hdr;
+	const void *prop;
 	struct iommu_fwspec *fwspec = dev_iommu_fwspec_get(dev);
 	struct viommu_endpoint *vdev = dev_iommu_priv_get(dev);
 
@@ -560,18 +563,19 @@ static int viommu_probe_endpoint(struct viommu_dev *viommu, struct device *dev)
 	if (ret)
 		goto out_free;
 
-	prop = (void *)probe->properties;
-	type = le16_to_cpu(prop->type) & VIRTIO_IOMMU_PROBE_T_MASK;
+	prop = probe->properties;
+	memcpy(&hdr, prop, sizeof(hdr));
+	type = le16_to_cpu(hdr.type) & VIRTIO_IOMMU_PROBE_T_MASK;
 
 	while (type != VIRTIO_IOMMU_PROBE_T_NONE &&
-	       cur + sizeof(*prop) <= viommu->probe_size) {
-		len = le16_to_cpu(prop->length) + sizeof(*prop);
+	       cur + sizeof(hdr) <= viommu->probe_size) {
+		len = le16_to_cpu(hdr.length) + sizeof(hdr);
 		if (len > viommu->probe_size - cur)
 			break;
 
 		switch (type) {
 		case VIRTIO_IOMMU_PROBE_T_RESV_MEM:
-			ret = viommu_add_resv_mem(vdev, (void *)prop, len);
+			ret = viommu_add_resv_mem(vdev, prop, len);
 			break;
 		default:
 			dev_err(dev, "unknown viommu prop 0x%x\n", type);
@@ -584,8 +588,9 @@ static int viommu_probe_endpoint(struct viommu_dev *viommu, struct device *dev)
 		if (cur >= viommu->probe_size)
 			break;
 
-		prop = (void *)probe->properties + cur;
-		type = le16_to_cpu(prop->type) & VIRTIO_IOMMU_PROBE_T_MASK;
+		prop = probe->properties + cur;
+		memcpy(&hdr, prop, sizeof(hdr));
+		type = le16_to_cpu(hdr.type) & VIRTIO_IOMMU_PROBE_T_MASK;
 	}
 
 out_free:

base-commit: f3d33255bcf9160bf76d7e319efed01da63133de
-- 
2.43.0

