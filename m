Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797470470;
	b=FiAAdnStxkpxrTVwgEelQP9mFKhu3ueDuqwX0wXpFEe5nR8nPS+FvTXUz2i05yr4gbcg
	 fsEudRwxW/Czwd5MqMREkQYb5d3XyG0lmu6Ca+XRAtJSCOaCZo1+UPXjwpVYxgD0YX+f1
	 1LauXGQ0y81zjPfcNfskuGb042XDNVIxceO8MkGfUxBgc1gL/qI8345mh4xH6Hwpcqslx
	 ri1RfOAfXOhqNrnwSANMxEuEhfiGzzBQfT1Vp6N2YZRuGX/T9jdCYKQ7RkCDTODKgu5pV
	 YHWWKf7MfdBxDzSBlCR6Li0GhGWzPKuZgvOQcuqHTGCrdxONBzcXNqVQoC/qgZ1iC6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797470470;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=pLGWsjeW7rcY6Uj7jDD9QqZx0AgrI280Qoto5ZSIrHI=;
	b=s5u6N05OYlKPpslrUzkd+lctphshMH+JqcufdZsEqfG1NDnq7MAXVCizM5pTxPyqefne
	 VZp6w087e2BDpPk1aS5cJHHrPSKHHxZ1l+qoQUHP5ieCFUBziEhd0EnLhugmCD+4CaEjd
	 cxQsn53rvfsr1BqmUqbbzT3Hwo/SgpkUFVzqmlqE3S98/wvyDBwHZV+Wl6iEHcB9mjocw
	 cy3to/Q/OkHqB/4MNvnSpbKGrZVV6hbHjsa8cZ38cVpizS/S/BHT1Evh+UHZRUnj48O8q
	 pmgIa+QzbqUTpIsk7nysFyIX/6rqNwI5Y2QxMrj60Wp9ZQgATcmrlKVb8mgviy64R4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tr8tPvJ2;
	arc=none smtp.remote-ip=74.125.231.139
Received: from mail-oo2-f11.google.com (mail-oo2-f11.google.com [74.125.231.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F794606A320
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:21:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F794606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tr8tPvJ2
Received: by mail-oo2-f11.google.com with SMTP id 006d021491bc7-71baaabbbb1so70029eaf.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:21:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797470469; x=1798075269; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=pLGWsjeW7rcY6Uj7jDD9QqZx0AgrI280Qoto5ZSIrHI=;
        b=Tr8tPvJ2gluUK9uwbEtI9vgDtk0eJF30m73yZNl0TLOhskIP4O2S9bWRroRLVpUXRu
         zMzHT8GaoUec9fZVYB14EgToDJCqB4VTWYYVF2cKBfT5PZ7Qxyf9knYvUPAdB9+gTDLI
         SMHwX8JQVYve+LTnT3mLkHdRzL8b22hGmyFaQ5Thvb3/bYObVazL3Hi0de8w0DUzT1iU
         ErQ9AN5vcU3zR3mXh5/0kSy44UNXQQRJiJhrr3D3cEpvGq+qaQli9H6HMXHETi/zDBDC
         +k33wvUHki8doFx+nNrdtNyzSGEXbXF5yu53pziXYxTRnb6yIyuHFXb307Xu60xu+SaD
         jcHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797470469; x=1798075269;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=pLGWsjeW7rcY6Uj7jDD9QqZx0AgrI280Qoto5ZSIrHI=;
        b=1cW4UXZW3l/D4RPndRkgu9pkUdp83xdfKTsNo+bP7BiYRIhAr5m5viub0FGJkdkNOB
         2RB2M5rU5od02az+ZZzFUJqMrwhB4qltkRJkDNiQRLhKhMoHh4iuAVoa5rd/qFCH0VqX
         ZX5t7TOR2svlvhTNnrlssh6847xyJlMc7rYDjqYhkuYqz66HeKo9fkIEx5hmMK6r22nF
         icUZH+NIgbJmmCYyMRTluXg8SR8iWL8pKttwdFOBXLUiwDco8Ag9WHSCNn0yrIMZ8KUc
         E11e38T2Z3Oc5mFGvCxZzDCEB40DEsjDCMY/osdJEaRa6F9rqVqIvJr4+XdxSCFpqre5
         tkCQ==
X-Forwarded-Encrypted: i=1; AL+hErETf9NZ4zbTIZrsYv20I8YDEOCsjiRYvOveBOxPeDKArbMN3MejuCcvUHxV7Ez6WqkPmoznoex/koCcSx8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEr1xjWc7VjSjiVdpi3uhEILTdudSnuXBsf5IbTOeDI53hI9xu
	6mi6UvLfUr2RsnQpCtqSV94Bj80Q2E2uSJ7JqrjoSFDQlv8ZNGzup3DY
X-Gm-Gg: AZFdTZc8nOZ0FCodmztlvUO4PfYnYku3nEpmptZNKbhs2i2Su5qpAUn+T9vxe8xyyBv
	zZuw0EWNnDSndarhShMjGpyTRvm+YvjJPuVoPLDxwX8r5+NGgmgDfJHdw8tqYIgReclgkQt9p7/
	Y6ot1FVarKOdFmrWM2MV73n4jypjCRlJPZpcozf9gzcpeIDOrdKwbl7x6IM9R4HYoO+hPGefQfk
	z4oMClQWNdGCMPG7Fj8GzG6NREKWSGXfcArWn1eLl3tdEr57RwL8ulwRAiQcEaQwcLR5+1a/vCs
	bhPH9LFf1YESg4YGusJ0sbehu+3iY9OQdycTD/dN8RYZ6RZgRR1j59lO7L/kMHRk5KiX98qV6/v
	6EkkwWJKmg8WFoCgiL6X8GHxdZ+vwYhUjtJpmlpy2vjpu9f1POA/Vzcpty9EoALoPepsj2S9/ii
	DxzAcD+41M66Fh+mUYBbwP8Reki+NOg91gLXzGDuoB0szIM2c6r0LOPKv09IFDXUig26vjrMWjd
	BJYSIZre4Ocv5KggDHNdayVfzJp5CgxJGOQiKUSeBLtMLjo+1KxZqIymfvM6hPtWQ/e9o4feKNY
	2mgTjjEG7AHl2BttiIsmymFdpI7AE5abGrQ9+35YGXnbAA==
X-Received: by 2002:a05:6820:824:b0:719:1803:3134 with SMTP id 006d021491bc7-725d55312a0mr312076eaf.17.1797470468985;
        Wed, 16 Dec 2026 17:21:08 -0800 (PST)
Received: from [192.168.18.164] ([2600:8804:5716:d800::d500])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961a9568sm7073086a34.16.2026.12.16.17.21.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 17:21:08 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Date: Wed, 16 Dec 2026 19:21:04 -0600
Subject: [PATCH] wifi: mt76: mt7615: don't update the regulatory domain
 while stopped
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-rbrue-sheldon-upstreaming-mt7615-regd-suspend-v1-1-8d3cf7622224@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3NUQqDMAwA0KuUfBuwSjvsVcY+qo01MGtJ7BiId
 x/sXeBdoCRMCsFcIPRh5aNAMLYzsGyxZEJOEAwM/eCt7R3KLI1QN3qno2CregrFnUvG/Xx461A
 oJ9SmlUrC2bk4jtPkF7tCZ6AKrfz9f8/Xff8ARB4TQH8AAAA=
X-Change-ID: 20261105-rbrue-sheldon-upstreaming-mt7615-regd-suspend-b55a33996c1f
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>, Shayne Chen <shayne.chen@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Xiong Huang <xiong.huang@mediatek.com>
Cc: Ming Yen Hsieh <mingyen.hsieh@mediatek.com>, 
 linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Ryan Brue <ryanbrue.dev@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797470467; l=2942;
 i=ryanbrue.dev@gmail.com; s=20260906; h=from:subject:message-id;
 bh=+eJ9SMyOt2NH/gdN/a0Wrwm1pBMSIst3+Q8C1ADNOts=;
 b=Lalq599LDERebkb3IAF4k19oMC0f39qYbQEpSWx+X8hp3ENTKAG5GlvmPYbiljYxG2rYnF6O0
 E5XSWwytLjUBBKqZk4DOLzMXOdOn42WIp2CYV/ErwouDQhQDHhuGw2j
X-Developer-Key: i=ryanbrue.dev@gmail.com; a=ed25519;
 pk=KsUvVaP//v/2q+ZBuacc7cLbsyEYn+AD71Sn28oZWKo=

On system suspend, cfg80211 can call mt7615_regd_notifier() after the
bus suspend (mt7663s_suspend() on SDIO) has put the firmware into HIF
suspend. The PSE barrier read after the first rate power batch then
never gets an answer, and resume waits on the MCU mutex until the 20
second MCU timeout. Skip the commands while the phy isn't running, and
send them from mt7615_resume() as mt7615_start() already does.

Fixes: 14a7ba034fcd ("wifi: mt76: mt792x: add PSE handling barrier for the large MCU cmd")
Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
---
Tested on an MT7663 SDIO module (Fire TV Stick 3rd gen; v7.4-rc7 plus
the stick's platform patches and our other, unsent mt7663s suspend
fixes), Wi-Fi connected. With WoWLAN off and without this patch,
mt7663s's resume was still blocked when the 15 s watchdog fired, in 2 of
2 pm_test=devices cycles; with it, 3 of 3 resumed at once. 4 of 4 WoWLAN
wakes still work, and a trace of one showed both commands sent from
mt7615_resume() and answered. mt7921 avoids the same race since
d0a2bc5fe712.

This patch was developed with the help of an LLM coding assistant.
---
 drivers/net/wireless/mediatek/mt76/mt7615/init.c | 5 +++++
 drivers/net/wireless/mediatek/mt76/mt7615/main.c | 5 +++++
 2 files changed, 10 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7615/init.c b/drivers/net/wireless/mediatek/mt76/mt7615/init.c
index e6685c51fa6e..9e47d09002fc 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7615/init.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7615/init.c
@@ -350,6 +350,10 @@ mt7615_regd_notifier(struct wiphy *wiphy,
 
 	mt7615_mutex_acquire(dev);
 
+	/* the firmware may be suspended; start and resume send it again */
+	if (!test_bit(MT76_STATE_RUNNING, &mphy->state))
+		goto out;
+
 	if (chandef->chan->flags & IEEE80211_CHAN_RADAR)
 		mt7615_dfs_init_radar_detector(phy);
 
@@ -358,6 +362,7 @@ mt7615_regd_notifier(struct wiphy *wiphy,
 		mt76_connac_mcu_set_rate_txpower(mphy);
 	}
 
+out:
 	mt7615_mutex_release(dev);
 }
 
diff --git a/drivers/net/wireless/mediatek/mt76/mt7615/main.c b/drivers/net/wireless/mediatek/mt76/mt7615/main.c
index f526e86021b2..9c8b75ca1de2 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7615/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7615/main.c
@@ -1334,6 +1334,11 @@ static int mt7615_resume(struct ieee80211_hw *hw)
 					    mt76_connac_mcu_set_suspend_iter,
 					    phy->mt76);
 
+	if (mt7615_firmware_offload(dev)) {
+		mt76_connac_mcu_set_channel_domain(phy->mt76);
+		mt76_connac_mcu_set_rate_txpower(phy->mt76);
+	}
+
 	timeout = mt7615_get_macwork_timeout(dev);
 	ieee80211_queue_delayed_work(hw, &phy->mt76->mac_work, timeout);
 

---
base-commit: 54916b1cd6f675f1161025f314e1323a36ff40da
change-id: 20261105-rbrue-sheldon-upstreaming-mt7615-regd-suspend-b55a33996c1f

Best regards,
-- 
Ryan Brue <ryanbrue.dev@gmail.com>

