Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797971231;
	b=LOXf42CXl5eYpyLJCS3eZkeuAmNdAJCtN/XbJtg3lByN7XG8JQVipuk6SMkVtjhfdnNE
	 gcFX8QpeZEKshliCcnj9HMu5AHrU6iEEj2rYkxVWKArjhngi0Lv9MG0YYeOdZ0/qtSvq8
	 w5hsl4ozZsArqUAYAp3hJlmkMBHX4t7U0HzJkIYrZr6fCVwWOBpFkuKda/vHe0jxfBBYY
	 JMgOSrLhCvxc1o8LGWTaYFdFdOVm/zz3svE9gvUe4XvuZSXRSFqLpIzJ5/LSwJTKgSFf6
	 LePZTO+XRSdbISxZrtEy96ffXGjshtgl4clFUywmXmBDHeaPfcP1iqIWn8rMuc7SMiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797971231;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=tZu1a5QOVredXsYCg+janngWZaCbUI4cuf5qS+VxiK4=;
	b=jR5cD/3deTuW1mDS2ptU983eD5JR33nYdEtrk0JZVSI2nFJJBn3ETSek/uOmFoZf+iyl
	 Oe/JFNMSvYxc+KjbrBoqF5/xggVyLFDcEBliWlYtfim1fdYSACJTc0J8fV3y3BM0V9sFE
	 YJa80dYJI9HGpbxYbAcEAaA5COVg1oz5LEK6P3SgVHwj6kjIApBJmGqAC9paOVAIXHKZj
	 kfyJOtrrfKU2G3s25rx/AGBODAUfZiYJi+vWv+YdNF09myBtIfxjb9h8TSNE6B1CUKfoJ
	 vqpfVWktVpkiGrfaeEzWpD+R7nnmGx/bTLuPBpU7o/J4sCEZ97E4RHMcrmH2HObY+fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NXr8T5iN;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A65C606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 20:27:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A65C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NXr8T5iN
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8f2384e6587so539689b3a.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:27:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797971230; x=1798576030; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tZu1a5QOVredXsYCg+janngWZaCbUI4cuf5qS+VxiK4=;
        b=NXr8T5iNnEYWmXMaYtDDSf/zMIK/VPR2oJF86K7hmr2TjBXSWHZK2/WJRvbHSaVpgy
         BLil/xb+be1BExt35l2dTSq4jEWfq5siC3KGg5/IeZL8OkK+1Q0Z8tiZ/gtzJpDduU20
         pdrPi4jU2rF60LJDyVKoLutJbN1G9FmM5dlZ82PJyxC269EEKebnAVy2tYHNe8IWa/Ni
         llL9Lzv4r2xIBXggZPj0kAg6J4sx2Wg+VkwA98SeJ1AY3/STkIWnYy8rlYaNHg4wKct1
         WYU2t0+eyUmc4OhxPu9GNtkqBHRqkx5EWQpJH0TcagXS0KKxVjxH7etbB01gT1Jr27WF
         QzpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797971230; x=1798576030;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tZu1a5QOVredXsYCg+janngWZaCbUI4cuf5qS+VxiK4=;
        b=LjSqEQ4qTOyn+EQ5own24Pc1eTOBuC1JL52Xo+qyOse5uwgLxXB/ndy0JsYMeeKj4x
         Zivn2X1mu1Ya8jhz9A82j0OZwRyHPzpYBqtx5BJWMlh6vCb3qycox01lIQbLW2mrwoe8
         j9iyMszkva3tYESI9ugJCe6eFX3HNus3HI0/A+NLiyCwub7KaxUSSlfUoBRrO2TXp8kC
         8p+Xz+MyDk/vrZKgUCWfTdfb2peZXTs27fEBXuAkXaWMU3mEnprEHFT4dFjd/5SPaUny
         SFzjBnJ5lWYgBf2JWaSQ0u6fNqhRWXJeb87IN0bgPnXz+AxRQbKReY9/UVZ6g9Q0naAx
         togQ==
X-Gm-Message-State: AB4q+uGUwMrXA4Mzcyxm9mrqNED2PKTD+6L20mhoV8LXrSN0XKSPfW+z
	dCvmpwJzu4pAjVLxxkv6IXJ8eeLwSSCQv6qcnh3Oz65piJ4iBwOXrCPo
X-Gm-Gg: AZFdTZfdtQEvWkUIiWFa02HQPlI7JSOYO5hYRMTH1zN/hNFZn/rioKWWIqT0cJvKHg2
	EsqbFe7iVGhUkpJZ0qeDYSycy6urTciF0aaE5dLELRp4/YhP6cWDMHiSID+vBx1tXObrJuCQPm2
	BbRBiCzNq5QzM6fccRcAoIBzqmL7uRhw50rX5G/To3VojnkADy5QXeKnPlnqXX0D+WrZFZoR+1E
	LtKHRrOgm8iJ/+UjF86spwiUjW2HXCROgcEa6gKT50WW4kyqkZ6OJSL/m80+ATzMOQGhAudhpkV
	KV40bgvAYtExC13mT6IVtz6hJxMJt/8bzOvl/a7OWTe8woEHl46yT0Tq9weqNka3rdd6cJVQZio
	NlENaZBKX23gaGWYxFw9vnXYkopWCl2JlSV19EFqH/nb6jjMaKefH7Ve/1w8qISndTOuols8ivK
	8ArQhxcDKT7gQ7H88HtlMSEKd2D6JFO+PUyvgrT72JeejLpIZXMaYcuhzsA9BtzA5G6/MPOOPeL
	5WSZwV1yCeQgeJtS3T0mBQpqQbfLMsJihBiYh1uFU4NqgYqbTPVhZPLNHl2X4736LINu/sU0D1J
	7cUf7q1acE5oAuoh2/L3hFvypoEADNRwXg19T4qF1PIGwfMbCreL
X-Received: by 2002:a05:6a00:4517:b0:8f2:272d:aa71 with SMTP id d2e1a72fcca58-8f274e08084mr2540503b3a.38.1797971230225;
        Tue, 22 Dec 2026 12:27:10 -0800 (PST)
Received: from operator.. ([45.118.105.89])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24629fbafsm9130769b3a.53.2026.12.22.12.27.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:27:09 -0800 (PST)
From: Ashutosh Yadav <yadavxashutosh@gmail.com>
To: Nishanth Menon <nm@ti.com>,
	Santosh Shilimkar <ssantosh@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] soc: ti: knav_dma: Replace strcpy with strscpy
Date: Wed, 23 Dec 2026 01:56:00 +0530
Message-ID: <20261222202601.87568-1-yadavxashutosh@gmail.com>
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

strcpy() is deprecated in the kernel.

Replace it with strscpy() to avoid potential buffer overflows.

Signed-off-by: Ashutosh Yadav <yadavxashutosh@gmail.com>
---
 drivers/soc/ti/knav_dma.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/soc/ti/knav_dma.c b/drivers/soc/ti/knav_dma.c
index 96df3982e47b..a731d588e626 100644
--- a/drivers/soc/ti/knav_dma.c
+++ b/drivers/soc/ti/knav_dma.c
@@ -663,7 +663,7 @@ static int dma_init(struct device_node *cloud, struct device_node *dma_node)
 	dma->max_rx_flow = max_rx_flow;
 	dma->max_tx_chan = min(max_tx_chan, max_tx_sched);
 	atomic_set(&dma->ref_count, 0);
-	strcpy(dma->name, node->name);
+	strscpy(dma->name, node->name);
 	spin_lock_init(&dma->lock);
 
 	for (i = 0; i < dma->max_tx_chan; i++) {
-- 
2.43.0

