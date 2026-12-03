Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796282126;
	b=BTaZdklGq8/FUD+QTsEE5KwrEwdV8U7G4CH0q3VfpAZe+Z5sTU+R1yiSjOzFgcFGV5qo
	 4N3XfxygWD+whE1oepo7q1AvUwOLz6BtVnJrClZhSJ+DTa9HvJszEDaXo8+oCHLxKL97y
	 FHKjkjp5cC4KU2ZKX3pyfhO2s4nvBBY46WS24VSWCIoMAt01pZMgizMZGloWPS+y9rN0C
	 mWXmjP474qphcY9sO/bg+JKgmef7/Xpl7lcB8NQKNQPj4l5N/mTUrD6kOnvfFOURzTOcG
	 kwRKZ6DF7JowcBaFcmaCnMjG9uYfrmkgGg2bgI0fHyGSKgA9CSgKL33qcK1HEbfWyRg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796282126;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=mnEv9LvRYRV/MH+GYwFzwc6B6TacGtwZuPLooICkcYE=;
	b=mcjwuthiL3WTfyrqcsZjdYKhOZpQB0VRhj9j4Wws4rXou6zzKGHcGBrVPIoX9twbm9W7
	 WoGLjr84R0wpzUAyAWPqJqdslDV/e7NIonBXTyF/KOemfDzL+riRy19WVtf0t/F3+XnJG
	 iGWjksYOHbf1EcqGyVCKX43ZuNOwqxK7oYza2X7ZRhNxl5aAUMhvyHUnFqjsRcAaJjoN/
	 W72TuY6AzBM9iEjj9A1JJAu40yynkOHZtYH6o1xgPsBuNqjU4UpgkXvTgce0XJwpZyhSz
	 N2n2Iusx6fZkOwOUofPOum5Q/Dv2WFbHRWk2Z+9H8O9AucuXGY4iIsIyuiSGnn+HIfQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kD7OH5gu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.180
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com [209.85.208.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB32F606A680
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 07:15:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB32F606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kD7OH5gu
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3ae85add4dcso96003841fa.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 23:15:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796282124; cv=none;
        d=google.com; s=arc-20260327;
        b=SOIs7Xa2YMbz91TruRjp5/WZ3jsgN1K04LwWd75jgQsdotLDBVxojREC0oX1D0MA4V
         peF7wrSOmC33UAEy6wY8XQwJDvCpBvVeMo9UbYqUqJuJkl9RPBkLNH/akioInzjbZpEm
         BPJ4g0e+bPVaStAuAk3+FAhP09wSShZ0sfdC2PDlZI2+YWJbrerqpiMDk/CCPm9W1MCA
         OS37fbefI//htEsMVCGkWLGiy/GVPB0/OJRy0i2XFzIU3ax7PDLfzHAS9pxJ4CfKDgea
         pioVnGqz0oK51qOkCqDMKA8yTSveilmy6xOAjtg4e9w19Cmdi2YbBUfVTlaQktTQeymt
         DaFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=mnEv9LvRYRV/MH+GYwFzwc6B6TacGtwZuPLooICkcYE=;
        fh=7Kveob0jpqspDad7ouh9hKqaroifxmfM8KzGv4B4P6U=;
        b=qulGd4pilDt24YGY/hLKt2OvCMwmmjq0Ei78G6qDAdDF9iBAsk4dydLaraPIcSMy5p
         Jz1LEAnEufVoch63MhKWXH3kKSfo1srKgNh91I5A4JwBj1e+iGbh/B8Wxidy0lWZTxAJ
         keFsyaVjLtly9kgKPGtSNnZi2RRo5alowV4bHEpQY3eAtuX2FsLYhGprDS9KZ8nIz/FY
         8NWA6N2CZfe1jAXYFyUxUdiL0G88cSWki0WAyon7JGQ8SxwfvcBAkeHARrZeRwz0j7JK
         Vtt2K8MZVLj90MsMevKqxO6CjOU0NBedKp3IQc+/kFhG3ImKFt0USJCwibkt8yRzRD/y
         CNEg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796282124; x=1796886924; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mnEv9LvRYRV/MH+GYwFzwc6B6TacGtwZuPLooICkcYE=;
        b=kD7OH5gu90JvBQ0rE6QnAbsIafesVe5gwzI5/IyRbwtArLjQfnSBrP/HCLCcCXrHkc
         hYsqSaoSlxIqMS+Ex4ei7EcXoLXvIT9yjYfHt3GhkY4EVlrAwsjBI0qQb8nvgDUneDfc
         sK/1+iUnBbWtV7wgeHa6uesJnxRM1a6wNrsCMOmzRTNiVOp0SJbjy51DfsQukthBX2VW
         EkylIZ0WW2340CbynCAHOGoVAVBGRcyxcB0IVjo9fZ2bg5UuU+Kw+QgziUip0zPCXJ2p
         vsKV/3vl8gCTMifIvwaMSg5RXZ9uxa6lYarnkVA2exIHQP0iMBLhyn1QRiLxfkUxE2Cn
         KaiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796282124; x=1796886924;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mnEv9LvRYRV/MH+GYwFzwc6B6TacGtwZuPLooICkcYE=;
        b=viCW2JuECgmL8nsPqAvSYi8d60nKCL9Dmk72y5m6qWLI+HKIOZs41lpK5elhzmCOK3
         OAuCFPVUBkPQ+dRP89LQENWGc6LEtBFLsNfCiFtmWxxdpPZvQ746GgKtOMgU8v0MgpHv
         cxqeikRAXwJ6Um83vqpEIABxSm7wTM6vlcs6/DBhHVp9FfX7Wx44TmSgzHY6jB/6Tp4/
         5CUt8XvFrOIm3cbSMHhNJk0SZhO2RpJ9Smz0xkwb5kvEGdYbhjkg4G+sRV/j7Ku3BtC5
         7Kd02oYqRmqmf5watxQ2UQjxnskEc8sPngAM4Xv+8B+LiRBeRIRLBz0nruWvxaIYmS+Q
         7IRg==
X-Forwarded-Encrypted: i=1; AL+hErGfHsFppgyGrlJHZb/mm2yn9JKe3Mlk9YcWLp37xedNOBzskEEBwHpnFVghzOx3xpo5n6F/0kgwyoMH7+Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z/MOBQlpnUERAp6nJ2Pia3cZs1oFsZEXw8/Qb3Yceq53ym3Rw3n
	ylClZUgAebPDpuS7bmwm0XbDBfWyiHvdCk2yJONGk1wkO6KWc/p+ps6daC4e2FaDRESIhvjW3kW
	BZSoHXL4QDcc+1BAwUuXx+nHRV28rbI4=
X-Gm-Gg: AZFdTZdlEdpIPPexXEJ3/Jrk3RZDVj5P6JESBiPcrxKJH1bDaLstJh9xffXSnlHp3bU
	ITi7lrWZh64rGlJWv/GxxZJRTDGb+Z6P99AADOXOru+Ba3y5kxOKdWHPORqjGRnIyZh/DM7f7/O
	aXJNT5mRyeogMCXfl9/9vuJ6IDO+ezlz7MwLIDe1I2q1EQvOjHS5cGTBfxtS7GrtU7sXaQNXzSO
	vvUXVVdWDKqJjz1ZBMh3j8ZAEIVMuxVk58HuMeW4zaAUnWjowx8f9uHo8ior/galHuvSkgqQJct
	ORpvDG3MvwMt3wzGuCE/v6V1E2R9IF8EjIFagFvOLa4cmB49nJmMVR6fqIimfGZ4WO+9gJKqRp/
	GS81tkRnQB7NmpiURB/RpUIqVfB608BH5D5QGCelDd0qMtutrpj4moZ2wbPUq4QiP4DcncZEnCX
	mwPhB1Zi0xgQSNapaHpeNPM7QC5Ok0HRl9n7X6ldpQIr2H2r/3To2Kf4Y5wSn6W370eYFmo6jj/
	H+O2jUF04sDyWOd1KgLzzo=
X-Received: by 2002:a2e:be87:0:b0:3ae:bb4:ce36 with SMTP id
 38308e7fff4ca-3ae7fa43839mr126468151fa.24.1796282123777; Wed, 02 Dec 2026
 23:15:23 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 2 Dec 2026 23:15:23 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bin luo <luob87709@gmail.com>
Date: Wed, 2 Dec 2026 23:15:23 -0800
X-Gm-Features: Aa3M54paqU6MmpoQOucMvwPDW665TYmDHjxcRZJB4EE09M1mCriANnshvlDI-p0
Message-ID: <CALa7h7EC9DV_3Y_gbQFZPKp4twti4=jPsvYFPfwwsMBPS0KXOQ@mail.gmail.com>
Subject: [PATCH net] nfc: nfcsim: stop link and works before unregistering
 digital device
To: david@ixit.cz, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, horms@kernel.org
Cc: krzk@kernel.org, oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: Bin Luo (University of Electronic Science and Technology of
China) <luob87709@gmail.com>

Commit 5e7b30d24a5b ("nfc: nfcsim: fix use after free during module
unload") partially addressed a use-after-free in
digital_send_cmd_complete() by returning early in nfcsim_recv_wq() when
!dev->up, but it did not close the race completely: nfcsim_device_free()
still calls nfc_digital_unregister_device() before setting
dev->up = false, shutting down link_in, and stopping recv_work.

While nfc_digital_unregister_device() drains and frees every pending
struct digital_cmd from ddev->cmd_queue, dev->up is still true and
nfcsim_recv_wq() can wake up on an incoming frame from the peer device
(or timeout) and invoke dev->cb() -> digital_send_cmd_complete() on the
freed struct digital_cmd:

  BUG: KASAN: slab-use-after-free in digital_send_cmd_complete+0x76/0xa0
  Write of size 8 at addr ffff888007d9bb20 by task kworker/3:4/66
  Workqueue: events nfcsim_recv_wq [nfcsim]
  Call Trace:
   digital_send_cmd_complete+0x76/0xa0
   nfcsim_recv_wq+0x30a/0x6c0 [nfcsim]
  Freed by task 64:
   kfree+0x308/0x530
   nfc_digital_unregister_device+0x1e9/0x2e0
   nfcsim_device_free+0x2d/0x1c0 [nfcsim]

Mark dev->up = false, shut down dev->link_in, and permanently stop
send_work and recv_work with disable_delayed_work_sync() and
disable_work_sync() before calling nfc_digital_unregister_device().

Triggered in QEMU KVM testing without kernel delay injection while
unloading nfcsim during active LLCP traffic, and verified fixed across
200 nfcsim load/unload cycles with KASAN, LOCKDEP, and DEBUG_OBJECTS
enabled.

Fixes: 5e7b30d24a5b ("nfc: nfcsim: fix use after free during module unload")
Fixes: 204bddcb508f ("NFC: nfcsim: Make use of the Digital layer")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo (University of Electronic Science and
Technology of China) <luob87709@gmail.com>
---
 drivers/nfc/nfcsim.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/nfc/nfcsim.c b/drivers/nfc/nfcsim.c
index f8e5c4d..f3ddae6 100644
--- a/drivers/nfc/nfcsim.c
+++ b/drivers/nfc/nfcsim.c
@@ -411,14 +411,14 @@ static struct nfcsim *nfcsim_device_new(struct
nfcsim_link *link_in,

 static void nfcsim_device_free(struct nfcsim *dev)
 {
-	nfc_digital_unregister_device(dev->nfc_digital_dev);
-
 	dev->up = false;

 	nfcsim_link_shutdown(dev->link_in);

-	cancel_delayed_work_sync(&dev->send_work);
-	cancel_work_sync(&dev->recv_work);
+	disable_delayed_work_sync(&dev->send_work);
+	disable_work_sync(&dev->recv_work);
+
+	nfc_digital_unregister_device(dev->nfc_digital_dev);

 	nfc_digital_free_device(dev->nfc_digital_dev);

-- 
2.43.0
