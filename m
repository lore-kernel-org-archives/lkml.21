Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797960071;
	b=jZHkr0ozb4s14BSUlCaE3fxXCaZYvBugnhrfsolgw2Gz6jBBdi2C4KftFoBOEf8V6/js
	 aKhxL+cOEcy9Tq2L83sk5uvuIDM0LQYqMcwE5aJ1Kq2eUimfHQ580NjKMfrKNO72Ao+d/
	 Q6QKOQOEJaDyTmDrywEqN9hrsLYg68uAxJa52CpLCug8JxfxcrMjElR/YwDhs1NLG6QIE
	 ruWAtN5YTHmfy6qYyO0BYpd3ZP7rFWO3HgX6+5v8Y48BnaNZJTUTWxI20dNdLcuHWiOPV
	 aeUCxeE4Qgjc6Mo3lM7RJgCfvfuzvq9amd0W1Y8dsiga1q3HEv7cgYM7SgulTYxhNTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797960071;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JNnPNYb0o8MA4RvIZDjjbt0bbiH5PXJyj0+gDCCvHIk=;
	b=n2DJetviE1voDspLLVmIygPBgdv9/qiZTdCNMBKiy74BlDie6K8n+zNcAB/M4fjNJi4h
	 zt6URtcSHiK2znpgvl9fqPzStdoRYCGXMm40KrqvF2tPBQDIPgZn/2KaFfrdqXbDEaXsH
	 fGES9oJkSKo9dcI3A+aYUNnI4Fyinb80+OCJilKg3c8+QM1bkcBUtIFIy1Mv+KIM4E0Yi
	 /nWQZiUo2k8MyEt6W0PztdZ+7fpuz4IuW6OXmEMktHt4oBdR/Qm+F1Ie4tU4FcLlZn8vX
	 SnvVvg6qyCQaCedo9rUftUOw2+rXihYmFnUGlt8LgxgQF0Qx2D/Gi18fpGKSRvqhQhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EWiWX+nM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VR+rgJNZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FBAE606A6A2
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 17:21:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FBAE606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EWiWX+nM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VR+rgJNZ
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMH56nT1076354
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 17:21:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JNnPNYb0o8MA4RvIZDjjbt0bbiH5PXJyj0+gDCCvHIk=; b=EWiWX+nMakiZJ9QS
	P4+tjHo4udk8zLdAlGn7OX1HnRIBjBMZsAMdRrN85yAohapIRJWyx8o/agfe97TG
	AtFRnQCV5qjtlSjt/PFVNvDGGhEVCpo7FTX08ov34gdcj0dMy14JkgsdfzzycjM7
	JIK8o2lHkXfMygfjb/yF/T+3ckTEkO7O97LiW5kycCzX3CCqSoSzzYJPtRjWwSLJ
	wCaVWVJ2+CYB6cbvIA8oqstA/xSPG0J6ym/NH8Kkv9ktSaPCbfLjWxB6X6/ARe/M
	J0ER9L5c3qtJx13pPQt377d8/0S3Kk++Rl/C0bQzAtimWvTAzKzifW79T5HRJYFm
	W4nUlg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqr0ds9cy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 17:21:08 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b58410c467so1214118a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 09:21:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797960068; x=1798564868; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JNnPNYb0o8MA4RvIZDjjbt0bbiH5PXJyj0+gDCCvHIk=;
        b=VR+rgJNZVsX79bbUfI11LE/mezCohpZzjmC1f3spoHn36bognNEOviuAXx9q2Nve/Y
         +DiT1RJygMIwLxXYwz42wLSLnqzkQe1GuZrzqSBTXMkboeSa6KOUCLZF6DyHrV/pLTUv
         uN9wj3XDsYAKxpy+ugN7AX8F6FE7lyGCwQfPQ+8GA/2YrgX8fuxAI3nCXN6qK3gpW0ri
         nW/VPTrBgp+Ne1N8HH7IcRfTwBf67ApJ2jM5QIg4wGS9jrwci7NcmxmboZRtFy/FddJm
         MtarQvMUZKaV4+r1Yy500qpYqFfVGcGL3QNHP7J9E8hIzJnycS6yHD5PIC78rJ7tAFIz
         A8Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797960068; x=1798564868;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JNnPNYb0o8MA4RvIZDjjbt0bbiH5PXJyj0+gDCCvHIk=;
        b=N9iQryZJBDCCBARfOnxWVE6Q5vMwQHqJw7dKk4w9yVafGrlWnLQ1/tQlQOSJasFmE1
         sx6X/wxgjU8gOFm2mmqNpDsgtX7/M/J1vMCENSTckONLcZCI5VdblHEeaoyP/77rv69t
         UKJFwznVRPGrT63JS+Rlh3yHzQFec66xSVabExuTwwSMaeJ0Ft1Rt3t48mLxXvr+Kd3b
         SivB8XYbi74u+JUzxHJWfGjMaRFgnu/fzAZqTLQcRGFRTWJhSceUUMzn1DlBTxlxD3vj
         uEur3mfqryfB0bLVxHLbQFemE12GpeoTPTO1eTFmr0wLYTERfXME+yfjKHJlL1NQm96x
         guPA==
X-Forwarded-Encrypted: i=1; AL+hErG5ABYm5Itzl2lnRGPHdX9359ke739H/T4sOjzOHx9b4Qpuw/RrBStrhwcK+CCdv2p5pivInTfiPIPO41w=@vger.kernel.org
X-Gm-Message-State: AB4q+uHeSnqd2anBWgV7GHS+a3jrOZoG+PJqU3zlDBL4orDI7MBoqWyu
	wpe4Ha3ztBeKV/1pH0g2Jf7eVBbYsjxgwcUfiXgTEXMYOlYKW3uFZE7ZvqxHbmapptk1DY2KpOI
	DnANMYEVlTO6mQMRD/HDB+BboEU85eqz4ZwVQh6xM0moqk+yWssDhTVtWHcsQmuxxNv4=
X-Gm-Gg: AZFdTZfeDq62Pc9yk8h/imSPN60sUBWnxo7aXoNMPjdSY223YJtcgR1ekVpkT5/8HI/
	+IN7TcEmKY9BLZ9adnWOwX1548uw08Gohr4tTv0yjrh51bCq2KxIvB4jWOrAa6Qzp7MEo2A/+r3
	WBszEcGHtY/Cf/QwGraXWSX0aooIhdOg3LRuBVNgqvKzKm1Ypyil3Zck42MULxyIUxnM7Oi9ayQ
	m5089dBICkDZ4ll95JPGNWC5v15pF7qQuY1P+yJPXoCS18tHqT78II8z8wnZW9vVmfgFAg9mu06
	JvTbsWEoswZyRBSYXO6v3cuCb2Orj1jMe3AzyYDkuOYt/g3jaSXSH/TL4KBiDKvy+9KJwRhEOqU
	BEnJd/vNa3nyfYLGqxWSkiH9zBGVi4J2GwhmyxloS458nGP8alSwk3T5XSG6C0pqZ1UfQI5ni6N
	wvi8a8URnuoQXqxg==
X-Received: by 2002:a17:90a:ae15:b0:3b9:b9e6:9915 with SMTP id 98e67ed59e1d1-3bbbb7d5402mr1872355a91.54.1797960067666;
        Tue, 22 Dec 2026 09:21:07 -0800 (PST)
X-Received: by 2002:a17:90a:ae15:b0:3b9:b9e6:9915 with SMTP id 98e67ed59e1d1-3bbbb7d5402mr1872311a91.54.1797960067016;
        Tue, 22 Dec 2026 09:21:07 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6afbecfesm14187433a91.17.2026.12.22.09.20.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:21:06 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 22:49:49 +0530
Subject: [PATCH RFC net-next v2 03/11] net: pcs: xpcs: separate platform
 data from device identity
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
Message-Id: <20261222-qcom_xpcs_nord_emac-v2-3-8c0578d96f8a@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797960026; l=2125;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=ezvSNGbK5oVVKlDsFCBkCR9VkFIj0YPQZ/pArX7EMUs=;
 b=qjyD97E0nCqssaz66qHpbqs0GQG+0qqo6zsKNflFjdRT+lsUJs/u8riZWQkUwq+AZVAbchfql
 EUteK/kMpxUBA5DBays21S23nVTtz/eM+/uncQqnevn8C2QxJznea6A
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-GUID: gAPaC5BMTY2k2dv4aAWiEAupo6xYqzfD
X-Authority-Analysis: v=2.4 cv=Lq0HWXdc c=1 sm=1 tr=0 ts=6b2ab184 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=6CRklW3AbHPCHm2wk4YA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: gAPaC5BMTY2k2dv4aAWiEAupo6xYqzfD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA1MyBTYWx0ZWRfX3bctl8GxJMJ3
 eB+8eNPc+pEzhaU/WNVOPmGyai9HKt0FS6/xVqVnoDJdGfuGiRP+8q5fGHGhh8CJmmLZpfjj39F
 /RNOPUBP3NeIVMXnfvC1z45+u8GZuW8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA1MyBTYWx0ZWRfX741rldd7BG6q
 DlXWj2OriHI2+yUksGsixVNX85o0db+vGncP3mr95uZxIIRkxguj3W14zg0A1V1hbFHmhw05v+7
 MaI5hRBWvj6ZWI99WnDMgaU8hNR3suM60xvCV/Rv24GwqPsKxp+sQYqGFqzq14hlkyWGIj6wY3o
 rECCTtogg29iGLHLWarlZHo+/VL+VLXQFIEhMv5qfn6dsJ0yzuGFXfa8FAgXQ8wCY6vJw6+FPoO
 jwUnjFrmkHer1rf6BLuEdBpP5fDE4tYhP2lEVNIGkSHi667SxWIeh7W63Z3sPABqy702rO/eb1N
 tWIh40kyhtJrYaCSoE4OZ7F63TaxXOO0LvB+x+X7OR7R5EPJ65w1M4ghF18ZSCXdimgHHMzE+ID
 1A0iuFbjUxfmDtpj+8LaE2edyW4jB4tfA0qASUxQbwFOYjO4IY1mjXidOYDH8bDMU0AOgHqtPJq
 m9n/mqL0kXuwq3ivaHA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_05,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 malwarescore=0 phishscore=0 impostorscore=0
 lowpriorityscore=0 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220053

Allow platform XPCS drivers to provide platform-specific flags
separately from the PCS and PMA device identity.

The Qualcomm XPCS driver will use this to select Clause 37 USXGMII
instead of the existing Clause 73 implementation.

Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
 drivers/net/pcs/pcs-xpcs.c | 10 ++++++----
 drivers/net/pcs/pcs-xpcs.h | 10 +++++++++-
 2 files changed, 15 insertions(+), 5 deletions(-)

diff --git a/drivers/net/pcs/pcs-xpcs.c b/drivers/net/pcs/pcs-xpcs.c
index 34307fe689a7..3ecba4c57a9a 100644
--- a/drivers/net/pcs/pcs-xpcs.c
+++ b/drivers/net/pcs/pcs-xpcs.c
@@ -1597,14 +1597,16 @@ static void xpcs_clear_clks(struct dw_xpcs *xpcs)
 
 static int xpcs_init_id(struct dw_xpcs *xpcs)
 {
-	const struct dw_xpcs_info *info;
+	const struct dw_xpcs_platform_data *pdata;
 
-	info = dev_get_platdata(&xpcs->mdiodev->dev);
-	if (!info) {
+	pdata = dev_get_platdata(&xpcs->mdiodev->dev);
+	if (!pdata) {
 		xpcs->info.pcs = DW_XPCS_ID_NATIVE;
 		xpcs->info.pma = DW_XPCS_PMA_ID_NATIVE;
+		xpcs->flags = 0;
 	} else {
-		xpcs->info = *info;
+		xpcs->info = pdata->info;
+		xpcs->flags = pdata->flags;
 	}
 
 	return xpcs_identify(xpcs);
diff --git a/drivers/net/pcs/pcs-xpcs.h b/drivers/net/pcs/pcs-xpcs.h
index 929fa238445e..bd99de569833 100644
--- a/drivers/net/pcs/pcs-xpcs.h
+++ b/drivers/net/pcs/pcs-xpcs.h
@@ -94,8 +94,15 @@
 #define DW_VR_MII_DIG_CTRL2_TX_POL_INV		BIT(4)
 #define DW_VR_MII_DIG_CTRL2_RX_POL_INV		BIT(0)
 
+struct dw_xpcs_platform_data {
+	struct dw_xpcs_info info;
+	unsigned long flags;
+};
+
 #define DW_XPCS_INFO_DECLARE(_name, _pcs, _pma)				\
-	static const struct dw_xpcs_info _name = { .pcs = _pcs, .pma = _pma }
+	static const struct dw_xpcs_platform_data _name = {		\
+		.info = { .pcs = _pcs, .pma = _pma },			\
+	}
 
 struct dw_xpcs_desc;
 
@@ -107,6 +114,7 @@ enum dw_xpcs_clock {
 
 struct dw_xpcs {
 	struct dw_xpcs_info info;
+	unsigned long flags;
 	const struct dw_xpcs_desc *desc;
 	struct mdio_device *mdiodev;
 	struct clk_bulk_data clks[DW_XPCS_NUM_CLKS];

-- 
2.34.1

