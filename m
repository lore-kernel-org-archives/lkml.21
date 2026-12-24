Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798137828;
	b=pFNNkJ6fJ0/Mch+UmPcjAEYQr6ZmgN+GqBby6vju0JUcGShdshETePeu72FKwNQrmoTc
	 IAgH/Ba5lhjZkzWewGO3r4P4tW6jYh2Uf2AucainnJcXifseDds75uuRV1gUTovkkL1t8
	 CCbhJ8KdfXR5h+bjiXbXtDlSxMaRq42CHrcx2IXUgg63f9uUt1GJOS/JioHL0C3iyc8o7
	 FeUgL5Zy/xpasMGYfMIX8JoKymtX9UHQXP0G9O6LZelPcORsjt5iSxjZFzM/dEHuMAhnI
	 BALjn8z5tw2Eg+8DN6nSZ+t/RU4a+R7rcccXGnyDhlEoKRF40wZqKMFSr42fSJeOnHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798137828;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=nOL/u3rEtx4tB0XblZLHw14xKgoWzLtWXeewsIErvww=;
	b=TLZsx9sPxNTuBK3A0ZjVkD5Ht2z7v0Vh0JUoEH39xuGCFQ6/zfbfwLVAwNyzGQrjeapc
	 wFm1LIChUmpbuwGtAIwmvgV6eKd1gT3zEzjQapU5SVjq6Gq5gfB9vkRR5GOPwxT4kvP1X
	 y3TeZYDbrD4gBbo7asLUBUbrAp/0CweCeCRoIZu5ID6B7tOUGJYQyad1ZqypEHGU/o2Qt
	 0Ey6HXOEiASmi1Bve+ulI7enf22ADMaLI0+DlPAJ6AazTxIvfgl0eya2b53x8IIjz67iz
	 TeEdo97MNKzaZwEXkXFiAza6ATwyReSmhpxHBa8DfX6qTisDS0ObUPDQSK9OvQBFvfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nhX9nfwt;
	arc=none smtp.remote-ip=74.125.231.137
Received: from mail-oo2-f9.google.com (mail-oo2-f9.google.com [74.125.231.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA0B8606A68A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 18:43:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA0B8606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nhX9nfwt
Received: by mail-oo2-f9.google.com with SMTP id 46e09a7af769-866c38f15cbso52449a34.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 10:43:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798137827; x=1798742627; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nOL/u3rEtx4tB0XblZLHw14xKgoWzLtWXeewsIErvww=;
        b=nhX9nfwt8mR1rtnKyo4Qh2nOvHTXRym9TgcHADuuqnVBD+7EgerVmrTh+wdV/pwZzU
         LCfD4q8C+jtcpnfpiRgbZ6EjRXvk6QzygK2ZJMSv9Hw4wmyW5/tYrhvKefGVDyqOF09i
         hzswaFImGrPfN1R/mWrW4S51CgONl9IvbsDt6KDXerAbox8cZT7LkboP4sJlwt4HFCtD
         tFc9UeuSC+1/kDjpaQXs96m9W8yYHleWfIe5PfQSoJSIggbiTSfyUOvdXVGCQnXwn7VE
         AsEuWEFcN8fYqSe9C79Z3jFznPxdmR1aIJwWTKXULwA4SKfl4aqXPa2aBpTasHCBUdN4
         V19w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798137827; x=1798742627;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nOL/u3rEtx4tB0XblZLHw14xKgoWzLtWXeewsIErvww=;
        b=IcsByjB532xPgC7pbVhUyqVix0XGRNA3MANp+0jMp2fRmT6eLG8XlEU9tCURLyAJxV
         PKO00cOeyli4qcDq4v1MsayNO8aS6ODGUx5/UUiamDkKLTmXly5gu32EqoNRBrhE0QHN
         hUcXNiXWE86AfDZCSoow6c64gGXqbCzGyubnZ3YQVYITuu+mPPkuNSeRMfYyGYdgWBH4
         mBi4Ok5Nk0kp434JYbtexY3tvoJojkwiF9NKxmm9EoA4wMo6UeY1/9GQlO4xYpJQvMpN
         W6KBi+wEeaLyJIFM7accWS3u0Qn65/X9mJif2nJxrKwwIjt2GYJlkpDDvQIEQ3P0EGqz
         DxXw==
X-Forwarded-Encrypted: i=1; AL+hErHE57hWtBxS6eNEDXBPIhc/gBYBcFwO0M893BnSq46dj3DBiTzkDd+tBnOzdsJHGMp23RFNaS/TMvX/yy4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHbW7Nw+2Bv4ep1qrkB+MZXNpxwyUuvGbsIDDTBm21wgkCvz9E/
	N5VlueDO8Q+7sZyfauNCtTzm6F4tFwEtiMrZEg4+njqNmEYR4y2g7EwV
X-Gm-Gg: AZFdTZfo3FrNTxtaySenujXcNdczKSf+W31jidDevig341/2b1fxzmxvwxgmN/jAenj
	vRQNHjjAs+RJrgN0J6iVXxfOHQQmh3H09cY/zTj7t2K7wtLb8HasgQdvxLCEpztFzV278uhGrfB
	3suo31Q9mS97vfyxbMnDFbS1WL2P0LoewGeXbcNrqt8RTLJv1DmFlBAb9EgNfIu8o/DehGyWU/6
	X4rVw+vWGsYz+jh7Bo1v4RJ+LDKz014f2Ndnx1UFotc9dChVUa09OW2G8yyTaHrgSAsnmIQLE1p
	Tp/o0mzc+5Eib0rfLQzVpgwUWLsGwr1Md8/2Dm9Y6gIfsxTZVEdHpEKCwmomdD6dTGrQJqieE2r
	vO+I50CTDpfXdarLWNpQmhRkL/AoNXzfYjZ7fsmObWGQKnmGcLl5v0s51saJQWFbRuLBTRUoxd9
	1/wCGpE4pYF5zzFhPPVTZ3PZn2OEQX8iN63Da7Ix2KExwTGTR1MNbL1MvZEnSiC5LPu4KJAThsN
	v9oFdV91Xyp7xrI5SeyBOv5oIsGHcCX/h4fyoF0KTuoSDTYJgOzXIriYPTma26CTgSDqUwQ+9Uh
	CHZIetv6ba0X+PlDwEANMhYtCqw9POCj9TQHlzPjj3CQYR+iZHwbTxOq
X-Received: by 2002:a05:6830:34aa:b0:862:a53e:6f51 with SMTP id 46e09a7af769-86684022a51mr6341516a34.11.1798137826877;
        Thu, 24 Dec 2026 10:43:46 -0800 (PST)
Received: from [192.168.0.98] ([50.26.120.197])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1bfebcsm17808922a34.12.2026.12.24.10.43.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 10:43:45 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Date: Thu, 24 Dec 2026 12:43:36 -0600
Subject: [PATCH v2 4/4] wifi: mt76: mt7663s: re-enable the stat worker on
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
Message-Id: <20261224-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v2-4-1ee107d895d8@gmail.com>
References: <20261224-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v2-0-1ee107d895d8@gmail.com>
In-Reply-To: <20261224-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v2-0-1ee107d895d8@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798137815; l=1145;
 i=ryanbrue.dev@gmail.com; s=20260906; h=from:subject:message-id;
 bh=BpEdetYHG44WZT8XhI9hcCxuLxyiPUyK5QCglLTrCHA=;
 b=XDXpt/S0HkPfoYXVUJnUqRMr9Cs7dyMOILE+syYCGROOtpFyo+pnafS1jwZ+v0PVDr8d8M/Q+
 Qo4zwEp7ANhAOtytzBCp6zMwtKV9/7FlHNiqkQlBQcyh4ND74I2NrNN
X-Developer-Key: i=ryanbrue.dev@gmail.com; a=ed25519;
 pk=KsUvVaP//v/2q+ZBuacc7cLbsyEYn+AD71Sn28oZWKo=

mt7663s_suspend() parks the stat worker, but mt7663s_resume() never
unparks it. After a resume TX status data is no longer processed, and the
next suspend warns in kthread_park(). Unpark it, as mt7921s does.

Fixes: 92184eae1d5a ("wifi: mt76: mt7921s: fix workqueue problem causes STA association fail")
Reviewed-by: Lorenzo Bianconi <lorenzo@kernel.org>
Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt7615/sdio.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c b/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c
index e5708a66af76..6c60e7415045 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c
@@ -247,6 +247,7 @@ static int mt7663s_resume(struct device *dev)
 	mt76_worker_enable(&mdev->mt76.sdio.txrx_worker);
 	mt76_worker_enable(&mdev->mt76.sdio.status_worker);
 	mt76_worker_enable(&mdev->mt76.sdio.net_worker);
+	mt76_worker_enable(&mdev->mt76.sdio.stat_worker);
 
 	err = mt7615_mcu_set_drv_ctrl(mdev);
 	mdev->pm.suspended = false;

-- 
2.56.1

