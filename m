Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797960131;
	b=lR3wFqihYto2PWTdJlSw2iwUh7+HGHK7dctX74cwevJWaQ057NAX7DWcNsrrmK0UMUlr
	 gVndbilH9p7QQRUtNr8aaGWrkvRXcrjmvglYlKl8MVmu39wzHZWOpUevgJ3T190IMKmOJ
	 oz3mLAkeIrstTpMqXXQD1Zi7t2uUQKcd/i6wlqnaEfd79q4Ke7kEYAfvw9gB1SzZcb46E
	 0lrFWnee9cxA7hqvqlGVUP2gXh8RgokI2UFs+C2Yms0jnNskgUeouP9XJhF3nY4UWdizM
	 Gog6mlgIzx8L0xvwkbIEbYhRdzRuWuM4JE7QUno6ng06TuAWbF4LPHtpeoLxnSAIWiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797960131;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tJKwGWq7qapVLgCqBG3D+GCdraKz1DEufezyac3+Q0g=;
	b=hKEIJXcMVr9MIprxFThptxhoe+RflnEqoMC58cyvuNuKe3VAFbUlOVxEDbEiInu8Qx1r
	 VhNRH02ykd/NAwDCaYO/OajON1r5WGYj85cHTtbIm3gYqYjlyE8o5oBl2rSLEqwdIxSA2
	 hY7JoAifCWZLq8VtAOYDQzE91dVpGboMF9avSOk9lxQxD+XBcDFZwHI4daowVtFo/p3TW
	 gQi9UYaQY01ZI7GuUCOEM+id4TrcKC2md3hrrsFQbCUHtctnIV5nX6dR8tDpUKSwi0SEL
	 cdBaTmzTC+vJgRCFw1kT72X4AYbnlMXIzIj5PqruFrn0GFd8zNdNomuijBrKTxSeXlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VhmTs3dy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CZYOYoIB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 080D5606A338
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 17:22:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 080D5606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VhmTs3dy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CZYOYoIB
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMH4BMV191876
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 17:22:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tJKwGWq7qapVLgCqBG3D+GCdraKz1DEufezyac3+Q0g=; b=VhmTs3dy+Owgd0xs
	V4kdGTjYWHARYZer2qYh0sm9Spr+IQvphHi60wD2+PD/cLmcy3WKX+f0bXznCZRu
	S3tnC2ekMBKw4WwBAdyVflUIaOYRc+rnXF3EqezidU9Z3SjjEkCboLxABCh/gdAO
	bxwucJJTgSRu598SXDFuGSCiEcq3STpZy9ALmaDslzGae2zQvGQ2/XEF1tCdsZ/2
	9v4l37MWFwnoYHrR/X0dTCY6X7vXgzE14qttyyK/SZYdKx+gN7cFQPDKa5Q/L5Ll
	of5qK3p72TfTyI9Hp1/d0u8bjnC2h0c5hV5B4x81gdf5zksmI/0LCu62iJGjFqju
	P7ijAQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpww1g5t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 17:22:09 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b41b099809so879369a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 09:22:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797960129; x=1798564929; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tJKwGWq7qapVLgCqBG3D+GCdraKz1DEufezyac3+Q0g=;
        b=CZYOYoIBsJAuHROQv3cEDqeAS0NWMr/IsqVlUaDvJObd64GolizR290xMJ1r7iijd2
         zG2agHulrXgfdJ4GrrxSnzb65VBISISdMFpGqMlsf0c5n6mObTnmGMMpg/5SKcfcA0Id
         PdG1CWpPHl3MwaaBc7V1V0E8uj9Gx52I+hi22CCkVNimhT/na3H+fLdOdN3A+0WGbEj0
         dh4sqVewQRN0ENteZuoKTh+RBquQ0CRNlZ0L1CHNePXsL+uUyRuXAiy4dvB4IqJ8xSAf
         2rR5oT+fqjK6yHFzahTWgjavA5Sh7nkSeuNb20/owOMY4UjYbxWSJwgpAqexX9zFE7yo
         Cc2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797960129; x=1798564929;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tJKwGWq7qapVLgCqBG3D+GCdraKz1DEufezyac3+Q0g=;
        b=v6HtA5tPFT6iUhOxv+K88muN8DLlEd4zlxqQ1jTGxpKYjvuqVsTkiIdOUxCaXM6Wjd
         FDhNBpyKGT8nJGcnXLDpdfUUNrIEialWWzTCMWM2ZiH5cEA90yT0cKhBF41Bv0PhSSEx
         Gq2F0FqsYMsjFL5P7X5AsmXeJyrhOUPJbvKq6xSmbRwZUe+DF25Ppb38oZmHnR8BAMnk
         EmKJv3SNVi32ZZQz5MsEulFqQCScioZ6H6LRMLT02Ek/iT+5kIB1ipiJLkl9vuERnl2d
         1JrlejP/YZ4Cg0EjDFwlpPklz5PkvIJmOvZHF2lcZDbBVAxBc/eGYimRGPE45P1JiRKW
         /axw==
X-Forwarded-Encrypted: i=1; AL+hErFYzztsVR2ac3Ko8rZcoSVTZtURCHO69COxpimkixLEwT6ErnvEyOPYLOIoilHzhhkSrzaFd41WTUfUjGg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvf4/dDRVAkpMA9vE28gA4Fv9M8dseuy84d6Lr9EE+yKKqcjmP
	GffjS/CMWcFx7w3cBwiKphNVens/VLzbC3sjVDASmQx/BzziYA0n2+zWnDYeMNfaHBWJAsQ/uqj
	50Cm1NEwdViT+7X18fkKRBMcPI2hQTtuIVuhc1Xfurm0qUCwaEH7NWyVD/NC0dZVtyYc=
X-Gm-Gg: AZFdTZeQBcVmWU+zdWeuT56O31uekBWmAIXs18dYoneW7g8pelxpVgtGwWm5pKb1ByC
	L5Gmf+/iVzcSoEIEgYGzXAI1JEpuOxM7iQmuumWIALd4ODDDSZFvU4YapHwl6JODBRD0dAk/2lx
	Y8G37Q3H8TD1EUh/Xtih6/antEIBWAsvqSLnLLifpBXhR/fErcO2i5/pY+JAOqCB+bswABZzHVO
	5e62Ay+4z1OL2Deresnl45AR9nsYFiExX5e8W7Yx8waRCOwN34vt/NvfaXdEuhWC8UqQApPdplN
	LvwRyNLp5kFuVN/lbxSPvMF8ajVKDR2qzBlMJrJexJPeMUjwdnfDCVDcgkm8JtATU/Qby0P9IwK
	vSEQ5zUvPcTMNBrEwMibxSvQKga3dt8iyFk3/69j0qWcShCLOBF4rHL7GILMU92LEiByixyGKiF
	LcUVtd1zFkwbgkwA==
X-Received: by 2002:a17:90a:d00c:b0:3bb:8e3c:38c with SMTP id 98e67ed59e1d1-3bbbb9da8b6mr2644731a91.57.1797960128901;
        Tue, 22 Dec 2026 09:22:08 -0800 (PST)
X-Received: by 2002:a17:90a:d00c:b0:3bb:8e3c:38c with SMTP id 98e67ed59e1d1-3bbbb9da8b6mr2644687a91.57.1797960128381;
        Tue, 22 Dec 2026 09:22:08 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6afbecfesm14187433a91.17.2026.12.22.09.21.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:22:08 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 22:49:55 +0530
Subject: [PATCH RFC net-next v2 09/11] net: stmmac: qcom-ethqos: Support
 external XPCS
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
Message-Id: <20261222-qcom_xpcs_nord_emac-v2-9-8c0578d96f8a@oss.qualcomm.com>
References: <20261222-qcom_xpcs_nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com>
In-Reply-To: <20261222-qcom_xpcs_nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Serge Semin <fancer.lancer@gmail.com>, Andrew Lunn <andrew@lunn.ch>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Eric Dumazet <edumazet@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
        Eric Dumazet <edumazet@kernel.org>
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>,
        Jitendra Vegiraju <jitendra.vegiraju@broadcom.com>,
        linux-rockchip@lists.infradead.org,
        bcm-kernel-feedback-list@broadcom.com,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797960026; l=2577;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=KN31fQSRCfE+n9MfOjXYZGvgt83cuEiNbiVt+tF31RQ=;
 b=vMgzdQELF52g9E8ud+F5cbVFkVaM7IRNHPdoFwB4DYSuUGppTmr7HyIc1+bgGVrRGigMeUUr2
 S2dYCJl5s4sDnxZjB/HtAHI3swfO2m0SZb/T3NApVBu+Cx4DjJ7/rjf
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Authority-Analysis: v=2.4 cv=PZxqFShd c=1 sm=1 tr=0 ts=6b2ab1c1 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=FcZ8Y1R_wLkId1s34sQA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: 6q9niCvFBD9UIzGJR6BP0GDjxXpOI-T8
X-Proofpoint-ORIG-GUID: 6q9niCvFBD9UIzGJR6BP0GDjxXpOI-T8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA1MyBTYWx0ZWRfX1OgbBbkCTLrZ
 a/xHF6WPY4KMDhrvVB82QPUUsWcCJMr3PXgTMUgkj4jTcqT/Epdl0w5377CX6u/445Uq1EG0DkC
 GgQo7Rz7CZsauNDjOINmN6gRd6t9Hck=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA1MyBTYWx0ZWRfX/w/OQwTl+IyC
 /YHPeh7vIkbxwufKMV/ilsdrwNGuZrCGA6aR/ThGgt2oYsGa07YSC1oCJi/hA5st5RCnrdPWsik
 6YAp+qDC/Udoi9UwHsRrbOqQUryZEDiKARQIYXv8Ll23CM+DKYC2L80oEVSIaVfLqAV9+8pnzk6
 aWUdXOhDFGduOqbDim4FtCekF7IovhcjQLbVNHLIlmF+ux3kxizqwoXkLx0I5Ir/LU0diEXLnLC
 N0HJhl1so83Pxg7UsGYiGbnPMm1WMPntpKII+s9wgeFiykqus624GtOafSJKUiWOBM/By+RLFLY
 RQtATL6nrsO8OZNnWEEZFPMOVriERjlyj1hSeC/OiVnSrOIsENGdj2GpmDsMXChvSJPKeHDT6S5
 8gD5TzGEMsR4LP33bF/3ejMQL5XZ4kZSWeH/t4xM3hn8aZoccz4MaXGU28jPIVAUz0Fdek8IxXt
 7bbeL4xUsiRjIAi5qsA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_05,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220053

Add support for an external XPCS, following the Intel stmmac glue
driver.

Resolve pcs-handle in the PCS initialization callback and create the
XPCS with xpcs_create_fwnode(). Destroy it through the matching exit
callback and return the phylink PCS from select_pcs().

Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
 .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    | 45 ++++++++++++++++++++++
 1 file changed, 45 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index d24509a4b4d7..a5f0be3dbfd1 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -5,9 +5,11 @@
 #include <linux/of.h>
 #include <linux/of_net.h>
 #include <linux/platform_device.h>
+#include <linux/pcs/pcs-xpcs.h>
 #include <linux/pm_domain.h>
 #include <linux/phy.h>
 #include <linux/phy/phy.h>
+#include <linux/property.h>
 
 #include "stmmac.h"
 #include "stmmac_platform.h"
@@ -869,6 +871,43 @@ static int ethqos_scmi_setup(struct qcom_ethqos *ethqos,
 	return 0;
 }
 
+static int qcom_ethqos_pcs_init(struct stmmac_priv *priv)
+{
+	struct fwnode_handle *pcsnode;
+	struct dw_xpcs *xpcs;
+
+	pcsnode = fwnode_find_reference(dev_fwnode(priv->device),
+					"pcs-handle", 0);
+	if (IS_ERR(pcsnode))
+		return PTR_ERR(pcsnode);
+
+	xpcs = xpcs_create_fwnode(pcsnode);
+	fwnode_handle_put(pcsnode);
+	if (IS_ERR(xpcs))
+		return PTR_ERR(xpcs);
+
+	priv->hw->xpcs = xpcs;
+	return 0;
+}
+
+static void qcom_ethqos_pcs_exit(struct stmmac_priv *priv)
+{
+	if (!priv->hw->xpcs)
+		return;
+
+	xpcs_destroy(priv->hw->xpcs);
+	priv->hw->xpcs = NULL;
+}
+
+static struct phylink_pcs *
+qcom_ethqos_select_pcs(struct stmmac_priv *priv, phy_interface_t interface)
+{
+	if (!priv->hw->xpcs)
+		return NULL;
+
+	return xpcs_to_phylink_pcs(priv->hw->xpcs);
+}
+
 static int qcom_ethqos_probe(struct platform_device *pdev)
 {
 	struct device_node *np = pdev->dev.of_node;
@@ -956,6 +995,12 @@ static int qcom_ethqos_probe(struct platform_device *pdev)
 	for (i = 1; i < plat_dat->tx_queues_to_use; i++)
 		plat_dat->tx_queues_cfg[i].tbs_en = 1;
 
+	if (fwnode_property_present(dev_fwnode(dev), "pcs-handle")) {
+		plat_dat->pcs_init = qcom_ethqos_pcs_init;
+		plat_dat->pcs_exit = qcom_ethqos_pcs_exit;
+		plat_dat->select_pcs = qcom_ethqos_select_pcs;
+	}
+
 	return devm_stmmac_pltfr_probe(pdev, plat_dat, &stmmac_res);
 }
 

-- 
2.34.1

