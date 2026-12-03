Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796274474;
	b=yyf+uYO5/Qf2XiEOpQFd24ETQBgw5VooJXh2ClLw0lDE++12T2lWUrhrrd0PyHj5OLX7
	 MfzFSn7TL1Nuz78hNnYmsP3v/AUax3A1M3oVN9uAGNNXGOey6C5SQ0MXv6aqT2RMkCB22
	 g1QbtDOf2dakGVXYZp6ukzLknEjJUhJl0k9Ijhz3hpgtXx+VqDvRckRgS0KjNXnYrx0KT
	 Z3sW/KCcSblLyOpGEd99KYpThIT0D5lKva9nEluEuRUEzOwOxECcOjpM/uEA+DzMLzXpF
	 DnFNkVFG38uIN5gdDRS4pFQmQNY7Nnn6kIOe7SiwwGLXWB8APjioGcJQKmVWFaG3x4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796274474;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5vQt1ISS3ZKzlf9OLYONVsKOVBR3McT4QT/i3zTiq44=;
	b=4bY0pv/1AwbzzJ64DYe5Qf9fo+fsOPC+odi5g3Acg2nhyh7RpYTwS0Xs2TlB8draP5O6
	 i0nBVv47dcG2SqmtIvMhsubJa5ZN9J4HS2o7hE7I/5HTx9KAk/aBN2REpYmSEBljccNsK
	 g1dwLYuCiRH5b4+pvm7Epq4YqDfbLYz85O0G1aBJjHLunJICyJxz2HiF91HoTF2WRRiNI
	 uMW3Hw8edSvwOVoi4RihWhDJxXApkYuk5lN6KgsUGBFbomgkSpQBBzHiUuZvegWVmaISr
	 1EVqSFPNmDzd+ejt9fVJ7t2MVb2nq13Vxunw+ggFUJ2sSNJ3NqOgBs+7pXaAb6WWAXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yVH+YzJZ;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6394E606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 05:07:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6394E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yVH+YzJZ
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-8451a619da7so8491703a34.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 21:07:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796274473; x=1796879273; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5vQt1ISS3ZKzlf9OLYONVsKOVBR3McT4QT/i3zTiq44=;
        b=yVH+YzJZMYZSF7hmq2w5iVXs/Oeurvlf2A4T8OtDlNm5Jo4zCUGwa72YDNcqckbTvt
         v56Vy0X9+LYrz6U6ZaJNb67fW4D4N7VKxusLvYoQXqFGALREGgaje3vXqremyUw4fl+g
         mHJxJVAcQh58ySk3IuNrrSmlLqLzlAkdAlAHAZYpHL2T3gk/OnEuCKys/R6N2QOKCEBM
         qX5VRf9zZ3Z2jOoRW+/fXnhXDb7BHQkNRJjbmz0Y7wfouccskjKg/Cf1Q35qphV0Nd1q
         muhOVDgnFlyqKewlgcJh2+vEdzMBSNDpSw+PKTKIFCfY7hCnKyXxkVrReQJ1woHzAIie
         e/JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796274473; x=1796879273;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5vQt1ISS3ZKzlf9OLYONVsKOVBR3McT4QT/i3zTiq44=;
        b=aX9c3TuSuzwxxxA26wACmUYW3lxi8W63Ey4zEp4/KyD5Lv4BNASkAp0VjcwpwJT7pf
         auHqCRAtyHWw5vD7VCLi0Y8zBV3B5KtlBJQycTL3u2X+B8+HeQPu7ZUv3P4Nk1UqydRe
         jJY9cd2H5QbwH3zxbD7CQOYHUPiFLj5TYBMiGY4yuR6d/iLRDVQlx0xa8R/y/c1LzmKB
         qwCGzuqVqajIs7sFk0qEviUm8Y3RaDmyt43DL1zvjkyvYaXOpsqgbasmurpM+nhSpmFo
         kUe2tlGR6dxZOa1TCPfR4rcTSa5wqEIUe6OmuXyGlkneC38V2CnOQA2oAot07QtkVRlc
         DC4A==
X-Forwarded-Encrypted: i=1; AL+hErGFf+mnEJIbwWBwOEQFIA2KFUorKW2lk0IYRfzfgEzkNoymSWypN9NLQ4UoVca9OPk6hCNIXVKBajzH8nA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+l1J0LtaNAAaGtEXQLlSos1xnwhS5kUiWRzWcSWNzAEqchoGlF
	OiACWO0lJQ+5hLo9GNpkcJ4ck8l2vCWmDxspuqNZ2N8E6gwaOkExBmdb
X-Gm-Gg: AZFdTZf4sIsBP8ewA6T5mW/TK7I6L8t0GgGJaCIFaR/j3j/GNPcGPZ/0+3Sj8hiIjrh
	1uAvk1JtHt2xiFW+qPk32KMwThn6MAzxTBFu37j6UXifgoUWbHZlocOEjdXXsWlTMPupiOceRJU
	YGGvoOyeCZzqG9OjqPdhlfJxK8WFLlH1kQxts2FJmP6oefA/v8nZOhsMpUmn/qJaQMiseSNB/t9
	HS1QW7ygOWmliHkutRkAimH12dbWroffY/GKD4reyJ1yhKyNXEeAIO7lsFaCZAAos2MfgwGBBt/
	d6UuHqLLuaahv0T9rqIn4BtG55RUXPFWnkhga79AdP3+b8IZ11IWH3feEPokVmTDyxWeED5jtcN
	9JNIbuDRTF3gg+n2aTH68MDTlzpA6qttLUP4H8yhYEulYr2yQpZvsqgA9ir8mMsIytX/e2cY5fL
	SwR4Yp57qn+9sVP5oMn83evY4WJBq2w+mx+kLEYlI1gOcdfkwhsYXsLXHQnuep3mGkwYEYAx6+u
	GrtsND4XnRcXgh0IkvM2s9RfrePz3Koo8Ese2NThDacNVmYLuC/XvTTvNx6SFG6JLw+/uRl8pDX
	lk5OlV3OqyF0DlrJmygVexETwWBhMJ1IqFHI5qdDB4trubfmP3SBJ/0f5bHiURPcD01c7NLf4Us
	h2MSNEfWylBDg1Xq+T16bKCiFRc0ZdJBA6SGbdehrYUjtMyY1U46m3b/X7YTFEUnx4Hg=
X-Received: by 2002:a05:6830:a8b:b0:862:a391:3257 with SMTP id 46e09a7af769-86315a2d8c7mr39519301a34.28.1796274473302;
        Wed, 02 Dec 2026 21:07:53 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863607d0f48sm20847348a34.7.2026.12.02.21.07.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 21:07:51 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Pankaj Gupta <pankaj.gupta.linux@gmail.com>,
	Dan Williams <djbw@kernel.org>,
	Vishal Verma <vishal.l.verma@intel.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>
Cc: Ira Weiny <iweiny@kernel.org>,
	"Michael S . Tsirkin" <mst@redhat.com>,
	nvdimm@lists.linux.dev,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH] nvdimm: virtio_pmem: reset the device if nvdimm_bus_register() fails
Date: Thu,  3 Dec 2026 05:07:44 +0000
Message-ID: <20261203050747.1683432-2-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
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

init_vq() enables the request queue on the device. If
nvdimm_bus_register() then fails, probe deletes the queue without
resetting the device, so the queue stays enabled and the next probe of
the device fails in setup_vq() with -ENOENT. Reset the device before
deleting the queue, as the later error path and remove() do.

Fixes: 6e84200c0a29 ("virtio-pmem: Add virtio pmem driver")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
I used an LLM to write and run the test below.

Tested on d06ce6f1eb5e in a QEMU/KVM guest with a virtio-pmem-pci device
and KASAN. A test-only module parameter made nvdimm_bus_register() fail
in the first probe; after clearing it, binding the driver again gave
(3 of 3 runs each):

  without this patch:
    virtio_pmem virtio0: failed to initialize virtio pmem vq's
    virtio_pmem virtio0: probe with driver virtio_pmem failed with error -2
  with this patch:
    the bind succeeds and nd_pmem namespace0.0 is created

No KASAN reports in any run.

 drivers/nvdimm/virtio_pmem.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/nvdimm/virtio_pmem.c b/drivers/nvdimm/virtio_pmem.c
index 3e06ff34c4af..e2b7fe50d181 100644
--- a/drivers/nvdimm/virtio_pmem.c
+++ b/drivers/nvdimm/virtio_pmem.c
@@ -117,6 +117,7 @@ static int virtio_pmem_probe(struct virtio_device *vdev)
 	if (!vpmem->nvdimm_bus) {
 		dev_err(&vdev->dev, "failed to register device with nvdimm_bus\n");
 		err = -ENXIO;
+		virtio_reset_device(vdev);
 		goto out_vq;
 	}
 

base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
-- 
2.56.1

