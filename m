Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906028;
	b=15uVuJ7jWHaouTH/lup2HQGAJdNH6f0fMtJsThS5MNKSSebds0ClvpvPwOhQgtwevh1S
	 snfK5+zfOjX40MFRo2AUI68fIe6VjU+bepU9lXxpkRmPxORuVvoJ3GlklYuFeEtGnm0nP
	 JYl+KN3Z8q66oTjTueCVCAehP5DMPuNE7BGmBoQDLiATRPFwRIs0y95hddlqiPWo9gy++
	 gOfI1DhfERlHZtlNE8br0v6Y9LsQGdUh+K7C2ynWCck8Y01VcRkkSgtFb4GF/Zj7oy9vN
	 k7x+aZ3sm3Uy7qg+1WED5ZOYpSAfBAzAK6BXdvBWSqfIzozGMoj/rZvUh+3hx8D/pKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906028;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ZhnDRg3R0qerT2Rrfm98gnDSHNNsW0sjoI2JWud0Xbk=;
	b=KzOfYyapU0K6vP6t8WeiaHZYRfuPqaZjDZUyFmPrYhHf1OeM6VZDTPRqELrHLfbWIofc
	 Zp0fmWDrswEdqrplk4RvvAhqgx5MFz8cDssRoBXnuRpTGWBdkj+OucZ+EXYfSgmuMYrVS
	 Rje0iXT/7GQsRMtUNGHCKeKACKX4fZck/CZw0pLTXck7nTTrnpLWd6yaKf1cp8+tS0Sbt
	 gxdIo4UxxlsP9DG1xguqx0MCax3pJKSRLvlMvaIZffEBk1u9wqOF7Q8y/hzobYR7I6ETf
	 nV9kuCW3pjnlUUA+G/VqIoqSGWOdHDait7GRE3SXPzvtqYk9O81kdch5eDPxeAnX0yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DavYUY4F;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j+UOrRvW;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F251A606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:33:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F251A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DavYUY4F;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j+UOrRvW
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7J6EP3177979
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:33:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZhnDRg3R0qerT2Rrfm98gnDSHNNsW0sjoI2JWud0Xbk=; b=DavYUY4FSrQslKA1
	ttyVEC8gkp+02RoEkefB5GMXw51hQkooycHX5gqQx89NcXK1sMfkTMsUTCXNgl7c
	S3ixfhjm2cuugl2WMtqtQAB+gSseU3uFhHtNRaw+B3hsX6itcipCVRPPTBXXrZJS
	Z6c68kt0oxyRdrt61JKRl4dzpp3tXdu2eSypiB8Er7Q5jxFnD5CuaY+QPz0ow7Gt
	6bfxWV1fbLG6TPwaP3LD6qohB02Z3Cn9IJEp3iR6F5+DbQlF34VTu7HgpgfIHdm2
	/d03HDb737k0srnHPHoILDapsUukU8nhJOfEt2eakvy1+kcVKvtnUxHmDWbWbj8o
	EU1aMA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqk8h48g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:33:47 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55e521df962so7182901cf.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 04:33:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796906026; x=1797510826; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZhnDRg3R0qerT2Rrfm98gnDSHNNsW0sjoI2JWud0Xbk=;
        b=j+UOrRvWHLFME9VbU58hv6YIf3SLnBm9BJkE6mgTKANOtP2RuXaBJIE5201zIdbF3s
         QKLTE/Yl60RP83aChkJBFiyBPQw0Qf3R549Kd2IcS14tPfCPVOsvOVq71/a7sjMV4V/v
         ZwK9voo3mNGHa3evaezs+lZ+MqjkotJ3h7FD/2yIuqSw0PuN5I4PiN2AQ2sWzg5vXExH
         hhJwNi/3mko1HcIV63n3a5Kf66MqIqlM8PBxIjkKuhg/+5NClzYFJRCP2XkoGPL9MeCm
         hwjmy+6HErmOVazIYA81l34AQtQN9cw6qlpFCTEH0EiRrwF3E4ImS9CevuD4+d3x8P1W
         9pPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906026; x=1797510826;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZhnDRg3R0qerT2Rrfm98gnDSHNNsW0sjoI2JWud0Xbk=;
        b=cI7sCiWie2CTJK3vqLvw+N39LPdKzEOCyV6RSQiZiNTG065J0u7nEJrem8RTzqxtrE
         xICOprSwNUWtGFoZnWdPcrmZ6WG7CTr48uNYNbqOlKI9u6RMQF5xwkPP8Dxme/Pg1MIN
         aVJHbtfWgUaaTwdH2INMnQVeycR3uVdHigCLwke5SxdKnt47xQJLcjxySp2uB3Ff0WLp
         OCl/CgS5zgyYy/X/s+/VWHVf8ZB6vWgSdi6E9Gxy3PlFWt1n1OWEtDdGXS4EoI52LKVt
         vHvmG0ud6k+o9vJlzPAQVf+/WcwSAqp71FIrtPZHNU8u/x12Q8BFGbl3eaugSdMC0hjB
         8OBg==
X-Forwarded-Encrypted: i=1; AL+hErEhhbyw563s+x2LHXrS7MymfsDpRAHT/7mTDm/Z6HRSLRaHsS2Ex4lF0Rp6qLKo59KfDu+z4FAByzdaaWc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8vGlTgQdf0WBvpqIRKxu03baDU6Rwod8yJ5lNEPAsQeTQr2DqQ
	kuZxz7Umkb2gn554Fz6f6ixeIoBAXjYfk1hIUdH8nNzc5aFQxsgCY8bUpyvAtYDw6C8SI9DImdV
	HSWuNyooT2JGPj7IlV+vX5uYFPHXN3zT7SrMdzgqp1KgiHxCNkdb93dztOqRr0gtaw30=
X-Gm-Gg: AZFdTZfyc/olGWGibTVNAjriw+EniOmClATsPdc8T+OXwRx4cYkra6lCgrAIOYIR4jU
	jO+0CmFCQKwxi1QB1T+hlEEymu5Maxl04p+p/KOECyne4RWydX1wriDgYvUXIOYWMRkwEcTAsF+
	NMJmflJfQXunIVvRGSVfw1jxS4RETR9DBg1FzoszxvKMsP91TqpuOQJKIcLb+INApX38Twaz8b5
	hruuLVO2zxNWeZ9P4GOEATo2VixqRE+Zn7dPaGwYhjZ/sKu6xdqWQdncGw3XRqCywYOifoJfxDs
	BgEZOi6OPj5PJH5l+V/XgJ3yfICB18yNP0tvRFP9cwBhMAAsSSihIcXdc79D95DBOHKkLgEzGF2
	+7+MeX0CkNW/h1/CG/NJICoqRpd+ItsDycnQYm5h/jRyqLR4MOprW89Hhg06oSP+lcM8lUxL2p1
	4q7daBSephKrZZxUkSD8JsoYlR7R0CVrlwIo3caJlqwkLbf0rERHrsaMVdzIRnh8Mn7yyY34scs
	qSl3Hk/ZfDpYEtWXfCecyhKXNzd
X-Received: by 2002:a05:622a:514e:b0:55b:e0b6:f2ac with SMTP id d75a77b69052e-55e7d916e66mr86161431cf.9.1796906026160;
        Thu, 10 Dec 2026 04:33:46 -0800 (PST)
X-Received: by 2002:a05:622a:514e:b0:55b:e0b6:f2ac with SMTP id d75a77b69052e-55e7d916e66mr86161031cf.9.1796906025631;
        Thu, 10 Dec 2026 04:33:45 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:34e1:94a5:f7e3:6faa])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1be4dd2esm53704295e9.10.2026.12.10.04.33.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:33:44 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 13:33:41 +0100
Subject: [PATCH v9 1/7] i2c: qcom-cci: Free the interrupt before disabling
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
Message-Id: <20261210-cci-imp-v9-1-2c876d45ebe9@oss.qualcomm.com>
References: <20261210-cci-imp-v9-0-2c876d45ebe9@oss.qualcomm.com>
In-Reply-To: <20261210-cci-imp-v9-0-2c876d45ebe9@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Authority-Analysis: v=2.4 cv=UO1Ijyfy c=1 sm=1 tr=0 ts=6b1a9c2b cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=SmTTk8eswA-OvbwBaLIA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: VkVXN0lfBrNqiaR1LFo9iRf6oSDCX-hh
X-Proofpoint-ORIG-GUID: VkVXN0lfBrNqiaR1LFo9iRf6oSDCX-hh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0OSBTYWx0ZWRfXyHzlh2gabkXJ
 cry4E2AnQeijQTzViH8GxbsvYIA0XCMbDoksdsb/2RhBOk95exxyP+yq+wIq+NJaG4Yz6Waf/yn
 b30zsUVjMOe/0y9KUOz07OW+UGomIqC1OEB3+agBr5nwRb/Gy/RBxiDYZhh5ZBw6d9Q6c2Mo8fv
 Lc2tDgHEiAsChck3pPbsorutjTq632oY8gO3wklGfc9Jb/z9/8+yjWubaoWLjY1V/tvM5QfX9bs
 StSWgsxwNpQopULIIBoKZ6lPmwh1tJ/ds+2vTsvIFa/Jd+7OhwBTe/bG4kldN1YJKZFiJlDsnlN
 kOmrVae/lMNS8L3bT+wIvMperbsd/a+ypeTKuU6QqgHP77L0fxnvqoXdERy4oBb2jKUltE7YCNe
 xsCm2c1XCFJfAe6pvW1xJSjOnBtLAom6lSvCeeoKnFr0AyEhDsjhQAB2xLjmDA6xEOUbnePNV0S
 HhHEN4hrhPt4tCydbGA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0OSBTYWx0ZWRfXyhGA5klpdL1s
 QPYn+mgXgg+VP1GKiG3J9iC7IDIqb/YX5JkX6a9yhQh89Nl/nub5ifNODb6O99tSZkai3vOa8eG
 SVP6M29XASfkVAa3xUmkilpNQvWTELM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0 adultscore=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100049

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

