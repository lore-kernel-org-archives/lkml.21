Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268739;
	b=0leFz+6ymG8CIwnEbxMi7LvqIyEybv+zPINKz7Ow3v4EdXe7O0SXZ6UWbUmFNa6PCKsM
	 7qn7gdvxE4706edEj46dwP43lRbFiQU5i/1Iy0tDDMmhuPRZ6lEZsHiBpSWBzqCeM954R
	 J5awIFbi5Z3gpBopl/He9eR4U4T1cuvLMu8z+EvPsbtg9zWmP+f1eMeNFsu1IFkN7/3VH
	 MvGh7U+aNJLi2XGCUV1J/mJIcqgIATBMmenlsErYXKcQloKAXFaxSEEOAT0w2TLBivGEe
	 BttIrLnos3kwfHrwaZEhPZ2c2lBWtNxC3AEQrYdrcaLtf83oHmBs+cKtaFuyB5CS6ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268739;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Q7VejzluahB413sTrWWLnYe2BsaXRdEWSjCUH8Ei98M=;
	b=M1RzGGjLUpqkBtwflQLzb1Ty7OTKhCg8zxuRYcpONRnxPD2D//j0KbqI2BauqroY5ZmP
	 6hI4Om43Yb8lUysan84e0/XrLva3dnHYqyc04MeeUu278+/jPW7647CGx92HW+xhyJkMn
	 HxFaS311gwiD1zZVxNQeZZbwVzgf3UD03l4vU4h7wkljjk47AJKWPLllw+rqNo9k0r71A
	 dN37HtlW0D29kyGPeK847d0bTmWuuzb8upTQh7VlHgw6XnRUC0vTT2xy7EoEDbAKa7c/X
	 lGPtOlWTbnxx61rNkVKYvf1snVzB3w5C6iDUsCpPu37OGtU9vPFMW5zeXzO+tazm+fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nr691y8O;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2460C606A68A
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:18:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2460C606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nr691y8O
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8e1a4dbdabfso2408517b3a.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:18:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797268738; x=1797873538; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q7VejzluahB413sTrWWLnYe2BsaXRdEWSjCUH8Ei98M=;
        b=nr691y8O+FmqNCLFnMUDzIftR7j5CfeAtFa5xLpdOHHTZUgyTNd4sbwIU+YLPBFvm4
         +zt7WGChpSA5Ti7gvVmG2RYsHKF9V2iC3qwQkUB4MKJY8VOD0QgQViNFojOhCugO9gBR
         RR+g35PBjoW5qu7kAD0AoiS+PiisL6GteCwP7dRMa2LWj1evqlvkade4DOZqR/8Nve5w
         jYR81xX68f89YkJAVvpTwE4JkraESmMBAvcwFUb4HsDD8ge+ykkr/pUa0fjaUhuFkWQL
         Yi9jNMXAzZ6+/P5S1ZY3F07yCNBAyxfiif0/keW4X5gBKWnNGhH3LddTFjBY4Btx9kLc
         ugBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797268738; x=1797873538;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q7VejzluahB413sTrWWLnYe2BsaXRdEWSjCUH8Ei98M=;
        b=Hd46yFfB0svBBS0BKeIMKLsstf4PkAy9HLmeyqs2NzuNoLevyIIo1ENI41t0IYJ7cp
         WIsY85nZf/Dq/vwteMbq3aFDYod4hMb6Su3WK/jkUMwbD/w38QdWH2zmA6OELwTTH7IH
         0//lLSXKVyCgsWNMI0t/OKLmeOzzqHd3duC/rz4R37xtW/C081nij86kQYITfmT8Mtvt
         hshw4mFqRIOd1Q4rVBidfg589In3yAvQozSCEo+TdFC3wRqz5DvfkdvNm1hyeZrQUYzo
         VNJwJpGZUctKUAOmNtjXlR0VIsFRrqmK42dEFPbl+k2GRfJEThcmHUscO4zzoWEsicte
         XCFA==
X-Forwarded-Encrypted: i=1; AL+hErG6/IsKAvh5W9h02xywAK2+m92jk+k0Fas/1YydhiJHH5jvewBQO/7/kCvzPNZLPBJx1XsgRw1brUEBKLY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGhEnmbOg92zND8jYxF/asGUQX6A+PZk/vAbtsEEpxeXYO+JaZX
	jh5Y+Jk+HvUei1L3c38ksY8t8y/aRejBirpCBj1fbgB5xNxe5TeDqQKT
X-Gm-Gg: AZFdTZcO9ww+wOUsXfS12aeNwWweIEWXUxW41YVP4jbyVIjgmJPCYgLSxPul5WVRid3
	S1gtp9cEfeMYZhc0UBgGHo9LIAOmumIjfKO/jX7YxvJuOjIFlYFKLizJh/Q8GiVN7II5BbwdX7x
	QBww5QPzJ68Q7zlkBmkex1axr7Dq7+d8VdceQeNw7J4mMn1MOQ0NNybBPdctz2wl5/i4sEZaDHc
	cncQs9dZnx40Qul9MH8v4ppZZgHmgt6/tIqMy0VExjJG30T42V/bq/qIqQgeSZ9dL0ZiR9+inIh
	TTIzyDwlpnwZOJC20qS7YpK3Y2E/hUPowg4R3vm0lH+VxZLfSa48MqtBkkpu7JQhNDQKCz2OnVk
	jtWc8uPz0RZi50BThH+/43nml1aFpUN/PYZkFV+YVHuCAm8W+z/ZJIRyldMD1SIrIeeitY8M+a+
	C3nvHqaT3f6yUKSDQxYcMdws7c9vGnB3TJMEk53tZ0rycVVsEAaHaef5M+yRWWpes8cgWyMS5VC
	lT9+tduEXRHyPXthL/sKx8inz2q/z4YdKfLBf164W+dSlwk9JYGRuPkGH2nwGnnecWOAY1EIbe/
	MX9RdpDPsn2C3Uos
X-Received: by 2002:a05:6a00:8c05:b0:887:1bcc:3c25 with SMTP id d2e1a72fcca58-8e984bdc80bmr6566186b3a.51.1797268738388;
        Mon, 14 Dec 2026 09:18:58 -0800 (PST)
Received: from dell ([185.220.238.209])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea422ff157sm4155584b3a.1.2026.12.14.09.18.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:18:58 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Jacopo Mondi <jacopo.mondi@ideasonboard.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>
Cc: kernel-list@raspberrypi.com,
	bcm-kernel-feedback-list@broadcom.com,
	linux-media@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] media: raspberrypi: pisp_be: Avoid double teardown on probe failure
Date: Tue, 15 Dec 2026 01:18:54 +0800
Message-ID: <20261214171854.68608-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

When pispbe_init_devices() fails, it already unregisters any created
nodes and subdev, unregisters the V4L2 device, and calls
media_device_cleanup() before returning an error.

Jumping to disable_devs_err in pispbe_probe() then calls
pispbe_destroy_devices() on the partially initialized and already cleaned
up device, locking a destroyed mdev->graph_mutex and calling
vb2_queue_release() on uninitialized queues:

  DEBUG_LOCKS_WARN_ON(lock->magic != lock)
  Call Trace:
   mutex_lock
   media_device_unregister
   pispbe_destroy_devices
   pispbe_probe

  KASAN: null-ptr-deref
  Call Trace:
   __wake_up_common
   __vb2_queue_cancel
   vb2_core_queue_release
   pispbe_destroy_devices
   pispbe_probe

Skip pispbe_destroy_devices() on pispbe_init_devices() failure and jump
directly to pm_runtime_suspend_err. Also destroy node_lock and
queue_lock in pispbe_init_devices()'s err_unregister_nodes rollback loop to
match pispbe_destroy_devices().

Fixes: 12187bd5d4f8 ("media: raspberrypi: Add support for PiSP BE")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Notes:
  Compile-tested with `make W=1 drivers/media/platform/raspberrypi/pisp_be/pisp_be.o`
  (0 warnings). Reproduced the DEBUG_LOCKS_WARN_ON and null-ptr-deref
  crash in QEMU/KASAN on pispbe-tdn_input registration failure, and
  verified 10/10 iterations return -EINVAL cleanly with this fix.
 drivers/media/platform/raspberrypi/pisp_be/pisp_be.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/raspberrypi/pisp_be/pisp_be.c b/drivers/media/platform/raspberrypi/pisp_be/pisp_be.c
index 8fb72302997..e87d55554ee 100644
--- a/drivers/media/platform/raspberrypi/pisp_be/pisp_be.c
+++ b/drivers/media/platform/raspberrypi/pisp_be/pisp_be.c
@@ -1578,6 +1578,8 @@ static int pispbe_init_devices(struct pispbe_dev *pispbe)
 	while (num_regist-- > 0) {
 		video_unregister_device(&pispbe->node[num_regist].vfd);
 		vb2_queue_release(&pispbe->node[num_regist].queue);
+		mutex_destroy(&pispbe->node[num_regist].node_lock);
+		mutex_destroy(&pispbe->node[num_regist].queue_lock);
 	}
 	v4l2_device_unregister_subdev(&pispbe->sd);
 	media_entity_cleanup(&pispbe->sd.entity);
@@ -1739,14 +1741,12 @@ static int pispbe_probe(struct platform_device *pdev)
 
 	ret = pispbe_init_devices(pispbe);
 	if (ret)
-		goto disable_devs_err;
+		goto pm_runtime_suspend_err;
 
 	pm_runtime_put_autosuspend(pispbe->dev);
 
 	return 0;
 
-disable_devs_err:
-	pispbe_destroy_devices(pispbe);
 pm_runtime_suspend_err:
 	pm_runtime_put(pispbe->dev);
 pm_runtime_disable_err:
-- 
2.53.0

