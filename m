Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522773;
	b=kBshs0nWBrQrKRR9aZbl1wDK3hm/+TTgewtLHvzFJX7cpPp2c/AwOI0/lrdyQhN+qkvJ
	 +twU1mpvdZfPKP8R5lAbyt58gi0XzHNeFDezsrZ2p/4nZ9NWtbItbSS+NvtEnseG6ga/6
	 z73Z4Ycwok7Kgx51v43g0qhLnP0vh/VteFdlnzLRRhcj08Mxxjt5R2OAvMDl0GlnQUbBU
	 4FELcQrDoHQFpkiNq/bXmQSAmV0lmuCtNQdP/UqSXLZV0INKfQ/ZuSVS8ZUwthdnSE3+h
	 9LszHU1vYttREzDtRdD5u6ROmbm6orMo5NFSrZeG/AZzG3ODv8VieBuvP8Vai54V/HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522773;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=GaPrrZfEJKeFD4I7cliQs4OhuvvY3XS8Ix1Pu3KqWkE=;
	b=PF9tDc6wZ0OojpdkyEhcWlByMW2r3jEzjj5MUCkACAw3ZapyBUi5rT4NkDi92ESCGTVV
	 LG4GN0+dwcq45US1Exo5VARc6UyaRsMoxWb0k2nOaCFRbhxMYsK0HVFujzUbyCHAb0ODR
	 E2huj/QRWK5rjxUfjLGTfq8xlz6kM1wv6l7Xn34dBQNKuhLJMrcsKJH14uJeJDYqe08sO
	 MVm/jTE7QhAWSvJx586awy0SwNbaZErQEhR3ya168otDDxwAvxYKSjBlbMvqJiwzaCJQf
	 kEywZ++6eOhCwWpOSVMDM2mbozHD4JflP3KlL5w2TcSJBWqJegU/kOrvn6DgrGKY6MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XWkvXgvS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VSWwYevc;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72B78606A69C
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:52:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72B78606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XWkvXgvS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VSWwYevc
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHFcaoH1021862
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:52:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GaPrrZfEJKeFD4I7cliQs4OhuvvY3XS8Ix1Pu3KqWkE=; b=XWkvXgvSEJyKi/IR
	06huEvPlr2RfoUBFlomGr3nto76d/+K42VDAqXVCDCaP153BbFA75RBawxftjWoF
	RYRVby4LA1eJwrKZ+HimBTjS8o2yFVw5jvJrSCf3AodvB9Hn+yNzvhN0+o8jK/1A
	iSu7quO3ZuzpZAtSyVs9n3NqCxKuFfhTvn/YgLfT+/KK78h4B944DZs5IHo4h9hQ
	EV/IfJpiN88YiDXnmPDsudBUjkhlDgaVUXSxq0E3NdTm4ypyqXls6GND7q8miaQT
	q0xnOp5OU9t6IBiCRHHPEQ5/ENinOYIiT59P6CZWyijFi1hVb4LYAezjwm/5uc+e
	1Cvd3w==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmbb2sybp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:52:52 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f045c61671so787431e0c.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 07:52:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797522772; x=1798127572; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GaPrrZfEJKeFD4I7cliQs4OhuvvY3XS8Ix1Pu3KqWkE=;
        b=VSWwYevcijghJz1XWCmJtwqD+MWX0FIkdPcj9256RpL8sKWfemVQQGBeEInThDS8az
         wx3C2ynq7ikAz2x6SeyERGRwyeFUQ0ubO4DSYdA2Kf7GBoPtPZLnmQI+oiCd+PazLajt
         uJpYVSGqqMjPQpplmgioJm38Q0XxUkM903iaxSn3r2ulP/G8PnrYhuX86NiRwUUQfz8g
         Xymx9jVKv0IwpJKU/R4OBHasv5yK1CKTALn7J+2wGGdwLgr8K1VUTSsQIGlTg9mbgEgN
         n5L6EKvWEtFc7FpctL1NIo3aIbDkH6+u2/fOhmA29+hTG5cYy9eqSa+SP6CbOK56+aBk
         c7lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797522772; x=1798127572;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GaPrrZfEJKeFD4I7cliQs4OhuvvY3XS8Ix1Pu3KqWkE=;
        b=UWPYrK8QhXGuBhHuL8P5HONeEljhdoawowSocJRqutEywwUohpaqO21X2Peu6UsO1X
         DjWRO2rQiPI2P0oBf6lCM6BdNXzUs1EB8GafuR+yEwbVNwsyIAa0FhGhU02OAteQktDt
         p9zk6MvLzdO0ei10T9VYtmNL7Qe9CdprHTqdmst0oWUpc/wvBQEq6F9sc4XB3ytXGNQ8
         G1viZ/wlSv4lx5Q8B9Lfmx4ykuP7dDqnGg5v97S8DQoNSFeaw0ulaixQ3Ww+6pMC4XqY
         zWGLvSiOBMD8fjehl4mJqt8WcXUiQ0AHgu32f26wVHDkwRgRmeMH74ZC44CwlT6B71mt
         hfSw==
X-Forwarded-Encrypted: i=1; AL+hErG+TNiDxKHQ1f7V7ZduqZBF6iN8BoIK1s28SBPELwe2pt9974fMi5LK9hjO72XZ+mGrRxg2zgiHbMI44J4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGk3fxVt5SOzcfTQ2QZ2fbSGZpXb4uzD9uZMiOy+dCiyW4PTpQC
	VQgbUbIr2uKErVYnRlqWHhi6BvzyCLXaPb34A5Hn4UHOht80lrf2BwYERNY8tjwoE+XcKcK1mUR
	VIUfaBYT1td0xKyTin/0yRM7ppXsKt8doZ8ASJMtyuXQJPkv2rQ3idHFe4/5d7d/zsEQ=
X-Gm-Gg: AZFdTZcPuR4YaQUcB/un9LKq7ue1g3qMA30UwendahHr5NaZpfzSKWplRSrf+RTllaK
	QzM1B8GR5rzbPGR3h0rEWnddoUIU1Dl4bP2MaSTR4qdVKHgHXEYu/eJvjRa04zHQ3OLz4Vzd8Fn
	keeyiVBkfWgosc1VSxr4tuLP5+f1HB3raJ38uwPrB+PME/oB777ZTzGkR0tqjY8eBK284PTtAVE
	5KY2dCDxWXUjd3in79n0NffE64ErFDw40Ii4JHoD793jn0wnOK2aDF0lZLzkkAAwhdfXRKxqbYq
	G6kuAg1s1GcU+o5uyJ3Hvva4Uie1GN+9s/deIR9pldZKgqvR8LpoPF9qTsiToZnM/NBOws8ooFi
	y0GSCAfwEJ+FlaBksWrvD1+y0Hx1V21d/24OurqBXTGPcYoG6Y8l+aoQ6BzNzhe/U9PRxoqxsio
	2eKWFsDHGJmbbtpJsGZjGzF+akFbJR5XE5Oyp6C9AnN0KUC7vNIBZ1EeRLcOKSiivd3N5f4dNaL
	g==
X-Received: by 2002:a05:6123:a5:b0:5ea:d2de:eff4 with SMTP id 71dfb90a1353d-5f1bfb7c4c1mr1118281e0c.22.1797522771515;
        Thu, 17 Dec 2026 07:52:51 -0800 (PST)
X-Received: by 2002:a05:6123:a5:b0:5ea:d2de:eff4 with SMTP id 71dfb90a1353d-5f1bfb7c4c1mr1118250e0c.22.1797522770963;
        Thu, 17 Dec 2026 07:52:50 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41d11dsm16432468f8f.44.2026.12.17.07.52.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:52:50 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 16:52:42 +0100
Subject: [PATCH v2 2/5] dt-bindings: clock: qcom,nord-gcc: document the
 Seca GCC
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
Message-Id: <20261217-seca-gcc-segcc-v2-2-09f0e80870ed@oss.qualcomm.com>
References: <20261217-seca-gcc-segcc-v2-0-09f0e80870ed@oss.qualcomm.com>
In-Reply-To: <20261217-seca-gcc-segcc-v2-0-09f0e80870ed@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        netdev@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1511;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=ZlCLci1zQMH9byqHIf9kFDw/oIh8HO6HHj7T9yk5JDg=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrJAVLdIa8dwyzb5NokHjzM0cVuRSGZjz2G1d4S
 kgwpSLn11iJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayQFSwAKCRAFnS7L/zaE
 w1ASEACcxA4VB1kdDNYEkrVjWIlO9s+ZGiMoO7eJUXsnZ8IyBO8+jywezdcWLFC03crEvtnMFZ0
 xYWnt1e3nh0hIlOE5Ysub/XqReIZqTltLzzYwiqKzjyGlpjAoTDN2FuFXlnKes3bi/kwuC27VWO
 Fw3vLu963mphO5OKXKj5FiN0zGF6O1xFE0wJySUYWk2pzpibj/2usT4MfCWdF7sM5niavCydzL+
 z9dB+O3J9vKAPDKBZUQaxDtDfiZZLMe3zgNi1ZwaRZATb0j3x1t0C13GtKj9ybjNTEBzIDGqazX
 nJ6hSc2rx9Y8MwJF+X4ZkVwy8hs2VhCWvAaaRpqzLANRBv3xlwr/68TVPvu6W9pUEYHRzTOMja3
 GIhqwbReLYzoItbLtP6mARzr1VkZMaQ9AO7gJfxQtIuGu1A143IlUDYSRbMeHDjxaGxksRf+bfu
 91nzXHKw6X2p1x1HTojVxkB9wg0SFjcoyHskiCjHbpaneLYnj/9H0GOEuGr92QiQvGpq6O+YSrT
 L0icImhKT6GSkeHsQrG/E/HPv2kPwX+Q/mH09W7EqYFyoic6iYQL75KoPLYMZL2N9oqLxHuJhwH
 BmPQ9QON0droyKw3qnIws7EgqlzcZbcXxXPcaQiMC/rsrUbOoeqrptnz5E/C7wGkC8s2PdFsrwr
 AXFCPCRpsgIiQLg==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-ORIG-GUID: jDEoAYJOLkVmJmRIivL38P1tyyXJODf9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2MyBTYWx0ZWRfX3YPb3zHaB8mg
 tqo53CYvxuS79VQMx9RIFlawluIiT9hYKJ4T38I6RaIJvn1UnSQJrtxkBbfHxJWFDFViMf3T3cM
 oE58EFVtsTF0vy6cGHL9URLEVbgTt4Q=
X-Authority-Analysis: v=2.4 cv=WrW+otfv c=1 sm=1 tr=0 ts=6b240554 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=kPAh0rT2hG1j-evoSlcA:9 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2MyBTYWx0ZWRfX5ITH5mkstvDn
 Za4mRAo+wF0yE3/pCDar6ML+K4mv+ZbHFKG+r555Q73fMeb9ePD0ZjgAqCXB7nrAgzt0CfchpGK
 anJ+O164gsow/Go0WatCPuPbqZPp2QVbzcempYSWdzrukCLE6VJBvIi60+Iz/gBCSRaE72ZR1qK
 CL5d0jCrQ7cbdUvbCiky4qjSni3UKcdL/lkoPBlKFfGfG1OOkcSxJk63iJVrYlP0gNliNg9XIVR
 RhywVwebbEfTlmggH2V1CwazmzEG3ItCLbS0FNnIeyPJlGIdju/oKcisebqEL1yZnAzLmkQMeVK
 NZG992BPr3nr3wP3LF+0ACysAP2YfqTmZ5DpuN3MQLOZqmjn2O6a3tCBwPZOj8f7RQFtfHrdVEo
 MA9PlVkPv5qWvFmBFSpvZ251oHnPORJBX+xs4RhaaOAI/f5c9Y2j3b5nHCJgwawEaEqnKnVCOI4
 95fKRGulYEX9xJbiyAg==
X-Proofpoint-GUID: jDEoAYJOLkVmJmRIivL38P1tyyXJODf9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 suspectscore=0 bulkscore=0 spamscore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170063

The main Global Clock Controller on the Qualcomm Seca SoC is the same as
the one on Nord, except that it lacks the QUPv3 wrapper 3 clocks. Document
it in the Nord binding, the clock inputs are the same.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/clock/qcom,nord-gcc.yaml | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/clock/qcom,nord-gcc.yaml b/Documentation/devicetree/bindings/clock/qcom,nord-gcc.yaml
index 148bfd6c75a75..1f6b3fd18517d 100644
--- a/Documentation/devicetree/bindings/clock/qcom,nord-gcc.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,nord-gcc.yaml
@@ -4,20 +4,23 @@
 $id: http://devicetree.org/schemas/clock/qcom,nord-gcc.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: Qualcomm Global Clock & Reset Controller on Nord SoC
+title: Qualcomm Global Clock & Reset Controller on Nord and Seca SoCs
 
 maintainers:
   - Taniya Das <taniya.das@oss.qualcomm.com>
+  - Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
 
 description: |
   Qualcomm global clock control module provides the clocks, resets and power
-  domains on Nord SoC.
+  domains on Nord and Seca SoCs.
 
   See also: include/dt-bindings/clock/qcom,nord-gcc.h
 
 properties:
   compatible:
-    const: qcom,nord-gcc
+    enum:
+      - qcom,nord-gcc
+      - qcom,seca-gcc
 
   clocks:
     items:

-- 
2.47.3

