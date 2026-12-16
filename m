Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797403052;
	b=G/dJ3UTdH/54bjrwJfkcpddouvOQSBKc5eGXUnyrTSi6IGhxHCV3lsu//P8UmdWkDIqO
	 IEZzDRDxyqNjhL+Wzkrp6XRmBzxXg4R2+gwxAANbOapBcVTkSsv46hGtMNzSTIRGLZDfM
	 RHghg0ermTd0bn8xTnSPJ1LSVd8sibbkW/bKTiIhkk7qKcnTeDNMyYSXWnFY5/6gIiljY
	 mjGEpZ/fl19oLybjSQ3GHiEzFF0mOsga3ttu+8gQFJH1U9RevOe+Oma6T3TECWPUSl698
	 DK9aheGctslP7ELHeP0tMlscldWbbBIGMebLFPx4cWxokBbVF8jgHZzR3cO/qFbVf7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797403052;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aR9/bcMbVRNc6RFgbLw4QwL8J+Y+zFl3Le2n42tiIvg=;
	b=iisUgaB5dPqMbZk2CBB8BpBkTamTrHIu/QDGKLDVj5MQadaON2dNWd9EQJYTZbKZfeDO
	 UywcVlEO8stx+AZKYHozAdDJLldJtxUTqA95oBwHtsQPdiNKBbI4+r4FUqlZHVYESqoMH
	 uZwJvb90YVOHdnf2dSaeVAe8fy3MxTwzZ3dnvrSy08DRXOKHOiNd8zJbong430HGIPENP
	 FXThESsQufYoI1kwSqyuhyrPKbMdBqxgmhMNhHxEjEZ4cUFNOCAlS/YU8Kf7x/1fpMxwP
	 cLsq8oBi7L9ArP9QcNMCtd6neesDYcwcaO2KuxdBpi2PdKnm3RW5bAWCxI6Qfz8rF6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EGLcRRFz;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EB07606A691
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 06:37:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EB07606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EGLcRRFz
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so9247785e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:37:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797403050; x=1798007850; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=aR9/bcMbVRNc6RFgbLw4QwL8J+Y+zFl3Le2n42tiIvg=;
        b=EGLcRRFzO5vyCFdgupfdskJgaCzWKb9oSNe/c/rlu1toFt5SePTTUCVeODNuRy+EGF
         /oV2ej6ejI+ZrJ0oLbYZV/tQnVyEhL/V+xj1W3efTOAyFbNJ6OBzPVdHmNIVI2fafW0b
         DkuM7QvkswegTJs7RJR84mPBpdW/DTJRTV8OQJoaA1seH9XHm5BqteGbwO5o1wDSLcVD
         RyjR/oS7qx6obX7HPcxlCb88zkfowSDzELy/NSoV90rBqGRlk24uGDXPp1Xg8Ng23zPw
         VerLGM/DZyXIitEnXLEpIGwHXZ5bI22NeBhAvj4XqE+phn7ZpKBCEedYs1A2rdgap4jp
         zjng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797403050; x=1798007850;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=aR9/bcMbVRNc6RFgbLw4QwL8J+Y+zFl3Le2n42tiIvg=;
        b=bXipMNx/wVJJHPtxwPStckaTDZhOPTCvXmaCi44wC62c5uNoscokQfuTv832ksniLi
         lYvIOCvpljiBUU37EblFmB2ihwhkQMpXwAecb2FfeD8cc7iFwrU+auCWogCGDV4TLw4g
         F9SXeUsr/i3yX/KhLSGzmmKRJwa7J9a5wmzAJtejQCNMJ/sj6B8ffxKLu1cnJ4WR3c+f
         tHXzXXy6IqFAY6aOTTLH6nTuI7GkTIcxtmMSJ6tsxhm++swqx2xaXfvCIgrXB4VSoMeC
         +yNTfMWSrV+HkmWFp6Of2cRIbORO+YJoylM63jJYfgPbVAbL+HCga4jXmINsv2vtt8XT
         a3+g==
X-Forwarded-Encrypted: i=1; AL+hErE38rFH5fyqwxFI3HYepCbxMU2/OzcOmiyQFRrbjgifJj7tPFgehsvywa5lA7mDV7KKwACjsVJX/vz2efI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCPbymEHKNDRxrnvhkiK+cZ0iA6YervpONDthmHrrTfExe7YtS
	nJtrAt9bppwOiHqMW+DoUhM5/nsQZ2yX61SdiPbOQkeTWZc9NAXAHd1N
X-Gm-Gg: AZFdTZcpgpju5Paso0Y42V/AvDfTZumRR7KmqVo3EVXpERCFYc4jwu1KVfvnx7ShYUG
	CWs+2yBCCAiRAcjFjorQ1JS5ALQimf+OUtNPcs16Bvvlwd2/rbj63ht0+l27VLpDctf2jcS0dh1
	h3M71oodyf3uRbbioM0BH7MRm4hDTqJEzOJvtdrWb+KkvHWhaK7zyMCO0vhqndG8Ws++k5UZ68v
	t/47Z1Jmz/gUrz6yoRtGWJ1Mrb6bPwcmttiA4+bQVJK03zLnsl2TT6k1M4GpGgm2R3RRuJviTQh
	Z5xX8H+dQ34/VTWN806TqMPUwCmZDblNqaGrS6e6SVOv7uIjSYc96p9EjL7FFz6z4yhvNUzDjiN
	OYJYlDlnqo+6tCuQ3HQ9PlXGfyoYcLsEgziSGoxWpBIrm0zhk+qh/4KIy28Ux/XmkItpjBxk/4z
	QhaXfHqMA7AhqZQurYDm/aMnNsLeCopBWrEZmG000Msb8gfsi79o0MIJw/I5y25tKgReRjJ7O66
	v2emVwEgEat8MtnGZhT4EijqqxC+cXd+VbR2G29QLkACcyKKUgWuP2128nTAk8m5/hn85s98pbe
	P3/thKE7ZxO31FImO6ijzP0jV9On8uRWvl3MoN1+W3iWk5U01PM895SX9h5zgPfonFc3hc+Dg7u
	ky+0fhb+OUHGlvatdQrbOY6+CWcDcJPbv+JjAK2meVXHyQLI/dxcOChWYTibHWVaHpJeeEDG8g2
	mV8Q==
X-Received: by 2002:a05:600c:1390:b0:4bc:39a6:e418 with SMTP id 5b1f17b1804b1-4bd936b9888mr21907985e9.28.1797403050438;
        Tue, 15 Dec 2026 22:37:30 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bd89790d6esm135870945e9.8.2026.12.15.22.37.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:37:30 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Christian Marangi <ansuelsmth@gmail.com>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH net-next v2 2/2] net: airoha: npu: attach passive devfreq scaling
Date: Wed, 16 Dec 2026 07:37:12 +0100
Message-ID: <20261216063717.1771359-3-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216063717.1771359-1-ansuelsmth@gmail.com>
References: <20261216063717.1771359-1-ansuelsmth@gmail.com>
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

The NPU can scale to different operating state from idle to normal to
turbo. Attach a passive devfreq that will scale the NPU frequency with the
CPU with the use of OPP table and opp-required properties.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/net/ethernet/airoha/airoha_npu.c  | 60 ++++++++++++++++++++++-
 include/linux/soc/airoha/airoha_offload.h |  3 ++
 2 files changed, 62 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/airoha/airoha_npu.c b/drivers/net/ethernet/airoha/airoha_npu.c
index 4d3195eb00f7..107b2ed61273 100644
--- a/drivers/net/ethernet/airoha/airoha_npu.c
+++ b/drivers/net/ethernet/airoha/airoha_npu.c
@@ -12,6 +12,8 @@
 #include <linux/of_platform.h>
 #include <linux/of_reserved_mem.h>
 #include <linux/regmap.h>
+#include <linux/pm_opp.h>
+#include <linux/clk.h>
 
 #include "airoha_eth.h"
 
@@ -656,6 +658,62 @@ void airoha_npu_put(struct airoha_npu *npu)
 }
 EXPORT_SYMBOL_GPL(airoha_npu_put);
 
+static int airoha_npu_devfreq_get_cur_freq(struct device *dev, unsigned long *freq)
+{
+	struct airoha_npu *npu = dev_get_drvdata(dev);
+
+	*freq = clk_get_rate(npu->clk);
+
+	return 0;
+}
+
+static int airoha_npu_devfreq_target(struct device *dev, unsigned long *freq,
+				     u32 flags)
+{
+	struct airoha_npu *npu = dev_get_drvdata(dev);
+
+	return clk_set_rate(npu->clk, *freq);
+}
+
+static int airoha_npu_devfreq_get_dev_status(struct device *dev,
+					     struct devfreq_dev_status *stat)
+{
+	struct airoha_npu *npu = dev_get_drvdata(dev);
+
+	stat->busy_time = 0;
+	stat->total_time = 0;
+	stat->current_frequency = clk_get_rate(npu->clk);
+
+	return 0;
+}
+
+static struct devfreq_dev_profile airoha_npu_devfreq_profile = {
+	.target = airoha_npu_devfreq_target,
+	.get_dev_status = airoha_npu_devfreq_get_dev_status,
+	.get_cur_freq = airoha_npu_devfreq_get_cur_freq
+};
+
+static int airoha_npu_devfreq_probe(struct device *dev)
+{
+	struct airoha_npu *npu = dev_get_drvdata(dev);
+	struct devfreq *devfreq;
+	int ret;
+
+	npu->clk = devm_clk_get_optional_enabled(dev, NULL);
+	if (IS_ERR(npu->clk))
+		return dev_err_probe(dev, PTR_ERR(npu->clk), "failed to get clk\n");
+
+	ret = devm_pm_opp_of_add_table(dev);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to parse NPU freq thresholds\n");
+
+	npu->gov_data.parent_type = CPUFREQ_PARENT_DEV;
+	devfreq = devm_devfreq_add_device(dev, &airoha_npu_devfreq_profile,
+					  DEVFREQ_GOV_PASSIVE, &npu->gov_data);
+
+	return PTR_ERR_OR_ZERO(devfreq);
+}
+
 static const struct airoha_npu_soc_data en7581_npu_soc_data = {
 	.fw_rv32 = {
 		.name = NPU_EN7581_FIRMWARE_RV32,
@@ -804,7 +862,7 @@ static int airoha_npu_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, npu);
 
-	return 0;
+	return airoha_npu_devfreq_probe(dev);
 }
 
 static struct platform_driver airoha_npu_driver = {
diff --git a/include/linux/soc/airoha/airoha_offload.h b/include/linux/soc/airoha/airoha_offload.h
index 7589fccfeef6..ac776dc31487 100644
--- a/include/linux/soc/airoha/airoha_offload.h
+++ b/include/linux/soc/airoha/airoha_offload.h
@@ -6,6 +6,7 @@
 #ifndef AIROHA_OFFLOAD_H
 #define AIROHA_OFFLOAD_H
 
+#include <linux/devfreq.h>
 #include <linux/skbuff.h>
 #include <linux/spinlock.h>
 #include <linux/workqueue.h>
@@ -167,6 +168,8 @@ struct airoha_npu {
 #if (IS_BUILTIN(CONFIG_NET_AIROHA_NPU) || IS_MODULE(CONFIG_NET_AIROHA_NPU))
 	struct device *dev;
 	struct regmap *regmap;
+	struct clk *clk;
+	struct devfreq_passive_data gov_data;
 
 	struct airoha_npu_core {
 		struct airoha_npu *npu;
-- 
2.55.0

