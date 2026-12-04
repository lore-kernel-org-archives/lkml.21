Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796364412;
	b=lEyX7lfmHNlfhTMxCo3hkPruGVFt0Wbu3xy+7fvOlq45K8lNy+gFH1R6Ot5LD2HqOozE
	 99yQrR//NxR7M80E2DzBx08vlIOVlZEnfLrbGoejC29qGpVvErulGqMCCDTActqC7Epi7
	 mPz44cll5t4Ud12wzW+0EZDuzG/AvsyOKHGIFS9qtolcWRRcHdasujL3raUls+dcSHIIp
	 P1JouEBXeuJmLQNVJlc8R+YDhZh4wMzXujGcD4GdOKoA7oxvpFR0+8ldw7SZVC2TI0D/9
	 XDuvpn3hIJiOu2CvACVtyyCg7hrUuaa5jF6PesfWy4t5AuKix8Bj4RobRX18JgH51Hg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364412;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UcTzUqtnxPzXr8OAnBNKgVMFZw6PdT/8jsMjlq+P1fY=;
	b=0P0KqSzZUSxXSvnoVjzKolQBfx25vnUuyk8sjaNDtFas3qMVVDCOLLy3pipujF8Y+ufa
	 xWFPKajsthPQOToRK8vGp2qNzdslKttsuKN5LrKzzME5A4SUTB0aGbjFo/u8qbHfqZFOq
	 jv+XEtYst/PjqWHfiu5qmCU37rAXCjF8izM51s0BC9j+rCIGV+CqnQgw2y+2WT2nG12nk
	 0pMSR3fcUK6D9YuXaUyUN3ml9mgeP/x0eOLKuPPW/Se2A5shKGOR4kheirzAEs8anHfJu
	 qR/zspu9NXopzDydBFnDBCmTiHmGmSy1KEytJsjIsvxm2C66BMh4YlIufPx877Bjh3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X0b4h+JQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2597606A33D;
	Fri,  4 Dec 2026 06:06:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X0b4h+JQ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796364411;
	b=dwvYJoWv+nESnQJ+Cude2DE/1a+7wUMLH8PAJHZxjE0MLqppZ//RgtsApQGk3aREbBai
	 TuBM0aVZaD4UDrgcJRDaFpxEyOpqn/y0BalUkUaFkPBEy+pjT+smBOcIOctBKieZesERu
	 dQTg3xjbXvaHRfqXGhNOVA6qSJAX7BucLv2xkfqyTDq5VkRthI3uS9t5K30z6QHlxVNUf
	 CkbFy5VzPJIlLy43Efr731Lgq1ZE66OLsVJjqSRCvil+Dtw//oUi9u7p3rJr4VIh4+kxS
	 sudgUDyEkYp3YbaGpFNQZOBV+TiBntowPpndSZUqO7/SNsXuOmgNwkugS8KHjwQZRlw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796364411;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UcTzUqtnxPzXr8OAnBNKgVMFZw6PdT/8jsMjlq+P1fY=;
	b=bfBl6pWkqZt7YSNB61JQjiOlHJeNG1eOMpXqc1eMZac+u6HJvAaG+3zeRDM015DX6IT9
	 U9HQl9wDiFP/OU0JqHnLmbdiBf9Ly0kFxvDNG8WYu7ubnuozhPXiRzQXfdDPhZq0Ki9MM
	 +yZCVtfv8lSI22cgReQcCpbrMiw2/oz2neH/sgluchLymniugI7AxvT+s5cdf0Hy91wg8
	 /ONv7SlDc6e4NmxHcx/vmsLsi6AUCOVFEXXbouLD11BhERoamkIjWehThFbh9WzFOQDxU
	 WkeYrl5rv6U0Cbg+10wvcaxtNPb74bmlYSblCVfGufXidJOdQPKpm2yms0VDG0MiaQw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7D76C1F00933;
	Fri,  4 Dec 2026 06:06:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796364411;
	bh=UcTzUqtnxPzXr8OAnBNKgVMFZw6PdT/8jsMjlq+P1fY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
	b=X0b4h+JQcMvVM9iLHDz9zOBjDNGWwYRcKhuCfJeCByC2J/87wR4e1je9o3eDhbNF9
	 mEiJlCd7ehmkqZeS41C+/jUzPMyfKUcMN3h0YZ4BtH0oIKWebQZJlifrtGEztw/U75
	 OuVGhbi3Hq9yqrnsZDsznCTzPB3mYpFP7oo9Si3zxCeouzBmMv40Iypyctn09Nqpo5
	 X1G5haylXubsjhcSfzo/3/Ms2pzbEgmkXQ+P0JmErWkIsutBOwIfUaypZO8wQzBV3X
	 sH19fhH2FPdom4BDeMTbhq31OTokBcINCzUxqXtLguLeLf3Z8CE6bbC8V2n0eFEcJZ
	 ZtgzYrxkczXlQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0BB8E4D938;
	Fri,  4 Dec 2026 06:06:50 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: Stanislaw Gruszka <stf_xl@wp.pl>
Cc: Johannes Berg <johannes@sipsolutions.net>, 
 linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH wireless v3 2/2] wifi: rt2x00: prevent TX_STA_FIFO URB
 resubmission on error and teardown
Date: Fri, 04 Dec 2026 14:06:49 +0800
Message-ID: <20261204060647.476-3-luob87709@gmail.com>
In-Reply-To: <20261204060647.476-1-luob87709@gmail.com>
References: <20261204060647.476-1-luob87709@gmail.com>
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796364407; l=5755;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=HKTzT/Cui6yG5gV2iWaZaMEk+cIAz3/eXKwBN4Ws4fA=;
 b=UdgGwUvkVEhXwzYcZmKEKUkkTjc0tOK2nqFMGjhoNrf1VHCRh4iGpqPgBW0HsR3pBYIUEd2x4
 sLmQddjSfepDmAt/4rTkZeLAKv9P4GNZLLtYRzFiS9jeKZrNt+qPC/7
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: "Bin Luo (University of Electronic Science and Technology of China)" <luob87709@gmail.com>
Reply-To: luob87709@gmail.com
Content-Transfer-Encoding: 7bit

From: "Bin Luo (University of Electronic Science and Technology of China)" <luob87709@gmail.com>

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
Fixes: 6232c17438ed ("rt2x00: avoid introducing a USB dependency in the rt2x00lib module")
Signed-off-by: Bin Luo (University of Electronic Science and Technology of China) <luob87709@gmail.com>
---
Changes in v3:
- Resend cleanly via b4 web relay (v2 was line-wrapped by Gmail);
  no code changes from v2.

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

diff --git a/drivers/net/wireless/ralink/rt2x00/rt2800usb.c b/drivers/net/wireless/ralink/rt2x00/rt2800usb.c
index 15de3db..0327785 100644
--- a/drivers/net/wireless/ralink/rt2x00/rt2800usb.c
+++ b/drivers/net/wireless/ralink/rt2x00/rt2800usb.c
@@ -99,8 +99,8 @@ static bool rt2800usb_tx_sta_fifo_read_completed(struct rt2x00_dev *rt2x00dev,
 	if (urb_status) {
 		rt2x00_warn(rt2x00dev, "TX status read failed %d\n",
 			    urb_status);
-
-		goto stop_reading;
+		clear_bit(TX_STATUS_READING, &rt2x00dev->flags);
+		return false;
 	}
 
 	valid = rt2x00_get_field32(tx_status, TX_STA_FIFO_VALID);
@@ -118,7 +118,8 @@ static bool rt2800usb_tx_sta_fifo_read_completed(struct rt2x00_dev *rt2x00dev,
 	if (rt2800_txstatus_timeout(rt2x00dev))
 		queue_work(rt2x00dev->workqueue, &rt2x00dev->txdone_work);
 
-	if (rt2800_txstatus_pending(rt2x00dev)) {
+	if (rt2800_txstatus_pending(rt2x00dev) &&
+	    test_bit(DEVICE_STATE_INITIALIZED, &rt2x00dev->flags)) {
 		/* Read register after 1 ms */
 		hrtimer_start(&rt2x00dev->txstatus_timer,
 			      TXSTATUS_READ_INTERVAL,
@@ -126,7 +127,6 @@ static bool rt2800usb_tx_sta_fifo_read_completed(struct rt2x00_dev *rt2x00dev,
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
@@ -164,6 +167,11 @@ static enum hrtimer_restart rt2800usb_tx_sta_fifo_timeout(struct hrtimer *timer)
 	struct rt2x00_dev *rt2x00dev =
 	    container_of(timer, struct rt2x00_dev, txstatus_timer);
 
+	if (!test_bit(DEVICE_STATE_INITIALIZED, &rt2x00dev->flags)) {
+		clear_bit(TX_STATUS_READING, &rt2x00dev->flags);
+		return HRTIMER_NORESTART;
+	}
+
 	rt2x00usb_register_read_async(rt2x00dev, TX_STA_FIFO,
 				      rt2800usb_tx_sta_fifo_read_completed);
 
diff --git a/drivers/net/wireless/ralink/rt2x00/rt2x00usb.c b/drivers/net/wireless/ralink/rt2x00/rt2x00usb.c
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



