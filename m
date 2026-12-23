Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016336;
	b=fgR2cLAjJOUqA+XaYcKsTOOXUdk84UUovp3yR4YoDAavsSa4CiMtq8zsbgq9A4u5ezOG
	 xBzI/f23t6Pz3FXi23Fw3b5HFvFjLa5kd5A1Ngi3CQZtNgiiOKeCMi5cwyJRehvWpvPcC
	 TA0q5heZD8tBG20MYbzKEz0PNQPE26ThZVt132rQ4IEtHsj+3G5FGkvdJjhUFY7EYTpJb
	 erILuYveJpk7YQEmi0FesRG0ipUpg/KzcZhTjDZiH7eLtGrOMSHKye+YXfOyc8BieQO6g
	 +sQs2SQ1dLXF//qkM2GlRnCS216+a/blOKUK2L1tZf5gRAOVQ0X1vMAZ51yGfRHYdkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016336;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=C2q3xRjCtXUDZQDsk3WGN4MO9M6ZMY0NJ6E8oBVXXxI=;
	b=urUv5IFQ7azQ11w1PRwQyPUICCxssEdq9nVo06aEZXkJveJS00rY5bAcke2VO2oRKGh4
	 rZmlo45oT/V6aXfAuxyN1RMdBx2oyYl8yZP+U1QFnJQPAatRgc4jOYJb2jT6bqcxNwU2y
	 nPRYRf7OTjRnVDLY/VJnTcPITteE5T2XFEzQPmoWBFf8GDjhQ8npDJuvqZV9X4LHzONAO
	 jC440Fi8o/EwcwFzabemJEXtNyHi6KA7ePuzJ+BE7R15ijDB/ilbw12+OdMsJpGxQPAsC
	 hb3HiGl5lKEIoXI3TyTnTV7AFylmyk4S56TqfKO3JnZF+YCLZNztLYtEHPC9dqo5BBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="NhLrq/cN";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kA49RlW+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3B8D606A680
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:58:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3B8D606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NhLrq/cN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kA49RlW+
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7pXJB3637796
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:58:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	C2q3xRjCtXUDZQDsk3WGN4MO9M6ZMY0NJ6E8oBVXXxI=; b=NhLrq/cNvQvT1DVL
	qLiP/Om3AIQQJNm8UyS5brg1cVagyjujyDVffs8DW4fwKhuEfAG5awmRfOT0mdlH
	N4C6otpGFjwdLm45LL2LlQko8yD2rbWv3aS3wi5tJYuw8xnZ+q0izSVBJM0bk0de
	6hUHH11rihtlSL0pORYqtNEIaW3HONzQ1C3btWeT/aW5SzLEYvtYIe8ulfQjSC4h
	aQd9VV3z+qgm/GfXkAYSqkelgTpP8PNNwpzE+Gv7rhdWaiYkq57nVNGI3nhHCDu9
	pbBzIYgjrRwt4EJdR1RYXEsQ0juGaKiJXsRAUoi15kE0Xb2xYEI2mHFKYSEU2lW0
	8iCXFg==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr3jp1mgf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:58:54 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f400b34631so26312205ad.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 00:58:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798016334; x=1798621134; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C2q3xRjCtXUDZQDsk3WGN4MO9M6ZMY0NJ6E8oBVXXxI=;
        b=kA49RlW+8EZkGcT+EL2qHzgstcAaTyq3cJndx3s/5InoOFeKB0Y50mjfAa++ydXsZu
         JyPBuGWNDE1F9SP+7ggGCDblOL7KF9mY/gC8Fq0P3UMuP5rYRDKcAcTKR01Ke2XP7lHW
         bO/Y0t1gONLf/tFhBI813U/n3dr95Dg+GjatWg4i8Y5iaNGMwcruTb6b3fEgTcDQJokb
         BCQnWIHyc/UKjWUOajAXcW0S5kzqFk47oyX7Wl6JvqlpDEp+4/46jg/vuxYJBIqTzTfN
         6RIx/uXcTLig2RpuX+/oweSujHb1v/qpBkXpTaKcQ3ovppr4ddUEM/3r4tzYrQD2zr/T
         tf1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798016334; x=1798621134;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C2q3xRjCtXUDZQDsk3WGN4MO9M6ZMY0NJ6E8oBVXXxI=;
        b=F77STd0PyVUirj6ooyOGBYzG6tNQ72wyc1ZnZGJbm72sT5l9pk8WjBEbgkdzVr73pE
         10Ks8ZnEAM2Tl3HXL4argZFUpYZ/93+n7OAZx2dTjAqdr7ngyID5Foc0bvQABCdh2rs/
         loO/umyDttrDtFP8gN5LH271C83XREflBcgVCr/z9Ph5UyprRuHPgkx0RnuMWBJFo+BO
         s/piv1ZAm3iGufFyw9UhxT8GmfiDVqN0nqa1cTTIgnm0VH/ynea8ETjc+hfkpofoNCW4
         x0rjLoUmmqttheyxnccZ99JKAUtq+r4PLSgwlgWhwbVBXjOmfDgXzvACSG+ygGFp8TMK
         kniA==
X-Forwarded-Encrypted: i=1; AL+hErH97wmdP58IUWhBj9FIjKiO6REioGyaLrlLbbuBgjo/Y9DMk2VS24HEwQMMyAoRqKIfsLWCLG01XFygpXw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGlJj+M0Gknfndzgp3YACdfOZK9AR3hyHmSU7vx4NIHFloPReVx
	ScEBOWqDATRvQbFzVcjg7fQ0QMzXRq0SoTyx2O52Jbsp6BMUhhRwliyZ9q/i7Y0Inroo4rphtwi
	N+ppL7yD/Z4PYSydChu1ooV5QJgN+kEIU3VlJDpAnf1zfpU2R3M3la9GtYYvnUYVPCwU=
X-Gm-Gg: AZFdTZeRws1Yz9onUuJeYmZhasKj7iZ2N8v1dqHz0dWhfU+sy8WzRnSS9c75RLfPysm
	FdRVTL43/tWU8UvNnRSG21kYnKQ+OpdQdy8DtK+7mwMCVXemHw0/xPfi73yW8xryKpj8PHbQ4xQ
	G0fK2RKRz0war0DDzWvxxCUoLbK4Kmm/s6c7nmWmzf/BtSTNLKbYZjnYawQnPsJwyxVZgm5hmXc
	4gqFZkqP2xID3MY0JfGJEvqwBoeVXh7kiYuB+3fwP04VaLQkQSVtbY+KWFuUzmuo3RqJXci2PHs
	hhQpHMJ/QIeH7/sBiyfCYlBfJIIEb1rYNgC0NEJASVGuFAqWl/Z8K2vMoxSFHdI2VAEMsgy1yuS
	/6XfFSONivkUeCf+JvPIPwC3iyEUhuMPOiNDpqLQW+xyTBQ8BhEK+HduW4o9bjURaqhAY7OaXUW
	G+VlyUDVdGVsj4XCsfDI3B4SpKM6K8o6Ab7u2Oah4hGZA+VbPurw==
X-Received: by 2002:a17:903:1a4e:b0:2f7:5ef3:ea5b with SMTP id d9443c01a7336-2f7722ff9d7mr41301525ad.16.1798016333685;
        Wed, 23 Dec 2026 00:58:53 -0800 (PST)
X-Received: by 2002:a17:903:1a4e:b0:2f7:5ef3:ea5b with SMTP id d9443c01a7336-2f7722ff9d7mr41301325ad.16.1798016333213;
        Wed, 23 Dec 2026 00:58:53 -0800 (PST)
Received: from yushli-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51bf4dsm88882175ad.66.2026.12.23.00.58.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:58:52 -0800 (PST)
From: Yushan Li <yushan.li@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 16:57:03 +0800
Subject: [PATCH 2/9] dt-bindings: sram: Allow dump-table subnode in
 mmio-sram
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
Message-Id: <20261223-memory_dump-v1-2-d2c00c463ee4@oss.qualcomm.com>
References: <20261223-memory_dump-v1-0-d2c00c463ee4@oss.qualcomm.com>
In-Reply-To: <20261223-memory_dump-v1-0-d2c00c463ee4@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>, Jie Gan <jie.gan@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
        Yushan Li <yushan.li@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798016320; l=2305;
 i=yushan.li@oss.qualcomm.com; s=20260518; h=from:subject:message-id;
 bh=QAHqdj1aTquMZITrwxW5ahiZm8pnWiTnFn6ruK0qK00=;
 b=YlVXEPmwubjfno+tYWbTItb7TMDnFDpk2S4q+/BmcxE2BWhHIZYiWQdN2fE4sZ245YSa3dPOb
 GcSOK0Hnn/sBdAE5yxivdQNS7OLfZTgJtDEMnC30csBSx1eEK8mp51C
X-Developer-Key: i=yushan.li@oss.qualcomm.com; a=ed25519;
 pk=GNPNDTyE7g8bLMhurnY05ASKFhtWcXHWQBt4AVdKb0I=
X-Authority-Analysis: v=2.4 cv=X5bHu2Te c=1 sm=1 tr=0 ts=6b2b8d4e cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=fSIXLigcwU7_OGwIagAA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-GUID: 62iSdh7GkQ8kuDwNm2IySJG1wLYLlJY1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzMyBTYWx0ZWRfX29QRyBkMKHGF
 vQBfvvX4VorOgG6qe/e5J/QJHdThwK1wmVRwFjcZg7uW6xh6qppRzVl8ABASVqn/36YEtbOtS5q
 DsD8b8Kik83hw5Bg1Vp0g0KTWEtWTJg=
X-Proofpoint-ORIG-GUID: 62iSdh7GkQ8kuDwNm2IySJG1wLYLlJY1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzMyBTYWx0ZWRfX5PLKHXtgmmtG
 IPVq1HR/JendxMjk3D6HDqij6VqduR7MTjOv37xR7hqwussrfYuX4TDV164tQ9vkngNTSwnYLRU
 xWJ9zZ8C6tUAnRuTostki8SrgmvYerFTyaJIndzw3dMbDxWXTMLZMgZRueuGNlisk3DXbJJcX4F
 6w93Jpk4C51u0dWu6baU6rfXWYHOHrroG0akwrQyDeYKsBUNKXQbEuhP1Xse50KJDxaG5gcGTF3
 A1TiFQabGY8IC1LcqwkQhJIfoN2OThvAj+VmPynbS1+tHqJAMR4OXuE4BphNOpbQSIxQzesL6tt
 guXDLqzkU/l988WJ574A+KcPHMgV/hRghxs4wLRoNbQmUrdu24bryONfmEICBq+jASSrBUNBYW/
 8D3sUpvSIGA2MGiI/RWZsoeYg64Fv9GL9244krwtyI/BwMIvTaq/WuxHKV0pbg934N9SSTkIL3/
 kyU2tYSQ+71yOTkIUTg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 clxscore=1015 priorityscore=1501
 lowpriorityscore=0 impostorscore=0 malwarescore=0 bulkscore=0 spamscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230033

The generic mmio-sram child node schema only accepts a fixed
list of compatibles and a single reg range. The Qualcomm dump
table node introduced in qcom,dump-table.yaml needs two reg
entries, one for the table base address and one for its total
size.

Add the qcom,dump-table-48 and qcom,dump-table-56 fallback
compatibles to the list of allowed child compatibles, and allow
up to two reg entries. When one of these compatibles is present,
validate the node against qcom,dump-table.yaml, which constrains
reg to exactly the two entries. All other child nodes keep the
existing limit of one reg entry.

Co-developed-by: Jie Gan <jie.gan@oss.qualcomm.com>
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
Signed-off-by: Yushan Li <yushan.li@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/sram/sram.yaml | 22 +++++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/sram/sram.yaml b/Documentation/devicetree/bindings/sram/sram.yaml
index b09a70b3d576..416156c9c1fc 100644
--- a/Documentation/devicetree/bindings/sram/sram.yaml
+++ b/Documentation/devicetree/bindings/sram/sram.yaml
@@ -101,6 +101,8 @@ patternProperties:
             - arm,juno-scp-shmem
             - arm,scmi-shmem
             - arm,scp-shmem
+            - qcom,dump-table-48
+            - qcom,dump-table-56
             - qcom,pil-reloc-info
             - renesas,smp-sram
             - rockchip,rk3066-smp-sram
@@ -112,7 +114,8 @@ patternProperties:
       reg:
         description:
           IO mem address range, relative to the SRAM range.
-        maxItems: 1
+        minItems: 1
+        maxItems: 2
 
       reg-io-width:
         description:
@@ -149,6 +152,23 @@ patternProperties:
     required:
       - reg
 
+    allOf:
+      - if:
+          properties:
+            compatible:
+              contains:
+                enum:
+                  - qcom,dump-table-48
+                  - qcom,dump-table-56
+          required:
+            - compatible
+        then:
+          $ref: /schemas/soc/qcom/qcom,dump-table.yaml#
+        else:
+          properties:
+            reg:
+              maxItems: 1
+
     additionalProperties: false
 
 required:

-- 
2.43.0

