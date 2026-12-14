Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260338;
	b=AAIRZSOiBIcNiHr4leWg9PntPUz5zGsDr5jSTU11zX6wwc6CTLl/6LTmXFd6zQmqaram
	 3ccvg+zYxze9KnkThSu7LiSrDPnxUagllNbt+tTwXSURhlVyy62PDAVJtsJ1+7/qy4P2G
	 wq41e/dlvb7aT3yE/rgBX/0knMlMpaKe5i9ZFC976ckS4vTj4HZUKe9u80E+VvXL0xzmX
	 qmdz2B65Q1/HwYU91juRJcFZ/ulIrjoe8+Cwi05US3CfdDE23KkVAtNvmGZH0VRk5mD6z
	 JzyALL2yO6Y6wnjPzvclhsrsLYKYkK8+fwfapyixb6ufjBkFLUf3TAGjnF6Jpj+GYjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260338;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=B4skF7POMpdcEcCtKvxTQER2k6KNKRe1fQyWMFBTg80=;
	b=EcouhmPzr9pbWU9r7G74gC/WMbnxaibChrqvHTIRGJGZqLzxTiZu6HT8GqMaIlFIBsbe
	 8gvu5r4HZFbArtGr+MpETJW2UrY94s/Xzk4Do0dnKmLL3gUNJDuxWqKn+bAJaYtGTG2cT
	 uwqCrxzIdY7ZG2+sdqWYQeHmTsbEHOHrU6qUDATNV2DPLi0+6eBsidxhq/46HLkoHEru3
	 jkykXTxJma0C5LdWOwbsZ09UEX0CObKWydRxklZcuIVMniIy7oJVuH5+9MtxsyK27RphP
	 aiEFm3lsp6YiESPpynN8r5Bc03dFcPepnS3HKaEEUShk49i2QU8W6UdYVAB+rLQDMKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TRP1c97h;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bx2Sc35H;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 727B3606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:58:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 727B3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TRP1c97h;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bx2Sc35H
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjuJh3637103
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:58:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	B4skF7POMpdcEcCtKvxTQER2k6KNKRe1fQyWMFBTg80=; b=TRP1c97hEfgaIrtZ
	k5BVNHEtR2WxQrlyR/dRsHd97q2OQC9E9e9GdCOqS9r/cI/DNs2+IMcdHZOavXV5
	9BPK88fPg6OlGDDqem9i1g/Nzu9rxhajJosCtCZ5zA3GWEDXrO7HgqJW2PVVMYIl
	p1QYChBrdazfQrGfFc7bp2rb+zezrA4y2ZyyMrExUyiw4G4BuyZQfuKCWz9tgCpv
	AbpWlANB0B9N8rxAe3OUE5Z5+Aqrb5lknwMgRaXiMMz7IfDcp4V8jhUCd9IMyBrX
	f4VFCElpMKzHUuAGS2B2xk1DdvYlLkgYEWVoBHEvSLVtJpRNNoyofP4q9cok8HxP
	NZrB+A==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdd99atb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:58:57 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cd66551e02cso3225793a12.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:58:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797260337; x=1797865137; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B4skF7POMpdcEcCtKvxTQER2k6KNKRe1fQyWMFBTg80=;
        b=Bx2Sc35HWfcsc3Q4UpUG2MO8UOK94r/xNjR8FASIxpxZobnP2hM5wfH6+DVoTVSGJS
         jwxXZ5QdIle0AYwE/9PYer7SDq0Xyt8HI5AvwqhvH37tOqJfDK+Sqbyo7mvhzU8KajQw
         jQVv1/x45HRicyr/mOMEqdMNkED1bvLiBCXB8Mk4qb01aKxTBwHftl3V6TP16NACRkLo
         4nyPvcOIKMUpscwGkNUCmGNYkbJnozRjH/YY3rJOxv5+omCraudEJ2TgA7G15d9zUPlc
         wh/v55l9Ae6SbwFvhJ8yRljFLWQAH0QSU75Ac5QjOPljysU9yU5zHOMR5PCTMLnJKQlZ
         R9nA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260337; x=1797865137;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B4skF7POMpdcEcCtKvxTQER2k6KNKRe1fQyWMFBTg80=;
        b=CpJkPs5owDjHWQRcbuxhu9WhdX3KCWmgVs36kp5QN+LDE4aYdwncgV3LDMGHpiyjWw
         CISFDXs+Tw+IMvNMKD7Um8JxBiwS2/xZ+4O1lFrpPpr6coz56LYzH8hFNMJHjyBmkbVg
         Da043gJctTgok3IEzVDvJ5WBF8yhgEbRdGSVdUEPKPFBEg3AYwP8ulGNzJOpal68Mf1/
         YMh0JJHMOSNPMIi47+jPamaollt+p5O7tT5YH0jj4CO2nUAC1prhdYAda216esowIRsu
         RaZdac6IqgmGolEEPTKGVn5Xzc5AT7ea2ggix9nUNy+2NK2DGozcV9S2RDl95pOD6GtK
         kgCA==
X-Forwarded-Encrypted: i=1; AL+hErFtZBt2Xm/7hv66AUF04D8/vGuIkFHiIR9HE/peFZ66o/yTap4/VbvOvN8NF/jEhWkbCKkeoAEaZIXkLYE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkAS6UqRNXDfeq64LdYPWv4rWOrEJDDMFmv2PMQBJ7ve02bBZD
	cmN3cKty53WCO54hL+d3mAYt7UQrOiglif8Kc1kadh1j5yp4nQi2z8J+McuHJqWOqqy8GOOS46d
	s5exqHQVBnX/hi4lHa/yN4Z1vlXmAopJ132WEopGnJ+/RF/5BcdWdTkPj+DZdsWExWDU=
X-Gm-Gg: AZFdTZdOI65IEuFyLj3jOscklBoCx4zR6LwJMpQggf8az6594X3/NzmuCHTHTKUtmo8
	ZgOs+VdeHLUcXcbi9X5iFBXoKrikzb8BP1dTriac5WEMKV+1jP2pMjbwHZypxhELaQoruRBt1aV
	ji0b8mxC/sGn/W0gyAWk6YvvnmEA/zJgPMPtGFztWZJgA+x6wK+Iyd2vNl2t9i3FK6VBZsghzsU
	qFk6esE6thI3pmpKb6Blwg19WZzJV+ONsf7N4GJY6O+2TiaxPZRBZ/aASOLemMrLACGOwC6Deb/
	Yku/1RTmQDwfcq89640igZjEjuU3WGFg5RGDTk0kbBBlGPnJH5CKY+f5l/7olHpYs1u/Hjng4LF
	vcv53lNwj5Q52yQd9hGOnf+hbKmwphyyFqxiiofFh9ROqteLhrOBLH8IXQE5M6e/v5O/0JM5yR+
	1GQxQv9FwDFUNE1Uqvrxxu6WlauX2f2dIW
X-Received: by 2002:a17:90b:1cc8:b0:3a8:59d3:5317 with SMTP id 98e67ed59e1d1-3b8ea0028a5mr4961162a91.32.1797260336892;
        Mon, 14 Dec 2026 06:58:56 -0800 (PST)
X-Received: by 2002:a17:90b:1cc8:b0:3a8:59d3:5317 with SMTP id 98e67ed59e1d1-3b8ea0028a5mr4961141a91.32.1797260336412;
        Mon, 14 Dec 2026 06:58:56 -0800 (PST)
Received: from yli42-gv.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b6221dasm265609a91.14.2026.12.14.06.58.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:58:56 -0800 (PST)
From: Yin Li <yin.li@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 22:55:33 +0800
Subject: [PATCH v6 5/6] dt-bindings: cache: Add qcom,nord-l2-cache binding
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
Message-Id: <20261214-mpam-resctrl-dt-knp-support-v6-5-d66399ede171@oss.qualcomm.com>
References: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com>
In-Reply-To: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com>
To: James Morse <james.morse@arm.com>, Rob Herring <robh@kernel.org>,
        Shanker Donthineni <sdonthineni@nvidia.com>,
        Ben Horgan <ben.horgan@arm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>,
        Reinette Chatre <reinette.chatre@intel.com>,
        Fenghua Yu <fenghuay@nvidia.com>, Jonathan Cameron <jic23@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Gavin Shan <gshan@redhat.com>,
        Johan Hovold <johan@kernel.org>, Conor Dooley <conor@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Yin Li <yin.li@oss.qualcomm.com>, Andre Przywara <andre.przywara@arm.com>,
        Drew Fustini <fustini@kernel.org>,
        =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>,
        trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com,
        ganapatrao.kulkarni@oss.qualcomm.com,
        Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>,
        Huang Yiwei <huang.yiwei@oss.qualcomm.com>,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
        devicetree@vger.kernel.org, Ping Li <leeonion.muyu@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797260236; l=2833;
 i=yin.li@oss.qualcomm.com; s=20260811; h=from:subject:message-id;
 bh=AY9n6Si+XRz7CE1qb+zV3ZhcdOU9RLJ7dL6t999LmTQ=;
 b=kqnaOV6QStrfVAUWc/GvRwaMLV4wBvZtMGpsxH++FoD95cKsHQjPgPBXos9ld7rRVE5yV46bB
 GP1mcIRG28DDUOXn2Zu3rTS/S/C+vaF+ymHpCO4cbCpeAdCnp3Cvy7E
X-Developer-Key: i=yin.li@oss.qualcomm.com; a=ed25519;
 pk=e/2LM97aSWGBMrxY240URBi9Zi8/kL5hXgB+VHkYvW0=
X-Authority-Analysis: v=2.4 cv=ApN7T+9P c=1 sm=1 tr=0 ts=6b200431 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=WeSgxEC_AlvYBYuHqRYA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-GUID: UCXx5c8X7SaKn-KeH0nbxgwnzETphFNp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX0TcdYT56LOJR
 vOOGQKPIAKQuG6vd3XQeUZQ3g/mOKpbLM/7/gW+bbY7h6WRUJHwxts3EyOLFxU5/VriiNYbxc+z
 PB+G9jUSN+hnX80tzDQE6rg6X7c1kJoqKzvDyF9yZ6x5SmHfHWAn3xFA0BZBlQokSMgPjSj0JGx
 Y7/i3x2bWhqgthZnTTb+4frUHbV60kbdeEGyhZGcWzmly1pjVNlGOkGVBfkY1A16nVPrH7WTa+C
 ZECMHv3IzP1zP+j4tl8px8CnoCBlpsm4Jys4l5u7xaPwNiEzxZiUSgDm4Twub20xug/3PnuA2wx
 oumTvBs//NvRj4+EoN0dQQzeNyoqX8Vc1tA0a2sy1dda2Z5YFrrynaHp11Y9rOidI+Mf2n082pv
 UXyssK1F6CVoujV2YWivcLXxnmcniMRhduDiq3KOgpskDO06+M9iIK1L+RykLLi5TqMvRAIBbNI
 +iUnV+FjjllQQRppOHA==
X-Proofpoint-ORIG-GUID: UCXx5c8X7SaKn-KeH0nbxgwnzETphFNp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX6W5wD5ztAxZR
 5trbt8nuDx/14HS3vv+L32vIxFcFilR2gkVPQn5f5MqU1iZTYQwcTO+qZ9uDjt1r8Lz/1vGwj2W
 3KPrYppFT4pJkWlbdIbyKToDD5A36Yk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140059

The Qualcomm Nord L2 cache has an MMIO register window that hosts an
Arm MPAM MSC, described as a child node of the cache. The generic
'cache' binding does not allow a reg, ranges or child nodes, so add a
Nord-specific schema that extends cache-controller.yaml with these
properties and references arm,mpam-msc.yaml for the MSC child.

Co-developed-by: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
Signed-off-by: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
Signed-off-by: Yin Li <yin.li@oss.qualcomm.com>
---
 .../bindings/cache/qcom,nord-l2-cache.yaml         | 87 ++++++++++++++++++++++
 1 file changed, 87 insertions(+)

diff --git a/Documentation/devicetree/bindings/cache/qcom,nord-l2-cache.yaml b/Documentation/devicetree/bindings/cache/qcom,nord-l2-cache.yaml
new file mode 100644
index 000000000000..0b38455e89ec
--- /dev/null
+++ b/Documentation/devicetree/bindings/cache/qcom,nord-l2-cache.yaml
@@ -0,0 +1,87 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/cache/qcom,nord-l2-cache.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Nord L2 Cache with MPAM
+
+maintainers:
+  - Yin Li <yin.li@oss.qualcomm.com>
+
+description: |
+  The Qualcomm Nord L2 cache can be controlled and monitored by an Arm
+  MPAM Memory System Component (MSC). The MSC is described as a child
+  of the cache it controls, with its register address translated by
+  the cache node's ranges property.
+
+select:
+  properties:
+    compatible:
+      contains:
+        const: qcom,nord-l2-cache
+  required:
+    - compatible
+
+allOf:
+  - $ref: /schemas/cache-controller.yaml#
+
+properties:
+  compatible:
+    items:
+      - const: qcom,nord-l2-cache
+      - const: cache
+
+  reg:
+    maxItems: 1
+    description: MMIO window containing the MSC registers.
+
+  ranges: true
+
+  "#address-cells":
+    const: 1
+
+  "#size-cells":
+    const: 1
+
+  cache-level:
+    const: 2
+
+  cache-unified: true
+
+  cache-size: true
+
+  msc@0:
+    $ref: /schemas/arm/arm,mpam-msc.yaml#
+
+required:
+  - compatible
+  - reg
+  - ranges
+  - "#address-cells"
+  - "#size-cells"
+  - cache-level
+  - cache-unified
+  - msc@0
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    cache@19870000 {
+        compatible = "qcom,nord-l2-cache", "cache";
+        reg = <0x19870000 0x2000>;
+        ranges = <0x0 0x19870000 0x2000>;
+        #address-cells = <1>;
+        #size-cells = <1>;
+        cache-level = <2>;
+        cache-unified;
+        cache-size = <0xc00000>;
+
+        msc@0 {
+            compatible = "arm,mpam-msc";
+            reg = <0x0 0x2000>;
+            arm,not-ready-us = <1>;
+        };
+    };
+...

-- 
2.34.1

