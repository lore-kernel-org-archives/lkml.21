Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662566;
	b=JKHRd2ggqD3F0H0cm+OQ+ne2ZZQBTgznvR8rc+6sA7WokEd4KCOITchHir+CEESxrLzj
	 wSXEvzpqy20VJA6ima0scJ+EYSeNECmYwRsYUqIq7hPAKV8H/HQFZ+3zcLlPnCuOA1/zZ
	 xoRZU8yBrHmeqw3I8Ky9zHNqkJ2aJi/plAyNemCLQ7tc6urlxLlNRbRJiyW6JXSJdXGZ8
	 aFcfSwOvvQeJ/IY0SSB/E92+tb/WcxnSJoO1HIeZSEVfZ6JyLDyf8kufuMEoi2AECDR+2
	 d0Lw+u2DWjLr9tB4C93kXtSWg/iPsToyu6Rws+uHpDKZ57v3fkk0qoaGSN31ERcmspQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662566;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=JZJElW6bvH9cCjsyi8m3eCHaB3fYKEyEB3VOmwogQQE=;
	b=W+V5dKhkb37xrU/5xGaR7T0LI75qFWGN7u6Se7A2A/HUgXjxIq5s7cQ/RrvxShHacGx4
	 O9sKj54MMhuC/JefIbh82sMOSO2vV/ZYAgmQsd+AFJLEk4aLqgIBH6pf9u6wNazbVnOAj
	 j/jtuRdmW6olKcmkbWG277D7ZJW8WAc+pOfP9YAGBnKRUiCp9gNWyvvFG9at/Z+wWBpdc
	 Do0YpxwkcNL+RQbJP3UvbwEOOWcZhoFEZe3AHRs9YpgzoQ2xAVhn9zBEJ6nxtE8mPXYrG
	 qq1PFRDAuG4Qs7PkSJvw/e4jkuXEH0aL2EFwANoHOM5mFtEDkV282OCH+eNCfVCflWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OyRpvwNb;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C23E3606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 16:56:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C23E3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OyRpvwNb
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-49412eb1474so1998885f8f.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 08:56:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662564; x=1797267364; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JZJElW6bvH9cCjsyi8m3eCHaB3fYKEyEB3VOmwogQQE=;
        b=OyRpvwNbkrUD4gmrIKGDXexhbLjIU5BYyWxvivQdsYOBNtrc9wHNJwVEVL3yx6Ws3J
         bDk6uEd3Esap3DMf82MP9ugGsbgoM+Vak8S9D7tAMb337w8Ffengh+ynppFOMfBY97VC
         XI3Z9b/zVA7FqL+dvuzSnH/qfsGB8vyYiCvQAhoF2NzvyDyFXeOiKDdAXhycz3ioGV/T
         jI0TaomnOMPLv+8OVwT/CZk/60QkoQDs9ejqKft3cli6Tn/uRDd58/RRPt8eUvx97jEX
         YiQ2q/zRbC9L8LN5Jd0T78dhbRGxQZx5x/ymG5IcmEvkB2XoMffULK6hULgOWNtaEwRL
         iA0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662564; x=1797267364;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JZJElW6bvH9cCjsyi8m3eCHaB3fYKEyEB3VOmwogQQE=;
        b=BfrA/UcwiePEdMfOlisXBfWQMF98L5h7PvNRgt7UkKIgDh5Gok+eZuUnVNCVW6MbxK
         Bd/ajAdbSYm2Veq8vDL0twv3KUZPIcYaxBJhpkA2inyEVn8QaDzgXwwGTTXfbaCFPeeI
         dzfFtZMrArvXjC2Jvg6d0M84Jp32bmhlJGuwIFmDPQ3DGsnGvf5Gw3ux/IJ86tXWgkBZ
         3GQ/mOxd5FS7K3wavJ+mvpOpfPUn7pBlK5yKKrO6nO2BGYe1HWfrbkiGY7QahuQ7P9+L
         DpdUV5qYolZ19H7jqX550r05khHOm6TLu90lK2wMnd6NPwMgzpFTf3MUC6k2qSJam68l
         cvMQ==
X-Forwarded-Encrypted: i=1; AL+hErFGY74TgoSTp/IkqMl4jXBspuxQdmToH0qk5VXGQH+tRua+NnKQFqYJkJ14L9DKPP0m8E2S3geZQaB8U7Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUVnP3dBB120b9pYx0RzkYHeSc2EuLNF8cb64Wz/HUSs8/unV4
	zmUv+E8upVKkM2N5vUaoLMbdDwQfPZf7sCUK7jxLHjAKwPyuI+bGsDXM
X-Gm-Gg: AZFdTZcFI0l/Op4cvb1TLgkNTPjtxyqUn6Wg1WQtn3whx8LviTmLcRFVM3cHv89dssx
	3bydgicVFYhifR37m7JZm/rrGqxpHgyxMZoQVWlCFs5J9i7fpjZmUP7FiQWybqExSelqwCSec78
	9WN1oQzp7bfy4HIAxyIPI9Q8oTVeo/RaBBPgKsJf7KZt7jTxUD14TLtZLY6w75wNm1Rzk9KqjCp
	I43g4gbiiE6eqgzryV1sO+IPItCLB0ht4r1pfxFCvMAeyV6NT10ClHOR3Pd6Nu419Vo+oeJ+ubM
	6gao49nfg5Q7hyzBinTaKJscAoGH0jqGS1aHFLJ3xmeUEDjVtzSG/B8VdthqYhUmp17c8flhV9D
	HRW/+k2g1vHXDqlo++Yd4sPC/L9ZkryEc1XTOXOzcyqBLcLkC3dWz8D7jSdKp5Kp//rYhb+cU+1
	p43WmMoucLJmmT6/6m+SvGM+57c28oqgcmdrSGkab59qSM7RuzKP67/8HbnPnJs+yASF1k2UR0U
	PQpRLac+a4o8lEUGYc5+Qg+qc9k4fC93nHcWj6LNPL1jMQR6v/QXMf3YbNoM9MwEubUc8uYsaTc
	mdjhKlbfs1S4XdCnE8ZmIsZLg6zKRyGi3DuXUa//52GVx9L4IiCCVvIxDLb6KoKl3BtxY4B8
X-Received: by 2002:a05:6000:2997:20b0:49d:1ce3:1849 with SMTP id ffacd0b85a97d-4d1e974e4c6mr16105017f8f.21.1796662564199;
        Mon, 07 Dec 2026 08:56:04 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:e157:3256:2dc2:48fd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm31884996f8f.9.2026.12.07.08.56.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:56:03 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Mon, 07 Dec 2026 19:55:50 +0300
Subject: [PATCH 02/19] clk: mediatek: clk-mux: Add ops for HWV muxes
 without FENC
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
Message-Id: <20261207-clk-mt6895-v1-2-50b3bea13c96@gmail.com>
References: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com>
In-Reply-To: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, Lee Jones <lee@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-clk@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 mfd@lists.linux.dev, devicetree@vger.kernel.org
X-Mailer: b4 0.15.2

The MT6895 topckgen has muxes whose gate is voted through the hardware
voter, like on MT8196, but no FENC status to tell when the clock is
actually running.

Add mtk_mux_gate_hwv_clr_set_upd_ops for them. Enabling waits for DONE
and then for the pdn bit in the mux register to clear, which is the
real state of the gate, like the CON0 enable bit for the HWV PLLs; on
MT6895 it clears within 0.5 us of the write, and DONE is back after
about 2 us. Disabling is the same as for the FENC muxes.

Unlike the HWV PLL ops, enable does not poll the SET readback first:
the pdn bit is the real state and is checked last anyway. If another
master already keeps the mux running, pdn is already clear and enable
returns once DONE is set, before this vote may have been processed; no
register tells when it has been, and the vendor driver, which does poll
the readback, returns at the same point.

Unlike for the HWV PLLs, enable does not wait for the previous
transaction: on MT6895 a second vote written about 1 us into a running
one, for the same bit, another mux in the same register or another
register, always ended up in the requested state.

The new macro does not set CLK_SET_RATE_PARENT by default, like the
FENC variant: these muxes are fed from dividers of PLLs shared with the
rest of the SoC.

Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 drivers/clk/mediatek/clk-mux.c | 35 +++++++++++++++++++++++++++++++++++
 drivers/clk/mediatek/clk-mux.h | 34 ++++++++++++++++++++++++++++++++++
 2 files changed, 69 insertions(+)

diff --git a/drivers/clk/mediatek/clk-mux.c b/drivers/clk/mediatek/clk-mux.c
index 5f4b07e7c757..5e322af4c000 100644
--- a/drivers/clk/mediatek/clk-mux.c
+++ b/drivers/clk/mediatek/clk-mux.c
@@ -20,6 +20,7 @@
 #include "clk-mux.h"
 
 #define MTK_WAIT_FENC_DONE_US	30
+#define MTK_WAIT_PDN_DONE_US	30
 
 struct mtk_clk_mux {
 	struct clk_hw hw;
@@ -144,6 +145,28 @@ static int mtk_clk_mux_hwv_fenc_enable(struct clk_hw *hw)
 	return ret;
 }
 
+static int mtk_clk_mux_hwv_enable(struct clk_hw *hw)
+{
+	struct mtk_clk_mux *mux = to_mtk_clk_mux(hw);
+	u32 val;
+	int ret;
+
+	regmap_write(mux->regmap_hwv, mux->data->hwv_set_ofs,
+		     BIT(mux->data->gate_shift));
+
+	ret = regmap_read_poll_timeout_atomic(mux->regmap_hwv,
+					      mux->data->hwv_sta_ofs, val,
+					      val & BIT(mux->data->gate_shift),
+					      0, MTK_WAIT_HWV_DONE_US);
+	if (ret)
+		return ret;
+
+	return regmap_read_poll_timeout_atomic(mux->regmap,
+					       mux->data->mux_ofs, val,
+					       !(val & BIT(mux->data->gate_shift)),
+					       1, MTK_WAIT_PDN_DONE_US);
+}
+
 static void mtk_clk_mux_hwv_disable(struct clk_hw *hw)
 {
 	struct mtk_clk_mux *mux = to_mtk_clk_mux(hw);
@@ -230,6 +253,8 @@ static bool mtk_clk_mux_uses_hwv(const struct clk_ops *ops)
 {
 	if (ops == &mtk_mux_gate_hwv_fenc_clr_set_upd_ops)
 		return true;
+	if (ops == &mtk_mux_gate_hwv_clr_set_upd_ops)
+		return true;
 
 	return false;
 }
@@ -271,6 +296,16 @@ const struct clk_ops mtk_mux_gate_hwv_fenc_clr_set_upd_ops = {
 };
 EXPORT_SYMBOL_GPL(mtk_mux_gate_hwv_fenc_clr_set_upd_ops);
 
+const struct clk_ops mtk_mux_gate_hwv_clr_set_upd_ops = {
+	.enable = mtk_clk_mux_hwv_enable,
+	.disable = mtk_clk_mux_hwv_disable,
+	.is_enabled = mtk_clk_mux_is_enabled,
+	.get_parent = mtk_clk_mux_get_parent,
+	.set_parent = mtk_clk_mux_set_parent_setclr_lock,
+	.determine_rate = mtk_clk_mux_determine_rate,
+};
+EXPORT_SYMBOL_GPL(mtk_mux_gate_hwv_clr_set_upd_ops);
+
 static struct clk_hw *mtk_clk_register_mux(struct device *dev,
 					   const struct mtk_mux *mux,
 					   struct regmap *regmap,
diff --git a/drivers/clk/mediatek/clk-mux.h b/drivers/clk/mediatek/clk-mux.h
index 1a9baf306b4a..53f5fdb2ae47 100644
--- a/drivers/clk/mediatek/clk-mux.h
+++ b/drivers/clk/mediatek/clk-mux.h
@@ -85,6 +85,7 @@ extern const struct clk_ops mtk_mux_clr_set_upd_ops;
 extern const struct clk_ops mtk_mux_gate_clr_set_upd_ops;
 extern const struct clk_ops mtk_mux_gate_fenc_clr_set_upd_ops;
 extern const struct clk_ops mtk_mux_gate_hwv_fenc_clr_set_upd_ops;
+extern const struct clk_ops mtk_mux_gate_hwv_clr_set_upd_ops;
 
 #define MUX_GATE_CLR_SET_UPD_FLAGS(_id, _name, _parents, _mux_ofs,	\
 			_mux_set_ofs, _mux_clr_ofs, _shift, _width,	\
@@ -168,6 +169,39 @@ extern const struct clk_ops mtk_mux_gate_hwv_fenc_clr_set_upd_ops;
 				_shift, _width, _gate, _upd_ofs, _upd,			\
 				_fenc_sta_mon_ofs, _fenc, 0)
 
+#define MUX_GATE_HWV_CLR_SET_UPD_FLAGS(_id, _name, _parents,				\
+				_mux_ofs, _mux_set_ofs, _mux_clr_ofs,			\
+				_hwv_sta_ofs, _hwv_set_ofs, _hwv_clr_ofs,		\
+				_shift, _width, _gate, _upd_ofs, _upd,			\
+				_flags) {						\
+			.id = _id,							\
+			.name = _name,							\
+			.mux_ofs = _mux_ofs,						\
+			.set_ofs = _mux_set_ofs,					\
+			.clr_ofs = _mux_clr_ofs,					\
+			.hwv_sta_ofs = _hwv_sta_ofs,					\
+			.hwv_set_ofs = _hwv_set_ofs,					\
+			.hwv_clr_ofs = _hwv_clr_ofs,					\
+			.upd_ofs = _upd_ofs,						\
+			.mux_shift = _shift,						\
+			.mux_width = _width,						\
+			.gate_shift = _gate,						\
+			.upd_shift = _upd,						\
+			.parent_names = _parents,					\
+			.num_parents = ARRAY_SIZE(_parents),				\
+			.flags =  _flags,						\
+			.ops = &mtk_mux_gate_hwv_clr_set_upd_ops,			\
+		}
+
+#define MUX_GATE_HWV_CLR_SET_UPD(_id, _name, _parents,					\
+				_mux_ofs, _mux_set_ofs, _mux_clr_ofs,			\
+				_hwv_sta_ofs, _hwv_set_ofs, _hwv_clr_ofs,		\
+				_shift, _width, _gate, _upd_ofs, _upd)			\
+			MUX_GATE_HWV_CLR_SET_UPD_FLAGS(_id, _name, _parents,		\
+				_mux_ofs, _mux_set_ofs, _mux_clr_ofs,			\
+				_hwv_sta_ofs, _hwv_set_ofs, _hwv_clr_ofs,		\
+				_shift, _width, _gate, _upd_ofs, _upd, 0)
+
 #define MUX_GATE_FENC_CLR_SET_UPD_FLAGS(_id, _name, _parents, _paridx,		\
 			_num_parents, _mux_ofs, _mux_set_ofs, _mux_clr_ofs,	\
 			_shift, _width, _gate, _upd_ofs, _upd,			\

-- 
2.56.1

