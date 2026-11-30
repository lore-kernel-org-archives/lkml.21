Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796060064;
	b=G+/mwVarB4wo6685gM2ATSgsWgPuxi7BzodAQcQ37lkmYJmC0E3Nc/8Fw4aAYg9QyS7f
	 CLkxW+7Y9628NnPaF97hIoqSJ3J4OxzlRnMUbZjxFHzqhIXUu/QOpJqgaZ1bYiFzxCbkw
	 gjWKaZu/BhvvWad/uTsCiqEGyEEMzPf7FYumFGDn4vCUKo7RYvkqM42lPoALwrI1TxU8a
	 eDyqkoEd49B8KKjzYXKZVwpo/bbsMN+VhdfcMkcqo+Vjl2hXCPp2xQx/aPLsUVn4hgGz7
	 uybgI5EMPCadLbD4qUCV2/Qj20JQmQJllXCo4FU9idumL80nTpXtm2ThAOhuNbnZctg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060064;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=kYqjQ6yQIVVSksTgorrN/VnNn5cVOboxk981cARM2Ks=;
	b=f0WrEkdhUrY3Y7Lt1CLQgLhmqnZxblTivYSY0t4/zXl4YrwZwb7sH7kW/y8SYevudBQM
	 wwQ3F4hdXhdYTLIfG368sCGbrbzIKHNDsOgDqVCKoqv4jSOsi6ONhBWxK+0M3flLGd/uE
	 04v3oR2ok1xxd6STKVibWxuxXdtv/rLjB9c61IiZVTdBwBpel9S8JX9YJFBTzst5Bwpit
	 MfRdTYneqPqkcq9PUx3WHA7nGQgS+cnmVUIlfHAMOJ1r6CJdWP5rvVZ7NkCiGNFfqf4ek
	 TCaNiiTeLDmXbd+40nvWWdwOdLuihTZT5Q8ZCUG1l5QRJ/Mgxy6BbfrAw9TYl6E3Pyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rHMf6QNq;
	arc=none smtp.remote-ip=74.125.231.72
Received: from mail-oa2-f8.google.com (mail-oa2-f8.google.com [74.125.231.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54FE7606A6B5
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 17:34:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54FE7606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rHMf6QNq
Received: by mail-oa2-f8.google.com with SMTP id 586e51a60fabf-4ac019524a3so907350fac.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:34:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796060063; x=1796664863; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kYqjQ6yQIVVSksTgorrN/VnNn5cVOboxk981cARM2Ks=;
        b=rHMf6QNqalzwDX9FjACM1p3n9XWZ3hS3hEj5qv/9rxz0HRbJBZp7C1XzvX3zyrrKMb
         egnNcKnmSms5PDVL2WTGbDq/izwIilBrY2VlO47FpW5/NDmSCM4Q36B7Q+ztqMZ2uLQ3
         8wXn3E5W1WqNga/ig5wQxHCCWjN36fl6+6t2vnDmBg/jwISkHHE1nx2RfwzqY5iblgbW
         TMMmPOwl4PXAq8NIa/vwNpUcHpfRwAQohwFKmYqK/ImQz8mFkG+Q9Hq/iLbKU07eLiV4
         N+K7qzDyOhkRQb69u4D12SDVYrgYBhRcwUhSPO5PNvfoRMU9xBkL9VYkMjQ3qKYsqfqr
         U0SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796060063; x=1796664863;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kYqjQ6yQIVVSksTgorrN/VnNn5cVOboxk981cARM2Ks=;
        b=T1FYsj1UJN7FsS128eMp6iIwkElDAsJAhx7Fsaizvxl9vORdigcEyuZlGZSevvZ3RS
         +vGYvusvkm1giBx8XAHVMxS3+QJz11A+MIJCOkZTJURvoRxqsgjWAnlu5eGOKeEeQvNo
         vxvPcaegJwOzEANYXbxKT8Z/nwMetZBtql5/RJV9GZhvU4cEnznZYmhXV7wTvbp+WR2l
         oC0nQ3g9YrUgFRGSEo9u27zeuKhJCjYUxdw4603I67IMSwdf/5/NCFQd8gZa4ZK+5wYH
         +4AXKna4yBbeWHqomp/HkGYmi/PFl45o6fxCqkgdLeom2zwOxWCr683B98ZgaHzqsUca
         o26w==
X-Forwarded-Encrypted: i=1; AL+hErHsOJVMSXvcxoKiqN9kI1rnQHImcawo3NeO/2tNwk2QHG554rIXyb6vp1cjhh9HeXs2rmtuiddXjVMr+Lc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9APzCWILTKmqVaZghfVpnaF7eCEcW300TUI/xRd2G9eJgbSuG5
	UWtAus/EspPCcyq34yu/c48LipF99cMN9HnwYIwlDWEegEhj7SYlHDNI
X-Gm-Gg: AZFdTZe/40eMXSRtPrQDCsKa/j+wA9UOmX0MR8rZpXDhP9HM7Vn4W9mLAeWHoxmQBS2
	ZzvE8xJFY5ZouG0Zk5gHbK7TkUDvfARhzoyK3+yfxolKOiJnS8nXMcmjAjSHbSgjHmP9XxVTPoC
	nFXqllSvd/TchrcDIzIu1wix14l7BAmny3pFCUsD3ISDpw61mk7rd3h3OnA2rbuEVXvqXeYsyGf
	ro2sRP59vedb8rWpevHTzOEgECAp/FMPKeaUPunM1J/NZyPR4xJeMgp8y4AXPn70/P5bUqWCYPV
	+VEOiTrvEOLcjYeZQobGs9rWVdrv+5L7fVnq3P9XNDHQHK3WJrxw/HGWo/JFdMFoxzUUw4M0XfU
	+tJLG00yB28epzfeus30UIsfxOdWt+MtiXH0gxS8nJWDubfRDJo13a15Pkcp3O2TDB6kzOl6Ihs
	Jnf7Uz10RrS/zlQNBG98e0cfqgFpzJGGddBGUxU5ndfEQaNr+s4YF4qpUNyy+w6YtTIX1HNRYwC
	xInSdp6L818pWaZwdkvYg3JB+gQ/BCe0htiytM39YprNrHjhlAnAXWpaJ1bU3NiF70Vg68ejioI
	0ewYaSTvdAoMMRnRzhRGnnYni5S6FSco4azcm4ul3PWyA79pXWwu3/CbwFHWUxuZ+rupl7pzLS0
	1BZ9dQDQrUTXPt3lXxtE=
X-Received: by 2002:a05:6820:612:b0:71b:7b70:6716 with SMTP id 006d021491bc7-71b7b70692emr14599683eaf.69.1796060063206;
        Mon, 30 Nov 2026 09:34:23 -0800 (PST)
Received: from [10.10.18.223] (wsip-64-207-253-118.tu.ok.cox.net. [64.207.253.118])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168bdc75sm26121126a34.8.2026.11.30.09.34.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:34:22 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Date: Mon, 30 Nov 2026 11:34:16 -0600
Subject: [PATCH 4/4] wifi: mt76: mt7615: restart mac_work when runtime PM
 is disabled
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
Message-Id: <20261130-rbrue-sheldon-upstreaming-mt76-sdio-idle-v1-4-a3eab86bbd8c@gmail.com>
References: <20261130-rbrue-sheldon-upstreaming-mt76-sdio-idle-v1-0-a3eab86bbd8c@gmail.com>
In-Reply-To: <20261130-rbrue-sheldon-upstreaming-mt76-sdio-idle-v1-0-a3eab86bbd8c@gmail.com>
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>, Shayne Chen <shayne.chen@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Ryan Brue <ryanbrue.dev@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796060056; l=1888;
 i=ryanbrue.dev@gmail.com; s=20260906; h=from:subject:message-id;
 bh=zLRgnW3F2SGNSGF+tHyX/X9diV83zrpvYsGMsid4Cm4=;
 b=aALjL8yuqW79iV4VTx8z5PHYKQIIaR8Ogij3EoeCgxH3FuAFqf5OBRtLpdUg4uHh1FFLduOni
 o2Q24LgWFeuA93oPdyYggWCSDKzh1aHDP26WcWxzrRp2yLlWQf+ZeTQ
X-Developer-Key: i=ryanbrue.dev@gmail.com; a=ed25519;
 pk=KsUvVaP//v/2q+ZBuacc7cLbsyEYn+AD71Sn28oZWKo=

With runtime PM enabled, mt76_connac_power_save_sched() cancels the
pending mac_work on every activity while the chip is awake, and only
mt7615_pm_wake_work() queues it again. Disabling runtime PM through
debugfs while the chip is awake leaves it cancelled: mt76_connac_pm_wake()
has nothing to wake, so nothing queues mac_work, and the channel survey,
MIB counters, SCS and the tx status timeout stay stopped until the next
channel change, start or resume.

Queue mac_work when runtime PM is turned off.

On an mt7663s, counting mt7615_mac_work in a function trace of an idle
link - 26 runs in 3 s with runtime PM off, none in 5 s with it on, and
none after switching it off again until a reconnect changed the channel.
With this change, 26-27 runs in 3 s right after switching it off
(immediately after enabling it, and after 5 s of it).

Fixes: b1bd7bb8121d ("mt76: connac: unschedule mac_work before going to sleep")
Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt7615/debugfs.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7615/debugfs.c b/drivers/net/wireless/mediatek/mt76/mt7615/debugfs.c
index 83cffa94bc0e..630f29069aa0 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7615/debugfs.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7615/debugfs.c
@@ -127,6 +127,13 @@ mt7615_pm_set(void *data, u64 val)
 
 	pm->enable = val;
 	mt76_connac_power_save_sched(&dev->mphy, pm);
+
+	/* With runtime PM on, mac_work is cancelled on activity and queued
+	 * again only on wakeup: restart it when runtime PM goes off.
+	 */
+	if (!val && test_bit(MT76_STATE_RUNNING, &dev->mphy.state))
+		ieee80211_queue_delayed_work(mt76_hw(dev), &dev->mphy.mac_work,
+					     mt7615_get_macwork_timeout(dev));
 out:
 	mutex_unlock(&dev->mt76.mutex);
 

-- 
2.56.1

