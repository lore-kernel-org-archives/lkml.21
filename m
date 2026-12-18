Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587803;
	b=fKi+tN/1wOdMrmkE3qYo2RsUII1CKKVGk2dMTtPtFw+z/rzjQm5TNZQxVpIe78UWCyJ/
	 M51iNKXxeYwAJS66KZbCO1Csq9dfU0eKqi86izSaPQsjyzDRxSjoDnELz1hyoJa49ZYer
	 jkb0K08sDauc/MFRxlcHC3U6OflBEFnKMdI2fSaT7c0/FNGmc4YPJEkIml+QAwRXO8TQd
	 vYZmF5vnRcK0f1gMUVRxnkxl+3PZis7CxO2EtJRq/pagwVDHKt2mIpjXOhD7Y1DNJPhqm
	 RDChHB9sdwFETsShePpR3KS7tbCQLSfb0xi6BxYnd6qzJJT9r3nn10bCsM+a9Eov3vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587803;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=axGLWmtidPhO3L+75bMr1aFJDxlJul/pLSoRq58+U1g=;
	b=ozCA53QFEpy1mNGHUZ0Ca2hWUpKMtFESsVNmnOH6h08lWiwdgG5wrvNyLPYMX3bytj4S
	 4TfKPLBPD1wpRRfBtmWPoeBWc5MjZUKfc7H5mq2fsHPxhmC78s5t0qnsJRRQViaqNapVN
	 nOXPqWq0ww5qhttYrH9W5sxYrRvhbvzZALDZLXz1xDMwN4x6FJ99lDZ7x4eyU/lQVHW9n
	 gMWVoEy8cH3COgKProhUl48uqig65gApfDhVElzWndn7gDrQuflmCMFvsAAUVYSeGfYzx
	 uP0dRqgp2tu63yzh3N8/SFkImtz/UpQrIxprGcV1TlKlpxROg0OiKlxa0AAhS9b07VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZFX5ydEx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FfuCbSHs;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5629D606A692
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:56:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5629D606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZFX5ydEx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FfuCbSHs
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QD2h2015948
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:56:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	axGLWmtidPhO3L+75bMr1aFJDxlJul/pLSoRq58+U1g=; b=ZFX5ydEx95NY8U3h
	xc5Kl4cQt7hil3hw+wf9sqX5ImmhDKiCbDjNaWMU3ux8n0qeaPcyNa1sLdE0aIZi
	LtsCtFLMBnv0X9F1gJdmPbTNXEeOGcT8USxvOGrK/dPtERIqjyJljo/pv9N+61/l
	xzMacJYdWjRbIoHSXWIPzqKSPOv/aJ9AFxrVAZBeCTMdqNz58/0fLU6+MB3CFgz6
	UNT825wFHNPHJCMrW0z06RRusqby+i4VsYQXaCXPeWM4S3xOcKzBqH2YQ8jB5LrI
	Qt+p00lluu7KnNc/FGXVcJrgp8q/9hQctPALtAclOJfqJuynmOZA9EHdGn/PBaP0
	lN1oFw==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7ab2h3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:56:42 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f20fbb4420so7396475ad.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 01:56:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587801; x=1798192601; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=axGLWmtidPhO3L+75bMr1aFJDxlJul/pLSoRq58+U1g=;
        b=FfuCbSHsXpJ0naxCuCW67THASvc5toUSsj30ZWwN2iTVqth+1GriLZ/Rijlb4j55qv
         WCFrKUmzBBxkdOr8NaEaEniVBaLL2vbBJ94yBZ3jaSeQfC5K0IHGDihYGIgv7hMxKydG
         eGLZjfopgaRMJkC7Qk+uPKjDMTL8NjOv7U7QexWnAETzYCXG7cEYcZ6kFV6FsWwPPZyl
         ABQ9bx5BuWWgrK3VMG9EPijyPxmauPRubeuJ2FoqJ6XLKsWDV9amjK9D5HoYYeLj2fnl
         lElfI3uWh0gez5VUkmcV2jlaTF106Rv9Jnf22sAXk4XXetmFsPgMYD8sn3+Yg/cTudez
         FVOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587801; x=1798192601;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=axGLWmtidPhO3L+75bMr1aFJDxlJul/pLSoRq58+U1g=;
        b=WTDVZXSmvIoouQGP5VzmEL1F3TD39EPyz1/fonZOqmW3N9Ku5QKefiFsauuomYMwaH
         H6A9jfM+rlPSevo3S2nyc/5IvO3knTebY9b1H0x2QDHWqAjCDfLdmTOCZzV6UTR4zZZj
         aGNrx+ybKwOBscUb0vOCIehZ9VnAlxRDWIVtZb8TN38brdSBUl7A+99l5/lhyWb4EsKR
         egp8hjykKq4I1BYdBUobNVW4LBAU9n9bXaCWUpv/n7r4zoCVp7MWjivax90K/RMIa+hi
         Ra6rl73d8Qa8UzGT8IWXBXg2/pIDFneqJq0MjhoIdb4D2QlXvHXXvWWjd+kLu5TZc8/Y
         CFCA==
X-Forwarded-Encrypted: i=1; AL+hErH3lm07MYUmPhv9Z2SlGoGMF+zJQutA+zUqLUmunB2l3t39C9ANK0iTHxyLwWoEY+em8W/KjXuICFD4Ino=@vger.kernel.org
X-Gm-Message-State: AB4q+uGzIsSbDZqR7CPFR7AO64GUacZTY4sNE4W02j5vpI002dzGdyNP
	y7oynibjcy2v8I/3OpX+k6a9VUgMoUXy8Pl9U3yLyPfVFHBDMnO4Nmydpq6QiuQ3HiEr/U+kYb/
	IjaY5zEbgnTy3ZeE/WVJqzacuhSLnTxU3T4x/m6Yz6O6Ee97yjGpzaTo704NeVnS/guo=
X-Gm-Gg: AZFdTZeKC+QdpWe2XlYnVp9k2yUMjmFnEqdS+76dcdib+H2Pxdz5ELp/0zGqc8Gy/P8
	RyKpD0fmV1zssf64/mMZqRf313ZEbgkkHCoNaZ8hH7iUvqbuYEwSEzC1Qdjyb9vRpRm/ZjuUs7w
	fSpp+I3op/1ukYJmhY3dsGt8XUa92pC6QdocVRHTLIkJ/xol5+W2fMxaWLLgms9mJOoXwvgD960
	H7J6e2sF0aUO28+dsqdRz974YrHjIJAFNjYeL0Y2bhUdmIWt2bMDyel6SPesl0WFn+fbrfZmZ4B
	kLfncMr0MObi3U/OyNhcXyExWURRF0uMv0jxiAkfi5WSBTM/4mIkxrFP3nMntE76NEscuGC+v2y
	97poIrlpXl9liKsU71berwEG+9dlZ9ZsSbxNT7l//eTWFxVkHKFkfYfpfGDvQ7BxSA08H99Yiyt
	cU7jTxEqFkHLeS
X-Received: by 2002:a17:902:ce08:b0:2f5:331f:f60f with SMTP id d9443c01a7336-2f53b454cf6mr42288515ad.17.1797587801163;
        Fri, 18 Dec 2026 01:56:41 -0800 (PST)
X-Received: by 2002:a17:902:ce08:b0:2f5:331f:f60f with SMTP id d9443c01a7336-2f53b454cf6mr42288215ad.17.1797587800646;
        Fri, 18 Dec 2026 01:56:40 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f52901d98fsm66469815ad.14.2026.12.18.01.56.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:56:40 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:25:47 +0530
Subject: [PATCH net-next v6 04/10] net: stmmac: qcom-ethqos: convert
 ethqos_rgmii_macro_init() to void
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
Message-Id: <20261218-shikra_ethernet-v6-4-c0f7e076b0b3@oss.qualcomm.com>
References: <20261218-shikra_ethernet-v6-0-c0f7e076b0b3@oss.qualcomm.com>
In-Reply-To: <20261218-shikra_ethernet-v6-0-c0f7e076b0b3@oss.qualcomm.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andrew Davis <afd@ti.com>,
        Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797587759; l=1924;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=h8iKXwGfP4z+zw3C5X6I1w9ChDSEwoK8RxfNrBe96t8=;
 b=+RVvc3LtDXptJ2P2LQr6tUS+SJL7uHmQrS0q5pg7x8FZ8ae4KDRRcFDhM/jVZE8Ymy3ej2dGF
 Pq1bSCyP/jlBYSz4OjCqYsX1X0SudubWHrxbe7yKg+/jLKtrzRPja6l
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b25035a cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=P-IC7800AAAA:8 a=EUspDBNiAAAA:8 a=Vjzh3eGJV6Wj_RHhdNYA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22 a=d3PnA9EDa4IxuAV0gXij:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX1LaIQujvZCel
 tafEKnHDVrwxblOv4sz85RufeutllyxZCN0WIRWkFSz8myTan9kGXprINrTFOxYtU4Iv/VjvsyE
 8bIufNXQno3fyZAt4L85X3SR8O2nU10=
X-Proofpoint-GUID: h5P4Dqlxuau9C0ERsP1QCOsTP6u3H247
X-Proofpoint-ORIG-GUID: h5P4Dqlxuau9C0ERsP1QCOsTP6u3H247
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX5pppcRgmHsF/
 vc6bEJY8ikC7JxbQdRs+hIb6q07qDLbDgPBT2xIb3DJejS1uNM4nmxq1ptjV07R3sQyEbFqPYDa
 u6OyIsbxXd0ZYoJDFeUy0QrWpwndJalC5tK7Ns8ZT2+H8NOFKxkoygL+HpA3QkU7W3+F2bBSdok
 pj7dt+ZcZm66/6VNx8g+EzQggcYNdJRHokfd/NVFZBSkcZEh1EEDTKbLFewQZlYuRIYZXmQ0SLy
 DLtJG8X7stBwDs0gqhyVvz3GDtplFiKXC/3MmN+p65+LOu3SnBKEI9oI4jij1kKYOqHVVqQODv4
 2TuN0akOAnpLhVPjxqjry3f5bkfXUOeDPY8j0ibv77Z2cy2jj1gp11Ur50rdDMAR2iEuSDaoCZP
 l/f2RqNv6xdGjuT1M4SYUSJOoIbWnswOoc6UVsKJJAhgthu9OcByFFJIdHXXfpbN4dlUNqI27g+
 OVv54L6CnhZTNgVeNdQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180039

The return value is never checked by its sole caller and the speed
validation duplicates a check higher up the call stack.  Convert to
void and remove the dead code.

Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Acked-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index d24509a4b4d7..f2428f0467bb 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -411,9 +411,8 @@ static int ethqos_dll_configure(struct qcom_ethqos *ethqos)
 	return 0;
 }
 
-static int ethqos_rgmii_macro_init(struct qcom_ethqos *ethqos, int speed)
+static void ethqos_rgmii_macro_init(struct qcom_ethqos *ethqos, int speed)
 {
-	struct device *dev = &ethqos->pdev->dev;
 	unsigned int prg_rclk_dly, loopback;
 	unsigned int phase_shift;
 
@@ -424,11 +423,6 @@ static int ethqos_rgmii_macro_init(struct qcom_ethqos *ethqos, int speed)
 	/* Select RGMII, write 0 to interface select */
 	rgmii_clrmask(ethqos, RGMII_CONFIG_INTF_SEL, RGMII_IO_MACRO_CONFIG);
 
-	if (speed != SPEED_1000 && speed != SPEED_100 && speed != SPEED_10) {
-		dev_err(dev, "Invalid speed %d\n", speed);
-		return -EINVAL;
-	}
-
 	rgmii_setmask(ethqos, RGMII_CONFIG_DDR_MODE, RGMII_IO_MACRO_CONFIG);
 
 	if (speed == SPEED_1000) {
@@ -519,8 +513,6 @@ static int ethqos_rgmii_macro_init(struct qcom_ethqos *ethqos, int speed)
 
 	rgmii_updatel(ethqos, RGMII_CONFIG_LOOPBACK_EN, loopback,
 		      RGMII_IO_MACRO_CONFIG);
-
-	return 0;
 }
 
 static void ethqos_fix_mac_speed_rgmii(void *bsp_priv,

-- 
2.34.1

