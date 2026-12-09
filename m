Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828003;
	b=hIOv4+CrnS9rZ43VzKcbYoCbFmqX+47i2XQIZeRuDOK6POuRm9rfwoXsnQwH3Rr2afRc
	 caNUUHzrZ/urpm81pykfSB+4DiZJmJu10UGk5ep7HIAZAXiystoFFrTH4mJQ0XYz5LdNK
	 pIzn5ZmqUCwNrTxop9NbcC5CPnheYL3Xu15bzqYW9r9hfjB5w79Gy2WmkRrUNOp0gFW6g
	 bqRpqmBDBgOwseXviPk4tVyyVmKV1ilcjaq08f9yqlg2jkk0HLMpXx2aDXcdO6rybMhVV
	 YkhguZ5OTLg3gbrJN6UoSa96xbWcMsTeSc09briB8JuCFD+5yRR9j330lws7eh5vjTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828003;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3EXDgg96K7xHQVC/WAF9tccMuWl5p5TC0Ik9ADWbPA0=;
	b=X+tdpv4xprXHuYHtntGRfyiMsdV+VzuJ1LNs2wW0gtQ5DN3EKLyfUnIuFhTG9r6Ti8hc
	 Am74cEDM5vHx2nrgP7ds2p6kg6sgasFa8LFJNwOojCeqwLmXdq/nWn2uitQQvz1XDpLFD
	 zPj0gil7HoPIMKHLKfcZPOburlMeCMtZD3tc9Fsf6hKmot0coKToHu3eWaBtkmw65Xo2n
	 I2wF+/eVM31nFgZnnX8xJeF6yoPAg280FvhIt+Rk8dr8IewPiCZZjHPk3aT/mXvdgf1yJ
	 a/LGILf/GMtMOD6s8UCluTDgCuEfyY51Ou3xLmSDBlRTY2qLnahaiF8iKgD0bvxni2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="PMJAQGG/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QJ9CBaci;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59B8E60A6F74
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:53:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59B8E60A6F74
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PMJAQGG/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QJ9CBaci
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASUia3665891
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 14:53:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3EXDgg96K7xHQVC/WAF9tccMuWl5p5TC0Ik9ADWbPA0=; b=PMJAQGG/038glHzL
	vofFVabVDnVrBP/xZgeGI0avpkzEq/sn2dWaaYpdON0LbuE5uryGFM/KofT6jIiR
	809DHcY9/eTjhJnWwJyCso7LSKSX5uncp8m7y2/PkFal6yOCP9D+u/xfjD6hy/fc
	Gsux5QWpDVao7UHe9dq0wuOQ2I06l+bLGPF0H5Yuhyzdj7ZjjC9VNcEWZ/2CNYTl
	wjgBUZLwUtZm++ydZOA+Uy2tHl0X+J42fnHMQsZ6RFji9MB1rxAmrTjnWFegxpH/
	L9Ie9R00YK7WtHc+sXXxCQWws0BKccMHmQKF2uFexnJrsfGxdYuO1W+TRp+G7QKU
	fbnVow==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9ab55k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 14:53:22 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5364f562140so20568851cf.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 06:53:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796828001; x=1797432801; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3EXDgg96K7xHQVC/WAF9tccMuWl5p5TC0Ik9ADWbPA0=;
        b=QJ9CBacignHXQ1uR1eZyRgn7qlmeelUU+iwDycaA/mkc8f0aDCI69jCyjV1f+VIOyW
         q7oFBHSNQZX8xyz18hfXunuMHVd/o1dncsGmTPb3AvkyPNTzbxH7xNaiBMQKDcWeNOOh
         sxtNEsToHWdDoDLXQvRvw3FGjGShdWvnKk1XqHkLihS/FZMP7hDKGyPOPEVSRPoIyQLy
         WXcuwul8XtN0wJ4yv+3xpGhYwCkM+wpxqqt4TDf7BbysoeObHaL+xu75QiY4AaTO+PAU
         Sd7OiL6axyprmyLO7ikpDWE9n5GwSZXeuG269WKBtPilNw+oXnpG+zqK5LhZAXhJAVhH
         628Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828001; x=1797432801;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3EXDgg96K7xHQVC/WAF9tccMuWl5p5TC0Ik9ADWbPA0=;
        b=GlHbNwyxDYtaM2ktXhN7/3sCQL6iLyFCIWY/7+G1ALmcW3MQOQdiKdawe+i7fmy0dh
         799CaysGmYKJ3th5QmHrGnwiN70DXx0t8hhydrqPAwubl8IXqFNLwWl5MkQNILASKu/N
         Zh93yDHMADK0P9mXG5oFlC5/CjQGdIzAkEng02FK4jf7J2upFqoYo71m9OixSirScCxf
         qOlCFQkyaSJuO0tmOYaEqveHdeOQVjAa5TP0WZ62SCRe3Lr1d0vzT8YFRIXK5rZ+J8U/
         9FFXJ9vP7kD3G0JZ+PX5ydIuKtHZpsUfbMyQTo6nue6BY65ofIilWDOWNB7X7WyaX132
         Et3Q==
X-Forwarded-Encrypted: i=1; AL+hErEIdGviAQxYKvfgjL1yTxaSkTJw7ReCzy1iude4B0zXpf1JO/H6zjC0Xhf1wj9GWCTmQarl55Y05pdR2Q4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/8yMAY06m0Zmxdm0ZKYy9pac5rISGGqmu8Bc6sBmjeFFK6lvx2
	F6nhdz+CQ1c/PfYlCG6W/tIwqr906i+QB/E6ZWxcSxk2hs1Leupc6/Hb1LIyxnM1E6XR/lOlKei
	nWT3O7TyaAquUBb/Wjy+O3Y1Yo2ZfUskJ4pr4gpjZTpfkp9WegYAVTv6SqKP+Gfc+a1w=
X-Gm-Gg: AZFdTZe5CPAu20/dfQ7mtU6SuFuVCc62VkocTfmPo++/uGGEHgi9g6rpoXPrxl8/D0w
	a+5EI1UMl3SVmAj0M9ypU/Y/6fUMIJq76zYIEsGkf7CDsOR1xOLj5MWQmQhoaypvwuuGnjJzzSf
	yqAjOmq2c2qV5ogaPWiIdkMA9Qk18DsDUxhuMdzL0x/A+f29qTTelqo7O2+JYyAsnKKZoVIWtWZ
	pBUOLRuq3IkRqrNw6xxvXzcgmKGIQbzvjYB0ZqGStRZuxPJeSnH75vHw/+rRjWfsT+qoUIxg7Li
	rX7GXhf3EEoJaquLQE88GCaN2kGgeY1VKN6pE9zDs8eYH0zF7mLWnCX9eakfQLnTY+DkdPPywag
	8Q2v4ELVKtHtT72pOr9bfqkN8rK9YQo7qBAZXh0N87Vkt2VN9KD283VJQ8hPasrBNR1u2cY+NQF
	RteCIlzGKDaxOPeSBl4aPBLN6Bh93O4XvpeMrU8UG3paY/17Tx1TZoJg5iUid83zPkpRif2fx7q
	m6g1Xps+FUhnYuy9I27K7jVLFV1
X-Received: by 2002:a05:622a:2510:b0:55c:ee88:4c78 with SMTP id d75a77b69052e-55e6772b954mr90734511cf.0.1796828001255;
        Wed, 09 Dec 2026 06:53:21 -0800 (PST)
X-Received: by 2002:a05:622a:2510:b0:55c:ee88:4c78 with SMTP id d75a77b69052e-55e6772b954mr90733961cf.0.1796828000675;
        Wed, 09 Dec 2026 06:53:20 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:34e1:94a5:f7e3:6faa])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11d10704sm39616375e9.15.2026.12.09.06.53.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:53:20 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 15:53:15 +0100
Subject: [PATCH v8 1/8] i2c: qcom-cci: Free the interrupt before disabling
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
Message-Id: <20261209-cci-imp-v8-1-4f8457a4e6d3@oss.qualcomm.com>
References: <20261209-cci-imp-v8-0-4f8457a4e6d3@oss.qualcomm.com>
In-Reply-To: <20261209-cci-imp-v8-0-4f8457a4e6d3@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b196b62 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=SmTTk8eswA-OvbwBaLIA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: zaLCannTJUiW6MGgWI2hKD-9n_SDGNcL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfX1X1VNNQ5wYop
 lCmjbNMYxQ1jU+kUP3oEibiLqJzW3ZGRzaE6+hKlqVtKdwSNdhM6CnktrJl/6yg4303cpQ7UWnI
 qSSslei7blc2ZzxhzoWStCUz/VnF1LEtW0rkpearL3UILsSCtPl/dpxkwdXxtVzqL3hvkNL+Pjm
 fdmBRb1LkE+Tr24VxOJR9+Qvf8xWatsi3nVBH76hnGgiQupYuZ0BXBhg3DIsraOac2rieC/XRlV
 UxsMnEL+xDMIpnJrDD4Sc9TKHYHkJGOhfCc7lLnpFukNsSn2USeE+4Rzytj8GhXJ4uDsfRDpf45
 P4e2r8DrAEQuhe0y/ul1EKWydvHCKEu1W3hooYTb4ykTh7Ua6PQCJDgZc57KASloxv4Wwu3M6S/
 lMCPIoELMdC57XvsDrj01Qm5y9oUphgCDnNbWKjhssOYKFMYkbHn6E4PWUz3qKRjep1k7igRwMc
 07908uCalpfM2u+tR6g==
X-Proofpoint-GUID: zaLCannTJUiW6MGgWI2hKD-9n_SDGNcL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfX2N6BdqDmn9nu
 vsFyUsnWXLJOA/Q6MZX7c+Q3KteU89xsohCaqm4Pftq6H/hLI9E/UgTuvspOtdcooWkXevI/mUB
 iEeusuYNNt+qJ5aaoz5V/nZPFrYgaEY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090056

Once devm_request_irq() has succeeded, cci_isr() can run until devres
releases the interrupt, which only happens after cci_probe() has
returned. The error unwind disables the CCI clocks before that, so an
interrupt landing in that window makes the handler access unclocked
registers.

Release the interrupt in the unwind, before the clocks are disabled.

Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-cci.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
index 476526b099c3504243fb5c9ee2031a68b8acc02c..5d12624f0aa279280422d3104299a483cef64ce8 100644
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

