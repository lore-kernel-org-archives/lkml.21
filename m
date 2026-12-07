Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618514;
	b=RsvgbUaciD1uqzCK78jtLWRHEiDNkDOEoG/s0QLQOJnXfvRJ/+sZpiqGDncWNMGCSXow
	 +v1faIKBC7BOr9yz+NKIXWxoFS9bmzH1SnK/NWrzrqMSbTpYhxMHPQOaHvedicsHZs5aW
	 Z37mnXkEPLctRTk1nTBorozMDBLLWTt/vlUVF4Erhyc9cJ1DkC0CidiWgq5z08n6GSeDc
	 teFrDCYDOY/M7qJU2Mx4C2vbrntQR6IedwJs5lnlRIL6LOYRpEIAPFJeKfCgNATKjBtrA
	 PAUOjjNV8jJQL0zyRFqodfdVSZLqltV5bKyUhLZRphuX0VQd81mTysXytLngp1OAzOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618514;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=iTx4X/HU8pu6y5igSP1nSf2aecfD1kDGPne8jt7x3sM=;
	b=sZtJ5SqC+KD2qeA8oTHDiYl2pt6055EoD7dlQXHebvLraAg4FNY+ne+oxCs0gg7jamcy
	 Ohr7QGUPj+wtykD2lX2AumTaQy6RpLSrNcEPF5+9W9wBlHeaALaOgZoOOm4oCqjNY4VdQ
	 pYIa0hLjlWVlGxEJX9eDkJrBBPnXs8a8c9f36wX63YdRispkS7Ypvwe3JoUGlKbeUccXM
	 LBQK3r6Xk+GF7fNn54EcOGYXEaAB3Mk0sRX9BbigkrV0Jjtba0qYnOijgaGTd1ZWkZYIv
	 FxhZY2pZXgOXWtpyEds+HkzPPfVZWBx6XceYRlkrdBaumNKw/sD7Qi648h84K2kkALg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rn2F4DLH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HQwaw3gl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 110FA606BF8F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 04:41:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 110FA606BF8F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rn2F4DLH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HQwaw3gl
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B746VEO4167189
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 04:41:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=iTx4X/HU8pu
	6y5igSP1nSf2aecfD1kDGPne8jt7x3sM=; b=Rn2F4DLHhryb0SjOGB6dojNGAtJ
	jgiRRmVzBse5CXUWc2zSFrflG1z5UepDVIBcXp6lt4GU9tHBZQLd6G9Q1UMb/xCo
	ocIHxeBMTYHy4KsXBRlv1tIFAlSQID+4M4qFQ4yXBQg3DnIsDMx2s5RF3IdQ+akd
	jQ7UGy4LQsGqzJCtPSP0dMCgS5TuHJ6uuPg5IJcJkfkNwYEG9L0yTlqRXYpQFbUI
	OMbsr8xJTO7ppkhLlpUoORXHQdGRKLcMX/KW8yvRFwaejZmz3oNJRRU4lhvC4GJJ
	H8CiSHg1HUxdrl5xzpEnTPyaISGCUN7GZMKFnOhSvwMxPwdehSBAC3Uqwxw==
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpr5ema-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 04:41:52 +0000 (GMT)
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-85f37d25fa3so3572770a34.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 20:41:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796618512; x=1797223312; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iTx4X/HU8pu6y5igSP1nSf2aecfD1kDGPne8jt7x3sM=;
        b=HQwaw3glIUxxwpeUcN7db8oNn7RskWGiyEvmwTp3cmrtwY+5t3D4TPI82JpuH5Lmfn
         oLB3lflRo0MkHZKlsvs0IlE0Cj6hTPyNl+V6QQ0hUEa/Uzvhy7iUxtK9YlVJwQh7pCkM
         YpsXD325aAD6hAGPImTzEPaelOoTgUyToIOChoJ/aE7knF8Fjrf/3j/4qQZmwQWbQUx7
         SvF+BJKWQqfUH4afbvEsW+2eZKXg9PVSEaq2JZ726EJJJLjFgP2/ORX/srVgaBJH56Xs
         NUp88Fnm+OvQBF3G+9YGSwMlExpkz7GaZMXgilLJv8Nm8t5G0VBrMrJYM7+duKrF1Lly
         yx2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796618512; x=1797223312;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iTx4X/HU8pu6y5igSP1nSf2aecfD1kDGPne8jt7x3sM=;
        b=aHaIfhKKhYE+rf9D6+yTrWMT91MK2qSa9qmHMdAF34VYEgGF5sXwYT2iZV2I6ND6g9
         4xAlsO33N92XsZPGMaAFBXEJ9ETzBovPfP3BmNVTbme3IpSozXSgMDbzkPdU16aQUhJT
         YbfS6MsK73BX6LBd5m+QG20N6uho9vaNTlByZAug4OFyvlPqPfEepUDPEfjBek2oedm7
         pRaaKg/2uyDPkYfURERIerutCl4zfUORfymcD8IfVTiiJbu0Suw7fassk2fUp77fK5y7
         1jfjH5lkKHkx/q8ciUihn2wmoRGPFnX5hTkddP9/agNYrHmOHDYlNM34sRLviBqMoblB
         hUdg==
X-Forwarded-Encrypted: i=1; AL+hErFFsFc2yhW5SiSl4sfiD0z6PeOyofdCr2kkqGlTcNN6v08J02LtVx4nm1C/SO2oSh8bSwKynbkyoV72DhM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+UjxcjbzC6YC4XnPnnCsLwM3Rwzecl+Z5QoDyTLMzCjxBEr2Et
	kc7/VbYb4ZW/DRLBZtOxv8k9jiBQFpPERU6f9zd1CG75B01mHWGjyFA66sK/aX0osnxoz+TZ2gu
	hOZzYBbkj5403Xyxb3ok0XjUK8H/Cv8+a9dlasmDcSX2sETLylb7SvkfvA5Fa5NvPC+o=
X-Gm-Gg: AZFdTZcoyBEFDMG/u/Arp3E3wo2BHMyl1Nm5MQAVpYiMXpv7w5qM/52UwnA/KKwkpxN
	BCOQY3+Mm6p35PbU+iv4SxQkdoQKDJuKnQxrTsHEBbLZzkfIcsWbgcPNwEuxSmVT4DrfFG2J0U9
	VE6utMM3s5HHAyrMbmJQRQ2taPqH3DpCZf0JYI9AX7JEJCVsFI2650fDuYgzfzulYi+tNXAVgfh
	HQ4Cwx0T8NPkT8sWODHya7Ls/sQB1GoguBWCStLGJnnc/aRTmgdWN8EQZl2BYfFhcmYLFNktZmD
	geAXwwZFqI43t8527YtI1noZiq/6yBrbqIUrDy3h+0pHIGED+6lHN1+WrS8jyt5umFFZqvzfOw0
	ewHUcTzk/P2gqCAVkvBU3EGoeaq+PiUrfdzIXAS84Fh18W8U987idbhmH+azy8yqFj0HbjmqShM
	zb1eug6EUwi9Fma54zjQ2PMUi3OmU=
X-Received: by 2002:a05:6830:449e:b0:806:ab05:c1dd with SMTP id 46e09a7af769-863f890b916mr9575697a34.4.1796618512288;
        Sun, 06 Dec 2026 20:41:52 -0800 (PST)
X-Received: by 2002:a05:6830:449e:b0:806:ab05:c1dd with SMTP id 46e09a7af769-863f890b916mr9575684a34.4.1796618511873;
        Sun, 06 Dec 2026 20:41:51 -0800 (PST)
Received: from hu-eserrao-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8313082sm9673591a34.16.2026.12.06.20.41.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 20:41:51 -0800 (PST)
From: Elson Serrao <elson.serrao@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Rob Herring <robh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
        Elson Serrao <elson.serrao@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Peter Chen <peter.chen@kernel.org>,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Subject: [PATCH v11 5/5] usb: misc: qcom_eud: fix virtual attach/detach event handling
Date: Sun,  6 Dec 2026 20:41:29 -0800
Message-Id: <20261207044129.1730979-6-elson.serrao@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207044129.1730979-1-elson.serrao@oss.qualcomm.com>
References: <20261207044129.1730979-1-elson.serrao@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: qD6amTk-jKTqdZhY0-OAzh_SQeoFLx5r
X-Authority-Analysis: v=2.4 cv=Aup7T+9P c=1 sm=1 tr=0 ts=6b163910 cx=c_pps
 a=OI0sxtj7PyCX9F1bxD/puw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=dOwNoGVJVf10FbPJOZQA:9 a=Z1Yy7GAxqfX1iEi80vsk:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxMCBTYWx0ZWRfXyLBJqceIx0ZW
 3nMDbRnNrQEBfGP1UkJs7J/dMhMaOBHOY/xVKBaEppsaJLSsEcTgngX9UM1c/bDwOfYqvz3RXMj
 gR9Q8tcq26dePTfQKXRm4oVQmXpBimTOBLEUq97U4wBszsTdAhR3jHstllnZoP6GtvZCh4UINf+
 3WDZlQW5SdTjRrDunJWiGF+pzJk+bC124bi49wXINQCHHzcKA/QfIMEMZxwBv6KtV7ru1SC2mhQ
 +DIsQ9gY5ju/6njsFHUGtK79gOwtnMZTNU3UkCCooVh68TcBAYDN3vYo6vPJEgYQn3xT/UPV1s9
 wYdgRUBns41RVho+bWESfKEhsUgbRO/NjnLksXDe8JRDWoZhDDbKbZzfNpsDLDs/D0y3n9b2YsY
 VDCTB0c8VcfeoiKOkJ92SWkUEmLEhFcdEaQOv7f0wnmTsawjieqdiW6AbGOs9WrXJ2E43aAeXfA
 gJbHJ7lmgHDRsPlqz9Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxMCBTYWx0ZWRfX8R4HTiaf+jyJ
 C3AdKIqCfQYOCmsnY3iJr1nhCBbxOMENZlNE5/dHlvHObfwQh8H6mMAMX1a2XDrLdVW5xSlFv1W
 5+8CU8Z34UYJmBtj/gpYKa2J4HiYZ3Y=
X-Proofpoint-GUID: qD6amTk-jKTqdZhY0-OAzh_SQeoFLx5r
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 spamscore=0 bulkscore=0 malwarescore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070010

EUD provides virtual USB attach/detach events to simulate cable
plug/unplug while maintaining the physical debug connection. However,
the current implementation incorrectly sets the USB role to HOST on
virtual detach, which doesn't represent the disconnected state.

Fix the virtual detach handling by setting the USB role to NONE
instead of HOST, correctly representing the disconnected state.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Peter Chen <peter.chen@kernel.org>
Tested-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Signed-off-by: Elson Serrao <elson.serrao@oss.qualcomm.com>
---
 drivers/usb/misc/qcom_eud.c | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/misc/qcom_eud.c b/drivers/usb/misc/qcom_eud.c
index 2e2cf8b48464..b0aa55584fe9 100644
--- a/drivers/usb/misc/qcom_eud.c
+++ b/drivers/usb/misc/qcom_eud.c
@@ -333,10 +333,26 @@ static irqreturn_t handle_eud_irq_thread(int irq, void *data)
 	path = chip->paths[chip->port_idx];
 
 	if (chip->enabled && path->curr_role == USB_ROLE_DEVICE) {
+		/*
+		 * EUD virtual attach/detach event handling for low power debugging:
+		 *
+		 * When EUD is enabled in debug mode, the device remains physically
+		 * connected to the PC throughout the debug session, keeping the USB
+		 * controller active. This prevents testing of low power scenarios that
+		 * require USB disconnection.
+		 *
+		 * EUD solves this by providing virtual USB attach/detach events while
+		 * maintaining the physical connection. These events are triggered from
+		 * the Host PC via the enumerated EUD control interface and delivered
+		 * to the EUD driver as interrupts.
+		 *
+		 * These notifications are forwarded to the USB controller through role
+		 * switch framework.
+		 */
 		if (chip->usb_attached)
 			ret = usb_role_switch_set_role(path->controller_sw, USB_ROLE_DEVICE);
 		else
-			ret = usb_role_switch_set_role(path->controller_sw, USB_ROLE_HOST);
+			ret = usb_role_switch_set_role(path->controller_sw, USB_ROLE_NONE);
 		if (ret)
 			dev_err(chip->dev, "failed to set role switch\n");
 	}
-- 
2.34.1

