Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407339;
	b=Wz4i+GxImymokOWrfbraYae7WmaHeO4NBrB7sStRM4uNbydqXLlzav2c/TUcRzEX89uC
	 SlHm9pJgHNFGRwxrQ73LW3dS8Cbhm7wWPmp3mkT5R6XCX8mDx9cA/7y0s6utuCpiU9eZG
	 kAnikqPsxi3156cb4Z94WLMt1t5zC6vCU5jwQaxKQDVpP+im+PA8EncYSDpqhlEGoWDlZ
	 uvAr4Poh8QQs8q+78/rzEzJ5OlG429ppWM4fuA8QSh7ecvZkAqfIDr03HbnAfXsMA4VMg
	 ET6RZyvw3qSLA4lS2euQ1CczldfYsCADXcL/aFe9xNYJLQ0TmStKRcIIl0NNScrOlaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407339;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=w+lYs3Q9ftCWH5eSG+DKyjd+7iYr3rjZ50gsagVXeVM=;
	b=BeLrpwmc2HnAmqJyk7jmDOnpblq6oGFweJW6QG4xXFIHnsV267dcww6fSfFRh12kh9zD
	 ydS0pz+6VhpNnL4J81CwIoD+Hna0HbTJxFwlM57p9aVQSdsDe6ofIQAvIC0fENCECUhQi
	 16yvqOF4SmBguIfP/wrp3hCj2wWiNvwH6hvpy5PVaOW/sKfjuiwbDaaxTUFjLbSnIA9uG
	 GqwpJF8MPW39IBx99L2+XftsylE8cVQL4+2dGQtvyfHVeDiUWh9hZbACw1T6SOm3MV3ob
	 gTLZF0vlSegJgqPuFB0iETEuW8U0F8z4XGLrcFbr6IMnrS7VjSW5/z2EQ4T7oM0UBFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c6visyFU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E34CJHiF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59F3F606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:48:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59F3F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c6visyFU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E34CJHiF
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG7cE3X2939479
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:48:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=w+lYs3Q9ftCWH5eSG+DKyjd+7iYr3rjZ50g
	sagVXeVM=; b=c6visyFU2gQPxqjITK3gPreP+4ciaFstGgpdXzEWu2Xe4N6GScz
	tM4AXd1ldt8tYgyCdC95vxetCuzAHQIklbSiEuhCtBbeaWgaV+2LROs8zhBaqT+S
	XdJP0q/HDc5mMgf8bBea8RtZ2wuux2miO5n2KHkeshcUPE/Si0VLPuYU1y1BtVmh
	Gjor53ZMHwqNi5QwK+0iC5ht7U0ntUtdtwMb+2vd2dfzG+5KlwKol2aYCktK2cqs
	VCzHhs/tyZ0y1FlBrUSJVdvf+vlthflM4xp7DiQ17+rN1DT7AHIE08g/S1WVIVII
	yOAffQkWh8+dxxu+gPX/27My0cv5EDS/gFQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkb1f2nwu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:48:57 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f053ce0234so2681715ad.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:48:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797407337; x=1798012137; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=w+lYs3Q9ftCWH5eSG+DKyjd+7iYr3rjZ50gsagVXeVM=;
        b=E34CJHiFnwWOtcZOCBLk8Zlt8ZvltN1bR1YnPUQmhv4/wrhPpqGVQRrb9zf/lgsKv7
         VO8P5q5TcP3ELEDtoTrnI6ws+OR5A5GuuRD58Y8bUXYUerMbnPoVCwCGMbdLwuspqJUK
         ZUpr33YpOnvKFqZ5ecYVELUOeXQ6UKd+ce59TGqjaKZmboGjzlAAflhiBMABU11YadoS
         GLmXrZ1MVl87/ADneKCJojWEaP88DESdRzd34/AF5zvsHSl3p0/j3l31b4n6oKf5vdTd
         vevbbLbxouMeBSGY0h3jiBwj3bkxfNnzX+1vZWGCBLbQE3VFQF/IJl+JiMlZOe2EHfWf
         0VBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407337; x=1798012137;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w+lYs3Q9ftCWH5eSG+DKyjd+7iYr3rjZ50gsagVXeVM=;
        b=zB0HXz02JZ9bvwH8T7/qL0tb+x8PMdIj4szq/BLeia2EYN26QG6NFkRIY69NpKPOfn
         bGomwVNXMT7aT2SQIL0DvdAJUUt3Vx2R6w1ni/cKBcFTi86TYuLOFzxTKD29d4GoXT80
         6rOu0jhiGWntlvLL+Q61gl2Dlby59oMNqxDmFBJOEmCA53u0gRt+5f0DFW5nyFRHduTu
         Kb5MUi/OoK8linskaOQ1Yc2/Re3k9Ad7U90lzCS6qrblVb4GeRIlv3Nj4hCmukr+M0tY
         uPfHmPZQx4g2aM3O+bmJCzgAyFHexO+cg3uzVWGUBs9vfxN9o7PS86zVZnbm5WE+8Y3X
         1ctQ==
X-Forwarded-Encrypted: i=1; AL+hErEkkrH5IvGg0w7SwHKFu4aoAy8uUD9L5KOG3WrCvJzAI0Z/GPop5zqWCcw6yQmzIQuWF4d3l5/CgStHCSk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFC0I8nK/KXU8QBJb9hPVpmS+BkDpHAfxBEtseNDKl5MrTUnaht
	H1NptBeBrbf0gfy+kqg+7T2MnJbYd37ZczrkL+Fs1chkqkhFrDs5/EmAe9oY7sre1bIVaGbbiT7
	7G21HEiP9DwA5Yea/dP5hwFShtN1z/PRmVE/LalGVZGo72/pHNpXUGYvNozTMn8Y4nLY=
X-Gm-Gg: AZFdTZdtB5sjFhZ/HIMHdZ+WuciyW2XNWDCAtqHdT5V7SpKzvmb+1fenBX8+uX8OScE
	hdkt/sBWthpkZ5GWv6uELHnEdPVHuEv1efLGPoJWA8jyPXaN3ozlWby1MF92UarBzKNoBPHkEBK
	pisbvDr+q/C8qit3CyBenwNDrYqgQmCbviCydl22UOHh0KaOdpxzUxE2SwuRNAxU5OUUVMSNCLd
	qtFvzuOf5hdYDqxMHQFb2kl+OAW06FBNrWPdS7ii1xMt7HTdrkaKjd0gB2wlZJZ2BjtboMqi0uC
	0uvuWl8WOwBR8+DR53Dp3q2KtAy4kvj78HPeCgOUhnv3UVVSlfYQQurYRNZi6S01uepTD+D6ZQ3
	EtBsvLiAkRtWAMw6Lt9T4a17dFZlz0sIYb55LuJg4CdfQmLPE/aREZbtKPw1h5e4ym4m72v+vRt
	WSwOqVwOF+wTBw1y78eXu/4zH7Isj/3+buvLsdOUPYyf6itF5+YZGjKkSkvtNxNgHv3AzbsPS2h
	A+n0A==
X-Received: by 2002:a17:902:d987:b0:2f0:7d6d:4a09 with SMTP id d9443c01a7336-2f51f15162cmr27084265ad.1.1797407336829;
        Tue, 15 Dec 2026 23:48:56 -0800 (PST)
X-Received: by 2002:a17:902:d987:b0:2f0:7d6d:4a09 with SMTP id d9443c01a7336-2f51f15162cmr27084085ad.1.1797407336340;
        Tue, 15 Dec 2026 23:48:56 -0800 (PST)
Received: from hu-ninanaik-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9adbdsm38129415ad.49.2026.12.15.23.48.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:48:56 -0800 (PST)
From: Ninad Naik <ninad.naik@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org, devicetree@vger.kernel.org,
        Yadu M G <yadu.mg@oss.qualcomm.com>
Subject: [PATCH] dt-bindings: serial: Add compatible for Qualcomm SA7255P SoC
Date: Wed, 16 Dec 2026 13:18:48 +0530
Message-Id: <bc885a8fb12af6c337159f68e8e1e4d22e8774b9.1797397676.git.ninad.naik@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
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
X-Proofpoint-ORIG-GUID: iZqV0pQJ0NEm_yJxpM-XpyrLh1k3TkKO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMCBTYWx0ZWRfX2h7lG+g+Itz9
 UU8DNfyKbsjcFrYJ0UJnFaItJG0E/aUZGtBak+g47tXjNiZuZ0wmShJwf78o5DGfeu6RjF06baF
 e1s8bn/eeuUAqAGeFtWDGfI6A0houjHTnOAmnEBRP8Ngsq7uXRa3njsY5Rgd3nbBWmG/uPynwY+
 Zwt8H2ZT3GaFh075yVm1J1JGfulyG+HlpaSVuwjrEQoDPXxamUm48ZNm/y3H10l3EWH5Ydhh5pf
 ILdw0QHflVgT/N0hluF0ojL4qzcf93hYM8TXQp1JsVzbVtLkJdyxAC2vl28oWX69QvW7uJ/Ll2K
 rxneGs0PcqZ/XlDHR81jQgYDKb19K/Z079/Zq8ASKcYYvNZ34nkvgXACWgxY8sadfqqhP26EarV
 QoiRCaImUCnLGC++gFvXhQH3j2uKBbMKUl086OqgubehxmO42FB/YIBlKaGq0UqFtShHnaTrJFq
 J8KhkG3oEuqHtVYMl5w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMCBTYWx0ZWRfX8Hfb7mWOro6Z
 MjB3y/pRcOxPBwL24xCQawhsUppn7x+Lnvn7YOFouZf5uRZq/XIOQKPiw1kdVAJu7vQxOyHQ/RP
 PJ5dWZHJgJ5TjTqIRaMVDNkkPjHAoIc=
X-Authority-Analysis: v=2.4 cv=HvbjiETS c=1 sm=1 tr=0 ts=6b224269 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=QnjJ4k82wJKekNlt-_UA:9 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: iZqV0pQJ0NEm_yJxpM-XpyrLh1k3TkKO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 phishscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160030

From: Yadu M G <yadu.mg@oss.qualcomm.com>

Document QUP GENI UART controller on Qualcomm SA7255P SoC which is
compatible with SA8255P controller.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
Signed-off-by: Ninad Naik <ninad.naik@oss.qualcomm.com>
---
SA7255P is the GearVM variant of the Qualcomm Monaco automotive SoC,
where firmware manages the platform resources over SCMI.

The SA7255P device tree using this compatible is posted separately:
https://lore.kernel.org/r/20261216-monaco-gearvm-dts-v1-0-39a5230075c0@oss.qualcomm.com
---
 .../devicetree/bindings/serial/qcom,sa8255p-geni-uart.yaml      | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/serial/qcom,sa8255p-geni-uart.yaml b/Documentation/devicetree/bindings/serial/qcom,sa8255p-geni-uart.yaml
index cbad726163e3..e00f89c333d6 100644
--- a/Documentation/devicetree/bindings/serial/qcom,sa8255p-geni-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/qcom,sa8255p-geni-uart.yaml
@@ -20,11 +20,13 @@ properties:
           - qcom,sa8255p-geni-debug-uart
       - items:
           - enum:
+              - qcom,sa7255p-geni-uart
               - qcom,sa8787p-geni-uart
               - qcom,sa8797p-geni-uart
           - const: qcom,sa8255p-geni-uart
       - items:
           - enum:
+              - qcom,sa7255p-geni-debug-uart
               - qcom,sa8787p-geni-debug-uart
               - qcom,sa8797p-geni-debug-uart
           - const: qcom,sa8255p-geni-debug-uart

base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
-- 
2.34.1

