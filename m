Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797774244;
	b=1yEJNzZ2+Uv4lWVZ3ng0N/97gQhE/uq4FqGtRxNpqytpSk+92XpLXuFHkM5iQOjzbXrq
	 +6bzGdMRZzAE3PfYHHz9i9RXMqDz1xbNZo7Izj7TPHMAe795mwJQnSY2rB9I9mrdHAMKC
	 bCR6jpcWqCtaWTpmQTcmpe+lQ6RcIwWiUZ/FX57cALdapfm670PZov99V7BrF9So4UVbQ
	 DkB1z1eUiBXudmhs219SoPiNBXqpEjXeQ55T65qjVcN9q09WqptPN7UBwvtrvz2o1UmqW
	 kO9I1nTT110ROLuiGwhazDJtffhZ4nx3J9EBIR58ckOhQt9Xqh9kaHfdlpQrMRI5SwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797774244;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wo5QZjET9VT7RmVGB87Cdt8VqV7yPzyQsBS4W6TJKiQ=;
	b=O8xX2zb4mLq215tidXBhRSM+ewg9LgpkjpnmE6eGeVe8q1nC5BxFc0/WAQ8XZGrC9LRO
	 O4xnDkmZvnpVNkgkd2Pe10nPGaT6FrufJR6JwV2hIW90e7rnwpqrOyE4FvwkhAsiP5I/j
	 ZYI7+CSnNjQHCkK/insY6aSbwNwUnJvzgObscAUhuDTR7R1whL8xUBZRPVAJ/5kK4Jt5i
	 kOTMn+g/5YXy7yFmuYMLC42bosKm5Lo+KbpNFyKnWWBM5BFenKpXEdy5j3R2pf+M+ZvgX
	 RNBZjQ4V4n7rg2exzyJbJT7s1fLgo197g5Oumib1GPU8JnRxaiU7IeQB1jwiBPT+Ghw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P6SARzV4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PXZtKsX1;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E872E606A332
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:44:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E872E606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P6SARzV4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PXZtKsX1
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK9pO3b4180960
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:44:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wo5QZjET9VT7RmVGB87Cdt8VqV7yPzyQsBS4W6TJKiQ=; b=P6SARzV4+xzcUe/B
	xOna2SNdPDJ9INNA9NKJizXQ5wRUI0uhf9vQh791LHpZKF++yjwCve7jnIk9txmP
	t+jFZRUXFGyBoCyUsiJvZgOsKuv/GAF0uFwnzt5GbNmgO5MJ6xMsjIJ9ypiyiMHT
	RfdWczP+f9KDEky+lwifYQOIsl/epMfe+yWlpxfJHOczYMiVjTJC/0ONBO4yW9ut
	LZJz3UvKC2vrYFtaAT1B4gotigk3VW+/dqhbQWra1wsrOYMuZ9mso+49NKQwFzgB
	a9BIIEWPoCMNatSfR/G2zjOgGqU57H3LjAsLCLQf9qVMVC5kmdi9C+tzlKL46qml
	Uy/Xrw==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngx6k9vb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:44:02 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b37869f851so54433187b3.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 05:44:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797774242; x=1798379042; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wo5QZjET9VT7RmVGB87Cdt8VqV7yPzyQsBS4W6TJKiQ=;
        b=PXZtKsX1eCDKRQ0xOlV6ZzMAvTzxjWHEktrt7ohS0tepCgIP2xA1rOSrLo9NnGB+KM
         wBsQSsjbXpynEC9SF1fMsB2KSPyD59Y8cm9jsKalazSX76AJ5oB+dqKzdyv2HnIgQ7yO
         cdgyKoCJkSpF0RUcdaYNZcbmXPN6yWW3c7yPI41H5p18ebjFmiaQZYjFT5pYtIKevYoa
         uJVQP9gtMWtBj5MmkXZ1qJkx15IZMrLjfox0BTg4dBswBC+1XzmI5aLWwLIJ8mho+XMj
         duXDXEzbuYJImiBlCx3Q6bUnzMXpK4AnDcvx82L9LcPZtVV1/c7qdg3n8EMgtQnFUvzE
         xU1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797774242; x=1798379042;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wo5QZjET9VT7RmVGB87Cdt8VqV7yPzyQsBS4W6TJKiQ=;
        b=oka1p9VPl6zzfNgy1lRgSKhdlTzUrIt2ATZCRocooM1LUIa0YByIbc1scf9BqxiJNE
         7ep81ozd3X8eUHCmAeytK/AkeyWKRO79ytUirDvOMkUoG6LADgUqaO8QqTTmjiLeal6V
         /cl2HCyPgTqz/2RBiHW9W77P08ctKlpJyz6xmUn2OVAvma0qErIQhKRJST7E3F3w7FYZ
         tXCs8liebuSt5qYtEiJMYTXIx2n0XWrId0Iizpjr7DSLf8xPJ1lTMjFrshQ+yH1Ude+W
         l8unktWkfWEdFcMSAd02JsW95iOJLTa8FiFz0/9UVjterkbM1GSs2dASzzf6SAtdUw6Q
         0TqQ==
X-Forwarded-Encrypted: i=1; AL+hErGunyIizzLHBJ+TDQIq984FG5BUVPAfbLTE5TAYDtUYMy8sHUw9XNRJ4ywdQfj3cUWFYPOlN8obbWd7Rn8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHhl/Bxm4q4sIaCjxzfed65bulqFPRroKMoWjcCYBegECzsSxN
	3YhsJhfj34lL1vdoCukC0obgsBi09FiMNyRUMpMzo8hoLg4XYT9LINlr0X18NQUJ6r17r5kCP+A
	DsORz/JV5bfyaGl1YhLT/OFnuYc/zt68HvVd65zxAlSMSSLjVFk6E6D9gxv9/L0aFYek=
X-Gm-Gg: AZFdTZcvQvf+lVAOAQ1o9nT/34YjadsQTIczj5viJvgPO0El0RZps9AEcx6sdV/GWor
	KR0vpiYI5JnNOW6D9TiGOwnPxRbv+qRH+2Mk9+An7ziqNokDOH0bgeceIfEPBHK97HCFkx619Wz
	RElBZXRfQJlKcVyJbxPP/z+2u2SJ0MW7/TjyKT5IPXTqRJKJf+oNd2QWEarLE3u78RjVlHXM4iy
	H6AniadZJCjuFw7edawDMYiiBFJZjpkQaaSvgZUg7Kj0t+08dS+AEBYC7vsG9ChBdSAKmGQWK6R
	yCZqr00iFr5zoKAATnUMg+nprjUBhNkOEoo0eVXmc0GemaTQJ1D2/O8giQT1Y3f0JUs0Iekgy0M
	7KV1i77pUeLCze4qrCk2/tdFUUU1SazzBClbVMMrHaqDl8RiNQUZddMaJ00j1nt1ARv07pzoAva
	kM6x3+8Wu95JnWPw/N2pjK
X-Received: by 2002:a05:690c:6991:b0:8b7:8d2d:e0fa with SMTP id 00721157ae682-8b8e3402e7bmr12298167b3.61.1797774242009;
        Sun, 20 Dec 2026 05:44:02 -0800 (PST)
X-Received: by 2002:a05:690c:6991:b0:8b7:8d2d:e0fa with SMTP id 00721157ae682-8b8e3402e7bmr12298077b3.61.1797774241384;
        Sun, 20 Dec 2026 05:44:01 -0800 (PST)
Received: from localhost ([120.244.9.47])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2eac80fsm21056427b3.24.2026.12.20.05.44.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:44:00 -0800 (PST)
From: Guodong Xu <guodong.xu@oss.qualcomm.com>
Date: Sun, 20 Dec 2026 08:42:08 -0500
Subject: [PATCH 2/2] riscv: defconfig: enable ACLINT_SSWI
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
Message-Id: <20261220-riscv-aclint-sswi-v1-2-74488c884a39@oss.qualcomm.com>
References: <20261220-riscv-aclint-sswi-v1-0-74488c884a39@oss.qualcomm.com>
In-Reply-To: <20261220-riscv-aclint-sswi-v1-0-74488c884a39@oss.qualcomm.com>
To: Thomas Gleixner <tglx@kernel.org>, Paul Walmsley <pjw@kernel.org>,
        Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
        Alexandre Ghiti <alex@ghiti.fr>, Chen Wang <chen.wang@linux.dev>,
        Inochi Amaoto <inochiama@gmail.com>, Conor Dooley <conor@kernel.org>,
        Junhui Liu <junhui.liu@pigmoral.tech>,
        Anup Patel <anup@brainfault.org>
Cc: Radu Rendec <radu@rendec.net>, Yixun Lan <dlan@kernel.org>,
        Troy Mitchell <troy.mitchell@linux.spacemit.com>,
        Guo Ren <guoren@kernel.org>,
        Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>,
        Kees Cook <kees@kernel.org>, linux-kernel@vger.kernel.org,
        linux-riscv@lists.infradead.org, sophgo@lists.linux.dev,
        spacemit@lists.linux.dev, Guodong Xu <guodong.xu@oss.qualcomm.com>
X-Mailer: b4 0.15.1
X-Developer-Signature: v=1; a=openpgp-sha256; l=1188;
 i=guodong.xu@oss.qualcomm.com; s=default; h=from:subject:message-id;
 bh=iWL87hoHq/+eZ1oy6koppVbCGcaR8MRhdhpFFsP7q5A=;
 b=owGbwMvMwCXWtEl1Z3CGpCDjabUkhmz1273Bx2Z2v9j6+PDVXDvlU8nX64WC1x744c/at7St6
 8LfXZxhHaUsDGJcDLJiiiyHj7Zkb33lE+37nPMHzBxWJpAhDFycAjCRPVUM/2xNTY7FSOx8Pfmz
 qyDf9ovdkU56K/t+M229pnL0v3Kz8BqGf8odm5f/a1r7i+tyAtsK/fLv9Z8eH1Iv2ZUzb0KP3kL
 7P5wA
X-Developer-Key: i=guodong.xu@oss.qualcomm.com; a=openpgp;
 fpr=90B1DC3DF0BD10FD1227BD6344F254AF42F143EE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfX+TFtJ0RBK/S7
 EGzKJEQTjZvDt5KuuR/IAOZLtKBR3b7TzI84m/Zav+j//tJhU+bwNpHyZQ3pKvR4GNJkmagnCtA
 g7QuEuqxEyHGaW0DW5yH1X7qgpdqPl07XkS9L09/MY4UsZIMJhpAH4ZDYEa9oZErKitMTNY4WAg
 NnP5d6gqkX75CQwJlSdLaWdXL/lHlSyoLnDhmi5bCyjKGiOgQ2g37hlm37KSV1wmwi0npGbIxJ2
 FaAVzm106KQ3w5E5dA02JZC2ad2HcaYbiL5eOTxIe8SMwwo4qOnl2qiweeZyZAQ72L/h+4nXJSJ
 Uy5Zy5bAN5sTDLEG+cdB77HVXgxKjlLp2Cic8BmFsRtuKlTGXA1Zx5aiTn++VffjNKZ80czamfk
 sCguw07fAXY+WCO2dPvTQ2cesoA7oHkkjNgrvUNck1+NR06mXLXvmRKtSiKcxgGDBK3I0EWg/0x
 akW6/WYb520OKx4UPQQ==
X-Authority-Analysis: v=2.4 cv=Crcq4X4D c=1 sm=1 tr=0 ts=6b27dba2 cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=01pJWvGyTc15SrFvZ0EUTw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=AxKWgsLTJUqlUM5ksJoA:9 a=QEXdDO2ut3YA:10
 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-GUID: aF6vMnsqAHHkO3rTifO0bJb3m0jGAuSM
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfX1d3BgjGh6QwT
 233RXXbs6sY2FW0YYK27m+qNMizQDe5Zfu+6X8JvSERpQmNpxwmidpSw1Fm7kxT2bmxILAd4pH7
 ccOF6zCgHHDtKMCT0GyoXdHqV/6MUZ4=
X-Proofpoint-ORIG-GUID: aF6vMnsqAHHkO3rTifO0bJb3m0jGAuSM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612200040

The defconfig lists the ACLINT SSWI driver under its old name,
THEAD_C900_ACLINT_SSWI, which has had no effect since
commit df0f030ee7e4 ("irqchip/thead-c900-aclint-sswi: Generalize
aclint-sswi driver and add MIPS P800 support") renamed the option. The
driver is not built, and Sophgo SG2044 and Anlogic DR1V90 send each IPI
with an SBI call, which traps into the firmware, instead of a register
write to the SSWI device.

List the option under its current name.

Fixes: df0f030ee7e4 ("irqchip/thead-c900-aclint-sswi: Generalize aclint-sswi driver and add MIPS P800 support")
Signed-off-by: Guodong Xu <guodong.xu@oss.qualcomm.com>
---
 arch/riscv/configs/defconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/riscv/configs/defconfig b/arch/riscv/configs/defconfig
index 25b1b8f885ebf..da005f9d2cb5e 100644
--- a/arch/riscv/configs/defconfig
+++ b/arch/riscv/configs/defconfig
@@ -260,7 +260,7 @@ CONFIG_PM_DEVFREQ=y
 CONFIG_IIO=y
 CONFIG_PWM=y
 CONFIG_PWM_PXA=m
-CONFIG_THEAD_C900_ACLINT_SSWI=y
+CONFIG_ACLINT_SSWI=y
 CONFIG_PHY_SUN4I_USB=m
 CONFIG_PHY_STARFIVE_JH7110_DPHY_RX=m
 CONFIG_PHY_STARFIVE_JH7110_PCIE=m

-- 
2.43.0

