Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214661;
	b=uryuZ6Q5fx0a6TcI7ae06CG0aPrfqG+QkX/Cwpejb2D3wHsHw/ru51AOGju3L7lNM/MQ
	 B2zIBLauSiRyvLoyr73APLtSex/jy3K1GqKMwv+5HPScY8rxfDk/EuPImzph3enEJ7P4A
	 kMBIgRWBfe3OniPvYcUZp5M6Mfhv2a9wwFZk+ck5Mk4VxpiAQUEHIOpVf5eGFeQThBW04
	 xr+BkZPbgLk0uQAtQuF4EDuK73eSOq4wQ3zMDmzhi604RSV9JakvDNLH0Ozbq1T3eKBQ+
	 /rUxAkwpJmFYj6axQk1RZOEwfk5nkO/6Uqv5/1y1qvetImX6xw5VHlji09J8cMBPipw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=TtUkuWeF7SKW2aXTftl3fo5bJ6DzRPLRJtMyrbnbizI=;
	b=yVnBFB7qicGGR0tqq52Sx5ETXl3G0OssqVMXxuwspsvnfCk+twTk4W8xOvESa2LdZQ8t
	 6MXfcxxh44TjKiDinIu/0ClOcETDuz8uryjtqB/6ik02dLs3KZ8n54p093iM6MK61lo2z
	 h1T4LpEsjigmrjJKXjUopuatFnedKD9xrtZwFDrKCQ7aWuPKM5CYXZRA39Yp6HW+p0b1q
	 8iHu/A73psRGVAF845FtfgyhJRzXEr/eWoMDd9IX3GUAb7VhzP1tq2QNSEkn7PGLRlk6A
	 pHBaUbI9bTSngXPPwUkRTF43KQsqwkvgPpksPLNOucornlE9zBrdsT4R6DY3xWmzC2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zQmp75wc;
	arc=none smtp.remote-ip=209.85.160.50
Received: from mail-oa1-f50.google.com (mail-oa1-f50.google.com [209.85.160.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16897606A6AF
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:17:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16897606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zQmp75wc
Received: by mail-oa1-f50.google.com with SMTP id 586e51a60fabf-4ada9579947so1716190fac.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 18:17:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214660; x=1797819460; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TtUkuWeF7SKW2aXTftl3fo5bJ6DzRPLRJtMyrbnbizI=;
        b=zQmp75wcrz7p4rDDFc4xBERBxlUWqjOc//lnd86RVdhsYmbpMlqNQjsDthiTeMe1VC
         xdW6AtD71QIffCrADMcP+K9gPU+j7VGGuz+/fDGj1i+ThNWPY4XN+ejxxkMUqtJEPG7I
         d1tE8Zx5OKF8CCQFZPbaj5hydgE7ma3zLmoRIoJSsS/uoY12xsdpSFZ4CR8wEylSBzVT
         KTNPuSQ4a7cti0HCnfCk9UAQmdO3xuSHXvOm+tQbYCJ0TRZL04wMEX/msEj6aij8tV93
         4bTF5+cPYBfsqq9Ii5OHJbaMGcqvY/Ktwj5S2/PZ1CN5lM+YWZsAXkkJNHh7H4vNNX7I
         lntg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214660; x=1797819460;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TtUkuWeF7SKW2aXTftl3fo5bJ6DzRPLRJtMyrbnbizI=;
        b=SllI3bC+9iUZtCT7tAqo8k1m29oI6PYw+1hneY86L965MeE670uznNBLapD9p/qYmy
         IZN8P8MKZbc/GUqpNWmAIBUrieU9RW9lNWaJAP/iY4hIYKgnJVEKLfy9H30j6y3tnQi9
         Ba4f4l38aXdo7KdBTDuC6goyjWsLH0Zg5UbCBCDmfqRHmlA7pgsE8TkYpXRSzUZfE0Lz
         5374J41wLrPGe0mPRnUOXuXUVtDaG0N50FLvRmOcpQN0J3kb5ESJroXqCioCoPnYZx1U
         nEapZRaeOdfVGHNdTT2wY1cUfWxu395L1k2jd28sGCf5gLuUKfDcnJSZcxuG+LfXchPQ
         Xf7w==
X-Forwarded-Encrypted: i=1; AL+hErEQhFGR4Ls7bTFiLkDtEO5dFQ6l8ZwjOHm/+wmM0B8cav0ExIEQfgB4chvnndfnPRAPBqUBI+nYVfmJTAI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFhmpanTtbeKkLcmK3gcboqPgD9OdJlag4TPKWoDUUw5uKgMHgA
	8Dm3BWY/FHWD0WULIHpsAZOgZGtYGHBazOL3j/NCqr7YmpSEy30SpyWx
X-Gm-Gg: AZFdTZeSYTU8Ti7lHohGqcYPd7CQ8xlXBqM0b6vn8vKLw7NFMPd/5RK1JprLbHcxO/A
	AsHdUmr/Vc1wkX9uPdjQlgKJXD1HFyOfcR3HX+WNZYhMkdUVFoOKxc3+uUxuShCCG/4TVO188dC
	Xs0r0D/IjflDhW3rpffbsyOuXZdd21lRmzEE1Lu1omsklo9AUcTQ7xDNfxKgiK6uFPoYi8K9lvs
	g1BC2P+GTiaR1U12AwkpqY2aGdBoG7io/utsjYwS8R2lHXyKl7CK3iSucwAWli5TEL4W9Aa8NZp
	clA6pn3+7xkQxUfMj1GBA2Nnx7zdipbofw9SXNv7jS8p4Ya/qB778pUA+q3B6QjjpXZ6Z5CoaBl
	SqYrDvS2iTud7Sa2uW5dOQllPTtGPJsVW6yqvmDziU80So/+Gznzust7cIqeZkZDOc95//qULCA
	WsVYKUJzvmdVd+9GcEX/6b6eE/v/PKqKO5VVkZfUHrn7u8jNV5MFwK/oTQOj9bAXiZD0ykIgY3J
	i98chEcbkvHQr50hHAdM+YJCCHQXGNoxXegH5TaqeRyyeyALbETqImMLS1HDKgoIH1BT0tPFTfE
	BmncoAJca4ps2vASnZNvTxw0IaX+5QaWRqYJ4l5/4pf4xNgua21WVMnvoG4IAHyA9ErXc4+x7A+
	im3j+v348C/ODpizaOQKtGqZdVEiuXlu4aJutZQ+sLu+9qvfbaxyylyqctqsRraAo1tpY+sku5T
	XfIaQiIolWx9b+eKCaXbD8LZDeZWRFuAuqNpqr5sHvlEjFYHSTIqKRkfx/mfM5hNmH1147yDyWQ
	KA=
X-Received: by 2002:a05:6870:2f14:b0:49e:45d7:f3c with SMTP id 586e51a60fabf-4fef44cd8f7mr4700537fac.28.1797214660040;
        Sun, 13 Dec 2026 18:17:40 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5acca8c2sm3954068fac.9.2026.12.13.18.17.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:17:39 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 13 Dec 2026 19:17:09 -0700
Subject: [PATCH v3 10/19] clk: mediatek: Restore the bypassed mux parent
 only for its clock change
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
Message-Id: <20261213-submit-clk-parent-abort-v1-v3-10-c1028917ac0d@gmail.com>
References: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
In-Reply-To: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 Chen-Yu Tsai <wenst@chromium.org>, Miles Chen <miles.chen@mediatek.com>, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
X-Mailer: b4 0.17-dev

If a peer vetoes a clock change before the mux notifier runs, the
abort handler can select parent zero or a parent saved for an earlier
change. A nested change can also overwrite the saved parent while the
mux is on its temporary bypass clock.

Reserve the saved parent for the change that selected bypass, after
checking that the current parent can be restored. Ignore completions
that do not own that reservation. Report a failed restore without
stopping the remaining completion callbacks.

Fixes: b66add7a74e8 ("clk: mediatek: mux: add clk notifier functions")
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Matthias Brugger <matthias.bgg@gmail.com>
Cc: Chen-Yu Tsai <wenst@chromium.org>
Cc: Miles Chen <miles.chen@mediatek.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-mediatek@lists.infradead.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/clk/mediatek/clk-mux.c | 23 +++++++++++++++++------
 drivers/clk/mediatek/clk-mux.h |  2 ++
 2 files changed, 19 insertions(+), 6 deletions(-)

diff --git a/drivers/clk/mediatek/clk-mux.c b/drivers/clk/mediatek/clk-mux.c
index 5f4b07e7c757..a1a49a835213 100644
--- a/drivers/clk/mediatek/clk-mux.c
+++ b/drivers/clk/mediatek/clk-mux.c
@@ -414,20 +414,31 @@ static int mtk_clk_mux_notifier_cb(struct notifier_block *nb,
 	struct clk_notifier_data *data = _data;
 	struct clk_hw *hw = __clk_get_hw(data->clk);
 	struct mtk_mux_nb *mux_nb = to_mtk_mux_nb(nb);
-	int ret = 0;
+	u8 index;
+	int ret;
 
 	switch (event) {
 	case PRE_RATE_CHANGE:
-		mux_nb->original_index = mux_nb->ops->get_parent(hw);
+		index = mux_nb->ops->get_parent(hw);
+		if (index >= clk_hw_get_num_parents(hw) ||
+		    !clk_notifier_prepare(&mux_nb->guard, data))
+			return NOTIFY_BAD;
+		mux_nb->original_index = index;
 		ret = mux_nb->ops->set_parent(hw, mux_nb->bypass_index);
-		break;
+		return notifier_from_errno(ret);
 	case POST_RATE_CHANGE:
 	case ABORT_RATE_CHANGE:
+		if (!clk_notifier_complete(&mux_nb->guard, data))
+			return NOTIFY_DONE;
+
 		ret = mux_nb->ops->set_parent(hw, mux_nb->original_index);
-		break;
+		if (ret)
+			pr_err_ratelimited("%s: failed to restore clock parent: %d\n",
+					   clk_hw_get_name(hw), ret);
+		return NOTIFY_OK;
+	default:
+		return NOTIFY_DONE;
 	}
-
-	return notifier_from_errno(ret);
 }
 
 int devm_mtk_clk_mux_notifier_register(struct device *dev, struct clk *clk,
diff --git a/drivers/clk/mediatek/clk-mux.h b/drivers/clk/mediatek/clk-mux.h
index 1a9baf306b4a..e50f0c2e7c8d 100644
--- a/drivers/clk/mediatek/clk-mux.h
+++ b/drivers/clk/mediatek/clk-mux.h
@@ -7,6 +7,7 @@
 #ifndef __DRV_CLK_MTK_MUX_H
 #define __DRV_CLK_MTK_MUX_H
 
+#include <linux/clk.h>
 #include <linux/notifier.h>
 #include <linux/spinlock.h>
 #include <linux/types.h>
@@ -221,6 +222,7 @@ void mtk_clk_unregister_muxes(const struct mtk_mux *muxes, int num,
 
 struct mtk_mux_nb {
 	struct notifier_block	nb;
+	struct clk_notifier_guard guard;
 	const struct clk_ops	*ops;
 
 	u8	bypass_index;	/* Which parent to temporarily use */

-- 
2.53.0

