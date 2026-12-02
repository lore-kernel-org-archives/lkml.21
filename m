Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796213143;
	b=kwDoQsLJX+gioPLnK9qdEwSnZfSnR+q9ccH663j79vsNPgddwaEYHOeOriYLn9eVWEje
	 swQuLmvIBcJwAAynGKyxDbqHytnnBgpP5yWjr/oFv3EHQjIOnsn9hxpNHyixk4yxXlWNr
	 xw6wsD+kivAmcEUlCM9uXetrUXacYm+BSoreos60WlplNbddM3s7sV3LPmNj2eAFV8xdo
	 iZHVF8la0LSwHRplBxcUs/bF+0scKf41t0Lnu9RpngKjbJvWDOVz2XsoxeXRysxd8IAw+
	 otJ2VCgMs/OKhhXyiTzwEyIIH/ZflSVZMesnr/0E4hNsyOvIjH9CsSgmeJmw1E2oNQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213143;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=SWWZu6p6+wKJZDrcJTkPC8C6jaow1qWCRDiw8ossKh0=;
	b=Vo/kmEpLM9Cim/xS/s/h/VKeXcfNpjsZwXfRpEqGeXr9KRY4EAp+zenQniMgmc+w/jZS
	 +gqIL2t89+mzeeD4pfSod2sCXaWgDI/uQ7Di/FjF0oYc4uYtrSsPKrD1DGq+p7LrjG/IW
	 qcKZGEPl+JQlKtBoIhocGN8znJ8mWXHX91Z1akT2/4Ow1FCMCIzox657K/ThRAvGYPAK0
	 DxSKSTQqA39ABBC3JS1fkwUstUzVu/p1b4zgpBL0vIlAUMprfmqOVlWRch28wQecujAlm
	 HQCURQordRXBTdcSaoRPj0UdmgUaFYciKL9nhJt4Faf5eFm4UvrG4Y0W2jdx4PaxxdA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SIDz5b8g;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B782606A681
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 12:05:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B782606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SIDz5b8g
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c07c7306e1so10616587e87.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 04:05:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796213142; cv=none;
        d=google.com; s=arc-20260327;
        b=I6m0xiapdpA3rUcsF5dVUYqVOE+8mTNrsQcAr2PEAAW5yjc+lF7gJtYttZ6OskGWW5
         zeHf4duL9Wq5sB9TtkAm6FVGfRl00Wf3tc5zEAVrH+hEAt/REWl2SOP199c0iX2PQmjC
         RBSMgC15DpXQTc6Frbvzg8MHPdB4xg/sSNRRWrmXwApMhjWMqjAVE+lc9nEOlEi1PEru
         jUh84ZZkPGCZjUhZnJz/jZpHRZPR4uPqm7n9gWhy7WpmA3C7RCc5Zse9b8ROiA0+5bKD
         Vjzb9bODaMWOYC0SCVOoOb3fRUyRYvNri+bWVxtpWYz61z6zqiezrwguFk1R6jinejOI
         RXCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=SWWZu6p6+wKJZDrcJTkPC8C6jaow1qWCRDiw8ossKh0=;
        fh=y0PaOid56M1ZS9yjCHMVl5ujtNYRzcv95Rgx0fhfWrE=;
        b=nl7PWPhbCELHG8Exxs6AxyPNmjmUqwI9CcAVX2Vtc6x5m9KyzNM9ePrx1EkZX5Zl/J
         KqCDXofyy2ssXE3D6ARCXFuX2qHxjwjQ/zahw1VW8s0gHAoFk3by8wJg+e+FC1G9bnVt
         dLbsS9/DZ+kRScVKnLvtjNREI5dxslQ4RA1eBaqm0Bc0MR8jDJcLeEPv8kQAWCl66aMP
         +gIbBXSU58yXiPEStCeNyof1j3rXgYjRa6s8lKVuNbwdPtRt5hbKHbpHpWyv/ccvcukc
         aU6dHAfeDbZj4TME/ECmRU9WUcqNdHHEnHKzltkdJ52yaeIHnjr0QygvOktKvDWHIbJp
         jPcw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796213142; x=1796817942; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SWWZu6p6+wKJZDrcJTkPC8C6jaow1qWCRDiw8ossKh0=;
        b=SIDz5b8gKq9InUEKYwHCwkk4tcHvEYWA4XvDHJ7ElmGbBSuXfSSmOzU5CaqcbxRW0d
         0VS/Hlas/jrKG5YxKgR8YpuvCxYO1Lf49EVmi5QnQsP+c/zl6gxV2FzapKOFnVlOhi8z
         NDWoTbLnrz3t5uKH6Kh4ghIov0Q4gZ4dALsmYMvuuLdjOxO3Iq0DVPwSCjBxHQ3Pe5VE
         EkEhKnSSt9DdGK0zPfAwDaTz40VYRe81WpWUwKZqOeU4CMwVP7KgWA+bruo7+bLZkKXU
         GSFJUZJZWMPfyaZIvSI72Y5LoJb2IjI73rAcGGWMf9S7ln1ZHBt+2ulGMXvbt/7EDtMH
         V3cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796213142; x=1796817942;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SWWZu6p6+wKJZDrcJTkPC8C6jaow1qWCRDiw8ossKh0=;
        b=phC2a1ichsQnXeUA1rmmfQIB43B1uOG+EMZYWmJDo7BxMEiUfvDUVVI7CRC3iFqSoO
         2NS9uZ2v66uiqqC+T3mP2UZIdpcfkkZzH1NXoOOfC+6BFzRHrK5MUcl2cJ8MvNlIkPT0
         w5Do/fmLlWNxXWPHxXRCFFUh7r/mbj9KVMl3hW+G6/IBh8fJu5uPF14QokkSmz8rnuF/
         6PfmFFgFnLBRQBn0FugrbjQsJ0YfQAU18P9VfzWGZtmDWIIXaozctnBa7zGIAPc8vGNB
         ORv/i33JTEotGCyME2mLuLL9riWTec/u+tinYNZCVpgHaatfKnTdO5mpC6OqLuok8hyg
         /BGw==
X-Forwarded-Encrypted: i=1; AL+hErGgk5S3mJTE1KbpnKRg4kN5zFzmgmqLXM0yCcVuEHD397FVdKf9WWAi8X3VaV32iH5DGTOxJNGs0O1ZwPg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/QYYCIOPYGzVKM08FGPNM4tugGETiJzVshc9N9NmuZqjt6EAxn
	cgyoNfbpIYzSD7FuHnVGDjHqVV1fvsMamqIXIbvnzfVIG+MwnlTf0OjmqqVD5eh1EF8rXG/RE0T
	LVdTpBt9dy8bauFe2fjimqUlgDAIcqh0=
X-Gm-Gg: AZFdTZdCtgJF8RUKpmwgtWIS3dq3DOK6rU3Yv49+MZRGjk6ClDiWTIIb+UrSe/B8EsJ
	5TNSPp4V8PnbUxDh62dzzFOpg+2neIZeCt0AHbpCU3M9FCG0mqPHhJebukziz0wWC3hkdlS5oNY
	OE/c7lRziry2xknUfPax100ImTC5j0YiKFbV2G3ZnApbA3G+5KGxQw7kjrbvhUyo5bf2S56ZwyP
	p+yQud6r52hcudyjX5s3qxfKFDyBOjE/a7pfZHhs9Pow9gSnGGyV5cpTe0SH88svStBmlDaIsm8
	sahgM1SxoWTZJSF1E8eAKFwhkXP8zCTah9l8H3yrXfetXbHBZocPAGE3a91CPMBf0bN+2N1KAcM
	ccjgybTNix+jG3Hrmuyy9Aksx++SjYX+Mye7zShpTObdwhO3CMMums/kmIDm1KyBKELW3kKn118
	IDLg6TZaCOoh3PlvLJ9zN6V4jDScwl/4Zof0vGV5Vepz8UHMbXbcWgA3Gv57BzR0IXfKPuOJeMl
	NyaOl4LedWvofcSz8uOMCs=
X-Received: by 2002:a05:6512:23a0:b0:5c1:ace3:1297 with SMTP id
 2adb3069b0e04-5c1bc7f96dbmr12166047e87.30.1796213141573; Wed, 02 Dec 2026
 04:05:41 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 2 Dec 2026 12:05:40 +0000
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 2 Dec 2026 06:04:39 -0600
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
Date: Wed, 2 Dec 2026 12:05:40 +0000
X-Gm-Features: Aa3M54rKi1lcAZVzSOXEVndxMrvetvYZtyuaD5TTVEwRuNyWFdyfxkXRb1fO29w
Message-ID: <CALa7h7GuK1OD30BieD1LRfy7e2D8kgyE1mhGY6t1LXQ+UYB64Q@mail.gmail.com>
Subject: [PATCH v2 2/2] wifi: rt2x00: prevent TX_STA_FIFO URB resubmission on
 error and teardown
To: stf_xl@wp.pl
Cc: johannes@sipsolutions.net, linux-wireless@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: Bin Luo (University of Electronic Science and Technology of
China) <luob87709@gmail.com>

Two TX_STA_FIFO polling issues remain on URB failure or if a TX queue
fails to drain before rt2x00usb_uninitialize():

1. In rt2800usb_tx_sta_fifo_read_completed(), a non-zero urb_status (such
   as -ENOENT from usb_kill_anchored_urbs() or a bus error on disconnect)
   jumps to stop_reading: and runs the rt2800_txstatus_pending() race
   recheck meant for normal completion.  When TX status is still pending,
   it sets TX_STATUS_READING again and returns true to resubmit the
   failed URB; if usb_submit_urb() then fails (e.g. -EPERM while killing
   anchored URBs), TX_STATUS_READING stays stuck set.

2. In rt2x00usb_uninitialize(), usb_kill_anchored_urbs() runs before
   hrtimer_cancel(&rt2x00dev->txstatus_timer) and cancel_work_sync() on
   txdone_work, allowing txstatus_timer to fire after anchored URBs were
   killed and submit a fresh async TX_STA_FIFO URB.

Clear TX_STATUS_READING and return false directly when urb_status is
non-zero, guard TX_STA_FIFO timer/URB rearming with
DEVICE_STATE_INITIALIZED, and cancel txstatus_timer before
usb_kill_anchored_urbs() as well as after draining txdone_work.

Fixes: f421111b5e69 ("rt2x00: rt2800usb: rework txstatus code")
Fixes: 6232c17438ed ("rt2x00: avoid introducing a USB dependency in
the rt2x00lib module")
Signed-off-by: Bin Luo (University of Electronic Science and
Technology of China) <luob87709@gmail.com>
---
Changes in v2:
- Split into a separate patch with its own description per Stanislaw
  Gruszka's request.
- Clear TX_STATUS_READING and return false directly when urb_status != 0
  in rt2800usb_tx_sta_fifo_read_completed() instead of jumping into the
  stop_reading: race-window recheck.

Validation:
- scripts/checkpatch.pl --strict: 0 errors, 0 warnings, 0 checks
- W=1 KASAN+LOCKDEP build of rt2800usb.o and rt2x00usb.o:
  0 warnings, 0 errors
- QEMU KVM (v7.4-rc4, KASAN+LOCKDEP) tested both standalone (when Queue 0
  fails to flush) and together with patch 1/2 across sysfs unbind and
  physical USB disconnect: 0 killed-URB resubmissions, 0 warnings,
  0 KASAN, 0 Lockdep.

 drivers/net/wireless/ralink/rt2x00/rt2800usb.c | 16 ++++++++++++----
 drivers/net/wireless/ralink/rt2x00/rt2x00usb.c |  8 +++++++-
 2 files changed, 19 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wireless/ralink/rt2x00/rt2800usb.c
b/drivers/net/wireless/ralink/rt2x00/rt2800usb.c
index 15de3db..0327785 100644
--- a/drivers/net/wireless/ralink/rt2x00/rt2800usb.c
+++ b/drivers/net/wireless/ralink/rt2x00/rt2800usb.c
@@ -99,8 +99,8 @@ static bool
rt2800usb_tx_sta_fifo_read_completed(struct rt2x00_dev *rt2x00dev,
 	if (urb_status) {
 		rt2x00_warn(rt2x00dev, "TX status read failed %d\n",
 			    urb_status);
-
-		goto stop_reading;
+		clear_bit(TX_STATUS_READING, &rt2x00dev->flags);
+		return false;
 	}

 	valid = rt2x00_get_field32(tx_status, TX_STA_FIFO_VALID);
@@ -118,7 +118,8 @@ static bool
rt2800usb_tx_sta_fifo_read_completed(struct rt2x00_dev *rt2x00dev,
 	if (rt2800_txstatus_timeout(rt2x00dev))
 		queue_work(rt2x00dev->workqueue, &rt2x00dev->txdone_work);

-	if (rt2800_txstatus_pending(rt2x00dev)) {
+	if (rt2800_txstatus_pending(rt2x00dev) &&
+	    test_bit(DEVICE_STATE_INITIALIZED, &rt2x00dev->flags)) {
 		/* Read register after 1 ms */
 		hrtimer_start(&rt2x00dev->txstatus_timer,
 			      TXSTATUS_READ_INTERVAL,
@@ -126,7 +127,6 @@ static bool
rt2800usb_tx_sta_fifo_read_completed(struct rt2x00_dev *rt2x00dev,
 		return false;
 	}

-stop_reading:
 	clear_bit(TX_STATUS_READING, &rt2x00dev->flags);
 	/*
 	 * There is small race window above, between txstatus pending check and
@@ -134,6 +134,7 @@ stop_reading:
 	 * here again if status reading is needed.
 	 */
 	if (rt2800_txstatus_pending(rt2x00dev) &&
+	    test_bit(DEVICE_STATE_INITIALIZED, &rt2x00dev->flags) &&
 	    !test_and_set_bit(TX_STATUS_READING, &rt2x00dev->flags))
 		return true;
 	else
@@ -142,6 +143,8 @@ stop_reading:

 static void rt2800usb_async_read_tx_status(struct rt2x00_dev *rt2x00dev)
 {
+	if (!test_bit(DEVICE_STATE_INITIALIZED, &rt2x00dev->flags))
+		return;

 	if (test_and_set_bit(TX_STATUS_READING, &rt2x00dev->flags))
 		return;
@@ -164,6 +167,11 @@ static enum hrtimer_restart
rt2800usb_tx_sta_fifo_timeout(struct hrtimer *timer)
 	struct rt2x00_dev *rt2x00dev =
 	    container_of(timer, struct rt2x00_dev, txstatus_timer);

+	if (!test_bit(DEVICE_STATE_INITIALIZED, &rt2x00dev->flags)) {
+		clear_bit(TX_STATUS_READING, &rt2x00dev->flags);
+		return HRTIMER_NORESTART;
+	}
+
 	rt2x00usb_register_read_async(rt2x00dev, TX_STA_FIFO,
 				      rt2800usb_tx_sta_fifo_read_completed);

diff --git a/drivers/net/wireless/ralink/rt2x00/rt2x00usb.c
b/drivers/net/wireless/ralink/rt2x00/rt2x00usb.c
index c9fbc37..8d77cd5 100644
--- a/drivers/net/wireless/ralink/rt2x00/rt2x00usb.c
+++ b/drivers/net/wireless/ralink/rt2x00/rt2x00usb.c
@@ -745,10 +745,16 @@ void rt2x00usb_uninitialize(struct rt2x00_dev *rt2x00dev)
 {
 	struct data_queue *queue;

-	usb_kill_anchored_urbs(rt2x00dev->anchor);
+	/*
+	 * Cancel txstatus_timer before killing anchored TX_STA_FIFO URBs so
+	 * the timer cannot submit new URBs afterwards, then cancel again
+	 * after draining txdone_work in case an earlier callback rearmed it.
+	 */
 	hrtimer_cancel(&rt2x00dev->txstatus_timer);
+	usb_kill_anchored_urbs(rt2x00dev->anchor);
 	cancel_work_sync(&rt2x00dev->rxdone_work);
 	cancel_work_sync(&rt2x00dev->txdone_work);
+	hrtimer_cancel(&rt2x00dev->txstatus_timer);

 	queue_for_each(rt2x00dev, queue)
 		rt2x00usb_free_entries(queue);
-- 
2.43.0
