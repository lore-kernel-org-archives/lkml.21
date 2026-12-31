Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798688576;
	b=WRlbqrDRsU/EPh+hofTtkYqk9jDZk71E1Uh6v5iF2Qpc+IzUuYvJ4lrYuPiM0/p6x7pe
	 NqeymURP8emLWANwit/11Ma2Q6+7PSjAGI3UFOdV8/jNFfOdjSiTka+FGR4a117buZXJR
	 auCBrtiSgrinwihTffTCr7tfbvZIMCR1eEBquS+1wh3Iq5MFr60mS9IyepNyRtf9Xua26
	 JmfPY3kLe1Z1wJP7QzRPyKCptGY1tL0BL1DwClTp5bc/Tnn+OpN5w3qqEkWz5Pjeu48pi
	 SOqTKF2J0zgNTdSFoDsmOMDzxuX1vpOHDSoMFdW18RHrqJMUU8CL5UfQYvc1EO/8tCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798688576;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CknAT8Di0Ttx3MF1Iyk2lgsjjroB+lHnqpW37wxy5/4=;
	b=QL6sprFOXxNQZVcmyRPn1ENAVWEhZbY2LgpwpWqvGpdI0du87lYGOOXWdaA/l41V4Bvu
	 TxcMLYHrk6Ma6hqZepxch9yQBxvqSknyj9cPZPOqAUaV0yYbOBrpoui1RDmbDSsg4thGz
	 +34OmkwLMcuwqlSHimIWb4xKjdLt/ryYmlWPAW1q1X0xhsQfk3LdwFd+SGQioBbMHV17C
	 jNGhNNn/h0yZWGLALYFoPXzqKiCbh3YiktpvIfHZyv1NI+HyUJffYJ1JYX3imwPv7gn+u
	 7oM1gzrErgRKWsyKRR4Jo8Go+Bx8TJiTfbI6MQ9c+W7bOtwGh6/oGKykZJaRFSbIGrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bhNBrPza;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Sc23CU8P;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E3E6606A684
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 03:42:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E3E6606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bhNBrPza;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Sc23CU8P
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV272vp1777010
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 03:42:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=CknAT8Di0Ttx3MF1Iyk2lgsjjroB+lHnqpW
	37wxy5/4=; b=bhNBrPza6vPgnp/sr1R80kL5a0cWYRnf5Q+LHBoatg+Lh60p0lR
	lSbQ6SqvVjvtoHmUP3fN28oCZb6vrXyAmtQJ4LiSyOIwFkUkAI9BIGyXzCmDNGDE
	rhRwmGzQZqEGpF+E4QSrTWzLNOvBnUEgWrYP+2BJHe0UMSiWo1uJlZdd2Y1XxSIi
	HDr5SLzAu4PDjUEW+b5xuaAVQhPgDBvzitRXdaKqq/Xbu7hw08HOhK36EfcGb0Rr
	FNOeoPArJr2Lu2AFee81HYcEWxqWjqrQyl6GqeA6jFrfLWknx7xpwWdj+E4Wvr3Z
	MK8vgDBUGeNppfL4bhZzPii2CT0QYPhjsFA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m6sq8x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 03:42:54 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bbb2d6174aso10192136a91.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 19:42:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798688574; x=1799293374; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CknAT8Di0Ttx3MF1Iyk2lgsjjroB+lHnqpW37wxy5/4=;
        b=Sc23CU8Pz8kptvuUN47njzQVBZIEZ8KxBh1n2I+WUmLkcyK0XVzjTogzFpdhR2OiTX
         Kvx0iHARS2seYFQfxlJL7iDwCAzICglHy1JIve8esb0267Q14FEU8BfE69cDuvbGYii9
         3FQXWGb7gAPgrx2NN0q2bR1kTmJXqKF9RDGpA/xojclKzFN33K/4+/5XdKKiZHqsvI0T
         bdiKxMW371+A5Dy5/JxdZDxx3ce89iF6D3FVLYYSU0vTaGuAzXQQd0qs2CDYJKoiys+U
         L3AnyuIEGSkRDUXr4+/8EhaJoUHMUit4zGXeCRGllN4SOML4M7J+a80ckM3VfAvmKiM7
         PMUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798688574; x=1799293374;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CknAT8Di0Ttx3MF1Iyk2lgsjjroB+lHnqpW37wxy5/4=;
        b=0a6Cxi+QywiSyafy7R0h0/Vs6MIX2QkNd0Y6UMDkXjZtbpDSV/GskSuShnVFBs6tdr
         6bIJR+WFNL4hsCJY3OzmIMeF4KkTTR7l2HXct8Ye1gl0KAyN+f3CtbJB+nawJ2SbfkFD
         VCbnX+PA9GS/zX6iShA5soPRmKUcSdSHA64RkiQCZROuercsXwqUo4NcEGLjWghxgVEQ
         zeGosN91QID1sfmSmXbg/oz3R+qeJK9jw9HiayDilEJq2FkS23BJ86eg257BgM0PMk/v
         +w7qLL8YUPTgoaIZEwgDtHLtijwFR47HOQz70Y8Zn5Yxs82l6tCz6ngCZ9ptzuEoT2dc
         IBzA==
X-Forwarded-Encrypted: i=1; AL+hErGCgxEBqmpUD9xbNnBRvfyXxEyH1nfEyI3H9akkOOwcSrydJL4z2OeTTEBrgxf0gxNfzGb4K59q2XB8vBQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHkq8xOiPKGLiOaw1hIlmVHwhZJeJm3x/Wk0SCwZ5zWqRpPEtZa
	s0mrujdDAkYI6v+EDQZl4fKiFqTvTCXNDH00eXLUEY4ifmJvIkQJT8NRlZ3Z2SS50nxmttES1QO
	+IQ0jjPuWXeE/sm1K/2t9PQWKfsh9SCQ+T4AE5FkIYBq60bk8UmIVvyuDiPUWyonQGI8=
X-Gm-Gg: AZFdTZfO52suRE/jKkBwIZ45/NvwO54INEKdkSIB3Lf/X1yQV6z0tkbNcsx7MftfpTX
	xde8NrLMbXAZkui2nvzcDwSrb4or7fS+UdrQYhqGpCn5PaxkX9FFeGFeD4eiypCSVPv4KtYPUIz
	VCPAGHxQUOtjcmS+7rOCzneyHp/ev7nusi6vvHgbM7qknpVgkvN0FnOD9Vx++zjo3za8pVk2Sn6
	rfD2VZR84c2trLQzP6Cxj8UXWOCxr9mO+/AVL00sSSaOStuOp4tY48DsbT8KUD4MGainvlhcTB1
	Oq7rhlTlfAqeey70kOBysrsENdzEqsTqj/5psNx5GCRZ9Hh4A5a8tuH1/1UCfQ1k6I6yUHIb1QV
	8/RURKfSh0F05ReWV8ylDWFqCL1aoB9tv755xQkErNJ1EWuCVpx4c4UCPue5I+ljoqWJETGCA5C
	GAYdZ71HG1MWd1TI/c
X-Received: by 2002:a17:90b:1c8b:b0:3bb:b6bb:5c9b with SMTP id 98e67ed59e1d1-3bbbaebaee0mr22467597a91.2.1798688573586;
        Wed, 30 Dec 2026 19:42:53 -0800 (PST)
X-Received: by 2002:a17:90b:1c8b:b0:3bb:b6bb:5c9b with SMTP id 98e67ed59e1d1-3bbbaebaee0mr22467568a91.2.1798688573009;
        Wed, 30 Dec 2026 19:42:53 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb91874e2sm12606859a91.7.2026.12.30.19.42.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 19:42:52 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>, stable@vger.kernel.org
Subject: [PATCH v2] pinctrl: qcom: lpass-lpi: Keep the LPASS votes while pins are in use
Date: Thu, 31 Dec 2026 11:42:40 +0800
Message-ID: <20261231034240.2253853-1-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Proofpoint-ORIG-GUID: HO_5oZ2sbArk6sLdOVcE6zwnDIkSzmmb
X-Authority-Analysis: v=2.4 cv=G/uJgNk5 c=1 sm=1 tr=0 ts=6b35cf3e cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=zreCsX0ivM1qgspWaB0A:9 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAxNCBTYWx0ZWRfX+DjjJgijhcLg
 Lha4QO9/eFljLWKEOeRECU64gmaZqAVBJbMEqo7ai9MdF0js5SzLFFKJe/JJgrwZ85Vk+yjBJxG
 LeeM9Y2Aott0D2pDoBAj7mHJ8QxEauE=
X-Proofpoint-GUID: HO_5oZ2sbArk6sLdOVcE6zwnDIkSzmmb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAxNCBTYWx0ZWRfX/EMLeC0eCpYZ
 q8zA0mtE+IMs374tyNgg8yP9KgPOxnNbrhAc+498Sh3+LfFOBxeQx6B3p6qEWHxmbu3Z0k31lCr
 KmlMD9OXfTbZNsiYUbelGXi7Tjtkgu6/O95CrZyCFA81Kr5u/xvDyJaHwI0rpxNm5bpT6Ceok08
 Fa8dqzLcLqUL1eOXkEq4uRF3uM2VBapz7VKCk+sQil72ChEb42aWIv7KCokhQvHnmSHwfBan4+J
 NwWSSgCBVAmGMfTIgvMaA7vtlbYq+vieUWy5jobYkdGXnszCEe6UCS5Zd/y65gic6PZQmUXqsJ5
 TnGSVEylGsCwCoCQZJD9cNb7hffUvR+tNWfDQtVXIA8foDdlr4kLHuKW9Vc25OCB6zPzzIDLUUA
 fWaKmJ5xEoNuNtsKC5fGAm8J/WNnNFN615lbye3dD6ERYJWCI6tXT/ePaBIFY8xmIr+n26/8oxH
 jwOYFUEv5Cv194LR40w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_01,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 phishscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 adultscore=0 impostorscore=0 malwarescore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310014

Since commit b719ede389d8 ("pinctrl: qcom: lpass-lpi: Switch to PM clock
framework for runtime PM"), the pin controller drops its LPASS clock
votes whenever it is runtime idle. Its consumers being idle doesn't mean
that its pins aren't needed: an idle SoundWire controller stops its bus
clock, but expects the peripherals on the bus to keep their state.

On the Lenovo Yoga Slim 7x, the SD_N lines and the SoundWire clock and
data lines of the four WSA884x amplifiers are LPI pins. Once the pin
controller has runtime suspended, the amplifiers are found reset at the
next clock stop exit, with their device numbers lost. Enumerating them
again doesn't always succeed, and when it fails, the speakers stay
silent until the next reboot. Keeping the pin controller runtime active
avoids this.

Hold a runtime PM reference from when a pin is first muxed or configured
until the driver is removed, so that a board using LPI pins keeps the
votes as it did before that commit, while one that doesn't use them
can still drop them. Drop the reference from a devres action that runs
once the pin controller and GPIO chip are unregistered, so that it is
also dropped when probing fails after a GPIO hog was configured.

System sleep still releases the votes, as commit 55d571be69fa
("pinctrl: qcom: lpass-lpi: Force runtime suspend on system sleep")
forces the pin controller to suspend then. Without it, the reference
would keep the votes held in system sleep as well.

Fixes: b719ede389d8 ("pinctrl: qcom: lpass-lpi: Switch to PM clock framework for runtime PM")
Cc: stable@vger.kernel.org # 7.2.x: d4a6257af491: pinctrl: qcom: lpass-lpi: Move dev_pm_ops to the common driver
Cc: stable@vger.kernel.org # 7.2.x: 55d571be69fa: pinctrl: qcom: lpass-lpi: Force runtime suspend on system sleep
Cc: stable@vger.kernel.org # 7.2.x
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
Changes in v2:
- Drop the runtime PM reference from a devres action, so that it is
  dropped on probe failure and can't race with remove() (sashiko)
- List d4a6257af491 and 55d571be69fa as stable prerequisites, and
  explain why system sleep needs them (sashiko)
- Link to v1: https://lore.kernel.org/r/20261217034527.259113-1-shengchao.guo@oss.qualcomm.com

 drivers/pinctrl/qcom/pinctrl-lpass-lpi.c | 37 ++++++++++++++++++++++++
 1 file changed, 37 insertions(+)

diff --git a/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c b/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
index d855fa3bb3a6..e68c37913616 100644
--- a/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
+++ b/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
@@ -40,6 +40,8 @@ struct lpi_pinctrl {
 	DECLARE_BITMAP(ever_gpio, MAX_NR_GPIO);
 	/* Pins in gpio-reserved-ranges, possibly protected by the firmware */
 	DECLARE_BITMAP(reserved, MAX_NR_GPIO);
+	/* A pin was configured, see lpi_pinctrl_hold() */
+	bool pins_in_use;
 	const struct lpi_pinctrl_variant_data *data;
 };
 
@@ -121,6 +123,30 @@ static int lpi_gpio_get_function_groups(struct pinctrl_dev *pctldev,
 	return 0;
 }
 
+/*
+ * The pins need the LPASS clock votes even while all the consumers are idle:
+ * an idle SoundWire controller stops its bus clock, but expects the
+ * peripherals on the bus to keep their state. Keep the votes once a pin has
+ * been configured, by holding a runtime PM reference. Called with the
+ * device runtime active.
+ */
+static void lpi_pinctrl_hold(struct lpi_pinctrl *pctrl)
+{
+	if (pctrl->pins_in_use)
+		return;
+
+	pm_runtime_get_noresume(pctrl->dev);
+	pctrl->pins_in_use = true;
+}
+
+static void lpi_pinctrl_release(void *data)
+{
+	struct lpi_pinctrl *pctrl = data;
+
+	if (pctrl->pins_in_use)
+		pm_runtime_put_noidle(pctrl->dev);
+}
+
 static int lpi_gpio_set_mux(struct pinctrl_dev *pctldev, unsigned int function,
 			    unsigned int group)
 {
@@ -169,6 +195,7 @@ static int lpi_gpio_set_mux(struct pinctrl_dev *pctldev, unsigned int function,
 
 	u32p_replace_bits(&val, i, LPI_GPIO_FUNCTION_MASK);
 	lpi_gpio_write_reg(pctrl, pin, LPI_GPIO_CFG_REG, val);
+	lpi_pinctrl_hold(pctrl);
 
 	pm_runtime_put_autosuspend(pctrl->dev);
 
@@ -356,6 +383,7 @@ static int lpi_config_set(struct pinctrl_dev *pctldev, unsigned int group,
 	u32p_replace_bits(&val, output_enabled, LPI_GPIO_OE_MASK);
 
 	lpi_gpio_write_reg(pctrl, group, LPI_GPIO_CFG_REG, val);
+	lpi_pinctrl_hold(pctrl);
 
 	pm_runtime_put_autosuspend(pctrl->dev);
 
@@ -625,6 +653,15 @@ int lpi_pinctrl_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
+	/*
+	 * Registered before the pin controller and GPIO chip, so that it runs
+	 * once nothing can configure a pin and take the reference anymore,
+	 * also when probing fails after a GPIO hog was configured.
+	 */
+	ret = devm_add_action_or_reset(dev, lpi_pinctrl_release, pctrl);
+	if (ret)
+		return ret;
+
 	pctrl->desc.pctlops = &lpi_gpio_pinctrl_ops;
 	pctrl->desc.pmxops = &lpi_gpio_pinmux_ops;
 	pctrl->desc.confops = &lpi_gpio_pinconf_ops;
-- 
2.47.3

