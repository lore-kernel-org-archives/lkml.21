Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860680;
	b=w4ehdHSrgQiQ83OmKETOyYSXPphQ57nx/IUnqtrgjev4ihCm06ULE9gNjq2KPtyeccdC
	 kGcDv1oHbzFbnzIAWShQHa/tzZ3B81zt01oHDAjNEBLC53wDz6RnKSSY/5ndPDa51dJXw
	 FyS+brX4Nw95EQYcTwghwq9IBWBzT9d9q5jJjgUiNjbhEGSoEVce66SLCRJXuxAMOg63K
	 +RMkORgkmkAEFasxtzooPubRfcuhBcy7av8xdacecAJsygCazugoWvVUtVbROK6qDlqUF
	 B4hqzWplbWDT2DSu+3jDeTZlBjbW4BHZAJZipm9Lgkl9P30qhV0YN6GDFlj/TqGXTNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860680;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pu2WU9eLo//wkjBYvWgK7pbBBm7aSwcBhCC1BcHxMPE=;
	b=IhGyLNLTKdy+DlxX0+hLVRM6c3/Db99X1SO5xMOpRkQRNsCkXQ/LP25mXvM6rZGb1hcU
	 S8+V2l9PhqW6IWXSAji1OgEXXKvim2jbXe1o7booxo803zfeOGp63XKq5xSq2NdM2cGB4
	 nOq30HEvxqk/LqrfNeDpVRq5GOqXeHBzJmjDauet/12Dt4tW7YrryP2hpS4MMo2IGDwvh
	 iND4MMPPSROUWd7+H5TbvN4n8DHIs5KBwP2PoCKvE6elFQf8m0WeNPVL4oK62faVs9+jU
	 5H3tgxo03R2OReBmJdOdeZyG5LU91/ZaIVNLGIpXoggveea4EFgJjqGjAXKcwry++jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RyxDmhB2;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88355606A6A2
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:44:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88355606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RyxDmhB2
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38ab585c86aso1399473eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:44:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860679; x=1798465479; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pu2WU9eLo//wkjBYvWgK7pbBBm7aSwcBhCC1BcHxMPE=;
        b=RyxDmhB2LWLjaBlwoqchKxIVtFFk0IfyHXHZAbmwIhP4L9doDWwCNFyWfGJ/2N2Hnq
         elk1dtZHIwaFRumvRXatJFhNYVeVYwb4VCgqqoAQkL1T6MkY1wV8o1QaBIcd/9Zge7VS
         TXkrqjTG9TpHf1NRvbC7tYej/AIjD4EBRqAJrizw03o1/wN245Ky0Q8xCZ74ZKqkXCcJ
         BjPz2KgjkomegH7TWPkhfEQCP5kdWRWgWNS26h/1s+uAWSnmP7AIixa2zFf79xwmXnrX
         MmXLW/tIF9JJw731RQvOLJwmdI0v1WFAJVQq1b/784TtaMMkQrwzzIplR7J+t3A6hs/q
         Jp4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860679; x=1798465479;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pu2WU9eLo//wkjBYvWgK7pbBBm7aSwcBhCC1BcHxMPE=;
        b=TWlxkAss8WjvG2VVyGS41EUPhYWa4KWKDSsSXsgbsypm4/bP02rmhm3ONIGi/0yCIp
         /vkOZI35QnZKRRJmiTWsFCeifuen6CxWvpYlO3YFYsu8yG7aw/PF958uf4LXcgXvDyej
         y9QqAN/zurATNWku8v9XFwPrPBPiPQ9H1xGb3iFf2VR1f7ScTOWJjsHdGcTBlITvEzQQ
         dqtTC8ws6PG9iw8To81i0w7QKJMnBZAULeH/zCIF9nRzWCVREazhvTZ2bhKKgOnc/RhJ
         2YMayKRQwrPiN0KtnvjHj0qa7nwasBRxu9TYB5YW0ul8b+zOg73Asi0JuAcka49kUDyu
         4hqQ==
X-Forwarded-Encrypted: i=1; AL+hErECPf5fnJubO+YHA71DMq4y8h0Xp3LcZrkndPoOwOBtic4Q6/4ZdnfQhq6+jdon3Yd1S98zzPbTjTYicPo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSB2zS+WTOY+8NNABiM74t947/QJ3rIhYuURvJaQgJbGEJRXK+
	NzUmbNo+qE5XPZpql7iQfdFPneZTro3PeDKVKpKTsQehMtey6R6rFDkr
X-Gm-Gg: AZFdTZfDTTlasIayhYtebsb6Ot4Ll+n3zNWMXUv5qCZd8kpmFSm3ryKEx5f0SE6z0ln
	e0S9Kaw72dCN+iYptWI7RnPe3MCt2N4ktyVDW0s0rieAUCXcBF6r0MgTYbi7r6PGvzipKvIPtBl
	Lr7JcjXciqZbH3AW+wyjrR2FXPS9bEbuk4scOcywh6NedkDCgWr2T5MlruI0qmPQWJsBHtMJ4uu
	Gza4rIPyzQOHhbNfXWflchA9dQ9KVTlF6Frnz/3QWDWeY47TUrIiwHPFDMRIeVS5hWva7De8zPm
	Mny4/Tk6+u0KfKQ2KPOIRjHZbWe4O24FBdiiTRB6XEqWmpVQ6UFTx7c1j14oMsL50Hx0YEg9RQa
	4TWZ7ekf/DurndVuI9qhPkBeSXXSvsCFdHgjAKbCpUOdHR+i1ojRUAsW8UhfKikkbIh8+7CU8tK
	AoZRFhk7DTA5e1GTGs3vr9oW7oircEzglqp9dOjsANe9snLmUDNC9s2xJ/IOieRzTsXRrLx/hOW
	UChmTpMSCyPeLIU44zLVnoPonRGcofptXeAKaUXxZE9qph+gB39WPznzT1TPRf5k6u9CijE5JW1
	NVOUHy2jK6GJPhI9vn1U2YExurF+QXXzI1M/yBPgaDf6EwSAai8gy63l8iO1q1U=
X-Received: by 2002:a05:7300:7244:b0:386:c960:278 with SMTP id 5a478bee46e88-38a9a3621b1mr10683542eec.17.1797860678621;
        Mon, 21 Dec 2026 05:44:38 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm25041143eec.1.2026.12.21.05.44.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:44:38 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Ryan Brue <ryanbrue.dev@gmail.com>,
	Akari Tsuyukusa <akkun11.open@gmail.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Daniel Golle <daniel@makrotopia.org>,
	Jianhui Zhao <zhaojh329@gmail.com>,
	Ryder Lee <ryder.lee@kernel.org>,
	Sam Shih <sam.shih@mediatek.com>,
	Miles Chen <miles.chen@mediatek.com>,
	linux-clk@vger.kernel.org (open list:MEDIATEK CLOCK DRIVERS),
	linux-mediatek@lists.infradead.org (moderated list:MEDIATEK CLOCK DRIVERS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS)
Subject: [PATCH v2 04/18] clk: mediatek: Document populate_children limitation with pdev probe
Date: Mon, 21 Dec 2026 22:43:48 +0900
Message-ID: <20261221134402.3672780-5-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221134402.3672780-1-akkun11.open@gmail.com>
References: <20261221134402.3672780-1-akkun11.open@gmail.com>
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

Commit afcec47eb847 ("clk: mediatek: Add child-device population to
probe/remove helpers") added child-device population support.
However __mtk_clk_simple_probe() passes pdev->dev.of_node rather than
node to of_platform_populate(). When probed via mtk_clk_pdev_probe(),
pdev->dev.of_node is NULL, causing of_platform_populate() to populate
the entire root devicetree.

Passing node to of_platform_populate() is not enough due to the
argument type mismatch with of_platform_depopulate(), and addressing
this cleanly belongs in a new tree-wide OF helper rather than adding
boilerplate.
Since no pdev-probed MediaTek clock drivers use populate_children
anyway, simply document that it is for OF probe only.

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mtk.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/clk/mediatek/clk-mtk.h b/drivers/clk/mediatek/clk-mtk.h
index 1628f073eb29..8b3d01bbf8e7 100644
--- a/drivers/clk/mediatek/clk-mtk.h
+++ b/drivers/clk/mediatek/clk-mtk.h
@@ -264,6 +264,8 @@ struct mtk_clk_desc {
 	unsigned int mfg_clk_idx;
 
 	bool need_runtime_pm;
+
+	/* OF probe only, do not use this from pdev probe */
 	bool populate_children;
 };
 
-- 
2.56.1

