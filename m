Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258600;
	b=X5DmO8KpsiL3UBRsQ26ug1BOxT/k+Knp8aXjeoyWcvJDrPPQk4BGCe/l7WODKgn3noNk
	 6h4AGYJMNhv2/JpQhXnA8PMxlnni4Y9yN0Mfhm/8xKinjZReGe2ggcfUgGF+fTli3tdEv
	 OIk3LCm8MJPWlJ/hhXc742LG0m95zbnNZlf7pWNRJTrhOYe3odndM6FLEaev/d/vAkcHW
	 eyPIHVSq/XjbkzH8V7jbQJedAou3ZdXp6QV8PeeVZUlbes72pICke1uhmmIQ24pWBIbzW
	 2r7iq7hFdGmZHQENwKeH/MDlWVlzEar3ywlxZik000LSfpXGR9eZs3u8dF6QxrcxOEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258600;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=fvKXQomllYBZuXG24TRBDTIJm+oKTMFuybjn2u8UFgU=;
	b=KA5Aoimx+mqcBAdYFmo8rm2N0iJi35sBvCXf9MrJDso8JIZZjwy41s2vvgG8n9QODaks
	 jB93U1RpDTMLetApSFNv2jR6/70SNFJXvsm0isjFU7Am7gd8thftDQWN5wZbopbqeWUpD
	 r3tX1ahJ1nXrObwq2SrCstVdPyzQN+Zc74gkB6RAFlJotglKnmor4+YDszDrAK7Al39PC
	 n5CWGxaReqEB96hGIByiSXTMGKPeJ6wU0c7kCXmu/RdFuH1MAoJ+zcmHIqnT7L5dX5/PN
	 dVltsDGWhCS7blFPek8GgcTV3mM3Zp2kdDzqUPz3/43r7zWSvyaZoSTq6LpaAMAp7PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="VAj/DsoI";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SIdGeiMi;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B237B606A699
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:29:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B237B606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VAj/DsoI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SIdGeiMi
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjqnw2324219
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:29:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fvKXQomllYBZuXG24TRBDTIJm+oKTMFuybjn2u8UFgU=; b=VAj/DsoIjAhLFo2s
	u/2pNdq/O8IB7++qqnzUxjmbHVdkGUwW9CQJtZ90XJ0PO3RyMi0uOZczLzu2g5YD
	AosCClqS0g3P/0ZN+atR8kFYihlZEPxHFKHCfJQ5Ky2CfrNEIF5eaDQ8WOt9LH9v
	v5pPpSbFrDVWvXoIDwtFbi3DPQ4ap5Wh3hhSphrTFSeDkFZfQj/xta4I1EAj5QHB
	rAyNPuBdcZmqrEfr0hZVhWv3o3FZ1CUNc/pFkkVBwJ1VINB5pYaAbdZmttVqdxDp
	wwokvEnYUK5axuUe7Rld7nm4dWHfxrW+M9SPz3/+Gxm7Jix8nyKXPqO8x8WXSGS2
	UUmePA==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw1cq1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:29:58 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-99e0b2d9ba4so3144987241.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:29:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797258598; x=1797863398; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fvKXQomllYBZuXG24TRBDTIJm+oKTMFuybjn2u8UFgU=;
        b=SIdGeiMiboXipb6InMty1RsIdLPyp5x0GCr0ksQhhnjGH3at+yloomPumc1Ae2AplG
         P4JpuaueS5SPmQ/wucBgNnhjr7tJGb1ANrlh07c6VoENv85ytESRaa91rHq2TYwaKesL
         FXlRqnCBd0pqaX2JqqAiuEUqPRyq+NyV/uSFZtXDHTzyT/GseMfkImZPU2mSxMPto33B
         xRTBonr9kFZ1stiYSF2WvV/YruCw2Qqf7h4KSw8+HjvHfVgJ0kpSOlhT9j2WtUR4p+GH
         sa2lNRuXvra8ow4KEwb7laJpunVf0rG2w/+P3DEufnGIndE+RVv+xE3jud8WOS8x6hUG
         RHTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797258598; x=1797863398;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fvKXQomllYBZuXG24TRBDTIJm+oKTMFuybjn2u8UFgU=;
        b=m9wgmNO0T6vRIR8GzmlA36d6PcDAHjM1H/ZvQwUEODsEuPtzkcbJfFY3H5daQ9JfiY
         6wi5TZBkO3fK10gY6UxvNsoKLrssz7/Ns28mBR8oupPLjcRosQPYu8Cou2t7Vi2VEoNC
         1ivtymxiBWRQsVuUiaQUe5EexJ38/jqrjcOBoBqfH09OB1SY39mUGlBRjXZYNFk+nwRR
         sm16q6mSO/cePgJjN9tiP+GUh1kKnlsrF8Ldr2+QYMho9CNsiyN9jtmtKq9Lz0ZJ4AmT
         omistM4PVgDGKhaS6zFoboZfhBgS5uI5GENJJhHxgq6NiL7cRzfnEu8HOxtoqG8GfblZ
         Elng==
X-Forwarded-Encrypted: i=1; AL+hErHTxiIvGwQk0aQ8rA2SePkbRWcqZfpfRCj+kbP3ZlgveqkssKnrppmIzn6sUrQC9PPIByPaxF9LbLdI1kY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEP7oYvtw8gzRi/X3uAkjDsErTlSuO5Ewdv2KBfDQaH/sdoKLu
	sP4e6NljYn/6Z0JxPPWV15/fDsqVWYSt+XSYxQ29o4F10aVEdj33k/Rx3wckjljwCNiUpwVNMvK
	0RWf4HkA7YvYa56t3eU/rImq0s51H9DlNLmKAh9RP+UzAreohtXWp9SINmdWM6kcFrVE=
X-Gm-Gg: AZFdTZcHCvcmZmkijOM954tIoEMtaKJOoNyMyTLIFFaY+sHAd5fzx6bSVicuMIIG+aE
	O5fyAKFZLIWTsesYMKk3dbFJSUU8LvXyJkbOmakMuXeXVD+8tDv+eFjJKuVauwu+QY0QrZe5jgD
	Qep9iSwjdq8ueb8qLM6fISu5NZLhkq4rh6TdVA6UEePJeF8S3XfeQNTMvw3iiQWb2nma7bo1967
	PqGmu2QPHoZD/e+Fc9hqkNMee3D9VfscxaxtMTftzYaIsFUqdTISJke27wpTbbz7gZ67l8Ha1mz
	p7CtTt1nbB0pirIVa4BULEj1MYgLKKYs3Ww7Uw35sr0jx6i+tKWUDFNJFXITXiyMA/orljVD9qM
	/ikfhzJpEcs/0CxVHzVaXRjfCnvJb7Jpl13tMs8kUaX7+AV0OtEh655qbS0cTWCujXMKBUHQoMW
	6HqEGajZW1kuCF
X-Received: by 2002:a05:6102:53f3:b0:7db:2e75:9d98 with SMTP id ada2fe7eead31-7db8e196b59mr2890566137.29.1797258597623;
        Mon, 14 Dec 2026 06:29:57 -0800 (PST)
X-Received: by 2002:a05:6102:53f3:b0:7db:2e75:9d98 with SMTP id ada2fe7eead31-7db8e196b59mr2890554137.29.1797258597237;
        Mon, 14 Dec 2026 06:29:57 -0800 (PST)
Received: from brgl-qcom.local ([2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28af70b3sm261277765e9.5.2026.12.14.06.29.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:29:56 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 15:29:41 +0100
Subject: [PATCH v3 7/7] arm64: dts: qcom: add devicetree for the Seca Ride
 Embedded board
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
Message-Id: <20261214-seca-base-dts-v3-7-b0409c8f564a@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5358;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=Xh2hcEJfgkZ2T/b8kUQJ2iPkjfk5qJIeW0NZNZlln5k=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrH/1W2ep5djcFs8tJxVGqB82YecOw55WFex0DD
 UmUQpEJmqKJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCax/9VgAKCRAFnS7L/zaE
 w5x6D/90HOXr4WYezQJT4sQN8dkjmugDj0WLdDgJ8aoRgrWhSf9IfcJpYf15m+czNxb4VUhTK0w
 lQXdjVvgCX0QdJNhXYdQG1utRxLsFe+szxJdTPkKsIAY21TcThxm+VRkWR3KkubphvPzVXCT37p
 wBe6C6MTgWZMZLrY2zEwNTcY+SZStynURRqe7kw1HhAcFu/vrOyCOkOc4ehzaI7cxykZiGW74d1
 LQdKm1vJ91mUljz7j2YZcbMpeuAgVBNmaeMOMSDAUc5Jar1Sd1J6bl69AKBMhUPbANbU2E3m7hU
 cdri0IOgHo4rMH85XPH7I9vsTrbFlDk5ygLMoi4/9P6KLvb+xxpGw/2L76ahJjbBpYEPxhoqwzX
 iOz8RCVBMLhZK/oBr5Aq4ClF3rZFAelXbg6qk71dTJFJCPFdO9GwN3VXty33KOH9uKq9dTlxRjc
 B92drfJVN/adZU91yudUYCmeaXhzosn6E1E2hWuUq4vle6fCRKyr6m6nVw8yMjXt7EQLJm/7BYv
 e20zFRMV3c2mhL2ADc/zwSUbxCrys/v57bWXQ35I0kylYMOTqyGcALuV0crIY4JP3UUN9vFYHir
 7pzNUtXhA8IvXEEbOTkOSwiq+y0iMEUPJiF37vsss1PTEJd/Btc6kAK7Sbjjt9dnW1G/oM2rwzx
 NDJFfac+25hXgjw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-GUID: 4Z1xB9AX_h1STN04F__iiTUaExmWYqwp
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b1ffd66 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=pEJ3OFsa-j-fOqePj1EA:9 a=QEXdDO2ut3YA:10 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-ORIG-GUID: 4Z1xB9AX_h1STN04F__iiTUaExmWYqwp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1NyBTYWx0ZWRfX48iCjiRMFwVI
 KN9VqUwj+F3GXx2vhOJcUfhZDQhLi7DClEpBniyne9IHBctbo75PcWpKEtv7UEGWi6+j128QP5b
 8TTd7LAkwj0z1orzIk7eaYaU4OdCv1/N9HDUy5jefH5GDY9YBEG6x9HSRfwYyuxwieU+3wcIFL1
 l1a0k+NYseAHB+ISaf1cBEei0rkDz4/0HfQ/Bh96gQjccqeDlSfwdm1LBaT7Qul1tOUJXKKk/Rz
 WAbLM01eNhY+M9f6JhDPpDe5IW8W53Y2cYIGPPOgL2OibA8HgpzONUq44iSy0IgcQm/u3qFiyTO
 rgrZWIbHC0owvJi2Btaf4S4M0KfO1j2wG5ntVWvRjnkgqbsPVgLVkSw4e2YqOp4fhdlDRG7h8BH
 6AwjwtdcvBl+wQ3hJdgyFXJBAvfeug6ayI9WU79jWG2BBjxR/1fa/QEwkLv9J1GWxWjy0GU4/67
 1XZdJyIEBK9wy3WHC1w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1NyBTYWx0ZWRfX2s5JBlTUljgV
 39OcWaYSfyE2tbGPBLtkoF7TljZ6quDolKtRA9bIe/d2sZepczat+4kfmxdOoo042h9EiUH8KSP
 yXKSB5kvwEM/OdRjLdIoj5seN+hmPwc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140057

Add the initial device tree for the Seca Ride Embedded board, the
non-SCMI variant of the Seca Automotive Ride board.

Enable the debug UART, UFS storage and describe the board regulators
supplied by the on-board PMICs.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/Makefile               |   1 +
 arch/arm64/boot/dts/qcom/seca-ride-embedded.dts | 163 ++++++++++++++++++++++++
 2 files changed, 164 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 994b8464ec64c7c92ae11e2b59fad9b07ecd7f43..a6ead942dcd5e5505bbe72832669d0b1581a24f8 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -433,6 +433,7 @@ dtb-$(CONFIG_ARCH_QCOM)	+= sdm850-lenovo-yoga-c630.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sdm850-samsung-w737.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sdx75-idp.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= seca-ride.dtb
+dtb-$(CONFIG_ARCH_QCOM)	+= seca-ride-embedded.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= shikra-cqm-evk.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= shikra-cqs-evk.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= shikra-iqs-evk.dtb
diff --git a/arch/arm64/boot/dts/qcom/seca-ride-embedded.dts b/arch/arm64/boot/dts/qcom/seca-ride-embedded.dts
new file mode 100644
index 0000000000000000000000000000000000000000..7faeeb2eecb736bd3733c77ce84fcf83f4f28b36
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/seca-ride-embedded.dts
@@ -0,0 +1,163 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+/dts-v1/;
+
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/regulator/qcom,rpmh-regulator.h>
+
+#include "seca-embedded.dtsi"
+
+/ {
+	model = "Qualcomm Technologies, Inc. Seca RIDE";
+	compatible = "qcom,sa8787p-ride-embedded", "qcom,seca";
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
+		xo_board: xo-board-clk {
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
+
+		bi_tcxo_div2: bi-tcxo-div2-clk {
+			compatible = "fixed-factor-clock";
+			#clock-cells = <0>;
+			clocks = <&rpmhcc RPMH_CXO_CLK>;
+			clock-mult = <1>;
+			clock-div = <2>;
+		};
+
+		bi_tcxo_ao_div2: bi-tcxo-ao-div2-clk {
+			compatible = "fixed-factor-clock";
+			#clock-cells = <0>;
+			clocks = <&rpmhcc RPMH_CXO_CLK_A>;
+			clock-mult = <1>;
+			clock-div = <2>;
+		};
+	};
+
+	vreg_px11_1p25: regulator-px11-1p25 {
+		compatible = "regulator-fixed";
+		regulator-name = "vreg_px11_1p25";
+		regulator-min-microvolt = <1250000>;
+		regulator-max-microvolt = <1250000>;
+		regulator-always-on;
+	};
+};
+
+&apps_rsc {
+	regulators-0 {
+		compatible = "qcom,pmau0102-rpmh-regulators";
+		qcom,pmic-id = "H_E0";
+
+		vreg_l1h_0p9: ldo1 {
+			regulator-name = "vreg_l1h_0p9";
+			regulator-min-microvolt = <904000>;
+			regulator-max-microvolt = <904000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+			regulator-allow-set-load;
+			regulator-allowed-modes = <RPMH_REGULATOR_MODE_LPM
+						   RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l2h_1p2: ldo2 {
+			regulator-name = "vreg_l2h_1p2";
+			regulator-min-microvolt = <1200000>;
+			regulator-max-microvolt = <1200000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+	};
+
+	regulators-1 {
+		compatible = "qcom,pmau0102-rpmh-regulators";
+		qcom,pmic-id = "I_E0";
+
+		vreg_l1i_0p9: ldo1 {
+			regulator-name = "vreg_l1i_0p9";
+			regulator-min-microvolt = <912000>;
+			regulator-max-microvolt = <912000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l2i_1p2: ldo2 {
+			regulator-name = "vreg_l2i_1p2";
+			regulator-min-microvolt = <1200000>;
+			regulator-max-microvolt = <1200000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+			regulator-allow-set-load;
+			regulator-allowed-modes = <RPMH_REGULATOR_MODE_LPM
+						   RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l3i_2p5: ldo3 {
+			regulator-name = "vreg_l3i_2p5";
+			regulator-min-microvolt = <2504000>;
+			regulator-max-microvolt = <2504000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+			regulator-allow-set-load;
+			regulator-allowed-modes = <RPMH_REGULATOR_MODE_LPM
+						   RPMH_REGULATOR_MODE_HPM>;
+		};
+	};
+};
+
+&i2c18 {
+	status = "okay";
+};
+
+&qupv3_2 {
+	firmware-name = "qcom/seca/qupv3fw.elf";
+
+	status = "okay";
+};
+
+&spi16 {
+	status = "okay";
+};
+
+&tcsrcc {
+	vdda-qref-1p2-supply = <&vreg_px11_1p25>;
+	vdda-qref0-0p9-supply = <&vreg_l1h_0p9>;
+	vdda-qref1-0p9-supply = <&vreg_l1h_0p9>;
+	vdda-qref2-0p9-supply = <&vreg_l1h_0p9>;
+};
+
+&uart15 {
+	status = "okay";
+};
+
+&ufs_mem_hc {
+	reset-gpios = <&tlmm 181 GPIO_ACTIVE_LOW>;
+
+	vcc-supply = <&vreg_l3i_2p5>;
+	vcc-max-microamp = <1300000>;
+	vccq-supply = <&vreg_l2i_1p2>;
+	vccq-max-microamp = <1200000>;
+
+	status = "okay";
+};
+
+&ufs_mem_phy {
+	vdda-phy-supply = <&vreg_l1i_0p9>;
+	vdda-pll-supply = <&vreg_l2h_1p2>;
+
+	status = "okay";
+};

-- 
2.47.3

