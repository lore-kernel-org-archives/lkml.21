Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796213142;
	b=CRa9zskY9XgtlSeMd8q79Kq6iRIlFwltPlT/NdsxbbrdiKnzpKmBpaxp9vyLGWfSEEqT
	 kTIysGaWQTvz9g2VTCxvzeaVABSUFk7S1ptuiHzYAMvL69yMTlPW8vlLptuSX9knMHdax
	 47ab7RpwTPETi2WM7nKMxEYSbsrLItm+TSl5ve59Sp1vEhqiFHbPqEVm7UQVW++0flVPT
	 v2v+/wCXy0TWKEPIYO0wxSRBYEzOwSHFSv1ycjp9yFmdcZ9foArWDSilZFin3B0h03S0i
	 ExHd3NjYhnG2Es92vs/SYlJiJqbWsN13HHBL8c9f/HhXzw5Ro1mK4szb121kUzfeDDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213142;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=DkfRfvGLdreRY43ngvNYaRoaBoGeyvdswNXsDR+3dHc=;
	b=0lg3PTUk7YRGNcP0W5I4n8OkdCHQ7r5gXOJx/almIT7/4jl4BPpQK49dxJgfuMuJRvad
	 PBwytgmxbbdpMiQQZjbjwSwVrJwIFCZFXkw3XmqiPAN1yZZr20ZGIPHH4K2s1dO3ERNJD
	 mXJhC2V0xSXa72mb+Su7oVOnN5ipFHWysFUN6KLtcbwqkaYc/rlBReagrPhcYGfi7H7Rr
	 xWORpXoGlxU6uYm5MPrCgFSNpnjiMF9HmuYZuMOWdk1CyGhX4d/rt1hS0yRRqqFUa2PeP
	 2l55gWnhfmu/9aolh9psc7TE8fkNDBYwbcSQknUv2kon6D03qLaVygl50xAjhnWI3tw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ctt6f+oq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CFF5606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 12:05:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CFF5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ctt6f+oq
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3ae25dcbd81so125127851fa.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 04:05:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796213140; cv=none;
        d=google.com; s=arc-20260327;
        b=Uy/gb/rRg2O610wldNYDNOZNXbcS79rrnacz8O0J+zqA7MhpeU5v2BX+RayCpcTyoN
         6YrPoNXSYGwiN93iiMu05S5xhg0cWIoEtztRZYDi0ioJ77UzZJ6+yLAq5ULqVD6r42+L
         z2JdZ8wTCM4eQc5khZjYqnfofXqTM5VJTG+OSI7Rt9s3+kyCTCd1gJocyPzdBMBohaSq
         XoF3bgTjO72/bWS/mVSI3mMqe43horK4o04fZL3fxfin+bIY2eC4IzDZIFAUumYm4XNf
         Of0yIrmD1lS0O7evf9Kpx4sLaGPgysPkmeLiFEjDqUyeMRIxX9GYRU81WL5CXypvxBfs
         kQzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=DkfRfvGLdreRY43ngvNYaRoaBoGeyvdswNXsDR+3dHc=;
        fh=eFyDP8UyRo38KMI8h9l3dSbIeiunS3q8lCf7CrDE97c=;
        b=pP9odRGGAdMyNvuBcvVY477D9j7BiK89UjBT8O3fJF0NRx6vxCavb4sYkW95Tl8+mY
         4EZ1baSb721Bsy206hmBYR8nAXUFZjIdOTP/QEooGSTd6tEccR7k29xQWT9cmWm+YTW/
         PznDqsQIqvKduL6LG7U2s7mU/8VxO9V4AIgMzDG4nHCViRAPd0lKaN0SVyb/aaD/K8hL
         TM+zTdDFNCWsg3OsWsxeeviE6YV4qhUk6UJ0I2gLAHcVGCRzmvKfQ15Oq84NPMg8f2cn
         vht8h7UYTt9qjYwRf35COsiWP1ybBevV86l6XU1rCSzzs/Blp0R/zgburlYHelNTsULc
         ia6A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796213140; x=1796817940; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DkfRfvGLdreRY43ngvNYaRoaBoGeyvdswNXsDR+3dHc=;
        b=Ctt6f+oqFNPSIUMMreNSw7ntl3AnOT/vm25rMFCXDerETb6toqPlzS9EQkaXU0x7Hz
         dPgtJu4ihquRPMblBuCN5mJXiy/X+Qai8quK1PVKILM0Kp1he0l4L9cwN5xk1sek1ybX
         CZ56Zrl0fsRY0Sl8daO12RRoDKjLaz5LdxAmMr2Q1TGgqS2JAWAJyeBzwzJCKiPPKUC1
         Y5Bm9A+nnhFWDsDZxbwRgPHSUmsab9gn20Nxs7+TDn6e2krXbOq12Z9iN1byMJpINruU
         8UhTKwKZIHympsGvfOHI1h2UONix9exykR47lXW2UMwhXgtK5ub/q2oTwgEKE4fm14yZ
         kE/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796213140; x=1796817940;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DkfRfvGLdreRY43ngvNYaRoaBoGeyvdswNXsDR+3dHc=;
        b=ZLH6TktLPzNb4CegjK9PD4Cvi3wAyLJFqGr0xTOTU7+mXmQ7oH0Ld5g5EEEDetqFNh
         WLB515kRBKYmjNTIJQiW5a1jVPIUfotbWyXBjYtz4A998xCDC1Z2Y9ll1BEzltxI37I2
         PsoNroMGxUrrZ3fQdH65rUERFWBVHh54jAcRh3KGrGbgi/e0nnI20lASJ+D9ME8udDId
         xNOGvb4meAJzcwe5aFDQ2duwDvkS1urxfIiuxCMCFF57BszMawoYeY9wxhRy08i+vBi/
         H7B3AErws55TbGrpkdizZKJUtSW7YXu0oZtHDOjNgswt9nWfIMPV2sxJnaeO707ttQyM
         yHpg==
X-Forwarded-Encrypted: i=1; AL+hErEIkgE7aiAwS6RhQqCF1xENJXh3RYJrE14Ur/loukSRdvnd2lA6JCabGhXxuWGI+uR+1LV4fzWOtKick/4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+rbTQj41KenlsoumP31/nKR1UWIAPpwXiQJUIbzZg+fysv3EUI
	nN7fof5IYdxYyjRQWrzeKyqh4TGvke3jX/gOfiDd1qLM9vo1KFyq4RX11ksn9MSEZ2xYGuNm1n4
	nnWW8jbp7gQASTTD/Ci5qc04D++0IgWtCZH/6lizsgqGZ
X-Gm-Gg: AZFdTZdcIwuh1c7SUhYi6/Nx3AELfDRyvcg+XtkTKDC//vNDly2rI6Babaa76YzwikO
	N1yNI0UKdvfQ+euEv+vX667JvHEAVE+TuibJAmVgyGfOXEO65uIrFYywhIyYmERlHWU4ilhr8Tt
	1twhfrwcp/TCn5qLXdwUjfhYvUeI2gU7aczTIdXGkK9tnFr1czr+kN93PXvI6LvaOIJ/KKgVgFm
	9X1SSGS0S2HcVz/N9CWnu2UX2HtGsyLqNuU5ZB7rCKDSew/0HHwIqVBm6s8KfIWgqy766ov+lze
	5ijdpKJNp02wqabnmQeg6UALjR+3OMX1MJAkv7QN1GUWrtN5cUMJA0JjG+AzAF1Fd/cn8R5B1no
	U6XZBHsnHJSZXwH7qlGR4P1+/CDoa0QKsZ+xAwMGW1i1nBSmzhcVaBcXCKOWuEzZ/Q8rvLQU6hC
	LRmjE+bO4KYwgIC3uKjEixfJX1hNXoTv0LMNlulDle4na3JRvrYaIEXVl7twE9NhgtkxXH+Kte8
	PK4IaAn1eMsLYImqsVTwns=
X-Received: by 2002:a05:651c:50e:b0:3aa:fd7d:6164 with SMTP id
 38308e7fff4ca-3ae7fa96a1cmr119377411fa.25.1796213139997; Wed, 02 Dec 2026
 04:05:39 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 2 Dec 2026 12:05:38 +0000
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 2 Dec 2026 12:04:38 +0000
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
Date: Wed, 2 Dec 2026 12:05:38 +0000
X-Gm-Features: Aa3M54qwIaHy3F8lYvAsym66spokJDSC8IIYd67W-D-ngCeMaBB7DJpgd_nM8GA
Message-ID: <CALa7h7HH42NPvqrKW_Dn55rGWO7CbG4E+yqVN6AdD=whY8078g@mail.gmail.com>
Subject: [PATCH v2 1/2] wifi: rt2x00: set DEVICE_STATE_FLUSHING in rt2x00queue_flush_queues()
To: stf_xl@wp.pl
Cc: johannes@sipsolutions.net, linux-wireless@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: Bin Luo (University of Electronic Science and Technology of
China) <luob87709@gmail.com>

rt2x00lib_disable_radio() flushes all queues via rt2x00queue_flush_queues()
before teardown and uninitialization, but unlike rt2x00mac_flush() it does
not set DEVICE_STATE_FLUSHING.

Without DEVICE_STATE_FLUSHING, rt2800_entry_txstatus_timeout() uses the
2000 ms timeout while rt2x00usb_flush_queue() only waits 10 * 50 ms
(500 ms).  As a result, any TX entry whose bulk-OUT URB completed without
a TX_STA_FIFO report (or was cancelled by rt2x00usb_flush_entry(), since
rt2800_txstatus_timeout() gates entry into rt2800_txdone_nostatus()) is
not drained during disable_radio(), printing "Queue 0 failed to flush"
and leaving rt2800_txstatus_pending() true when rt2x00usb_uninitialize()
runs.

Set DEVICE_STATE_FLUSHING around the TX queue flush loop in
rt2x00queue_flush_queues() so pending TX entries time out after 50 ms and
are drained before work and timers are cancelled.

Fixes: adf26a356f13 ("rt2x00: use different txstatus timeouts when flushing")
Signed-off-by: Bin Luo (University of Electronic Science and
Technology of China) <luob87709@gmail.com>
---
Changes in v2:
- Per Stanislaw Gruszka's review, fix the original issue by setting
  DEVICE_STATE_FLUSHING in rt2x00queue_flush_queues() so TX queues drain
  before teardown cancels work/timers, and move the separate TX_STA_FIFO
  URB error/teardown handling fix into patch 2/2.

Validation:
- scripts/checkpatch.pl --strict: 0 errors, 0 warnings, 0 checks
- W=1 KASAN+LOCKDEP build of rt2x00queue.o: 0 warnings, 0 errors
- QEMU KVM (v7.4-rc4, KASAN+LOCKDEP) with dummy_hcd + raw_gadget
  emulating an RT2872 USB device: both sysfs unbind and physical USB
  disconnect drain Queue 0 within ~50 ms (rt2800_txstatus_pending() == 0)
  with 0 "Queue 0 failed to flush" warnings.

 drivers/net/wireless/ralink/rt2x00/rt2x00queue.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/wireless/ralink/rt2x00/rt2x00queue.c
b/drivers/net/wireless/ralink/rt2x00/rt2x00queue.c
index 4b84249..3900ef3 100644
--- a/drivers/net/wireless/ralink/rt2x00/rt2x00queue.c
+++ b/drivers/net/wireless/ralink/rt2x00/rt2x00queue.c
@@ -1058,9 +1058,13 @@ void rt2x00queue_flush_queues(struct rt2x00_dev
*rt2x00dev, bool drop)
 {
 	struct data_queue *queue;

+	set_bit(DEVICE_STATE_FLUSHING, &rt2x00dev->flags);
+
 	tx_queue_for_each(rt2x00dev, queue)
 		rt2x00queue_flush_queue(queue, drop);

+	clear_bit(DEVICE_STATE_FLUSHING, &rt2x00dev->flags);
+
 	rt2x00queue_flush_queue(rt2x00dev->rx, drop);
 }
 EXPORT_SYMBOL_GPL(rt2x00queue_flush_queues);
-- 
2.43.0
