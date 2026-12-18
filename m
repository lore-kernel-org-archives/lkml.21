Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588677;
	b=A2Lyd1Jpf9oQ/vS8qc2VbrFlUJwChwo/7ximYyEr/ZCkK/WPq8paFFP2irC7GowOQMoU
	 epKkJZjyQwYSwjpLIxNcCrObzM6EgSFKLjqRaB/p0KUcVeEBJzh9xa5VYpdSluXv5Y5KL
	 CUwUUVcB6xZsDpN8lhJA+a/5uiOOGfNlxGhYHmv1MLuG71BoTlZsHQRXhBaliYer96XaO
	 cdanzae97l1yIfgoS9ukG1Uq/kAq1ldnzQhDJhmzt8GhLpiHd+j1OZukKfVyZKuOX1ooU
	 V5lkfjjXEx752niRTtfGW3NNiGJC2DYSwx5c2C4bNSwCdvLTAzWcs2G/VzYKZF1M4Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588677;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=UmvB/N9L+YH11/H7na/q6Khsl8IqI9uE33FPmqkQ94w=;
	b=2dCRZbwIl9rpXN9sFnpJJOtZ9UKtOica9cn+zx7c7lwC+wwYHVp26WVPlcES10PH2p9z
	 0c+AAMfTVBftlTx9N9opULq2bcZDrJEtSlRKaBZX6ROcQSuSG0FC5PlYked3OVT8f4z6j
	 7jsLICXOoJn+QRHLUoo1Lu8zqgVDCpamobq1DZ3ug1Tmow/8kWfaBKskMVte9BgGo/Ykl
	 GChEoLLmMEICsFRJhE7943UWSU+zflmZwFhqMdU+8y9IbdR+rTVdJSG5gp3wI8oCF3SjD
	 56lluBKGzvF21jtMzMQ8FlP+C/o+qb0qzc8ttvJObB8OeuBkBEZub099sS6fomevgTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k6uK9AME;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bGrOEZXP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB2AB606A69B
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:11:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB2AB606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k6uK9AME;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bGrOEZXP
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q75e479544
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:11:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UmvB/N9L+YH11/H7na/q6Khsl8IqI9uE33FPmqkQ94w=; b=k6uK9AMEmxKadwI7
	ygqdJZadI3wU1Hkvc9RVN3jmXUguV+tZ+efTumP1Bz1joIBHO1UuZtyNdGYVhzxB
	2A7WFngFkiuqVPpwfXuaVJd+6nuMrWwCVpu5/zsHMUOWF7fHqXRTOVbbyfuezAuF
	cUR2uvC4b/nhp33Ojv7+Oeomz179E8Pt9BBJYdHAEHZJC/3OF/UcW/FQqHdEMD6E
	EwHKKULcN7By/ODwwE/oWut0FJ3NVev0Z2tdE385CqJt3JAG9yyOMieVJXp6rOf0
	B8pz3KLyX7B1FT8+Q2vpKnb85BR0SLY+IYAGt6Pohujq2LEjDh1CxZ2UZlt7C5vz
	T/2mLA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hb4y4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:11:10 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-948d83322f6so308009285a.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:11:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588670; x=1798193470; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UmvB/N9L+YH11/H7na/q6Khsl8IqI9uE33FPmqkQ94w=;
        b=bGrOEZXPV7nsy+eHuNH+C77HEjxdoK7dB1NmDB7342gVmowsQ1IIY76+1TJrmBtLKq
         6O7Kz8ksFGsdN0EAcmjCdjgKb+UaGxfnym+O9NuQ2CRrddVnTdkV8zRI88neVjZ2pzgf
         NkyMors5gwQKDER6GQIq6nY3pW4SVYiI63pqfagqZ0OxLWdyaHjEuXwpviDr0Q0GQt8g
         ln+IULsiaD9rVl1O2QJVjjeTiHRw43Cfs3HT9ge43s/nn+ca3hbK/FM4mU25A6g9kGyy
         TfmhPrXlAxZc13VBsRcm1lmMcUdoigtrgtTiF18dyVunupkAiSgaN3db99xqhxpYosn2
         7N5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588670; x=1798193470;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UmvB/N9L+YH11/H7na/q6Khsl8IqI9uE33FPmqkQ94w=;
        b=WoImcOteGJeWh88sk71lBgHP/Ue+4OG4GqEPZ7mTcz/O5QDcs2SFWG6qcfSM1ooYpu
         9W5+BL1cIEzx18dkTymua3dfs/GjirFkVUZmi+gbcNR20mp7VD7Evo0XdQxNS2ATHcHw
         IyxOi71wS7mCRC4KGPpjSMmyemdOJerE6tvoTPCJEG4J/vEFgHyq/jbR4eE2JFltDc6S
         9huNHEXUW911UkYKX7Na3ShNpLcRAlKlyuKzM3Y9nfaTyjjYbZ0TG3ezfU91RAXFmzAZ
         yVS2YQF1sqDCI6bD2HOsP/F2F/XOGCyya2iiOStHcB06CwnWpg8WwzRVuhx9X2YkYaeB
         i/0w==
X-Forwarded-Encrypted: i=1; AL+hErETJv3pVOuf9cpU6vPMfb3ULvkorRJ6HO1xKh1V3xCQpBF9SSnltnVtGHrQ14v9+FQ2gJYK9/BhYMOogGM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOBNlJ/up35+4AuhaIy1H2NpU/iGpX79wDNmKkKwSZQrIgVSoN
	8fkWphMzCKN4md+BYD3qdM3MFtl1izg8gwIgQifpeNr1LuVn6Y394hY9S7O9jOZSWxKFY2v8HGg
	0Hv4A+05kyZ3JVmMLRJZSGE1Hiu6CFNibtrADkr82+aAAFOjicr1A5glQLUjTe5K6WC78DWpE3G
	eqZkHJ
X-Gm-Gg: AZFdTZeZAuDDlwyipYsVnxmJj2hwQJfPzsMCHxcpbUJHsYd15yR2W4aksETpjTs6Wg3
	1/ixnjCqyGXTrTV6yoONs75+eh+VDOXFPdbkx0DsUh5U6/ikooXdFNeTO5CHcYB0+8LW68gcJWd
	TCgjWurObB9Xgm3pyCXyoVJj7LGWzPZo8MCh/0CK+udaBs/Zwhvh7I3h6R+7EEXx2cPnaNpHxus
	DIl0AHzbwblgpRXzsmA67zK+6NuygjUvueJ0BDb2j2uUTZKEc21TYC8G4u2nQwNM5mAI/WJ8V17
	6OvX0C0N2iLJzmCKC5A4tCKOihMY7RXfjOhcjZTYFIZDLFXI4kY9MvRSAXpJ6lwzXXPOboqCs0Y
	t9/PC34qG1zt14R/Ruu7r5erRwlhk9I2NR2haqN+7QtdNyih5uhJf1YML79iG9AIAt7gzFNidMZ
	glZz0UQwiganatWRyqvFuPbve5rKejRd81usp3iYk3uIyvXx3vmoq03Qts8BBLprTcrnWpPUMgL
	2bbvu9wrd4mdnS/zDhgows/PF7VP6qJGzipjgc=
X-Received: by 2002:a05:620a:a18c:20b0:949:7c8c:54dd with SMTP id af79cd13be357-94f1326d6dcmr627893185a.59.1797588669760;
        Fri, 18 Dec 2026 02:11:09 -0800 (PST)
X-Received: by 2002:a05:620a:a18c:20b0:949:7c8c:54dd with SMTP id af79cd13be357-94f1326d6dcmr627888985a.59.1797588669159;
        Fri, 18 Dec 2026 02:11:09 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:1de7:174e:8f08:d5c7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb8a17sm240636425e9.5.2026.12.18.02.11.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:11:08 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:11:05 +0100
Subject: [PATCH v10 2/9] i2c: qcom-cci: Free the interrupt before disabling
 the clocks on probe error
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
Message-Id: <20261218-cci-imp-v10-2-a84394fc76ee@oss.qualcomm.com>
References: <20261218-cci-imp-v10-0-a84394fc76ee@oss.qualcomm.com>
In-Reply-To: <20261218-cci-imp-v10-0-a84394fc76ee@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Wolfram Sang <wsa@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Todor Tomov <todor.too@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Guangshuo Li <lgs201920130244@gmail.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX8NdARkF3BFzK
 gvMHCIIeivcWXMCfOGyzpd/VS6tABgj4rZlRPQnPgUVedUq6BnxgH5MPblwkgnWM3QVHcbEQykN
 892JwS9O93JutEugxUXTxPi4HnOpPhAlPDXhbJ1UTHPu0qedJ0hcGZR1ITVAUzd6cOHgeNyQaeC
 VKDmd7H3IuIKprGp4OJj0chGxUXBiyhcxt8I1i7zxgAV7jsK++89SV4wor0PnN48MjHqN7B/Vqf
 VUuNF6KnMuNZNKmk1eAXW3xCoEPMLMUQwNm/PT4wDSh/2+7CD1Xk4FCgyW6/RWfsc8OyGFDoUZk
 uAr+Zr1l5NYQjTmToMWhHGUHcoE1obhKYk6AZi//D9o78kXVvYZjX3+Oh/kYjipQ2ysWgLNTpaR
 YYoYnXF6qvtmZ4uLaiqIY//KWaW66G21sZkq5uAWYkYzBRlCqJAX7FxWfbpLe9dtCL+pncBZzP+
 3SGT4Gj6CYMs1FfOdPw==
X-Proofpoint-ORIG-GUID: UDxyUqyuL5uEqYPO7a73WMq2EZZ5X-tP
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b2506be cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=SmTTk8eswA-OvbwBaLIA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfXz3xjL5Q5FEaR
 9XOotEaHwNM/zMdk9n42lONDdjhihnimdXcyyGr+QBPZdB1E+snT/9hBnSQTGGUm+rmL8WvxD8A
 yBLdoEOcy1jUY+It2R21OD17tFGMqmU=
X-Proofpoint-GUID: UDxyUqyuL5uEqYPO7a73WMq2EZZ5X-tP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180040

Once devm_request_irq() has succeeded, cci_isr() can run until devres
releases the interrupt, which only happens after cci_probe() has
returned. The error unwind disables the CCI clocks before that, so an
interrupt landing in that window makes the handler access unclocked
registers.

The disable_irq() that used to cover this window was removed when the
probe error path and cci_remove() started relying on devres alone.

Release the interrupt in the unwind, before the clocks are disabled.

Fixes: f0285c286bca ("i2c: qcom-cci: Remove overcautious disable_irq() calls")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-cci.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
index 9f6d5c3a28e59df6d206d599a71b9c60f678c2a6..8e1b669cae6458f93b8a4512823a6325e3d01c94 100644
--- a/drivers/i2c/busses/i2c-qcom-cci.c
+++ b/drivers/i2c/busses/i2c-qcom-cci.c
@@ -779,12 +779,12 @@ static int cci_probe(struct platform_device *pdev)
 
 	ret = cci_reset(cci);
 	if (ret < 0)
-		goto disable_clocks;
+		goto free_irq;
 
 	pm_runtime_set_autosuspend_delay(dev, MSEC_PER_SEC);
 	ret = devm_pm_runtime_set_active_enabled(dev);
 	if (ret)
-		goto disable_clocks;
+		goto free_irq;
 
 	pm_runtime_use_autosuspend(dev);
 
@@ -805,6 +805,9 @@ static int cci_probe(struct platform_device *pdev)
 		if (cci->master[i].cci)
 			i2c_del_adapter(&cci->master[i].adap);
 	}
+free_irq:
+	/* Keep the handler off the hardware once the clocks are gone */
+	devm_free_irq(dev, cci->irq, cci);
 disable_clocks:
 	cci_disable_clocks(cci);
 

-- 
2.34.1

