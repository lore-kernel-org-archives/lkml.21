Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751650;
	b=L+zZ4kz4pU/j14Fa+PvnZHT9xhUTZYNF24UErSTWO4AhMIe7jcdmMcl42y6/FsTGdt5X
	 76EsHF04AJe2Dxz0woJgRBd2mch1isltcDZLesFbTLgjTrymw7MztYs/H+jVe1OEUyAK2
	 zHax3dCtYcE8dLJSlP8TYfozQI4eEzxKFx1Kv3kmnBThoTNBg4Y1srvJ92w3bDjt0lMTi
	 eVeBwDdNaoDekPiXaLvVaFQQlLzbQd6SQban6MpAjr88o7QUqyYNEJjdvJF9m0MaQPxhI
	 h0gnmI7umm7/N48N+G4IbuMBntlkZu6Lu4Lwu18O8MXPe1k/ITrGpLlZTOyJY3o5x4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751650;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=99CMwpHO0BVQYz25xLWvXp3oCNhdg15D7K2JOfLwzvc=;
	b=n71vz6kzLdb4mzzACztDXK+xnsxDzolQsqnfOD5z24kb/1NX8MdL8Yp8DAuifOB+QS6J
	 AZyGL259rT4e1W9rdlLKOkFnXHMXZm2/T4TgwznVKrjuv5zdpdziaUWs0LtB0DQFupOI3
	 uIrX2MefMzgopBfui2HgagKVoh3RODs0/GpyulAq6i1Bdkcd5XYxM2Kh9q/HmshZa/E8W
	 jEh+ODHMUWslFDovXhzoVTbm0mOms5//K04jLpc2GsuuqGRmvlRj2M0AgJhlFGzaFtUO+
	 x3nAh1YBrIa6QzaojuwQzXDTgIIgWt1F2hL3pwV2GTxc9beg6AbEBt+iQaNlu3DA8FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="dF/DxbPD";
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92A76606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 17:40:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92A76606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dF/DxbPD
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f041f88577so783185ad.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 09:40:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796751650; x=1797356450; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=99CMwpHO0BVQYz25xLWvXp3oCNhdg15D7K2JOfLwzvc=;
        b=dF/DxbPDLa61tjL6pse5I3N+R88xetAsy3gV+51C5ezVPWPQodGBiA/Wa50uEj4JR8
         eXCSUbMV5ydC1CxRIL1IDeiArhg6LhAJhY2tSpQ4wJTvEwY915H1WlukJbRsI9QP0Hnw
         7rVGTiwjG4lPrjv3hcbPO7dcjicaKU2xu6wYrT6Rj6/BIkdQ1ODEqh5Qd/oduua4RgLV
         NKR2PTKu9F0DKd6Pt4g7hh/q/pkZ5Tv4fKnFC9uqzeUQZoppARfCxegH626gey5Daw5b
         NL0V3YMhN81TGHpJF/CwRAAtiHZduEotrxs+7F+YfQ+QphLb8RBaiqT/fk0o6+J6v0MD
         JNcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751650; x=1797356450;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=99CMwpHO0BVQYz25xLWvXp3oCNhdg15D7K2JOfLwzvc=;
        b=tZCtknS4nhBdumSrLXB56EaaiffgXCqot7MnkGuapVnishdH/uQIxwiFhMexyvll9H
         QWbqg3swh84LsdoGUcKavgHHtsso+Sa6aB4sGY5Q5lTTT3u/zXyQBcTrNFwJgqN5Uteb
         GDKZsZ9xImPJGmwZLU7178TpXcPB1h9jvjm0JLT4tl9j/aNx24D94Q5kNCsBkAkmQI3N
         cCBXmNEYNCVlTBtYaajFjIC7ddats6SdIESYIdDY4EH4kiqwiucshps2/y5QY3iUDfk+
         KTlUln+/0MchJzTbwmhS2LJzEtGIf2WnshKMEShfD9IFDW+5tDONLZTJ+H06cqU8Ilwm
         sPIg==
X-Forwarded-Encrypted: i=1; AL+hErH64A/QX0ugrIpc2dlwEkGlFLtzx3i2h6jLJ/K0SetM+st1DQrQEnk8GAb3KjFat5Uar+50zg4p9ATy/FM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjzGYEUu7VXSyQ3yeiymHCCVgo4lkEq+wAd/g2+tIK4qGNd1qf
	dHoIhifMuvyAtYc8TR9JEw6qqC3gwnKP83zEld2frMyAUgGwnOiIm88=
X-Gm-Gg: AZFdTZf6fldZ05+iOq5geEG3qiA0x55HwcWTgYOmoo/CgxsMYl4UofXaztyUF1CcnDF
	HtrCZMFenLB9On/X35+bqNpXhyz/jXf/iMLyVWb3vlVRUDLqfNtBnKM+nftK9lw2q4jPbMUt+fe
	dV90WRg4E0ZqNAyT1seNQo2ei4dKT25HoyhyyFTGc8M7SdH9hHMK859xo4X/kZQK0uvkKyFGS4A
	K6Qq1+DJMYRHzmAW6ZK1ecG1WySsT/5RmYQEPpF9KmrCQGNAiRSn6Vr1h1FgIB16LrWJ5sgxdjD
	RPr0I6nG0EvDDPbE6sMh7Q5ccPvQIPGyU45oHAo6l15a2ef0wXotIhL8Mb9P0aBTgcC/1QFZms1
	wcnoijK66n6NdiXBjWB7QQf63Qn7C9tIAF4oyh9Pl1LFlBgIQdFY08JBTIKG4GbZS7omTPS7d+y
	XoqZe1lBu79EM43Q/Idnj2w9LkyMyVezjGA7RUaLYzwkJioRzulK5ZD99KLZF8o8qJCfQ1bIG62
	GLMKr16rUZckwO4oAVz3QkrVlJMlIaIehPLBbIqX9m61ehJI/LKwJT/uRIFjK8uzAVbcpRecT1K
	UzTdvNbexwOFTvMJ/wweui1vzSWVa3TvOwIMEPpbPojXtF02XUl7IMBKv+qDGoRrEXwn
X-Received: by 2002:a17:903:2391:b0:2db:3b35:1ac6 with SMTP id d9443c01a7336-2f1b9ec745amr152372835ad.5.1796751649755;
        Tue, 08 Dec 2026 09:40:49 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:b5bd:c7a6:ab1c:a204])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b79904d6sm70903155ad.76.2026.12.08.09.40.45
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 09:40:49 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Sean Wang <sean.wang@mediatek.com>,
	Vinod Koul <vkoul@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Frank Li <Frank.Li@kernel.org>,
	dmaengine@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] dmaengine: Fix channel unregistration in three DMA drivers
Date: Wed,  9 Dec 2026 01:40:44 +0800
Message-ID: <20261209.dma.179674684729.76181.9303558247913646915.0@gmail.com>
X-Mailer: git-send-email 2.50.1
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

The DMA core unregisters channel devices by walking the channel list.
These three drivers remove the list entries too early during teardown.
This series keeps the entries available until the core has finished.

The first patch reorders teardown for MediaTek UART APDMA. The second
moves TI EDMA slave-channel cleanup after DMA device unregistration.
The third preserves the MediaTek HSDMA channel list and withdraws the
OF DMA controller before unregistering the DMA device.

The affected driver objects were compile-tested on arm64 with GCC 14.2
and W=1 against next-20261130. Not runtime-tested.

Static refcount analysis identified the problems. An LLM assisted with
code review and patch drafting.

base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
