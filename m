Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762544;
	b=yoYBJySgpAAcvd2TflPPugBeO0IFmJWnV3ydM23NMlwgKMtxWj6GyNIIctvMUdTPSRUE
	 HIZWANTfFpL8O3ThD8mmHghi0bNnZ66J3E3KqOY+Y1aZRmfVKqWXJHz9iHaYyjgCwlcqP
	 IAPYSSMISjvUHIbNkYKf6qx7u7owkErVOBaqfPebhErn5Z8A+leKBPE/8+10kZg2NXl+d
	 BQdj32rpTYvpx/dxAXrD1ikMEj3Qk2DJehIe7qmC4tY5jhkYqPjJtbkXnBc2bOlGXcik2
	 B3Efd5IU2D46JXOoBZI+QKu0gP0+FQsqBmVSmeCZvDhl+qufEvxFW4E6KTOnHVPsPjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762544;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=YnVyeHrc0vH50Uh9PMvs4HMMHumCfeCDXYpeYiCgsgI=;
	b=kNUCNYXVuJNvens+szvUZkH79ldnPoLRSMSCJJisp67XDZLf9yDaopQP8+Gy77Yt6UIn
	 95CfPHI/39Tg5t0CSFS7CS8kBzxxaAralfbwMCVl/IEJd+P/Xs3RAgOHBcjwUOTW6VnhN
	 Y8ECAchIkQhCi54s/07U9RRc88IBOozQ+bA722d6+tAV2nHFBOc0qiwWs9qurXgBQDdXw
	 JptANZJvLfrkR7anSs5fF+zNT+Y0J1h5O1v04F74rS7cYUPuHDlHY8TfW6bA51dFH1t5+
	 GKjsMIPcfbEHoVvgG/9vPPmk3ofrAqt+G2jrPRX66wN72/Ioqv7/B3JC10NTiZ5mbuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kKHKgQgn;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1E8F606A683
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 00:15:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1E8F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kKHKgQgn
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so54486365e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 16:15:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762542; x=1799367342; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YnVyeHrc0vH50Uh9PMvs4HMMHumCfeCDXYpeYiCgsgI=;
        b=kKHKgQgnCDw5kL28/7r5NBnQm4o3A/jJFGyWVOREu7SGkmIj33F0lqKEGu0dFvPCTg
         Q0+QvjIlv2fzurR8WvnulNONd/wtfsq4Y9w6zNEqqYEcZrykYcEFIQ3DoLeMjzN3pVWP
         KlBe8FZKzjdfnrEAris6/g9h6g6z7WkUnxl3DjvUU2rbN4WcacILkA1aUNLV3njmRoCW
         fu5JH4DPfJGjlkZIlccCydIyn4/B8UqawApWfa2MVChLhVe+i8WNqgA8lRxRQogDKstX
         xQckMvb+08OgoWbYe5QGitxVlu8zEVi9ntxatfgl2sKKTSqUdvy1DxQqTb1bCuK9dcb4
         IRYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762542; x=1799367342;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=YnVyeHrc0vH50Uh9PMvs4HMMHumCfeCDXYpeYiCgsgI=;
        b=Zq89O6OTCmlIkRsH86jqNHEZg6u3+oI6lIJVptAODqrbDUWdZH6AjEfwaAVhG81vW8
         vJV4wOalRYHH3pEZ0IFGI63ngKMnQBp0MBmcuCV+n7YPJGUbqRxg9++3g1SMtsqN6eMF
         ynQgpNV3nj+awH+2tBFUxCXeLl8wkRIpSFSHhFpOl7e51AQjhc71bzMr03FxWnJBsH5B
         3tRyFpVCwLLttQzQpVqFXzmVe2lWuZVcNWl04mheiPWwjzi0MMVQlhkc9IbIqIZlC/KV
         dXng347tMs6FPZqwhBatKnOdoPVZllZkhQ7GeDltsi0XB4YizLDMR2DPu/Bpy1Xa3+FY
         /7ZQ==
X-Forwarded-Encrypted: i=1; AL+hErEd9w7McOv0uZwIPhZHDQd6K+2pqcy/mofqEbpfOHTA1uapDyz8L3EJFuR+jpzZ0ECQhQ+tbOO2AQCzGRY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGyUEK/5KD4uAqZD6n37vCGuX+dHRSxGsAW/TX5h+pDianC2FTi
	A1eKOSTQeanyiJe6bOYvKLiOGK7e4vsZmz2BBuvjNZiIQk0jdrETO3c7
X-Gm-Gg: AZFdTZdQGV/z+4y50wiDMD+ugIFYfQbDH/5O1aXDqFktf9ujTvwm4X2SWofYgmRldI8
	+7RO3K/TLoZpyhM1aTWZA0nud5MVXdluypDFjcwJJstS7rWLp6KoTLMItKKtI53T+hWi7sDRGhH
	vVjg92w7FMvJ/uLjH/zizhPxsoxuEXWgDo3utO26rLOHk9dJ/bYxRFYsMk6jAWIzsa/En/OClf6
	Ga06VEnwFq4k8VCPYJLMrIYOItTnzgdp201pODF7x9Yz1CE5SsxPzD264UF2HeuVBnGDpScrMKA
	E/WTLLlv0dUAxk/LuygCIOklBQFzC585tjl9Lpdyao+O369a7lpBnRmdIN8+gpTOuhheggxYW2r
	fy8mMwmkLFa/QcM22M/ebb++/NovQ5+oiAM+yvd262VqoMVGWJPEbL0uNPorPG4xVgRceDL89Fx
	rsLeUkieoLyXL1zlHfzDCiNDfIeJ2BstiPQ60wEYL4LGHfyMAUlTIFKmPIZDyUoUfY9AjVV0dRs
	1cRySu3N2pEd8g4aPmJNYy9PyaVFdla3SweRdNwndQ+vM+BkmfWwdcfvPHFA72pWkkSby09YVoY
	7eiztbgQdE6LU52Oq+kWXzBKXlc8wgy374U1sM2Ief0Ki1TqHVHN3FgtIA==
X-Received: by 2002:a05:600c:3e0b:b0:4bd:b730:83b7 with SMTP id 5b1f17b1804b1-4bdcf891a75mr492266135e9.5.1798762542116;
        Thu, 31 Dec 2026 16:15:42 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf4456d0c0sm151289835e9.13.2026.12.31.16.15.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:15:41 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:15:35 +0300
Subject: [PATCH] RDMA/irdma: pin legacy queue memory writable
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
Content-Transfer-Encoding: 8bit
Message-Id: <20270101-irdma-cq-ring-writable-v1-1-5d5863600419@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQ6CMBBA4auQWTsJLQrqVQiL/gwwRitMUUkId
 6fC8lu8t0AkYYpwzxYQ+nLkd0hQpwxcb0JHyD4ZdK5LpYscWfzLoBtROHT4E56MfRIaq67+cjt
 X5DSkeBBqed7HdXM4fuyD3PS/wbpu1zyacXoAAAA=
X-Change-ID: 20261230-irdma-cq-ring-writable-ab18d5947ec2
To: Tatyana Nikolova <tatyana.e.nikolova@intel.com>, 
 Jacob Moroni <jmoroni@google.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
 Leon Romanovsky <leon@kernel.org>
Cc: Yishai Hadas <yishaih@nvidia.com>, linux-rdma@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762540; l=2812;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=vxCz01NxlE8SHK4QNGskQuLhH9g0blP8mzXhRK2IrYI=;
 b=aqcwm6ycBNla8hN4gRizieqoEI3+SBXfmHiowKMp+HmA96enYpnCacWVeIatSqXpkctIXU/79
 m/ib2CfQ+nVD1sXkqv8Mjd3QfjnEFxzghIkUDVmtdqaZ//vwsDx7mHe
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

The legacy QP, SRQ and CQ paths register their rings through
ibv_reg_mr() with a driver specific reg_type, and irdma_reg_user_mr()
passes the user's MR access flags straight to ib_umem_get_va(). With
access=0 a CQ ring is pinned without FOLL_WRITE and mapped
DMA_TO_DEVICE, but the device writes CQEs into it.

Without FOLL_WRITE, pin_user_pages_fast() can return a page the process
may only read, such as a page cache page of a read-only file mapping.
Without an IOMMU, or with one in passthrough mode, the device then
writes CQEs into that page. With a write-enforcing IOMMU the CQ faults
instead. The pages are also not marked dirty on unpin.

Force IB_ACCESS_LOCAL_WRITE for all queue registrations, as was done
for erdma and hns in commit ba3472ed6718 ("RDMA/erdma: Pin CQ buffer
writable to match device DMA write access") and commit ce29f6e74184
("RDMA/hns: Pin CQ buffer writable to match device DMA write access").
Queue memory gets no stag, so the access flags are not used otherwise.
The UMEM attribute paths for QP, SRQ and CQ already pass
IB_ACCESS_LOCAL_WRITE, and rdma-core does so for the legacy path.

Fixes: b48c24c2d710 ("RDMA/irdma: Implement device supported verb APIs")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
This is the irdma counterpart of the erdma/hns fixes from the DMA
direction series. rdma-core registers the ring with LOCAL_WRITE, so
normal users see no change; a process that calls the legacy reg_mr
command directly with access=0 can hit it on the CQ ring. Based on current mainline
(f69035c81d). No reproducer was run and I have no irdma hardware.
Build-tested with LLVM=1 W=1 and INFINIBAND_IRDMA=m.
---
 drivers/infiniband/hw/irdma/verbs.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/infiniband/hw/irdma/verbs.c b/drivers/infiniband/hw/irdma/verbs.c
index 8e19f4fffc..3d540113cb 100644
--- a/drivers/infiniband/hw/irdma/verbs.c
+++ b/drivers/infiniband/hw/irdma/verbs.c
@@ -4070,6 +4070,14 @@ static struct ib_mr *irdma_reg_user_mr(struct ib_pd *pd, u64 start, u64 len,
 	if (len > iwdev->rf->sc_dev.hw_attrs.max_mr_size)
 		return ERR_PTR(-EINVAL);
 
+	/*
+	 * Queue memory gets no stag, so the user's MR access flags don't
+	 * apply to it. The device writes CQEs into the CQ ring; pin all
+	 * queue memory writable, as the UMEM attribute paths do.
+	 */
+	if (req.reg_type != IRDMA_MEMREG_TYPE_MEM)
+		access |= IB_ACCESS_LOCAL_WRITE;
+
 	region = ib_umem_get_va(pd->device, start, len, access);
 
 	if (IS_ERR(region)) {

---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261230-irdma-cq-ring-writable-ab18d5947ec2

Best regards,
--  
Orkun Emin Sarı <sariorkunemin@gmail.com>

