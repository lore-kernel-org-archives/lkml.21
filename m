Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258596;
	b=Du0MziotCYgVs798T02yZaSPUeB0O/noGwpAIre091smVEPj6CKHfHhWIyTcl7zbvzp4
	 J8qCtX6P8ArnNPuI5Fo6ThTw6Dnt05t3cSpKJiWykOXX11+ryx5DUPFfTg67YtWi2qfqT
	 ogMUZAqs9UhXXpUTI/CKOk4nOOUK5LghZgJk9wP/h+25hCcqGBvQtEh0VsbazryAITuu+
	 nPV/ZC2H5BQxUNJ1Z2GON2Jn3QjF9/DRPocIRbgOvsHN6We8uj1BHWkWADhmIwsdCzD5i
	 KQFJpPLYMXqHZrAJEkd/oQ84JLMhcOntez65Q2a2MGw8T4vH3wCbwrZu3eH0ql3IC6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258596;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=3N5KXNXoqY1ltXIsPKUBzACFGQorYi9eCskl0swafeU=;
	b=w/1N2UAdb9H4XAvZ2gPAn182KxOISapnWnxkv2wfe2qkZGVHdAOwcUvIswnsjy1bcqq2
	 Rw5O10Zcvo38uWT1iHslfREeyEw8nBtlSDgEbeQWAFf9jrms4W6KV4Yl5idsN5qFiy6hh
	 utw9+KFSnIaijJVG97RPw+of2V60GZj9T1v23KdPpfNvJviqPhOVnCgF5WaB1Y6l426Vj
	 tSsdnrKc6sFK73vIUseuwmrT46abV5d1ELllJS8jGfS4aiP8Itm3RiJ42ZP+8YcNztpPo
	 Umixd+m6NiCLBolII9NWeJX+8+rOd+cGVRUPDX0eWAthqheKwq3KMbKlqU9/HroOOQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RZlscDcE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZAzBsjM5;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89593606A33E
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:29:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89593606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RZlscDcE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZAzBsjM5
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDk6tV3637713
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:29:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3N5KXNXoqY1ltXIsPKUBzACFGQorYi9eCskl0swafeU=; b=RZlscDcEmIFDoJXP
	vx5f9Oxbeebeb4BPu25iJUgexcJ37iWwXhYJimSlht3upCc5Uohhds5jpDCT7YhX
	TN5oxown+t06M+stUqQ8ujleAv2B78bw55C5cDboyuG4Fkv080EzRnpzqhf7RNXo
	8R8I9xdK4zKLvYXdlhvf9yz+tQoKDPg/2SYJNQkSaRp9EzOJMRpZiyzOSX77d/fH
	xxQkkHTb5swZSMAbKEl/DcD4ckEMcIeZsdsXr6YZ3Ow7t84WJt/2c+ZkEwlqQ6Br
	/ojNhN3ANCd7N4jI4XGKzRU+cgvfhp/BcjFJWdDAvaS9o7wp50nZTk7lDCQy2ZRM
	smcKOg==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdd996s4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:29:54 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7cc4149b885so2855884137.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:29:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797258594; x=1797863394; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3N5KXNXoqY1ltXIsPKUBzACFGQorYi9eCskl0swafeU=;
        b=ZAzBsjM5yTmN143IJkMPqYwLe6CsLoIVlUaOZ719gAqbKf95JMBQ+P8H6UhRNO67X2
         JOL9ZNCWCmi3uOrwYpG2cKvpJvPviWO1f22eYdboGAvK0smlZyTEkw7HuLHi4lhLKEFb
         NkrrWjU6ykfPbN67SynuO6gtepZgcjIWkuJ/TO2O3CyAvgO91FTHgLwcJUl0Ox7dNpSy
         p1sI+xk7hv5t/5FmM+pDfz13hDHE/yNE9bGqUY1q7soM4CxHHSokWDIdZqbKbhhPXZh2
         E1OxXEn56YG196242E7sqNwPS/wMiKmfhSgpqXy8kQRxAfV15NhTP3NrYdSjrcNLF1rV
         SSiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797258594; x=1797863394;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3N5KXNXoqY1ltXIsPKUBzACFGQorYi9eCskl0swafeU=;
        b=KOZYCTe5IULluyNx79j+YJ4nWUyyRh0PF29p0qghwjCQGSMyz6DVhzWwt1VNCdtI2V
         2L+ZljKr5JmVgeNxRgXPkOmIYuLcNlvaDMFvrTYdbJ/MqP5nx5Zy/ER9jl7EECYTcZXa
         7KUxkM63ERKX7eAAfV0kK8y2KtAjmYCoZnSPYEYjApoPQjVPL8Y15w/agQfMMhDP2K04
         5NsdwmJ+HJQxm3iak+XfTJ81xNF3zPjWlZ//0eS2uSAK3mHdN8OBEppRcTS5xLQMsq4b
         33G/R6k09SKh9mJ8XWC4l1o1S+nLt+szOwbyh1+tsXubBMLtY72zaB96KH9ahne8GVmF
         BobA==
X-Forwarded-Encrypted: i=1; AL+hErGbDTi+nZUAG6otlnMRKXkdA1ZM30wQ1ZzCGD9nxyYjI4tm6lmcbchEfQDCx4VEsyMhae3XrAS1jq3MQiM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCGQwR31IM3/1jPpTO47ckKXI1Wk2Wz21aMChtga8iJ+F6+qeN
	ybxQ141Ej5mjLDFj79ByvcN19YxsBWYlnhT07FYuebN6jPhek6Li8KWunIv9tIDra4RXnvsDJTF
	AvPN2NRWzBMmo2AQq+8KyyXtDOc4SOm9wqD4+0jfQBi8rXLfjjUq5yXGNFSTuzm5W5UA=
X-Gm-Gg: AZFdTZeISQg7UNuLzah2jTOElMsr+UO9VU85gp9uHCA+dpFlr8g8aUtf6a6g9Vne61H
	EuRlcv3aofDeI6tsGPq+hBnqI9DYJlx10vIxtpxKPPXSPEhqtjgQ0B9SnTW+8r3Zx71JvJi2Zvy
	vxACfd7SfQD9jluyL+fFs1QCafAE7XBxWK3AL3DIUX2E9hpzmiIHblIXoOUZHIdMXex90JqogZs
	TFAVxStcKNzFHuH7h+d5uFov0E9sE91PZG22tvId35BI0KgmOdSBxwHUYlyfjtbPbhrvZer25Fe
	OJhvjQJwI9jhlFoy8CRF8/OOvCZ+tjV7wa9UplKZXtBXKqdPfiy1DImZgnCkyDb3UV5cns81ppx
	AyIEsZ80eaySEAKHc0OkRo58xzjF0oeAoGCf0R9r0UcUX+haxfVO4a7Io+5tD1XKviwrsK5PH8n
	maE0BPtxsgbE6q
X-Received: by 2002:a05:6102:3913:b0:7db:d7c:d5d0 with SMTP id ada2fe7eead31-7db8dc56b41mr3217055137.5.1797258593886;
        Mon, 14 Dec 2026 06:29:53 -0800 (PST)
X-Received: by 2002:a05:6102:3913:b0:7db:d7c:d5d0 with SMTP id ada2fe7eead31-7db8dc56b41mr3217042137.5.1797258593454;
        Mon, 14 Dec 2026 06:29:53 -0800 (PST)
Received: from brgl-qcom.local ([2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28af70b3sm261277765e9.5.2026.12.14.06.29.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:29:52 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 15:29:39 +0100
Subject: [PATCH v3 5/7] arm64: dts: qcom: add devicetree for the Seca Ride
 board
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
Message-Id: <20261214-seca-base-dts-v3-5-b0409c8f564a@oss.qualcomm.com>
References: <20261214-seca-base-dts-v3-0-b0409c8f564a@oss.qualcomm.com>
In-Reply-To: <20261214-seca-base-dts-v3-0-b0409c8f564a@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Yadu M G <yadu.mg@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2550;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=/hCkwb8s2/tgeSHDmBL7MEynlzCliVwqFzBMvx/ghcM=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrH/1WQq5aGBBg2EhkSDf/ougD9Hd3CNqe095M/
 HXXmJWCmaaJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCax/9VgAKCRAFnS7L/zaE
 wxAkEAC5xlalIx7tSFu2VbCSdO68d4oupt+L/W0+O+AnaZUGU8MS0fVI0f2C1EV3KVSE2e4vfCf
 pFsox9SztLMe/kRiQxuAn6kyyDwlkuCiLvbAr2axgBf2e9pstc7bJ4PrSU1IU3YjneEefK9lxZ/
 E0VJ2Alpvz8/HtTPeEbPrMZW3rFIFuat2nhS35M4vIJodqpnZ2DjXH3psr5AXaI4U7yFbwaujAv
 NKZ1bI5SKKuQK1v6/p+Q+Aan0Bmk28XSVfa6Bkxv/3307szPTPGo5n/7jRCEIDdaQg3sUKg5xqt
 GbarT4pfESPoSBHaZZW653GJfCODmr8kIou87ZdQ4YhwyDrCcji7lhAZb8N15xzjrV56DaFDHuz
 cgPQX46wBnCOC86z+FGhwgTiRTC1sBVRty2otGCqI/cFJdjKb3InTv2QfkIaPoyAZL9DiKfKI9k
 0UtRbuLpyzg8JYA131hzIV8zsSdu/fJMJzlOzZdACXZlhiew0Je7MRE5e6QHtY+jzvqvR2tNuoD
 l7Qd1AqsUZZ/nJVdrGqBifnITBjqa7hBOT48fYNPLapXyIycz8TGafEZHrsEFumu6hI34QTQ1tZ
 HQaexCF6+2fIhbLNQd/QIsD77bkNolIZcAtIGOcX7YZ9Z6EKjnzROBxs6Ppgmwi1eLYpWbxiikJ
 TWsSyNdDpHAefow==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=ApN7T+9P c=1 sm=1 tr=0 ts=6b1ffd62 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=38vRfsrft_IH3SeDPnYA:9 a=QEXdDO2ut3YA:10 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-GUID: Weg7XWU5BwyrtIxEDWxFdQeBJ6jWASXX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1NyBTYWx0ZWRfX/FHUQgGH/evl
 FpSttbLzshlme+mP/C8JyYUvmSXMRK7UfB3aT8M0WG1fZG4R3BfhfxmGaxZl5G8gUfenDLSrMVi
 IMdiwJYQcA5mCdCwZ1YayMChl+oXekwRjAlsornsD9X6CKgeP2An/+ehgwNT6CxINHIru4rt0mE
 pzd8YzBaTg+4YIxHcNzGv/ixX3IZ83z54duKdTvu6i2KrNfv1lCQ8lcc+3fpeU9dcVzF4YqDbhZ
 kHbQYsEcFFDEs6u4MtsIzJ33JYBxF9xStCJnJT4IrBwlJCk4pCpG2DyquBoSJhM0TPIZd6Ky4e6
 f7uBLZRF5zyIzPYi3/3BTXC1T2AoPtyz8rcUNDI8ZZqqlXXaSZYAzSh1EG9kxCUEkmQLRDJVydL
 TM3nKqw8s3ggLq8XmRV7TQyLxxzcgDsgIZBFIfepWjNxNVMh8lNu6+1pWqOxuzLDGw0v9EOCep9
 63pXlCYblXJhi/pHRQA==
X-Proofpoint-ORIG-GUID: Weg7XWU5BwyrtIxEDWxFdQeBJ6jWASXX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1NyBTYWx0ZWRfX07/SlqIY7BB6
 G+NCrYJseetLMqfZYPYKJvZeUgFbtsOeXLUGdHUae0VUBxSzQ1LijzfoCykdIwjTf411JZ8M+MJ
 AyipJDS3cRnJGP6Z169CBYpyw4cdap4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140057

From: Yadu M G <yadu.mg@oss.qualcomm.com>

Add initial devicetree for the Seca Ride board, built on the Seca GearVM
variant. Configure UART15 as the primary console and enable I2C18, SPI16
and UFS storage.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
Co-developed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/Makefile      |  1 +
 arch/arm64/boot/dts/qcom/seca-ride.dts | 69 ++++++++++++++++++++++++++++++++++
 2 files changed, 70 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 61659615615ea764d10ce2682d58c810a9cda087..994b8464ec64c7c92ae11e2b59fad9b07ecd7f43 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -432,6 +432,7 @@ dtb-$(CONFIG_ARCH_QCOM)	+= sdm850-huawei-matebook-e-2019.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sdm850-lenovo-yoga-c630.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sdm850-samsung-w737.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sdx75-idp.dtb
+dtb-$(CONFIG_ARCH_QCOM)	+= seca-ride.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= shikra-cqm-evk.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= shikra-cqs-evk.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= shikra-iqs-evk.dtb
diff --git a/arch/arm64/boot/dts/qcom/seca-ride.dts b/arch/arm64/boot/dts/qcom/seca-ride.dts
new file mode 100644
index 0000000000000000000000000000000000000000..2a7d85a44d392c6969bd59d99f567c443e70cd3d
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/seca-ride.dts
@@ -0,0 +1,69 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+/dts-v1/;
+
+#include "seca-gearvm.dtsi"
+
+/ {
+	model = "Qualcomm Technologies, Inc. Seca RIDE";
+	compatible = "qcom,sa8787p-ride", "qcom,seca";
+
+	aliases {
+		i2c18 = &i2c18;
+		serial0 = &uart15;
+		spi16 = &spi16;
+	};
+
+	chosen {
+		stdout-path = "serial0:115200n8";
+	};
+
+	clocks {
+		xo-board-clk {
+			compatible = "fixed-clock";
+			clock-frequency = <38400000>;
+			#clock-cells = <0>;
+		};
+
+		sleep_clk: sleep-clk {
+			compatible = "fixed-clock";
+			clock-frequency = <32000>;
+			#clock-cells = <0>;
+		};
+	};
+};
+
+&i2c18 {
+	status = "okay";
+};
+
+&scmi3 {
+	status = "okay";
+};
+
+&scmi9 {
+	status = "okay";
+};
+
+&scmi10 {
+	status = "okay";
+};
+
+&scmi11 {
+	status = "okay";
+};
+
+&spi16 {
+	status = "okay";
+};
+
+&uart15 {
+	status = "okay";
+};
+
+&ufs_mem_hc {
+	status = "okay";
+};

-- 
2.47.3

