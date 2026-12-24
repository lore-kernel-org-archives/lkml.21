Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798104486;
	b=M98v0zzaZVmvBgoGvczneQvhot64DbZqRZc2Q5KR2E8JBbQFw9ornK7sOTQYNCkj5h5T
	 amDDQA0RXgLWeJdgltRYyu3qSlg9aOeBVcrKfRi+VbyrWk4x4F5WJaXHRwMv0drLyJGXt
	 27/s1VVBz6HQNTi25MP0QPAT94XTLaYXpqX/Xreoq28/wFCxyxI47h8km0mAV9kEF46Cw
	 vR78inV3mhHRNYAV4gCOxzkrOzDpjzkLSssuKqGbP6t1QXDKffC9FSABeqO807lIr5QwA
	 F7SiU0BWy/0ekZS0tIj8rvthG2pxF8egV+8Ld4Jj3LHh4elN6givnqQ2oe0KGaqAkGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798104486;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=aO1zUGG+VkNyFW8eVQKTGNsNLuQf7onUpOsFbH0QaDs=;
	b=yIEH9VBgUzi6sacyhchdvlfFn0KIH3O3mLuZ8lfyH00ljy7lrLfUL6oaFJMf5XRwxsNQ
	 FPkX9e8M9l4kQgydZytYKOVQJrpdv1PeI5kQyxKO7RFF+2+oL7Dpd2xfR/A+PlctB3F95
	 vmCxP5+0mgtzmmPQT3EMYWt/1DaZVVAUp9hmyygvx6wsJPLzwShOx1LIwVILVqA6y9Sao
	 lVk8qE6MAgO7ry2AaTYzisBsBVn5oYPg27aMEy082qzqByS8iqWmcD90LD04ibiI7R/NZ
	 1HZy1u7LCbjuAdA1f2XvQE7mevhGyP0dSX19qCFAk5BylcewC9iUmg3/fPflPs/t6tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i3X3wKVm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HzQWolDp;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 500AE606A322
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 09:28:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 500AE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i3X3wKVm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HzQWolDp
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO93bFM3847152
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 09:28:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aO1zUGG+VkNyFW8eVQKTGNsNLuQf7onUpOsFbH0QaDs=; b=i3X3wKVmaylwMx7T
	CPbUyVsvFbnRiv1NeWsVpHPBCKMPnR8Xp1PLaa530OOCSlrpla7f43OlcIhOTkjd
	TpmkJhS6jeeWluxqObqcFETr8rl+WbizlOc8QPRgvgO7gl8qnGLTHr2ZlEwKOaW8
	87s0AXxHFefQp75Y53sC8OiCF4umCmXW6qTrvXppA5bZAPbC6EgGT0KNl288K0Iw
	8GVp0hsPqrF8bdF6Tnjxr3vl4j58/LjZsYI2q+Zj9JDQknSvloRaZ2wil1dWUUiM
	CDqZXJ5gxrkvRO/+h3KEGuLIrSAXMWdOSpYFGB1xKpb22IVKPNf0dseSQ4nsKWA6
	SxYmUA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrcc0uv4v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 09:28:05 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38abcd4209eso4279909eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 01:28:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798104485; x=1798709285; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aO1zUGG+VkNyFW8eVQKTGNsNLuQf7onUpOsFbH0QaDs=;
        b=HzQWolDpZRSF3eOZ0SCbvaVpIw2nP7NaFu49z5OPxSf8s7rFQdJnBh4Yb0t4+KngY0
         lN+MztC0V3EbTnK6AJaowXeREcFaw6DUlVXe+8IrZttst71x3QEzfX8zQpRlG6b2S8O+
         +k+5K9UOPb0MtsPyPT5RVCqfqCgvYxM0/8PXcC/a7wkVQZ5vEHQUAQq4NfZ4RETNyTDw
         1VmfNODOrXHVm/2hMRLvvfqH8wQtcxCwf99FSVpFSF7xWEHkG41uMP+wycwNvNa5nfDB
         GVIjdaEyDg/GPCoE9ZyRC9DZGfKb0j9E5pKKaJ9Tqcle/PpBF8suwzlPrpg00QI4ek2n
         f9kQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798104485; x=1798709285;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aO1zUGG+VkNyFW8eVQKTGNsNLuQf7onUpOsFbH0QaDs=;
        b=hH/2hveMMjCOoGa73wVt5c4KJqczTtTB4nO9wcqgV/jjMT4UmSSLqvElJwTbENYdi5
         s6il4fA0+pCw+JUtQVfvKw69OCMWFKN+NPlYS1xlpZTJmVf6si04+aAtMtuu/evwl/xT
         mOe57s132z/90BqTzQouVDmZWyjPQa3Z3AwCWmsj5hHqiA4oKMHR5fUEeOBwDtGhCnVq
         jK9i1DAKRgdXpCrnAwXl222Q+ua0p8Awiq2HDPzgQr3/RhSiXz2o/j9jREtPbOxmxOyU
         j9PNGIyVTqFkHrHREmgwK9USyQTrXWd1+0uAM5lN7SnsXnk2YiB7a355VoY18sT9+yOR
         6kmw==
X-Forwarded-Encrypted: i=1; AL+hErGkHV+8h3/ZJ/4wTbMhO+I69COxe0Kbc8FXfQeFykFJaP6e38l6OZeUcurURJjjcBwfQSwLLHRRfgDuqks=@vger.kernel.org
X-Gm-Message-State: AB4q+uEkHpdSGuRhWrW2k7LV0Wej21BV3x4cn9fpWi3Faz+B+k0vSyFc
	lTQ5M9RbdqvvNMy769jBY3IDVDGyNxlS6QbCs24zwLRJxip6kXEPIrPPndewxF5r8uXpIQt8Sqh
	gQa2zacNmQrfRcmMoRYe34sTBSZTOJMl7DAQni03EJhN0ASdPzNP0Y2YeDZIfbg3uDDY=
X-Gm-Gg: AZFdTZdVBIYxjBu592zNk6tpUhFuVGgaElX8A8g1Dv/FhFo7D72hRcW++DgNU8yYbn4
	Lux8T/VMpJlxiD7PzzYyn73rVABI0xXH5EvfommXO+pfzWvGC15plNPJ0EHI2j4hDXPEP+HdIgL
	bvJVXS9lJjH5SQuoyIAVQTvF3gmfFZoZBiKnyW6T2oeQvSjsZGIwnS8zZTvkQB09O//9xDzyJfh
	1WBWzGNWUUjswx6PFZ+fXAAtzqh4M0U+heZSJOhD5QH0TXOArRZpTOLpwgDZrtCosQ8RPQUGtoN
	MG5Phx7veri/Rexq/SHYx0MQrktePYg/SHSkHhTcMwVriysgM92051i+w6Yve9FFez+xLIp3NQJ
	xcPU44CbrLo2AfEmpx+b235tGYCrUNQlX/AeCjSZkqlhMdk9wDDuxkeVYfTO7GAT9U6RcMYBo8B
	rLRAjzJwVi6j+V/to=
X-Received: by 2002:a05:7300:7313:b0:38d:19f9:e110 with SMTP id 5a478bee46e88-38d19f9e322mr3389514eec.23.1798104484597;
        Thu, 24 Dec 2026 01:28:04 -0800 (PST)
X-Received: by 2002:a05:7300:7313:b0:38d:19f9:e110 with SMTP id 5a478bee46e88-38d19f9e322mr3389474eec.23.1798104484025;
        Thu, 24 Dec 2026 01:28:04 -0800 (PST)
Received: from hu-junlzhan-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a366864sm48560109eec.21.2026.12.24.01.28.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 01:28:03 -0800 (PST)
From: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 17:27:54 +0800
Subject: [PATCH v4 1/2] dt-bindings: bluetooth: add qcom,qca6595-bt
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
Message-Id: <20261224-qca6595-bt-support-v4-1-a83e8662037d@oss.qualcomm.com>
References: <20261224-qca6595-bt-support-v4-0-a83e8662037d@oss.qualcomm.com>
In-Reply-To: <20261224-qca6595-bt-support-v4-0-a83e8662037d@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Balakrishna Godavarthi <quic_bgodavar@quicinc.com>,
        Rocky Liao <quic_rjliao@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, linux-bluetooth@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Junlin Zhang <junlin.zhang@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798104476; l=1927;
 i=junlin.zhang@oss.qualcomm.com; h=from:subject:message-id;
 bh=mdP5y+9Rae//Yq7dKCVtu9ZyaQhoSIHoqsNA1leW0rE=;
 b=Wzhrjovko83PunkWA31Cy5R8qT2EzoRdeqGxYerVnYzKz8IbXU/JQCGauA5JuSdmhrjF8V6sv
 dLvlLN9W6UGDXZ6ORMZV1N+JEJSg3ZsIltH+1LeO2I+TV/dOhlYmXoR
X-Developer-Key: i=junlin.zhang@oss.qualcomm.com; a=ed25519;
 pk=ZA4/lUSk8PQ4+0CiVBCGwtV36u4sz9Xbuz/4rpeoVw8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAzNyBTYWx0ZWRfXyKUU1xoHHxvB
 l9zFDlvMssZZITDX/eSLykJ8tIhaKvd4emr12LTXfW+RdvKJHfUh5S6tCuIGfgvLx2SStGlDQoE
 PWy55ettUYDH+M6rYuGsEHArptNHLeJe9Usdcy10cIUeqIx+VylkNkyzZ11CPcrEeA1ONdvTSRb
 qjCkHJNe7Ry6TOCvQzBmOIBasgPeV2dHt1nkWx24OJNmccoUMB0rdNZ3fh254mRlbBZ/rbDDSCW
 89u4chBCzqR5ezDbme1iJ0uPV2m/WzmvY05kfUN3nwOfVIv3NZnDyTgPYH2vTiaDP5XK2TTU50p
 lgRgpjlxkKqn1B/0Wfr3EWKb4AdCa01k4GlLJKyJhq3DDMUCZTOOPE/iJygYDUpl4Zbk5WWq4Vn
 xs7MyRulPwo4wOSKMNKWh+yBLfB8ZABnGBfdrz8uK44RMXobfa6JVyXhYnUhftV2DSCKP7dIDYi
 oXjd/foQa491Iee86uA==
X-Proofpoint-ORIG-GUID: _EoguDXKDziTvEUMz3mAZfWQ-NhR5Xya
X-Proofpoint-GUID: _EoguDXKDziTvEUMz3mAZfWQ-NhR5Xya
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAzNyBTYWx0ZWRfXyJdOexiXH3kC
 zKIHSjKnPbPKJpr6CuG4x7kK+zJ2hsjLUsl9lkjo+69uabLs62wrpXVkis6J+23MUprjhJ5My9i
 h4QNvJ6IeJE8SMIdWAoyhw/OZSfAKXs=
X-Authority-Analysis: v=2.4 cv=B9QsQ+tM c=1 sm=1 tr=0 ts=6b2ce5a5 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=COk6AnOGAAAA:8 a=GJwfwH6uDBmCNSumD5EA:9
 a=QEXdDO2ut3YA:10 a=scEy_gLbYbu1JhEsrz4S:22 a=sptkURWiP4Gy88Gu7hUp:22
 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 bulkscore=0 adultscore=0 malwarescore=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240037

Add device tree binding documentation for the Qualcomm QCA6595
(Genoa) Bluetooth controller. QCA6595 is a UART-based Bluetooth
controller in M.2 Key-E form factor. When the PCIe device
(0x17CB:0x1102) is enumerated, the pwrseq-pcie-m2 driver
automatically creates a serdev child node; no regulator supplies
or enable GPIOs are needed in the Device Tree.

Signed-off-by: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
---
 .../bindings/net/bluetooth/qcom,qca6595-bt.yaml    | 40 ++++++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.yaml b/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.yaml
new file mode 100644
index 000000000000..67b0f247a7ab
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.yaml
@@ -0,0 +1,40 @@
+# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/net/bluetooth/qcom,qca6595-bt.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm QCA6595 Bluetooth
+
+maintainers:
+  - Balakrishna Godavarthi <quic_bgodavar@quicinc.com>
+  - Rocky Liao <quic_rjliao@quicinc.com>
+
+description:
+  Qualcomm QCA6595 (Genoa) is a UART-based Bluetooth controller in M.2
+  Key-E form factor. Power sequencing is managed by the M.2 connector;
+  no regulator supplies or enable GPIOs are needed in the Device Tree.
+
+properties:
+  compatible:
+    enum:
+      - qcom,qca6595-bt
+
+required:
+  - compatible
+
+allOf:
+  - $ref: bluetooth-controller.yaml#
+  - $ref: qcom,bluetooth-common.yaml
+  - $ref: /schemas/serial/serial-peripheral-props.yaml#
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    serial {
+        bluetooth {
+            compatible = "qcom,qca6595-bt";
+            max-speed = <3000000>;
+        };
+    };

-- 
2.43.0

