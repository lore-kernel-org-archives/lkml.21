Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796030875;
	b=KzwEOnoAcJLaduA+pbfQNzwnKfBY2rEpVgxWiBxaBy6hItqv/H9RmiWBxGp1wfiZupUV
	 UrtgPl0y7tt7/syIA7lOU6023CZxUuLk/xsHs41lpiJD3EgiIFh0uPQYOrIEV1jP1tDtZ
	 G8IK262XDoPhmMEkqL9KrrK04gpBFiASVXao5teBraycvUVK1TvGCrOMnXTpg/pUs+ItH
	 F1v6wjcqxcCM2cuJk3cukKIP3j0LerhmHI9AehzAz7XQ6JrsV09j5JAZJ+rRXFi+RBjaO
	 m97fBXyZsI7BD5roG15JNMm4ypqKJau0F9K1Pz7QH3Z6Qf/GBBQCXB+EXEjYsuWz6UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796030875;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=geXK8Gy7hjAVGNCvZIhquGkomN5djzEM6EhdRVSjs8Q=;
	b=ovgwvv0sA+YEYf5dc9wjshLi4w0HY6ti+z0n9Ukhgblxcr153fM7LnlfpM4evjyddPM6
	 kEPepy+Hx7Q0yRxMLMo/ZieiAIdrug7INbGRF2FwjKC5dBG9z6/8G6ylGB1/PDzZGny2K
	 c9JrLYK6XqvHavptoX9Q2aHkZl8Spj7SjQgBgJCxcYSDbsNdjgSHHiT7Gl5Lr/VISGw53
	 RR4xllpLJaPEFtmcwhI0HTxI6rPD4/q7baQqmPVnZ87x5e+Ve2E+qXJ2Dk8gSt/g2HdiR
	 EY6A39uJRtQ4V2D4jgZXwPOpvGPCC8o1x2V+8a1VlfzFy0ICYeP9yxzFBW1ktGIDXag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G32CTR1F;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88AF4606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:27:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88AF4606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G32CTR1F
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b43d6c3485so1354388a91.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 01:27:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796030874; x=1796635674; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=geXK8Gy7hjAVGNCvZIhquGkomN5djzEM6EhdRVSjs8Q=;
        b=G32CTR1Fg9B5/fsECleiwvYyqubd+hlC/sme+hbkVXvp7809nP5UTo4YvLqzhFHYou
         2X4WJbBNlRir2ja6S/GCDAH0KRyuPSXRu8fRpypDHVtAXR1o2gdZKfwocHgbz8auDuOi
         ik3KBx55k/bxH86hU6zbn0XIctvJnZKoGR/N1V3l0wBZ9kUBnUSub1EOAy9rBymFXJEP
         lq/fQzn2bZNU9asmVoqpazEa+xTVUuM58nZwqrcMlTlpT7duDLZWCfjCsIMzowSFPPPs
         7wPyZRxG6rUg1pJX5uAdV6xNWpv/jD5PM+0M74BWOoeA9MKyqxgoJm3AbhgUDwYzC2gM
         /6uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796030874; x=1796635674;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=geXK8Gy7hjAVGNCvZIhquGkomN5djzEM6EhdRVSjs8Q=;
        b=sfNKAmOlbjJxspm0OVItzlGQS5NaV3Tvb7cX/2MXZJ/3lObrTKJiG1g5Y5ywz3IudV
         Mm2gYyWRvcqnXBkHSWtLYdCTWSLZYCQ16qzQM3NjXVUMwD+LFo01ZqT66nnUkUciTWi5
         IS8dS8aaGjPvgRrjq1fvg9pdfPic2qL5wiosfhfqpJJrjpaGoxJkcScqQzPbTqpcsUBj
         OZhlReS5+fVJus6TI1PmbtC9nLj9dF9eFLhecqhnsZdZTY0Giixpgx1DN7JkmCrprA2r
         M1Zu6eDRLEnd57SUfyvoz2grONo7Eper3AUa9XN8Wm2TsX5VpZziOPmDUPEK6OjpDG3g
         t8Kg==
X-Forwarded-Encrypted: i=1; AL+hErG+igchQxBCP4rTSjq/swDhZZ7p7PKBVMvF2Pk9DpAga0CnaP8GMpKy7GAOgGBDInl9OLkjWfmxYB2tTSo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+UoDg926m94/vAja1s1VOYzlJsjMgrknNoy9FBelVDcsi+szPI
	AJrHcSJcTePK9XVoXS1scO4T1hGGARZRzavdQW6ILwoAZcf/zb4pfqF6
X-Gm-Gg: AZFdTZcb6Q3qO7tn7ONw6Ssd6pKK1WcwVBhqDG4fijzlpgOlX7+VzI8ZCq39tCksW7x
	GBTIDQbVEKrjL2oJ3hoMfoNpmqvLVMPGHMa18CYKZyh+5N0oOPcN2y1v4HZOmTh8J3yTMbLan8g
	wiyl+gueiPKHBsccMAl1q5hVDQInw+v7gMbH3LkLdIsFdafcPanLtXHHzIxW7w3AtxQ/WKTTqBC
	9Gnyu5lHFa7xITz9qVDOArgB8sJQS2pWAJXTylbNdJ4sWMaEy2ZF2pz1e7/S89j+REM6AoSbWVZ
	A4b5Tsc7p3a/qlKo1AGXl3YjebTpoVLSazo7Le+ffyWcf8kvpJvdUrT19+jt/CfcWFoLXMhUFEm
	7zhFjXeXf1gIYchcWC27u+/7zeEA+W05yYLqqndE3TYHEP9iuFD/A89iSoWM8KnyofUfO/QIAFw
	xKu23ULEuMZ+ez3qg4p5Zn4TDDdYys9q7kmhGatR52vilNVhlyAuICA+177Y2bDu7z4BIY9mRK0
	lmcYrbPckLMq9Ab5LPxtlOJqLEalcOJ+HA0r9hpQQKO+/HDzTyjPjOIZM4mwyoMkBNPcHolRnQD
	RzLjX9zlz0Q6b6wlZZeM3m1VUsNKFwU5pU5hPnF0
X-Received: by 2002:a17:90b:2e47:b0:3a6:e61f:749d with SMTP id 98e67ed59e1d1-3b41c7d65c2mr52964557a91.1.1796030873643;
        Mon, 30 Nov 2026 01:27:53 -0800 (PST)
Received: from gmail.com ([36.112.185.199])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4afeaaa84sm35970480a91.10.2026.11.30.01.27.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 01:27:53 -0800 (PST)
From: Ziyu Zhang <ziyuzhang201@gmail.com>
To: Adaptec OEM Raid Solutions <aacraid@microsemi.com>,
	"James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	baijiaju1990@gmail.com,
	ziyuzhang201@gmail.com
Subject: [RFC PATCH] scsi: aacraid: Fix reset_host deadlock behind a pending ioctl
Date: Mon, 30 Nov 2026 17:27:42 +0800
Message-Id: <20261130092742.61003-1-ziyuzhang201@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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

aac_do_ioctl() holds ioctl_mutex for the whole command.  FSACTL_SENDFIB,
FSACTL_SEND_LARGE_FIB and FSACTL_SEND_RAW_SRB hand a FIB to the adapter
with wait=1 and sleep on fib->event_wait without a timeout.  When the
firmware stops answering, the only thing that can complete that wait is
the FIB flush in _aac_reset_adapter(), which completes every FIB that
expects a response or carries FIB_CONTEXT_FLAG_WAIT.

A reset through the reset_host sysfs attribute calls aac_reset_adapter()
with forced 0 or 1.  It sets in_reset, blocks the host and calls
aac_send_shutdown(), which takes ioctl_mutex to set adapter_shutdown.
The reset then waits for the ioctl, and the ioctl waits for the reset to
reach the flush:

  ioctl                            reset_host
  -----                            ----------
  aac_do_ioctl()
    mutex_lock(ioctl_mutex)
    aac_fib_send(..., wait=1)
      wait_for_completion_*()
                                   aac_reset_adapter()
                                     in_reset = 1
                                     scsi_host_block()
                                     aac_send_shutdown()
                                       mutex_lock(ioctl_mutex)
                                     _aac_reset_adapter() /* never */
                                       complete(&fib->event_wait)

The sysfs writer then sleeps uninterruptibly on the mutex, and the host
stays blocked with in_reset set, so I/O and SCSI EH resets stop until
the ioctl task is killed.  aac_send_shutdown() takes the mutex only
while adapter_shutdown is clear, and skips it when the adapter fails its
health check, so the hang needs firmware that still looks healthy but
has stopped answering FIBs.  That is the case a reset is meant to
recover from.

FSACTL_RESET_IOP does not hang this way: aac_send_reset_adapter() sets
adapter_shutdown, drops ioctl_mutex and calls aac_reset_adapter(), so
aac_send_shutdown() finds the flag already set and never takes the
mutex.  Do the same for the reset_host path: set the flag in
aac_reset_adapter() before aac_send_shutdown().  New ioctls are still
refused for the duration of the reset, and the ioctl that is already
inside no longer delays it.  aac_init_adapter() clears the flag once
the reset brings the adapter back, so nothing else has to; a reset that
fails before it gets that far leaves the flag set, and ioctls keep
failing with -EACCES until a reset or a resume clears it.

This only breaks the wait chain.  An ioctl that has passed the
adapter_shutdown check but not submitted its FIB yet can still reach
the adapter during the reset, and the flush wakes the pending ioctl
without settling what it may do with the FIB before the communication
area is freed two seconds later.  On an adapter in sync mode the reset
can still hang in aac_send_shutdown(): VM_CloseAll is queued behind the
FIB the firmware stopped answering on the single-FIB sync channel, and
that wait has no bound where the normal path has the three minute "time
out silently" loop.

Closing those needs a completion the waiter can tell apart from a
firmware response, a rule for when an aborted FIB returns to the pool,
and a submission gate that exempts the reset itself.  That is not a
small change and is left out here on purpose.

Fixes: fbd185986eba ("aacraid: Fix AIF triggered IOP_RESET")
Signed-off-by: Ziyu Zhang <ziyuzhang201@gmail.com>
---
 drivers/scsi/aacraid/commsup.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/scsi/aacraid/commsup.c b/drivers/scsi/aacraid/commsup.c
index 0dba44064..9faf883f1 100644
--- a/drivers/scsi/aacraid/commsup.c
+++ b/drivers/scsi/aacraid/commsup.c
@@ -1644,9 +1644,17 @@ int aac_reset_adapter(struct aac_dev *aac, int forced, u8 reset_type)
 	 */
 	scsi_host_block(host);
 
-	/* Quiesce build, flush cache, write through mode */
-	if (forced < 2)
+	/*
+	 * Quiesce build, flush cache, write through mode.  An ioctl may be
+	 * holding ioctl_mutex while it waits for a FIB that only
+	 * _aac_reset_adapter() completes, so publish the shutdown flag here
+	 * instead of letting aac_send_shutdown() take the mutex, the same
+	 * way FSACTL_RESET_IOP does.
+	 */
+	if (forced < 2) {
+		aac->adapter_shutdown = 1;
 		aac_send_shutdown(aac);
+	}
 	spin_lock_irqsave(&host->host_lock, flagv);
 	bled = forced ? forced :
 			(aac_check_reset != 0 && aac_check_reset != 1);
-- 
2.34.1

