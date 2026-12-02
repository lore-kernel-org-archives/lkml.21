Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205644;
	b=P1LAFYxfNLCFLBn1vfJeAarGHqQ7izjf1fBx0YFIpEogAN1xIP49JfmP9WmnBCN5lF1m
	 nB5BnfnTfBKUJ9tOXdLP71Gc2cOTJ2SgWQb9MebQxw7MS7nzmyuzwRPVOu+YtD3LU1GKV
	 ivZgZNuOnlNqfGc40suIDlDv8zM4vEi4hNIiEr/DnmYvfo5cnLk1aro65X9CQJJLsIQVR
	 Fin6ypdfWT/yyH6EGW393YxyiWkN+HN4c76oVr5cG3G52bL1VkHyI0rRe/NXwR4oQrfhr
	 8PkU3KeW7luQnAc4RJxt3SJNhFqMV/rs4bQXe9Av9Nt0SL7prOtjwqTLiFGrBoLyABA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205644;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=aMNNOj7vYNNbObtqSi/FTYVc9wyuf0G5/eleJYHMYUE=;
	b=B+NI1mJJdHtk+I4CeKZLE5vgo0EqLtu6ijSKdXgenN5r/+XwKF5gaL9Ffv9bNJV5MShr
	 RigY5eWWFqMvDvd3ro6ooaqa1IbjJKynLnhX8T8a9fiO52nia8ur/VwLXByiBlHwyS0ce
	 PJdEQJ3QdN+KmLY2aq0fC3AKEyPdTgoDjuiqPgZ9/z2CeUIlZnbSLMrMmJLNlXnlBy4hU
	 b2TloajXr8Oc29GRk6ZVBXRVzEzoayZUMSmCaQgbceAMOl6gsiwrAhg7LPLznZktkn9e4
	 VGY6zArTf/R7XqpYZfPY+ovnWiZw53HnZvYcwazo66RMuSJ1rwjURy6x5t1r+DR3feg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mHeHR7js;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EAhTBb8y;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A39B606A325
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:00:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A39B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mHeHR7js;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EAhTBb8y
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p5rP2201517
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 10:00:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aMNNOj7vYNNbObtqSi/FTYVc9wyuf0G5/eleJYHMYUE=; b=mHeHR7js54H38UR6
	VjaraH5WOlIraeiths3MO5EgnUNyc5Pp7g7n35dwRDRBTnBbUC9Zct9u9DBMBm+h
	isi4MIWp182650kAi27ylJUQ+b9Q8lrR76dCdDOnsw6XGL9vsLN+dX3HBdlMwYLf
	GaQNl9pVnvTQmKniYw9brVOJcdeM9RP2agDb5LbTijF+x5V2bqb6DmyGav/8IOt4
	u4pUb/sIQgvpiYrM3wiAC3evoW5Sx3hlWrSSVSeK/2a2BgX5fOeqox0uHac9hTOR
	fOGgBTQ/dtZP/xPIYPkqLbEhnDbLDkQwpUWrzs2fQT2OBX0YQ800tWicvaHO+Kdp
	C8vdUw==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja7v3j7p6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 10:00:43 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-91b937ecbb4so46758906d6.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:00:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205643; x=1796810443; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aMNNOj7vYNNbObtqSi/FTYVc9wyuf0G5/eleJYHMYUE=;
        b=EAhTBb8yQrwZVo9hcDul9tlZ1fGfSFtPgpKKdYkcdFUa+79wjBKvLPXStAirz+vqMh
         GG0VZ1qfbxQKRZyViP9Eyqq/gfnEnBboasqVQhOAJsCVMudsquv5kqU8VI4NyNgNi7KJ
         kXcGNRYcBCF/mm+O8rCWaPRdtkAAUfdUAciCgB7juPkbdqvLfdf8Hy0lIFkTMmBYxk+E
         RDEW1vMoWfLvjGOZ7o1BUrMTSs9O/OmJjGr/XmLaJGUztgnOi4cszTZMQLgAvZRmBuvS
         wHGDe5/inutRhYQzY8b+X7rXXGSfohAY7X3leoB5HIljy9QI42l/Y1zS0svLVnS60HD0
         lsAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205643; x=1796810443;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aMNNOj7vYNNbObtqSi/FTYVc9wyuf0G5/eleJYHMYUE=;
        b=Vjjmg/060fIIfsQ/6hzwMTEGxh5I+EtxYGz/MVko9q8NzeUsPNAEqTqTSldNk4pSIL
         euzKIdHC1s062Q+G6IbNkP3HafAt3OqpoPVKwyzWyPUOS7k+MLFpnBiSp7/7Mki7/2/x
         Rb7I1bPMAz3E19s3zOGfrLf3cDYaMk8tQ6AoQXqJNZAL+612gioboxQCuF96DKMgqFeb
         ntQ7sUDNUrtxr+Fdp6ey64z/2tc+f8UIrsHJZdnwIEqiBC2OfjMvVe8gKX4pJ7OQOv+B
         AVFV1ZXffvY6fQ4tgFj3EpjAprPQMoJtvyTGngyGHNtHuNcEP9dMwJwjVj1faxPNoxgK
         +BlQ==
X-Forwarded-Encrypted: i=1; AL+hErGzBHvXgv5+EunXvKE08pAjeyeKIHAV62YkXMYNRQKz7thP8rVmLKWEoZ7IL31JAuOBP7qh9TtiYd99QOY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+nqUkVe0Jf8Lo0DN2K/nCO40OBf0K/ebOYx9qRdMw7NVb+uCpC
	rsS1yViuQXKwUglACLRN2uiYe7etABti47xhR+hGLN1f87Q1Xc+hMIi2TWD/8Z5FxCH8WDWZQ2l
	d3ABUaUc3JNylQmsAaijAYFiJetIdAMPcFU5Yx1HiKj2ahmWw+QUytHIprq194OShXXamwrEZ6W
	z+SQ==
X-Gm-Gg: AZFdTZdEHlWobY7fkSh5yooI24OIv6drxBCQC2PhU/yGmFxE/pmSo5Rw4Is52kdIrcO
	geR8HU6WnFyWG+FCAi2EwN2N0MNyD5ZcrWE+kPkYLGTpkEamVTwIc32bcle96aUoS+ntuz2y778
	RCi3r9RFLpAvn8bjXKEfHN1fxSBYAtCG5AQA08x2RZ7+9DEVQ+rvBLzr/j3UD6tbH84gQdItpVZ
	q5IgmU+k4uqd0zfpUe6QeUd/0dPmGqHROElE4oJZjDJoVGFbyxa/6wM/NlwFdd+jqtEn84egcUt
	lYZFxsQwbF9rN8rlAPsxfGwobzVwoaH2sKJMPjfbipd+K4fM/6wz3lz2Nr8z80yKNz9eQFcAdIS
	XERkP/aLi7V4R7qI4SRGNZTaPiejKeZ+2ED1BRg0by2eoPnrQZFzPqFAvF2ThdMrLcFIlzuU5qM
	QQOJTsinLpylZAtPVctwJas79ubm3jQ1+NfIhUvsvzZg==
X-Received: by 2002:a05:6214:3189:b0:91c:6e6a:f1ad with SMTP id 6a1803df08f44-92134763915mr743186776d6.0.1796205642378;
        Wed, 02 Dec 2026 02:00:42 -0800 (PST)
X-Received: by 2002:a05:6214:3189:b0:91c:6e6a:f1ad with SMTP id 6a1803df08f44-92134763915mr743185876d6.0.1796205641814;
        Wed, 02 Dec 2026 02:00:41 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm347274266d6.37.2026.12.02.02.00.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:00:40 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 17:59:37 +0800
Subject: [PATCH v8 05/23] dt-bindings: i2c: qcom-cci: Document Eliza
 compatible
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
Message-Id: <20261202-add-support-for-camss-on-sm8750-v8-5-a07210023c55@oss.qualcomm.com>
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
To: Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>
Cc: linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205591; l=1142;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=9ZRxqhSXodt/kYFnZ7WCBluoxn8Krq0lCrdQ8xANof0=;
 b=fUSanZAYmlaQEKYhhQZpGeA3F6mnDhCXJv0IVMOiTJarZPsWPQCqhk1Mqr5CLAtEFs1TxCnm6
 prKWm/lKNZMCd+xf8n2zzDj0Z899Fyn87reAiIyOdaEhHiiDkRHthL6
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Authority-Analysis: v=2.4 cv=WJ7qzXsR c=1 sm=1 tr=0 ts=6b0fec4b cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=phzA4CzYhpZqrDFsW3YA:9 a=QEXdDO2ut3YA:10
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-GUID: 1D7sNgGzr--UsXTr-cxtsa6FZ_1kCw9G
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX9S3lpNO3U72c
 CgEO6vKYuZrm6t27t35VYbMkld+ZE28W7Fnwafedgj4CCYCIsiK0cWKiYQoWLVtUlc3hga0yp8q
 2FlSSSxYzupOH2Bqm08nel8Y1pYhv2A=
X-Proofpoint-ORIG-GUID: 1D7sNgGzr--UsXTr-cxtsa6FZ_1kCw9G
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX5cehnt30IKIg
 WWoqjIh1V1hnRW+H/ZmBlnPNcu11M4GrzlE0+7QuyzQOXdsgUhyAvegR2pqMreNHhd49ay89j/Y
 jBI11Io1G0/5c6y9x2NvML5+RKh1p5DL06kLJobb374CikffS2bkugH/CQsUUA/dZ045ChdXbYb
 7fqkPvcXo1fEatiPNw7u3Whzhfq75rp/0jCuFnkKbHtr918no8bQdGmtU31ZXbV08OuIDkYGt6t
 22mL1UZyuwBcGE6fsnqZhDO4ZrNrvfQd3RMDrmoxeph6ZapVgzfFIK+cKLxnJo4tU/c+rNrz/nJ
 DRN8NdVgPYrqJ2IJtoUnKbxywjv5xdjHiCOTtLlQfnM7KakyMbiS7RaBe/XFUoyLFCUYy3/2FZC
 /YdeRxuJ6mXTNt/3Z9Ckwx3C7baz6pFilIlm0VnD2gH2zBVKN8xFTTz+YpLNfxdNiXwZ1XUjwja
 QUtjnmcJlh5U90ntXAQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 spamscore=0 phishscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020039

Add Eliza compatible consistent with CAMSS CCI interfaces, falling back
to "qcom,msm8996-cci".

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml b/Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml
index 1e8def25ec0ec1ef6b34859709d10a2a36fe36f5..f16298d94177f906790c18831bfbcc5557a5accf 100644
--- a/Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml
+++ b/Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml
@@ -26,6 +26,7 @@ properties:
 
       - items:
           - enum:
+              - qcom,eliza-cci
               - qcom,glymur-cci
               - qcom,kaanapali-cci
               - qcom,milos-cci
@@ -136,6 +137,7 @@ allOf:
         compatible:
           contains:
             enum:
+              - qcom,eliza-cci
               - qcom,glymur-cci
               - qcom,kaanapali-cci
               - qcom,qcm2290-cci

-- 
2.34.1

