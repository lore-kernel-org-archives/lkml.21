Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916899;
	b=oNwpvTrZBWx6lPNuSZoLqFII9wRCY/fOXH+kEWbxuA/HCrL1ffvTtNsKNRPnwO3KTyQB
	 PlOROfC6gL0HayLumTv8S5wTO9KFibBkfvI1sMi9wdzBN5gcMPM7LRtPXwgIvM1hqEMEe
	 CsKH+9qHs+XXxuO7upVNNrQHacTdNQwUjVZZu3MNABKxQ84HqZ8/BJSqahaE40w+TkKe1
	 vTsD0bgfFug02G+1PIVqlmum1uxjZZPbNyw86gBTusA0O3LATuFQFZrM4PXATZuU/lUJy
	 B45UrlbR50TM5MG34xWsX2sBms3IqV7fjGf/GX6Ay8V6RaT9qjJN2VSIlL1/hTX2b4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916899;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XEkloJ/jCwht+p5WvMyHZq5Xs//Og4faq1QsYPZk/f8=;
	b=caoYJl3UzUe/m67NyknsrVVZjwCLr4hEg88Sp6aR2kQp0unEeGZ/zdZuoN3A530vB4xL
	 GyC8kG9zTRXtwaIUPi1Flsayutak4P75l7asundTxFt4yRUwEwk1IM650hchaq5ktG2DR
	 1E+MQk4EEAqgO3QhDgbXq3HN4t05N/q0eEpxWilfF8j3pSOjpBtZ1Uz+t+ArBrx5XvaDG
	 1oNj33Ps7ctRYyBffQF4QXdaKf08hA+P5JHm0jp8rm9APgmz3csskwfYazlXBKZ2qTw+1
	 vPly16Vn1hgPMWLJyMcfrtQDlL7U/mxwNqrb88KuqaZlKu6aDCb25ODDSIAb9Vl35+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KMV3+zJk;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB46D606A32C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 01:48:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB46D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KMV3+zJk
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-385d8a00598so15294253eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 17:48:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916898; x=1796521698; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XEkloJ/jCwht+p5WvMyHZq5Xs//Og4faq1QsYPZk/f8=;
        b=KMV3+zJkBGvpF535CGnFHvlZM23UJAzL1xSkS9VNmebcPqf+R5JcDFg9Xrrm2YTZwz
         F+XjNTWf8XDYErE9VYga/VuUhN7ANouAXURVpjMyf3lusU5AD5mzBYqgFY2nAmSKSWQ1
         ejq5RrnmRhLYR1g7p4vnbhojJZIveOH3oEsHRNhyNcZNmDywIGsGQx/t0VqgsH389YBH
         o3l5sqjXwckGbLs3pNmtt8YlTrr+714qQvQxMW/fvYvlHLWnszptlgzdmQZpoMR3FG4t
         CB/21jCRhJDXtlqbTRSkWv5DrxaKin1rD2JzTn/YN+Nt1dBZWpxhR4PfnDq9jUiMFyMu
         KhhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916898; x=1796521698;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XEkloJ/jCwht+p5WvMyHZq5Xs//Og4faq1QsYPZk/f8=;
        b=Jd80g5Yws/Fgu9GN+12TYp9+g9kEEWI/2Uci3chcPXOSWB1uuxlxlqUvFkto5yUQyg
         xe+80rbaZf8nSWTo45dzQ/HuX+2HVGXZQ4/hu2m/Ri0l6NlmJfILFJXySA3XCwYgivFN
         nekl6wjLdE7bJEcSA+ye+H3Qtlc81t0vgbuF0nMi+nGURx7T6VYbhfh3qb76BiqkK2n/
         ax+QmBFdz1Pmr4jJzXx70F/tJ9xp148iRxr1u+i1t1UPQ4U4EzQXLGiyHPm6Pa6rtKYX
         zcJ51sOPWB2AqTr8IFvJeFrbQr6IqK38C9cC27bbTIFJwzTj1vnk8Fz265EKr06JzBg5
         iYfA==
X-Forwarded-Encrypted: i=1; AL+hErFIc2skcwtr1KdMx5HTkXw9wXspxlWt211BMmZqoBA0oTUravNOkp3VMY5t35Km9NTcL57wZYK7pfAmHOE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+TLGtmgXtgQVLvzadDFeqLqR37gSM38HVjnEgIgKtWvhoY6XBW
	gTlaror4rYfYEURZ2BRqs+FWrLnCOMzbMxQyPhEvJidzoZmXChJnUxr7
X-Gm-Gg: AZFdTZe2Wgd/haJkRrA2GwTttWa1haZHecjlW0ZGGvnpDSwE5755/DRRfdpIxfRDO6G
	yXpLh390I3kM/TN7OLSDApI13ffEhdz3tBOunUK9XgAEtpqnASGiNz0KLhfw4G2aEBkiUa8q02k
	S/44fIYD5+XGdwe7CIyTiMTF+HYxN67CUwHo1SYq0nQuyfByKzISeW66L0rRij3X7yu8JTjRSc9
	JEKTCingYqptZ4rMebgraistR+7CJOfloTC+pmMJwUjq1tmZD0O7S92+2gel1JTZA1Fj3tOrBkV
	ih1Ococ8jW6ZnSnujEDGX59Zk0d+QtQH7WFFR6VWyOblFPArGndkMhfqaIMmKGVpIvm3AVy6AUY
	Y+xiIagCAbeMMyVOdA+3MMkTMdkr5zvVfxbP1INCSgr5yXgWUaGbSY6xF7hdTENiM+zn9ZR/+ri
	452DEQOTHSRQmRDuAmIfQVT0ErDjjuQ2Q3sIBl2CQfiVQz1sZh5IgF1n/qRBt4zSNTp/aWU0K9R
	QeuIDoD0Lf3fRHk38fQfCQlYJ8NvTp9haED8sUhLbBPYRThO51Mn+g0Bp+pyLVV3JfvSvYQyFJS
	rpOxWw4jzNXjrFS4SsV8RDABqPPW0CCQHQhV/4ecQA==
X-Received: by 2002:a05:7300:c01b:10b0:386:c3c2:a37b with SMTP id 5a478bee46e88-386c3c2a444mr17417248eec.4.1795916898006;
        Sat, 28 Nov 2026 17:48:18 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:17 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Akari Tsuyukusa <akkun11.open@gmail.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Miles Chen <miles.chen@mediatek.com>,
	linux-clk@vger.kernel.org (open list:MEDIATEK CLOCK DRIVERS),
	linux-mediatek@lists.infradead.org (moderated list:MEDIATEK CLOCK DRIVERS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS)
Subject: [PATCH linux-next 14/33] clk: mediatek: Fix MT8173 onecell IDs after common probe migration
Date: Sun, 29 Nov 2026 10:47:26 +0900
Message-ID: <20261129014745.3375923-15-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129014745.3375923-1-akkun11.open@gmail.com>
References: <20261129014745.3375923-1-akkun11.open@gmail.com>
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

Migrating the MT8173 infracfg clock driver to the common probe/remove
helpers stopped using CLK_*_NR for onecell data allocation, causing
a out-of-bounds registration due to an missing dummy slot for ID 0.

Add the missing dummy slot so all clock IDs stay within bounds.

Fixes: 8c9dacbf42f1 ("clk: mediatek: mt8173-infracfg: Switch to common probe/remove helpers")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mt8173-infracfg.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clk/mediatek/clk-mt8173-infracfg.c b/drivers/clk/mediatek/clk-mt8173-infracfg.c
index fdd994736e83..2feba32da252 100644
--- a/drivers/clk/mediatek/clk-mt8173-infracfg.c
+++ b/drivers/clk/mediatek/clk-mt8173-infracfg.c
@@ -47,6 +47,7 @@ static const struct mtk_fixed_factor infra_divs[] = {
 };
 
 static const struct mtk_gate infra_gates[] = {
+	GATE_DUMMY(CLK_DUMMY, "infra_dummy"),
 	GATE_ICG(CLK_INFRA_DBGCLK, "infra_dbgclk", "axi_sel", 0),
 	GATE_ICG(CLK_INFRA_SMI, "infra_smi", "mm_sel", 1),
 	GATE_ICG(CLK_INFRA_AUDIO, "infra_audio", "aud_intbus_sel", 5),
-- 
2.56.0

