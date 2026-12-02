Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796210896;
	b=unbOd8qwz6v3aoCXqaVEjzT9eGsPwokwa7A3D8AY9IfKHPCBmJL0YCaxC6ZvAnE1F2YI
	 ia+xUshjTngH/C90NbPsvuHC/8j+itsXeFBLQXKMhWNPpsqOK7fYF+IHMS83e/UJCBgkX
	 uGS8XXcdSxsw4EfOYhh4M2yvqc9uPh9Y5hAcmeVox1/dbJQFmROyxVbpVOgHitod4q3OS
	 ViAZJxB5J1fSbERz0IaU8RQoTiPqKHBn3QWcnFtNQ22SZWilVhiisuad6du1iUmYY/82l
	 N0yXViv5tTZ87Zxtw8Y+GwCLwnqsufS2VtJ1k3oQ5SiSxQnqOUQl9xZivlCILlOgAYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796210896;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9JhGHixMJWQAJ3bKq74zMPMz1tAq6uVNCIB6t4RBcXs=;
	b=re0sN/hF8ezopl90OcsJe4ijXBcpgqM57Dn+X0HHkkrhLSMMsrRON0OoEdHCMcHTUYsG
	 LSv9ubxY7qg96QtOwYFG2IypSQIA8bXugyrT1EXBCOPdiZD/b7h4Vozc3UCvKtsMBhMnb
	 /mirCI+IsgLs/uFRX6/GO5U9ZONegRgMXCcQqT1mMm1TiIWXFJ95GbET6Ajp5vscXCewg
	 BHHOPrMGtxSpkWm1KKk6vXf2JRTK37Wl+UmfjS3R6dv/rIlj66naVrPPYqQ75EOpdnQXH
	 sLtIfLAZrE16sO5/X4brWQ/5QOI20kIH4k8/B7unhjAz/X8A/a7dGKXS7OtP4lDW7wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SJl0U0uC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c8ahQ0NG;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 384BC606A688
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 11:28:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 384BC606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SJl0U0uC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c8ahQ0NG
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2B2dps848576
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 11:28:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9JhGHixMJWQAJ3bKq74zMPMz1tAq6uVNCIB6t4RBcXs=; b=SJl0U0uCVqhvrtvp
	0vrEN/+Xd/FegAUUdvZxnZ+GOvlYW9+EnhRIS/m9aeqdDQ6UwjR8oDiadY7Oou/1
	2EegBtjK3bnrppmx1cDbYCcLNrM1Qizt2EyER5F+tTk0SaBy6tggXXQrir+alHqL
	psn8FvWdpDj4ZVZn4i6Fr8Qv5craGkEWlQt167yyY5LNRO+Z9oPlu5cLNPqZlpwD
	UIWcbk/Ur6J77BTh0USclPzhISDfRMbrfkm7UjEOzXiY2NDkGGvaWQmtBeIb3Yro
	nNVrDFPII1ZHc97fQ7dW4QErwq+TR4N1xqZSO+p+VotLTluEXM9sxLJ3RJpG7Lg0
	VlfeWw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj430386-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 11:28:15 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9495a1f5e47so434532385a.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 03:28:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796210894; x=1796815694; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9JhGHixMJWQAJ3bKq74zMPMz1tAq6uVNCIB6t4RBcXs=;
        b=c8ahQ0NGOBk7gRAj7VKNWMwa9QUeemBULZTwgZG3800oEEHKpR3csAluAgwvEdXHLq
         d9UfKVDdioDuCHisvOorMpIxnGgN23Xc1m7pOlxLCc3Guru+X7IXKdEDN9X1gVyqg7aL
         Bs/l0iNGjHxP7LAxM2aBwFZINJwATL9FoQFPWYG/4dE9fZoL7wvs9+ZkaAaGVe79yEa4
         aAQpWrME0790TTtAx22DVdufze0kW7Qb8f/hVA0OCQ5hJ5LSS5op0qcGD+AV9y747SFW
         sGzmXGc3Cx7x60jsLJTXC2jJLsNkWzJS5s2HYhoV8aR/x8WzhQj+08PIgb5DpQyyPW1x
         NEmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796210894; x=1796815694;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9JhGHixMJWQAJ3bKq74zMPMz1tAq6uVNCIB6t4RBcXs=;
        b=Kns5lmpx5IhCm2eyx0ArXcniHi1qEO6fbXKTivP7niMPzRWAplyBZEJGpehsMmHLQk
         yo1kn5ops6DvPqhxQQNESmSiVRsmYImrDJl8VkI7m3Q6zj51UrvI+DirfPt/PRGENv+C
         o/QRpDDBH8t4YT4bgObL2NGa8lDRhSLPdyNyicO8Fdh9n8p6E7Ly6Io2CYBalf3k+HFJ
         XFG901imUaU/fXPKvA8prWaM6WrAfCbbrXlZP00ktrWoWfQcKMeULFpvCyExj33mVqZl
         6G9t2QgLrW51HY1Ed2txotSFk8kmttobQv2kDo0J5jjr5KyT648SaEfkuQS4yGLo6SDh
         Y06w==
X-Forwarded-Encrypted: i=1; AL+hErH7D8fdBUnWZrQVpEe7mQdmeG1Jk0VaE9wsxYU8bTVoi4bJzQyNjfay+GNexeIYewEiN0oplfLbl3XYr/k=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Nja29vyqUgO2RCfNzGZ1TfBnvTJvq6AHsSkaiop14z7oy29jv
	00q2NtPh5hGPHTgseVGcuyS8sNcq5Q4WCVi8cNT01/t5ULXILbm5KdTN8xpIB3U3SnJrAYVOfX8
	849fPjwIUijZ87pBppbhzXmBQBLkS5SQdmdVIvampK5PDhlMsRx8nLYL2RG1imIvb2o8=
X-Gm-Gg: AZFdTZdRVFaxNXoLI5aZPZIDMAbP10b5dJMUQvpRpr0NVqCJdRjEqgJx7lB7VdfeoRQ
	Ufe3ofyJ2XaMwsiqMFa4F6gT02Mqp9fickW5nJ0jXDvkGVlTqSSK3JIwtpNueLK8FYyw+XeMXlx
	8O6RYnKMoAiIDN+y8dNRvf8tmGhKYpWDDadVjnchjEN03aPeY7CUEt0dvOFgC2aEMROVCJapmw/
	Mjx2NLDEbUorjCCRTsYgcXoQvGvrCruB8hIcarmkKvsqW4M77/0akn/WhIPS5ylEC2iXEYhZJu7
	mvcZQVsc/ousqfzChaCfv9rh2rdKHgz0w3wws0PecMzAY/3S6Q+k/5bA8jihd8IkThpMU/xcwfX
	qIFlrsucbfMFeRAWw+acT9UOgRpZHnW5Cag96781n1r0VMkkc+QKRjKGy22UgMVEA+zg4Xc+P7h
	lQGGXX9CSqjKTViCumnGhIWEpVAdsbjEaZ3gexU/YvidOIbtTF1H5V5Qb/V2rxUzE=
X-Received: by 2002:a05:620a:19a5:b0:93c:8881:8df3 with SMTP id af79cd13be357-949ba9cbe9amr7446797685a.46.1796210894323;
        Wed, 02 Dec 2026 03:28:14 -0800 (PST)
X-Received: by 2002:a05:620a:19a5:b0:93c:8881:8df3 with SMTP id af79cd13be357-949ba9cbe9amr7446793685a.46.1796210893856;
        Wed, 02 Dec 2026 03:28:13 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8849e598sm1110719355e9.8.2026.12.02.03.28.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 03:28:13 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 12:28:05 +0100
Subject: [PATCH v2 3/6] dt-bindings: clock: qcom: document the Seca TCSR
 Clock Controller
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
Message-Id: <20261202-seca-clocks-v2-3-31319fd8ccb7@oss.qualcomm.com>
References: <20261202-seca-clocks-v2-0-31319fd8ccb7@oss.qualcomm.com>
In-Reply-To: <20261202-seca-clocks-v2-0-31319fd8ccb7@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Tyler Baker <tyler.baker@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3554;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=TFdvkog8sMtveJH9hO8Br5Ns9MnAENFIJzvoAO5WBts=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrEADFJJeim9RHosg/PbirOOnOtPmYVf6daY1qi
 L1Wc8/WNN+JAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxAAxQAKCRAFnS7L/zaE
 w6+OD/9prKvza8X2Wy63CoaP82KdBqe7LJWSd5+sRQgc7HA+QUYm5iqJ3cGBbxfrEbmLPLo1NrA
 ooNdIJKtpdib0GEgMvNYekarC+h3ZbGgoUCmKQ8ZpyKV3Dcj4c56+4k4Zw6GvWF6drqbUvZsPje
 5E0horHWzbLfhJRs+LM9qDmBaHE//FLRYmzHFdRuhg0o0W6H4Otn/lXaLD9eIrjFXYKqk+6N0WP
 +U+2+1zY1NXrL+pujTTme2rtZYwGRunFboYpTWFnxF2gmAnHQUyaWtNV93VwtZYvRIYVnQoKVYv
 W2pz26kCO/NoTQNIa5QHyijHYbif7u+84Oj8xiM+6qMhAN4d4DTzomFZdHzy38gQGS9Q8zoJtXq
 r15+xpOZwStlJxXwcMD4E3rfngm8zLwCic8D01/JH0tdo+xl3aWcAfp6Z2z/Lkc5PXpvaDZ97E2
 28AUXajfpwHiGK8Jc1v6e2AX+koJaca9X/DorENmvHkMuNFK5Bx7TLLHWaODv9+Fuko8ZYpKSEm
 NeY6hKITE7arkE8P/rAhjV5sqv9aHmfo8scg1gGJV0uEVhhQJxaHuoVVm+aYp6XeQpl/qLGIpsP
 NnslKpRG4doZvZosrA9QxClIVYR5g4xc2YsXgYUF/ht5H1u5032IT4cRVp1jk1kbOFJamQ2tL0i
 3Jivqxj5EjIhwfA==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0NSBTYWx0ZWRfX8q76Hm5JycnX
 DyJz9SVueYu5D0H706Gq9+zxJL9J9dLVJgxvqFBVtJa9PanMVs397Nic2+ZPt9RM++0CKZaziQt
 jI4xFuEXoyHT1iyrmxwhGOtBHkcFXB5as4cDkz4wUZGvM1Na6KNjk0wgxEjgwo/h1y0MWa7aou8
 Q4Mi3RPOHIZ85DDDN3HCAw7qUjhwQBygvp1xFkg+Uc8lhD0NrjBbGYsmbfOP0xs0JzzGrQiRYIU
 JsG+urjaDTFQQUO154pJIKvctsFW0HqJJwUdE+5gful5tGWMCXNRgU53sum/Mw6QXCop7buuwyb
 lq/OCxPoNqrT16kTI+U18e25jkP5jI8uRS9cwLlHDEDGJ12wHX/OEq5Gb1QubzDbvtoJfmILWAL
 IuGfK6qdGbIoWENH1NjVGLO0XIzzUeNYLLyHfVOGsVm6zFIOa7T94+qBb/YK5xfgt6Y40R0kwqK
 h7ENhfLoOv/VH84JRNQ==
X-Authority-Analysis: v=2.4 cv=X7nHu2Te c=1 sm=1 tr=0 ts=6b1000cf cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=Eo1YCTbVZX2S2jacn6oA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0NSBTYWx0ZWRfX3AmqrEe3YICo
 fHGFgDvjjOjZCb42YbpYzMx2nAbaMiwDZlCMpf6YClmhW3Ra8JTgKOfslIwJcWHjac1RD23LApX
 VG9HclbnH5Sg63ET8Pcp/L0GzqqNjyA=
X-Proofpoint-GUID: wa9UziXFkFNIewIn9Bk5A46Vm6e7D6xi
X-Proofpoint-ORIG-GUID: wa9UziXFkFNIewIn9Bk5A46Vm6e7D6xi
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 bulkscore=0 clxscore=1015
 priorityscore=1501 spamscore=0 malwarescore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020045

Add devicetree bindings for the Top Control and Status Register Clock
Controller on Qualcomm Seca SoCs.

Co-developed-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 .../devicetree/bindings/clock/qcom,seca-tcsr.yaml  | 64 ++++++++++++++++++++++
 include/dt-bindings/clock/qcom,seca-tcsrcc.h       | 25 +++++++++
 2 files changed, 89 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/qcom,seca-tcsr.yaml b/Documentation/devicetree/bindings/clock/qcom,seca-tcsr.yaml
new file mode 100644
index 0000000000000000000000000000000000000000..c1ba7827cb83c26fb99a3905c287426cba30a4af
--- /dev/null
+++ b/Documentation/devicetree/bindings/clock/qcom,seca-tcsr.yaml
@@ -0,0 +1,64 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/clock/qcom,seca-tcsr.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Top Control and Status Register Clock Controller on Qualcomm Seca SoC
+
+maintainers:
+  - Bartosz Golaszewski <brgl@kernel.org>
+
+description: |
+  Qualcomm TCSR clock control module provides the clocks on the Seca SoC.
+
+  See also:
+  - include/dt-bindings/clock/qcom,seca-tcsrcc.h
+
+properties:
+  compatible:
+    const: qcom,seca-tcsr
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: TCXO pad clock
+
+  '#clock-cells':
+    const: 1
+
+  vdda-qref-1p2-supply: true
+  vdda-qref0-0p9-supply: true
+  vdda-qref1-0p9-supply: true
+  vdda-qref2-0p9-supply: true
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - '#clock-cells'
+  - vdda-qref-1p2-supply
+  - vdda-qref0-0p9-supply
+  - vdda-qref1-0p9-supply
+  - vdda-qref2-0p9-supply
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/qcom,rpmh.h>
+
+    clock-controller@f1d7000 {
+      compatible = "qcom,seca-tcsr";
+      reg = <0xf1d7000 0xf00c>;
+      clocks = <&rpmhcc RPMH_CXO_CLK>;
+      #clock-cells = <1>;
+      vdda-qref-1p2-supply = <&vreg_px11>;
+      vdda-qref0-0p9-supply = <&vreg_l1h>;
+      vdda-qref1-0p9-supply = <&vreg_l1h>;
+      vdda-qref2-0p9-supply = <&vreg_l1h>;
+    };
+
+...
diff --git a/include/dt-bindings/clock/qcom,seca-tcsrcc.h b/include/dt-bindings/clock/qcom,seca-tcsrcc.h
new file mode 100644
index 0000000000000000000000000000000000000000..ab77bb343a607813def35276fdbfda927accf346
--- /dev/null
+++ b/include/dt-bindings/clock/qcom,seca-tcsrcc.h
@@ -0,0 +1,25 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef _DT_BINDINGS_CLK_QCOM_SECA_TCSRCC_H
+#define _DT_BINDINGS_CLK_QCOM_SECA_TCSRCC_H
+
+/* TCSR_CC clocks */
+#define TCSR_DP_RX_0_CLKREF_EN					0
+#define TCSR_DP_TX_0_CLKREF_EN					1
+#define TCSR_DP_TX_1_CLKREF_EN					2
+#define TCSR_DP_TX_2_CLKREF_EN					3
+#define TCSR_PCIE_CLKREF_EN					4
+#define TCSR_UFS_0_CLKREF_EN					5
+#define TCSR_UFS_1_CLKREF_EN					6
+#define TCSR_USB2_0_CLKREF_EN					7
+#define TCSR_USB2_1_CLKREF_EN					8
+#define TCSR_USB2_2_CLKREF_EN					9
+#define TCSR_USB3_0_CLKREF_EN					10
+#define TCSR_USB3_1_CLKREF_EN					11
+#define TCSR_UX_SGMII_0_CLKREF_EN				12
+#define TCSR_UX_SGMII_1_CLKREF_EN				13
+
+#endif

-- 
2.47.3

