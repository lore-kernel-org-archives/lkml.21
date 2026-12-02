Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796237765;
	b=5YHUjabo4+/V/fKYjvgr/bW1janpbaXorDOiuSsBAiSWn4AdRUGwyidBcgFDqrstSnAw
	 IP5Vwj7RzL4KHlMDPLYBhr8onyUR7FtuZx5HiiO2KOizTUA8qyoOzYdeH9LxbjLuyQPjs
	 RmIqcs2q2RiqjSUbCC1Nt/MGuantyudUp/1OQEPptH1zMOOGEty1l1PqIrNT+tWwofy0m
	 ALPzghsKz2PMA5GD2jWkUcfuEGehB3gKFTDtdb6tBlaZYPezGSEz0209L9Gq7yvb9Vf+f
	 Ka7mxqwPWs4dbZhmgUtY/tAcMT0zNjgfsB08NM+fyhpnel+/ljgr4prmMpfP4Dg79LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796237765;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nvHQZqt/FKG/6ru9PVnem9svzgvGNGqF7E4JDxztfWs=;
	b=PQOoYV9laIBqvdkmxs0AGZALhOA8YKzRWnJFu0yBVfSsu6YCzuYkg3xEC8BbPzwPT7yV
	 9XQrgxT5sBg5OBuOijxGk+bGY1pIZkNQYyH/wq8kfOuGvi2Jy7YhBTpP1rRVDgYvoPcbW
	 NJKf6cNNSLaF9acSCCeu2u8sU9zG4EKTfOmKu4L1kOz+ZajYvVe4RjBAH1ubOvdd6SwOk
	 A6PfBFO51M7LrD3Lh2vmvR+DWw60XUEOy/npI+mbtm5OSCUqTjPHnrajhUF7XeB8VATTE
	 mT2MOS6lG+GtrFLjfuN2jG3hoMjQLCjk4WQOBTuN3gEeKfJwYTQUlkOxBWyVjK99x7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h301s7mC;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE265606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 18:56:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE265606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h301s7mC
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-385d8a00598so23199618eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 10:56:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796237764; x=1796842564; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nvHQZqt/FKG/6ru9PVnem9svzgvGNGqF7E4JDxztfWs=;
        b=h301s7mCuH5eNaOkQTipcdXF1hCXemba0jKjsbg12RMoAP6FRiQ9gAj9U0HcZvIAWb
         5PzXM1U9BeeaDFg8m0zRYQ+sB+Vjn+y4RZ0wRLmzbe9k1tfUHhjUGh9xtsRpfp5ODQqw
         6d8BpGM5DQtIDyTVtItho6ZniK3KnqcntQ3Jay6r3vZ4WTcD7zyunQsm1EjuNJw/khcO
         53i9SbN+IijcUc5Z1kGUHB8vG7gJU9SA0moCmuEt9T0864wA5FSVPFo9YnpJNTccQEjj
         IoWaIxrZh+6A788IzrajWP3yg/rqsdL9I87caGv5n9JsxGrCfLKZ4Enbdj/KvkOIMDjm
         Zbzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796237764; x=1796842564;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nvHQZqt/FKG/6ru9PVnem9svzgvGNGqF7E4JDxztfWs=;
        b=MYNVHdY1DQ5CYrMW0OjLq2+wltZmaoOvlYECwqau9mqld/vI7fOzczXn0Voh8iOFsf
         6pQWy7IU8ksVodsvlPNCP5uOTdjTxvFXkkS0RRnsauwvslfSCC6huilT6FyLZUVNRqwR
         KTBGM0ujd7cb9yyQQGYoNtBZbTIa+UuzLP7ObhtK9hBlkFz4oGNNPAkFMYDzLcGdn9rA
         L/DU4FZ1+THKhLHABIOSwAA6aZFOuKsH4TsDvlBNzV6TeklHcBpJ4qHG8DY6ZPwbFlt7
         jKCd5imsA5WFcKNgkaC5rd80LoMeN3DViduStyteTH/DRtymee5Ycbfx+bCRnHmY9xF4
         dP5w==
X-Forwarded-Encrypted: i=1; AL+hErG1rMg/U2ur7oQv02s3ILhQ6dIbL8Zg/R3LLbst5NzBjDja4RAi0x3iBi424XuZTA2JKu34CWT3BINGTr0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+DmxcqRb/h/fhNOukRdF0MepGaVEp4ZPGvasTbm5n2lVtH9e2K
	UQivh42rZGQAcbKQZ/pfL03UmQxayy1PKCFXS60vuguKBJ/tNdHqfWn/TqUnSoBC
X-Gm-Gg: AZFdTZfnlLkiLYQCHztJgOEqHWzogbwyWOTiFGs9GwpccZIqKDjqJrXJLINe81pF8L4
	tGPWJrXQT5a07jBr8o6xjY5ARr6YrQMFKHOl5IomdpRs5kdt0qTNm6EgK6xEfPMIOolTOa4GGxK
	7H80iB2+fl/XoxRn0c7MjSiGRSP9SMp9AKhBk1ICLGvLGhs+ROKGYdtao87A4v3fz9dvTbLeN3i
	Oq1qSixqA0pdZlnrEA34AaOrJB8Yv0LJuh+bGkA6Vyjxg3F6uYmPDbn10HZeiTU8h+4ploehtcv
	gzCRCmD+LdPEX9UIMOmS27d7kwnskzNmrepgn1pleeEC2vJiZ3qZYz3eG0BxKWJXsmhDGHbOG/p
	6lEQxdExSNLIpKGWWl58arceEuPm0lrj13AeUytb8Onx1u9XnIP5imThtZKzA3nbBCmAI4K+9n7
	MePktNJnxI1wFlAtlQtf5BQKPxSyJ3hNVsjkwKRvM+X/HvwpnJx/BSO2lNaroEsBNoslgvTkycU
	x8xrpKWnAZUm5Ava+cCjC4/2D/zBzPNQq2zzHIX5/tsfNDtzMpoQ6be5PIcly2bzRGylwzI1Ept
	vKhTyz72kEmxD2MVHMtSib7BaHfO9FoB+Rk=
X-Received: by 2002:a05:7301:e0c8:b0:386:c724:cc68 with SMTP id 5a478bee46e88-386c724ceb2mr24787924eec.2.1796237763844;
        Wed, 02 Dec 2026 10:56:03 -0800 (PST)
Received: from JMD ([112.133.220.140])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm82811147eec.17.2026.12.02.10.56.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 10:56:03 -0800 (PST)
From: Atul Akella <atul.akella@gmail.com>
To: andersson@kernel.org,
	mathieu.poirier@linaro.org,
	s-anna@ti.com,
	b-padhi@ti.com
Cc: linux-remoteproc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Atul Akella <atul.akella@gmail.com>
Subject: [PATCH] remoteproc: k3-r5: Fix integer overflow in SRAM address translation
Date: Thu,  3 Dec 2026 00:25:51 +0530
Message-ID: <20261202185552.75-1-atul.akella@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.1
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

The SRAM address translation path in k3_r5_rproc_da_to_va()
checks the requested range using da + len. This addition can
overflow, allowing an out of bounds range to pass the check.

The offset is also stored in a u32, which can truncate the
difference when da is greater than the 32bit device address.

Use a u64 for the offset and validate the range using
subtraction-based bounds checks to avoid both issues.

Fixes: ea47c6887b6d ("remoteproc: k3-r5: Add loading support for on-chip SRAM regions")

Signed-off-by: Atul Akella <atul.akella@gmail.com>
---
 drivers/remoteproc/ti_k3_r5_remoteproc.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/remoteproc/ti_k3_r5_remoteproc.c b/drivers/remoteproc/ti_k3_r5_remoteproc.c
index d7d9756afed0..13795c753441 100644
--- a/drivers/remoteproc/ti_k3_r5_remoteproc.c
+++ b/drivers/remoteproc/ti_k3_r5_remoteproc.c
@@ -567,7 +567,8 @@ static void *k3_r5_rproc_da_to_va(struct rproc *rproc, u64 da, size_t len, bool
 	struct k3_rproc *kproc = rproc->priv;
 	struct k3_r5_core *core = kproc->priv;
 	void __iomem *va = NULL;
-	u32 dev_addr, offset;
+	u32 dev_addr;
+	u64 offset;
 	size_t size;
 	int i;
 
@@ -579,10 +580,12 @@ static void *k3_r5_rproc_da_to_va(struct rproc *rproc, u64 da, size_t len, bool
 		dev_addr = core->sram[i].dev_addr;
 		size = core->sram[i].size;
 
-		if (da >= dev_addr && ((da + len) <= (dev_addr + size))) {
+		if (da >= dev_addr) {
 			offset = da - dev_addr;
-			va = core->sram[i].cpu_addr + offset;
-			return (__force void *)va;
+			if (offset <= size && len <= size - offset) {
+				va = core->sram[i].cpu_addr + offset;
+				return (__force void *)va;
+			}
 		}
 	}
 
-- 
2.43.0

