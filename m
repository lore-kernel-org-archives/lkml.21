Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618509;
	b=r9p9U9oBI3LiMIezKZSYmqUwkCekm3v3VF3QondHhogQ2ec2Ypdqhx65kZc36g9tBUpf
	 nuud2cZ7DHxpznsGpqyKMKLw2HvfczLVD+bQGlmuI1b2HuFW1moF4A/Iea6PJfLL6g58h
	 Fp/y03AXeHJ91nwrzsnqkqsP9FiFNSrJms4YlABalimrkWuloFxDHsMr9PnduN65MdNKk
	 JWZD42JXcpINsriRfB2cR3hbG/6I7w/NXf1UHJaTFmu4NstRJSfXh48Fi9qfzxPlPjXSu
	 0DMjtH3GeKU6eDSyMImhjy5shJBuOYShduiJXZAmnyG52KbRbC3VcLHlDTjvC3G9mTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618509;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=E+PT0ra8WyFaLm43zuNrvfW5D9vWXQAerIQ10lO9oHQ=;
	b=FcYw0l4eEvmW1W9Psc6zhOYMnpmVtfj9TvLrzecUd/uUNFlXQDBkItJ+OqABUa4X8Fi5
	 D6oDGSU0SXEnQti4NwNEdMCy6ggusm0o3NdejLgr24tzqGpttT84fXKOd+XDRdHgnA51F
	 ZWAIu+GkFqPXph68AsMnD9SOg2a6ZkdTlDsHJPSGUTgkTa1VASSPWNy04AHZdJGhSeH9R
	 gEuSXNf6snhZIPSmefd0x8+C54RUwxoCoGrDERXeTphqfd9/BblD5Zhc8KPn7q34zluiy
	 F7qrWVehhzsRksMMmqEPBiRWEyqKrB3uSaCzFMQMylSdFXSwI0uwaiiZZyT3OFhKNHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nYEiDdS5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JN8sR7xU;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57D9060A261A
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 04:41:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57D9060A261A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nYEiDdS5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JN8sR7xU
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B746Uor3297349
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 04:41:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=E+PT0ra8WyF
	aLm43zuNrvfW5D9vWXQAerIQ10lO9oHQ=; b=nYEiDdS5jgDQz2gmkVa94TUW1qY
	u5l4lyYLbRCyORk8V+WcGeew78YwwfgkypQNMEG56OsFgIofUsky7wksH1LGJSLQ
	8uI0B4axrJvFLXcgi7GmT51r5TSNZjLv7CTETyjv9b5bekn5gf4KP1c9+GXDZzff
	MyIzaA1s7s/FSLx4rAnYXUUXtPRtMyvAPSJYyNZhiNFxAbzkUVhKVOYjIJFRovCB
	y61xKzGC+lGMo26dWJBZSSXynse4ReHgvOGzjN2eufvVeWa1jlSPEVWyg1j6Gs5C
	VpHwSwtufN+CrPuotFxBaoT379YOqIa3gNziApWv50DKWSXud69LrqUj0ag==
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbmwwjyy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 04:41:48 +0000 (GMT)
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-862ae90bbdfso3346481a34.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 20:41:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796618508; x=1797223308; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E+PT0ra8WyFaLm43zuNrvfW5D9vWXQAerIQ10lO9oHQ=;
        b=JN8sR7xU5YJUbGiBTe+In/cqCu+Rx/oNoxowmCgj/+SWHwPnvT8TIrBr5erlUcTdl/
         kOvi3EMAggkpHuWx0qR+s3IWptU0SXh3tJy1kmaIjlG7hctMiTwz3LI928snvZu4pl1p
         xPf+TX72ACEemJCEo51X5tRokFOzFjBFhjTExVuFZkrhRbDZhAQY4Uefu6ymN9Daafq4
         g4yv2P7RTkehsQkVSbx/ciik3eYKzS+WrUssNDRcUPKG88HjxwKZo7B+52cMq05TMIh9
         iLyZazB/uhsPJZsAiPEUqYlBbOyDLlif4yQVwFxIsJx9toQ4b2acjQGC6UP9TVIYjil3
         NPIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796618508; x=1797223308;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=E+PT0ra8WyFaLm43zuNrvfW5D9vWXQAerIQ10lO9oHQ=;
        b=E7FZn+WY0U6OuC5ZcSNTLsBI53jDd0twZ6DqsoTzhGCt0Ri6fH0utHsXZ5YS3hH3FL
         Q8dSA1H92F1TBkiSDkwW9sHKotdt8de0ZutgDhtGGRi1R/UghxLgokH9sQKz7pO806mV
         UbVJxAEZ4MZkUryFWNexVGTyYumPVbF6Eu12VzCxaEp0yRecpHrGkEUMG/FEDgsJxOPq
         1hpV5oWMaGNx5ZlqsBCOHJwVVoICBIZXUKAY9BRgOQeIxuSH9BJ0gh43bQI2Z2Nq9TMb
         /a/ARbafC2HHj1CwmAAYc8ktKeBCcClAZfhN4j+qu3XIu+t+39EJSBBzlcF12mMZDLFM
         NalA==
X-Forwarded-Encrypted: i=1; AL+hErGfxx5Xa+3gPnnTyU9QSWy7B+7s6NZei4sfKcUznwYcoB9VTGG1gognIY2vvUKCG4o7poTrh+g4smddMAw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8RIJq8BWp9DBWl8Xk7SGRC4Hf9Uh7OE4Y1/jN5X/wZakxVqW7i
	73xh4FfhwrhkrojQPV2X5VRoNsFTCXRqHcXNQ9GPQM30sj0D3xWMQUZuc6YN1EJ8n8S0btKPQBI
	KZox3VehiBSDkZLJn89/NtjXg26fe5T/BgPW3whwhPimMAD57/1g1NnsquGL76g7fybY=
X-Gm-Gg: AZFdTZcy8ipQXbQkv/Ki81lt9t49aRGStjUUMAzx2VBcBS7he8vrys15auYKozoaGy3
	2pSSvxsqy+EW9v352lzdQAmLPD1bWXrFUB3M2DmIq6cDkNjKe38XCIW+6NelI1hjzrLXUOHdikd
	VZW9oJegLn8OP+e2hhpTVvBTFkkkAV/vCfftuAzoM/PMXeX+Qn1lvvIwgJmyZQMHj4/1spFG+os
	16075/Lar0puOzU793F8UazFlMBSMnRn2p/CBizrJCARJv876jfe4OyzI/HIoKlwOHSJqknB6uh
	i7Onn5o8rZyMYFmXJkMZHVwT6HYCGdKQt8Qz/MPCjVqlL9pO/4+HoycFoEVgFmKa8Tvu0n+a49V
	0qOvsBAg1u9ylgld7I8sSCwrQRWvslI2uTLZQhAiHKUYsW1xxI5CfRGB8FOmtkU2zoo8gWG06ES
	sSa8LX0OHqVncg27xbOdgPAmWTOj8=
X-Received: by 2002:a05:6830:2541:b0:862:a48e:24df with SMTP id 46e09a7af769-863f89c9835mr12255729a34.15.1796618507800;
        Sun, 06 Dec 2026 20:41:47 -0800 (PST)
X-Received: by 2002:a05:6830:2541:b0:862:a48e:24df with SMTP id 46e09a7af769-863f89c9835mr12255712a34.15.1796618507374;
        Sun, 06 Dec 2026 20:41:47 -0800 (PST)
Received: from hu-eserrao-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8313082sm9673591a34.16.2026.12.06.20.41.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 20:41:46 -0800 (PST)
From: Elson Serrao <elson.serrao@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Rob Herring <robh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
        Elson Serrao <elson.serrao@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Peter Chen <peter.chen@kernel.org>,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Subject: [PATCH v11 3/5] usb: misc: qcom_eud: improve enable_store API
Date: Sun,  6 Dec 2026 20:41:27 -0800
Message-Id: <20261207044129.1730979-4-elson.serrao@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207044129.1730979-1-elson.serrao@oss.qualcomm.com>
References: <20261207044129.1730979-1-elson.serrao@oss.qualcomm.com>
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
X-Proofpoint-GUID: UA4ndu5AIAYfE8XRVxeMikcnjEvbv5__
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxMCBTYWx0ZWRfXwnbB2J9G+gr3
 26u6xqVOIA5p+SdO9pwhWqlCM1mZYXlwWuixLyIVB7j+yuHp5HCPLPj3w7GYFXOtcETqrmA4Yuc
 AJwvr3dx3fKQILzQZzRhzOQXgUPVrDw=
X-Authority-Analysis: v=2.4 cv=ToJzFzXh c=1 sm=1 tr=0 ts=6b16390c cx=c_pps
 a=z9lCQkyTxNhZyzAvolXo/A==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=iEam2xx7WbKG8qDqzoQA:9 a=EyFUmsFV_t8cxB2kMr4A:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxMCBTYWx0ZWRfX03ytnA43jm8V
 xY3xfrZ0kobMz2Zn4T4lmVPi4dQTEheQRskH8YqfKJJEaw7URWRjYDhOlwwIFm/q6nUMh8kFRte
 Dp9iRO/HihDDmCBQpRuFSlKG8/48YHgd/PruzMW8f1aRwwLnMC2dqD+FF7dUxRncif5XkD2GIKN
 ETdWUWYi3s/OaKrl4GWXWJ/3YxJXV9yjV8jAqJ+K38l/g6GJ2cpQnI6LZG1EUEcRN5CBkEQ3RRi
 yLijZvxQ6nWzYclSwGgnb0VRUKba0cvZX0C75Cz6Wb4eQjS1LAc4oCMEGxnlfdH1zPbVoUXn+Mw
 0zcld6O49MKv8Qp0QHLV1sWhq7AF9QPyCVT0WKtNhhPXgUe7DvfUKOj8UskiF3zCy4CBp6EZzfn
 gLbsCMSo0O7QJS2eLztZ+eegUdOYizf1U9r2zxZ9rE7IWUEdhabdAD2+D9Iqp75q7A/TaXkPNkX
 OcZ83MOAwDglo7uMD0g==
X-Proofpoint-ORIG-GUID: UA4ndu5AIAYfE8XRVxeMikcnjEvbv5__
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 spamscore=0 suspectscore=0 impostorscore=0
 priorityscore=1501 adultscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070010

Currently enable_store() allows operations irrespective of the EUD state,
which can result in redundant operations. Avoid this by adding duplicate
state checks to skip requests when EUD is already in the desired state.
Additionally, improve error handling with explicit logging to provide
better feedback.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Peter Chen <peter.chen@kernel.org>
Tested-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Signed-off-by: Elson Serrao <elson.serrao@oss.qualcomm.com>
---
 drivers/usb/misc/qcom_eud.c | 23 +++++++++++++++--------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/drivers/usb/misc/qcom_eud.c b/drivers/usb/misc/qcom_eud.c
index b5334665ba33..9566e5373b9b 100644
--- a/drivers/usb/misc/qcom_eud.c
+++ b/drivers/usb/misc/qcom_eud.c
@@ -184,20 +184,27 @@ static ssize_t enable_store(struct device *dev,
 	if (kstrtobool(buf, &enable))
 		return -EINVAL;
 
+	/* Skip operation if already in desired state */
+	if (chip->enabled == enable)
+		return count;
+
 	if (enable) {
 		ret = enable_eud(chip);
-		if (!ret)
-			chip->enabled = enable;
-		else
-			disable_eud(chip);
-
+		if (ret) {
+			dev_err(chip->dev, "failed to enable eud\n");
+			return ret;
+		}
 	} else {
 		ret = disable_eud(chip);
-		if (!ret)
-			chip->enabled = false;
+		if (ret) {
+			dev_err(chip->dev, "failed to disable eud\n");
+			return ret;
+		}
 	}
 
-	return ret < 0 ? ret : count;
+	chip->enabled = enable;
+
+	return count;
 }
 
 static DEVICE_ATTR_RW(enable);
-- 
2.34.1

