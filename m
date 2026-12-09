Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796786075;
	b=UBHrXiMoIgtkOdJUiEpM7l596IPL0xTkAqoDTj2G6dpxagmg5A3BvyzKxh2Nl/dLJC1g
	 65QWmC6q7ncygIocCzUtBY27CuWGRg6h6ZaqoR0qCt4vgGOFp+aq55DTeGgHGysMvK0fG
	 aLwQJf8hJKBWvTxJBUvXSB8KEvcb//HpqvY+dlznRwGIDLJ0wPCCO7ALK+BKrirdTqBmC
	 hCRVaOsBX3zore5Dq7vjfjs8vsvkAB/wFmAvV29tlYxTr40BXzsYVyeWaAC7DiK40UQAQ
	 UMVkwVF5Qx6WHBkwcudjdyc/s1xee+DpdHD98n0D1ljdoPdSh0eXwq2zI749sL4PpPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796786075;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IsYIuPJnVOn+w6BGC/DVQ1gMKV93AA3bYRHZWGA+iWs=;
	b=xULkAi5TA77+p6t3G7508DBUao5Z0xEzMr1F6Ek53At6g0XIFHecUDYuZ2U2MClhoSHR
	 u6YHfw+uTL3bVesrN904TE7QzmyKFEiPINyhEJePZX/5bsv01WiqelfsGPMbikQgy30H7
	 XxqdlfXJREIdKVeURgRQgMTCi/7fGI9LrYamF9KsfV95IiVghievtNLve8/oRpttfKcWt
	 +FeUbD0MQTWVSYHR1t5mJwcF6TVAPzahuNasD2yIgy5315qbQtDirjmX30ESpaAba3sU8
	 tiWHychrbrT88f5VUdDKV7tNrMBwSDhkAPwkRUSYVHa8IIwErijArVkHhKAqeqj80lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Np/9bSDT";
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14B09606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 03:14:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14B09606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Np/9bSDT
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso832657eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 19:14:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796786074; x=1797390874; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IsYIuPJnVOn+w6BGC/DVQ1gMKV93AA3bYRHZWGA+iWs=;
        b=Np/9bSDTU4XhGrfs2fhBmCBo1DdKM0/T99RqE4Xuxmer4ODV5G4Q3TViOvjwik7xec
         0M4nXrk0qXeJRU+UPOyDfEv+kohS0kCyJE1gN8a2kJO5kji05dqxwQ57QPHFNFZjGIH+
         n5ooxk9JMEQUL2Qfmb0Eeo1jgtiPETVQ6M/oeJhjt2Z4wtNwIiom0z0C4cGZ8mKMVMhm
         vKSnfqSJFZs0Sa5h/81k5xL8343lV4apq5MnhVXPmUSNvpZrzQ4fzE4WNCNkSo03UO6D
         YBYWrDzFeNAiKYIUomIQh/uYyONIfxJOOaw80tXmSVRZAexqcG7o5JNFEqCJo+N5t9cH
         COmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796786074; x=1797390874;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IsYIuPJnVOn+w6BGC/DVQ1gMKV93AA3bYRHZWGA+iWs=;
        b=f1CnmgwtCydEzBnjRnC1ChT7phLiSzy24jc3jDrC6/d1gAXgcN7zmNYK+EIbIDQX+I
         tyFpwjq3NGMhOtHwbpgInVe7X2EgpNOv3Spz2pLQbBndRYogOiBtzNk5E5E3yUD5koim
         0uFIFTZve3x8N5a6Q5E0PsQb0WRWT0DYFdD4o83ofNMXdVjJXhuyRPL2qAOzwMbbGVjd
         lo2ZQXakIGLepvBjmJZ3+AGLE+N12cevWSNRPDvzIj7SiqyC0tpAzQwQ2i3eI51ubLWA
         TOOb/6BH8OCNPWDCkzutLDGoM2Rg2oM0FHtodoPM2whXmYVJvE0eVwNi33dF1mP2ZHBn
         /a/g==
X-Forwarded-Encrypted: i=1; AL+hErE9mougWbTHtNoW5UgA5N6XrSEQQpH0JhscuEeaCpTyKOklV7gfvt2fTjValyyGoIFjkZg9ghpqLnWJ82M=@vger.kernel.org
X-Gm-Message-State: AB4q+uGYJ650J35gdCPOVGGLOdUYX2chuA9yUPGNRVvbZgGRw9zITUL2
	2SyBzUkNSkJ5cGnF3SF1QbF7ikjRw7uYe4/R9ECIseT9oxf/liUi+bOf
X-Gm-Gg: AZFdTZfN1wA0MeLYnStLRUSGDfuPqmfPxTg/7Ow6d9/LgVXfxdkh1genpQo0ClvMNHy
	5C7YYhB1ABGvQBkg0m02CINRcTh2N3qfFc+ESxNH7K20IZvsnrF93Tve1cHQkVUjYF1scaXVi2d
	5QM5qGE4QyJRIne2X9ksepb6Yk8SK0Vk0hn1D6Zj5h1sIIb8JRaM2vhknw1g0cd2LIcTUyjv5zE
	14VS2dvS6AJfIv9k4bcGvnZrXyw+g+m8efrDn8G3HK1OBUSpO5Sqv626moFrC8v6YNIf9sl1lpP
	Fo0n0Qv0jfX9IlebL612QmaMSQsVaK3dH+w6U1qZQcaVsKBeVYZDGSvuTkKS6iUYchyPoDgiGVk
	L0/MhsZrtr+qoMvjIwAmErCpksDyWFYOJs1Fumx8ddov6agbm4CNN0zvi/VaYNIGbEe27WJCS3y
	ED9JgIBC6Gu3A7U1Uv+yD5aS3UDCT5gulBMcC4GATH5lWdoqkDh5G6b2PQGh1iFDhI+4BWGjsqj
	0w7k4fca43+wSVeZvz545pglOizWo8QQF/nSgTwLSsu+7p0H0nw5VeJehMMwJZmULHOshTd3aYm
	zAYSOLuT4zevRl5pzqS/uq9x6cqA7cF5VMx+esjORsDGcTokoSL4L1zyidj8e6Fr/6scT3181Xh
	s2W3PwQblemz3Q0XNJSF8tEjmkcu67Syh6CAPgfdQY1Vc1wk=
X-Received: by 2002:a05:7301:460d:b0:381:3a24:1be2 with SMTP id 5a478bee46e88-389bc5484e3mr1316328eec.13.1796786073745;
        Tue, 08 Dec 2026 19:14:33 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef9b84bsm2523451eec.19.2026.12.08.19.14.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:14:33 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Nas Chung <nas.chung@chipsnmedia.com>,
	Jackson Lee <jackson.lee@chipsnmedia.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] media: chips-media: wave5: protect instances insertion with irq locks
Date: Wed,  9 Dec 2026 11:14:28 +0800
Message-Id: <20261209031428.1322797-1-shunsheng1218@gmail.com>
X-Mailer: git-send-email 2.34.1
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

dev->instances is walked under dev->irq_spinlock in
wave5_vpu_handle_irq(), under dev->irq_lock in the IRQ and polling
threads, and unlinked under both dev->irq_lock and dev->irq_spinlock in
wave5_vpu_release_device().

wave5_vpu_open_dec() and wave5_vpu_open_enc() still hold dev->dev_lock
around list_add_tail(&inst->list, &dev->instances), leaving insertion
unprotected against concurrent IRQ walks and instance removal.

Take dev->irq_lock and dev->irq_spinlock around list_add_tail() in both
open paths to match wave5_vpu_release_device().

Fixes: e66ff2b08e4e ("media: chips-media: wave5: Fix Null reference while testing fluster")
Cc: stable@vger.kernel.org
Tested-by: Nas Chung <nas.chung@chipsnmedia.com>
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
Changes in v2:
- Move unsigned long flags to the end of local variable declarations in
  wave5_vpu_open_dec() and wave5_vpu_open_enc() per Nas Chung's review.
- Add Tested-by from Nas Chung for TI J721S2 (Wave521C).
- Link to v1: https://lore.kernel.org/all/20261207070100.2593211-1-shunsheng1218@gmail.com/

Compile-tested with W=1 on x86_64 and arm64; applies cleanly to
media-committers fixes and next.  Tested on TI J721S2 (Wave521C)
hardware by Nas Chung, and previously verified in x86_64 QEMU (KASAN +
DEBUG_LIST + lockdep) against in-kernel videodev/v4l2-mem2mem under
concurrent /dev/video{0,1} open/close and IRQ list walks.
Assisted by AI (Claude/Gemini); all code and testing reviewed by the author.

 drivers/media/platform/chips-media/wave5/wave5-vpu-dec.c | 8 +++++---
 drivers/media/platform/chips-media/wave5/wave5-vpu-enc.c | 8 +++++---
 2 files changed, 10 insertions(+), 6 deletions(-)

diff --git a/drivers/media/platform/chips-media/wave5/wave5-vpu-dec.c b/drivers/media/platform/chips-media/wave5/wave5-vpu-dec.c
index 180aac74884e3..f207ab3651a9e 100644
--- a/drivers/media/platform/chips-media/wave5/wave5-vpu-dec.c
+++ b/drivers/media/platform/chips-media/wave5/wave5-vpu-dec.c
@@ -1898,6 +1898,7 @@ static int wave5_vpu_open_dec(struct file *filp)
 	struct vpu_instance *inst = NULL;
 	struct v4l2_m2m_ctx *m2m_ctx;
 	int ret = 0;
+	unsigned long flags;
 
 	inst = kzalloc_obj(*inst);
 	if (!inst)
@@ -1987,13 +1988,14 @@ static int wave5_vpu_open_dec(struct file *filp)
 	if (inst->dev->product_code != WAVE515_CODE)
 		wave5_vdi_allocate_sram(inst->dev);
 
-	ret = mutex_lock_interruptible(&dev->dev_lock);
+	ret = mutex_lock_interruptible(&dev->irq_lock);
 	if (ret)
 		goto cleanup_inst;
 
+	spin_lock_irqsave(&dev->irq_spinlock, flags);
 	list_add_tail(&inst->list, &dev->instances);
-
-	mutex_unlock(&dev->dev_lock);
+	spin_unlock_irqrestore(&dev->irq_spinlock, flags);
+	mutex_unlock(&dev->irq_lock);
 
 	return 0;
 
diff --git a/drivers/media/platform/chips-media/wave5/wave5-vpu-enc.c b/drivers/media/platform/chips-media/wave5/wave5-vpu-enc.c
index 34ec681feb166..3ddb58e9f2245 100644
--- a/drivers/media/platform/chips-media/wave5/wave5-vpu-enc.c
+++ b/drivers/media/platform/chips-media/wave5/wave5-vpu-enc.c
@@ -1590,6 +1590,7 @@ static int wave5_vpu_open_enc(struct file *filp)
 	struct vpu_instance *inst = NULL;
 	struct v4l2_ctrl_handler *v4l2_ctrl_hdl;
 	int ret = 0;
+	unsigned long flags;
 
 	inst = kzalloc_obj(*inst);
 	if (!inst)
@@ -1797,13 +1798,14 @@ static int wave5_vpu_open_enc(struct file *filp)
 
 	wave5_vdi_allocate_sram(inst->dev);
 
-	ret = mutex_lock_interruptible(&dev->dev_lock);
+	ret = mutex_lock_interruptible(&dev->irq_lock);
 	if (ret)
 		goto cleanup_inst;
 
+	spin_lock_irqsave(&dev->irq_spinlock, flags);
 	list_add_tail(&inst->list, &dev->instances);
-
-	mutex_unlock(&dev->dev_lock);
+	spin_unlock_irqrestore(&dev->irq_spinlock, flags);
+	mutex_unlock(&dev->irq_lock);
 
 	return 0;
 
-- 
2.34.1

