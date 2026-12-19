Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797658205;
	b=SDfzmGsGWBekSBzpxPRPsEdH77LK0p6kHZO6VRw0uRcH31878AKzWLMZF1uuGAPj/FvL
	 vwDoqRWORtAWuGvsTxiSlbSUaWyyT0XLWu/P9PF2BIcfIS7V7QkuZ+ceQFVcnaSI7fbwo
	 3nBAR3m5DMEhhcAz9KKOtW0qIWlepr0C9dY7OaoHpPof5ts5xcI9qdvgKxMQ1GPQL020b
	 EHiBiHapoqw1q85u6ZYeNtVnpt8BjMDxXyOAnSXcxs5ao6+TE69fPfUCimHyTpDp06IVv
	 4B2wQBKbsDvg9YsEhLVPz+XlkAeSMXycM2+ktR1oTbvs5A1NLpaij0Os7kZmQ852rHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797658205;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=N2tIbTmIW2v0NMrdAMPDm/6zOU5zkzAO80tX0roKOJI=;
	b=rIqKry4iQkGCpULmSE4dvAvTgtG/n106uHdE5gPnJ7zkPeOcHNFRpwtCmsRa2DzlHtxJ
	 G9J2k0HINw1vikjlrxQ9LuPDdRqRxVBu1irn1aVJ5uG/bZew3j19k6N2bZuEsDaVszRYX
	 JfxXhICBP6gvv/MTzmiqUZ8sa3ysOliMK86FRxRPs330MlVShMYwQQPphbSIMzwTWvdYN
	 mrvZSyF/uHHVEXxtgFDkdeVDXX/412SGAvXycS+iGQhcZWBfwsiI0gVkYcBws1FnghDL6
	 Qk3onq/Vz5h/cjuMGOifuIvKZl29BeF+jy02j9n2I4wslyp+kHZpuOVKVDYoc1DUz3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="iG/DY+rQ";
	arc=none smtp.remote-ip=74.125.231.137
Received: from mail-oo2-f9.google.com (mail-oo2-f9.google.com [74.125.231.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACBA5606A332
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 05:30:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACBA5606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iG/DY+rQ
Received: by mail-oo2-f9.google.com with SMTP id 006d021491bc7-71bc47a6759so866657eaf.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 21:30:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797658204; x=1798263004; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=N2tIbTmIW2v0NMrdAMPDm/6zOU5zkzAO80tX0roKOJI=;
        b=iG/DY+rQYetGU+2V+sGKJpwiNzq9xKbIzn1RmjzOv2kaOIsXvkLgcW7t+JynDYGWO7
         D00RbrHGnDBcAUtXXy5r+Y386ifZoyL6rVH/Yp4OaraYD8JlSDgplZACH5DKA/W6w0J4
         QAAc3vjJnDkw374geZlD1WxJ7wFHElWjS7NlQXXXwf3CxMuN/P4XPCqKy6jgp8wf2kSa
         fIoV2TrlDZhyLSQTxbL6JQ3KJRt09R8B+T5losfnzckXlPLTseKhFfzZrzymKN3enl9E
         B5OoxTXEN7LwmBanSjQhi07vtkookvYjLrfK41nDLCGfWtdmLSTx52Hw1OcnaA7cW2z9
         uBog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797658204; x=1798263004;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=N2tIbTmIW2v0NMrdAMPDm/6zOU5zkzAO80tX0roKOJI=;
        b=wFEEarTLgP3rheoET+bKFtlDPLxL0wdJLtwShRjD0QW0GgfOfPs4l1OZYEG9vJLcSs
         8XIRKB2CWaXrDBb9lpVFrWrpoN7h1GmjrrPn33Fd+ChHVpgZP9WZhLoEETNp8f7N37tg
         MzpJTRNR8eNPzezMBAQ1x+HftbX8Hsg+WH7hJ+dEGcqATjkA7B8Hm6RZC6LR6o1HNxMd
         PYeXWWcy1o2tZPRnLWuGz51GdX/kFCGUPx0bt9pY5k/kLdTNlIYR+MBauD4CpdYmlDQn
         6W2+Erc8BQ7O9a7PfGFaHzZLazluXJSfdCm7F8tSSVb2GQ0zfDhUqJ1pUGBcxOlNbDL1
         W7uA==
X-Forwarded-Encrypted: i=1; AL+hErEKhqnDb5x8Uxs0MxwypPy2Phv74hBkoBl6aia+xBpLgMzFJwLlHnGW/Ii8BeBO2DnwUvRS6oR1vv1Jc9o=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4P84E82dzOMMc8yqzo3jXuGkx6NHCJtNcHGEXkudOq7V8tEFI
	rgxJ/swcwG32ykz9OO/BfiIizkyDVt+TJghKeFLJWqTfJt4zci+Ctx/i
X-Gm-Gg: AZFdTZccofqXsTtP85086vpk1C+VDPLzQyHQSzap+mxkUoIRbmYqzx/QvF5beUj9/td
	96eXx4mFA9386YKSGeKKTa59E9Z5RZHWaHjYaPPsMPkyuwSAzszmxjuOCQxlfJjSpFPUBjgYTyv
	uWYaS1bl5MkY+VYPk96mCgblC15kQtprFo0WN3hef0+CbDivIKvta8RvQ5zQP6FBVlj1cco+zw+
	GQMJA+Z9UZ/LFpIcSa71gZNxK4hdFNBxuzCsvyR7QOMGqUBvl85j9y6vCw5RNj8Od3w2BoeoJa5
	fo13fWblW7BNEHd9HQGiIVJRKjJQdRLIN0/hwqkdAY8HilNCwWuHYqYPXX+0SlRcDKma1qip09t
	Ygd56P9LzSegYGqaCqv9nLgASYBOgfyPowSRgAh21aJATDk/0v0hO9db5aFfefVmTVbQKs7UJ98
	CSO1RMlOqY76FCdkk1eZiZY4ZTXomUdnBUZR6v7lYA306UGpB3vGqprz/jdPFh+l4RpSlWL1G7l
	te45dOHbEx3n9ZRll4Kuqi9oArSFFp9bDyXNWmF+7bf/KQsogFyZoKBPvN30JxqXmOmha9J47XG
	FfOdgRK8xa2A2FSaQFPe7GsuE4V0GgXmlpM6tau4UViUxJ/dCD39EGs9ujy7zM9VGO0=
X-Received: by 2002:a05:6820:1f04:b0:72b:7013:306f with SMTP id 006d021491bc7-72ec665ede0mr401254eaf.38.1797658203520;
        Fri, 18 Dec 2026 21:30:03 -0800 (PST)
Received: from [192.168.18.164] ([2600:8804:5716:d800::3b6e])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e5827905fsm817844eaf.0.2026.12.18.21.30.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:30:02 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Subject: [PATCH 0/4] wifi: mt76: mt7663s: fix system suspend with WoWLAN
Date: Fri, 18 Dec 2026 23:29:56 -0600
Message-Id: <20261218-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v1-0-096e614051a9@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3NUQqDMAwA0KuUfBtYO7GuVxl+VJtpYLYlsWMg3
 n2wd4F3gpIwKQRzgtCHlUuGYGxnYNliXgk5QTDgbm6w1j5QZmmEutE7lYyt6iEUd84r7ocfUBM
 X1KaVcsI5unvyLvpx7KEzUIVe/P1vz+m6fl1/bgt9AAAA
X-Change-ID: 20261119-rbrue-sheldon-upstreaming-mt76-sdio-suspend-ba23d72a7884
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797658200; l=1468;
 i=ryanbrue.dev@gmail.com; s=20260906; h=from:subject:message-id;
 bh=k3UU+6UUovxQN9kpx/0i/Z/oQ3SJng7yx0VugPU27Yc=;
 b=oQC+jmlkOuxSPxl9BfhmszmOxZW38UG6VlYMoDTRdCZs8NxH2a5qX+gwn+1qfLvlceQPWZr+h
 ddhUMQo54xAD/BcpryvfMu677zwEvBGzErggOam+CicuiSyZdluCagZ
X-Developer-Key: i=ryanbrue.dev@gmail.com; a=ed25519;
 pk=KsUvVaP//v/2q+ZBuacc7cLbsyEYn+AD71Sn28oZWKo=

On the MT7663 SDIO Wi-Fi module of the Amazon Fire TV Stick (3rd
generation, MT8695), suspending with WoWLAN either crashes (patch 1) or
hangs on resume (patches 2 and 3). Patch 4 restarts a worker that stays
stopped after the first resume.

Patch 1 touches all SDIO drivers and patch 3 also mt7663u; only mt7663s
was tested.

Tested with 7.4-rc7: four WoWLAN suspends of 1 to 2.5 minutes, three of
them started under traffic, all woke up on a magic packet.

This series was developed with the help of an LLM.

Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
---
Ryan Brue (4):
      wifi: mt76: sdio: initialize the wait queue for all SDIO drivers
      wifi: mt76: mt7663s: park the TX worker across suspend
      wifi: mt76: mt7615: keep the rate and stats works off a suspended chip
      wifi: mt76: mt7663s: re-enable the stat worker on resume

 drivers/net/wireless/mediatek/mt76/mt7615/main.c    |  4 ++++
 drivers/net/wireless/mediatek/mt76/mt7615/sdio.c    | 16 ++++++++++++----
 .../net/wireless/mediatek/mt76/mt7615/usb_sdio.c    | 21 +++++++++++++++++----
 drivers/net/wireless/mediatek/mt76/mt7921/init.c    |  2 --
 drivers/net/wireless/mediatek/mt76/sdio.c           |  2 ++
 5 files changed, 35 insertions(+), 10 deletions(-)
---
base-commit: 5b05cc15b1f4ca4dd7f0da47e94cc44f897455a5
change-id: 20261119-rbrue-sheldon-upstreaming-mt76-sdio-suspend-ba23d72a7884

Best regards,
-- 
Ryan Brue <ryanbrue.dev@gmail.com>

