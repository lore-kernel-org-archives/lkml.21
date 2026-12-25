Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798166157;
	b=BEB5DhESrupIyE6hYAhE9YWm4BK+G+7ueSTIUrtYodh9MgxF8K6z5Wwbx6BO19u0Cg50
	 ZzU+onEx8Ink48TPoXWIyFEiqBnpdn/NKrKBxc0+6Q3KJTzxAHxT+/5NGz9/P4MNrZD10
	 i9Gx1B8isw20RDuCmA1DnFsg0AoZj8V3VEDETR3aXRYJTB7z8YsxndJdjQHQHvPn/GXK3
	 Y+rlv/eHSrVTLm+m3Bq/7b6siHwdjM8wyzJ6JhYY68QeDX8MXN28WAZbGE4tGYJYv6AeJ
	 BIBvVm3jbjOZO9RAj3M9oTu5O/buz8tC/QKcs9hp+Dh+aKQZ/YgWHZ64/PLvMM6d9VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798166157;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=E93lkHn5AIivabH5o49N5gbXfHQFpNRdd0lUAW34DCE=;
	b=tuhn4AJ9Ql8LPy+NSvuFR8C7t03EC8GBrY0zA9ws8OKx6sCH1j1UST/2/JwOUEIcPywU
	 mxAM6/sseuJgKIuIljKR2H2khxCfuY9LOieeVrKesV8o2tR2SUQNO2To9VDVivT2DS0qc
	 eVMzCYGwN8cToOiEF1TlT7+FBG7KZQ68R3j6YPTPDa/D2vm6E0/BhYvG9Z3O62oRqe6GF
	 qtsku5K3CvU9hxIV6TYTYwUwxHNbfIy8bB2SJN2SFb4u8pZvd271qU4bnncTNlXU3aCXx
	 rThL5QU10PhXNG15OOJzlHuwVNhsYqy1v3BVz0vY4mkQESz6lwNgEvk/jfPNK6bhCvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QWLKUG4j;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0B80606A31F
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 02:35:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0B80606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QWLKUG4j
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38ab8092b33so5206136eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 18:35:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798166156; x=1798770956; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=E93lkHn5AIivabH5o49N5gbXfHQFpNRdd0lUAW34DCE=;
        b=QWLKUG4jL1/7xxzX3CVnvFBTARcYmwl+hgAeQqiMWPa+EercRv66SuGTsL7l7QtYLy
         AlkPwNuj9bM7BX3rK3d1VKKpY0Ae9MRbKG2Uu3uU1j0Jkm9j7YA0zACpQfkKBeM41+64
         qf6NFEHQM1Z8qfHkZ3OYxiR4Druv9u8Y4jH6/S9NXCxPqBskW+tjUYA78VHNvk/gomNO
         i7r55xaDuTOfZaZcV+E0k2tIE7haUsGFY8lFpEcEjRrZhoRE9SuZGHp7mNlkSkO2jS0e
         FUnES9IR+Mybo+Oo/7Zzj/IbsHu9C0o14zkHRzXHZ+9+F6v47fVMJu1RNqlNaUkGn5Yi
         MSkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798166156; x=1798770956;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E93lkHn5AIivabH5o49N5gbXfHQFpNRdd0lUAW34DCE=;
        b=FR5Cgl+DjylTd6jmRwZJ37ZV6dAtpI3LNllgSlRjRi1LD4ApK8739xRv40+0hssy25
         XYdWjkTUh+NspZicXjYDb0RDFEfnsv4RRlho5YGMnz8gjThrGAexc4cxMAHG/cG2NV6C
         r/FiXmacOV/JqvLsXlVS7a3sJO1rAjT6eqF2DpeGgZH8kPv+yE5JdkciByPWkIxPq28k
         BnTAprJ7fOo0KsDsyZR+qQLbqJBqP9a6EPJL1KBWkp5ixz4tekGd4qmRCvBd0v9A5OJY
         eH8WjbWxnCf+JgNEs1uVD6xl4xykr2cPzSuu7Uph5oRFHXAvGXV9auSlPXLGYC9JMW79
         rA7w==
X-Forwarded-Encrypted: i=1; AL+hErHDzSTRHHWmstew/MvOBB+ytoQpPHoUezPu4yoWic5frA6O8h4wMhsyVhW/84t6qut+bbjnmB1YzDcglFY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHIYO0J+YePbq8mSyztd1e7ZTLahbKyaXINz/T/wmi++ZRNL8A9
	AohpsoZLBQDGaUKCU7IkNaj/rLaeLAbW9Gk72P6V1jBWXh5nWtov7H1+
X-Gm-Gg: AZFdTZchb6ErR7X1sY1anE6fPEuRQXCfyumYFRDDPXtCaOSwN15D2kczx4mK6uDc6BU
	uf16fxWyTdwO13InUCYXhJtdQirqOihiQLCxc14wMjogQhWk+fR5VrTYj/9v99Jx42ZicYnI/lg
	K6XQZRvcdPHqYPADKnRdlM3MQFYaBmHFmRpPqUbG+g9qmMxAvZ9YojOwha528onBjUr7DG+9TZz
	JHLNdXR5X8o3UD1QjVM4q18B+Iq2XUvGbdfY9NgAhT3lLrkqH1LAiRHNFfLA4GojYrSmP1/jC8R
	FAsT6ahIN4ij9Kc6rnLn3sQdBTUhY51LcRbPsf5yOTghDgi8GVy6kQkrQxUvTj/SymCZkocAkWf
	jTc9++gvjeKohFqg/qy69hKaE3OYuRBPfBF2FjYxtNorHtzGeBJlD2iGmm7cdHmCeOnvW+7hyuL
	3rgN3R5hFffo4ysRUY9ozX5gY0iPM/lzzpa3UVFN3MI5JkEmXpDAtF4bDNfKJZrFQ8rsCSYBvA3
	R4s5uVWXHcaoE4XoIF92sQ7jCo1djuXEct+xRwaAn6cOVGXkmEJFEDOy9uVzMwz0w3aD/AgM0Hh
	ULtyKYK10k6LnIVEG1Au7/0Hb4oh68OQqbOSk1axVNWgQrZgQpMP7KG9/dM4R48hvzCGgMdUB5c
	VmJgZTMq62beqn3ET7W3kUIjKBWEm4AdIJZRatmVhUcjKmI7ELSp/7tmp
X-Received: by 2002:a05:7300:2148:b0:38d:1c2:d945 with SMTP id 5a478bee46e88-38d01c2dae6mr13476081eec.17.1798166155658;
        Thu, 24 Dec 2026 18:35:55 -0800 (PST)
Received: from Gris-Laptop.cdoffice.cucloud.cn ([112.193.201.195])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm52647896c88.9.2026.12.24.18.35.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 18:35:55 -0800 (PST)
From: Gris Ge <cnfourt@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Gris Ge <cnfourt@gmail.com>,
	Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	Devin Wittmayer <lucid_duck@justthetip.ca>,
	JB Tsai <jb.tsai@mediatek.com>,
	Quan Zhou <quan.zhou@mediatek.com>,
	Charlie-cy Wu <charlie-cy.wu@mediatek.corp-partner.google.com>,
	Mark Anthony Agarro <markanthonyagarro@gmail.com>,
	Leon Yen <leon.yen@mediatek.com>,
	Ming Yen Hsieh <mingyen.hsieh@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH] wifi: mt76: mt7921: fix use-after-free in CSA worker
Date: Fri, 25 Dec 2026 10:35:28 +0800
Message-ID: <20261225023530.75263-1-cnfourt@gmail.com>
X-Mailer: git-send-email 2.98.0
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

`mt7921_csa_work()` reads `dev->new_ctx` under `dev->mt76.mutex`, but
`mt7921_add_chanctx()` and `mt7921_remove_chanctx()` update the pointer
without holding that mutex. The worker therefore races with a concurrent
teardown: mac80211 frees the reserved channel context (calling
`drv_remove_chanctx()`) before `drv_abort_channel_switch()` cancels the
worker, so it can use a context that was just cleared and freed.

`mt7921_channel_switch_rx_beacon()` is serialized with the writers by the
wiphy mutex; the worker is not.

Protect `dev->new_ctx` with `dev->mt76.mutex` in add_chanctx() and
remove_chanctx(), and validate it under the lock in `mt7921_csa_work()`.
Keep a local pointer so the context can neither become NULL nor be freed
while it is being used.

`mt76_connac_mcu_uni_set_chctx()` tolerates a NULL context by falling
back to the current phy chandef, so this race does not always crash, but
it can still dereference a freed context and silently program the wrong
channel.

Fixes: 8aa2f59260eb ("wifi: mt76: mt7921: introduce CSA support")
Cc: stable@vger.kernel.org # 6.14+
Signed-off-by: Gris Ge <cnfourt@gmail.com>
---
Compile-tested only; I do not have MT7921 hardware to exercise the CSA path.
Reference: https://lore.kernel.org/linux-wireless/20261025140123.12056-1-cnfourt@gmail.com/

 drivers/net/wireless/mediatek/mt76/mt7921/main.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7921/main.c b/drivers/net/wireless/mediatek/mt76/mt7921/main.c
index 9b13e9c25cf3..6a575a2763f0 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7921/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7921/main.c
@@ -1394,7 +1394,10 @@ mt7921_add_chanctx(struct ieee80211_hw *hw,
 {
 	struct mt792x_dev *dev = mt792x_hw_dev(hw);
 
+	mutex_lock(&dev->mt76.mutex);
 	dev->new_ctx = ctx;
+	mutex_unlock(&dev->mt76.mutex);
+
 	return 0;
 }
 
@@ -1404,8 +1407,10 @@ mt7921_remove_chanctx(struct ieee80211_hw *hw,
 {
 	struct mt792x_dev *dev = mt792x_hw_dev(hw);
 
+	mutex_lock(&dev->mt76.mutex);
 	if (dev->new_ctx == ctx)
 		dev->new_ctx = NULL;
+	mutex_unlock(&dev->mt76.mutex);
 }
 
 static void
@@ -1501,6 +1506,7 @@ static int mt7921_switch_vif_chanctx(struct ieee80211_hw *hw,
 
 void mt7921_csa_work(struct work_struct *work)
 {
+	struct ieee80211_chanctx_conf *ctx;
 	struct mt792x_vif *mvif;
 	struct mt792x_dev *dev;
 	struct ieee80211_vif *vif;
@@ -1512,8 +1518,14 @@ void mt7921_csa_work(struct work_struct *work)
 	vif = container_of((void *)mvif, struct ieee80211_vif, drv_priv);
 
 	mt792x_mutex_acquire(dev);
+	ctx = dev->new_ctx;
+	if (!ctx) {
+		mt792x_mutex_release(dev);
+		return;
+	}
+
 	ret = mt76_connac_mcu_uni_set_chctx(mvif->phy->mt76, &mvif->bss_conf.mt76,
-					    dev->new_ctx);
+					    ctx);
 	mt792x_mutex_release(dev);
 
 	ieee80211_chswitch_done(vif, !ret, 0);
-- 
2.98.0

