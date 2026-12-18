Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594285;
	b=flVAlinjsEIEaavpx1H1hq4BGw3xlsemRW/qpxWiJ6q0uMbbri7zBKK17Mq2NflmZhKh
	 tO3lDfUF4zsDaz7FljpMEjwVi9cJ+BwcVvlTb2t3lDAmBtoRRk3oGYNxdBc4Y2aNhhlQI
	 9ry7wrsefaQCFET+hcfk/XTrV0B1/fcfF9c/NklIrQ7FwZbw9As3Zt86Y0jP5coB9535D
	 MYCGVI+DhhERP63N+z7VTBKNg3gpU3+kJvQukPl4M2zXzgwLJTGl1bhbiZwqGLFN67SJK
	 /fqaQf0/ggWFtHw+Wms7zL9dpSDOQK7fUF2SeM8TisJmRcjcIV5kmCTWPprsDrKIhzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594285;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zS0e99tmFT2KcfCwM+gGFs5jEz9F/Cy7nI6z6ghk37I=;
	b=ZTydNxHFMz7I4LgTL8dwSCq5sj2jZnvY/LkcsAXvG8nwFw6pd4oSrtmA6uEYd1d/Z5Dm
	 tn1IcRWLWDby9VDdeyTs3+Clol0OahrnqXtOu+Rai1FfPhA2GHm3G/MndWpeyHuP0QPff
	 eVGKT6C/gOUd/kOvC4J7Vl825OwrnK3Q0LNkPDsJEuGdXzHJzXV4N7a7Fu16N+Mr3v61U
	 /G/0XjM3OxGQj3btv9coPURc/efcfexV/xMrYgvC+iDGfyHQuWVBwvnFKblhB7nw3nDCo
	 m7UeaKiWp8MrKCfYrcLx2ztY+2l6BMXb60CrnbEmUqbIgVwmxlKG5pH/QsMxuJQH0RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G0NOQd0N;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LAxVTr1e;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42DA7606A331
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:44:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42DA7606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G0NOQd0N;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LAxVTr1e
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfsJD2075066
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:44:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zS0e99tmFT2KcfCwM+gGFs5jEz9F/Cy7nI6z6ghk37I=; b=G0NOQd0NbfcPp3FP
	Oi1y2FrCzbT4lh96xjuD4nVab0mRn971+AaG4uNIYG0Qzs8WDx3wnCp8Fsw1fTMs
	32vMGj/SyDXAB2oEarIdh25ttHXrrIPrDK7z6Dc+ZX9fo/di6vvHOgJmEnU9YL+0
	eBuV/gNP6p/esZUWOaF0NbqHdjLyAbCgG5bOGDKbi9+0Pz7QRMp1sty1wzWBctmp
	qwSPrdrA2z2izr7Hdod1fb9IpU6yiLgXSHAfvDikqDnNQpXQPrVonNKglRrhP79G
	gHY90IOAMr6jX5sJE1EMZV5oOKZBQMEKfYH6I0cYHeWsnAycj7r2IJHCpaYjR+xo
	bH+k6A==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum5a481-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:44:43 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b3fd219d07so1830817a91.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:44:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594283; x=1798199083; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zS0e99tmFT2KcfCwM+gGFs5jEz9F/Cy7nI6z6ghk37I=;
        b=LAxVTr1eBUEvlkblJYE5wGAZjHghOa7UROC5janb3dDCDgyM9Kq92M1s98XX6F5fgK
         ynlDD/sHkLXIh0OzN+PHlFx+MrsD+k0DX9pgPC7t82UZLDiU4UctU8wAE3tR98Mbl//I
         oGV0ZS2SRqNAn4K5vZEW468hLIgIYlcyr90gMap+Dn4Yltl7eLfN1F06ETLLyFJdW3Rd
         FxS/Byd50PAx4TZ8DBAGKlN/q7uw/3N2JjjDA29MRkQpTqAE3NDH3sK2Xo2VEfBm81WS
         PTSuVYWy+4UxAaw5r17edlZy7vGlCXx4WM5pRv2Z8EptHu4cKZAD11rOAsZMVnhHtNaG
         Uh+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594283; x=1798199083;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zS0e99tmFT2KcfCwM+gGFs5jEz9F/Cy7nI6z6ghk37I=;
        b=hle8L8EqamTlu7jnLgrVfJlI8qXI9TUp7vvEJhX8Za+bxPH520a8TpZFnlqJtDJ52Z
         6j7UOpfkVGkcnIbvXgTc1TvzqPLc2tvX12reLKSjCs7legUDanA6yxhFEK2DWNG6jp4/
         hmMr1qASjfvIHbaOu5PFlhhlp7ZfUTRmnmy16eFi+/ahzA+MA60NHJOyKIZEd9Sk+Eus
         WHC3yewD/31pKaHJipO3kPEyyJmvFlXeoCjA0kCt+QTbn5a1yd5kTtQIoWxIuqcYGawO
         WmKox9ItN+ec1ldksF+m4nvSV+CRDTXFnFy6Ur/unWTbprfzutqOYmBN4qzxMkvEyi2N
         GXqg==
X-Forwarded-Encrypted: i=1; AL+hErEFY6bZy1Yl3C46SpMti+55xIDr7xWMOA7F1O7IrDw26asUGPxWhqT+CycxXakqhDCWf65Wa2qPtgbg0Rg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEx/BZxoibY5dG6kqxT6HdUCLlPNZ+YD2wCw4YV2bKZQkCyI2P1
	tfToB7xjJP99HmgPPVL0jCE8NRfCHSrgWpw/6b9X40vrPUBv2jKgBFXDvjWdrFh6xLh3mPjyIgV
	4Cg6hGYjAAQKIfpnqQ3SHtAmgRxV87tL5wqUFengc6fPpjxTB36JKx5w1+QpyZEerLmk=
X-Gm-Gg: AZFdTZcKuEfdTp6idvhtBQKhWVuUlotMDGfjmcBGwt27shV7ASHnRwrn/6BMeeaqTbj
	4Gi1TdDKW23FP8z6x34TGBnY3o/Mja1pLopBju75A6PmytHRQyYyhyJq5EGqhHKIK1F/0HKz37O
	CyOCda+vaWtcEd1m3YghrN+rivPMLGFHVbfaIb6QBg46uxr5RJhIJgRqpxXXFCG4sGFDHZyEQ27
	8hGi6UmPXC8h4GQZTcjw/GFU7VQQaQbSTRuRbcpJWUnVMw3WUOysNEMnK0S5IBookJOdn93EoBp
	qOfNdHq9pazLmcFdpAI9kRRyCnWv+G7B/nFVrXX9ZRclggy5bBCdHEV5m2vDSoHS2GHvIjOEeK1
	E8vNpfmyZ4qEN1ACRO58Ce0VU1OmZCSB6zGgKpVdXnvIEGeVjP9a2p1UYb9kYgm/3P4Ul3jjQJm
	pCjF8MHomZnOSYVw==
X-Received: by 2002:a17:90b:580f:b0:3b8:cfa8:7102 with SMTP id 98e67ed59e1d1-3b97029eba8mr3375256a91.42.1797594282664;
        Fri, 18 Dec 2026 03:44:42 -0800 (PST)
X-Received: by 2002:a17:90b:580f:b0:3b8:cfa8:7102 with SMTP id 98e67ed59e1d1-3b97029eba8mr3375220a91.42.1797594281936;
        Fri, 18 Dec 2026 03:44:41 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b95ed7sm22102515a91.6.2026.12.18.03.44.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:44:41 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 17:14:05 +0530
Subject: [PATCH v9 6/7] dt-bindings: mfd: pm8008: Make interrupts optional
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
Message-Id: <20261218-pm8010_i2c_support-v9-6-d2559081e265@oss.qualcomm.com>
References: <20261218-pm8010_i2c_support-v9-0-d2559081e265@oss.qualcomm.com>
In-Reply-To: <20261218-pm8010_i2c_support-v9-0-d2559081e265@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797594247; l=2840;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=GxSZb/Nk+WBE6c67rGK9NrjbrZk/XW2iDxGDmpXgwws=;
 b=eV7NaE0F594gs1xJ0fOgpZgg1xd9cerQqEZ37nnMsMUrKeGf7VIi/+NoGMYl/LT5CqV/1Yba0
 aZXqgw/wulbDckUVzGsjxUkOPkIBwU0ciyM82I3odiVjjvab64lVMAZ
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX4/B8seBMUJ86
 ebzHkCX8KbR+UW7T+OBGrsbHaU7kyfsRjDP22hKibXE/oqtG85XoQb+fjMaGSaveIukN3A5FdvJ
 5C1NKqc+Jt1fVskeEdk1s1FA4eIGbgeGcAb95zxwDnkRZpG/rrsM4yCvmsQbD9avu9vXfaznACb
 /bV/ji9Cq7Sh/QL9bV13ZOnCTLGXlqVN1NzqPzHWjVk65KO98k4EsDQAR7gMYB5YLq3q85XS1db
 drwfTBVO3nokFq/jysdtN3ZBSzb+m4AV9C6k85SJxJD+3Lmn3fhGowmT//4M0CdiXSP6CO2yNxw
 psxe/IqPoKBsVUvCZ3efWI3kjeG91XLYEbXXiOLSsEa3CUb4d8nNmMGEVdoHSZekqJPbHe57Uvu
 6faUx44/FVCwzGsaqMLw5AKm/nYmD/VplQy+VwJM0VQ6shglnOa/vAUudjym1TsBjcwRjpJPk+Z
 1sGiIaHeRfLUO2l5UMw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX5UZ9/90l70lL
 S2Lfm8bEGdGo6lTAbbwwrjUiZ8qMqbJa+3XIwCI6dbUDDrAstCGN2tpIiqcQwY79EBHELWq9WNw
 iVNls+oQdl7Zmiec8ATE+wWJX84kgKU=
X-Proofpoint-ORIG-GUID: _R31x2crjnsu2FM7B4oEPN9IEFqRnwvF
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b251cab cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=4cxIWt7mJY01c5oq_VAA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: _R31x2crjnsu2FM7B4oEPN9IEFqRnwvF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180046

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

