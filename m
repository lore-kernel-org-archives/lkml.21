Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343156;
	b=j4QAlNwWfxJXYBoPzqcfcI2ztzysGXMb1CeYZTJyNjhC2NVh+U0fuhB4vW9rSzFpTdw6
	 FiIt6/d63aKhGcQDh6VhJucEGwSITSnKr+Bs1sYuC4o4dZwj9mB+kx0DNwcQnjskXWHCx
	 +VHGJ5qpakYUG9ZgY9t5mmL2mmFcOMPyzggnm6wBSHqCBZ1/j9AP5iHn+iMiKkBsgEdyW
	 yNaXhzKfdpCzVpTiJ0ohHtu5G0KjpckPxk28dlmyUlifz1LWTKW+m3PcwuubkmiHC93jQ
	 7U7Qp5Ty/njkLA2vz0nmmYESxuM6Sn1FiMcnIIZqgoATAwJWqqurjMnAuegrsxKKuIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343156;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=;
	b=HoaGb4QxLS3YYWcCazEtsjPoK0525kx7IDu2Ez7QtUF0t1A7F0PwfYom7BRul9LQGfyM
	 xvn+TFupvBVB17McIluCPqZV0HjnP3ImjrjOFXQSA+Vq8YHfFrNFkycavpbgP8uEDKr52
	 v12oIJg+mAP2HbsC8KK+Gj23PBnowVO9ePuNRdr3rGV2WA/IZ+Junjn1OcLpNpqbCqAC3
	 5GygibFO6x+/+CSMhEfHG9EuXwXCe/Yy7QegE/YWW06qJfwr7jlTjWEJXYMW40yE9opw0
	 DSoZNMpB+H7z3KMS45Vp6e+QeRtWNJbc7qBPiYXOc3X8L+ry3O84Av87qQnSIHsLpCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SxBwqism;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aILeJ+8m;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C850606A688
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:59:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C850606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SxBwqism;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aILeJ+8m
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1VN8351413
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:59:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=; b=SxBwqismWfLtHjdS
	HrFieHnO0ZucZwuABvA5LWJwbyEt6eYhxBMKodfgcXicgTXwVdeIwsGj+RAXL1ZC
	wI6AkY7n/lWbW1KMmmdEB6P+oIx6QAFpj/PlX/zrippsM216suFZq0WlJizB7kZ7
	MHOP1b6XIiWRxv+XxflmuPUVb0D5Yq215evjBdc3o4Izczw0MQ4fUvttmnqDRZoT
	oD6Z1dRTgj1EFaVpRzmKP4yzEfVgyObwIjvDgrJCr0QwT6iMRp7IDHnCT1E3N3dR
	O9LBda9U+KqN3LG5i172qkxWUE43nG+aac9l/Yj1hkaBZ5Ee2wpvu7hMOLECVQ1B
	7IunqQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gupke-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:59:14 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso774940a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:59:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797343154; x=1797947954; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=;
        b=aILeJ+8mb8PibYyaZdUrOnd2CmT1I+2GQWMQw07ugYYzR0v7zFFbLss+nleYuAFMcE
         f4N7daZiElybMO5JRi3t5ZNeMHh8c55yBOYOh9LH/ePMfykwkdFvDh17asC3oFqhXLzs
         qHBpkmZbJB+SDra7tsbtkTzl8LZQOojWnwcla25Gon6mmPfjlnp58UGypXMe8jLzgJfk
         D7rRRQgT2cguJLk2rg86XNaPjXpq+i1Yc//P5ZDSWqoskngMfDB1OtagHzMvP+zhBOWT
         IXrFMaPmjkZrP71wsc1URbtdGeDVI0y8UOLWOtJYMKYVNs5JNbvSUfe16lj1MsoxQHgB
         YKuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343154; x=1797947954;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=;
        b=htYA1dyuIEFgbyn9Hpen0GKYGIe2rzf/F1YuMVQA9OrQuxCG9Y8INqYaZQR890kMDt
         +vWg5tYoXepCx9qunPVS5YmiH5xs7/perqKsrtgv/HKKY2BLcj4S/aYgH/y4yNe+HakF
         5Wh6UiR2MhBnIjQPYrLnrR9eEga6o0wTkJYSPIrF0nmEg1zz2BMMIiRbfkokQjAuwjC2
         JggDZcg7cxDVj7wPrtsefRic2O6WqlWC/isXIYzLdwqa3El2cMjeiHOt28roPdCoUF2c
         W7YkiY7SZ92FDNtLt0bThul136Jvn6+Z6+UwbcUKWCjNr086Om8rDpjllbQRX95ArP26
         z4DA==
X-Forwarded-Encrypted: i=1; AL+hErGOdAD/YguHpxWHqnRNkX30ItSgWV/hA28zpAwp247N48mJItDJsLQFSucubkzNBJWNR378tZ+J+3BwLXI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEyTwuYVbs7RzshmeUfiWCwIogNcQrmKQ6I3h3yEbhP9ZcMaCEv
	kbotfgz5moJf/LuqHy6tSxgo6rDZsuw6k3K/JMqybbNTxX/Soz+vuDO7p+QoElJj3sxgEfRhraZ
	JvPqKo1Rukj1XcQmZVUkGYTb6IHzcfSCmDHF4og+bDm3blwY9iANQxt/p0JESaNsFg2IsEIqhgX
	Y=
X-Gm-Gg: AZFdTZfuadjp1as1AwAvJAXWCtHVb0MmWdoQk5s+r1xL04V/CzBj5JrPJcJz0u6MO0P
	76Fi7HJHwXr5P3GrG9THDv/hJZ4hJo2YDkn8Qw8qHp2ZT9Y6FQ9WKb8SEYPm7bljToqE6gaiBLc
	QAHQ/6YMeO60nzuXERc1AZ1d1bhMOLRRy4pk1cAk1SCxKVHkT1hqHYL/DLcjMhG4ML/8Ggvb0Ik
	YMUGcX7Lhzw1nLSi2ASrIx59RGSZ5PeyDX+2SFbyg7T1/PcCfaeOeIzT1p7VDi8jMpqmVhfVEtr
	m9jHxo2puipFV7/Vsfem0KRUvACQHex2592h/a/NcJuuTp7Yu8e2sjQ1EE3qGk88AroW5tvZgF3
	41hdS2SQkWWMKbP40dGppH7MVjJYkJ4loEwURUTETa8R4yvs2gawYvWJ8fzPQgxNl0e82EQLCMU
	5aB/z/PjOyQgZ6
X-Received: by 2002:a17:90b:5247:b0:3b3:cae0:2b68 with SMTP id 98e67ed59e1d1-3b8ea02f518mr7315881a91.48.1797343153970;
        Tue, 15 Dec 2026 05:59:13 -0800 (PST)
X-Received: by 2002:a17:90b:5247:b0:3b3:cae0:2b68 with SMTP id 98e67ed59e1d1-3b8ea02f518mr7315853a91.48.1797343153505;
        Tue, 15 Dec 2026 05:59:13 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbbe5esm4318857a91.16.2026.12.15.05.59.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:59:13 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:28:42 +0530
Subject: [PATCH v7 1/7] dt-bindings: mfd: pm8008: Add qcom,pm8010-i2c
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
Message-Id: <20261215-pm8010_i2c_support-v7-1-928aeadb71e7@oss.qualcomm.com>
References: <20261215-pm8010_i2c_support-v7-0-928aeadb71e7@oss.qualcomm.com>
In-Reply-To: <20261215-pm8010_i2c_support-v7-0-928aeadb71e7@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797343143; l=1210;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=q9JvT+JIqK3fZWs4DQuGy8M9AU/9c4DPtcBX1hOvl1o=;
 b=vDfXEymqDEzUVlFKpeWpYTSDLJVjMaO5sXv6cNOP7qCTT5/4uiU1fWDbZlzzqNxDpf2pccQOl
 vNiCTPlXF1kAC8vCBKomQEVNK3qG6YqCeMEOUwlrxcg/sq3jIh9pjpK
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX+vCpzu0402J9
 kwondg5gYSqkOj3OjN+FLw3naY0F5NIHnrlCx18cvK8hgvD7+mK+SCOMqCAkwi+18+MCSXVad4D
 ozqftetOA+Ai19S5/DSOiRQuARDjlzU=
X-Proofpoint-ORIG-GUID: DQNc5noULgMe4Yrm07e619K_Q_MfAcMn
X-Proofpoint-GUID: DQNc5noULgMe4Yrm07e619K_Q_MfAcMn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX7M9W5Oy4KFpo
 eDS3JeHC7+gIU0TmvCm6geQkRnZBzojCExr0QfO8FcmqEiWiKiixZhUFUlzpxMhp+Myed5Xx3xJ
 vNKYpL5m9fmVuhTiZgl8PFSGx3o5kTEZDYareDTkGz2W3Ysr+PdXwWSOV+z1XNC77TAp0nZMKa3
 mBSDsolYz70u4JFj9anTmYYlWtqMyLjPxlc3mDYYJZggB2Ad3CLEb9KoVq2VUm2qNNA4KE17Lv5
 ZLM3dlUvlmvOvp67UPLIOTN+LCtVdgFA9Fn//RVQWz7Pri32AUbmEYhxHKM/qwNgFF7F4nJpRGQ
 +X1skwPFGevSIFNFLXj+b1NyKtva/+R5Y1CTWMlE130m8bPd1GI86G0k7WiUXnXniQSM4DCYuHt
 OJ7NpUsWrXcKi8KaMjoedEtzy1XgHv7Dr8OMRYBbA++CTIoYB0+Z0h0lvvPB0Qz578iPFR/VoCY
 1RlooOttlajCPgZkSMw==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b2147b2 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=a7mYcPY1mUh1UVlms3QA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150055

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

The PM8010 can communicate over both SPMI and I2C, based on whether
GPIO1 is pulled high or low respectively. Since the qcom,pm8010
compatible is already taken in the SPMI PMIC bindings and that set of
properties is heavily tailored towards SPMI, introduce a secondary
compatible to handle the I2C case.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Guru Das Srinagesh <linux@gurudas.dev>
Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
index 0c6e1870db1d..2701aa755f31 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
@@ -16,7 +16,9 @@ description: |
 
 properties:
   compatible:
-    const: qcom,pm8008
+    enum:
+      - qcom,pm8008
+      - qcom,pm8010-i2c
 
   reg:
     maxItems: 1

-- 
2.43.0

