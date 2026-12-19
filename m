Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797658214;
	b=UUDaygGK3ynH1jfC5SU8CP5W6Bh5kCqFGITcOw+L6rGVfGi64FEfo8+DT6B9zYKF1usB
	 BYZ2/KCU4YaFG/ATqVaSJLwCX5XyuI7MevI8avHsTo5cCXvmcMuqX3RwYRF7l5sEjQNrM
	 WgH41ldl32hh+o9UW+si562An2+lTuRMJRNvvkz99cUVS6FOROQxkRmbEMbJUrJHFNE/f
	 74HMzZ3C6PsQOBoyusRZ4rGnRHiTrCtpBd1zP6Y+95Qj3+eT6Z+NUM8hQ/ushX1SxcPjk
	 R6rr4JMyOiahawXaGVv7LbM4Ex+QcN6P9Wl71GbeduH9txPAV4C+Mt3IDZNRxG3RjPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797658214;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=95m+XULWvYVdHT7N+NKxegyKiGGgMcgI26U4qmGyvgY=;
	b=V20Kw5KBnLVIW4FRUqizDygHPiXmhzFKeXrLCrVHBOAk51QTHP99oehhHasOxSeKLvYR
	 HNYd5GTD0PjG2o08Xj8jfDrn+NBVyZ2Qrq5c/jS7E7MuwD5ANX+lysaSqVW5ZmMc6cfwp
	 SSA/f0+k7+bxVWBRoDw47O/2SxVNQzPgFI6ExBIjBFGKvn4YMoB9ci4o5jzohUDjyIIth
	 iy+xbU4bZYtGga/z73pO6Ii2LUvDUaMbHLozH+QLbo0sNkXWFKiL48EMh2uEY94Lo94Jq
	 pBRaMR/IUHNjwq9txEu4dmmiTA3vlAR9+E4ITJ1OAVat9Fw2/0enYPFBjPE3YHAOw0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=htXHa3Im;
	arc=none smtp.remote-ip=74.125.231.139
Received: from mail-oo2-f11.google.com (mail-oo2-f11.google.com [74.125.231.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76650606A33D
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 05:30:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76650606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=htXHa3Im
Received: by mail-oo2-f11.google.com with SMTP id 006d021491bc7-71baaabbbb1so863502eaf.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 21:30:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797658213; x=1798263013; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=95m+XULWvYVdHT7N+NKxegyKiGGgMcgI26U4qmGyvgY=;
        b=htXHa3ImdzL3BHXTwbI42L0fiIKdJplwh7uD5OBZFcuFLGi7gsrCcD7YmxLYtB1rHO
         Wl/7HLRMt1oJO+QOJgh30KZt7Xc7bOknmMhbLlHv+ZzdXIjIQVGx5fiIdE6mDENitE27
         +fqfFEAcjWBxptM5tfWJ39hhMDohH9/wbPacFGCI6GIkIF74bp+cSoHAHm2vOuEX3pfV
         aFr+pvhOHa2dv/Miz7LaNzDtjfbni/RMKNOgZ7Tx8Qa9H5d952UuPx4Bivz/BS/vYkGq
         f1oz9rVRlEaGxfeZzsLphx8lOGcDQ8druOjnQOI3onBGLitCy24BpcXg6AsfkrOWA3au
         6IOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797658213; x=1798263013;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=95m+XULWvYVdHT7N+NKxegyKiGGgMcgI26U4qmGyvgY=;
        b=wlSL5pSNfJzj8lHIJ0vTwm4hWxlT/rnCEmVi+TnHUgy6L5jnOIxDHd4ocrf3PNUu/2
         Jpp9boKHMAqEtJlLND+khN0PO2iuWVSrzv8S76erIZTr4SDMPdCc5U2DKZJUGez06LbL
         9N6+tgGzs8I5GkdjZXsZzAXWx/K5RKhS9wSgIpK/EgYW1hMHg6Sst09D/fP42kYuM9xP
         OTc9IFVzwOF5Vol5NBtsd97bMCDUwN7HXbf4KEuQIQVuzCWq36+RN9U4IU2h5EDIk8m/
         L6krtbqpOgU4iaUQRFvHtRgqzqg+JkxIjG+gbgmdWMsPCkJUPT+rRgnhIX0F9+TfE6s4
         H2bQ==
X-Forwarded-Encrypted: i=1; AL+hErGdlNIWf3VTIimihdVU78cjCaiiGDWN+vqy4enKrbScvKajiZ8lsYd+5PKXQCIu5EToBn5LG9TYeWUZUhs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGdhJOpxrXpLT6mnS+6a/oj6bSX45yHsSmn102fwCkYIL0ahycy
	rFq+T9znzjExXV6WSzzmCmwQVc1EXEULu9YMCgS1+3/BwSShrnjXqfPL
X-Gm-Gg: AZFdTZcc1eICvcr1bkTIsJmaxpoU9VsqOZPSFitfPi/MW6yrG2og1T0iphxLi88R4Y9
	MYjpZSSXU7FclVHb2GQWKGehm9VAzoe7qBw03Nxsna6heRSSKfpV6a9089o/nwQnXG2ilG5StOF
	7k369sswJrugjLRYnex6wjSsq5XwH3Og0Jna6wDKBi7t687DgHMh2OOLrSuHP+QCwET32k1EBur
	/s2kjGYFfV8S9dbgRysNLqvCmmvPWnY+5CuzaAzQQRXYx4t/KXeyx8Ke7nhsWWtfx4jWK+ecE0T
	Wx4+fGJlI6btf9ln3OC05xFom06ZmHh0+Om0tZIzqbNF2xZBaN1rlCzWplnZCErGU0CkKObBLhD
	r+pCJg5Bz4oB/N8NHHTgcMW+xMAWtPClfydyEPU7RqpAgcBIblyf7bIdbV9qav6gBlQQ3rlHjIl
	rHQ9znjutk0d+IWW4FVm5SWoSAGAGlG6hsUSYVVmmEB1LXhDkN83zzRoplzxi7BDhoRcqKoHrAA
	ThcFCz45A2jG2laRHGlZvVHl8KOZwb8WP3SlBUumY4iUs4/qISsW6nhxfXS8oXeWkZ2UeowDoHr
	z35R4bXt9ZGmc0jvtHQkr/frfE676wRFVoUpxQxSbvMp1w==
X-Received: by 2002:a05:6820:2d09:b0:72f:5928:e2fa with SMTP id 006d021491bc7-72f59291b7fmr115849eaf.38.1797658213550;
        Fri, 18 Dec 2026 21:30:13 -0800 (PST)
Received: from [192.168.18.164] ([2600:8804:5716:d800::3b6e])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e5827905fsm817844eaf.0.2026.12.18.21.30.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:30:12 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Date: Fri, 18 Dec 2026 23:30:00 -0600
Subject: [PATCH 4/4] wifi: mt76: mt7663s: re-enable the stat worker on
 resume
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
Message-Id: <20261218-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v1-4-096e614051a9@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797658200; l=1108;
 i=ryanbrue.dev@gmail.com; s=20260906; h=from:subject:message-id;
 bh=/eVtvAwUgb6Xu2GtiCHb0vlhhrfbh+GzShuPgxUXVIA=;
 b=M5KnmTnvrXndZCZzfhTaDnh/64/Qo8ZDIMTIVuQbsiKl2FlrFw1zt4JlbRKMZMgmzEOy3ZCsl
 dKELO4RDjKJB9Bqclu/f0hd6qRK67ae5ZSzms8GbkCCUCjDqEWV/sNA
X-Developer-Key: i=ryanbrue.dev@gmail.com; a=ed25519;
 pk=KsUvVaP//v/2q+ZBuacc7cLbsyEYn+AD71Sn28oZWKo=

mt7663s_suspend() parks the stat worker, but mt7663s_resume() never
unparks it. After a resume TX status data is no longer processed, and the
next suspend warns in kthread_park(). Unpark it, as mt7921s does.

Fixes: 92184eae1d5a ("wifi: mt76: mt7921s: fix workqueue problem causes STA association fail")
Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt7615/sdio.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c b/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c
index 3b40c4be089b..1423d00b1fdb 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c
@@ -243,6 +243,7 @@ static int mt7663s_resume(struct device *dev)
 	mt76_worker_enable(&mdev->mt76.sdio.txrx_worker);
 	mt76_worker_enable(&mdev->mt76.sdio.status_worker);
 	mt76_worker_enable(&mdev->mt76.sdio.net_worker);
+	mt76_worker_enable(&mdev->mt76.sdio.stat_worker);
 
 	err = mt7615_mcu_set_drv_ctrl(mdev);
 	mt76_worker_enable(&mdev->mt76.tx_worker);

-- 
2.56.1

