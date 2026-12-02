Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796210898;
	b=1gPRHQJnNP3i54p+xgsLfJNY1YI6TdXVByCU2Ec9BpTOwdWwgjpBRpQM4vdXBjqr4Yj1
	 yLuFS9zPgSLSeDTPCLiZk+9C+z+lgg1bJMYIPGJ3oS03rr5MQI38NP6Qf1W7y6H6SyG23
	 Xba6coqyVeem0yvFc8yDBWfHs2OXLPTOBbGuaDB3EmPezDyB90PbXpz+TQVCOJsMOeqE6
	 4fHWwjr5pzIwp8mRj14ihWI82AomM22g7wD/OcefFHWtVnPU17T2ZVlfWSCcYotA9ZsFu
	 cdGOF66p9LOWoex/iiFEyoi2hZQTGXrB0ckCOgoY0EfLVLNvJllx7bnKvwYj70lJDRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796210898;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1bYXCWtpQF3pJb8UUUknsSWS6f2JQTxCW3LJStq2/Jc=;
	b=kkJb0vwpZ1MCEPwjOkivVn3UJq5LSHEZ5lJuqRmLw2Vk+4FDF2e3FNda93Dfo5ZRkV7N
	 aB2fmYb8bMpX56fXp3Bxe28jHmrBuqJeGgzr+/iRg5iHGlUbr9ud4qLtdQ+LI2L4TY81s
	 Jj2/hcj7QuwddHsd1LrnaVHpj9iqU2PvbfWPYRmUeYejGRMh0+iMIhEB/a8IC7ZJ5hGaN
	 pcs845wERKvSEXXqENmKLOFSoO59f+YICwwhwW0SgTIelkXljLxu/KFwQe2AkhuBgDU25
	 hf6eUd/Pc4M7MLrkGajRxM8/XwwcaBa5IROepYFYIK3i8EiguZdKul9vFTFqerSqzow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Tcqp4/rd";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aK7SkYFp;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40DE7606A69E
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 11:28:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40DE7606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tcqp4/rd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aK7SkYFp
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2B523P2143283
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 11:28:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1bYXCWtpQF3pJb8UUUknsSWS6f2JQTxCW3LJStq2/Jc=; b=Tcqp4/rdUohIFmzi
	EjvdxpB8K1O7Q4ClyLkP+t4UOYM8NId62jgv+NWOyow+81rH8zE2rziz/8kGBYtK
	BpJN/EznjunH69nk8czKsJIOT1JLLtDHyseijwzLWh3EmT6yCPs/NQEmljTS+uYv
	C+htGiLCMPFf3H4JifW7AAR5xSdF6rgvTz4XGNZdmNZoW8T+Xstc395EtFbVPIgf
	AL7P7csw1EiGrrHwDelxlulMMlDG/h0u8JoovHVQbrukD/Qm/hbKZ/PdlCPawOJO
	rQ+1rVpDhkGLoYjJ/8XbgCGGzqF1KsplD/PY9LTsH/jno8xH+0aG6V+emLOKunJf
	rkz3/Q==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj56g2au-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 11:28:16 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f5844cb60so2110235885a.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 03:28:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796210896; x=1796815696; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1bYXCWtpQF3pJb8UUUknsSWS6f2JQTxCW3LJStq2/Jc=;
        b=aK7SkYFpcSJztV81hXmCd1dSji3BarEpRC0RMD/c5W6f/8Q/XMLoZ5M4Ko4+fg7Azf
         xkKG09Npx8X+bkQVwZPpbFptRYOz6iUGIQ3tek+rMce206tJbYHCfj2rLIDfYSzy43Dv
         1SH3KDb9NNAnQModZWz6M2YeXsfkJf1hFp6kBVkdZp+O+Dw3q/DQJExjL+oKrSfpsH8c
         iEgW6tJDLkURDqaVouI5nyzgUKaliAYvVCEFwFSfzsPCT9AReGLnvvd5BPYFxy+qdo+8
         yvXKJcJikjdROif7/SiGR2Wwz+tdpls9d+XFluFrMsh3jS9R2QafN/2vA9NZOXxPBEWC
         58bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796210896; x=1796815696;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1bYXCWtpQF3pJb8UUUknsSWS6f2JQTxCW3LJStq2/Jc=;
        b=nqfoN4MQYYvngw88rEmJDAg97YvispPCQHctlAHLUba8qHtTihOfRGLCRifwYgJwmQ
         zP/kGCm8osbbqioCLDdPttooct2KjfIYprKCJC1cpI4AjIeH4OoPuQE8OW1mPjI6o2/P
         hS6MWkLoBFUTASZFOHMAk1MtHl2lnjCQDegntLasWWPbw2yxeyinxEbZ63b7dfyit5Es
         rGAAidWL1F6/OO8fK1R7hRQVE+lsiChfV4xg+KT/bQ3Lya+BIHDTyCkkJAMW2CBj4o+Y
         wrAWVS3yMlYerP6ovLkSGjiwPonf6nqeQz+KiXAkMrLYqLlP9KK56F0Ou5zuW9YZgCIT
         DOWg==
X-Forwarded-Encrypted: i=1; AL+hErGZ6uk7GYlMYM/NXo3ihzsnGvk8dfoTXvyKHkJnoYXGiJi0chMn8HVBYE6NspByTPJfqzRWqdU4l0fIcCg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9FAtRgzF8n6dlGXR8B2kiZHB8UmooZYw/T48F4kzKju2r0xbIk
	rlN+CG2Up2wsqbP2YXtY5/Ei9kmyCsSERG7M+9N5sp2jlwfQ2r16dMkEMBBiEJ00aVq/nBYKbyq
	ZfAhViHmTov0YeeawsfT/roBWC3mOMJ9NfDFzpQ0fpgXOZ7pR1g64rwzg7U7D8J/U3bM=
X-Gm-Gg: AZFdTZf/jxoY49+qlaT+QcFZ4vmb4zJ4ven2uURC6RfBcLUoWM6rLi+/emWHLTL6HKE
	uWnsLnA4ZypmMYcZ5OAyA2W/6ebReGUJL0qZbXac/36hSYepsCSlxli+qAopoMas/GlmczdKpcK
	5BicmT93vRl7qEJU2d+wR3f4NegQuIR22F+t56ceBCBdm5hdSmYnqUxaOv0V75kNaNwFSl3lLXH
	oy3XYD+86UGxqeSidoMyQQhzOvbSAF5Hbn6efrmnA/abDo6JHZGpdOthn2NAQhYRZNLpA9jrEts
	J3tldZ3r2G5lNDO5gnFwzArtTa/ODAxxaGWqSMK6r5OFihJvRRUtGnC/kyHtFMfYKVDzIFk3fFa
	bO5i7TJmmxXkPUgMIOKeLqtOrYUqav13MEq/SdHz6XHxFtoz3HBX9D0tjEVnKAu8mkK69Q/TJab
	278Cbf79Qe9N25Re8cCKf6WKeug+6LD0an49Z23yzHryKpfeW/+Lxd/RH276z/v68=
X-Received: by 2002:a05:620a:268d:b0:945:fd9c:b26f with SMTP id af79cd13be357-949b3403c63mr6877910385a.2.1796210896281;
        Wed, 02 Dec 2026 03:28:16 -0800 (PST)
X-Received: by 2002:a05:620a:268d:b0:945:fd9c:b26f with SMTP id af79cd13be357-949b3403c63mr6877904985a.2.1796210895756;
        Wed, 02 Dec 2026 03:28:15 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8849e598sm1110719355e9.8.2026.12.02.03.28.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 03:28:14 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 12:28:06 +0100
Subject: [PATCH v2 4/6] clk: qcom: add the TCSR Clock Controller for Seca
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
Message-Id: <20261202-seca-clocks-v2-4-31319fd8ccb7@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=7418;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=xyszhJYJa3Co3XS4Rrc5QZzVfTSUSWYoJ92s3khv+s4=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrEADFEDLcxGQu9j6UzzNdJrSy5nprS5+jpBQN+
 3hOiWSULHuJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxAAxQAKCRAFnS7L/zaE
 w/6GD/kBYC1pwlzWdGQ9pBk5PYI5LtsYPKgL8GLus9ZVQ/eOmr5kyBJjdaFj45ylaF5W7JxJN0N
 WygTzjOifp3HLOTcLoRfQKl7AW6teAH5+W5+x8nz5uI0TiG1c6xlK5CauNKzZRcpsvb5iaWVuPz
 bOrEiXk+pUki7NiZrHZf7evcfn0zYdCcqTyydq0xdtrwcwLSHio4np1agUfCVFpMFO7VBjLkL+T
 qy5s8PTmtQDRuG9I5G+5SitbOASdadBGjjgzJBqC95dKfBRAZsV2vpZuX4N49/72ZJounhZv4p5
 QPLM+mUFVV55xBXYHMWpDDyJAKT+o8CdQ38NCWkcoMlXhyDB64jSAJBDNfcnzbrwZhCuabTwBqm
 3pW2szDBBesO1D5P6wpYHOJyFM3/0N1E1nWnYmZOQE6NamwDiy/xyHFVwEqeu0tB5+CY3WhX0a9
 GbgJpB51JiZymYXG1oesOVMVZcG4GWMsh9N1A2wj9ZtaGjp6ZLs6xtKThh9886otzddzKIPJK7I
 CN+QakpQSLABa2xwB6l1EFKqPPJrPWVHYq09niPkJksKSe4WDAUqomHAo13Hhj1RyGi+cM1qCoI
 DFG9d4p/qHi+lDhf0NczV8ef/yJ7U29hK7mEGtNTLTcpQej5BTZ/IPe3XR9hx+m3F3Mhgb4ccEf
 mw5fPjmQCOj37nw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0NSBTYWx0ZWRfXzvw51CzmznQT
 KEIcYrI1HlgZus1QgIGZJK6wxaUsgOlUKbMLcqanQQQnM6fF3XgNWFRu3J91xZ9skYk6KQYv51D
 VMMkkdjreKy5jGbsZgv+4XO51GC8EcpIdRSfBaD0JEkdoUiudgvpHH5f8lX9zMDNQnJ7RCAiN60
 ZbTwbYgQGPUHGVqZiHpdIVuzmHcOC8BS+IUO0sj5vioBPRYV8We/Sx4yKjnWF2J9z7lA5xo/UkD
 99G1V03Cx9+KzYYBPy5HxBPGjglCl7bDE36OY7GVkMlOAq9SGx+TIwAKchlewMgselpg3fRBvC9
 r2BZWUrSr3FS44PLaAOrERwSjmJD+JCxVMoz8BvNhc3SkmqT7LVMW+HVUWFA5kD7R6dTCffyvku
 hpE6Vl6gHp48MsfZ4YnEnHGiQRwm+/bplKaCHhx8LAxuHmYN/M7vJTZ0mUBA2f18fQYKVxZo9cJ
 yagzakgaRnXBtuKZkzg==
X-Authority-Analysis: v=2.4 cv=OtXaWC/t c=1 sm=1 tr=0 ts=6b1000d0 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=VnYT6g0mnRZfrR4KwsEA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: c4cxKPbfte-RwHuavr_snn81O_4MA-fX
X-Proofpoint-ORIG-GUID: c4cxKPbfte-RwHuavr_snn81O_4MA-fX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0NSBTYWx0ZWRfX+7Ia3Ba7tqpV
 Udr4UQnKMmiqkKQYfOfbLc5X52GKZcczGGQUD7S5EHvu9AJX0XmS8YZICed0OEEeHfegW6HZx9U
 rA+8ECj7AKjAzkd8MiMj1QbK1raS2+8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 adultscore=0 bulkscore=0 lowpriorityscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020045

Add the driver for the Top Control and Status Register Clock Controller
on the Qualcomm Seca SoC.

Co-developed-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/clk/qcom/Kconfig       |  10 +++
 drivers/clk/qcom/Makefile      |   1 +
 drivers/clk/qcom/tcsrcc-seca.c | 147 +++++++++++++++++++++++++++++++++++++++++
 3 files changed, 158 insertions(+)

diff --git a/drivers/clk/qcom/Kconfig b/drivers/clk/qcom/Kconfig
index 0680926b0ae0903d46fed642dd60e6187642e56b..13a6deb0db4f0524e0c2077a66a024ec35167ec2 100644
--- a/drivers/clk/qcom/Kconfig
+++ b/drivers/clk/qcom/Kconfig
@@ -339,6 +339,16 @@ config CLK_SECA_GCC
 	  USB, SD/UFS, PCIe etc. The clock controller is a combination of
 	  NE_GCC and NW_GCC.
 
+config CLK_SECA_TCSRCC
+	tristate "Seca TCSR Clock Controller"
+	depends on ARM64 || COMPILE_TEST
+	default m if ARCH_QCOM
+	help
+	  Support for the TCSR clock controller on Seca devices. It gates
+	  the QREF reference clocks of the PCIe, UX SGMII, UFS, DP, USB3 and
+	  eUSB2 PHYs and votes the QREF supplies of each path.
+	  Say Y or M if you want to use any of these PHYs.
+
 config CLK_SHIKRA_GCC
 	tristate "Shikra Global Clock Controller"
 	depends on ARM64 || COMPILE_TEST
diff --git a/drivers/clk/qcom/Makefile b/drivers/clk/qcom/Makefile
index 270c1b97b41f3db7f1d2fa98a262a8c8e189becc..34746aa9e0193993748378163f6fc2dc00ac18f5 100644
--- a/drivers/clk/qcom/Makefile
+++ b/drivers/clk/qcom/Makefile
@@ -57,6 +57,7 @@ obj-$(CONFIG_CLK_NORD_GPUCC) += gpucc-nord.o gpu2cc-nord.o
 obj-$(CONFIG_CLK_NORD_TCSRCC) += tcsrcc-nord.o
 obj-$(CONFIG_CLK_NORD_VIDEOCC) += videocc-glymur.o
 obj-$(CONFIG_CLK_SECA_GCC) += negcc-seca.o nwgcc-seca.o
+obj-$(CONFIG_CLK_SECA_TCSRCC) += tcsrcc-seca.o
 obj-$(CONFIG_CLK_SHIKRA_AUDIOCORECC) += audiocorecc-shikra.o
 obj-$(CONFIG_CLK_SHIKRA_GCC) += gcc-shikra.o
 obj-$(CONFIG_CLK_X1E80100_CAMCC) += camcc-x1e80100.o
diff --git a/drivers/clk/qcom/tcsrcc-seca.c b/drivers/clk/qcom/tcsrcc-seca.c
new file mode 100644
index 0000000000000000000000000000000000000000..f24d9d2aad69df7fc89e43fb35426ebd3493bc1b
--- /dev/null
+++ b/drivers/clk/qcom/tcsrcc-seca.c
@@ -0,0 +1,147 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#include <linux/clk/qcom.h>
+#include <linux/module.h>
+#include <linux/platform_device.h>
+#include <linux/regmap.h>
+
+#include <dt-bindings/clock/qcom,seca-tcsrcc.h>
+
+static const char * const seca_tcsr_qref0_regulators[] = {
+	"vdda-qref0-0p9",
+	"vdda-qref-1p2",
+};
+
+static const char * const seca_tcsr_qref1_regulators[] = {
+	"vdda-qref1-0p9",
+	"vdda-qref-1p2",
+};
+
+static const char * const seca_tcsr_qref2_regulators[] = {
+	"vdda-qref2-0p9",
+	"vdda-qref-1p2",
+};
+
+static const struct regmap_config tcsr_cc_seca_regmap_config = {
+	.reg_bits = 32,
+	.reg_stride = 4,
+	.val_bits = 32,
+	.max_register = 0xf008,
+	.fast_io = true,
+};
+
+static const struct qcom_clk_ref_desc * const tcsr_cc_seca_clk_descs[] = {
+	[TCSR_DP_RX_0_CLKREF_EN] = &(const struct qcom_clk_ref_desc) {
+		.name = "tcsr_dp_rx_0_clkref_en",
+		.offset = 0x5008,
+		.regulator_names = seca_tcsr_qref2_regulators,
+		.num_regulators = ARRAY_SIZE(seca_tcsr_qref2_regulators),
+	},
+	[TCSR_DP_TX_0_CLKREF_EN] = &(const struct qcom_clk_ref_desc) {
+		.name = "tcsr_dp_tx_0_clkref_en",
+		.offset = 0x6008,
+		.regulator_names = seca_tcsr_qref2_regulators,
+		.num_regulators = ARRAY_SIZE(seca_tcsr_qref2_regulators),
+	},
+	[TCSR_DP_TX_1_CLKREF_EN] = &(const struct qcom_clk_ref_desc) {
+		.name = "tcsr_dp_tx_1_clkref_en",
+		.offset = 0x7008,
+		.regulator_names = seca_tcsr_qref2_regulators,
+		.num_regulators = ARRAY_SIZE(seca_tcsr_qref2_regulators),
+	},
+	[TCSR_DP_TX_2_CLKREF_EN] = &(const struct qcom_clk_ref_desc) {
+		.name = "tcsr_dp_tx_2_clkref_en",
+		.offset = 0x8008,
+		.regulator_names = seca_tcsr_qref2_regulators,
+		.num_regulators = ARRAY_SIZE(seca_tcsr_qref2_regulators),
+	},
+	[TCSR_PCIE_CLKREF_EN] = &(const struct qcom_clk_ref_desc) {
+		.name = "tcsr_pcie_clkref_en",
+		.offset = 0x8,
+		.regulator_names = seca_tcsr_qref0_regulators,
+		.num_regulators = ARRAY_SIZE(seca_tcsr_qref0_regulators),
+	},
+	[TCSR_UFS_0_CLKREF_EN] = &(const struct qcom_clk_ref_desc) {
+		.name = "tcsr_ufs_0_clkref_en",
+		.offset = 0x3008,
+		.regulator_names = seca_tcsr_qref2_regulators,
+		.num_regulators = ARRAY_SIZE(seca_tcsr_qref2_regulators),
+	},
+	[TCSR_UFS_1_CLKREF_EN] = &(const struct qcom_clk_ref_desc) {
+		.name = "tcsr_ufs_1_clkref_en",
+		.offset = 0x4008,
+		.regulator_names = seca_tcsr_qref2_regulators,
+		.num_regulators = ARRAY_SIZE(seca_tcsr_qref2_regulators),
+	},
+	[TCSR_USB2_0_CLKREF_EN] = &(const struct qcom_clk_ref_desc) {
+		.name = "tcsr_usb2_0_clkref_en",
+		.offset = 0xb008,
+		.regulator_names = seca_tcsr_qref1_regulators,
+		.num_regulators = ARRAY_SIZE(seca_tcsr_qref1_regulators),
+	},
+	[TCSR_USB2_1_CLKREF_EN] = &(const struct qcom_clk_ref_desc) {
+		.name = "tcsr_usb2_1_clkref_en",
+		.offset = 0xc008,
+		.regulator_names = seca_tcsr_qref1_regulators,
+		.num_regulators = ARRAY_SIZE(seca_tcsr_qref1_regulators),
+	},
+	[TCSR_USB2_2_CLKREF_EN] = &(const struct qcom_clk_ref_desc) {
+		.name = "tcsr_usb2_2_clkref_en",
+		.offset = 0xd008,
+		.regulator_names = seca_tcsr_qref1_regulators,
+		.num_regulators = ARRAY_SIZE(seca_tcsr_qref1_regulators),
+	},
+	[TCSR_USB3_0_CLKREF_EN] = &(const struct qcom_clk_ref_desc) {
+		.name = "tcsr_usb3_0_clkref_en",
+		.offset = 0x9008,
+		.regulator_names = seca_tcsr_qref1_regulators,
+		.num_regulators = ARRAY_SIZE(seca_tcsr_qref1_regulators),
+	},
+	[TCSR_USB3_1_CLKREF_EN] = &(const struct qcom_clk_ref_desc) {
+		.name = "tcsr_usb3_1_clkref_en",
+		.offset = 0xa008,
+		.regulator_names = seca_tcsr_qref1_regulators,
+		.num_regulators = ARRAY_SIZE(seca_tcsr_qref1_regulators),
+	},
+	[TCSR_UX_SGMII_0_CLKREF_EN] = &(const struct qcom_clk_ref_desc) {
+		.name = "tcsr_ux_sgmii_0_clkref_en",
+		.offset = 0x1008,
+		.regulator_names = seca_tcsr_qref0_regulators,
+		.num_regulators = ARRAY_SIZE(seca_tcsr_qref0_regulators),
+	},
+	[TCSR_UX_SGMII_1_CLKREF_EN] = &(const struct qcom_clk_ref_desc) {
+		.name = "tcsr_ux_sgmii_1_clkref_en",
+		.offset = 0x2008,
+		.regulator_names = seca_tcsr_qref0_regulators,
+		.num_regulators = ARRAY_SIZE(seca_tcsr_qref0_regulators),
+	},
+};
+
+static const struct of_device_id tcsr_cc_seca_match_table[] = {
+	{ .compatible = "qcom,seca-tcsr" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, tcsr_cc_seca_match_table);
+
+static int tcsr_cc_seca_probe(struct platform_device *pdev)
+{
+	return qcom_clk_ref_probe(pdev, &tcsr_cc_seca_regmap_config,
+				  tcsr_cc_seca_clk_descs,
+				  ARRAY_SIZE(tcsr_cc_seca_clk_descs));
+}
+
+static struct platform_driver tcsr_cc_seca_driver = {
+	.probe = tcsr_cc_seca_probe,
+	.driver = {
+		.name = "tcsrcc-seca",
+		.of_match_table = tcsr_cc_seca_match_table,
+	},
+};
+
+subsys_platform_driver(tcsr_cc_seca_driver);
+
+MODULE_DESCRIPTION("QTI TCSRCC Seca Driver");
+MODULE_LICENSE("GPL");

-- 
2.47.3

