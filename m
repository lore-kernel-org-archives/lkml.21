Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916868;
	b=Ccl6SFW04uTVmSI/B8vgOLV3IE6VJKZ1+kJd2QLICUBkuYRiBmRQzNQ+lvQdny0h62cc
	 sUXc3sEdKiaVxfvOaVjU0sZLozU2HOk2LkvhiF07fSyUUn9Hy61BDbblSFsmBb1jbCaoo
	 GY8Yi0A3QcMyOMG2/cMYX74Cxlu18pxqNZNcQX+QMWVOTOTkzNzc+52ly/NQqYGYd4erC
	 3HchcDLFXG7s9atJhXEZ+mu8Q2KNzmTAMIbuneZA2JvzKDigzU/19l/XP+nF5s+5pTSOj
	 QmL9ngFJk6lhExYo89i494ujkyeGQV0hLijH5umvPllF7d6vf/fwrrqJE9OeYeMdRxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Gxmafbuu1HN6FghIzZbRblt9LhXtDkdNPE+G9oqqajs=;
	b=EiHtbubR9BmHdlM3HQ/06zmJkiArMFaxcimn+MMFXbKmBDqIwaZB3bnaYsYSB0aYRByL
	 TGU4REPeDitmBYv4wiAOyMCQoQ08tFmQvLTIoW3HA/hQSdcMhIdEOm7qBtZqJnlrK+H7n
	 ZLjg0KyabpcBAyEszokyVUVDPQDTKEQzxjmRUzU0XD7tluHW1TG2EhVzyGtHRhM4aoPua
	 hl7VEqKLaUp5v5N2bpEtndNMvFTBBJW/JCMMcg5lW/jcszuKBoSgR0fCQAW7Vi0sw8S2P
	 3OO/nViO4Wx0zGfOjkPxWec0WdRaMseOW4NK9xSQigzUsfU0CTt30rK/OYz6pXF3ncw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BVNh8+vd;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5704F606A680
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 01:47:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5704F606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BVNh8+vd
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-386bd881d39so852931eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 17:47:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916867; x=1796521667; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gxmafbuu1HN6FghIzZbRblt9LhXtDkdNPE+G9oqqajs=;
        b=BVNh8+vdrEA+F/q9Jo0mgmlm79+uIsTDom9RbULmEP8ZXD0aQihPkY3YwbtaiDoTnZ
         uOAI8CMNjGcYmzMQrIdGM2n5ZK0kZX7SkYIPW4QfRyL887TgSE38NjtGw5HqIPJUPZsc
         flfu4zDyAcOcO5MMRoB9nvpS0qJ0Tng6IedqrxNc1kdwFz8bZWKnjL68Wu2HP73wrcre
         HfEBxYkBJgTNVl+bXTPfxWnRZ7NWnpsXtoliQmDkyeWH/Cympwsq4JsqjHuTGKXxYNKN
         2tC9/0VZXbdViqydKNF6UZWpGaSURcvcozvaoFh5/nWwwxZauBw1wpx9Xe5lPrAnlmqi
         mbPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916867; x=1796521667;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gxmafbuu1HN6FghIzZbRblt9LhXtDkdNPE+G9oqqajs=;
        b=26c41m3g32pRK69F24GLSwQuKeE73ueWK/kHh/H7flXYPc7J135VhHe3WYOXC78P40
         LEM0nPUnp0vTcSWR81p33N78HxlBk9JHsOO2ArI7xBH3hf7xxE16/UABMecfmwAq0GwX
         HZfqWCSyzjbfeM6oZ3i9gIfmv5JYsjW+pnmfimf1PJMDCyRpUxPBsTbcKxOnDo1acsR3
         K3Z2bdktMs/V83/ZMPeEcyT6gyjlolWx0QeWvnTCiBau/7KJnBb9z4ed/ZIKiMJDu0Nq
         slKGCmqMqigAJaEO5xthbWr9wMvtoj+W2bvMByN6mMqqYWOFf0j/IDuS0YQM3Osxk0v0
         7JMA==
X-Forwarded-Encrypted: i=1; AL+hErFXhyIm5zYXxUBhgNxzwkbyVf1v8MwK8tzHFzNLGdy3GK5t7t7gg3Xz1YKeRU9OjIH1fL651nj9UxX7n+E=@vger.kernel.org
X-Gm-Message-State: APuU4Z+e1NTF3pUWQLBvpOvVwjyblYHbzhWYM+ZeuQ1cpLMJCylMOOOb
	8qoLgmHjVt2JV+TdMlakEP0Xbtcqh64yXkV71aBS83rv9hYfDTM9+K/c
X-Gm-Gg: AZFdTZeC10nHi+RLl9QeG75XUTIW2jkX5SQaEuDvqdNMWrOIZaTWn+6qY6K+EBUOUt0
	JHWhGVr3M1imylK4OZpbN/5b3NwkkDCnwppRGgRN4naj6+kTbXSt1G5CcNzU2DoYK6E00A0Mbrc
	+740dbE9lbQO5oV0Dkl6BeqTKp6MDO65etwUG0ynI8lmNb7tbkkOLacKf48so0F+8AoY+sPPk+g
	N3KCRUFPL7Py2wDTTKIG7r4dxK4ujDoiTw8RGeAC55FADRaI3GdXJpNysST4ewuUPUK+hD7Dej7
	YJXqaDdh54VuiiS/UiOfedwRSHFPXWuWsRLire3q2Cbdi7LVPDaNOTDL9srD3iqMQ1wt7V5qk++
	wP1sv6uSPZ6nUGtKh/N0yVivvuXKQGjH5dsoHaRATKEnWGiDzCtNVjB9cX7DU8LOjwV8NyxLQwY
	Pwk4XLtHJfMjdabz9GVy4GRpNZrGlLTvEBUvVuKQwpUe/xqvwrUKu5S1N6zLC//62dhDZC6k9jJ
	mTtBxJyq21P4LCmY2Pq6phr7YxQydtdPSWV+uMyfogN2/yikjAb7mizCLxMW52SFCDAW1kWS7A1
	liuv3VB0+9aZHAWmUF86l0HHiWJn9IFRxcEQgpRCfA==
X-Received: by 2002:a05:7301:418a:b0:381:3b6:6c3d with SMTP id 5a478bee46e88-38571417ca8mr44314073eec.35.1795916867464;
        Sat, 28 Nov 2026 17:47:47 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.47.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:47:47 -0800 (PST)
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
Subject: [PATCH linux-next 03/33] clk: mediatek: Drop unused shared_io flag
Date: Sun, 29 Nov 2026 10:47:15 +0900
Message-ID: <20261129014745.3375923-4-akkun11.open@gmail.com>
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

No MediaTek clock driver sets shared_io in struct mtk_clk_desc.
Moreover, the of_iomap() path enabled by this flag lacked a
corresponding iounmap() on driver removal, which would cause a
resource leak if it were ever used.

Just drop this flag and its handling.

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mtk.c | 17 +++++------------
 drivers/clk/mediatek/clk-mtk.h |  1 -
 2 files changed, 5 insertions(+), 13 deletions(-)

diff --git a/drivers/clk/mediatek/clk-mtk.c b/drivers/clk/mediatek/clk-mtk.c
index 5d8bcd09c9b5..ab1adcb0085f 100644
--- a/drivers/clk/mediatek/clk-mtk.c
+++ b/drivers/clk/mediatek/clk-mtk.c
@@ -11,7 +11,6 @@
 #include <linux/mfd/syscon.h>
 #include <linux/module.h>
 #include <linux/of.h>
-#include <linux/of_address.h>
 #include <linux/of_platform.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
@@ -497,27 +496,24 @@ static int __mtk_clk_simple_probe(struct platform_device *pdev,
 
 	/* Composite and divider clocks needs us to pass iomem pointer */
 	if (mcd->composite_clks || mcd->divider_clks) {
-		if (!mcd->shared_io)
-			base = devm_platform_ioremap_resource(pdev, 0);
-		else
-			base = of_iomap(node, 0);
+		base = devm_platform_ioremap_resource(pdev, 0);
 
-		if (IS_ERR_OR_NULL(base))
-			return IS_ERR(base) ? PTR_ERR(base) : -ENOMEM;
+		if (IS_ERR(base))
+			return PTR_ERR(base);
 	}
 
 
 	if (mcd->need_runtime_pm) {
 		r = devm_pm_runtime_enable(&pdev->dev);
 		if (r)
-			goto unmap_io;
+			return r;
 		/*
 		 * Do a pm_runtime_resume_and_get() to workaround a possible
 		 * deadlock between clk_register() and the genpd framework.
 		 */
 		r = pm_runtime_resume_and_get(&pdev->dev);
 		if (r)
-			goto unmap_io;
+			return r;
 	}
 
 	/* Calculate how many clk_hw_onecell_data entries to allocate */
@@ -667,9 +663,6 @@ static int __mtk_clk_simple_probe(struct platform_device *pdev,
 free_base:
 	if (mcd->need_runtime_pm)
 		pm_runtime_put(&pdev->dev);
-unmap_io:
-	if (mcd->shared_io && base)
-		iounmap(base);
 	return r;
 }
 
diff --git a/drivers/clk/mediatek/clk-mtk.h b/drivers/clk/mediatek/clk-mtk.h
index 11939e3e0b38..1628f073eb29 100644
--- a/drivers/clk/mediatek/clk-mtk.h
+++ b/drivers/clk/mediatek/clk-mtk.h
@@ -259,7 +259,6 @@ struct mtk_clk_desc {
 	size_t num_plls;
 	const struct mtk_clk_rst_desc *rst_desc;
 	spinlock_t *clk_lock;
-	bool shared_io;
 
 	int (*clk_notifier_func)(struct device *dev, struct clk *clk);
 	unsigned int mfg_clk_idx;
-- 
2.56.0

