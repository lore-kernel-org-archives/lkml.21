Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533444;
	b=ixr7tzAnc29HFEKzPFi/9VWt4Tl4CMQqfapfy4BACLFijX14NgEBzhv6veobAsgFX13v
	 MYLn4Tht3rdVEgsshbIkoo1im8DvIQYpg1KosuVOLe2swm4Sm8fuJxUK/jzExvZgAPJy4
	 2yTQlnz5h9Po0DSUldN+wH78fRllohEo7hrDhLWRGg0NkFcAAvlhLBl+LeSkBrslcOfve
	 iBkmDKhSVoVpfugxRK0FzEy12xq9Nl7ftKpu7PE3YJ4ub2vOtkrl+ln62Ebd6zZJnm80E
	 QMomwFZy76dAInOV+6L5UoFzlv5ojnSzqcV5vHjDxvtMqIsBCFFkmk6vtaVbgo5s/QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533444;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4C1Yxe2+1rmESwn6GtBhTQZGrIHlofCCQ20sh9FtjP0=;
	b=hQ2VXzCSn2VkvYga1en/G1OgRVNB0Le7V9Ovxey97W+iBDvJ9zGIICaGfoA2hfmbzrsQ
	 XbQcBgRMtTS0Czqul63Qais7Ps6/mFnGrcnko3qb7kdrVv9cMD1wM4mQfEXb6SSlv6w+H
	 Dy9p5VDLXqesQsmtXVAGSJ4HT1OuXLm/aGO42Z/jLB/XjeqxymrydBzF38gPGAN77yXal
	 zshiulJ4GcR9Kz2Ahhw/O2nIRL5FHjq/Zu8UeI1KlyZ+mJnOWICghYnu5NL7uvRzKUuDc
	 4Iy3XmWMq353bEm8ArWneWYoaIYYhn9DnQ0kSWRsx2PFi/hHNTuYKPMidYyvBin5WeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kOEByb7f;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E0tbDycF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A213B606B795
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:50:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A213B606B795
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kOEByb7f;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E0tbDycF
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8Znj4068358
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:50:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=4C1Yxe2+1rm
	ESwn6GtBhTQZGrIHlofCCQ20sh9FtjP0=; b=kOEByb7ftef5r5wwfoxm6exY9ml
	vUmxrJKeQvGji9RwZz6xcEE+sDUZEvAOxucl/+cSGzUoB+NIy64ePoVfHNwaQ+Co
	1tOmH3HwYO+S7G84rRLmipEIk9SvHGfwDI/0r4ZAjMGagET11RE1bzxjJOZK+zih
	gXrB5AMxC+GgVgiwwy2VeXJsH5UulANBLiyKIpy+04NaBQVmGKySCKfXmEKSQ9eE
	Bwc9oRxe7GWoI13QquAZMoBMyPLQYP1TKbldYCyEPjwpirwF1VC7FhvSeV373y1L
	SXGfUCodgGz6MaGXYjYI/+HJp+IWDrQMV+Mifoc/tMu569lhpFIY4fA1nvA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmb0yju8y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:50:41 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f5319947d3so15700975ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:50:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797533440; x=1798138240; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4C1Yxe2+1rmESwn6GtBhTQZGrIHlofCCQ20sh9FtjP0=;
        b=E0tbDycFTeqLrG50R2LW6Q9ZPrY8/HbhzVwqKaALjF6E44gtqzcDPu68rImM1bW0Tj
         Sel9BBZLAYzlOJn4z1krrgDnPtGW2OATInbAeX/t3INZgmZNs9W0FJ46tSDCljMONdDz
         VSrg2d6/BwDNWZKlpfhHS+syBX6vOch9iuLxRDppMqgefaS95hD1+lM5QdEUYw934+34
         Aqs1hSXzlfnQKpn64x1KXBEOG1a16r4ZTiae0VVaj/jr8bFhvFweMTpfPZFYZJ3RWcCs
         hsScbM9jjmj7yl5TtyHeQHvg6MTpmPBDDpRIv0cyKFoyyXn2wWiK6bktlQhf2lpvDVZy
         xD8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533440; x=1798138240;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4C1Yxe2+1rmESwn6GtBhTQZGrIHlofCCQ20sh9FtjP0=;
        b=ADhBbMuWXR/JuJwQRqIA923s5teMs3xUW4XtrgRK2wmuuEwGqFLNRogxG5U550wxWE
         tv7Snq1l5bGMWSM6QWAT+M8ColiqdBDvgPo7O+F693A2uP453R2N6Tn3+xnpdinwAkh4
         mwDhrg4kjsMSNprL1cklSHk9gosN5/8NQ2CtWqVe3A2naBOdLWgMFerh3x5RYNJrIr5R
         0s9IOlq+yTUgZB5xaC1Mv9rKig3ES64pckdMS/TpyKsgQX42o3eXqtb2tuNnnenfwbbl
         ZjIOCy2BfwCa7uZephQK76gkoqMUTGTcqcVPMmJF/mBo1pqW85Z+vrNOp8OUTf2AcMtc
         8org==
X-Forwarded-Encrypted: i=1; AL+hErFQW5BuqxzOsTW0/Pk1ur3VGSz5J2MpigHJ5S6itHBgAQ3VPO7pUBsTlX7zmaaMyR69OFOuNO1iakPx7Yk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGcunTt8WD+sBe1eJSyjuWTXry/EvEM+hCB/XDXMmc1CjzlpcyY
	I4OFd2RaNOHIv8PpX0y/GEYoyaNi//LpfZYLczoBa+qR8A4b6uPqwCwenPyxtaEUaVzBSROtdZ8
	ktc08WBHFX5JzqJNDRo5xak9Um75bobWQ9cStHNr8+xbd2qQ/vfs2MTU7iULRRxa4oFg=
X-Gm-Gg: AZFdTZcTCaxXGYoeveGSL1MPPjnJYNS5hFfc3YjxZClWX36O8pISyOGQTn96yxR0ZPG
	1x0CdDyqRlrPYEUFj88X5SWQqer7Vt/S8hzgi0rUA0Xe00r1wQ9da3ERC5VDy2FTa4Px6HvOvQU
	HcrIJJKc/dN1bCEqQuV1OqeT40zaFOrRP6EzX+H1gm0SXiTAY3Vl4wxyWEfDXsNiQwJ0G2VLZgl
	h0QMIrcIErj2pzGCE8ciTNVsyPGKZ/D5guCjnvdHA+r/IWdT0uT+KOjfqhnaW1/O/l3mQKksup5
	uJxUoATPuor7Mag+DKobYS/fcF1sok2IinYCeRzv9p9CUYNrKisqZZi+6oy11SksCuK7bAtcQ5l
	CBRUD4Ea5Oc57LWrSo5foKXtjYC8mbMGcRiPopN7yFP3pEQde/8jwTs7hcW0OupQzy4SsSnISyv
	3HDj4k0LXiO0yB
X-Received: by 2002:a17:903:3803:b0:2f5:3b4c:28f9 with SMTP id d9443c01a7336-2f548b6e504mr22613725ad.19.1797533440448;
        Thu, 17 Dec 2026 10:50:40 -0800 (PST)
X-Received: by 2002:a17:903:3803:b0:2f5:3b4c:28f9 with SMTP id d9443c01a7336-2f548b6e504mr22613565ad.19.1797533439986;
        Thu, 17 Dec 2026 10:50:39 -0800 (PST)
Received: from hu-diproy-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e38bfsm83683545ad.7.2026.12.17.10.50.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:50:39 -0800 (PST)
From: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
To: bod@kernel.org, mchehab@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org
Cc: dmitry.baryshkov@oss.qualcomm.com, vikash.garodia@oss.qualcomm.com,
        abelvesa@kernel.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 36/36] arm64: defconfig: Enable Qualcomm AV1E video encoder
Date: Fri, 18 Dec 2026 00:16:24 +0530
Message-ID: <20261217184700.2460913-37-dipayaan.roy@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
References: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b242f01 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=e-Ul9oxPhIZJ2wh5TQEA:9 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3NSBTYWx0ZWRfX/9fG/dkX6TFk
 h767QiANLhJ0/58xgv5eyEvzkrIQUnx2sdF5FwazvivPPDWrWBm+bKf0cWGUUx3uUKmnji6hq2T
 qd7fd6HSMLkf9J3dgljZemUWKmkK2YQ=
X-Proofpoint-ORIG-GUID: AHDcyLMgvWmL28L_jtWssedl3aFc-fmU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3NSBTYWx0ZWRfX3ES3PbHvGLEg
 918Unt+9WInEbodkF2lYf5zloOY+oFl4LdVmYyVbkV4Ha5eUYqKNma+IPejucFI3oW6vl5F2ANp
 5WgDRghByndMaO2yXo+pmVKULqA9e0mO7ze826ZzBCmYhykAdhUBAJjghyoNcAfOsXF/dcZakn0
 pFNP352/ow9CE25+8hPs4MFBc2wsM6xSPUXwIbQjyInXA1Ooe5xLVMkon+8D5AFm2ypvi90ebOl
 D17XmflJPfq59oQkWDT0egfOL1smma+FQNFIDHCJQNpKdK71mIyfaw7jSaeLAKSUCEcJ1oPGbWZ
 5Dti/ymzfhVy9azejJ2MLkIop6MNRlhG1mmeTErrBqYL2uqxO/fsW3m861wo9ZPup3VcNhsDRmj
 siXnJ61SLONGk4YXEeEGyC1Qd8x8PNlnUwJnoaEicQXxFtOgNaikNAhWk70ktsNk290LNzfYdKb
 SdlS44/ePEDz32xJgOQ==
X-Proofpoint-GUID: AHDcyLMgvWmL28L_jtWssedl3aFc-fmU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 bulkscore=0 clxscore=1015 lowpriorityscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170075

Enable the driver for the AV1E hardware AV1 encoder found on Qualcomm
Glymur SoCs, used on the Glymur CRD. The AV1E clock controller it needs
is already enabled by default on ARCH_QCOM.

Signed-off-by: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 7b4985b29b21..543e3585de60 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -941,6 +941,7 @@ CONFIG_VIDEO_IMX_MIPI_CSIS=m
 CONFIG_VIDEO_IMX8_ISI=m
 CONFIG_VIDEO_IMX8_ISI_M2M=y
 CONFIG_VIDEO_IMX8_JPEG=m
+CONFIG_VIDEO_QCOM_AV1E=m
 CONFIG_VIDEO_QCOM_CAMSS=m
 CONFIG_VIDEO_QCOM_IRIS=m
 CONFIG_VIDEO_QCOM_VENUS=m
-- 
2.43.0

