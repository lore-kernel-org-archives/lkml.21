Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797653818;
	b=YvTWI4I+jNHVhxGPE9/jyQkBxN02nqt+jzp7R54PSc4MXpbUDDQPd5Rk4NcouitgN1V7
	 QCZvIAWZzB4l7iPW28gwv9M5OJfP0I6V53yCQS9RcPLGoSvfzleOKmQhCKRMEYU9kH4ZF
	 49MWBl6MgCMYjk5qfUvxxnGrccC7W09aDd0i3CVu3mEoMhDXc8eorb2xfN+41cKCCFZd9
	 mGtbY1uhKxftYw6NyPkneHqjtVmF+iS3DFlkVfYzlTmtrVNN7QX8AyOeqXvyDqWYgpza+
	 w+4ghnkVqd5t3jfRf17Z3XNNQ0x/t/740Z/HHzuRZAfEecgq9tTCm2tzqxGeR2zMHCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797653818;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=d2aaVwZE4IN2eKnytPLATt8XX7Y5ZTvzm+Rxs3o1y6o=;
	b=2DFbhDOX0YGorio8z38F4qsFLnZNZhr5hDrGNFFOei03/tJhgf6szqQHiFMJFmtWCjw0
	 VxNfmgTi90jSluj+PvK52epdnDz/cTLMKRiLrQ83d+Okyn2GumV6AY1tuiNDX2Wh//yaQ
	 hhmgHej5yAOy+s9rRrRWUTuo2ooDq+kVHxzbR9Ej2JIA5yLCL/jluIoIbjVVsBPyqCu19
	 e3GFf59zUNkyG+1+MetQE+KJHcjaiAq+JDUNOANsvRdMTA/o+e2ryRPTwb4Z4hwiUORDZ
	 Ghry1oBc3kx1WtY+Q7572qdzvtDQtcH+Wz1SZSMuW3g0c+Pua3hn1LaFANYibEGDQGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hIJBQcBQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XQCpmpt6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39756606A334
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 04:16:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39756606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hIJBQcBQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XQCpmpt6
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ3YmGh3655114
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 04:16:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	d2aaVwZE4IN2eKnytPLATt8XX7Y5ZTvzm+Rxs3o1y6o=; b=hIJBQcBQ7qPamUlQ
	Z6qFijCOVzO0U40v+ZcNmeVmmOHRMkQdzXtpq5XqZaAiT7QofGMPJqKNUAKpSU5t
	4+p+5mthwA18VfccVnOtfezNocj+Cuzf4gzi/pbrHOc1AFw+EvJ4Y9vEcWCaZrUO
	SdxCdnUce4sgzNNtllAKUnq4PnS5JDeat6zDZ5ExHE4zooK6YnsIzbEVy0ohEyok
	t6pUyIp0K7HbhEu98QvAwPHW0okUup14mLQ0rO9bzIh0xA8ov0y/6R/spxCMWbDO
	qluQVFpeAtRayqzPbeEDEVw7Ke0cxVhsN5xTExAHz6hTr6fLrIjjQW1WN+CRQxYp
	/GSTXA==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj54028p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 04:16:57 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b77be1cc6dso2607030c88.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 20:16:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797653817; x=1798258617; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d2aaVwZE4IN2eKnytPLATt8XX7Y5ZTvzm+Rxs3o1y6o=;
        b=XQCpmpt6rdZEwKNoMUjtmXSHofoC+Bn4atfyRv1ZojjNzy6QXgeAfXfTw3RkUL3lZJ
         WI3yHeByBv7X6AMukp8/736BuIySqRtsXw+wFURoAoqYQOmfBKaJNMoUDA/Eko7AHJDo
         isFPe5OzR9IKKUgRSjZGIPX7NrY4FYToZJePROcsQ99EL0lS0napwIL0Rs172S6Jo2bW
         00PF0hAp9Axvvryz+es/CTzVCzEjqChHIefF9LKReuF2bShmU5ccee95FnXqk110rwDy
         /WbhlZj1PRUnLy3fuwRRsedhWPv4opeS0BoidUFwJ2CuSj9MHJb0bGfOzzfiz1zCNAS3
         Fk0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797653817; x=1798258617;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d2aaVwZE4IN2eKnytPLATt8XX7Y5ZTvzm+Rxs3o1y6o=;
        b=kSeAZKL3QSbao3Uhkf+GXDKO+Y/dknFFumT3rRjLY88S/mvmqoky2+M1/Gub0qVzy6
         U/MuK6LHLKjUQzJupOENB/dfb1Ul7I1M39LReqX736zgLIczJvBgktgLBsZlAzBWOAx0
         4qKOvo+z0K0hAFwWn9qcFYK2D/erilE4USrNix4quX7dj+GPGgoUPl0f9uOPpGwJUOog
         mRUSfHpxGnFr2xhxow6ygWPjojjy7mY9s1XPNKXH66BtKkgWlw89sb9vEAP+Llp4k3e6
         nJDlWlrM290DSVB9am6sBibvPN1QwkMi+n0wG1NuNvI7i1GT9QkiRfOqJdhii36oxi5s
         ZBQw==
X-Gm-Message-State: AB4q+uG4EMK+EZ12zc4I6uY/uUwpX+emsabe5ysflMCKT8qSMRVRVT0F
	JXdiR6aoGtdgVTxw32shFz0X9h5MTOFKe+foGY0japWnivs94TmJPvNGvmBmbroVP0UHIdJVb3j
	E0D5w91nstJJ98bZcShvtqh290aRCTNvXbZkJ4WkNF1MPMyyIW+xmbejcFXYg7Wv4/Ic=
X-Gm-Gg: AZFdTZeX/ie5o3b+y4Ww++puqkSEmXskrhd4bTpih85SOTh8iWwuBKijYcDWF8JrtnL
	0VHeXLmoCe/uZP4EQ5OA3SIGPkYOIwnTduK8SnmtgDWO5MUxn+L2OVvPsbEtgF2CoqjBQoLO/gr
	fAWxe05De8ACHQMQLdq8wEMm0AK6G2EFwtOjSznavURINUWxoFHhAnHlAyLMUp/SET0Kx86IUBF
	IO3PcPj70o1bXNWHXQBM0nmCZq7YzkAzSknm2ou8yIIfxNt+Ye7PHoWsvk17g5WHJ041R42cM2G
	wBApXDBBB2cqceu/e8PLGszSqcEfSODUt+wyZ8M992Ml9VwTy7mKW9Av6RhBuk0JUKnQbuX22VW
	rdNgDBCUz0LNeHiQtXl5R2v+GVjnjabYHuAABBIPNsC8D4NLZsW7rHDsP3sOw6ImxMeEW5QZKdY
	BQ9Yi/aMMU3E2v+oEIJaewhhoM6hWVHcwSe+OAAkesLxdUUjyUWj8mOt1gzaKuBhRM5JyZcJupT
	cqqaV9V+yc8FtEY7g==
X-Received: by 2002:a05:7023:c9e2:10b0:1ba:9ee4:112b with SMTP id a92af1059eb24-1c14ef97258mr931003c88.17.1797653816761;
        Fri, 18 Dec 2026 20:16:56 -0800 (PST)
X-Received: by 2002:a05:7023:c9e2:10b0:1ba:9ee4:112b with SMTP id a92af1059eb24-1c14ef97258mr930936c88.17.1797653816224;
        Fri, 18 Dec 2026 20:16:56 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm2061809c88.12.2026.12.18.20.16.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:16:55 -0800 (PST)
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 09:46:34 +0530
Subject: [PATCH v3 2/3] clk: qcom: ipq5210: Use icc-clk for enabling NoC
 related clocks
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
Message-Id: <20261219-icc-v3-2-4ec48fa6559b@oss.qualcomm.com>
References: <20261219-icc-v3-0-4ec48fa6559b@oss.qualcomm.com>
In-Reply-To: <20261219-icc-v3-0-4ec48fa6559b@oss.qualcomm.com>
To: Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAxNiBTYWx0ZWRfXxmh77NVYFngq
 SI8sZYQSreTxZFQNltcIVaQOHbgrOlGj7BJeMDInbQGApr6xZuLLPu3WApOPv5EmODjTM6AF0mS
 9MSPvK502XkmLvFZ8GTx4G8VaVBJNgZaVbO/JE0CivPP+lYbHCFi7Q/xTSusFplK4uaFpCU58k6
 n7LIE7VtNYyXY28fKxprHx8SQDMLYsiDBZMJSpDuv1mBGsm7H/jNjPoaVc9p47coEoiTsoXq06m
 LbtYPICVwheJtQ88xroqVaO0OcI8dLvRxzj5JdmpgeKVJd7iPjfQcHJHPFivvySKP5FgV9ZhUli
 sFuk5wFyDfZv3Mmj+/23YEMKRa8oRHZ9LsBuYtb7LNurKLaIfC96jN5E5wzIhgd3SEx1sVQPzJ+
 vZ8EH0nhE1Cpi2ufnMbveRFV4UlETtrDI++EVv45hNv1iU89o5PNY2yNSeW9pIPsuoTEOdRNe3U
 DTV8sgy7eb+eprBQiqQ==
X-Proofpoint-ORIG-GUID: jUAmv-ObGcMNFY6wirc4jq0MZc6gKrHg
X-Proofpoint-GUID: jUAmv-ObGcMNFY6wirc4jq0MZc6gKrHg
X-Authority-Analysis: v=2.4 cv=SNXXx+vH c=1 sm=1 tr=0 ts=6b260539 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=2vMkRBvVivtXAe3DWLoA:9 a=QEXdDO2ut3YA:10
 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAxNiBTYWx0ZWRfXyAQLtsNNQIOu
 GZQN50+ABZXsEB5Dql8Jh4Z5j2xMJen9veN2Pf6KXhxk/C0kpSBDiGA8V1KKXDodwmlro8avw3H
 Ctv6lwoXivHOrRIMb3nbKjkbH+61GKI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 clxscore=1015 spamscore=0 priorityscore=1501
 phishscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190016

Use the icc-clk framework to enable few clocks to be able to
create paths and use the peripherals connected on those NoCs.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
---
 drivers/clk/qcom/gcc-ipq5210.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/clk/qcom/gcc-ipq5210.c b/drivers/clk/qcom/gcc-ipq5210.c
index d15bcfff1759..a89fec2b565d 100644
--- a/drivers/clk/qcom/gcc-ipq5210.c
+++ b/drivers/clk/qcom/gcc-ipq5210.c
@@ -4,11 +4,13 @@
  */
 
 #include <linux/clk-provider.h>
+#include <linux/interconnect-provider.h>
 #include <linux/module.h>
 #include <linux/platform_device.h>
 #include <linux/regmap.h>
 
 #include <dt-bindings/clock/qcom,ipq5210-gcc.h>
+#include <dt-bindings/interconnect/qcom,ipq5210.h>
 #include <dt-bindings/reset/qcom,ipq5210-gcc.h>
 
 #include "clk-alpha-pll.h"
@@ -2606,6 +2608,16 @@ static const struct qcom_reset_map gcc_ipq5210_resets[] = {
 	[GCC_UNIPHY2_XPCS_ARES] = { 0x17070, 2 },
 };
 
+#define IPQ_APPS_ID			5210	/* some unique value */
+
+static const struct qcom_icc_hws_data icc_ipq5210_hws[] = {
+	{ MASTER_CNOC_PCIE0, SLAVE_CNOC_PCIE0, GCC_CNOC_PCIE0_1LANE_S_CLK },
+	{ MASTER_CNOC_PCIE1, SLAVE_CNOC_PCIE1, GCC_CNOC_PCIE1_2LANE_S_CLK },
+	{ MASTER_SNOC_PCIE0, SLAVE_SNOC_PCIE0, GCC_SNOC_PCIE0_AXI_M_CLK },
+	{ MASTER_SNOC_PCIE1, SLAVE_SNOC_PCIE1, GCC_SNOC_PCIE1_AXI_M_CLK },
+	{ MASTER_USB, SLAVE_USB, GCC_CNOC_USB_CLK },
+};
+
 static const struct of_device_id gcc_ipq5210_match_table[] = {
 	{ .compatible = "qcom,ipq5210-gcc" },
 	{ }
@@ -2634,6 +2646,9 @@ static const struct qcom_cc_desc gcc_ipq5210_desc = {
 	.num_resets = ARRAY_SIZE(gcc_ipq5210_resets),
 	.clk_hws = gcc_ipq5210_hws,
 	.num_clk_hws = ARRAY_SIZE(gcc_ipq5210_hws),
+	.icc_hws = icc_ipq5210_hws,
+	.num_icc_hws = ARRAY_SIZE(icc_ipq5210_hws),
+	.icc_first_node_id = IPQ_APPS_ID,
 };
 
 static int gcc_ipq5210_probe(struct platform_device *pdev)
@@ -2646,6 +2661,7 @@ static struct platform_driver gcc_ipq5210_driver = {
 	.driver = {
 		.name   = "qcom,gcc-ipq5210",
 		.of_match_table = gcc_ipq5210_match_table,
+		.sync_state = icc_sync_state,
 	},
 };
 

-- 
2.34.1

