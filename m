Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796806860;
	b=BQpja8kcnbCVoLKS0u19dh9sqAYBlr9R1yKHuAE17U/EfRIj4tZnORmwOftO00VYb8Kr
	 +FsHfFRo4yoH8TW3LFVdPtLU3XGegYHnXVd1n6hhDu1t0OhD62fRJN/zibTY1V79ihViN
	 f2kwIEDcBOtM+5zDyHFyr+vZ8E7QVf2EhrMYvcHyuENPv1vLQZhiUMpQqPNSpHL/hU29U
	 fT52kZbkNeqnvf8cuLJ7W/Phr89pICMFyGINBB09Vdv+O+9QpOhKgwabyyPQPA9KAo/9r
	 hluE2fUg/aR54kKhyybAF5EYkRmznZBzX1OgEk8EsOz1BLYMcJNb9aAax3GClO5D+0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806860;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZtrfsCS2kCSzoZG4RtH5cD+mYQVZOwWDeniH2aDoLZY=;
	b=3k2UKd/n8wc5vjfO/M0iwP3leHPOwQXJWGCSwGwspw/MAiYmIAH0kDVUIMOa64Vf9Dz4
	 n4lZVDvURKHHYR3dEjPcGJqQ/h2tUlPnThR4R6GZQo5miDsp/oewu1mLFWHTuYWFVTej9
	 YTPqSgJMHTZEMRI33/jVBz/4HaCLpycHhtAf0TmLtav/jx8w/QuCSl0et1ccDDOJI4aMh
	 xKKnj18DUUlMQN8UyydI87K5syINmXZkvvo2iDabcqVJyB2uevKRqOLrCBLrhfcOgKHA5
	 tmVbfrmaCe1zBHTiXYLU/+54CKMDdtJ8j89iGDgTSFhgmaPCgNcmLGUb28wGpXbtBMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FcPQ0lfr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=feH4CLhp;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67C25606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 09:01:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67C25606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FcPQ0lfr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=feH4CLhp
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aGUW1467327
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 09:00:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZtrfsCS2kCSzoZG4RtH5cD+mYQVZOwWDeniH2aDoLZY=; b=FcPQ0lfrtdAL24Aq
	Dqfx8AF7BFxlXV/Xb1fTSO+bvF5iiivWa30iButFUyqwRqMpUGhs4nNDAm1F7AQI
	ksgER5Cz9WP/lPNXw9jolMMMTGWOJ3FTr7iJpmP9W5K+d2h15JymPGPUguL04STi
	WtJ62p/KEDK4PhSVjeiEgFH6f/b9cztrFBz/15m69AkB3lUtw/z6SWVi2+NF/zEG
	eYoizQQYciz072jSWcnJuUe5CALzksnIdbiZzksU1SUJLj3B/18o+LZs2ylKGkxV
	nsnxZuoFyqULvSldw4rEvTMZFRPGOdrLa90l8zWKSj/wmEH674lFfb4qvTykSvcz
	PpsLUQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jererajbm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 09:00:59 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f3fd180b58so7959755ad.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 01:00:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796806859; x=1797411659; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZtrfsCS2kCSzoZG4RtH5cD+mYQVZOwWDeniH2aDoLZY=;
        b=feH4CLhpJvUuLId5z3VGP8wqs1aS48HTr6T5t6L0pIFZVlJYdbWQjP8AecfMxxM2mR
         D5GKS0NaUZYmTxjw55gWZuPwKiN6T7J9WHRt+HwbL7ECoCeR2QoH+DBQi7lDWNpj5bKf
         wYPhMALZL9w2c8CmaelZxCljwJixXLJSO3UMor8IZvzSkZyIOcccSPZ8HZF30S5Z6AES
         8gK2LZ+uiybHPtk7b1Vcei5TJpg3tRFdK95h3mYwTmrMroc0mSTj8v1L71mtEZeXUouD
         f8q2UvymcXXLs56eMFlbHbTqnF1QV1qhP5s8TX8eTx3LaEWzATrVC7r5gc34qiPGPuHy
         qe6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796806859; x=1797411659;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZtrfsCS2kCSzoZG4RtH5cD+mYQVZOwWDeniH2aDoLZY=;
        b=sci8creVWWgnqIQz8dS7G2uBELEuRWwIBjAVfEBM18FixLhsu1uxfjDI3zAwCdsvoj
         Gi3rg2kGuqSOGecxlk3TJMC9mRwovKtxmRJjZnHQmgTund+tKob/I8o7kSxrz5TZPE2z
         8sYomOZvr0vSkzI4FCIR6SfCvtIJVs4zGvVozxE941BrkLqC/TUA+FpE95FMH3kYFCpx
         x9Ucl/KHevsAmFVe2ozxsVHrrP7E8TVE2IQ+5TAWeDF/wglt1c6XwUrqycjJ4Jw7qMSJ
         eXdYucf3MZrPu5rx9DUQN/aiIrDcpAsEDY/62NdOg3HJEHZTYaHDAC2X+WCMkrR2OvOf
         R+4g==
X-Forwarded-Encrypted: i=1; AL+hErHpUuW6gnWfXroYw7NUM2TZoc3zZSePD71G1PHosaTSq9E6q2ej3AwdLloyge20OAbkncCEkbnl0YDgtIk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHH2BdAlXAyz56jwY8wihgo2kARHf/TQPf9p8JzuJVKv6w2J4Qt
	rlIk8XHULgLmkoKaiS/jUa2lwrtxvomQesHjuN8nWGW/U2WtImeklQsUmIfr4Ucd0slb5Zlu912
	QPrQDrPsZzPzTjapdYpsXV0LD2de3BaOHwFMvsl8rB5zjmS3JgOaNeumTF07X63n/yEw=
X-Gm-Gg: AZFdTZct+m0wCGhgabMlDs+1Xo5Mi+zDac/6RnsMit1E0NaozQCaKlr4NjijSkBKMCo
	sb2xvcGvUzu4KoQir4U0Rj+K7FrXJNQmEXAqztop7+vYPCFXPHe4nXx7q3QN7h+I+UiJm4W49Wg
	eiPvOWEGhg/9fJmxgUTRqTgkOMXDbJcf6DRgznjT79Oa8P1U3uyf2KMrt4Hj7IzxzETE/S6tdoL
	vshKbp3WpGze2XpwHnqwAGJZk75zkbAssC9sKZIGebwMxxFw5WmMH8sDtjc40riBemIWh0Hpb6O
	p0tlWW/6JKYqM9LHw1u2JbMFBccDorSDVCSohnt+LK0z/yTckkkVkiZ4CkLk34adrR63u3Tpbr/
	2DfjPv98pq3MxMDwmllnfw7PgpeYvDhiABfKZCVw/Xqo9FvBIFezxsyD+gk6ITga8rjfUBRg82H
	92
X-Received: by 2002:a17:903:985:b0:2ed:f9c:3e5b with SMTP id d9443c01a7336-2f42c53a0c7mr21091025ad.52.1796806858919;
        Wed, 09 Dec 2026 01:00:58 -0800 (PST)
X-Received: by 2002:a17:903:985:b0:2ed:f9c:3e5b with SMTP id d9443c01a7336-2f42c53a0c7mr21090635ad.52.1796806858433;
        Wed, 09 Dec 2026 01:00:58 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5932sm11963775ad.12.2026.12.09.01.00.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:00:57 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 14:29:34 +0530
Subject: [PATCH v7 11/11] phy: qualcomm: qmp-combo: Fix error propagation
 in qmp_combo_dp_power_on()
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
Message-Id: <20261209-glymur-phy-v3-v7-11-f4fbde8755a0@oss.qualcomm.com>
References: <20261209-glymur-phy-v3-v7-0-f4fbde8755a0@oss.qualcomm.com>
In-Reply-To: <20261209-glymur-phy-v3-v7-0-f4fbde8755a0@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Bjorn Andersson <quic_bjorande@quicinc.com>,
        Johan Hovold <johan+linaro@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Nabige Aala <nabige.aala@oss.qualcomm.com>,
        Jeff Roach <jeff.roach0@gmail.com>, Luke Macken <luke@phorex.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796806791; l=1753;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=ooOLxcsIy/zKtIeC3wnQ/bPNpzzPP2k7rsFz2aQ9xrY=;
 b=GwkqMbw7nonOKBuxmVYaMPP21o3yLd/eaX3oVK4K15IVzhysw1z5D5rB7SjDdA2plGKNRYEgN
 XHQTJdct0qCBDEazoAtwHiwf+vNkK7P3mbZiw8KoIAplK8E4WyYr/F8
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfXwGllDI2aKu50
 rx5YyAHsHgPWIPTW8Kcdmx94i3Ln07CjAtrvViCRC3zs4lUP95lMO1iVcTqswaCHqAsR4x0V0yA
 GTCjH99YYghamVtWQmt9VnKI9+KRqFLC39MtjPHttHHuGTUeKACbr2rpLAuneaWGJ+mIULM1g9A
 3/RfzyT3BYyrXHP7bn4XNoCVtgdwM/HUkSEc9REOPyXTTof60Y2z0tdB5B2qffzNkuBjV113LHT
 s1VToa6mSp1ShlHBNXHwWKv/Rqc4vFG1PvfmI8DrFZi7BTXdcfNBnmAU4p4I+f0/3Y1Clg7pTK0
 0u8vU+b4R1MTPaQENIX+X5UoC0TSitEO9wMNV2T0fkM/iMJEr93cwGt2lauWQ7mHi3bYAjHa7kC
 LIVf8u27yV/NVdtD/x5/Gl7RpC+CDTAiNIRDzAqL8nuKPWU0fB3qt4YbAET3Oq0fAj6kQFUrb9W
 WUZpt2NAF0WjCrIHXRw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfX7UCXtBqOsdu5
 XcvFI2XL60A80e3A9chFXXDDBXo16coLqzlZ5RU92peRYnn1bumkBbkJDWuSxA3Pk4nYfhjM1Zb
 4NK1iaXXfsP+CXz7nIU2ijrahvg1zC8=
X-Proofpoint-ORIG-GUID: GwzIt63AMbkCufc7nuMyDxDtLVHtWll4
X-Authority-Analysis: v=2.4 cv=Nt1E4MdJ c=1 sm=1 tr=0 ts=6b1918cb cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8 a=uxOsGGhB1PPybffeXOwA:9
 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-GUID: GwzIt63AMbkCufc7nuMyDxDtLVHtWll4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0 adultscore=0
 spamscore=0 clxscore=1015 bulkscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090032

The configure_dp_phy() callback can return an error (e.g. -ETIMEDOUT on
PLL lock failure), but qmp_combo_dp_power_on() was ignoring the return
value and always returning 0.

Capture the return value, skip setting dp_powered_on on failure, and
propagate the error to the caller.

Fixes: 3ade3ede57a00 ("phy: qcom-qmp-combo: separate USB and DP power-on ops")
Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Tested-by: Jeff Roach <jeff.roach0@gmail.com> # HP OmniBook X 16 (Mahua)
Tested-by: Luke Macken <luke@phorex.org>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index c3ea5f55e944..0ffd7cc74e58 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -4421,8 +4421,9 @@ static int qmp_combo_dp_power_on(struct phy *phy)
 	const struct qmp_phy_cfg *cfg = qmp->cfg;
 	void __iomem *tx = qmp->dp_tx;
 	void __iomem *tx2 = qmp->dp_tx2;
+	int ret;
 
-	mutex_lock(&qmp->phy_mutex);
+	guard(mutex)(&qmp->phy_mutex);
 
 	qmp_combo_dp_serdes_init(qmp);
 
@@ -4433,12 +4434,14 @@ static int qmp_combo_dp_power_on(struct phy *phy)
 	cfg->configure_dp_tx(qmp);
 
 	/* Configure link rate, swing, etc. */
-	cfg->configure_dp_phy(qmp);
+	ret = cfg->configure_dp_phy(qmp);
+	if (ret) {
+		dev_err(qmp->dev, "DP PHY configuration failed: %d\n", ret);
+		return ret;
+	}
 
 	qmp->dp_powered_on = true;
 
-	mutex_unlock(&qmp->phy_mutex);
-
 	return 0;
 }
 

-- 
2.34.1

