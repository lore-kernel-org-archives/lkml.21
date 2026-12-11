Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001094;
	b=WykugZcNJK4bJx35hwyqw59fOvgnkCOEcxhK7E4xRPzIPIKCu2QwP/n2+IeRyZbMIWLA
	 oX7l/8O0uDA99hqarWS0ZdCvYiSBNZFvZtuTVplzUEmex6tILqn6xRU+Vq+7LvWoadfsz
	 sQgrRiSUf6HXEp2gPvKiIqJK2X4cpF/2tT6YY+VC9rEF3PvxJcgwscMKy4i0tLcZhpHao
	 +s1ArRBGP+oMuVf8bK3TyNElTix9GPdkA3cvos7X8xg4pw5YcS2T3HEQ0rF3VecyrMbHa
	 c2y+4Nl9HkW2wP2KEI4FqLOZKhmxl0IS4CLZQdLTpOrJoB9WPYYAIYoyduUxWq9N1hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001094;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BmTocHRnuM0veauTOZQm2JmjPsX2qlXrBhu+3ZzbBkE=;
	b=pu2W9Q4NiIWS7eryKt7ZkKIZ9IVB+DEsz2XihbkELrLCxOvA9aLGOI6XqpsvI1UxjNnl
	 K/PweqLriJjXW1dhF0nRl2x/dIqHJZlJ8kCVwEMP+an3bvO43fl1CKOTtmYqnK2wG04cu
	 N6YcHyfbrPy+fV6YNi46J3v2a190kkJ2GY6hM6x52qY4lwJGoqE8lPPWVKbaxyaIIxfvr
	 CalRNRvT5CD71aRJeHnHwFRkBLslfxWJJrrLV9tdQK24SyHOWJZGnQC6M+pITClOUzPSU
	 AMbPAFALgiuiaFNba1CqYVIMj0B3CWZpQqutlslC3XQbg2hkYybsnmevWYqwskEk5Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W+mRi6oj;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA72C606A338
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:58:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA72C606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W+mRi6oj
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-490d59c3edaso529008f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:58:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797001092; x=1797605892; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BmTocHRnuM0veauTOZQm2JmjPsX2qlXrBhu+3ZzbBkE=;
        b=W+mRi6ojeha44C2bIJdrJrrpVmB4aApB+SPTbw1emmgJJkmWlkPu4ySbf/DU9l2VPd
         AAN+QXXLeYXVI4L3MedlF6wuTz1H96wMXjCxDMf+oaqHCrHc8lTr9Ldn6eZC//HzmW23
         /s4Di0UdKXOGYcmN25CgwxPYfKDyK1nrIJs5QyKPM8sU/cP0dufffx0/90A9Gs9YMhSk
         uXYKaboUpyFoEDvW0g1LH8no6EM31yhdtGlv6MZgid+5Jf+Dv/WpZaRUghH9qCAuIy3Y
         3peJBCeQPearhzAcj/w8qUgxRvPIOR3WFKUrzFTjuM+xT6uFXVwh/Hoe48+nPHrm8zj8
         TvgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797001092; x=1797605892;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BmTocHRnuM0veauTOZQm2JmjPsX2qlXrBhu+3ZzbBkE=;
        b=mJyhGjbY4TEiOahf1JAcpGOrfeK9KcgdbiwUV7VkNxdPECkLXWkNl7Vto27PAM/3X2
         vcObKxoxEPl0PP3a/PCkhn5D6vMfZgz89XhKXRxLuUP/+24l3o/tvWZeqpt/+IPOT83q
         hKnxYjlIrdRCe5jSkR8dGjout+2e66cubZ+y3fLMuFUufDuwu9kR2uFJ/vY2A+GHME3Z
         LU7/O0PXu0vFrioKH6OLUAacZdlhC0hNKyx0mGmon0BtzH57no/sxvVDE9QUJnEZJN6s
         irJFJxJQ0jgv+IlY/cOrO8PFifGzL3lF2DTQKj2eLoMFSQw3/ZYnrBkpBAqkYl0DNPUv
         cTvw==
X-Forwarded-Encrypted: i=1; AL+hErHF1MP1YrUTheL9ase0kDXhkXdytfiY6IN2qHfi71M/g7TrWpJuY65oGvOZhIxXMa56/aihM9JaSSZ/bM8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEapsuoCCikf34wzYZl/9XnxLfRgX9bg0rMZ675sWWAVmf67K8B
	fDfFZeGdpox7XnBMV6zjRyNaVE7II025PO/77Y/xPyTY+lnjg0kc2UBj
X-Gm-Gg: AZFdTZfHJnh70anRfjeEOzIt9MAzF6pyyPI/Nh2BebRb+hLaQk9dMVb/78T7LJcJg5Z
	eHBBsSROrL/9rqV2xWkeoVWLOfR6A/pjdnGKJgsrsHwVAqZQGM/3bN08tc1q1l9wPp2ho05QMKn
	RiyvSqugGLpv2UVGOg9VJtz7IZ+AqFcAXJkMClT/EzN7Xb2IcIvKQRF5iZgx2FlyVEcm5Q5AD0X
	pSGkt0AxJQmcuQWkGJMji5+vbFOBmQX/+gPDAjNXcEQbdbMK55V8hff+CMfDEitH3Eg/vBwSobR
	aIlKLyeX8MkHWHP+/eR1g4xxOej5OaO5Qi+MZpZhnNfZeJANSR7mFl0qNqemUvBuZij7EBxZQgo
	jcwhwbSJit2RCHpoxow4FQGxzJD5bRNKLkMSWLp6M2yAHhncO8rX/JP3bUoQOur1O6ZJJTUElaC
	X6c5SsUT7vwfjscWUVrIjMAGJJPnem2wubrSFiJpOVwOBRj10MWhiPn/TVK2UFwzrxYsnsdTOGt
	xTfa4/puiot99mKdTCRcIfL9e/pkOxH+PUBvIHrGKyC8OhBDA3xlKWLZ58GwL2WnSZVxGf0h1Sz
	W/qDUXlIpAW8tfPugeTcwS18dzaAquW37CtI3UqZurTsy79fjkDPseCaFWaPfxmw3UQKXJx1REi
	fVMIWS/gX08nbE6CKKyN6HtZNJ12DwRb0QuivXPuWy8A=
X-Received: by 2002:a05:6000:4509:b0:492:b1c5:6db6 with SMTP id ffacd0b85a97d-4e398e8df4dmr2477075f8f.6.1797001091796;
        Fri, 11 Dec 2026 06:58:11 -0800 (PST)
Received: from hermes-agent.lan (233.red-83-61-65.dynamicip.rima-tde.net. [83.61.65.233])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e33f5f8b85sm5804343f8f.2.2026.12.11.06.58.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:58:11 -0800 (PST)
From: =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Abel Vesa <abelvesa@kernel.org>,
	Kalle Valo <kvalo@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
Subject: [PATCH v2] firmware: qcom: scm: Keep VMIDs >= 32 in qcom_scm_assign_mem()
Date: Fri, 11 Dec 2026 14:57:53 +0000
Message-ID: <20261211145753.4046323-1-ramonjesusmiranda@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209183521.320587-1-ramonjesusmiranda@gmail.com>
References: <20261209183521.320587-1-ramonjesusmiranda@gmail.com>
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

From: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>

qcom_scm_assign_mem() collects the new owners in an int, so a destination
VMID of 32 or more is lost from the bitmap returned through *srcvm. The
next call then passes the wrong source VMs and the memory cannot be
assigned back.

Seen on a Surface Pro 11 (X1E80100): assigning a region to VMID 0x39
returned *srcvm == 0.

Make next_vm a u64 and use BIT_ULL() for both bitmaps.

Found and fixed with the help of an AI coding assistant (Claude).

Fixes: 968a26a07f75 ("firmware: qcom_scm: Use fixed width src vm bitmap")
Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
---

Notes:
    Changes in v2:
    - Shorter commit message, subject prefix as used in the subsystem (Konrad)
    - Dropped Elliot Berman's quicinc.com address from Cc (it bounces)
    - No code changes
    Link to v1: https://lore.kernel.org/r/20261209183521.320587-1-ramonjesusmiranda@gmail.com
    
    Testing:
    - Running on a Surface Pro 11 (EL2) since 2026-11-27 with the camera ICP
      firmware assigned to VMID 0x39.
    - Built drivers/firmware/qcom/qcom_scm.o with W=1 (arm64): no warnings.
    - No standalone reproducer outside that driver.

 drivers/firmware/qcom/qcom_scm.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/firmware/qcom/qcom_scm.c b/drivers/firmware/qcom/qcom_scm.c
index e246749363ba..e979aebdc344 100644
--- a/drivers/firmware/qcom/qcom_scm.c
+++ b/drivers/firmware/qcom/qcom_scm.c
@@ -1286,7 +1286,7 @@ int qcom_scm_assign_mem(phys_addr_t mem_addr, size_t mem_sz,
 	size_t dest_sz;
 	size_t src_sz;
 	size_t ptr_sz;
-	int next_vm;
+	u64 next_vm;
 	__le32 *src;
 	int ret, i, b;
 	u64 srcvm_bits = *srcvm;
@@ -1308,7 +1308,7 @@ int qcom_scm_assign_mem(phys_addr_t mem_addr, size_t mem_sz,
 	src = ptr;
 	i = 0;
 	for (b = 0; b < BITS_PER_TYPE(u64); b++) {
-		if (srcvm_bits & BIT(b))
+		if (srcvm_bits & BIT_ULL(b))
 			src[i++] = cpu_to_le32(b);
 	}
 
@@ -1327,7 +1327,7 @@ int qcom_scm_assign_mem(phys_addr_t mem_addr, size_t mem_sz,
 		destvm->perm = cpu_to_le32(newvm->perm);
 		destvm->ctx = 0;
 		destvm->ctx_size = 0;
-		next_vm |= BIT(newvm->vmid);
+		next_vm |= BIT_ULL(newvm->vmid);
 	}
 
 	ret = __qcom_scm_assign_mem(__scm->dev, mem_to_map_phys, mem_to_map_sz,
-- 
2.43.0

