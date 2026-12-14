Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797236315;
	b=ZC7AKDa1HFtoWvlnHzUIzPr4ZRcGq3dC60U0XmCA4wOl5zvD+WrXluJkNzkKUGBwTzGP
	 O82nAj0AL3M8/zk/SBRAxlIHLn5IuEnDPL8H2x/lwkkPGfE/is96zaf1LKTOKZLtOiK1g
	 13VZEx3+yEfND50FPEcl28uhcbimIZMWNknh0OE7ZFI+MK4JfBvDICAu44TYuWxE0n32o
	 56lPvY6LV1R+ThbXIWPyAp9sklvL5YnU0/MwE/9L6Tst2Z01MaBLxRUejBJwQsFXd7rEV
	 9Da60/Wro4YzXwfOD6njRGXq9Y0xtnFzlzmEJt4jHA4Lfxo/oybOhZ/riQtDyS4iNww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236315;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=yE8pXqBHfHk8cY8uhKsxG/5L2x7Abwdma51vFR0b7rQ=;
	b=ztZb16Dpc4Uk1cp/DIbQ3MVFJsq/SkksocCel02mwWeyPNcfLVfhocjLR4icW9G5sAb+
	 0Ey9TFU9E0HIZlA9mDaFb8dkl/WzkdLqt0ETURhA0Uw0KjGC6rs6JL72BsOtqH0bf5Lsd
	 QtxmXqen4OaPnw8R+x4oOxTh7o5Pd5vkFVTLz00gQUViwmPa9NQkFx4f3nmUwa9DUVhhZ
	 qpaWQ/TBPK0c1V2lI+3qpZEp4qWrXDSKIV8wdGl5FzEjpckwA5LnWOfEUf5Ow1uX1rKSz
	 F1FMRzxB/QYWth/pyu/NW8hOSTuyHjo9/wQnZGNLre5rZnrUvGw1kgeoGmnNVylDZVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PDeGJq2S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06C63606A33A;
	Mon, 14 Dec 2026 08:18:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PDeGJq2S
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797236314;
	b=UvfEyKU6A1dKRMG224oyTFv9cLLSDU/NgasQZeu+nS9oXH+GDL2AxWY5qPVqxg/Is/wq
	 5zg5ZjuUx5vlcRjldnmpYwcN/vISKPybY46FLFYeTyMTlaJ+ZUJ4tm0e/5mGD3Sp8vQdQ
	 4Pe6zcpYp2l70mR4+62DjQ5mucg4ZThbs0kV/JFonkT+lh3TFv6Qc+KYvRp2t7MAAbBOX
	 WB9XnzNoMND/f0kb+H2amST7Q3PUw555/4mXQLfkPbxgcK5NYVJqyMYDh0l7KIdUSlk5i
	 5dna2j/gdh6CykuicOwVdqtgPDCVmOcNh1X41/aXNG26NbDVq683asJSVyYprFgeJYw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797236314;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=yE8pXqBHfHk8cY8uhKsxG/5L2x7Abwdma51vFR0b7rQ=;
	b=gRwOo1vZjMkpSy/b7CssDbh2UfJEaxqBDYIINkW2+G8StZvrwvyjw9nSRJE1GU7mAmpH
	 ygzdSBca2+NLU6bk+n6I9M6+T4EKIJOEyEo6W/ZrNDKkyx1pi0p/Uib6ZdcqGaYTzShEl
	 s1rBbp8lyw3DZcUkRkVHP6jRnWM222W/FbyKIG3b1MUMJZhCL+U+90eSo/jF/wlMmaeTM
	 FTuDSuYBUHY4ziju/lYPHojH8dbrexMpLin7f+Bee2oxr/RYEwwuWmD2DluzrHgSXzEuA
	 nBE4/8jFoWcxBEBECmIXeu3hJYnSLIFfixsvfE+LJCmYtdXkqlS0j55nRlT3D4nVF8g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 04C491F01569;
	Mon, 14 Dec 2026 08:18:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797236314;
	bh=yE8pXqBHfHk8cY8uhKsxG/5L2x7Abwdma51vFR0b7rQ=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=PDeGJq2Szdcr+14TtaoN5G2wEm677pm4u60R3tvllw/O3yGcKA2G/KMCXmvuHlb64
	 yyNBGtEq/bgW8+scW7CUMl1drekia6NDcNKOudT+BOc4PyI2mTGPYBlgc5S0TdcNeq
	 hw1JumwUFXWj8J97CQlEhDfV1VXna94oeYvdEOp8bxiNaDfflyBe4duOSuo2dZ0HXK
	 f31xwFM2uWbcn02jb25gahqynzbPfHSkM4zRMx5ka5lY2cWKZIV/dCqzt6XfDdh3Zv
	 k/246+W903siID4Kc2sJOY3Ovnls2MJ/BycNr4N5KsAFTtBSdZ7vGEcF3AoObZvpnh
	 8JbFfkIwlZ0Kw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 84D3253A67;
	Mon, 14 Dec 2026 08:18:33 +0000 (UTC)
From: Alexandre Rapaille via B4 Relay <devnull+arapaille.atlr-engineering.com@kernel.org>
Date: Mon, 14 Dec 2026 09:18:33 +0100
Subject: [PATCH v3] mailbox: Don't log an error for a missing mboxes entry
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
Message-Id: <20261214-smsm-null-mbox-v3-1-90d88f24a64f@atlr-engineering.com>
X-B4-Tracking: v=1; b=H4sIAFimH2sC/3WPzQ6CMBCEX4X07Bq6xfpz8j2Mh25ZoAaKaZFoD
 O8uxYMHw3FmZ7+dfYvIwXEUp+wtAo8uut7PQm0yYRvjawZXzlpgjlpK1BC72IF/tC101D9B7ZQ
 pFR2K447FvHQPXLnnArxcvzo+6MZ2SJSUIBMZKBhvm2QtvOSlWePi0IfX0maUibF6eJQgodJWl
 9aiUVSdzdAGYF87z/NPvt7avhOpw4g/Eubqj4SQAxWkGbEgifsV0jRNH5+Py0gvAQAA
X-Change-ID: 20261126-smsm-null-mbox-353ad3b8495e
To: Jassi Brar <jassisinghbrar@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Luca Weiss <luca@lucaweiss.eu>, Peng Fan <peng.fan@nxp.com>, 
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Alexandre Rapaille <arapaille@atlr-engineering.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797236313; l=2274;
 i=arapaille@atlr-engineering.com; s=20261118; h=from:subject:message-id;
 bh=Bbw9t8NudUr1PmaFohJlIyR16CaJU9f79UCmG/oMeG0=;
 b=wnquoZaybYMLDpqDJSLvFyxpwd+tDnMxFXCcCC9e9NqRDkUgrix55dWQJWPbmsgzxMKRN6u5R
 uVkPlm9tbY3DLNvmT6Szz2GjZJW0drN1ypgIF3hnZJk2NJXRgIDeWmo
X-Developer-Key: i=arapaille@atlr-engineering.com; a=ed25519;
 pk=xskH/sIiNU/aZCeGeBB1TK/AuiG3MXlX0m2wMlbMl08=
X-Endpoint-Received: by B4 Relay for
 arapaille@atlr-engineering.com/20261118 with auth_id=1560
X-Original-From: Alexandre Rapaille <arapaille@atlr-engineering.com>
Reply-To: arapaille@atlr-engineering.com
Content-Transfer-Encoding: 7bit

From: Alexandre Rapaille <arapaille@atlr-engineering.com>

Since commit 8da4988b6e64 ("mailbox: Use dev_err when there is error"),
a missing 'mboxes' entry is logged as an error, although qcom_smsm,
qcom_smp2p, qcom_smd and mtk_crtc expect it and fall back. On msm8974
every boot prints, twice:

  qcom-smsm smsm: mbox_request_channel: can't parse "mboxes" property

Log -ENOENT at debug level again. Other parse errors stay errors.

Fixes: 8da4988b6e64 ("mailbox: Use dev_err when there is error")
Suggested-by: Jassi Brar <jassisinghbrar@gmail.com>
Signed-off-by: Alexandre Rapaille <arapaille@atlr-engineering.com>
---
Tested on a Fairphone 2 (next-20261127): the line is gone, smsm still
probes and the modem recovers from 3 forced crashes.
---
Changes in v3:
- Fix the log level in the core instead of adding
  mbox_request_channel_optional(), drop the smsm patch (Jassi)
- Link to v2: https://patch.msgid.link/20261203-smsm-null-mbox-v2-0-b4b6e224b127@atlr-engineering.com

Changes in v2:
- Add mbox_request_channel_optional() to the mailbox core and use it,
  instead of parsing "mboxes" in smsm (Konrad)
- Drop Fixes: from the smsm patch, it now depends on patch 1
- Link to v1: https://patch.msgid.link/20261126-smsm-null-mbox-v1-1-f6c6dcc2a3bf@atlr-engineering.com
---
 drivers/mailbox/mailbox.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/mailbox/mailbox.c b/drivers/mailbox/mailbox.c
index efacd24a085d..d1389808045a 100644
--- a/drivers/mailbox/mailbox.c
+++ b/drivers/mailbox/mailbox.c
@@ -451,7 +451,11 @@ struct mbox_chan *mbox_request_channel(struct mbox_client *cl, int index)
 	ret = fwnode_property_get_reference_args(fwnode, "mboxes", "#mbox-cells",
 						 0, index, &fwspec);
 	if (ret) {
-		dev_err(dev, "%s: can't parse \"%s\" property\n", __func__, "mboxes");
+		/* A missing entry may be expected: let the client decide. */
+		if (ret == -ENOENT)
+			dev_dbg(dev, "%s: can't parse \"%s\" property\n", __func__, "mboxes");
+		else
+			dev_err(dev, "%s: can't parse \"%s\" property\n", __func__, "mboxes");
 		return ERR_PTR(ret);
 	}
 

---
base-commit: 20eef29b7c8465ac98d7dd6d6f2ac07a8d8056ca
change-id: 20261126-smsm-null-mbox-353ad3b8495e

Best regards,
--  
Alexandre Rapaille <arapaille@atlr-engineering.com>


