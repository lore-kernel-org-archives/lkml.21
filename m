Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797393534;
	b=xZqkrdG9QsgrfjVf1ie+szLLUQMGRM17/ibVYVI7chSHjhZR+4xpNWQvSW7OaiFKruWH
	 OJNy4QJjxrWpcHqpRlkBtVHkVbcp+Rlfqv+gQxm7dvXTzxMumIhar5orc7Q465DuPoLFa
	 BN2HViaGjYIMznVWXCOAhEN719f4SZPxVr5GeB/wTtfxq3mchOUX0kc/Uap9d7blf1j07
	 rF3gTjQrOMZUBJSMdwbQjxe6y+8tlFAVCmSXjzaKrgSWeZa9WR7Z9hGwP2DObrtLpMUan
	 uEqIWsM+CttfvM5aKLHJrXb8tz1Ata3eAEbjv/gwYyKpdhDrbnQjJPjw5BQCMNDlMGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797393534;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=vhiKDUU2uLNk1gALobwpgFWtd2WKwF474X0XLjG2T1U=;
	b=na3GvmpJYcryiSHUMmBCF8f9vKsX5aqEAQNzTmB4lJaBFU1hy16gfme9b1sOLQk5IwqT
	 96qy46fxgbt5bpZn1e25DEmw7Il+KvsJo9PbZ9GlRHbvcAf1SFc6bvCAYGKzFsb3Eww/W
	 T/fXa5TmVcqGvrq+CW7qjb69FMa4PemhkNfMYRjmvkuCzgIN9Piks45bKssa2Z7tQ+lxp
	 ORtPneowNBLfsSP+FEvpDPjMaLsp/1TOP56XjQsrVJ61ZOndWgOKx/XlIy+hE+VjzPff3
	 bOnFUhRhSjvrtcVFX5Yx7Ezo9rhqleZ3IuBk/h1zJsOomcNpbJygPQUJwsblzSBpKew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VCEkEWHb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D8F9606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:58:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D8F9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VCEkEWHb
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-71d96a19c28so686855eaf.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:58:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797393532; cv=none;
        d=google.com; s=arc-20260327;
        b=TIs68i9swSuJ0+1Eu6KZRu7/HWfxJBd0/IKTiZOpTdXRhsz6LKb5BwokZd+4+PNOkU
         Q3qvCWzfdc8EOqYtPLCjSmjICUW0a0WTp/qXzbnuHNkBobqQsy/YlgD1/LFbge23uhaN
         jvZZ9aXvz3lfkoEANCqX6B/zc4ds/YDpqn0pALxUL5nYN59q3kr+tpLmb9ju+0YVH/pO
         XTY5UCEbctxO0vGilNDy1wm/IO9xYi0xxQs4VZEjHXt6gIxulFMod0KDsfisL3ow4vtP
         hbYpuUvd3cftkqTtsDidH13weSbweF9fKVwPG3P82oz4sNWcstvXTkGExshXkN+GJ9hm
         QcFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=vhiKDUU2uLNk1gALobwpgFWtd2WKwF474X0XLjG2T1U=;
        fh=qcSzLKZdvr9QC9BC2B2BevvFk5v84jWd2S1cq7YPtLc=;
        b=V6J7mfAQWP2Bb6Qj7Mq4wGFYTJsqUUKTE++kbv1xDuYcpZpVG6Vawsz7uQF/kt7F9G
         dIMo1CbqLgncWggqHBhZtNoA1+jY+118wX7YvAvTxeLAU0dKMmI3BLUx/38trQZTH6JY
         Q2jxG+o2Qq2Tey3hy8z5rApq0Youp3n8cZhoQ94jK3qUYhSwJuo/1eMOJwzaZWTYMamC
         yn4ceY4n2FV+Chfw73IV5PQjF6u9jyn7muWzcJin71xxS0uBG2uVCmJBYBoK7pSb2Zjs
         s/dXpRI25eRiawlEje+viMUOCAg/gnMdjEGK/6PjoQgHsZ9JBoK9VAS+C7dAgqODMC6p
         Puog==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797393532; x=1797998332; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vhiKDUU2uLNk1gALobwpgFWtd2WKwF474X0XLjG2T1U=;
        b=VCEkEWHbVqJmC+FItXBRMXVx1wD9owuyTkD7Tq0Meet+m6dV+DzGSgOXEdXemGp8/w
         Jo7EdQswzA6uGRKb/cFBsYUp14AEfIPkzQ7xoQWuoQK8ZXy/5qIAk69VjCk0mh4SS0fF
         VBo0JQRH18KQ4EKHdaTXFVxm16pWZz3Rno2G5F76FPE0M38kNCm9aVGSo+6WUEllS7oX
         ytieOcg51xbyK22KPwgLaiXaXa4vCtKVdhZngSdgZA20uTyGkdn51Bg5KFXWPA38yzRv
         5bxgPbtO3Q5NwUnayQMdVlh/DKj1aLMs1y5RwGnpoPSfcYCrx/gZ3/Sx7vmzxIwbk1l6
         HXiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797393532; x=1797998332;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vhiKDUU2uLNk1gALobwpgFWtd2WKwF474X0XLjG2T1U=;
        b=Qb8VWUQTOyeGPijvWS7n69y/vumL/x1h/0QVQWkhPgh7wcR0/C3WuGTnZP9QwW9fC0
         LdjV6z/94OffpOUMYaePUnEY5WNEI5VxBiIN2Pn45W7HfpvFp9FgBlHg7nhY+urr7orT
         usQ64jlq+Aw6ulWlf2ueVIDI9/u79dSZHJvWQIaF7Ugtmp14bQvcNWA8JoEyy6mH0NV9
         jgHd6/WyE/6RmtyVDaT2oO/zj2r9qJ7D/ZlfAhXgkEUzmwZ/KJqgXm9J4If0rLyPluhq
         7Epsp4gdtL2dvE84z3R9I7TPwnv8L/L6hD5hgZ53Mda+Vq56VkVvt0a3rYzUbjKYEDDK
         rlnQ==
X-Forwarded-Encrypted: i=1; AL+hErHCscaeES8fdXn7W8hcUrA7ihwBPN5NN1rt+J+A40Xyz8fyutYO/doVMtkXACbtqSPCgsPjOcofQwP7Ca0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEP52h4bacicpCgirf3hdiB3YafdeIr6Q7lE8IGArkvhsseXgt7
	4MuJiUw4DlRTQ5YR6ANx7qrAUsMrETqqaZLozSXG45i9kP9SMY+85FMyNttf3TMFEheHoEkwUlx
	l4iDy2FI3d77CyWejOm/m3hws6Er1TA==
X-Gm-Gg: AZFdTZcpiaj9O9I3K6dm1pIxdQFa3AWv2vOrJsTQ9Z84m5MMpRRMVtAoLY3E8fcOaEM
	c0SmA0aIGyvZSilLMRxjVJbo7IlKgxmhyImLKcz/EDjUKAgYkZKWbKDO9EvDwX4JeJkTqME7bBk
	7Vc/Sh1YtGb9IudB58pK4tYd4s+ZZ0JiF70dZa+nbNrYxWSM1vIcb02FHV/M4TAL5VLF3M5YJjL
	infTMsKwGLctsELhRSCNOy+ND862kqjtr3skALVOXCTTSJZ5ICavLsur7ecUfBoiI+5aB+xgBHV
	E7vGbI1iQrKkqTgGZS2kkTdBLQqtdmHqdOztL6vC4y6M2r+xna85GW9lPCyBJTBMTLNLw05sbG5
	E6TluG32evGCEsWf0O/L1reogSWv1XSe3golEjKiVocmqXTN80ar69vNt
X-Received: by 2002:a05:6820:ec1:b0:71c:2189:a8b with SMTP id
 006d021491bc7-71f6759472emr1068723eaf.32.1797393532442; Tue, 15 Dec 2026
 19:58:52 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: yy d <dangyuyan0427@gmail.com>
Date: Wed, 16 Dec 2026 11:58:39 +0800
X-Gm-Features: Aa3M54q4fJuf4rC9Hegrufrxz3EAFvtd7qnzSQDtQ2e9Fl-dCl8_byow_I9mU50
Message-ID: <CADCevRaGbVn6W6vqJAyKxzOa9mFUw73bVSSYV7vkYwnb4dEr2Q@mail.gmail.com>
Subject: [PATCH next] drbd: fix peer_device conf and rs_plan_s memory leak in drbd_create_device()
To: christoph.boehmwalder@linbit.com, philipp.reisner@linbit.com, 
	lars.ellenberg@linbit.com, axboe@kernel.dk
Cc: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

In drbd_create_device(), create_peer_device() allocates a default
peer_device->conf (32 bytes) and peer_device->rs_plan_s (128 bytes via
adjust_resync_fifo()) inside drbd_create_peer_device_default_config().

However, if a subsequent step in drbd_create_device() fails (for example
idr_alloc(&resource->devices, ...) returning -ENOSPC when a duplicate
volume number is requested with a new minor, or
idr_alloc(&connection->peer_devices, ...) failing), both the
out_remove_peer_device and out_no_peer_device rollback paths directly
call kfree(peer_device) instead of free_peer_device(), leaking both
peer_device->conf and peer_device->rs_plan_s:

  BUG: memory leak
  unreferenced object 0xff11000028301dc0 (size 32):
    comm "repro_drbd2_lea", pid 9396, jiffies 4294950542
    backtrace:
      __kmalloc_cache_noprof+0x55a/0x720
      drbd_create_peer_device_default_config+0x45/0x110
drivers/block/drbd/drbd_nl.c:4822
      create_peer_device+0x24a/0xa20 drivers/block/drbd/drbd_main.c:4363
      drbd_create_device+0x14b8/0x3410 drivers/block/drbd/drbd_main.c:4569
      drbd_adm_new_minor+0x451/0x8b0 drivers/block/drbd/drbd_nl.c:8192
      drbd2_do+0x63/0x230 drivers/block/drbd/drbd_nl_drbd2.c:1967

  unreferenced object 0xff11000039011d00 (size 128):
    comm "repro_drbd2_lea", pid 9396, jiffies 4294950542
    backtrace:
      __kmalloc_noprof+0x5aa/0x850
      fifo_alloc+0x22/0xf0
      adjust_resync_fifo.isra.0+0xc4/0x680
      drbd_create_peer_device_default_config+0x95/0x110
      create_peer_device+0x24a/0xa20
      drbd_create_device+0x14b8/0x3410

Additionally, in drbd_create_peer_device_default_config(), if
adjust_resync_fifo() fails, the freshly allocated conf is returned
without being freed.

Use the existing free_peer_device() helper in both rollback paths of
drbd_create_device(), and free conf on error in
drbd_create_peer_device_default_config().

Tested on linux-next (next-20261211), corresponding to the DRBD 9 rework
series ("[PATCH v6 15/21] drbd: rework module core for DRBD 9 transport
and multi-peer", Message-ID:
20261211175147.688458-16-christoph.boehmwalder@linbit.com).

Signed-off-by: Yuyan Dang <dangyuyan0427@gmail.com>
---
Reproduction & Verification Notes:
  1. Create a resource via DRBD2_CMD_RESOURCE_NEW ("r0", node_id=0).
  2. Create a connection via DRBD2_CMD_CONNECTION_NEW ("r0", peer_node_id=1).
  3. Create a device via DRBD2_CMD_DEVICE_NEW ("r0", volume=0, minor=0).
  4. Request a duplicate volume with a new minor via
     DRBD2_CMD_DEVICE_NEW ("r0", volume=0, minor=1), which bypasses
     pre_doit and fails at idr_alloc(&resource->devices, ...) with -ENOSPC.
  5. Tear down the resource via DRBD2_CMD_RESOURCE_DOWN ("r0") and run
     kmemleak scan.

  Before patch: kmemleak reports unreferenced 32-byte (peer_device->conf)
  and 128-byte (peer_device->rs_plan_s) objects on every failed call.
  After patch: kmemleak reports 0 leaks under the exact same reproducer.

 drivers/block/drbd/drbd_main.c | 4 ++--
 drivers/block/drbd/drbd_nl.c   | 4 +++-
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/block/drbd/drbd_main.c b/drivers/block/drbd/drbd_main.c
index e5fb543c3..090ef0148 100644
--- a/drivers/block/drbd/drbd_main.c
+++ b/drivers/block/drbd/drbd_main.c
@@ -4662,7 +4662,7 @@ enum drbd_ret_code drbd_create_device(struct
drbd_adm_ctx *adm_ctx, unsigned int

  idr_remove(&connection->peer_devices, device->vnr);
  list_del(&peer_device->peer_devices);
- kfree(peer_device);
+ free_peer_device(peer_device);
  kref_put(&connection->kref, drbd_destroy_connection);
  }
  idr_remove(&resource->devices, vnr);
@@ -4679,7 +4679,7 @@ enum drbd_ret_code drbd_create_device(struct
drbd_adm_ctx *adm_ctx, unsigned int
 out_no_peer_device:
  list_for_each_entry_safe(peer_device, tmp_peer_device,
&peer_devices, peer_devices) {
  list_del(&peer_device->peer_devices);
- kfree(peer_device);
+ free_peer_device(peer_device);
  }

  __free_page(device->md_io.page);
diff --git a/drivers/block/drbd/drbd_nl.c b/drivers/block/drbd/drbd_nl.c
index 1e879a3f7..9db0e9f9d 100644
--- a/drivers/block/drbd/drbd_nl.c
+++ b/drivers/block/drbd/drbd_nl.c
@@ -4825,8 +4825,10 @@ int
drbd_create_peer_device_default_config(struct drbd_peer_device
*peer_device)

  drbd_set_peer_device_conf_defaults(conf);
  err = adjust_resync_fifo(peer_device, conf, NULL);
- if (err)
+ if (err) {
+ kfree(conf);
  return err;
+ }

  RCU_INIT_POINTER(peer_device->conf, conf);

-- 
2.47.0
