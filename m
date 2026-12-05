Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796496706;
	b=dem7k3fw1qxnfxDKJs4zbeEp80wrVxrqH84GgrTY4UBywpg6dSxGCojCb51+Fvw7Xps0
	 w8PmXLTTzP++CJf0V6Wp865Mnec1UQpw3ylvCAO2nH726fRYJTnwANv7mnxnAZlNjo9xJ
	 NCvxPLYHyryPsLFB1dguPw9MLJZ/ue8+tiz+i6e5RjtDlTKVnHzmee+FH2wpDf0z86qOs
	 662lQuoXQqQK0NxbJylXl/RoaqGcu0sIqNVuUnHj9611blUXGKII47MjB0ApZ4Mgs/uEv
	 gDEaLLYnQdHk167AspYrjiSJvtyVWOstBJsqZDnmXY0FJsIC/dhIim4EzB+1II6Z7fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796496706;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=j8GIgPpfZZCzAJ/LgAq6hf9+ASS1ZTaxGM4QkNYIvJA=;
	b=R+/gn5A7biGCTVWYSp1iNx7gG/ACkFxJQMsaT0X9eg08Hqp0cJXHg43EzPOCIgACYcMN
	 smtDYq1LR7bz+9dSow1K0BEI5vcmTXFqbzsJyMytkmyeR/sBRjvd+86bS4dhw0Qqmflox
	 uu4+B4dNFf8qL/jFziN2OE4kpfnBXSmVGQZKiFwBSNyEh8eOKFRrTmZdmL5ty5tufRcqe
	 huGkjl124AbqLqkkerot9mmZbJVGeM+lu/O+pWwPsoH/+h4YbWh5IT3ppOxKMrBgvLxde
	 Yp6Oq/nIbxfw+6CkMKRlvsBRBpbkoEO3f1XD/V92Pbj/yF41vJrO+mqW8w4DUyzEp0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fq0HSeL9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F9yHgRdY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3573A606A682
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 18:51:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3573A606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fq0HSeL9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F9yHgRdY
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5GnVJo2655797
	for <linux-kernel@vger.kernel.org>; Sat, 5 Dec 2026 18:51:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=j8GIgPpfZZCzAJ/LgAq6hf
	9+ASS1ZTaxGM4QkNYIvJA=; b=fq0HSeL9QmY/ShxVLQmioVZTuX3qhf0N/Gxg1l
	4/WIDOnkNGqP5FxPbyDJRE39YKah3mGm1YVc6s37CJcbSw36QyeLjU/NkwPB1236
	sd64aWhKz90aFOV9XFtEV6k2b3oH7qHHn0qBE5Iwo3oEEno9MeMz/EBpUwW7/xpt
	xN8vibaEmoUqAGkOKauyftlYSw0NlhJvBw9Gh1NWXXBrtRWPjvalLT7ZJEBssF9h
	Zn+pJYl0G9uA1gxnWOiPQVrlKyrnl0x2apbEP2+RHg0xWzEzxHbaVZFOws/YCw5j
	3Xag5Zv8sxwu2TV+XD7tpfNADdGm1d2TA0k5yMWJd6JwBVcg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbn4sug8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 18:51:44 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94a92c98adcso115190185a.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 10:51:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796496703; x=1797101503; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=j8GIgPpfZZCzAJ/LgAq6hf9+ASS1ZTaxGM4QkNYIvJA=;
        b=F9yHgRdYDiGQSKSBxjVXOoc/Uf5WPH74E3N9nfXfcSqJG2ApKT3hL7lpT2n3tY+LgQ
         9B55x5v2U5o4Z2zgAz1hs1UPiWHQWXEE0t7rJlFOU7tckS4n302KjtvqScFdkdpidbTu
         2WY44R7z2EPtphd96L2qU9dlTu0erhH1zVr3ThvT7EHZ7fdaYvNl0ZfkVSnLQlNWmQ0T
         HLmMcd6gKr+PDSYRBq2cyOrh7oyXEM54LlmEQIKG328cHAdqk3CLccKym18miMY0LOcv
         fKIA62fNNS70oMgebrfBZbZC1h+AOgZ00hNo21nTZuancmlZiwslMJbHwwPfjb5CgQXU
         3BzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796496703; x=1797101503;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=j8GIgPpfZZCzAJ/LgAq6hf9+ASS1ZTaxGM4QkNYIvJA=;
        b=ELKT0gdI7lxeXYpvCOL2uaVRf/qqss2+PR5fhbwqTFiZsiv55QCZNp2Mxn/5kc2pz2
         fB/ySPtCCGmJAX2dGqIDp5JS4J24ekk22U9SUuM0l3QUK0R0kcJ3UpwSUh0OPBLQUPZh
         Btv+0mhsp9j60Oegr/FCFDHKZ7jMVH14LRfRteovoeU9JBzW1DQyTUBCaoGHqTRE1deF
         CcP2SSPBir0WLoRo2ZZ9E+wH0JpPoz7Frk90GSQykCtjlnECW06Tggg237dhiAn0sKL5
         XuOQg1vQtdkX2+BcuPNhsU30tOROBs07XremsppsC9MH4NCXjJGv1ctkZKwx88oek9aO
         fHbg==
X-Forwarded-Encrypted: i=1; AL+hErFEIxsxM2uWg4E+hA5HejNXFzPLWpUdIZGW3Ua1L5WbK2dVs+8cqRjDcn3uGslkYisw4fd70robcoWmivI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/popiuncWLvNj5AEWOieVVG/DmPtpAOg0YI+7zZOfE7lrvwUV1
	Z2pASdwIHsFg3IO7pFCu+7gFtgv501KYLxPxAJjXlCm1cLwklY0k6jM/ps70qZbglfzOZU2tEi7
	P0lISoFmwNbyNxwP8vM0jWKaopZCS0/UzS7/aI4zUYSEY9aqa2Yhpff+IiVztwyEzFx0=
X-Gm-Gg: AZFdTZf+gu9xto2Asb3QtNLH4GIqUCY8cwfXCjMmpCXRgbl0Jcxh1fI9nZvePaVKzly
	IjhEwGKzFxThG+3DLLVTTG6MOCwkiXJIn6H8Vz80nD840+Icx7wTdYRRpcMVyz98RqPoZEgVfXz
	3qkPSn3LckKMLnMXVGIq4tOxZv+039Itg8DGP+rDDSmXF32L1o7OZCdQFwziItdGngJY5BIx9kQ
	g9g7u64bUef9FX2JG2OUbkYgNujdZBGSp/s1ZwaoY9CLaFyzM3D/eoOo4jfO7rh2ue1d56ta5Ry
	wlkdtD3Yx6VH9OteIKQ4Jf6YberX4jNker7efehL1jz0xE/P5Jw5dHzt9xVaD+NMfZhtMmu+Dbu
	yX+dBjG83Xlk8MNYG32e+QdeBwDZYBfZuiUaSj5qmGYc0F4koI/AvYZVIWAX8qg==
X-Received: by 2002:a05:620a:406:b0:949:3cfa:8592 with SMTP id af79cd13be357-94a722cc197mr1112487785a.17.1796496703417;
        Sat, 05 Dec 2026 10:51:43 -0800 (PST)
X-Received: by 2002:a05:620a:406:b0:949:3cfa:8592 with SMTP id af79cd13be357-94a722cc197mr1112485685a.17.1796496702983;
        Sat, 05 Dec 2026 10:51:42 -0800 (PST)
Received: from localhost ([2a00:23c4:e5c9:901:c496:8838:86d0:bc8c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea25cdc0sm152967775e9.4.2026.12.05.10.51.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 10:51:42 -0800 (PST)
From: Christopher Obbard <chris.obbard@oss.qualcomm.com>
Date: Sat, 05 Dec 2026 18:51:41 +0000
Subject: [PATCH] arm64: dts: qcom: mahua-lenovo-thinkpad-t14s-gen7: Drop
 serial stdout-path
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
Message-Id: <20261205-wip-obbardc-qcom-t14s-gen7-drop-stdout-path-v1-1-02b7dc78df30@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXNTQ7CIBBA4as0s3YSICjGqxgX/ExbTARkaDVpe
 ndRl9/mvQ2YaiSGy7BBpTVyzKlDHgbws00TYQzdoIQ6SSWO+IoFs3O2Bo9Pnx/YpGacKBkMNRf
 kFvLSsNg2o3Fang1Jod0IvVgqjfH9u11vf/Pi7uTbdwH7/gGXcmw3jwAAAA==
X-Change-ID: 20261205-wip-obbardc-qcom-t14s-gen7-drop-stdout-path-7b4187e104bf
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Christopher Obbard <chris.obbard@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2436;
 i=chris.obbard@oss.qualcomm.com; h=from:subject:message-id;
 bh=CRp3p2K5NXtQirgXKx1cfDVTjTPVqFLwVU645ETSspc=;
 b=owEBbQKS/ZANAwAKAWNNxPBocEb4AcsmYgBrFF09PW+9lvgS5CSr4OuBEae09UozZcMFiJV82
 MHtXv7GA9qJAjMEAAEKAB0WIQTxi9yLbCX5CqI9UXRjTcTwaHBG+AUCaxRdPQAKCRBjTcTwaHBG
 +AWvD/0XOANKawrCV0TPkQiMMqPcyG979XTHC7sBKSg5N7eqAbsVeDrLTS0jyRLhNNJeJ8ZjjSE
 zhHZgkOi/3q1oUHELxpWE+J8kDmL907bIPy6fYtygMuqGABus7QcJwKj36Cv4EG4bx43qcnwpf6
 wkq5Dgn0/o0F92Dp7Cl/hUvG+rXaLBTxRD5p/ZwVIXdz1fYe7ugiyZZpz80YWnrCyTRlIh6vH10
 0tuVJNHgLqpvD4K2qSb41fEzqa2hFDry3NtPR029iCUDKBymqtX7iRsiQH92dly/zuBeIfMTlLr
 VTTSxpOKAYCwbW70SMUjH8TGaSAoQxVa1lHDaYflSDgBCWV6iE/vfPcJK5PVYclHWx6vM0v2B3H
 eJ/C0Bp9jo+e86xhAr8VCVVB2YmLx2NSUDZ7ZMHMS9LYeXh9tkV2Llwwuvrt8pJHX5dzb/31QlT
 cbu+cyJZQ9aVByDxGs9HtXSVd4SvOKNps+E/OURcjc6DfNrM2q8glnnbMmLWF0UdaC4gOxR+3uf
 8WCEEpk7HsoqK/wiW1P1bqSrJPk7WpJ+e5J1WQRq984BvBup3W8UQl4WMDH9gyDLIkieytTnn/3
 bEWdkPqRSCzay0QFpy6nE/mICkHaXidB5kte40H+TT+Ew+oX1ddhd8AkISyQYwmUIdcFyvcsFLn
 kd2tOEsap9HgvhQ==
X-Developer-Key: i=chris.obbard@oss.qualcomm.com; a=openpgp;
 fpr=F18BDC8B6C25F90AA23D5174634DC4F0687046F8
X-Proofpoint-ORIG-GUID: 9Kxo5oXLo8dk-2Q9swvZzdb9V1KoNxGM
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA3NSBTYWx0ZWRfX6gW66LX3MJBl
 vG6eQQczeIDgAwwTy8cRoenXKPi1CIvdw9LV012aZh917WL0Q7kc5CJKdsq8kzwVBmV8dpMSNZ8
 dLZ+V2O59UzL6DORHbyQA9pDBU2pJaQ=
X-Authority-Analysis: v=2.4 cv=QvLLTlyd c=1 sm=1 tr=0 ts=6b145d40 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=-gPCrFSG-BhTEBli1FgA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: 9Kxo5oXLo8dk-2Q9swvZzdb9V1KoNxGM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA3NSBTYWx0ZWRfX6K8B9pN9qRWo
 pzg6Q130oduNnLFktwRTSwSAguR3x653LimgxkKQKZ2PvmUWUgXMpgVmPVHSigSHC/MnUI9BxeB
 MK/YIIlrsawRzRl/pQu7KaGZo7LQwmn/uEelNygghUU0u1W1ziryq8qzFKjjvDW8SsGQjyCAAjW
 SkB29RvLnCGFjBLbSTIt4iIf4ZDFtfnUPNW8VUWthtt1bJq9cToE5K0qld3BHRil7TEF6b3w27O
 iMXi4fvV0TXrt6skl0DM3XcJodKhthL0BobWqOZX6Loy1x7fcBBGf6El/ckv2ZG8RSk5UdZWAc2
 L6mts/tXDNP7Fu8d1d2Mez3FdfzvBUvLGIDYT+5oqHHtOllV46HT3cojG9ckYd1NoqLDwAAYiNo
 SM/jLsRPefd58faeFcMzKYJFcCT8XJL2Te+IqGAzCJWDdia5Io9YuCXFAiI1pZgZ+9fdUHZwMVK
 sr/TH7RjL5WJDnlWaVA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0
 phishscore=0 spamscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050075

The ThinkPad T14s Gen 7 sets /chosen/stdout-path to serial0. With no
console= on the kernel command line the kernel uses the DT stdout-path
as the preferred console so /dev/console becomes ttyMSM0 rather than the
framebuffer console.

Userspace that keys off /dev/console then ends up on a UART the user
cannot see. The Debian installer, for example, detects a serial console
and starts the text frontend on ttyMSM0 instead of the graphical
installer. The panel stays at the fbcon banner and the machine looks
as if it has hung.

The laptop has no user-accessible UART so drop the stdout-path like
the other Glymur laptops and the x1e ThinkPad T14s. The serial0 alias
is kept so the debug UART can still be selected with
console=ttyMSM0,115200n8.

The patch was tested on the device.

Fixes: 300f5c59beb2 ("arm64: dts: qcom: Add Lenovo ThinkPad T14s Gen 7")
Signed-off-by: Christopher Obbard <chris.obbard@oss.qualcomm.com>
---
The ThinkPad T14s Gen 7 has no user-accessible UART, so it should not
make the debug UART the default console. This patch drops the serial
stdout-path from its device tree.

Other laptops that still set stdout-path to serial0 and would likely
want the same change (which I do not have access to so cannot test)
are the Acer Aspire 1 (sc7180), Acer Swift Go Pro AI (SFA14-11),
Lenovo Yoga Slim 7x (x1e) and Medion SPRCHRGD 14 S1. I have left them
out of this series; if you have these devices please do let me know.
The reference boards (CRD, QCP, IDP, devkits, EVKs), which do have a
usable debug UART, and the Chromebooks are intentionally left alone.
---
 arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts b/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
index 5d1d1baf4361e..b03b74ffcef9f 100644
--- a/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
+++ b/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
@@ -24,10 +24,6 @@ aliases {
 		serial1 = &uart14;
 	};
 
-	chosen {
-		stdout-path = "serial0:115200n8";
-	};
-
 	clocks {
 		xo_board: xo-board {
 			compatible = "fixed-clock";

---
base-commit: 286c11fc35dcd121fed499cbab4ca5f0dbc9f35d
change-id: 20261205-wip-obbardc-qcom-t14s-gen7-drop-stdout-path-7b4187e104bf

Best regards,
--  
Christopher Obbard

