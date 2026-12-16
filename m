Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383566;
	b=LDCKCThvdq4vfPULrLfSCZP7G0hJBXjqWAM9w2QEjYpyWkmCSrkySixvfwTAKqep5Uzm
	 7l9uF/IHUxPRPC2yMXiP9x5UzQ04FbQPsjE91lPX9TojHLXnUmrA2tWyaeXX3MH+sbl8M
	 1CTVFGGasLDf9X9wP67lRaA1g1IrknpwTvslepZAa3jg4QU5vpSBn69LfPIElEJE9hHzJ
	 lpRU02EKMnl0wZ3bcnE37OIdrsFd5qrWQVgd1pQRJDbtVs1iG27hwszJHsVSL9fShLoxa
	 zc0g/II0Oe/mBaxiScQvOCae+CE2U28WhkNIFPmqaZngiZCCF0xReEAQZVmsg53rDmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383566;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=TtUkuWeF7SKW2aXTftl3fo5bJ6DzRPLRJtMyrbnbizI=;
	b=pS2KWD4GvquVVS7kAFhFn+6OpIiVilIWWGDRTguKvnQX7VMPTyeT6FWoS4HmF+pbmEf6
	 2+o4RKheregpiaI1XIhZqu7U5zOWyl37MDWuUbHvq8jnCsnFmyvWmLdWUOQuK79D6BzYa
	 ORCnSo7w+fkPgkB0UMahTb983BhOTSFDJx6KtGWsdgyjJs0rvMqdbvLCumudelmCa6UmV
	 ZR9vpPQFR7XOOpBaFJPRwprHsfTJC/TNZIRKlBO/Rlz0DDzVPRVCVEKwydSgy7bYEMhhG
	 IGwXBPzBXsm+0gFLipykx6jWzSJXWhKbRpz6XySyb9nqrHaYRjevn7dQq3BJQh2j+DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ljjAV0UZ;
	arc=none smtp.remote-ip=209.85.161.42
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AF93606A684
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:12:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AF93606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ljjAV0UZ
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-6d290b10a35so626485eaf.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 17:12:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797383565; x=1797988365; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TtUkuWeF7SKW2aXTftl3fo5bJ6DzRPLRJtMyrbnbizI=;
        b=ljjAV0UZK6H0g63SDumWfAQerNejd5E2AOrO6kWkwX+Rq746lsSKjqzXPbDcfNBj71
         H4tf1gHNJft1bMX78vGqmtW90LT4y7qHbfqZq1QCNj7titX6vWTchnLgJ2feurtS7Pci
         iv1hOUls+lFRYIF+2QGn2QxaJ3svLi+CcCRFsCbe9iqajhOdF/lx/GDaBz2fm8CsN/uY
         HgEZd2CYxKRyuQqZCEjGCT8kd7YHFdal/MKNSEANrNXAAPz/hvC6ilJ7o/tyNhQIKOHG
         p/O5R1bnBY26NawsrNoIjwBgEg4glPvIr9Er4cd64EFc40WwWZs1ycGQPZXiE2tKcTRQ
         ILhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797383565; x=1797988365;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TtUkuWeF7SKW2aXTftl3fo5bJ6DzRPLRJtMyrbnbizI=;
        b=FZqIvRyX31CXnygv8ycn8cyKHgUBXeOsTfUGHXWkabNxnyDFOf6NO7k/4/OlXrdvxc
         sCC+ghI7gVJoNgSUe0EZFF2S/VpjMgBR8r0RZa/jkxq/xflIh2UgEKlGH6scJlOxBmsZ
         4hUSCc52BfyqnlITUAPelb2QrObeM06J/MeB8XftkTuuION8hLrBL00cz8wUEUpxcw5f
         G96Y3MAnflL30DKpROdMMfR3cIU84+77rzTpJ9B8TONY/8+orVIjFvSpoOcfJ23O0ZMD
         bz2un7+iuSBs/WMa1sQQAHO0mLCZvjKKIAFqHE4DFCdV3OFP/LtUG29mKU1SEtWoXUEv
         Qtmg==
X-Forwarded-Encrypted: i=1; AL+hErHY+ukg5PHiYqeueqXgs96Q90KkmbkiPH0bD/+o9v3IGFwLVwRWzEezM1mgdGwqhUjt9+1YYykM5anBsIE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvRVRDNeIq1RFTwmrl7QunrDS61zET+tNl+SmnurKPKLUAghWT
	wJVekUe7PAt+lo3i1PSdk+tGoKtTMjK0/2Zi+bxfdZ32vaCM4X/ALYL2
X-Gm-Gg: AZFdTZcuCxrQ9YeEO5xFdMjyPed8hR7yfnxffRmPHTmSjzNHTNDz8fPL/wvCb9iKXm/
	Z5pkdJml73NwGByhU7UzEP8ojd6o49tozIgCJGtjWAjDdou0CF1bmy1jpA8Xjq6dcJVXvtsHVcX
	XxouZeT7eZgv4tfig/qj299DKxVs0g9qTk9KGKhRf5etVim4Szvif1S3+ydOTOvkOXNk3wSVM23
	00SGdRO6/GDO7edgud3XR1etosvL6F2VEb0kIs0sH0MhmADSmA8RH+ZmiYvsfjA2FhIon9bOpR8
	IlSfwSU2lI5wUBegGvBCQVTICMPtzOWQULYnZab1+9CK2xl5usoHYoJmvRTraZF6n7dlxF+o9ud
	LENDvtDKL5QNFeWyWIUGFmwkRkEphlT5ByCaQzfjgO2Z/1THdZVbxrxQ9uUJFsee7CpJBdrIkYA
	x4AeJeTXXyaV1A75Y85zpqX/QlirzWokJMuOcm1O6dY/D+TleB9zUUARjaCxt+Ta3ITws93s9UR
	RDuy/wie8X+I+iLg4gw1WgX1N+xZgdpSN0qjQFXvJvOyKJjpc0ZFOL5Em77hCeEAx1sVT0Elc5U
	JGx4hQa5R9Ay5kqRkzkpdOZcRYf5kMed29ItkSObSfwp8e2ZEfLatjZkn7Wf6RFr+PN5P5UnBcL
	LjdBZS2x1nafH1h8gwCN7XFkZzecPHfarrv9R6LXpClSYivbcjhS9R0cKZ6EzNH05bvI57ljDH9
	a/vYdxzAsJNuE8bVVkghr0HtigNj/MNH9acEx1Woanj/huGalvDo7TSQYo22uFhy1NkZtZaHWsU
	4s=
X-Received: by 2002:a4a:e907:0:b0:71c:5dc6:e375 with SMTP id 006d021491bc7-71ff1a5eb8dmr508682eaf.16.1797383565414;
        Tue, 15 Dec 2026 17:12:45 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506b5d06f1esm3074160fac.2.2026.12.15.17.12.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:12:44 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 18:12:21 -0700
Subject: [PATCH v4 10/20] clk: mediatek: Restore the bypassed mux parent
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
Message-Id: <20261215-submit-clk-parent-abort-v1-v4-10-fbef37de800e@gmail.com>
References: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
In-Reply-To: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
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

