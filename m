Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797479142;
	b=B9gcnzNIr9xzndcddqcwOwTKXeCJJirwEHCe77po8n1Q3FBXb0E/atX//x5V2briOUxg
	 bDYp69/Q9SS6TuZNr/Dz55B++gt2O5lcglXOnX960F0kkfvRS1A2eQbyX7upgQt4rfUbb
	 rflCuOdkmuhvieI0plKMVRg8wVcRY+ZbJ5FoLB+9UGRwqm04CBcQctxDd3nstp4nQWHQ3
	 lGybBTphKpN6psT41zDTqWs3dGYmWwIwi/LVEtlPPhJXSIu7BHfk1JK0Hn3m4my0S4DXr
	 xDqwcr0TZ3jjaCYrAiJCOxjob7yj52LfAxwqV9bePl/V5EabFw6FAfv/wTlKkFapFMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797479142;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BIEXBPexfLOowqZH+GIJsp9o1gfD7FBIc31bmJAnHsg=;
	b=K6PXOt5t2w7QGcb70f5GDhoSnA/BSAnVWI3BRUMZvEEM5EWbxpmPhDTiBe0htDsJdX7M
	 nMTI2BPCWhKif2c0sW/+iL7xsI9cFW9YbfoZdSQuJ83SSGoP3zJHiww66VOcVhoAm1v7u
	 O9iyokAi2QRU5/L+C1zbzt6vDTW3xhEaB2HfDCiLZ42Z/pleHHC5oawCZnzhBrMhQa4K/
	 d6Dx+SXVkhtgIdWYcnlvpu0/o11aXofcBieaO7P458t8Jx/Y1JsrQChBpJCfeI70MqKNV
	 +EB8sCNCYwhSXZd9p+pN/d5JVwn1SEtRv2vIbYfSO0QaRJIXZUbv8D8lJ9mWAsOGoBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BCAENsGf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gYPhRYJs;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6A80606A327
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:45:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6A80606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BCAENsGf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gYPhRYJs
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3b09p2231260
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:45:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=BIEXBPexfLOowqZH+GIJsp9o1gfD7FBIc31
	bmJAnHsg=; b=BCAENsGfrdUkZrpvQlOgBkX8OQc4BE8X9VHBYmexqDFNT4k/BdY
	dA7xoaaN/q4E65kASFqpz1Zwnf9G/mgFuDSWj9R/PhvR1Gf4mO0GsuJPle2LFbOt
	UW0yzMo2dbnCEOkdj437AUC9RPnUdiVeCVFsN06+JsDnSHlFzq519+flQKskKewD
	qrBMcA0LUrKIEs5QKIi+maqrn4ujZ9CSPpaZYbiI/+7X25Z/zTpkITl4XbEotTzj
	qep1R0+9Dim8C96t+poPa9kj6/GVsY9LYbEM0sWl6/XsZ8A/DrruAXcYLbT8MBLM
	jRr1gkaOJQqQtYLaxIcF2tU7KCax1awfn7Q==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkscsutk7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:45:40 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33713e5e6daso364870eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:45:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797479140; x=1798083940; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BIEXBPexfLOowqZH+GIJsp9o1gfD7FBIc31bmJAnHsg=;
        b=gYPhRYJsMYqGPnsF0H5Sd+L4yqiLnJcxP71QdPzPk7YFwIWNVaG9fEMeLSBZdnKCS7
         mCgiQIptLumM+8VvcJL01B3bv7tSX83DxST2cqFLapMlOD5sBOmAJkukNrb6oyjdPNo5
         LWZSISoS/Ncy5VQYJrpnWlbjHApdYor4+Ttnc6OKdGJs5CUrSo4gNcupt/RXbmLZUGrP
         yMDWXul4TZGaIdfCE3RQ98Oumqxc4pD9oLYZ4x8Zcp61wxb5vXhW82K8lmU4gS587p8R
         OnsnuxntZYVQUSqTd6R57s2NqhgoGdQ5VNZKYUCRQApQmZYvqR66+IGHH5QYdqFvSzIh
         yvOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797479140; x=1798083940;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BIEXBPexfLOowqZH+GIJsp9o1gfD7FBIc31bmJAnHsg=;
        b=CQkJp7nm/WV+jR3Pd8NvXWepRTje55lOXdGBbnbdH4+bnS09bR5ovPlVlLDL79oGR1
         4wrGdeq8dtHKGUfFRQJrxEg2lNGHGzPaZQ/N3h//SU/eZ3BU1u9X+zL+y6Df15fANiyn
         Sqrsn0TfQqJ5GVn3IhRfzel79tLtVXuKQzYemmN+zHwMqeNODARXW8TtzWqthzshGLRY
         rdn4PGWtCOeWu0QTS04zkdZlNFad4953QbGRsidxCwID0iyD79VJzjYH3fUkzao2n0Jw
         Lc5yiq5Qtmj7o9WDpFtgwrmqABl6kBQPJKxWxBNrlp+1173J+ERyIgafjlZwbwTMcGxu
         VbcQ==
X-Forwarded-Encrypted: i=1; AL+hErHaMjRyzRRiJmJ9yAVzcEk6oEUnAPxz0aWBIzcGDYjgofKIkPv3/XEBBbVJOMnNhkajwuXMN9AiCQnNwnk=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6eIKTu1yTKhbkN7NbRsa70s6tRhrzYq9Ywq3MCfejd8tWZV4b
	Xd+mkUFM7qNyfimUh/HWavT8Bz3RjoE9jPfNbPowNdAqbPIYFUZQJ9+71EGUwKDyh4A9V1S4EnD
	mxMn3iYvNiOb7AcpwiI6qAWTkl1X/B8H2t2hoZsPy+YHATaWt5szasV6MFM6BUm9LNh4=
X-Gm-Gg: AZFdTZcBJSRjL8okSERuhnBSDyfVKefgZeTtZTwP/RzBl4f9uTVRuLQTIngTibXQPY/
	IXifXFnx/T18+yTxFz2bnXGqlnR/q24h/itPJv0efMpgyvJ1dxlYIFpQHn4sTxfAC0KNc/j5+FJ
	ntucG1acxDseRRnUoP7GoZEZRHJ+h1xpAiIyJtTKezoA2vrgd4OV6xPnMsm6x95JZp9w0TySXmV
	UGieM86GGbRo1AXHKsLwJeu55IBVN8J5BQhhmjrr7+II9qlyaGU2xwGKCnzpL0jgwJmeigMnLgZ
	z7V9PksTLYLZSRakegoAdQxWVcOY0T9n1x4RqpyRFD/cLYLlCPrTcGwI1/HeZnUXsLAwGj/Z99R
	dmGw0Ou95IhiTqbvGI4+6m3/7bvGXk4xmM656VCpnN+u+tOXGvYo9lH0wQMXViKTrN8a1Kjb1HP
	G4h9gEs5o0MZdr0lAD1JKW18i/A7memaNUuqvJ02uZENE=
X-Received: by 2002:a05:7022:b197:20b0:14a:d8fe:3390 with SMTP id a92af1059eb24-1bc0c2fa250mr441814c88.32.1797479140037;
        Wed, 16 Dec 2026 19:45:40 -0800 (PST)
X-Received: by 2002:a05:7022:b197:20b0:14a:d8fe:3390 with SMTP id a92af1059eb24-1bc0c2fa250mr441797c88.32.1797479139501;
        Wed, 16 Dec 2026 19:45:39 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a627sm15262244c88.1.2026.12.16.19.45.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:45:38 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>, stable@vger.kernel.org
Subject: [PATCH] pinctrl: qcom: lpass-lpi: Keep the LPASS votes while pins are in use
Date: Thu, 17 Dec 2026 11:45:27 +0800
Message-ID: <20261217034527.259113-1-shengchao.guo@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=K4+3jCWI c=1 sm=1 tr=0 ts=6b235ae5 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=Sa0itzCnNq9i3QZJeSoA:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: VFrvc8lXK0mHIxbNU7Jl10b1jAAqQBXM
X-Proofpoint-ORIG-GUID: VFrvc8lXK0mHIxbNU7Jl10b1jAAqQBXM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxNCBTYWx0ZWRfX/Vvzl+ay5oS2
 QDe7odiPy872U5BgwtA7ubxEaFqa0AcV+MtIac3G8ZlkQiLDf3JPhQlUg9CvHcaKlT2/X5VuLmK
 BSj+LFz3xj3FhQVPz2WS4iR2Suc9Erc8H42EboE5ixtK+jDcjIouS4Lbs3i+MrHab2w9H5/mJx4
 VwO66V2xqM4m51Gnkzs9gSgI8fZzkT9RnhBlH+PFHzMMKMH1/a/jDik1InWVJC1DS7mmOQSWmMZ
 i/nL4oLGnjz8zVxyBvudV6xmY122ZMKie5SEEqwsZtMk+NKAOwMAxbJlxfVJtGo6B4/nnzgdSKF
 GAw+/DnSBIuk+uvygVzzdaGT9gVbX2nvQ5DRokaq+zlBx+EBeuulgwGqP2DtTAc44qhINuKPnyS
 /nFqrp/fGvg6dkZEqOBaU0GYu2FeU44pZH1nW4f9PXIZlTBJhWr8f9QFWmoMsKU+cFHmgjpkPXV
 5hJDrfv3GQUL6Bin4Uw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxNCBTYWx0ZWRfX+H2dF76TgAVt
 TlkKnYai/nQ2PLJjGmyKyNXoqW5Cgbx75+/Cs4LU+Dw2yHNmqyfWIIRZEwyP/IslYdIrxFwc9NA
 g+Q8evrdjfq2I8PvAHiInID1iwSxNNU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 suspectscore=0 phishscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170014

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
can still drop them. System sleep still forces the pin controller to
suspend.

Fixes: b719ede389d8 ("pinctrl: qcom: lpass-lpi: Switch to PM clock framework for runtime PM")
Cc: stable@vger.kernel.org # v7.2+
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 drivers/pinctrl/qcom/pinctrl-lpass-lpi.c | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c b/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
index d855fa3bb3a6..b368045102f7 100644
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
 
@@ -121,6 +123,22 @@ static int lpi_gpio_get_function_groups(struct pinctrl_dev *pctldev,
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
 static int lpi_gpio_set_mux(struct pinctrl_dev *pctldev, unsigned int function,
 			    unsigned int group)
 {
@@ -169,6 +187,7 @@ static int lpi_gpio_set_mux(struct pinctrl_dev *pctldev, unsigned int function,
 
 	u32p_replace_bits(&val, i, LPI_GPIO_FUNCTION_MASK);
 	lpi_gpio_write_reg(pctrl, pin, LPI_GPIO_CFG_REG, val);
+	lpi_pinctrl_hold(pctrl);
 
 	pm_runtime_put_autosuspend(pctrl->dev);
 
@@ -356,6 +375,7 @@ static int lpi_config_set(struct pinctrl_dev *pctldev, unsigned int group,
 	u32p_replace_bits(&val, output_enabled, LPI_GPIO_OE_MASK);
 
 	lpi_gpio_write_reg(pctrl, group, LPI_GPIO_CFG_REG, val);
+	lpi_pinctrl_hold(pctrl);
 
 	pm_runtime_put_autosuspend(pctrl->dev);
 
@@ -672,6 +692,9 @@ void lpi_pinctrl_remove(struct platform_device *pdev)
 	struct lpi_pinctrl *pctrl = platform_get_drvdata(pdev);
 	int i;
 
+	if (pctrl->pins_in_use)
+		pm_runtime_put_noidle(pctrl->dev);
+
 	mutex_destroy(&pctrl->lock);
 
 	for (i = 0; i < pctrl->data->npins; i++)
-- 
2.47.3

