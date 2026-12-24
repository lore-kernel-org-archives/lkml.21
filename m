Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798088880;
	b=r83xnpv2U1xhzNOqXbHXZE9LvC6Ksf2+Saa+ASZXgPQnOkN9lNeqqOeV0X3GUz9AXbY/
	 omjL/EOeKZc6rYnH63XnW8v4TbtYbpBUbw9DFoeK++x245jBqz0ZgrItWUJ3SVVdZS/wZ
	 2cH7qVdTQ99khmkeJ0njsxCZFQJ3SumgvDnmT9UUlHBuDQhOFgfYvmxuKo7tTVXyDyenU
	 aLM+R3BBG9t4/aT+MvjDqgA/No5AcN6SYRZ4z9rfBXI+zEtjDjp7CJNR69DRkljhZHsz8
	 jMxruLovcLdAaQbWrKI7v6lSLB34YvHW0eaQbX2dMhskkfLXjuZ7KE3lB4RUH3JRe1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798088880;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=46Ed6gU4QcckBO+IO6sRDG9jPD5tY4o7qrpD5jeR3nE=;
	b=3sQ90j5PZmem5LErKQYnICXo5SioFNfNoFNjZndrPmI6BVKh4MEsQ6mKeqQnXVTmNYyo
	 aWLJs3lHDKwzLv9WgA67oKrgq679jM0yT6nIIW7VjyeUSwBT4Zea5OKY53+g5syaNJYqB
	 YrHyjQwBFraROvT4+eLjfmgXDz4z4WnB/D3brQ5YZ7548Cd2AV62FvObsFcjmi3YY8HEg
	 50z034UtBmqNahM5J0hl5BE7c2XvgrlFeN1ezZn1jZsFkHLxLRMqLyHWHH5G0jH3lYDFC
	 XBj33wxnCu48lqZaf9pMy3jpyAQfwjW+GfiOhhBqjrZMYi0T0Fqmn+8nq9H91kz87Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=C1HKgk0R;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39B7C606A31A;
	Thu, 24 Dec 2026 05:07:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39B7C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=C1HKgk0R
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=46
	Ed6gU4QcckBO+IO6sRDG9jPD5tY4o7qrpD5jeR3nE=; b=C1HKgk0R+OWEkc+hS0
	NpC8oWiHM7LQfdOC0B1iSUipwY6QT1kMvrapP5NYDI9PaDqnycOb3ULFC8V6Wlot
	RmO9nUQe4xWkwVAheghP+0OhsUTFMVa32U9Y1jG88dIGV5wJDHcyOqq1NaGYWb/u
	mtAslzpzzuUxtVW5qnogoCHhk=
Received: from colol4bi5.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wDnDxGOqCxrp9JcSA--.36496S2;
	Thu, 24 Dec 2026 13:07:27 +0800 (CST)
From: Binbin Deng <18983559317@163.com>
To: nbd@nbd.name,
	lorenzo@kernel.org,
	ryder.lee@mediatek.com,
	shayne.chen@mediatek.com,
	sean.wang@mediatek.com,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Binbin Deng <18983559317@163.com>
Subject: [PATCH net v1] wifi: mt76: mt7915: Serialize sta_rc_work against station removal
Date: Thu, 24 Dec 2026 13:07:24 +0800
Message-ID: <20261224050724.1620409-1-18983559317@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:_____wDnDxGOqCxrp9JcSA--.36496S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7trW7XFWxJw17tw43JFW8Zwb_yoW8KrWxp3
	yrK34jva1DJF4kKa1UA3yIvrWxGa1vgry7Jryru34kZrZ5Ar10qrW7AF9xta4rCrZ7CFWj
	vr4jg343Wa90vrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pimFAdUUUUU=
X-CM-SenderInfo: jprymmytvvmjmrxbiqqrwthudrp/xtbC+w8zF2ssqI8W9QAA3T

mt7915_mac_sta_rc_work() splices the pending rate-control updates
(dev->sta_rc_list) into a local list, drops sta_poll_lock and then keeps
using the station and its vif across mt7915_mcu_add_rate_ctrl() and
mt7915_mcu_add_smps(), which sleep while waiting for the firmware to
answer the STA_REC_UPDATE command.

Nothing serialises this with the removal of the station.
mt7915_mac_sta_remove() only does list_del_init(&msta->rc_list), which
is a no-op once the work has spliced the entry, and the work is only
cancelled in mt7915_unregister_device().  mac80211 then frees the
station in sta_info_free() after synchronize_net(), which does not wait
for a work that is running on the hardware workqueue.  If a station
disappears while a rate update for it is queued
(drv_link_sta_rc_update() or set_bitrate_mask()), the work dereferences
sta/vif after kfree(sta).

mt7915_mac_sta_remove() runs under dev->mt76.mutex (it is called from
mt76_sta_remove()), so taking the mutex in the work keeps the station
alive until the work is done, while the removal path waits for the work
to finish before unlinking the station.  mt7996 shares this code and
already does so since commit 7545551631fa ("wifi: mt76: mt7996: Add
missing locking in mt7996_mac_sta_rc_work()").

Fixes: 1daf2522fa16 ("mt76: mt7915: clean up station stats polling and rate control update")
Signed-off-by: Binbin Deng <18983559317@163.com>
---
 drivers/net/wireless/mediatek/mt76/mt7915/mac.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7915/mac.c b/drivers/net/wireless/mediatek/mt76/mt7915/mac.c
index b3d4abf6a9ed..ef614d9452fc 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7915/mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7915/mac.c
@@ -1976,6 +1976,7 @@ void mt7915_mac_sta_rc_work(struct work_struct *work)
 	u32 changed;
 	LIST_HEAD(list);
 
+	mutex_lock(&dev->mt76.mutex);
 	spin_lock_bh(&dev->mt76.sta_poll_lock);
 	list_splice_init(&dev->sta_rc_list, &list);
 
@@ -2001,6 +2002,7 @@ void mt7915_mac_sta_rc_work(struct work_struct *work)
 	}
 
 	spin_unlock_bh(&dev->mt76.sta_poll_lock);
+	mutex_unlock(&dev->mt76.mutex);
 }
 
 void mt7915_mac_work(struct work_struct *work)
-- 
2.43.0

