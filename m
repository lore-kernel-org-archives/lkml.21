Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796364413;
	b=P06SOCQqmPxkPBTUjtzxVpA8kij5xGVzJvme/h9GrX1oqnGq//57TB4FZMZI8DHWR9l6
	 3lUxJZorODz9r/muPVZrWVzzCAd5lyLGoD32ZYXJfJng1r+QH3WA4a3K4rf4FfqoR3/SL
	 8wFIgPsDCIVxQoa2FBVbYhdKIY82awuTCYsEXLTfOOKYlG4rlJaubZEznTL/7uPBNORT5
	 ZUAJphLTtUjaPvcQf2RehVYlpcfSq7xBRjLpztCkzHdYzMZ1RTDmhQRWkW1aybLfLZt2W
	 FQK/qE8MfCStlaoZKhpQBIe+6H37svnSxPdE2tvFZsEVU2FuNm3JA6Kuxk7SDhkzA8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364413;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vOsDn9ermaQDAtB5QJF8lJDSYunWKodwhQbMz0WfKs4=;
	b=rSHKhE89R3rsA3f70Sq1dUSblTg/RlM0rsJVGIagep514OycNR+XHCjBk8MGBf/LyqbF
	 TxqjtXhXPCMS510zN36vMRKz8WnboucP5soTnvUTDRra6muCJn6v9nt/UebFDUrHqabby
	 TnVcBd2NDJC5igxGxrL7lddwan29i83Rjx0f7BlDLSFK2fmuJF0ldMQ0Np8+/uyEDStTt
	 GyysZVcz7ncWaVJX/BaMrO0/10Gi+xITkoGIB5qmJ6IBvJUtUTSIUIhY7CPtzsek5iK7X
	 O6VqXVlN7oOpplOAO/DQLa6fICZl0EfRDGFtnTquIoi3/X8f3D0xOBByo/TdH4NPC4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QzwK3MZE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0A0F606A6BF;
	Fri,  4 Dec 2026 06:06:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QzwK3MZE
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796364412;
	b=eNnYNq+4w0vtL77eHrIgxt+mrmxg//t37qm+Qp1PLzeQ3T+R5POcVZ39ESLsbaxVgIJs
	 4K27TIFC9qgYFTUe5v32mUtnRcnTvnTAYsQFccPzE5QP3c1SvLpJ9Be59/FOzUjs+RoEu
	 YmYEuWyuurLzaayg7AUY6PTqY5hDKWpqyFsoHIgu36Tj4wpnLPQkF+Keus/T1WwMBFdRc
	 EVH2YCgRhZ+oBzo8qspY8gSPPefzOd2n/KRGu+gkd3kj3NE7TlUNp1KQjBuGvzANMHHbP
	 s9Hh30MKyXOYSf0x81ME4ivfTsT1j6ELImYfw6JZFZ4HIksjzR2PmVDTJ7evM9w4eaA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796364412;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vOsDn9ermaQDAtB5QJF8lJDSYunWKodwhQbMz0WfKs4=;
	b=YNaAo5L8fomwx93GRLZ/8RlYoQL0bb38wL38swGFVe7zDwJ8ML2ReNwtvlFIQG0mG7Gk
	 WzRiovCX+xWkv12t0TzVLGQKeLmk6XZwyDSXoehzKapMvqUabHe965CPTyOKJMY+KoH6a
	 gUw7lpKXnaiO30YXGXqqlc52wjNo2af1XKQpkANO9z0QRXuXuXtkTAZ7PU3RcktLL4Nno
	 ps5agckkUc0LPSjCZrYwRI+oW/R+q6jtgo4Aw8g9WT2XgKMg5Gj2YhHrIp0taSa4JLiWH
	 4M7k3c/JySjSopE+d8qdMaCTIqFfCDvS+SJtOolnq3XHpOoGPWUSGY3jgjR4oW/rjQg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 59EB51F00A0C;
	Fri,  4 Dec 2026 06:06:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796364412;
	bh=vOsDn9ermaQDAtB5QJF8lJDSYunWKodwhQbMz0WfKs4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
	b=QzwK3MZE23MIAFMM5CCC1bgd3rvRQ8yqQP4gmhTEubXYcw1+KTOP8HaOvHl+zHZ8u
	 Gb+7FS3IijQkphDO526IqyXdrDvO3jwaMRBm4WW/kJ+1XTy6BmPApZQVPu4P+KGtU7
	 YZEdJOM2+IXG53r+R+jDLtMOYH9p6/yPVigSaph1exY353qtevg22eNXuUD3kIg6aw
	 kqKKSog00FeJA/YYba2xsY9HdCSch6ZZpjuIyWMWFwTpwkvePlAyqWJD/ozqbHBfRH
	 FC0Mh+kVz2HaYasylezq62jXjiewr9hlCqzf9lq+iuWJ34zDLpG7Mx9yTWG3uvZEOH
	 +N05OOHDvLHeA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D73EF4D932;
	Fri,  4 Dec 2026 06:06:49 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: Stanislaw Gruszka <stf_xl@wp.pl>
Cc: Johannes Berg <johannes@sipsolutions.net>, 
 linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH wireless v3 1/2] wifi: rt2x00: set DEVICE_STATE_FLUSHING in
 rt2x00queue_flush_queues()
Date: Fri, 04 Dec 2026 14:06:48 +0800
Message-ID: <20261204060647.476-2-luob87709@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796364407; l=2684;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=fB4eH7YcN3WVvDD3OPIKKBW4RatMsleyV0ak/E5F+6Q=;
 b=pexdeFB/gbYiDRtx56zQSDk1PQ3vVRRgPvIClNk0C25eoj0c7lhJMnLXsBrzBmcyWzOMYTnrD
 GEfId+fRRnmC5ExLxRRZyMqwfpSAVa3bmNkwFTgKSY1fmeKOx0uZoQb
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: "Bin Luo (University of Electronic Science and Technology of China)" <luob87709@gmail.com>
Reply-To: luob87709@gmail.com
Content-Transfer-Encoding: 7bit

From: "Bin Luo (University of Electronic Science and Technology of China)" <luob87709@gmail.com>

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
Signed-off-by: Bin Luo (University of Electronic Science and Technology of China) <luob87709@gmail.com>
---
Changes in v3:
- Resend cleanly via b4 web relay (v2 was line-wrapped by Gmail);
  no code changes from v2.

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

diff --git a/drivers/net/wireless/ralink/rt2x00/rt2x00queue.c b/drivers/net/wireless/ralink/rt2x00/rt2x00queue.c
index 4b84249..3900ef3 100644
--- a/drivers/net/wireless/ralink/rt2x00/rt2x00queue.c
+++ b/drivers/net/wireless/ralink/rt2x00/rt2x00queue.c
@@ -1058,9 +1058,13 @@ void rt2x00queue_flush_queues(struct rt2x00_dev *rt2x00dev, bool drop)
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



