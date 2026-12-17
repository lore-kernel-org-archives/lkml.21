Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797479812;
	b=s40YCa14gHcRyaPG/i4yuJVEWHPJYqjL4mF3uflNY+r8oLywJK6No1GzV7a/UkEIa+p1
	 +sanQxZ0G+nxJxDr9UUAmAd/vwFgw1xUtmdlHaKM+Vvau78X+UO90FwxWPrMEEpLHZwR8
	 nPXl0vuqt35SVSOj7a0h/L8VOCCl12sRQmNtEYZC6Sc2bpKuJMU25+NxrWy9oDDcLqamm
	 ANvIpC1XNtDoBRtCMNppvLzGS/r/SITdFORW7D6jZ5at3sAIMY6vBCSXbSiYgKCFTSkf2
	 fmBsCStAIsc7BMgHV6SmNOuZgQjkc+PTBFa6XQ5fqRFSdg8fm1PxiczTg7hMtlkKFEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797479812;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=35Mj2Iljd9l9WyU63KGkY840ql0YrABroak2t9bFlWY=;
	b=KaNk1zajizruyBNh5snHWquymG1fUV52tU8fVEm7ApQd+X/YpNTX9jfAQuEPFaMEyC26
	 8CeguCqH10S8+bD1llCv3cGnO5efzxkXiEBAefOOQ5lBdmL2FzF2vxa01LJ104fU2nyh7
	 p1IlQqI7ALJgt3JJW7XK2pFKZNjBCQZCzVWm6KN2BX/fP7Ngn4mLyE7fu/jSHOoOMrEua
	 LUY17p5ziBepZps/BTZ9fn3GhGdOBo45V+H0GTKuRq80PeO4XJ97FJNcqSxWBMQrV7mUE
	 kYGwtVNCWWi16YBYxkvAzAUdHCwFUPVtXr48LofI+G3oyh9ZvPibt3wCD1lfK64UyHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Oh3sCzFX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="hC9S/ZYX";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD5AA606A321
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:56:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD5AA606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Oh3sCzFX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hC9S/ZYX
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bNbH4158367
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:56:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	35Mj2Iljd9l9WyU63KGkY840ql0YrABroak2t9bFlWY=; b=Oh3sCzFXADBLGt8D
	y9ZjDRkMkPPBxKFSWag3NkfkHrdzCk4r0zGVQAawikdBpoTmTj+H7GtEEDseWL34
	10d9ycj+WCuT1GskS8dN2H3+Zsj6ct6rtocNYWDnUu6sQjpExldy05OrSboJ1smQ
	nl1f9r6IyA856JTDj9VF9sq4RBtslPJ97hcPoBbfWvCCHnBTyfgkKe59NO9ER3H1
	xkSZAYVb4BeZIB9uh9y8gMephSVHopPya4NiJ0YETuTsaOn17UfdrXDraK8Fu6kV
	ZC65iLgJ/u4tVLzWO7qvH/rTAomYdkXycZ3qtYLcbf4lYugWeHNaDdu5NTg22yNa
	OyOstw==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn1q6q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:56:51 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e3b16ae735so221720b3a.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:56:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797479810; x=1798084610; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=35Mj2Iljd9l9WyU63KGkY840ql0YrABroak2t9bFlWY=;
        b=hC9S/ZYXENrTnIRHuxP9ER9Qwl7QanDcVRZo/yNcWok2Krlplimj3mOe7qXykuzwL5
         NeEv+MMfxMR1bbHCGj4Wh+3QoXSoEEMNsmGTtTUdqMjGpovHOKl0yEhu6biPmWoUlpyk
         C8rsOBYrGxY1bXfRFMcXjSu0CEJx2pfnCbVn8pZ5m3zUEqrsheQwTL0n/y5AOi+QbcOK
         lzmamWKj8JydvRIKWwvAiTiYWO7o3dB4rvxLTCu3vUiwCnpxgoyp32NIiaDRok4Tyd++
         mk3wwAMHkingmeY3Jji+692xKz4ICA/zEgGU0DH2K5tqeS1kJ5p8M7X17e4MZdG4vFnh
         XbKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797479810; x=1798084610;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=35Mj2Iljd9l9WyU63KGkY840ql0YrABroak2t9bFlWY=;
        b=k348WUHKLLWb2rtJeTcCxEJ7jEi44BTgyZTbzvrjjJbVaqTqgKPJ0XHsDj+emuf95h
         fDzdorDqgym5kSuCzKsk6186I1vTlnaQWcJNJzUWirhEu3c3txhbiBvONV26DnwCCVAH
         BP8ObRJSA9u6S2pWhWWn1oNbelE5VloUoN/Jn5qQVHxiLNqEp5Gz8x/aD/VeCVYxzYqs
         SJ0iwgteNscDnopSBS6hZaaSAOxTYqOrKmrdf9JMw1agXLmyllky9LO96L8lDfY65ILU
         QTl/DKGyXOllmeOVvQDagJeVHMM0BJ+xQva3cFqOZ1cyKkHDSSrUS8CJRzOBRiLlGIHW
         KyWA==
X-Forwarded-Encrypted: i=1; AL+hErFfWJeg1jaQ9Ah7hlgUENdMiAUcTpfslTXbBFM4js1f3WPN77ZOnR/ZSot2FHocQEIV8VSlGyNqq6gsj4E=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWso7hJjArN9AVWYVoBJjX+VQik0dZCoYQ0tJF0NYD7P56ziJZ
	xMfoN3+wOzv7xQ4YaYr79v4/dngWXK1548DHmTnpkjpYcJvH6ZRXVp3tQmluq9wHFvYLYS88gAS
	Nmj77XUAK4V4QDZ4wrOheH/g9hkGUAJrJ3KFs8i17y1/YGq2fS3W57GoPel/Q0cPVhpA=
X-Gm-Gg: AZFdTZeY+aV48kdNfBnVdFAa6+dcXCRtDRPa2nTRY78GSVp6mvHGUIlQwwu3OLtd5+i
	anj18rCmqzTN9WlonADIsPVivXcy8INdlnQ0HvTHzXqh5ot6Qk2AOXmUctJz2oheoeNy94XZzPT
	9TDkqk4jxkVV/4OYvvHlOocLzU7W7T3AueXstIC4qR2D1bOuBYDrU2iZHO7wPp/8XR+pqlPvpJE
	Qf+C5OGcK0g/nou1hi2XXO+y6JHs5o9IMw9ByJNrU3STP47m2/bknaAT2YlzQCoVButh2o6SEPG
	Z1h0hPA1M9DlloXVgZWAqsZPqg4MEz5/y9rjBQM5lEu3JSP3Lsg14xjG5oIYtJGtya9YccwgJjS
	zRc3U48PF+xFBCzD0iviY87a6+Vhfcbmc6pSDLMuWxcDAIR3a3j6hI8ITChxDxhKF2P+1rg/Uft
	EcAeaiMFxr
X-Received: by 2002:a05:6a00:179b:b0:8e0:71f4:6162 with SMTP id d2e1a72fcca58-8f2112226e9mr366726b3a.53.1797479810284;
        Wed, 16 Dec 2026 19:56:50 -0800 (PST)
X-Received: by 2002:a05:6a00:179b:b0:8e0:71f4:6162 with SMTP id d2e1a72fcca58-8f2112226e9mr366710b3a.53.1797479809789;
        Wed, 16 Dec 2026 19:56:49 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1af6bbsm6852982b3a.38.2026.12.16.19.56.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:56:49 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 09:26:07 +0530
Subject: [PATCH 05/12] dt-bindings: clock: qcom: Add Seca graphics clock
 controller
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
Message-Id: <20261217-seca_clocks-v1-5-9ecfc2684fc9@oss.qualcomm.com>
References: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
In-Reply-To: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Taniya Das <taniya.das@oss.qualcomm.com>
X-Mailer: b4 0.15-dev-aa3f6
X-Proofpoint-ORIG-GUID: VFZ9XGWMNeEj5jM_4xNlYD1aqb47pXWU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxNSBTYWx0ZWRfX4Z6MF9VBQdMW
 V4I/BSOVnRPlql574vyeYA4V6Gtzt0EH0m+u8ht4j7fQYPwH9011xtb10XGUAvoZD2O2JDPmgZP
 Vhvx/nisLf6oWz93MlP/UlzNPZ+HKD4t/TkDV1w7J7wWFLaYZbi4tsRimHJo6JyA49cpomYcr/D
 6J0qnGdxI9nVvt3ppiYZqKKaqFdhN0WuvqN/wibkwyntT5tocbf3fHmIKZ4b3qvfJDHvLA2aHTf
 nxnrkMZEurk7B3w9LlN+32iXiuJI2yI7AeV9koNfBsr8ZiTd9mH7a0zDb+htlkBslPqkbAkULDL
 JDttKByNURhA3xRz/UBKhMxzaPJf7vBRxMnm6WJ+9V2ninDghIw8M0OoTxH+OQj/t+vsW8Cjkz1
 8cgs0g3w7daTcw8fJnOrXeHRiyw314T0S/d/dJsMo5zN+9U72R/eXsZJPjXWcAnf6pOognV8GIf
 sJL4blyQYts8jqHHRLg==
X-Proofpoint-GUID: VFZ9XGWMNeEj5jM_4xNlYD1aqb47pXWU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxNSBTYWx0ZWRfX3znnkbjo93Mw
 1IhxOHl8TNgneQ+HhsP1KrVZPaRisc9G4mYLFi7xoo2ViduTFgkuTI3ifVf530W1Uh5L7GYy3Rp
 vb5IZb5sARBhplY9ibYZqUekLGV9Ma8=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b235d83 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=3nnXE3CYK_EmFK0bisoA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170015

Add the compatible for the graphics clock controller found on the
Qualcomm Seca SoC. Seca shares the clock topology of the Glymur
graphics clock controller and reuses its clock-ID bindings, differing
only in the PLL type and the RCG frequency plans, so document it under
the shared Qualcomm graphics clock controller binding.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/clock/qcom,sm8450-gpucc.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/clock/qcom,sm8450-gpucc.yaml b/Documentation/devicetree/bindings/clock/qcom,sm8450-gpucc.yaml
index e62e6127b06f6b9ce947e9ca08ecdf2acba17db3..7a367fd69769cb329a77b0932c4bc2c06f3e57b0 100644
--- a/Documentation/devicetree/bindings/clock/qcom,sm8450-gpucc.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,sm8450-gpucc.yaml
@@ -41,6 +41,7 @@ properties:
       - qcom,nord-gpu2cc
       - qcom,nord-gpucc
       - qcom,sar2130p-gpucc
+      - qcom,seca-gpucc
       - qcom,sm4450-gpucc
       - qcom,sm8450-gpucc
       - qcom,sm8475-gpucc

-- 
2.34.1

