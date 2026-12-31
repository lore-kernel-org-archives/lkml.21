Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798678455;
	b=Ya5q5Ei0kTy6JsodGfioL3ba+B68p4I4lXmKjvMP/uGQ/+jBB7t0Ag3qWEMlsBf8k69M
	 KbqMp9c4H38FvSQdQxlR7npTiTkZJ2kWWTMAVq9SlivSKeCVI888DIwwlBrJB9zPECMc2
	 UHd4Kf9ppoysfEXxWnqnDaYcuvAEH3VF66eO+QRn2PiQoNo1bPsnjBt0ZWH8AFCBvhxzb
	 6e4ExA8EstMAEj8/RN/NWRJvtVunq0rzOrkxzTFr9tjMHFmZ740nIxn8S24/VYnZfN2vv
	 i2fIhWV4HCCbj1mT14/QDEZ9Qi2CgX8vxJNB8aJVlpx9We+4oRBWUdZJgc0roIJ487Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798678455;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=yse9tUvn6ZPghPPhd0N8obFKLKdZdKEUEndsrXOKLvE=;
	b=hSUlnQRrl794mGXRhdukZ0TB7OpmkjJAlu6rle01hI+uckMiAXFdNcSVa+vM60l4I0tE
	 9MAUJQSLY2Gd13XUAdEX9u0IA78mp3g8Z4z77KkZv5qRVnuLzgCsnP2ck8M9nzN+2rWlP
	 5JtD1kQPRd7AG1QJ0s3BeisCaES3BfjtEMJssT4PtZGOtZH3UTjfl4SnqfNIRTRdebnu6
	 /6K7TX6LHuCqB8oB5FRYr+zqb/MG+jUOCgov/ykDDNaf3X/Q1ujFWUSTljZWgZdg/0ABJ
	 pkwF5AZH2mnE/gVnIjfsSDOyVw4fXb4d81236wzRxDDFH/yf3PWcvPmxU1BXAVvtULw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OwiOHGb9;
	arc=none smtp.remote-ip=209.85.160.53
Received: from mail-oa1-f53.google.com (mail-oa1-f53.google.com [209.85.160.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94087606A6AC
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 00:54:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94087606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OwiOHGb9
Received: by mail-oa1-f53.google.com with SMTP id 586e51a60fabf-531c6579714so186560fac.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:54:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678454; x=1799283254; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yse9tUvn6ZPghPPhd0N8obFKLKdZdKEUEndsrXOKLvE=;
        b=OwiOHGb9W0V9ikFPuNv2wY6UBOx1r5KWDh0fKcUqlmiNRH2XqYIENPS8C73teGCO4r
         mE7UvciOkuFNhRdsoeuABbbStfkTp+3Mikme6SDc+MafTncPEr2AmqJUJsaiKumsFZnu
         21iQnlOvFUY/6bLX4ZM2U1LGkZNfLDv/q7ymAXyEkXGB9i9qCPKDmRHQNgwfg3Don+N5
         8F2fsWOUQib+luGOZVSv5R3okD1gQB0txOWv300EASJrG+Nxft4e2668aunVsHQhmTUf
         0px20Tk2z1uZFcC/pN9xnE0udgJgvADzFbXdH9NudEBLNoaNcOj+NNwrhIDq1x/NKppb
         8B3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678454; x=1799283254;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yse9tUvn6ZPghPPhd0N8obFKLKdZdKEUEndsrXOKLvE=;
        b=h+fnv6/E6mf2c4frn5PC501cDqdQUC3TEUZTg9pWtxeQzbFUoUea9wbyvxVJ7pXOs+
         SqA1jP267CTJ4qgo0mq9CO63hvCskJJvMNe/vgyYILfEGJAr32Iv6jARIRjhUJQWJo88
         jyBbQYHi0a2Wzw0elGtCb4+ptPnkslBeZfSLuhJwXjWAhMn99mqjP9PRPL3AA/QHBnuM
         VpvEM5jR1LOjpZYiiBg3TzWMIhYaQX5v5pF5jqA5odEdlwNY7oYRtojPv262EgKVSont
         LU2jNp9I5jBCMaVsYkoKx1nodchsfUvD+xFqnq8TEIN2FhcidDaghWvXF1qwRowp2PH8
         pYxw==
X-Forwarded-Encrypted: i=1; AL+hErEIYIT4jhTn4R9PumL7/Lpvtt1SqfEd6Ls1qaslGo1PxeKhDAkGGWceo/dG9/NIJMLqOhZdiRIQINLrsis=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4Q7F3VZbssPQw5xnF2rKjF6FuMu5jeGdD8SVxki6m7ipfZShr
	skEu92X8sC8DM6qNwL0ttw4yf4m12uhuqHXtvf/S3ZT8DHFOYhgiuRL7
X-Gm-Gg: AZFdTZd2PLYSL7qEMSXJdf5lWYxdsZNVzwxO1VZNKMrB4RSVb3gI1Wjgh2qPFsWzXdi
	XJOkQJSEas8oCuD7kuPaGR3oBwWO+Lxv06/BQ3k+PvefCX6o8saAsT8ebBWF4pOF3dsLKH2kXMI
	B8kryveVORh6GzzT+T66Xskz5cvgA5F10nwQkj4Xr5lZdy5RQAjuelxBx453e7bq8L0hlbqx0VR
	lNmVFwW7mci2xQUEosrOzc7TbuBRl56tTMr0BAgEtHiCOo2s+fSP8RvRmfqcLWf655nXTYf/fux
	nx7zaTWXwnr4dSPrLzBCWkdmj4GcT4BGVbA415TUC2B1u/EL58rL9duy4/7hTZmP65OH9EyrQA1
	XM4gysAHI+h7nIGur+rVQPE6wgvKcwC8JHpZ1KftJp8KRHuHOSeQiOcYV0UK/RNEAwd2YFedufA
	d4n+HC6Y6U2eMIJqJHNDIhV59x9TeCApFYR3NOO6dnOgsMQLTHWQV+vg0V+Z8h7sLIssPdItRDX
	0q9+G+iLqvMecODWYKIFPPoa2d1vx2FM+Jq7TJ4Zd4q447Rf9kxB4nB0qCPeGS7m4J14tGi54LD
	5mfsU67MG4TVlE2yEfQQL3tvNePlbq4OFNDSmqgzte0qkBFz7Com0obJ9Ep//Vvi5ENqNtf53r6
	+UPzmCHDIJB4t/6BayA3MkcgW66ZHDUb3GZnKlGvUK/BHtitPB47fF5ahaRNj6Lpc7rLoiSTBJn
	9BYuaLZTuhhS1+q92Ev7O9dugiE/bYf/lmcYirsU1fdAVn7JbEHDXHJYvUC2V46gJtrMl+q1xVH
	x4=
X-Received: by 2002:a05:6808:191c:b0:4dc:1374:99ae with SMTP id 5614622812f47-589a4f94570mr22889674b6e.56.1798678454582;
        Wed, 30 Dec 2026 16:54:14 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587d1da5a05sm22769339b6e.1.2026.12.30.16.54.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:54:14 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 30 Dec 2026 17:53:37 -0700
Subject: [PATCH v7 10/25] clk: mediatek: Restore the bypassed mux parent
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
Message-Id: <20261230-submit-clk-parent-abort-v1-v7-10-6d602ab83f8d@gmail.com>
References: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
In-Reply-To: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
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
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Matthias Brugger <matthias.bgg@gmail.com>
Cc: Chen-Yu Tsai <wenst@chromium.org>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-mediatek@lists.infradead.org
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

