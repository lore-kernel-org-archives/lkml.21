Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798649600;
	b=YLa+H7so3oaZ13L474NiP1rTYeM2h5/nQFF19Hs5HW0Kfp+SzqvYHnDufnQcbvZWnmQt
	 SZfpwLBS7H9KxSjHNXpkt8pIp+rLj07nLdtynND/ydmoBklfmp0tFI43Jw/wurlGAUd3n
	 0WwsfDksdSkzhiCHtZZDCBlIMT+k24f0MxUCBLGpLjowO3PceShb0LFMUM2zg9rUTff1e
	 wFrEwGQF7lk6gn22RLtwFMyB3VNdPuuHKwOmDbWGzELlRc2zqhBAN7g9TVGgPSjdSyX+9
	 bcCLiHoJE8MjGrv118goiMo0NadE/VkdJrtGb4wVwIPB79vYn4I3CII9lr14o054eyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798649600;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ACG7v7EddVMNyo4H6W87ql48C+AS+G2PVbrIrKZacHU=;
	b=P8whE7c5BVYoTwZiyZ92uevDlWp8KNxUNS8YSZg5LvHPmGkd3QZCo9WDQXMWbU5XxgSG
	 xL5td8CzUPVfj983cjAeCNjO8cCR71zg4ypfjDU61yYV7RcgkN2vsB569huiXofrV5A6O
	 Fg7TTOc1Jr+u4P+cB/Ck3T/fhoHUAPz0+S2qfN/Lz8y9VS+nyQC6X3i7jZy56YjY1gyNP
	 kqHk9W7yqsUH+Uo06WwlDahFL/u6USRZyow/a5UfhkMZRVKf9fzNhYrjN7Z/FgstdZkxt
	 8MHX/sQDXeAAjSIyDDJ9lSnJz2N7CxtznKa2k4amSE8/MeQOKiCKtdTvqY9a9WAvYTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EaMywJtV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dLWKOGI8;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F453606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:53:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F453606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EaMywJtV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dLWKOGI8
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUGqNhb2333081
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:53:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=ACG7v7EddVM
	Nyo4H6W87ql48C+AS+G2PVbrIrKZacHU=; b=EaMywJtVHPYkfnApat/H9I1+VGZ
	1kIMv9OoU5oiNilyjOJB8xdaCXzAuWQI70BKeB57v5lalvxGzCUEsSURJLx9EDdU
	nbQD3/4NtNjwEG4j+BExSz+EKu2Rrx+jPq/u2txmpU/L9w6vMcYuOV10E+JO1a9e
	/hKtm1cQZ9lK53lDT4wCKr4Zp1oAlybYiIgY3dUhXpVAvaxmA6Nh1PRqIQq4zuHx
	2Xzzc5/qwOn1aDCZjenU5YofeLTW9uBLbYm39Ln+1QhYRRukt6d+jeRkHrV5IFuS
	clStB+6FMnuAoNw0h3dR/tb0KeiuG0uqFBgQ6YFXhuNhUl8MwMYr7snf96w==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvuaysyy2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:53:19 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cdd9fa2a558so7132499a12.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:53:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798649599; x=1799254399; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ACG7v7EddVMNyo4H6W87ql48C+AS+G2PVbrIrKZacHU=;
        b=dLWKOGI8dsffbRTF0a8JhpqZ044I2RFUf64JrhNcYsnO3VVovg3EcWQcxzAtYkmRdJ
         L2RmWQ5VDTbiIMYfFpaZZVM2JDcAkm2FPNAS6y8R1R5GUqFvM5S2sYt1ikDGzDpXdv/9
         XxK0c+gWzIxJtitlvBNJXUATFg6U7BmOYB2uNpLbc1RggB0v08kznIlkUR6oufANzKdP
         wF6etxrng4uOEJryn0m+eQv/5wLrZVBrzSfybk+uqXzCuF3Fuf5ZI8/3uIBPuaIbe5qF
         d/VM2lQPiyETWMMLZZqMKeNSdP0mp8+6IMTmEupYToHsNYZnecfV7OVA0k5j1mzk0Jwl
         JBGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798649599; x=1799254399;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ACG7v7EddVMNyo4H6W87ql48C+AS+G2PVbrIrKZacHU=;
        b=C2X7TPcRv6e+zLYqUHeFy3OhOTRUjfhzQMgUn+kmiF1nZ6SsnM6v2szgo6xMAmaOdU
         z6eu/+6Nnh125geJIe0E1Lz/AL/0hvX+A9S1RVpzKssrY3HUwKAecjtJgq49dqyfBfLI
         zKZaV1ZLFK9cZWtA7pqJ1XPPsKGM255F8kMBqcdXi0/uCc1EGFoCNDyTzVAKNfxGs+TL
         nvv+n4X3ewU3VrdCAYqBBgyDx4zSOrZI2IF7Unq7a43mZopSJ0G53qK0k+UABOSj+iIZ
         mDqlY4CI/gNn4YDx2GvttXKkEWUbCXUwYAHnkdw96ICVx4G3hqSF5egCLqn810XQWBXC
         /e7A==
X-Forwarded-Encrypted: i=1; AL+hErGbmgJPmIYlPsuGrZsRtphdeLm8v+xayjIseTMd8M8XaR6EV4WuY/OIzfAa+MtdrbG5VqkXDisfhjinajs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGErzCEjCy+e0tAabO1STTFyyZh7IAxlCZHO8xKqeVxwcgfS+ou
	yZVQNWccgau9MGZ0kOUDbkRJBiqdEsxAV/UFHiIa9tgESbT1ollyjZS4LaP/nD1ozC+8gyLQple
	qaCnTbDt7VU4vLqqnG0QZVzfOdw/q/or+yPP2+rT+VGEy2Qn+d77TmST6hEGJgHyEJTWgLR0MSR
	hfqA==
X-Gm-Gg: AZFdTZfm+n5RhHul3Y48O3gK1R8WrneC0LxXiOnWJhGFXiBIGqOLo7UdJgcls+tHYi3
	/8TjngmMtBnGerchGnmjJtia7ZDyKu4I+7ep0mrNrXpg7pdMoECUvpOvuVHMY+SHjcHX9qAf4d4
	4ve8+7A4yiJm4yP7WFglRn5DuelbS3Hr4Q6gZr0llzXienUzL9lOtY8tQh+6DT6+1xqj6Rn6mk5
	QKvr67w8hm7FsRWoBhgb2eomSeAc0IlVzmbPbo9EfIUG6Eu2+UC97I23zZeCYEGHVmZuTeQzUAA
	W8QUMpKSjkuNBmdXetnkBZjZzeXnbZPAokMgp+KVAqtNTHRKe4kbypCXZ0Ss4/A8vqksZaN5D8Z
	ELlXHfSYg0PCFFqZsw7BeHVX99X/Ufe2ChM96rS3NFay7colrMB6eAoChnbdGJVZKo7XEUVDhXj
	cyZfvwzA25VwzX/9rvICnLehLu6LoE1pnica2HAoyEaj9V50njF0YHWEPjyVSAwQOXrbeLymMeJ
	4s=
X-Received: by 2002:a05:6a00:4f8c:b0:8f2:453b:5b4c with SMTP id d2e1a72fcca58-8f274ba7503mr21419658b3a.7.1798649598796;
        Wed, 30 Dec 2026 08:53:18 -0800 (PST)
X-Received: by 2002:a05:6a00:4f8c:b0:8f2:453b:5b4c with SMTP id d2e1a72fcca58-8f274ba7503mr21419641b3a.7.1798649598280;
        Wed, 30 Dec 2026 08:53:18 -0800 (PST)
Received: from hu-rsargar-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623aa64sm24854615b3a.10.2026.12.30.08.53.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:53:18 -0800 (PST)
From: Ram Sargar <ram.sargar@oss.qualcomm.com>
To: devicetree@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        linux-arm-msm@vger.kernel.org
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>,
        Komal Bajaj <komal.bajaj@oss.qualcomm.com>, mfd@lists.linux.dev,
        linux-kernel@vger.kernel.org
Subject: [PATCH 6/8] arm64: dts: qcom: monaco: Add ipcc1-ipcc4 mailbox instances
Date: Wed, 30 Dec 2026 22:22:37 +0530
Message-Id: <20261230165239.3626774-7-ram.sargar@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261230165239.3626774-1-ram.sargar@oss.qualcomm.com>
References: <20261230165239.3626774-1-ram.sargar@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfX5JIscRTPLYPe
 uLuIBEKIMVKmFXsXD8/IzTHnEFYp55c12MuVxGdXnEiMF1EWHOYKfHAk8u4mA5lpyPPVn7oZSMF
 kVCSUmqcQG5u7hvXopXpj/faSwr2TWc=
X-Authority-Analysis: v=2.4 cv=cMx1IVeN c=1 sm=1 tr=0 ts=6b3536ff cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=ZrHD1dmZhezOraXbfL8A:9 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-GUID: 4KkCyiluOBgFNO_4WIG5WNjDnkuW5r7S
X-Proofpoint-ORIG-GUID: 4KkCyiluOBgFNO_4WIG5WNjDnkuW5r7S
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfX7xNG15rBJXGw
 oubBatR4vvpmr5HcB/BkKlHXViFymuq7XCqETskbx2JOCt70diu2CzdK6S6CVhf7zYjBRcY+C69
 iJzFjqRTW0yp7Hv9av4TyUzSX/FBE3c+fCdOPkpjnlc11j4w6itMNXntYMq7snUx3oZKR3UdbU4
 Ff4Sz3noItnElbvDLBO0KwiGxmU3gb5ZM7wNkFhDofyX1kF7WCAVCqoExwdWBplCQdBJ7lmkF/N
 J9a6JsYp2nvDyIk4ES8Lw2GwAGbpSBMLV8992BH4tknPATRjoleq0/bPE609alGiniKzahumiAb
 /g+R0BErIgWA7Xy1zSUmH/ACBoXwLrm3hyIj+TSzfGo2lC+iRW9Og1idmvBNpim2dflqDERNYJR
 jPqFfTiisRIeSdESSBRUbyvl6h3ki2EQ/wdkc1bsXaZRl+iDBwDeL7V+5GSMW9f52GEKYqbX4cB
 IBdaOAlAiPMIIlDJAxw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 clxscore=1015 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300065

The monaco SoC provides subsystem-specific IPCC hardware
instances for inter-processor communication.

Describe the IPCC instances (ipcc1-ipcc4) associated
with the RTSS IPCC interface.

Signed-off-by: Ram Sargar <ram.sargar@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/monaco.dtsi | 36 ++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/monaco.dtsi b/arch/arm64/boot/dts/qcom/monaco.dtsi
index a4943cbcc96c..074915ed2dc6 100644
--- a/arch/arm64/boot/dts/qcom/monaco.dtsi
+++ b/arch/arm64/boot/dts/qcom/monaco.dtsi
@@ -975,6 +975,42 @@ ipcc: mailbox@408000 {
 			#mbox-cells = <2>;
 		};
 
+		ipcc1: mailbox@488000 {
+			compatible = "qcom,qcs8300-ipcc", "qcom,ipcc";
+			reg = <0x0 0x00488000 0x0 0x1000>;
+			interrupts = <GIC_SPI 231 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-controller;
+			#interrupt-cells = <3>;
+			#mbox-cells = <2>;
+		};
+
+		ipcc2: mailbox@4a1000 {
+			compatible = "qcom,qcs8300-ipcc", "qcom,ipcc";
+			reg = <0x0 0x004a1000 0x0 0x1000>;
+			interrupts = <GIC_SPI 553 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-controller;
+			#interrupt-cells = <3>;
+			#mbox-cells = <2>;
+		};
+
+		ipcc3: mailbox@4a2000 {
+			compatible = "qcom,qcs8300-ipcc", "qcom,ipcc";
+			reg = <0x0 0x004a2000 0x0 0x1000>;
+			interrupts = <GIC_SPI 554 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-controller;
+			#interrupt-cells = <3>;
+			#mbox-cells = <2>;
+		};
+
+		ipcc4: mailbox@4a3000 {
+			compatible = "qcom,qcs8300-ipcc", "qcom,ipcc";
+			reg = <0x0 0x004a3000 0x0 0x1000>;
+			interrupts = <GIC_SPI 555 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-controller;
+			#interrupt-cells = <3>;
+			#mbox-cells = <2>;
+		};
+
 		qfprom: efuse@784000 {
 			compatible = "qcom,qcs8300-qfprom", "qcom,qfprom";
 			reg = <0x0 0x00784000 0x0 0x2410>;
-- 
2.34.1

