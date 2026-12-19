Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720119;
	b=P11gQE2C2QThx1boZGslz2ltPJq/K6co/XnG+qpL6g7SGuGr4qNdRST7kh9Q4TmBZjJ3
	 Pzz/q7Wu2+tW4GvXqA7u0wD8Aj6yFrvxKAZxq2059780+T6Ilp+yCmp8CdD9QufztiY+3
	 oz0LyswIflXbEFFgG/c5VtAcdjGyQD86h/FBemsvmDmyKPSEruJv4QS3/CtLWWZuaJ/Xv
	 j7TEXGMPLB+JvY406r20lhismU7KasjmmJFmF9LqX8mLVgDsmJr2EQ4xIuacZkW8kVLR7
	 LKxJaqN0XbTRDVvGsnlE4vq1Z+AqTU4VIfV/wIp9F4kcpz1CMSIc/aqdc996u+OQYcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=6CXxydvQF3tSm+3SZdZlBwjlr68nTMxq2h/jhRw40gU=;
	b=ULkHEilSBatwGRryoHPWCIFsAByOwt54nE1yCmb+9a9FC05Nrxm2+zrPHHRWG6NLzVmo
	 S3l+480GZSnvmyG9NJ+mDLqwNpmO0qFUIlBFnmn/9U/kXJdmlm/4L1iog9zDrb0sLu7FH
	 rmtWKaN6mjsQ6PZ11a3rYZFhpOwxpo3HITzuKwVASjcqusFPYoTNd/3WyXLRZO0/cx6zI
	 V/zk1fgw80x+L15mXucCP+cPnYOVoGPzBOrbEiSRfJBAcEcIVRytLda1COtSYAPiGu3YK
	 en3sz4W2UbGHCQZWTEAeiXs5LQ4HDbbTwTIYCsJiqK+mvuILZUIZcuO6eqfEinZVlfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CWM8iAxL;
	arc=none smtp.remote-ip=209.85.160.53
Received: from mail-oa1-f53.google.com (mail-oa1-f53.google.com [209.85.160.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50B11606A6A4
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 22:41:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50B11606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CWM8iAxL
Received: by mail-oa1-f53.google.com with SMTP id 586e51a60fabf-48e2d5a69c4so1884528fac.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 14:41:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797720118; x=1798324918; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6CXxydvQF3tSm+3SZdZlBwjlr68nTMxq2h/jhRw40gU=;
        b=CWM8iAxLREX8ZpjbwOGmuMqbRlT89SiA77HGXKTP4pbZv2HkR9y2Rt4E3BHJ1b1TKd
         HfD5YOvCdQHA5cj1He8+7YxO7XmcXbo3K2mcv5MGlbrroAENfkJgbsusB1TUZUgJddb8
         VZfJbOrXueAe8BzeBXfh3y0Mt6dx7TN333+Y7HNA9oRx5LWfY24iVld/wAYvyvL2Hu0e
         737fEA37XyOZnb5xXcQh7x2m7SmKyryFDsGjgU3D8LmPWb4YQLiMAyKOOhYinW+JsWEm
         5+mnVRID3PgjOHH4oGkgzvF7GOG+PXi0GaT6wRl6eG3wLULlAlh2LBU4eeACnVMdmu+a
         1eWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720118; x=1798324918;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6CXxydvQF3tSm+3SZdZlBwjlr68nTMxq2h/jhRw40gU=;
        b=is8zSw1dhxHdKqrg/k0PJWqYa9zMWvgipU+OBbAhnD7FbOVgSUHbqRnLe2cUFKwbQn
         +VlE8DgVbSlrU+z3SOW8uyUAiFqxc9NyZlVrpScfhOfxH5n3NS3H0OUlWIjoK6FN1x1e
         qGkJKgUviUOprW6d7bSmIb44GGNw8cgbBQNgvQYsTNO561yfwaKh2A+e2Qiw4HS6QzXb
         +wv4BX5gzO/gEMcIUgocAKWdsDQZhVQNbruFEmDnqNrYMeIhrDGMPQ7JsLCyTbdnpmL4
         f1EXS2elMT6AxAPHCt1LNVmgs42+a6DGYfiBOE9SRxZMuCW27iNX3eLJKDuGdsAwd097
         lfIQ==
X-Forwarded-Encrypted: i=1; AL+hErGvyNjnXNyNoAGzYoKfMre6Rf8QLRd+23J+e3Axfj0nBMBpm5/3uKEi5p+uk6z9d41NH7tB+fw1UU3xGUc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJoPqpj/jPEhQsWjhNuXrUA8l5Tjw2MDdhsvh/ou+L1XvZq965
	xFKSHNxz+xJ0w1Mf6QKP3fPzfaHipIbcu+MoAM1xhMtSnFGja/NZLRl+hcjS+9MxKwQ=
X-Gm-Gg: AZFdTZf1y1DJhgcx2LEBnoiE3RV9/O1dEE5TkEBPBwPrchBa5j43A5sDhytdvhUvLqd
	/VNutlx+jFx26PLkl9RLBe8fUxEBCh+mYqpjVWlIPzhVrOtQeMhc6bqVkjDkJsuzvpQMoMp13x8
	HRStCY6Nzsxi5UFyOrTgO+4YgVsw/iGsWpmvq+3O6nYg29mHRV4xjjuZnATaQVDd50DmNptF+mR
	AcOXZVWIKcQLRmZD2Ueyyvsiw2Uy6mOTwfc9lAVilkudU3ELiR2XP8PdoiBjr4S3rMkCMbQSLAL
	qzj/HWgdzUIakhf8fRuszzxoUVC9dxwCYqnEArUUFJb4G4Nr0fOupx7gieCFVyO5TSyaI0LWOA1
	DksBzNJvTUE1W7fH5PklHWxD3DCWj97+Quo2bufPOBSS4hs/63cD8REDcFU22T6JQRlmKVLlQ3P
	YmiEeLTlFZoduSHF4vaPxQ38KwMYJh0mviXXljrfhRT9l2BUOld3e9YdkChKI+Dy69+fkv08HbU
	cNuIiyHEb0pXqHnp8qmedX4FqzzAPP3+R7CDu1TTxq0Tm0wGX3pDaNOvZIaNK04NMKIvSetWkbe
	5ivr2xnmLzgywa6nG6/wxfqYpWjQ4G2gw454xhtI6UI7fBx6KmmEjFP1bg0G694RSRqiNiWIdDG
	LVJQVDN1kbEZtBSLcIxWCVRCf6gRBFwXkF0n+50Yi/fMEoczV8jHb772pEyUsWpg5snx0ZwmVu5
	cIN06e/qI9LotxwVtLLyaqcUkkaxBjcyR0HIbs8YOk6eExQHtXPOB6gtJq27Bhop6tlx+xTVgvX
	NIM
X-Received: by 2002:a05:6870:208:b0:48f:e0f6:bd5c with SMTP id 586e51a60fabf-5121ba74cdemr2309596fac.45.1797720118239;
        Sat, 19 Dec 2026 14:41:58 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512792fa4dfsm2298937fac.2.2026.12.19.14.41.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:41:57 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 15:41:41 -0700
Subject: [PATCH v5 10/25] clk: mediatek: Restore the bypassed mux parent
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
Message-Id: <20261219-submit-clk-parent-abort-v1-v5-10-7134c0b13e45@gmail.com>
References: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
In-Reply-To: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 Chen-Yu Tsai <wenst@chromium.org>, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org
X-Mailer: b4 0.17-dev

If a peer vetoes a clock change before the mux notifier runs, the
abort handler can select parent zero or a parent saved for an earlier
change. A nested change can also overwrite the saved parent while the
mux is on its temporary bypass clock.

Reserve the saved parent for the change that selected bypass, after
checking that the current parent can be restored. Release that
reservation if selecting bypass fails, so a later change can still
prepare. Ignore completions that do not own the reservation. Report
a failed restore without stopping the remaining completion callbacks.

Fixes: b66add7a74e8 ("clk: mediatek: mux: add clk notifier functions")
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Matthias Brugger <matthias.bgg@gmail.com>
Cc: Chen-Yu Tsai <wenst@chromium.org>
Cc: Miles Chen <miles.chen@mediatek.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-mediatek@lists.infradead.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/clk/mediatek/clk-mux.c | 25 +++++++++++++++++++------
 drivers/clk/mediatek/clk-mux.h |  2 ++
 2 files changed, 21 insertions(+), 6 deletions(-)

diff --git a/drivers/clk/mediatek/clk-mux.c b/drivers/clk/mediatek/clk-mux.c
index 5f4b07e7c757..594863adb945 100644
--- a/drivers/clk/mediatek/clk-mux.c
+++ b/drivers/clk/mediatek/clk-mux.c
@@ -414,20 +414,33 @@ static int mtk_clk_mux_notifier_cb(struct notifier_block *nb,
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
+		if (ret)
+			clk_notifier_complete(&mux_nb->guard, data);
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

