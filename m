Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331420;
	b=t2GopHqGzBDqB8L8IccPBWKCoPlb1sacap5iAjcTQ73rS27B2JiU0T1rVmxGuJfVCaTY
	 M+Oi99UgZCe/x1bKTFS1tNSM+Qyje8F4rpqikiRaDWOPSxf6WOHwyhupM7JM8e+VBiBSl
	 lcXFYTeeBPHY1GKl/2Wv6/64p7ssjErZsFr7a7IqjfvvkhRpdY8Sgc+Z2V3+jsMknbP/w
	 7Nu+xvT75XRVswodqAHBJNAbQmH9jvKTRDeSCShIlUUIiP04ISzVotSlc6EthAQUjVBbR
	 7xOM2cfFARNLw59hlSDdMJiFPmml0ykb9ZJyK4/np0dyN5Cdnkh1aNkZvk3ru2ttRaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xbbpFklVZK9DFv+Ox35nSRZYigNQQFQ+Hf+eRZd1qoo=;
	b=Qy88TU0VVLA+ShtyqIioYo9t2GG4mce7VXlYsx/ha2xYkF5bINJ2XotjfZO6FYUvbr8B
	 GjpT2+tybz1OkVKepacHxYFUFIYI7tTcIoIbK+0ivVZEGeORqhl1OJFDaBaMK+5n+GUBa
	 /2W826BF12Xr4TLF4K+oiH0FhFQ/D5BTaClNAt+kPig9sGDfc8uMgSIDxI7eT9qIAoJrs
	 8S+7KotufXtrlhoiIZhz9lAraC+BsPk38j+4UURH5qGYiN461i1MkcZsxqD2bTf3YqNXT
	 ZXkMQS41LEjLj1UwKXOiuobbFtgHPNq/Q5kD634Hgp/YPRievGucxj1RLUHlMBzVAfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="uLEq/sg8";
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CABD606A68F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:43:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CABD606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uLEq/sg8
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so425467f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:43:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797331416; x=1797936216; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xbbpFklVZK9DFv+Ox35nSRZYigNQQFQ+Hf+eRZd1qoo=;
        b=uLEq/sg8NU05ProYnZouzosVw8ByCnOH83/AEZJtR5ql876MZ2xLfNMf+UpBEtJXpd
         27TvHEdpnt0muLHP0h3wMRIg7kghErkIoMVVP67tZJc1Pg7AKRv4uOs9OmfUQYp03QF8
         iw5xPGEWMg0j1eZ0N7rRYarwG/rbMbBpGLrjvKDD+NV6kLD2vRQhlD2eB+Jed9Gcn2KW
         YS1DIwlohJFTMZAun3j/tHNW5NzKOykKUBMP6zsBD3weCXINwPjQ/p55bF6bLqiMD9MS
         Tr1a51DtG7sZSjvRWRp752KLe6A+UnLzs4uv5qP3LqaGy+Ph1OFzfSDh5Fx955YLkuG1
         9fwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331416; x=1797936216;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xbbpFklVZK9DFv+Ox35nSRZYigNQQFQ+Hf+eRZd1qoo=;
        b=Gk6Uj7ls0Blkq/kI341/cYnA9VToRuUje7tQ/JF8/RxiS95VrOD6ddJQ0l3egiBBlK
         LZrxxNEuDyuhrCmy59MoS/fnbVgIOIxW8CCkwyyc7KEzF+5nVFyWoxDF3Io2K5Ur5q0F
         Dnmpd1ZJOERC5REzai0Ai6pM7yjyjXpEqgWpF/4/UqG/jhAOsJSQFoabf/6iO/qItf50
         hkkninipkIsynhg6slkDy5OT4uvbh1s6m+YrzgREo89q0ThyZXwA81vioqlElHX7K+j5
         7kV0Lb+Tby1Vm9FfZPdeXlXS0l2T2sxH82sGzU0oTGpBnnHYw30VUU5LihmRV2sgJIQY
         LmBA==
X-Gm-Message-State: AB4q+uGIy2/3QLsPMJHWfk4tEE01dKjzHq8LQ8UETk/CwE76zo5J67xx
	U5s7Acgc0m/PrJrY/1hiy6o3o/VQR39/rnDiJFfzvAuOJ/jOvoxaOpiAOrFepvrJ
X-Gm-Gg: AZFdTZegtupO6NAI2hDAIrvioxqgy1WXNfmq/QzupOJp/WIdkQS4d+KdqBTBKSBYH6O
	QCIY+P612WKw4qUmDf+aOIySEWynYU2yNQ2WUfVVx87YELtO/K/YjrcCIWglZ5lBeE/t3rSOV3N
	nh8Sn15aAspb/8dOAkWPkWZtAH8FKDohuYS9EkkHfbKZhttwMWCgkjToFefmgYgu2uBgok9GAhu
	EhoKZQRk5t+zP86idJWYqwTef+Hl3zYNd0mA3uul4jlE5aM+fpmyJpv1ijyK0qctonmlAOmdVOp
	bJNb47+HXtdcw1iqpEDzQTFbczl39kEEjOOFVoVL1PAujvgqKKuY+JkN0RHqNr2WBT9dgh8qZSZ
	yIFm4KgxXBljMwG/VWiZT1HBIAUHcZIqZcBWc0Q80K7jZ1UWzZeEhz5GOH9eqyDOOmbxTCG4BIO
	LkDy4VhNfLyyk4bi2j1mIJiuJ7YmVhHKvz6ayOHIGJ3sQZ64y9PVAPxhU6gdP3QREhsEgNdAnQT
	wppvgzKzTp07rQkyHPfPI8RhtojCO949e+kzu1h+IbMSp97TUAyvxNQr9RmS4E5Irz0Qs45eZc4
	i2PKWYeQY5eaoAHIieCSfII8hYS4YBKtRS7TQB4SGfJQLQt/zzt0n+FspnZwZ+KpwxH5ljVDFIE
	=
X-Received: by 2002:adf:e002:0:10b0:4e3:2d11:9f38 with SMTP id ffacd0b85a97d-4e55a2126a5mr11816284f8f.40.1797331416364;
        Tue, 15 Dec 2026 02:43:36 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b51sm2810436f8f.15.2026.12.15.02.43.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:43:36 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net,
	heiko@sntech.de,
	ogabbay@kernel.org,
	joro@8bytes.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 04/15] accel: rocket: Reset the NPU before detaching
Date: Tue, 15 Dec 2026 11:43:21 +0100
Message-Id: <20261215104332.1959585-5-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215104332.1959585-1-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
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

From: Midgy BALON <midgy971@gmail.com>

 the IOMMU on timeout

On a job timeout the NPU AXI master can be left wedged with
outstanding transactions. rocket_reset() detached the IOMMU group
before resetting the hardware, so iommu_detach_group() ->
__iommu_group_set_core_domain() asked the rk_iommu to stall and wait
for the in-flight transactions to drain. They never did, the stall
request timed out (-ETIMEDOUT) and the IOMMU core WARNed:

  WARNING: drivers/iommu/iommu.c:157 __iommu_group_set_core_domain
    iommu_detach_group
    rocket_reset
    rocket_job_timedout

Assert the core reset first: it quiesces the AXI master so the
following IOMMU detach completes cleanly. Move the detach after
rocket_core_reset() and out of the job_lock (it does not touch
in_flight_job).

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_job.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 454d465a3..10ed89725 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -424,14 +424,20 @@ rocket_reset(struct rocket_core *core, struct drm_sched_job *bad)
 	scoped_guard(mutex, &core->job_lock) {
 		put_job_ref = core->in_flight_job;
 
-		iommu_detach_group(NULL, core->iommu_group);
-
 		core->in_flight_job = NULL;
 	}
 
-	/* Proceed with reset now. */
+	/*
+	 * Reset the NPU hardware before detaching the IOMMU. A timed-out job
+	 * leaves the NPU AXI master wedged; detaching the IOMMU then issues a
+	 * stall request that never drains and times out (warning in the IOMMU
+	 * core). Asserting the core reset first quiesces the master so the
+	 * detach completes cleanly.
+	 */
 	rocket_core_reset(core);
 
+	iommu_detach_group(NULL, core->iommu_group);
+
 	if (put_job_ref)
 		pm_runtime_put_autosuspend(core->dev);
 
-- 
2.39.5

