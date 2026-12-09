Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796805640;
	b=Tj6Au/VjeCbI1DFZ4NX2oB8IO5iYQ9qtKxE15lXGQiWYxZsde4vLq8F7uyDTa4YINyWg
	 hr58M3L0HZOWWKVfVZcD4eF8N+VWvGmKEkqROSCJKP/+0goaimgG3nmNKcx9S/Y5I8EJC
	 T54God4AMGKSHyh+GqlXD3yE4bjnLkEPDXPXJBMr1X3qKVewyBRIncqw8NGbtgPLzF8Fq
	 L0fYZHMReQ4xg0lC1xhYv8c+QqEl/ahv33cSvDG0j9ctROKzPBnOVQv/GeoXLZ+FR5e9R
	 jtq4yKt4Luf7BZowZSaCKFh5XnoOm3stB4MW0Z50WzjpYHWmtb41ZUzBKNybHZovAHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796805640;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=k6VnyTbD/yiL2DBD+kHRnuIQXNKeJxunFe6GOLec2MU=;
	b=AWdOwnz+isboxxXC6ZhVBVlLCbtixPP6XNCoxJ7fzcpZvSlDEgSECZ10AnZ4o4K32Jjm
	 f96+O5Tqk8uwPfXL1862+SIkZ/kElxQepi0tHzT6IbaKeiQKUIVNICPCa1YgyOyg05XiO
	 XJZBF6wvegqZh2foEDwpdb/QEZXhoCajSFO8+KQ+78gpRfBTyvThRFrm4UehBJn/TYAZl
	 OxYdhAKinuzlf5C6ko/WrxAVSklUcQPuckWpARnbr5LnKYgOrUwFmQZA9a01hpkLyhC6Q
	 yd8dCh3ZsrmoHqCDcU/x6yUiq00j1rIBR6p2FBM2UpjCpNTcSFC30v3K4GlGWUoY2QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jXAhr0oa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DOzfLv5l;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90CF9606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 08:40:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90CF9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jXAhr0oa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DOzfLv5l
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aI8n1467453
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 08:40:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=k6VnyTbD/yi
	L2DBD+kHRnuIQXNKeJxunFe6GOLec2MU=; b=jXAhr0oaKTjDhcV/jCSb3mpRNQ2
	k5dgBrnVPpO2N73acSr4QxLRx2Dttpj2Ba409vSJtb5YIanr6bpR3qxz4oxZ9T4+
	nufVrN2rbiAEdemr20k5xJZvtPqfl/+WTq5zCHauQJuuWGWbJzz5cebACKzeWo+p
	BP9A2IzOtZZQYmS0MEvltjfVANwDqNXUrJ2npSaCsO4v6wRBQp2lVTqc8eEENzJq
	LQ2TJo54ckRP/40oVjLXtGw7Kq2fW5pytwD0NKfOSYJZm95750pyP5MQYscx37Cd
	IB7nl7hCmf8IglpVY+IaHccpwpX/TmVzlz2/Oyp3UVlvn/xHQSQySyiUIZw==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jererafyu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 08:40:38 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f033dc37cfso7498545ad.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 00:40:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796805638; x=1797410438; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k6VnyTbD/yiL2DBD+kHRnuIQXNKeJxunFe6GOLec2MU=;
        b=DOzfLv5loqsGPW9XahitkpRKn+VkjnXW80j/W3SgW8VOq0xtNnlUj6HQITGmGW6z2J
         R0Xjzaly/zpR4fmD++l22FGJRl612W3GDuWXv1+HzWheN57Q4BfNHRMahZD1OV+ulOtO
         Uha9iZxOy3zrtld7P9fyInFIM6ZSxOg+cxNqh/KC+AcJmb+2Xyx3AGhmEqbQDYT/AsAy
         H0sNWWsQlhftV6Ew2OMiNJxCiz0M9kg31Bor97RVrO8xQPiaSPeb0XmD0UxPUATBgfMY
         OB7pk9bHPgOQmVE5ll1vSvswPot+/qdI/gVn6zO2ELrdGf+6kLprNQcMeudzpIbUQqKT
         pQhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796805638; x=1797410438;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=k6VnyTbD/yiL2DBD+kHRnuIQXNKeJxunFe6GOLec2MU=;
        b=irOMZ6jvQivmmsmv96D/khKKsER0sZD+/tVOdsFmrVgXZJUQsztIm+hXkBXZwmDJ6+
         rJpQxRMnj7FZ0QO/ZVIUhm1bO12bLJJ2DDybroGFjT0omsSrfRqSwLh7R/7D+jIEy6cJ
         L75qeTiAopKqdyV9AqJfmZ2P311iH5AESm/SAmK5ldZsxROsq6AH/45qAcpydBnzziiN
         U8VUgxjaL6xBY9dbklu40koPC62BhNJmxaIDyFF5BrAFZWjrnl1sxVa0ykaIk/Xkq///
         /h0T7tNNNbdoVHVD1KJXrujV/vz3LMyJV3w4MKLUXhnp+XUrA184eeAQvMvJYN/vRZwf
         uKvA==
X-Forwarded-Encrypted: i=1; AL+hErHw9sYPAlnVjiiRd08ldItzc1fATvz2D3p2xJYQxKfrBEvs22eqQpQMFlnJjJqEwjrY+LKQSB01+oUKH5o=@vger.kernel.org
X-Gm-Message-State: AB4q+uFSRDvOuZwU8tnDtRN9ylMJrDTQ9eovgvUwgs+UqKUFq+DuyENs
	xsgW4WUqRppbp9ePtERla5HcMbxm2nfO3ExakL+zgqKzXaJaj8cHRPIm47VUDFuYtwptJ0aJPXU
	TtHBMLalx4+xUfAd4EeF8QFUwMNvuGX0S65dJB2vXHHh12V5CBAKDIO83BP13Cx7yyPs=
X-Gm-Gg: AZFdTZd25qe0kWpYrul15h0pATFaix0bjPJ8JJVlzmdtBThnLtTOxjsEwiasLm4PnuJ
	/Nh+KpgO2YR8gYHemV8mBirmPshJ1ZDY08ezEh+ChOnZLD1d6GRYPj8EdxZQuw8y7woeXSiW0q1
	9ACayY2X+L2tpToH4Vd0BUNzElh2qK0UsPaiyn5nAmk7AM+uabFtzSHu6hrryC3K7hkbno7tgDx
	/M8yqByw5iOs/oxQZnt3ZptEbsBrodz4UDEdECUHwbY3qiTOmvBH7NpPTu0Btupvzm3r7gWVFyv
	sAymdIpWCZRSPIxN70et3m+Lj2pRNPa2DuSSBK5LiZ/WXTB0xAfcNkJAQTip4Dw6cIUHTf8+g7K
	W15JwzjUUJedWyEVQjCBjh5Cbt6MpPxjhUN9YYnGUW6KAWKNa4GINFWdetc4clJ74y5aZ2KSaSI
	MTopXF1ecxKVFQst5hz7M7uvvMw6zVNss2
X-Received: by 2002:a17:902:f64d:b0:2f1:95c8:a70c with SMTP id d9443c01a7336-2f42c3f6da5mr20294405ad.17.1796805638267;
        Wed, 09 Dec 2026 00:40:38 -0800 (PST)
X-Received: by 2002:a17:902:f64d:b0:2f1:95c8:a70c with SMTP id d9443c01a7336-2f42c3f6da5mr20294195ad.17.1796805637813;
        Wed, 09 Dec 2026 00:40:37 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f0edasm11477205ad.55.2026.12.09.00.40.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:40:37 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Jie Gan <jie.gan@oss.qualcomm.com>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH v5 1/2] dt-bindings: arm: qcom,coresight-ctcu: add Nord
Date: Wed,  9 Dec 2026 16:40:14 +0800
Message-ID: <20261209084023.534529-2-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209084023.534529-1-shengchao.guo@oss.qualcomm.com>
References: <20261209084023.534529-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMSBTYWx0ZWRfX8oCOkwfy4JmV
 WeLUpeHnsbsneNOK25am5/ULWQlnjpJXQsAiQoIBBBuXv3vrTFI523B/DcXPo0E8ehIyN9rMfXX
 yvAp9KXFIQ914V42tn6ZPUkyXjGj45bY38XRrnK87LFsJV6WEXz0R04OSqGnbNhBxOM3saJiajH
 Td+EqMMG8lm1JOsetwgpC4QJYL3xZd1Y5K+O6787FC9yl0h0pL+sUqRpQM6qegeRwg28P06XVTB
 78AvoCbd+YDJha8ZCsBGjEkL+nJIezRtuFy0IRdUU7neFjMYkDNUCtf8bMfuye3agaYE2JWQKgR
 emFth8nOyc0ldn9Lyui3TQskYwNX7LZBTjMgfNdhITRMLOZYmbCjFBZ+LPg1X29j1CLdGb8OCjt
 o1q/xVa0Pf0crL6lX2sm3b3hJvh62iJUb+GnkRbQEPkyO6pYDCtt0ypcNUXAbAcpkzSFy84/6dM
 E6AxChYzKRJXSrukNzQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMSBTYWx0ZWRfXxXJPlliUlQYz
 rFOA+Aqhh6YEqwek+nIoGHjrb2+OTeDYQcq1C9qCz33I5zWOjDW6YIBunzgopuwaXKKCeRhhGvt
 DsLyGtI2gcW/ZwLt3DvYtmFlvtEZIsw=
X-Proofpoint-ORIG-GUID: LlAUsUxj2_TmH0oTLAOGsphSSH0mMSA4
X-Authority-Analysis: v=2.4 cv=Nt1E4MdJ c=1 sm=1 tr=0 ts=6b191406 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=Pbp3yVwj6iIoPtAh08QA:9 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-GUID: LlAUsUxj2_TmH0oTLAOGsphSSH0mMSA4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0 adultscore=0
 spamscore=0 clxscore=1015 bulkscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090031

From: Jie Gan <jie.gan@oss.qualcomm.com>

The CTCU device for nord shares the same configurations as SA8775p. Add
a fallback to enable the CTCU for nord to utilize the compatible of the
SA8775p.

Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml b/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml
index 335a8e1a5a9e..1d5bf79f4984 100644
--- a/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml
@@ -31,6 +31,7 @@ properties:
           - enum:
               - qcom,glymur-ctcu
               - qcom,kaanapali-ctcu
+              - qcom,nord-ctcu
               - qcom,qcs8300-ctcu
               - qcom,shikra-ctcu
               - qcom,sm8750-ctcu
-- 
2.43.0

