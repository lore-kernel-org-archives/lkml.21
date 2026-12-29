Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548130;
	b=IrZVBbA4Jax+l8kzU+GnjOI6raoBAMJgPj/y8rLN47bQ+uzMsQzEAH9ExjtZxJ4aA3fG
	 wcRcZtTO1A4Mj2Js6riwXpuOdEjwSnSMpIbq7Ev+5L+X8ld99kXuzGqUis2FBwWR/C3aZ
	 jcnGf6bzgOzWBacskEoYltsYbmq6TWUFL0Nhh5rg1qpmf0zu60KT7NAeMJQctiaHFAQhL
	 QlTvuUKRG2JYV3IcKg+td3TnSbrI3uyRx8/6NKZP0wuQqkxgEVLkJVILW03gDkUrxl32K
	 ztrx6it34ISC9EUxfrmUtDXAwukQV5pQWwyX3wnRBsGzP6FbvhawISg1ZW3sn/0niNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548130;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zS0e99tmFT2KcfCwM+gGFs5jEz9F/Cy7nI6z6ghk37I=;
	b=2ZRiTFACJ1Pp9alA7arV566GKTb9iSAm5SyYODDKbneqWMVyCPyAi13Jtm3uvsPKUAa/
	 lNSEBXJ5rBxR9tf+w0UpURLMsaP3qos1p5IWZ0gKWF1hQF7kT+1jV9ynHyFC0Qxprw3Fw
	 tYHUNpNJrk/ODSNFKoMB0Snb1iLfcq04U3s2YgU49fMl+Z+oq2tQidVCqahDBjh/jbnX5
	 zH/ObF5FaZ2rmbFYSSz7WaILE6qXnAD0aLMwAMmvseaHUmr1cmJU38/QJaOwQSAiZHw7b
	 lPvRbDukbe2G5tkRnYiF2VSDjXzJD6SmndbLeFHjyacvbNqa64lntAvJXmDWJ8LXYMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i3Wf24GH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QBEqYPZD;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37FEB606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 12:42:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37FEB606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i3Wf24GH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QBEqYPZD
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTBkool2066675
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 12:42:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zS0e99tmFT2KcfCwM+gGFs5jEz9F/Cy7nI6z6ghk37I=; b=i3Wf24GHua6YIhle
	srj+1Y00yx2bzswfjldhFXGiTmijCZooL1PEIju+YEiDoZsbSBMQNDgMPOrihRPb
	LMcspW7nw8WGGdVVJHlJcozVMEZlMYj/43svbNa2NSo8lxtRqO0mFsGX1VhCGxiT
	XgbQJgABcZJ/kWfEAVe6YTw8STTRzQoog+ngVtyPtKGOcVXiY+TexDZgcZJUXL/V
	CkdjJ+iwwp/SWC4mG1lFdEsCqjXuAQUUWRiw8U/YMawpuPtscOKxYtW6pWqaSyR2
	k/OTrIBlCdQDdm24R1Kq1Y7TpyKaYp39B6UhBY1AIW/PzTxn+2YZRjo0gS/kTfWs
	d7JjQw==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juuyd2x93-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 12:42:09 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bc6cd56a05so2877976a91.2
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 04:42:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798548129; x=1799152929; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zS0e99tmFT2KcfCwM+gGFs5jEz9F/Cy7nI6z6ghk37I=;
        b=QBEqYPZD9ow4wZumGcqnHml9djoHaOKWUcd84id6++T9ijoOhHUBGFpkj2aMDCbUjz
         DONpOeQieC9tOhRWh+2RSh/97KoxEUGUZ93IrNmOpph2oMepd7Ju7gf3MUq+2zs8HNqR
         tuP3kVXGKbCwAD0p1auSqERNulry7m4TtobpCXlq2Uimt40l8pbfygPTJ8s9d/fIilf+
         UdI6uAq9syvCmvKM8dcvUWbNYIx4RdUVh/LXEGDkF0cCAwNFOFTrftEOHT7kgNZgA6dG
         wYdgNIoeuMvwaVv8UNHnNEckEZ05nFXY8NaQUJ+bdfO+f8Ee+SIlf0I3UH5UO+dXjm80
         huNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798548129; x=1799152929;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zS0e99tmFT2KcfCwM+gGFs5jEz9F/Cy7nI6z6ghk37I=;
        b=fFE2GP3Aki6p1BirUQ/PHwEmt0EO8M8/hJpRDIci9nLela4zJvPnxdbyYf8B6UZxHb
         mKRr5Yv4+yCQOkxlIafPDcpq2xsTLW1BGLkrzh+Ar8nKUMHcrwfkql1m7IOo2LCbJF5A
         shO2utMQX1N3hAd9tvdwUJquTk4QMgnKoRvHLw4lRZVGCW5h7QX1u8bqVxd2oZlFhZNl
         iP7ZYXaaAAFEEh68I7u5GNRdwnP7xBTBGm68lIi/Cgqyvmeczkw3PCiAv/HfFyo+9lsy
         7e3UmSh0OXQs7JS/XcvYpEtgXmwSuPq/xq2rz8rGCplOasDnDbLQO2b3h9Bqd2ImvLcY
         C1IQ==
X-Forwarded-Encrypted: i=1; AL+hErFKwAQvF9esYyuvT/fAccHwVB6sELdcxNo5ePohrd5aeA9+Pp/WcjjrFwcROcL4xhuw1LlfzhT4Q0FZmv8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFrrHc73UwJrPBF82JHvLb4aA3ffhDJymo0lCz+H3NvSYdLlfLV
	+Flgi870ITiq7EChMQOqdbnD8Cke8XBUZvknRy7AJ9Z4CdoO8cOaNPEz41pn+rtqxIISYvSzrbv
	Tbpu/JdzqjN7BnvEo7OQgoLraNuSWMfX5CwNk8+kGetZ3k8T5z2bfuThgUqLGG+IIbz0=
X-Gm-Gg: AZFdTZdT7UkyZCMP9viY1ZxUVnetvqiE0rYbYhlNIwZaSc3FiNZSHFKdkk13YL/OL6/
	S3B2N37v1ySPVAYrCcS7g0dvJ9iQ04TQezwdv2xKNmhdDfPakL6YV00ouvF7qNck8p6Sv0kEqOH
	wCYCMZqDBCUdGQwvfM56H1G52NtWj6ntRkYOP1Spg88LHwO+zxKBfD6/svTMBFDN4d6SFzPIOgU
	zognBKOPLbA6cLp6ChKjlzcW3TNDc5fCtKVNMRfx3irhwkiKRLKuhfFSNEph5UeDIPJ6ZNDSCqX
	fmyj4RPRWaGnOXlCMH/9M7I7PHUujCNCmcOxA6BuSRdQT5LEkGpS3oxzhwqcDq6NnOKV9+ELwfh
	aY7jTyhnXKc8l9LRMZ6vMTMW8bwahNwCO3blyuVzG6tQ4A3FT28QR9G0d3z/sWIaaYOEs488W/6
	hu14t2W4nE7Ubxtg==
X-Received: by 2002:a17:90b:52cc:b0:3bb:74d4:63fe with SMTP id 98e67ed59e1d1-3bbbbad09b3mr18684647a91.62.1798548128858;
        Tue, 29 Dec 2026 04:42:08 -0800 (PST)
X-Received: by 2002:a17:90b:52cc:b0:3bb:74d4:63fe with SMTP id 98e67ed59e1d1-3bbbbad09b3mr18684617a91.62.1798548128297;
        Tue, 29 Dec 2026 04:42:08 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbe762eb75sm16062134a91.3.2026.12.29.04.42.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 04:42:07 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 18:11:30 +0530
Subject: [PATCH v10 6/8] dt-bindings: mfd: pm8008: Make interrupts optional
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
Message-Id: <20261229-pm8010_i2c_support-v10-6-8aa52effc7c0@oss.qualcomm.com>
References: <20261229-pm8010_i2c_support-v10-0-8aa52effc7c0@oss.qualcomm.com>
In-Reply-To: <20261229-pm8010_i2c_support-v10-0-8aa52effc7c0@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798548089; l=2840;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=GxSZb/Nk+WBE6c67rGK9NrjbrZk/XW2iDxGDmpXgwws=;
 b=Mr4D2/6QfHQQjjzNEuEyQWFMKA/PgBCz3U75gH8MV7247Q2sa6lXXhM8kQDCLysU2zytBNq3L
 JVMkrf48oozANZlBLHzJb0yGlZEMFR6LFWUsz8OcVqqUsR907Us8y+y
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-ORIG-GUID: VWEB48_sCjAGCqpAGn4S8fFUO0dvtByk
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA1MCBTYWx0ZWRfXxnDe+cHrEs+D
 kwDCmnV3takkoKtRnSlJdz53c8K4/vvw/cbADKeDXVBftzWhfHt0yOy4lD/MZGnLpgekCy9NQ14
 klAHGhoQxaWXc6GHexJ2BOU2szr2P5s=
X-Proofpoint-GUID: VWEB48_sCjAGCqpAGn4S8fFUO0dvtByk
X-Authority-Analysis: v=2.4 cv=Ue7E26SN c=1 sm=1 tr=0 ts=6b33aaa1 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=4cxIWt7mJY01c5oq_VAA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA1MCBTYWx0ZWRfX/SxbWCQGQRyr
 aHjVk5R0Z9j15CJXMPDOItVdKy4df874Pm6ZmTo8OuYD+F2eUC+9qk/opnsc77visA2Ambdrurn
 Qejaa6yVSc/IoEydX3Wego9O/OcsAw2A7+8pNKv0rVVFr6OEscVOEr5hrACjuwBj7iX2A4Qc4Ib
 k0hSKIF63U2nWQ8PYCzHjvCRy2I22sS9Y3Y34lTPeifc8Hk+TOC6EHgTOmexGF6XZF8XvtG410o
 3RZoMY0M65WTdJ3QILfaBBfn2AnDnusxAlU9O2hc0w3Z6ugBRgJUA399cfyEDN0YKBPtgbbxydi
 MJvNSuCxU9x2sCFaZdAicsuNX1u0+d30kaE6TjHmjKvT2mHjeXX0MNYbp6u+94VvX9cKPVqxHwB
 t3LPRXkQu/6WRvd+wBtHQMP5i8LdQm/qy5m4OMUp7mL9o8f1vyS5Tq1I5NHXQzP0KFwOMKVnXrK
 RwWXPgTSV9UJ4dLMXFw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 impostorscore=0 spamscore=0
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290050

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Some designs integrate the PMIC with the interrupt pin left
unconnected, deliberately. That of course compromises some
functionality, but the core function of programming the voltage
regulators remains there.

On this PMIC, all internal fault and alarm sources (UVLO, OVLO,
over-temp, LDO OCP, temp alarm) are combined into one signal and
driven out on a GPIO pin. That signal only works once it lands on a
real interrupt input elsewhere, such as an MSM GPIO or a peer PMIC's
GPIO, which is what the node's 'interrupts' property describes.

The same sources are also what 'interrupt-controller' and
'#interrupt-cells' let this node report to its own children, such as
the qpnp-temp-alarm MFD cell. So 'interrupts' and
'interrupt-controller' only make sense together: a node needs both,
or neither. Use an allOf: if/then/else to require 'interrupts' when
'interrupt-controller' is present, and disallow both when it's not,
so a node without 'interrupt-controller' can't still declare
'#interrupt-cells' and pass dtbs_check.

The 'then' branch only needs to require 'interrupts': the common
interrupt-controller.yaml meta-schema already requires
'#interrupt-cells' whenever 'interrupt-controller' is present, and
dtschema already treats a required 'interrupts' as satisfied by
'interrupts-extended' too, matching the existing in-tree qcom,pm8008
users, which all use 'interrupts-extended'.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Co-developed-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
index 19db1cec4621..4354cf8843ed 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
@@ -113,7 +113,6 @@ properties:
 required:
   - compatible
   - reg
-  - interrupts
   - vdd-l1-l2-supply
   - vdd-l3-l4-supply
   - vdd-l5-supply
@@ -122,8 +121,6 @@ required:
   - gpio-controller
   - "#gpio-cells"
   - gpio-ranges
-  - interrupt-controller
-  - "#interrupt-cells"
   - "#thermal-sensor-cells"
 
 allOf:
@@ -141,6 +138,17 @@ allOf:
                 regulator-allowed-modes: false
                 regulator-initial-mode: false
 
+  - if:
+      required:
+        - interrupt-controller
+    then:
+      required:
+        - interrupts
+    else:
+      properties:
+        interrupts: false
+        "#interrupt-cells": false
+
 additionalProperties: false
 
 examples:

-- 
2.43.0

