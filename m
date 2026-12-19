Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797658207;
	b=NM0ksI9EgnCDXglo1LgcKzPRT9NVRlXxxBqXhIJ5jwDVY6zrja9Ris3VoI3auchuu/cU
	 iRyAsJ7MpHzWyZoxyBsicopCTzb2QD9dChc++II/dcTGrk8MKCsndujjAM3R+Zcgp3Zbu
	 zjVQCKCLuRjtqeox4fz5IeLqcKf+gCSaco5OhboIjhTXHCunVXsXfRYvjRuqv3z6ngF1i
	 BhtV4Ej0V1oKMsnHQtVd2MOjl3EQIxI7xwARw88v4qxZnCuITZixRQeJ+VgR7LbFOjyRM
	 OscEU6ZQk9yTAhtGfZNe+h6H0vzx301PI60qMa1FWyU+WEEExR087qoeohmEEZ2NAmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797658207;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=6gAyjZ+0I1EPFEqrYObXiFVXG9nH2V9DbSsqvu5kKxI=;
	b=1xejAnrK3v9LNSzYHSV9zYKm8urKYUwwSB1aVETJBhqlXZoML6OH4j0OjyvhzfHkU1z5
	 pTUgH+Q/5cnKWiV42HspPFyBkOQd64ql0im+Bo67txCqZ3hIW0lJju99d64yNgjSgsPBW
	 0l0Ki4tjzwEt+Wj01M3JhRTFepqCsH+7SxXAqC3FG75zzM2k5hJFjMpibhRhG6NEGTIhU
	 cqlIw3+r7XE2DsB5RHh28LLdT1XX79CgU7uCTTfM/TMJ8oEISelXWjB4hGo0k0eqjSCGf
	 XCRVbtzbYJbv/GpMgZQ+1FdQILzKDGTcXxBnjLv+FPWDb8JYq1Gk4DFyadtRjrbhLxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xlfA9Ynv;
	arc=none smtp.remote-ip=74.125.231.135
Received: from mail-oo2-f7.google.com (mail-oo2-f7.google.com [74.125.231.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D99A606A331
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 05:30:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D99A606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xlfA9Ynv
Received: by mail-oo2-f7.google.com with SMTP id 006d021491bc7-71df0a40c97so188095eaf.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 21:30:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797658206; x=1798263006; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6gAyjZ+0I1EPFEqrYObXiFVXG9nH2V9DbSsqvu5kKxI=;
        b=xlfA9Ynvx3Pndmyl0wyXK6Zpmutm68PfJ9fiOq/lcutAJO7XOOMu4pKFSf4zZJmB+e
         IAVHOZNso9zEh7U4Autp7IPY6vk6MV28XwpRWc7jKDQ3BZdLGYti7ykaUgQMUH59pMnn
         K3Q5YUo8GInkXgzUZjyxYxe3x6mCHyow88zJS9YQ1xKcEKY0DdYsCjjKvTikvj3XJbsu
         CMHcKqfc7zfTvC2vNtBpm1vZaGmF1Umew3cIjudDOaPFMBj5HdKiIsDCDRXyb+GRdw+m
         fSk4NQ4Jqs7vTYeiy70kzPBY0IVhxIn/IXZQfm3RCqC1Nn2SHFg3UUNs2udg2VMCX+v9
         1MfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797658206; x=1798263006;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6gAyjZ+0I1EPFEqrYObXiFVXG9nH2V9DbSsqvu5kKxI=;
        b=XBsFIvXoGb7HJTvdQYfYxOFt1fu73DUdpKKXaqzPVIaIFBsyuZhGPpGJb07wb8vx9A
         xiewCOCnWE7bWZPj5kjYrpVynToKXRIkHixCsqngPp9oVTKepK/5YkK3Ui+s8MKQ1pTv
         cmoeezf3BS8v9W308qsVDTFuF6QZR+PSnf3zSTnlUN1JuN8m1+Z5yD5Fw/2cVsMhTQGP
         IXsXT9Wc1Ua8I6o6QwzjWW49OuzP/ScUzI/gudjH4ldDzKhRztXpdH6QW3nTiwQen527
         iJxx5sxMd7RVgS281dVJejOURMtn5R6tfVlpdJVD/u6k4irucg4BTUyYhgnKyh/Tc72K
         aPcQ==
X-Forwarded-Encrypted: i=1; AL+hErGn169U2i+3EPTL3g7PSuE5tzrExUuofG96Zy28CxnEwT+OPJ5MLTCmZGDXHQbxSfMyOBefCtQuw48B+1I=@vger.kernel.org
X-Gm-Message-State: AB4q+uEl1bGSSVbDUYlGKhcBBtAq/q4JWS1XUV5uRUk7j59loyuy3Ly4
	0Iwz23HJciZVfE2CszbQEum6hKhXQwWgyeUxqpq+d+YoToYhihADDDit
X-Gm-Gg: AZFdTZcLYYoCOzsSjkSpRdBRfNqf9j2vCt2FHf6Jj2ytduoah8w/Ba60lirUjxjk+8i
	hE8MrSlHG20/hQJwZPNV7tsonRK5PMKjf3VbkV+Rhrp6AZ/wkmWrtcJaPsywqMhokcVCjH2VplY
	tNfza7wq/b2s4oqE10nyrW3drMYXNFyFEhfz+/x75e3UjMhDDCcbzyL5U+olBNTG9mCXUkFkec4
	Kae+oJgW9c2KBZjKaqZ+JK3p1rxk/QwXIYzviIGVwBa+/9KUscHt/bIjSkekQTqioR/wvwd18JV
	pscw6wc60pRYhyUH827VFStT2WchmT65dJX5CPi8m6nN8lLe2jQwvET0wZOyg8M7+Rbgv1g+TMN
	y27Mx7J2owvYG9YSmghE1z8T8qDtZlpPEpSMb0AnLcx9pgGExRswS2us3fUxPy6KymofOwlQWcM
	bTjefQ3Hp6CgxeduJpE//9u+Bsluff7k6TFhUdVnLjH50ZT/nvnDGG4dYGMDjD5GaWYrgAYkxAP
	YGsDE4cnZIfX2lC6th1QDtqnhV+NxRstDJolrJvIB/kLRMRiLExN5etpkueZ8MHVKLHHJUhCuun
	to/up2agdlvPyM1wARFLx/G11flvZSCstzmxrgz8wMkVBw==
X-Received: by 2002:a05:6820:c5cc:20b0:727:4d08:b9ad with SMTP id 006d021491bc7-72ec8b3d6f0mr251927eaf.48.1797658206414;
        Fri, 18 Dec 2026 21:30:06 -0800 (PST)
Received: from [192.168.18.164] ([2600:8804:5716:d800::3b6e])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e5827905fsm817844eaf.0.2026.12.18.21.30.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:30:05 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Date: Fri, 18 Dec 2026 23:29:57 -0600
Subject: [PATCH 1/4] wifi: mt76: sdio: initialize the wait queue for all
 SDIO drivers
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
Message-Id: <20261218-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v1-1-096e614051a9@gmail.com>
References: <20261218-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v1-0-096e614051a9@gmail.com>
In-Reply-To: <20261218-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v1-0-096e614051a9@gmail.com>
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>, Shayne Chen <shayne.chen@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Deren Wu <deren.wu@mediatek.com>, Wang Zhao <wang.zhao@mediatek.com>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Ryan Brue <ryanbrue.dev@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797658200; l=1702;
 i=ryanbrue.dev@gmail.com; s=20260906; h=from:subject:message-id;
 bh=DBnAckqYfEA5JIFHj1BdKSB4MDWaRk5s5gkkfxgQ9yY=;
 b=RhiWT8xZUn1zSyyuGawSQevYM21H1lOWxfh1g1ROFX8AyE6LOXLvI9oreOEv5TIYtAoGjE+bo
 fFBtPgYDkD0DrVcyBlRyusvHVnzzgrEY6/qzvN4pCpO95TBJUu7stS3
X-Developer-Key: i=ryanbrue.dev@gmail.com; a=ed25519;
 pk=KsUvVaP//v/2q+ZBuacc7cLbsyEYn+AD71Sn28oZWKo=

mt76s_txrx_worker() wakes up sdio->wait while the chip is suspended, but
only mt7921 initializes that wait queue, so a WoWLAN suspend crashes
mt7663s in __wake_up(). Initialize it in mt76s_init() instead.

Fixes: ca74b9b907f9 ("mt76: mt7921s: add reset support")
Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt7921/init.c | 2 --
 drivers/net/wireless/mediatek/mt76/sdio.c        | 2 ++
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7921/init.c b/drivers/net/wireless/mediatek/mt76/mt7921/init.c
index 2a33c8f2a156..0c3d2f13df7f 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7921/init.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7921/init.c
@@ -219,8 +219,6 @@ int mt7921_register_device(struct mt792x_dev *dev)
 	mutex_init(&dev->pm.mutex);
 	init_waitqueue_head(&dev->pm.wait);
 	init_waitqueue_head(&dev->wait);
-	if (mt76_is_sdio(&dev->mt76))
-		init_waitqueue_head(&dev->mt76.sdio.wait);
 	spin_lock_init(&dev->pm.txq_lock);
 	INIT_DELAYED_WORK(&dev->mphy.mac_work, mt792x_mac_work);
 	INIT_DELAYED_WORK(&dev->phy.scan_work, mt7921_scan_work);
diff --git a/drivers/net/wireless/mediatek/mt76/sdio.c b/drivers/net/wireless/mediatek/mt76/sdio.c
index 3aab588eb87f..e37f1531ced0 100644
--- a/drivers/net/wireless/mediatek/mt76/sdio.c
+++ b/drivers/net/wireless/mediatek/mt76/sdio.c
@@ -656,6 +656,8 @@ int mt76s_init(struct mt76_dev *dev, struct sdio_func *func,
 	u32 host_max_cap;
 	int err;
 
+	init_waitqueue_head(&sdio->wait);
+
 	err = mt76_worker_setup(dev->hw, &sdio->status_worker,
 				mt76s_status_worker, "sdio-status");
 	if (err)

-- 
2.56.1

