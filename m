Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796074273;
	b=Ow92YcKn+sXSSLkZ/jWhFLEiwyJ6n+SqzhKzq5E5wjjN027prQg7vqH1ArpGgghghBZI
	 tdyIxih8SC+hzRqzqo3/oijEv/NfYQeejNj5913Aq9KOCepFKhVpS4AVXF/feZuR/0diY
	 oFrqbME0Od7h/Xu6HD+UqfF+c8/BNc0KTWPLzKDObmxJP2H/fXkKL37m5Zjz0eH6BhcSz
	 3J0VcIHZ4oRMyAbSSMh0edWobc4FWJiRzTvZE//dxMpJMb4FjpXZxYDiISJsYAX4vCYNQ
	 jadAZD2i1XCmcvGMIK6SrLXwG469u3E/F58/JSRshgo5h4iJxHncapYRq9abgC0uqwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796074273;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2NMfiLBWHBraD6d5t03iOIotkczUU94EzQsw9iHhouU=;
	b=e3/0Eq0F58p2WaB0mW6Qb7GHAUlkqJ9oU+4wDWEkzOoOxsfw0AURv5pC3qPXtj9F8ru6
	 GSKsGeAIpgrw3YArMCgEfVAfjuaaxDS9rD9ZrX0OdvHXDUiTLDiA+iV68z/Z9YbJY8zzA
	 gMbAmug1WEoSX9HXVVRFnk6yrT5vJleDO4u2u94AbhMaqUqhevMcQPrz+5wxP8NXVxe6f
	 T8gZ1MNTIBeCZp7OJ0//A8sEB2c5rSBMqIYD2rTgKG1djIWM3Vtc/VUqOw9SGD2DUHhj/
	 tsl/DuEQmT+RZPRWLHQqQIgrGwdQz4CI6OCITv4cJYe+CPn8bZpn3kSDAMcGd87krug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nInNiKMT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VkIhyMAD;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 387FC606A330
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:31:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 387FC606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nInNiKMT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VkIhyMAD
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKQEws2032752
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:31:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2NMfiLBWHBraD6d5t03iOIotkczUU94EzQsw9iHhouU=; b=nInNiKMTckKxQUQV
	0c5CRzZLloITetTHDoOTnMc0R19PCp9SqA0N7DCJ9/nzxG1uL9vbMCKcA8vtbWEt
	XW/ZuZbq1KmUahXwqfT2Wn2LiR3EaVjpkSE59/f+yQsZy9/GVfwSfpkDa7J/wYiy
	hlRtNdnt6cG1kvR4vo1MtYSKrPrbg1/OvJ2RyMwNCv8HJrubq6z40olFSnbV1S4I
	JcvM41umbOMXiz6QotXsTScG2FCecvobRkHXhpJifVtAnt/CeYMgmC6ED0V9XHPv
	UjoFakznlHNhOop/WxbhWqqePQhNajc9kQX1T2TgZLmGrKOZcn8IkuBaJ0Us31e5
	u6uJ6A==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9enx0ja8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:31:12 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-341eff9e381so15985809eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:31:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796074272; x=1796679072; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2NMfiLBWHBraD6d5t03iOIotkczUU94EzQsw9iHhouU=;
        b=VkIhyMADkEl5YCCAOJGTvYhb/yWOlZ3DBBVziQ+T+11oB/yl8BAYpw8ihhHdVnk4wv
         TXNKaqOw6fjZbV3zYnEe4kvU4GiUV/0zjmEKwffhcXXFt6bE08BBV+EYFd1yfiTGf4GE
         G1oFm25uokari0jKe6WeTlZrttr3kye8oSPOUBgwk8ja/Al//iHz785gZzB+AOr0sIf9
         W11ej4/Fn/b65/08lyWXG9EmHnAfT9Ixc9BUKuXvQryTMUKxEpS4RvQywewLUSbx0Qqq
         sAzLJ6QUmaDB0gkNdiS+y/6R21Gz2KlL6aM1lMMzv/NqW29PQJWDcb3fRtCwj4mPU8F7
         T3+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796074272; x=1796679072;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2NMfiLBWHBraD6d5t03iOIotkczUU94EzQsw9iHhouU=;
        b=YpHC9uBIqrHnye6d1jwAv/1U+6myv7z3m+pxOZeKcW+QGK4vFjhJGHoL+XR0e2V43r
         XIB5wuh9DBV9n6WD5kfdKta80wDYO4EH/WoQc1tLZWL2lPJ2shCig6hK5bupDFSLrPSx
         YV0rlWHnWoriwLmDkiy41nrMyQFk46hrvUnvwc0xZKd6OWk46hIkj8oZNKtoOOeY1AUz
         n5MfmYhlpZk89qboGuAHDEgTCwJUJVFJsnLSC55KDI71xHnWh0GOYnJMYuK/L4zXsKrb
         p4t+DdjFmr187pZzZXbB5D5VG0ucIoSm/Inol5tUFvs79Q5t+wC/5wWR4f41bWZVyIn4
         yQ9A==
X-Forwarded-Encrypted: i=1; AL+hErHSemMEMU7VDbY2tEOJDhDV+eMgcalaL8AO3C/y9ioHY+30Cr87dlKRotY6LdpTxKyL8SF8iNwTbxDLAwc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+MWyaMPDURNKLnaNcUdKrPL/FId3aqdAcS6S9j7R7oS74qzX8Z
	0wuXagul2c9W0XfL39aVev+hvsDlRQBy6S9UYpBh9vxPrLPHgVOBoGIMpoyoTcCNxFkQurz6A3q
	pJiBj7sjsSS9WkkTRcIm+EbBMXQ9zKp2fjcWhRBXjYLlBlTi4MniTqddxPiov9kcFTqI=
X-Gm-Gg: AZFdTZcZMLA4PGVf3ldOXmZYdVMBJsuueUUxWayA6p51RBQDZ3R5sYa89ToEybPlG55
	WlY8sb+0NMkTrVeBVcheMQKI32UDX2EwBEgARj8x43RfWCHBfoWk7oHnS3DiXdsgzr+HZy/ayF5
	kVKxuFuoG+suOgOgToKynRp/Ttiu+qCH6+XrGoOfCaF6UzX/SAsYAf1UB4oPqLtjkLB+uXO8aOf
	IoiDiCaOWm1ON4FCgWKw+hG2Hz2MAEKSB7Wsf4jzyaq8hxiHDVdPR4tjV3tYJbGIH3cINLgG19P
	q4RyzOTPtcobKSSGxohRdHl4EwCxC3lcKCPOevltlSBLsue4vSJuE7mVA7qe+3zDEqXztoLTGPr
	VDdzanz6fr+8Mov4eCj6lCSRsA0gGBz6mqF6X1aDUu4oGdOoAcptGfKXO1CPHphQTla+Sr6k5A7
	SrvXDFN73e
X-Received: by 2002:a05:7301:d587:b0:381:d92e:ecab with SMTP id 5a478bee46e88-3856f25884emr31511777eec.11.1796074271481;
        Mon, 30 Nov 2026 13:31:11 -0800 (PST)
X-Received: by 2002:a05:7301:d587:b0:381:d92e:ecab with SMTP id 5a478bee46e88-3856f25884emr31511744eec.11.1796074270773;
        Mon, 30 Nov 2026 13:31:10 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm128672289eec.11.2026.11.30.13.31.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:31:10 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 03:00:34 +0530
Subject: [PATCH v4 1/5] ASoC: dt-bindings: qcom,sm8250: add Shikra sound
 card compatibles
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
Message-Id: <20261201-shikra-machine-v4-1-5c7261806dae@oss.qualcomm.com>
References: <20261201-shikra-machine-v4-0-5c7261806dae@oss.qualcomm.com>
In-Reply-To: <20261201-shikra-machine-v4-0-5c7261806dae@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>
Cc: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796074259; l=1514;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=KSrSXEahZQMd224943c8LnPie0khXp4nfj+R+BunIW0=;
 b=nGR6D0byZmRk4NCv88bvVhg4vkZmj9LfddK1yo8u/J293OoSyxw7NJlpqxXGZ8fDeHmUJKbgb
 6O6ihM632wXC93J0lcx0rTDzO7jurxIFNzIRWrM/7sLw5BScdBoCqxq
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Authority-Analysis: v=2.4 cv=Lv0HWXdc c=1 sm=1 tr=0 ts=6b0deb20 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=IO9S6bmGf6N6HOI-BKEA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: Pw4qlVHws4KwofJF5JDEggY9ZrnV_hV_
X-Proofpoint-GUID: Pw4qlVHws4KwofJF5JDEggY9ZrnV_hV_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX2JCa0ha16NKQ
 wfTfshN1SSBbYsn8/vvjf9WKhUszuUqNkNekGrXeZe4DbHwxCCF/3EiLK8wYIx6DsV2aNmPC1Ct
 fX3JsxyEVDsf/E1IRxvTJweISp70ezs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX6AtKZ7ekHRSK
 5SnuaItdJvjtcL3/ACwEyYbuLZikfmRxgwkLFEX9oraooE3db2ojRS0PpELTCb3pOoMWAPGomLt
 qngHqMoJp2xIJZcpQD2rEFvWcD3DPiAWdxE+7Y7gmTw6KlqANyovlPjgSKtZZxqtOBNXueci0wQ
 JLcAIdJQpHJd0VqpuWeKBbRUE3ASqSqvIqQaQ+J5esRE7A+LuT+YCoj4SzPHVIh10K5kTdshOIk
 gAHeIt/OT1slMJEhTHHFuHDxciwfwpXX6i7fJvZ5oe4ZDoRNj3i8Cmxcd6IEYVVkYi/+QN80/F5
 lCXEheSvjswjT5MCV2fV6VurqgIn0NY2weLBjvicaIQRRFckvVYlRw3r+UJY1kG0dt2YZz09xus
 3GmzcKBwuBvBvyXQFMhA+tycUsSgQAzaMnIfy7Vz0Cuaj5nBCE8xcZPoO41Oit/qvXeOo/u5XRr
 HBxsiG07GDqgFhfXelQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 bulkscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300086

From: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>

Add Shikra sound-card compatible strings to the Qualcomm sound card
binding so DT can describe board-specific audio topologies:

- qcom,shikra-cqm-sndcard
- qcom,shikra-cqs-sndcard
- qcom,shikra-iqs-sndcard

Shikra EVK variants use different codec/interface combinations and DSP
processing paths. Describing these variants explicitly in DT allows the
machine driver to select the correct DAPM routes, controls, and clocking
behavior for each board.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Prasad Kumpatla<prasad.kumpatla@oss.qualcomm.com>
Signed-off-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/sound/qcom,sm8250.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml b/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml
index a890fa288a76..1dc164e2c73c 100644
--- a/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml
@@ -57,6 +57,9 @@ properties:
           - qcom,sc8280xp-sndcard
           - qcom,sdm660-sndcard
           - qcom,sdm845-sndcard
+          - qcom,shikra-cqm-sndcard
+          - qcom,shikra-cqs-sndcard
+          - qcom,shikra-iqs-sndcard
           - qcom,sm8250-sndcard
           - qcom,sm8450-sndcard
           - qcom,x1e80100-sndcard

-- 
2.34.1

