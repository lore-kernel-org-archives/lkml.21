Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347910;
	b=cMHW/aUjznJZg2+KcouDQ6aWqUO4h6X6VtKlo6hIWHp4O/Dtu3j87B1pcH/uSaEoNdRP
	 Rg416cdbwsNKhERUvM7Jf3msFqDU99mLR9nYHfopaQrjqROWOxydgyZ5LV9JFhx96IzzY
	 jKXG6mvLRjLNs6uuXninwbfRLLHGNMTk4RS5pu9Z2Zkvi6ZtMWT6RMAT0TC3s8VRCA59Y
	 ubkfomD55+OmsqDu0gfYeBh2NH1KTbcaWtiYezonUZHAV7JzdKUj5iab8zCV0Rx/ceA2Z
	 4DPMwOYQKwRUeKsYqSlQlWw4VwOFwA/0QhTOKH5ak//UqocNcf2xAJwMZ7UmFCVgd8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347910;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MskX9X0hWS/6Zb/bNM+42J2rCwqyYzG4MMf+uRIGOXs=;
	b=0AOQQNb74GqA3m8lWiktjibkmg6FLf8AuDvv0JE2hbSh+3lkRwonNBdlZypxohc4GF9I
	 A2rL+BprMPVvsEe6ZRc/KhTmmVhXO3j6DlnRok05VS3cf3KyZzqUBshSryPyQi2OCh3g7
	 /FGHW5U8OeCLXn/44Gs7HtOnU+CdbRb1OI0QrQK6LFc+xScnMx86EpvKwcxA7VgybZQZk
	 +cJm+0JUY2yK8gaf6xdtH8sImsOYe9+f0NT2AKTiwrJ61vEJ77HR6nP3rXROYyAujB/+s
	 IsH0Seukg5tr9wv7HdYdN0Jclf2pOC/9DXuj+tPsCJ4q6F/4CohRt2U4Fwm1qDF0ZwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ovBBZ5hf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ixb1l1ak;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FB2860A2617
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:18:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FB2860A2617
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ovBBZ5hf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ixb1l1ak
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1VWd065298
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:18:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MskX9X0hWS/6Zb/bNM+42J2rCwqyYzG4MMf+uRIGOXs=; b=ovBBZ5hfdNgI0w+w
	LU8WpxvgPA1e7EhUTJ4d9QPSvieLP+7CdQtq/l3chtaGDfZvLhhO1oZXt2/k8VFo
	7OwRdl3EnW5FVo8qyTsvqiIY0ibX7GwBf9mMDPyzZzeV/lGYXcE5dhAulG2l6GoW
	jG+bCDZyhdnfBHfpKz8BnxmeFu0u5Hk3vfBZGFAyyntAf38LOA/ZWFnv3zIpJalf
	DK3bdLAmTaL8r6enlVMPEl9wS9pobCpsZDBun9J60yKAbzJrwcF57mhrBjk9U535
	iSQwbgm1W4qWr3MvRhrJR8Iez/Q/JJVjkBJUU6XQ7G0IRpNsqIZsEUOAW1ceatle
	lpeOkA==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd52yfk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:18:27 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5c83124d530so718646e0c.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:18:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797347907; x=1797952707; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MskX9X0hWS/6Zb/bNM+42J2rCwqyYzG4MMf+uRIGOXs=;
        b=Ixb1l1akRpvtXvwmkKRJHCPHFYmbf3mYTsicr9epM273qQJBT1uMBDtJPSmYvyZpTS
         a3Z79UtCv3dLXic0hcSWDzFn+mRrWbbnOuBWesP+6kFTNqV69rMIH2iZWZLhjquGkrQa
         cFxYVS5SujvNx2sL8Zx6gvXGa233N9+L3yx5bKSACPRNH6ERMFqlmsgjoRlbjSR0/Jgl
         qlFjYsKub94TRhtmWxxH5ixRS+NVPCeFUXbUNC6U+3g6GQIST3KR2pFx/1oQgj/5q8ZO
         bkZ5H1OjPBnylkCKCf7fos3SRrLMkpoh7cSSUqLAOfgePj5Rt6nh39IJs4q8Y1LrNakE
         NU3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347907; x=1797952707;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MskX9X0hWS/6Zb/bNM+42J2rCwqyYzG4MMf+uRIGOXs=;
        b=FiO9Ib5/VjrpTvaGU2k1bKH85A6uM7Gs0X1HQYI8Np+3vOadr/Ezqrh0fOhsmMhMb/
         Sj+EtRgNq0G9bwepTQXgs602wetw8MKhYC5um/Joed2XApK5nolyvckK2wYt2cOY6529
         /aWGdbe7b0+tJuYzOJ9oKcV7Z5VrL2La6MAE5OHbXXtPQVZ9lswbe6vSnQN3SaFSZu5n
         ItUnJ6TXyF80m9ylAnzM2nGXYL7wd8mBfXbE06UcMe/DQu9m/P0y09Kr+lu5aH0SbFg5
         EiedzgrxV5pICJ8CZbdOlDICWnaTuLH3IBnSdOMR7GfYJZVpB0+Rj941iydeXOWdxoxm
         13Kw==
X-Forwarded-Encrypted: i=1; AL+hErG61ielY8b6Z0rzOqbk4Sbft2q83y9qUic0fvZtcbxYA6bZ3bHIzKI1oJYMOiNLfc2scDRqpcNW6NEiyy0=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/zrgFZb+GQ+dOzT3jxnQOH2XFy15jVbmPn3phvgBSQ3dXU/Cv
	CR7jC/0S8flkhgXtfvtynbOqWhLA0nAyjlpbDL9CJmwD87kj4NyYh9rMgzFbyGMqjTJILZCWpAr
	QsBzrX9gz64rD7iPf2hSLimMZkZVFiV/lpKCAdT2Kr53TYbpeVs/uBPVExefQD3kZW34=
X-Gm-Gg: AZFdTZdSg6PwSSNtCPlJMDOM+rawOHC2FcZbQ6SorbV3wQLdAEv/H8eOZFvBNhqLPnM
	akdX0kDGmpLWyiFec6/ELajbewZ9+CbpoAxZN9v+zDkIDso10lM095EsYiGJwyxSu3tjiC4U0YC
	pie2fGEiogfu/fT3CFl/3Wiesl4N5vUQ8NPBxPAqz0MYb7MFwUcZwsUqyq+W6DPZbmw+qHrHRAq
	Qw9cZ9PFoiYTv7rLGltdeNrymjwqPnKjeUD/GQvvKvxNbmV0OJ0N4j0wBt0v66VjuD+kcfDxuHV
	NeXG5onKUd3spH7Zf6Wv8jQkSxZJSkCVgSwMZwnVzt9I1ejxwsd99laRk+r/9Yz/WGrKAiWKz5O
	FPaHp8HAfhd48Wv0TguThUQU75pwliv7Uc9Buz3xHfCAIjpfoNEgbh4dnd1RkSS8cWMPhFRXlGU
	rZlQ4zYDSceR1DWIlQ5Vhyohj813Qhd4ar90ONzmib2qhRLFFiJZIHAYqaEggw6h2I3kxliq+R9
	A==
X-Received: by 2002:a05:6122:2093:b0:5f0:3f0a:7862 with SMTP id 71dfb90a1353d-5f1800a87d7mr5444241e0c.2.1797347907019;
        Tue, 15 Dec 2026 07:18:27 -0800 (PST)
X-Received: by 2002:a05:6122:2093:b0:5f0:3f0a:7862 with SMTP id 71dfb90a1353d-5f1800a87d7mr5444176e0c.2.1797347906500;
        Tue, 15 Dec 2026 07:18:26 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95ae5fe0esm4232707f8f.2.2026.12.15.07.18.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:18:25 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:18:19 +0100
Subject: [PATCH 1/4] dt-bindings: clock: qcom: document the Seca main
 Global Clock Controller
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
Message-Id: <20261215-seca-gcc-segcc-v1-1-005852d6ae90@oss.qualcomm.com>
References: <20261215-seca-gcc-segcc-v1-0-005852d6ae90@oss.qualcomm.com>
In-Reply-To: <20261215-seca-gcc-segcc-v1-0-005852d6ae90@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        netdev@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=7856;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=KzPWmQrHOYoqlOQv5PqUuJ673d4I1JJcup4LRqblyYs=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIVo+gzvd/gCnvc7M8ZnY2kbwBTcMB0C6BcOJ2
 6Id8JxemuaJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayFaPgAKCRAFnS7L/zaE
 w/IaD/0WSguUCOD50zg1Khlb/XD4EpARBVxCqmM1GjwHCmGkJ6cRQwpGrifCtlpaduta682am/8
 hkLoYJnlbuPI7Gpx1rCeLqDTvnVIqL1sQR6LjekGgjlZ+clZIHdrtJcBPYN51vi4YcjSPVKPWVX
 hrE8AFGu9o0C7Rctw5zn0lMfq0hkIyChLcXwBcvMDDBHljeRnEZ5vFskBbopC7LiZSxfSMYI9vy
 vCbQMwGdvVtdT/bmb+lZF3J0n9fzfTN2dY9CrzAAzhjNQyovd6mt6EpqkebXEv8D96B01jWkWw+
 2mL20hGloSqlldPy4tKWFRm5uw1ii02193h4muin01ww8S9ToyZasOyLdxXh/gp3aTEPTgU208Q
 AW0TzQhvPAQt0XuRw+XFx1LGUPDRU62ANmqB54GPqpLfUQ96It5gR8EGTJst20rVcKtBBpDqNT3
 LE8K7rTiemeDed1hsHfbg/8xAF1mPqguOIX0BzJOv1rCsJ1+u2ivKed9zsZTYqWyvI3r2oIieDl
 19ywjak5oDh7T/qeBMNlNOioUXELy3gc04XXKzuKCKU9DDnNDtGO9tOQWrA7/Derls5RiFlmCun
 DzR6k7G93z5kZJY5/8VZPIJGfYMRkf3XEIvAwLuhvkVyZKERqpZCN8B1y6FqWZczGMyGlTRSfmJ
 MH7cV4UwzkTPe6g==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b215a43 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=ZPjxyrdb44rmNstzBX4A:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfXwV4SsLBDp+UA
 8Cer12X2WuKGOHex2RWLdlGIq3a/79abcggPW4qpnvUEBUj8V2sWUa9LaH8r2XVZncpQ/SLbl+q
 iTxbHsFywIHfG09tddVRk6AIX6OWVstlBiL7Y/6uUWTSycI2rC9V90vCvBgZO/FIxO6bI+sOmEe
 NfMkOR/mK7OHepczZ+zmHUsZ0ZymevQQUhun8PxYR9dyyxtbmiDK3K2ZYlRdSqR3ckIQL+4N9Uu
 RnglKgD2XSRRqHfmSS+XUgNN6w48+qwVX2Xm33PIm+s6+KIjg7zSUo5in+LPTZ0cStrWA12864H
 iJNWYYeZY2Y18C/EcBvtg4/FKJovJXUQ8xcw2cTsr8RU2nzAsN2IDYyT6UzYSsnA4HJSJXrDwwZ
 lVgIU3j5mWeS/3BLCjGVahix/Svc5VTw8Q/o+Fu0nU1JL6Qpza8wWwyUv+8/FlY15PFZXWw+dA9
 8l09BJwUG0GZqWyX7CA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX/Tz2Yk07Uwlv
 373n7bC1+njM1QmXCXGY7VOAvIXCS/bAv/r/vg/PILXv2m7KDm8M+7BSN/wTlRR72/z2CXQpg7k
 WyKq0zB8HsDIsYFJnzluEJnP+Hum2hk=
X-Proofpoint-ORIG-GUID: rJDB_9SUfHbcWTVbXjY64T8Ol6nPDWpK
X-Proofpoint-GUID: rJDB_9SUfHbcWTVbXjY64T8Ol6nPDWpK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150060

The main Global Clock Controller (GCC) on Qualcomm Seca provides the
PCIe clocks, power domains and resets. It is similar to the one on Nord,
but it lacks the QUPv3 wrapper 3, which lives in the North-West module
on Seca. Describe it in DT bindings.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 .../devicetree/bindings/clock/qcom,seca-gcc.yaml   |  58 +++++++++
 include/dt-bindings/clock/qcom,seca-gcc.h          | 138 +++++++++++++++++++++
 2 files changed, 196 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/qcom,seca-gcc.yaml b/Documentation/devicetree/bindings/clock/qcom,seca-gcc.yaml
new file mode 100644
index 0000000000000000000000000000000000000000..fb547605e64febe532ed4d722b755a80dfe849d0
--- /dev/null
+++ b/Documentation/devicetree/bindings/clock/qcom,seca-gcc.yaml
@@ -0,0 +1,58 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/clock/qcom,seca-gcc.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Global Clock & Reset Controller on Qualcomm Seca SoC
+
+maintainers:
+  - Bartosz Golaszewski <brgl@kernel.org>
+
+description: |
+  Qualcomm Global Clock Control module provides the clocks, resets and power
+  domains on Seca SoC.
+
+  See also: include/dt-bindings/clock/qcom,seca-gcc.h
+
+properties:
+  compatible:
+    const: qcom,seca-gcc
+
+  clocks:
+    items:
+      - description: Board XO source
+      - description: Sleep clock source
+      - description: PCIe A Pipe clock source
+      - description: PCIe B Pipe clock source
+      - description: PCIe C Pipe clock source
+      - description: PCIe D Pipe clock source
+
+required:
+  - compatible
+  - clocks
+  - '#power-domain-cells'
+
+allOf:
+  - $ref: qcom,gcc.yaml#
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/qcom,rpmh.h>
+    clock-controller@100000 {
+      compatible = "qcom,seca-gcc";
+      reg = <0x00100000 0x1f4200>;
+      clocks = <&rpmhcc RPMH_CXO_CLK>,
+               <&sleep_clk>,
+               <&pcie_a_pipe_clk>,
+               <&pcie_b_pipe_clk>,
+               <&pcie_c_pipe_clk>,
+               <&pcie_d_pipe_clk>;
+      #clock-cells = <1>;
+      #reset-cells = <1>;
+      #power-domain-cells = <1>;
+    };
+
+...
diff --git a/include/dt-bindings/clock/qcom,seca-gcc.h b/include/dt-bindings/clock/qcom,seca-gcc.h
new file mode 100644
index 0000000000000000000000000000000000000000..f963c6e66e0ff9c581bf9c78ce01451420f2a974
--- /dev/null
+++ b/include/dt-bindings/clock/qcom,seca-gcc.h
@@ -0,0 +1,138 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef _DT_BINDINGS_CLK_QCOM_GCC_SECA_H
+#define _DT_BINDINGS_CLK_QCOM_GCC_SECA_H
+
+/* GCC clocks */
+#define GCC_BOOT_ROM_AHB_CLK					0
+#define GCC_GP1_CLK						1
+#define GCC_GP1_CLK_SRC						2
+#define GCC_GP2_CLK						3
+#define GCC_GP2_CLK_SRC						4
+#define GCC_GPLL0						5
+#define GCC_GPLL0_OUT_EVEN					6
+#define GCC_MMU_0_TCU_VOTE_CLK					7
+#define GCC_PCIE_A_AUX_CLK					8
+#define GCC_PCIE_A_AUX_CLK_SRC					9
+#define GCC_PCIE_A_CFG_AHB_CLK					10
+#define GCC_PCIE_A_DTI_QTC_CLK					11
+#define GCC_PCIE_A_MSTR_AXI_CLK					12
+#define GCC_PCIE_A_PHY_AUX_CLK					13
+#define GCC_PCIE_A_PHY_AUX_CLK_SRC				14
+#define GCC_PCIE_A_PHY_RCHNG_CLK				15
+#define GCC_PCIE_A_PHY_RCHNG_CLK_SRC				16
+#define GCC_PCIE_A_PIPE_CLK					17
+#define GCC_PCIE_A_PIPE_CLK_SRC					18
+#define GCC_PCIE_A_SLV_AXI_CLK					19
+#define GCC_PCIE_A_SLV_Q2A_AXI_CLK				20
+#define GCC_PCIE_B_AUX_CLK					21
+#define GCC_PCIE_B_AUX_CLK_SRC					22
+#define GCC_PCIE_B_CFG_AHB_CLK					23
+#define GCC_PCIE_B_DTI_QTC_CLK					24
+#define GCC_PCIE_B_MSTR_AXI_CLK					25
+#define GCC_PCIE_B_PHY_AUX_CLK					26
+#define GCC_PCIE_B_PHY_AUX_CLK_SRC				27
+#define GCC_PCIE_B_PHY_RCHNG_CLK				28
+#define GCC_PCIE_B_PHY_RCHNG_CLK_SRC				29
+#define GCC_PCIE_B_PIPE_CLK					30
+#define GCC_PCIE_B_PIPE_CLK_SRC					31
+#define GCC_PCIE_B_SLV_AXI_CLK					32
+#define GCC_PCIE_B_SLV_Q2A_AXI_CLK				33
+#define GCC_PCIE_C_AUX_CLK					34
+#define GCC_PCIE_C_AUX_CLK_SRC					35
+#define GCC_PCIE_C_CFG_AHB_CLK					36
+#define GCC_PCIE_C_DTI_QTC_CLK					37
+#define GCC_PCIE_C_MSTR_AXI_CLK					38
+#define GCC_PCIE_C_PHY_AUX_CLK					39
+#define GCC_PCIE_C_PHY_AUX_CLK_SRC				40
+#define GCC_PCIE_C_PHY_RCHNG_CLK				41
+#define GCC_PCIE_C_PHY_RCHNG_CLK_SRC				42
+#define GCC_PCIE_C_PIPE_CLK					43
+#define GCC_PCIE_C_PIPE_CLK_SRC					44
+#define GCC_PCIE_C_SLV_AXI_CLK					45
+#define GCC_PCIE_C_SLV_Q2A_AXI_CLK				46
+#define GCC_PCIE_D_AUX_CLK					47
+#define GCC_PCIE_D_AUX_CLK_SRC					48
+#define GCC_PCIE_D_CFG_AHB_CLK					49
+#define GCC_PCIE_D_DTI_QTC_CLK					50
+#define GCC_PCIE_D_MSTR_AXI_CLK					51
+#define GCC_PCIE_D_PHY_AUX_CLK					52
+#define GCC_PCIE_D_PHY_AUX_CLK_SRC				53
+#define GCC_PCIE_D_PHY_RCHNG_CLK				54
+#define GCC_PCIE_D_PHY_RCHNG_CLK_SRC				55
+#define GCC_PCIE_D_PIPE_CLK					56
+#define GCC_PCIE_D_PIPE_CLK_SRC					57
+#define GCC_PCIE_D_SLV_AXI_CLK					58
+#define GCC_PCIE_D_SLV_Q2A_AXI_CLK				59
+#define GCC_PCIE_LINK_AHB_CLK					60
+#define GCC_PCIE_LINK_XO_CLK					61
+#define GCC_PCIE_NOC_ASYNC_BRIDGE_CLK				62
+#define GCC_PCIE_NOC_CNOC_SF_QX_CLK				63
+#define GCC_PCIE_NOC_M_CFG_CLK					64
+#define GCC_PCIE_NOC_M_PDB_CLK					65
+#define GCC_PCIE_NOC_MSTR_AXI_CLK				66
+#define GCC_PCIE_NOC_PWRCTL_CLK					67
+#define GCC_PCIE_NOC_QOSGEN_EXTREF_CLK				68
+#define GCC_PCIE_NOC_REFGEN_CLK					69
+#define GCC_PCIE_NOC_REFGEN_CLK_SRC				70
+#define GCC_PCIE_NOC_S_CFG_CLK					71
+#define GCC_PCIE_NOC_S_PDB_CLK					72
+#define GCC_PCIE_NOC_SAFETY_CLK					73
+#define GCC_PCIE_NOC_SAFETY_CLK_SRC				74
+#define GCC_PCIE_NOC_SLAVE_AXI_CLK				75
+#define GCC_PCIE_NOC_TSCTR_CLK					76
+#define GCC_PCIE_NOC_XO_CLK					77
+#define GCC_PDM2_CLK						78
+#define GCC_PDM2_CLK_SRC					79
+#define GCC_PDM_AHB_CLK						80
+#define GCC_PDM_XO4_CLK						81
+#define GCC_SMMU_PCIE_QTC_VOTE_CLK				82
+
+/* GCC power domains */
+#define GCC_PCIE_A_GDSC						0
+#define GCC_PCIE_A_PHY_GDSC					1
+#define GCC_PCIE_B_GDSC						2
+#define GCC_PCIE_B_PHY_GDSC					3
+#define GCC_PCIE_C_GDSC						4
+#define GCC_PCIE_C_PHY_GDSC					5
+#define GCC_PCIE_D_GDSC						6
+#define GCC_PCIE_D_PHY_GDSC					7
+#define GCC_PCIE_NOC_GDSC					8
+
+/* GCC resets */
+#define GCC_PCIE_A_BCR						0
+#define GCC_PCIE_A_LINK_DOWN_BCR				1
+#define GCC_PCIE_A_NOCSR_COM_PHY_BCR				2
+#define GCC_PCIE_A_PHY_BCR					3
+#define GCC_PCIE_A_PHY_CFG_AHB_BCR				4
+#define GCC_PCIE_A_PHY_COM_BCR					5
+#define GCC_PCIE_A_PHY_NOCSR_COM_PHY_BCR			6
+#define GCC_PCIE_B_BCR						7
+#define GCC_PCIE_B_LINK_DOWN_BCR				8
+#define GCC_PCIE_B_NOCSR_COM_PHY_BCR				9
+#define GCC_PCIE_B_PHY_BCR					10
+#define GCC_PCIE_B_PHY_CFG_AHB_BCR				11
+#define GCC_PCIE_B_PHY_COM_BCR					12
+#define GCC_PCIE_B_PHY_NOCSR_COM_PHY_BCR			13
+#define GCC_PCIE_C_BCR						14
+#define GCC_PCIE_C_LINK_DOWN_BCR				15
+#define GCC_PCIE_C_NOCSR_COM_PHY_BCR				16
+#define GCC_PCIE_C_PHY_BCR					17
+#define GCC_PCIE_C_PHY_CFG_AHB_BCR				18
+#define GCC_PCIE_C_PHY_COM_BCR					19
+#define GCC_PCIE_C_PHY_NOCSR_COM_PHY_BCR			20
+#define GCC_PCIE_D_BCR						21
+#define GCC_PCIE_D_LINK_DOWN_BCR				22
+#define GCC_PCIE_D_NOCSR_COM_PHY_BCR				23
+#define GCC_PCIE_D_PHY_BCR					24
+#define GCC_PCIE_D_PHY_CFG_AHB_BCR				25
+#define GCC_PCIE_D_PHY_COM_BCR					26
+#define GCC_PCIE_D_PHY_NOCSR_COM_PHY_BCR			27
+#define GCC_PCIE_NOC_BCR					28
+#define GCC_PDM_BCR						29
+#define GCC_TCSR_PCIE_BCR					30
+
+#endif

-- 
2.47.3

