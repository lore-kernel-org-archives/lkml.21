Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796778336;
	b=h599erBNVDRqYbyK3m2aZr91NYk704zfgPzT3l2cSjvyfIykpHQRlTGXKJAeH9ObYvcO
	 1UXv8MXK2Cl6Qy4D9bloO7nDpaSMHFhFeFd3AfEKf8drkLkdIwUJr8n+YtQ1ZMHuvakHU
	 CNZe/+TKiTQlT9IGDYtouCnQEoVdWJpZkwxLVuOQzH+mUDQvUm/Pu9l+qEadLSUGraAtK
	 p8SlygF4BnUHGVNNVYNvxDwxSUfa1GxRVxWoPN/XhckAcjM880RMU1l6iVjfZjope8iII
	 Wi5PZFRZpvb5isJJn3QAmfWMp9tpfwotn0PRhLxUlIDNie7T+g463kvH2NRTROOnuvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778336;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HKeGZpgdk2i8MXHNhZGXl/Ob2fR2i8WWS7EwMPBVaRY=;
	b=ez0RByWZkzDQ6n8/gGTn0+SQM+XsrlnqpzY+M8ay7DWpkBvyCSTK5aUXPB80TByedHXK
	 EG9E9PsD6yZgmNkl8DIzSaDe+s6JAG11iGEM0JrR1Xggsj8a3d8ApIgjSUkcvG60YNuOs
	 4zxaDPGyTIdnfY4MJUN8Z8onMlB+BRxykYSe13BaF/O5MNCWlXXukJSxaIhy4m82ttcgL
	 Nz/Ee1o3E8zwgyZhK7YsdiLNO0Noovx7jxgia3O9KAX+PPRsWYIZwodw9MdfqT93Pb0TU
	 vnDF7tnAarsppUuF/4HGKb3bjmG6ct5/bHejlppPANUEzLKKBWdzph3d6mvwOZrqYpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BEwBwLL7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="PgWAU/CW";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B30D5606A335
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 01:05:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B30D5606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BEwBwLL7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PgWAU/CW
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8KkI3U3467504
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 01:05:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HKeGZpgdk2i8MXHNhZGXl/Ob2fR2i8WWS7EwMPBVaRY=; b=BEwBwLL7rdmi5DhN
	00kgpByQCZakZdJtichnP7LeBwupNQqhx3OmzLXP0PRHYbnd3u72a1rCj/yNGApR
	4uX5DV7H1wvIt5tJkBcR0Z0JbKhe9pl75Xr99BVlhz3O3op7FUTW0bwF6WyLIWOt
	OQ91AZOgpHlyGVWD4URVVDWXvx4+GjFzLPIrd+IP9G9bLO/WS7nDHA0GM9dvVECS
	F36YLZHoKyFNO55N+uNxbEIWQo8/M1PiPtscqqKTiP39U7tX/BZFpbggSvDIQBng
	sRE6lwx9xRyiTS3VLfDp0/ITO0HOokRd/I2U2DSHcWzck+bQkir46vRFUcljqCYT
	ei5yMQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerh90y20-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 01:05:34 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-389adbf78b6so53521eec.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 17:05:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796778334; x=1797383134; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HKeGZpgdk2i8MXHNhZGXl/Ob2fR2i8WWS7EwMPBVaRY=;
        b=PgWAU/CWq5qcOcBb6UBS3Qeh6btJh/DO+wMmDcJWCKRP2V4KARwvrpzBFzwwzY4nzG
         ZIO/qLhUfrp4GLarJ7pTg/ddhMUgKJEMl/df134YLgcowPKvwWza3PjdDc4WGWCOt4ZT
         rFmyKCvV/HpM7bKseLaDmn5XU6wGiLZFJdpZmdYKyvHtl9Qu3hB6ewRWOgexalMLyUQP
         e693JikCfsAVeyRVRotR2/wi6UQ17W6FPqYRUXeRm9sDjIGORN0mGRklCPP7mh6Xcklm
         fVCA38C0+QDDXqgWPdoNs/QVoI/4VSrKsp5r/NBtooiL7Jn5Z4RDu32TwzJR1nxBX1Tp
         W6GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796778334; x=1797383134;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HKeGZpgdk2i8MXHNhZGXl/Ob2fR2i8WWS7EwMPBVaRY=;
        b=o51A0/FV35Dl7OL0GSRv7Zua9yYU8mTldagH0PAp9w643zZaDOVuxn6lNFWcfctdg2
         mkzcYTRzM1+0sLXnPvUDnZ3VGixJrf04pDVB8JJH+d2Jc4P5lwn+L+V/gwGWSL0X3E70
         GgqNf2Tj9Ng+DRLGfRZGaNHah1s19/Ob6Peq07xN4IQo7iId7vAtNHJMsou/h+yb8cDD
         osw7WPzgChAjkw3jh4Oim+bQHlXukwCDNvO4sYWyh/qC5NGzHKNBRlIWyQeIB/3CQQ7f
         0G1c+jb04htnn4bbOwh60vYp7mbtWaxgCEIMbpOOz9MRH+TD/g3/v4+fLrZhLOk/ooxq
         i2Jw==
X-Forwarded-Encrypted: i=1; AL+hErHo0+q03QyF4scaMSB1d8xWhu4D8Rm+UtGskWyMC8tFjSvgYqPAzS+ZdEyVTlhF4lR4YeDTKlHm+dclVp0=@vger.kernel.org
X-Gm-Message-State: AB4q+uESPeGGUuFIT+54FjwKj2wqBiVRCCIX+p776vgIgUqC15Fft47R
	zYYZ15cQdu7AAzb0DAyCbyWbIs5zj1UJzN69lyqiEyO0cj1nf2t/HaQLB66/cKkA8azdCXlrwQE
	pjfVMrSDksOjqlEYrwJhkvYwKiVyBQu9dzjWKJi3qjWFTG+g+yqBDpS4Z2H0r2Og6qL/1FE/JrR
	8=
X-Gm-Gg: AZFdTZdq6cG3EDP9BkSSo+dS4VaNf6ht1gZBLfagPDhnMi4VW4ZVebGdfkc4kkHmteE
	DlOHzVPhT5nzDR1ad79VTxWZS5jX4SfpWpOkVqDc91ePn4zKeDRX/RjKLIwR+l0jjV209WhDccw
	Yqa/BLWpgredh9C7GZc/wSXkCUnEhWZpG9Oe5bG985/3EGlSGLSTkFEbbTE8tEh07uoYh2fgbKo
	xGo8QL4ek6QSVzjInxOyK0Xa/pcJPQtXtzkbVASgGTNzLkNIha+gGKZATxLcsKkFZj3JFKNNCu6
	QtdPpi4VqKFQhzj/bSzfgMRVQ4z7jHQzkblMWQUxiDRl6FQZm5naY482rna4CeV15GlBwtQ4u8G
	+p/P26jf24m1HCuQhf1KWxG4YMT/PLLdYS/wAqfPftdSSiUbudypHGAHj/LP0kLOBO1RI77o4Gg
	OdFoGEt6wp80DarYzlLS2Jm7Mw7H6j00h3qg==
X-Received: by 2002:a05:693c:8003:b0:386:a698:6755 with SMTP id 5a478bee46e88-389bc2606femr1842072eec.0.1796778333389;
        Tue, 08 Dec 2026 17:05:33 -0800 (PST)
X-Received: by 2002:a05:693c:8003:b0:386:a698:6755 with SMTP id 5a478bee46e88-389bc2606femr1841997eec.0.1796778332683;
        Tue, 08 Dec 2026 17:05:32 -0800 (PST)
Received: from gu-dmadival-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef97905sm1812657eec.16.2026.12.08.17.05.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:05:32 -0800 (PST)
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 17:05:26 -0800
Subject: [PATCH v4 1/3] dt-bindings: media: qcom,mahua-iris: Add Mahua
 video codec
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
Message-Id: <20261208-mahua_iris_enable-v4-1-5ad2ebd6d2a8@oss.qualcomm.com>
References: <20261208-mahua_iris_enable-v4-0-5ad2ebd6d2a8@oss.qualcomm.com>
In-Reply-To: <20261208-mahua_iris_enable-v4-0-5ad2ebd6d2a8@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796778330; l=6364;
 i=deepa.madivalara@oss.qualcomm.com; s=20250814; h=from:subject:message-id;
 bh=tk87SX32wWAmf+nMPVtRrrM2scUJySC7gy98uFDo7to=;
 b=Xbq6N+liwgSBmU1zsPdGhcksprAin5uEjX3OSQBE6R4gxR+OV/ZFi6Up9FgTTlP0csLSVuG5R
 GG1hXZUuIMDC15EPVDmsrmiAKiyI0i0BtyYhAkQPnAKof5g2ikLm0w3
X-Developer-Key: i=deepa.madivalara@oss.qualcomm.com; a=ed25519;
 pk=MOEXgyokievn+bgpHdS6Ixh/KQYyS90z2mqIbQ822FQ=
X-Authority-Analysis: v=2.4 cv=U5sHnuru c=1 sm=1 tr=0 ts=6b18a95e cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=ZjsRUOjYzCQhN9IHvjYA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAwMyBTYWx0ZWRfXwW3TTaWN5Ka1
 IJ/u6Madm0H+tlESZfmdDLbpkGHq3X+JUkxBeBKJbrsrdOTrv3WMrhT0GDb/W+jRvaZUUG8g4cS
 EC3DQZKArNp4z4GqgHghKrGKJm/2GS1DcoI57pArIslpuBd4gLQGpwQsYzv5hQlqv5WLcRSHGF+
 GZKj2qBmaw38pZ/iAq/eyOz2tiUiIjTJ+DcfErEmDvkkkFzwp6ng1Q4liZUAglsLzhcJsjZFw5l
 VhjfpCzQXq3LK8z/sNNJ/oDYY9BgOiPZoGhejB2yoJzLMR2QBBPIl1Bdv4929r1pNcnKKqqTZTW
 lQr1XmvlP+5UlNWi+G4Nvt6zvd7V/cfzLTo/ruaMvYTuUyx7BeGRUzJMYGg+glUjaEujVTYdkVy
 mXLUG2ZGOrLnUFPXkeVMiuvMIKB52XzQQ2P/9LFPaW/NvFWCv73wrCOuod4QFnOroaWhXWTriM4
 jD4f/mDIDXRFa15qanQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAwMyBTYWx0ZWRfX0hEw27QuA+Pa
 XhnlVRGp/uRalqZZ/a5AVbk83aid2aB0pLYvlxzqY9gMHXkVAqJPPF++dGoL+uFlJUwAZV36ScQ
 ou4Ic8KICS+bjMYWjzESR7by1GXJhy8=
X-Proofpoint-ORIG-GUID: 0EZOkcNJQEZMFJTUTnzS_aZjZXvRfUpx
X-Proofpoint-GUID: 0EZOkcNJQEZMFJTUTnzS_aZjZXvRfUpx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 suspectscore=0 bulkscore=0 malwarescore=0
 priorityscore=1501 impostorscore=0 adultscore=0 spamscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090003

Add a devicetree binding for the Iris3.9 video encoder and decoder block
found on the Qualcomm Mahua SoC. This is a single core derivative,
leveraging most of Glymur data with the clks, resets present only
for vcodec0 core.

Signed-off-by: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
---
 .../devicetree/bindings/media/qcom,mahua-iris.yaml | 201 +++++++++++++++++++++
 1 file changed, 201 insertions(+)

diff --git a/Documentation/devicetree/bindings/media/qcom,mahua-iris.yaml b/Documentation/devicetree/bindings/media/qcom,mahua-iris.yaml
new file mode 100644
index 0000000000000000000000000000000000000000..9d02c05633c00134a585fd49e4cba125f8d74c30
--- /dev/null
+++ b/Documentation/devicetree/bindings/media/qcom,mahua-iris.yaml
@@ -0,0 +1,201 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/media/qcom,mahua-iris.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Mahua SoC Iris video encoder and decoder
+
+maintainers:
+  - Vikash Garodia <vikash.garodia@oss.qualcomm.com>
+
+description:
+  The Iris video processing unit on Qualcomm Mahua SoC is a video encode and
+  decode accelerator.
+
+properties:
+  compatible:
+    const: qcom,mahua-iris
+
+  clocks:
+    maxItems: 6
+
+  clock-names:
+    items:
+      - const: core_iface
+      - const: core
+      - const: vcodec0_core
+      - const: vcodec0_iface
+      - const: core_freerun
+      - const: vcodec0_core_freerun
+
+  dma-coherent: true
+
+  interconnects:
+    maxItems: 2
+
+  interconnect-names:
+    items:
+      - const: cpu-cfg
+      - const: video-mem
+
+  operating-points-v2: true
+  opp-table:
+    type: object
+
+  power-domains:
+    maxItems: 4
+
+  power-domain-names:
+    items:
+      - const: venus
+      - const: vcodec0
+      - const: mxc
+      - const: mmcx
+
+  resets:
+    maxItems: 4
+
+  reset-names:
+    items:
+      - const: core_bus
+      - const: vcodec0_bus
+      - const: core
+      - const: vcodec0_core
+
+  non-pixel:
+    type: object
+
+    properties:
+      iommus:
+        maxItems: 3
+
+required:
+  - clocks
+  - clock-names
+  - compatible
+  - dma-coherent
+  - interconnects
+  - interconnect-names
+  - power-domains
+  - power-domain-names
+  - resets
+  - reset-names
+
+allOf:
+  - $ref: qcom,venus-common.yaml#
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/power/qcom,rpmhpd.h>
+
+    video-codec@aa00000 {
+        compatible = "qcom,mahua-iris";
+        reg = <0x0aa00000 0xf0000>;
+
+        clocks = <&gcc_video_axi0c_clk>,
+                 <&videocc_mvs0c_clk>,
+                 <&videocc_mvs0_clk>,
+                 <&gcc_video_axi0_clk>,
+                 <&videocc_mvs0c_freerun_clk>,
+                 <&videocc_mvs0_freerun_clk>;
+        clock-names = "core_iface",
+                      "core",
+                      "vcodec0_core",
+                      "vcodec0_iface",
+                      "core_freerun",
+                      "vcodec0_core_freerun";
+
+        dma-coherent;
+
+        interconnects = <&hsc_noc_master_appss_proc &config_noc_slave_venus_cfg>,
+                        <&mmss_noc_master_video &mc_virt_slave_ebi1>;
+        interconnect-names = "cpu-cfg",
+                             "video-mem";
+
+        interrupts = <GIC_SPI 174 IRQ_TYPE_LEVEL_HIGH>;
+
+        memory-region = <&video_mem>;
+
+        operating-points-v2 = <&iris_opp_table>;
+
+        power-domains = <&videocc_mvs0c_gdsc>,
+                        <&videocc_mvs0_gdsc>,
+                        <&rpmhpd RPMHPD_MXC>,
+                        <&rpmhpd RPMHPD_MMCX>;
+        power-domain-names = "venus",
+                             "vcodec0",
+                             "mxc",
+                             "mmcx";
+
+        resets = <&gcc_video_axi0c_clk_ares>,
+                 <&gcc_video_axi0_clk_ares>,
+                 <&videocc_mvs0c_freerun_clk_ares>,
+                 <&videocc_mvs0_freerun_clk_ares>;
+        reset-names = "core_bus",
+                      "vcodec0_bus",
+                      "core",
+                      "vcodec0_core";
+
+        #address-cells = <1>;
+        #size-cells = <1>;
+        dma-ranges = <0x0 0x0 0xffe00000>;
+
+        non-pixel {
+            iommus = <&apps_smmu 0x1940 0x0000>,
+                     <&apps_smmu 0x1944 0x0000>,
+                     <&apps_smmu 0x19e0 0x0000>;
+            iommu-ranges = <0x25800000 0xda600000>;
+        };
+
+        pixel {
+            iommus = <&apps_smmu 0x1943 0x0000>;
+        };
+
+        video-firmware {
+            iommus = <&apps_smmu 0x19e2 0x0000>;
+        };
+
+        iris_opp_table: opp-table {
+            compatible = "operating-points-v2";
+
+            opp-240000000 {
+                opp-hz = /bits/ 64 <240000000 360000000>;
+                required-opps = <&rpmhpd_opp_svs>,
+                                <&rpmhpd_opp_low_svs>;
+            };
+
+            opp-338000000 {
+                opp-hz = /bits/ 64 <338000000 507000000>;
+                required-opps = <&rpmhpd_opp_svs>,
+                                <&rpmhpd_opp_svs>;
+            };
+
+            opp-366000000 {
+                opp-hz = /bits/ 64 <366000000 549000000>;
+                required-opps = <&rpmhpd_opp_svs_l1>,
+                                <&rpmhpd_opp_svs_l1>;
+            };
+
+            opp-444000000 {
+                opp-hz = /bits/ 64 <444000000 666000000>;
+                required-opps = <&rpmhpd_opp_svs_l1>,
+                                <&rpmhpd_opp_nom>;
+            };
+
+            opp-533333334 {
+                opp-hz = /bits/ 64 <533333334 800000000>;
+                required-opps = <&rpmhpd_opp_svs_l1>,
+                                <&rpmhpd_opp_turbo>;
+            };
+
+            opp-655000000 {
+                opp-hz = /bits/ 64 <655000000 982000000>;
+                required-opps = <&rpmhpd_opp_nom>,
+                                <&rpmhpd_opp_turbo_l1>;
+            };
+        };
+    };

-- 
2.34.1

