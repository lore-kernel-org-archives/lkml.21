Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798095801;
	b=0AyjLDveVCAHatW42t4OVRiz6PDlILrx0+DMhoZZYNrmDGXhcCloNfbZhHN++YaVvg/6
	 d1NK3fDcqVVZW2QwPGYFgWrFccvu5mLhXoDq5PxG9xPjc6Nr5c1vkZ82wBPNRUaR5fh4A
	 yGdjwu8JbD+yJkvspZ7or8vvSyAP2IRlFcBXxu4oHaxORQqGXBTh0iuWg43t2BiJq6fbi
	 UgxRu8rFmxEEYQJeqLfJ4fmzbpBxDM+uDWXlBwkmJDVevuQo+5TOI4kXfOn4Jo0td4V9S
	 /5mwas7u7d+qaxOL/xfKdGi3TRoXFfnNJzrI080PVabYxCQHocjw4nSqMGJnlyGQ0hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798095801;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Dx4Rc6D+a8xFDceFXmcYFG31O9DGSaGxWci5bWS/wvY=;
	b=IDjB+FFuUKmfUKJqjoikuZlrzJwIu+0FkjbiKdXQ3rNGcDqrCs8m5j+4jc/bPUsmOXGG
	 OLgu6VtcVva6vetk/dGSNkh6RhvoOh6Yo1BzpwMB7Sk/b9vjELIV3b2v89rmCrVcCtclZ
	 17WdakUSQsJ4KVVmw2cdRc7n8X3GZWxotZMpuSBFAe8D66N1ysd8UVoyZqvVvSpImAS0a
	 l3CTLgAnlXMCnDeIWLcmaHsd5r7iGRUHqRlc5r41Y4ppGXzz5t/SO48i0NdyK1DtGj7he
	 Dr/XU1fbGNyZUrOwxJrrhM5vOtoY3jqO7s1kTZwWZL/i+EweoLkQwG7YaOy/jdMH0yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oK3H9wL7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f48lFxtG;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C18E606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 07:03:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C18E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oK3H9wL7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f48lFxtG
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SV4w742253
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 07:03:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Dx4Rc6D+a8xFDceFXmcYFG
	31O9DGSaGxWci5bWS/wvY=; b=oK3H9wL7mgZ6F5RVDkcqMyNoYTetmDJPmqztlu
	rMNG1ZBiZjaNaKUVqsJDAq4TJUKUoQcHSUDw+U3OmTwd9gZjk+Y+h02V2BDZS99T
	f3ibw4CNR+Z/W8ZazzjBHCUipR+vzmDe2HLtHy/b3BkLcQmtRlVQlen3IQ6xD2Xn
	Y7MYXdzbSa9LWSDxkqQXo7t6XkZwmj6E7z63+FlZE973BqofCs+9jnCGM6/AInQE
	3IYDqhk4e1JA4MPyX7eD6n2klAA0WzeGLpgbn3Ff1lXSYMmUDrzrHMIL47xM+Grn
	fxY4j7FrTpAUFgRLieyCms5Xf0ewDzplNzYfU9hTV4vQXgbg==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrfxnjjx6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 07:03:19 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8f2283d705fso1474259b3a.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 23:03:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798095799; x=1798700599; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Dx4Rc6D+a8xFDceFXmcYFG31O9DGSaGxWci5bWS/wvY=;
        b=f48lFxtGCDU/0fkZrllG3oJB9flhKsL1rjQd5FlGg3mApTvpcI3kPgT0kzbLEC9pRY
         iUMTfdtfS7VjyMReDuQLFctOl9EPlmD3jmYwiBOlF4q+oNvw4nYVaECxww8kFzof85gc
         C/MxcPtutqOdCjOCJQd9kcA2sR73T6HPNn60I2Y8W9pbk+xz6p9/bfF94pYF6cjzsQGa
         mFu+YKasBJZGQftqs2eN9mMd8m+uau0cQU5gEzlVmAl8+3ME0ui0RPezfcu/6cy+PLV2
         oLkl/KV7DJlmLPAA4OR8KwcUeZQXcRQ3gSL2azBnfNnJ9ZbWAi+Bzbrtu9N0WbSZLdq3
         OxFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798095799; x=1798700599;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Dx4Rc6D+a8xFDceFXmcYFG31O9DGSaGxWci5bWS/wvY=;
        b=NEjC1v83oiQXNBo+MFtnhFt4gPhJvNE/NVciqqUk0uK0JlW9iTkFZrtlBCkX6nBUTl
         HRON9qrTkSZgyRszCsusy9dy1fVaXvctK5+EcSr2Jv+bECfJIejsebjL7nrnKR5iFVEV
         qJe+rV74HtQNOcGi/rKMO461EKOCuumk8y+xrv1+XxF9KitOkwEBaOJ2K9wUmnZ8vK5N
         v6PdqJONJxe23HcHAPGAP3LHqwfimJqRPRrIQBJoVLDIpl70fpVwB0udXjVbTdMLcKl6
         6+mOORxWg0xgACZySSrE8akh+/96xpFu0iYt3F3gsIhm5NpuW2r94XEiKjbcAxnYlK0P
         yt9A==
X-Forwarded-Encrypted: i=1; AL+hErFgu4Ndbvb19DiHJ3aGL9z9QwHffhxqehx4xiWnz4U/dSsAA2t3jZfz6GpjUA87CDGT6lXeZvtv5wgmhKo=@vger.kernel.org
X-Gm-Message-State: AB4q+uF0r+yzeAs2S6gyoQLrY3m0+JOWheQLjwSltZKIkeO42HfSb1iO
	MjcE/7UV/DGGVtkDLUg1FM24a8anjX6OfmSjVJ42lbxtATVq7zeiH0R1c0xgS7KYgQo3ke8/DrH
	XCr44qQkvphq1bt3U2J7pNOeL+GoAiYWQDOAHMtvCiXnQsSyHEFFEVsTB9tCJw4k1l5c=
X-Gm-Gg: AZFdTZdLVYZHWocedSB3+Mm/D2ke6hkhioiKpNmLWY7hL5wejPxvClDL6tVMT8M5vDL
	vfa+31Asn9xqSMobRFOWGaLuiRqtp9pN/5GZ7mDzjSdt0NmfuQZy6+86KBgMEkGEYyIXED9ffng
	8DmtlJOGPTsFkoRyHFHMksz4Bl2eJR8KLVx+K5bxtMI4+ruQtOcTHvQCbZ1JAUHVYYi8yEbmWlQ
	mCtMrJOFT4NlqUwA4HNR0emnbeNcHPev//A+Qx3pySzR6IrgGNvGRb0xCK5+z5CJ38FWbT+Zuhi
	KFecZ/KLcHmCoSiEQpyHgPKiQBAXWdgP95cQEC5FGQcJ10sHxYQ5R+EbiybPQ07fnfo5R8HUR0J
	+JgQ20wnHNoI3feGgRJVufgF/e0hDfqKv/0lS4cFPZMPSku7Be+VtBFwVLXSIWoiWs1KmAj9kqV
	uQxeuuHrE2TxdFEgUKB/A=
X-Received: by 2002:a17:902:d58a:b0:2f0:6576:2817 with SMTP id d9443c01a7336-2f772371768mr61592995ad.54.1798095798829;
        Wed, 23 Dec 2026 23:03:18 -0800 (PST)
X-Received: by 2002:a17:902:d58a:b0:2f0:6576:2817 with SMTP id d9443c01a7336-2f772371768mr61592795ad.54.1798095798350;
        Wed, 23 Dec 2026 23:03:18 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5963a6ff9sm105701325ad.23.2026.12.23.23.03.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:03:18 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Subject: [PATCH v2 0/2] arm64: dts: qcom: Enable DCP on Maili MTP
Date: Thu, 24 Dec 2026 12:33:03 +0530
Message-Id: <20261224-b4-jshekhar-maili-dcp-enable-v2-0-f984855a485d@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAKfDLGsC/42R3WrDMAxGXyX4ei6x458kjLH3GL2QZXnx1iRtn
 IaN0nefkw42WC8GxvAJcXSQLizRFCmxtriwiZaY4jjkIB8Khh0Mr8Sjz5nJUhohpOFO8bfU0Xs
 HE+8hHiL3eOQ0gDsQJyeRTBMwaM0y4jhRiB8b/mV/y+ns3gjnlfndMdHpnOfOtzZ2hBm7PLUti
 DB4Y0BrVwfprJMBrbfG10IHQIRS1Y0vy5XTU0qw2bbF4yYr5S/T1XFR6ys5opFVEJ4Ayucxpd3
 pDAcc+36Xv6f7MFE2P7BhrmxdSr7ITIOaGgoewXl7n+YgEV8rcW4Lq6RD7YJAIb1CqI2nyisds
 KqUtbWoKum9VmxdVxfTPE6f23EWsW3nf3dYRDZzBh0I15A38o8Z21+v1y+yeGuo/gEAAA==
X-Change-ID: 20261126-b4-jshekhar-maili-dcp-enable-eb2ce69fcf55
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798095794; l=4022;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=GzeumAE16LIdI9oEohmZ0frnnMW0Q3boPo8ADUnFXWw=;
 b=JNb68d7zRSMZ8Pc85eNg16LFYBnLcdEaplasmReaIXjRBzAU0QGYneUaucqxUfSNbVtOJiqIX
 5SMpfkH8Sd4BdOjiYEdZuklZIg9FjAmk9SHvNDUFLPzLpv1vMDLy0Wo
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-GUID: cex9SN8eBh3pDkvu1SB1AcWv15WxHS8Y
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyNyBTYWx0ZWRfX8AcImGHDLkrS
 ceC6Gl0HGidKC9Z/ykQIY1nh6CSC9l4/1RxRNouJdYJNGpUasGukqZ+AZJvXOIW749m8tPkBmUc
 xee1tY/87YzH/v1fEME383MI3UG9U1kPTFYYIOEc/ZT6TkK2H6iNPdKwJ2S9tHmS+oJc7EE1e02
 EMthpo2KkhpAezGs3Pmzpe5SVhS3ANaZEo4eRc5HMsuLoKOXta/aKNZYnxk0Mq+jCI3YPObo21J
 LxDrE12ZprzQhC/fycKTn/zcx9U2QWn15K3olj/AFfJWU96VZ6AUFNR8vIQixO6+ZZZD0CL5EjF
 U5kU+4pna3Vnb61TCKmirX2z+d3xt+KVfyXzYiEimNHc8SNg1UAZMZAkpwvbfWx4iLD24QcY3nw
 2i5zfVLAVWLB0Fkzoy2722ixByQ10xpPu3G2Ln8Xh0rHu2ftAVH/MMngdzDKXs3jdBRnZ8MBL62
 FEYZN0lATLqRn2Km/Sg==
X-Proofpoint-ORIG-GUID: cex9SN8eBh3pDkvu1SB1AcWv15WxHS8Y
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyNyBTYWx0ZWRfX7EhMkOiXjeyD
 PpfLPlVDKBk3cRNHQ8FCsGm2D6Ql8vsPS5VN8z8p7nxikEJ/Kv++PkxsUcT5/0ERinI6DseC9vg
 /URNq/uN+zRac9sMZagm7/IVNTQtfK4=
X-Authority-Analysis: v=2.4 cv=J4U/fwnS c=1 sm=1 tr=0 ts=6b2cc3b7 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=mjqgd6x8647PVcGtacEA:9
 a=QEXdDO2ut3YA:10 a=IoOABgeZipijB_acs4fv:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240027

This series enables Qualcomm DCP display support on the Maili MTP.
DCP firmware owns the display hardware; Linux accesses it through the
Qualcomm VirtIO host transport and the MSM DCP display driver.

Patch 1 enables the Novatek NT37802 panel driver as a module in arm64
defconfig. Patch 2 describes the DCP transport and firmware display
subsystem in maili.dtsi, then wires the Maili MTP panel to DCP
interface 1. It adds the panel supplies, reset GPIO, and pinctrl states.

Dependencies (in application order):
- VPU IOMMU iommu-ranges support (patch 4/13):
  <20260926-vpu_iommu_iova_handling-v5-4-0322ca5dc10c@oss.qualcomm.com>
- Qualcomm DCP DRM function driver (v4):
  <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
- Novatek NT37802 panel binding and driver (v2):
  <20261109-jshekhar-nt37802-v2-0-a8e9efdcabd7@oss.qualcomm.com>

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
Changes in v2:
- Adapt DT as per new design (from v4 DCP driver)

Link to v1: https://patch.msgid.link/20261126-b4-jshekhar-maili-dcp-enable-v1-0-b6cba1b9ed62@oss.qualcomm.com

To: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org

---
Jayant Shekhar (2):
      arm64: defconfig: Enable Novatek NT37802 panel
      arm64: dts: qcom: maili: Add DCP support

 arch/arm64/boot/dts/qcom/maili-mtp.dts | 130 +++++++++++++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/maili.dtsi    |  56 ++++++++++++++
 arch/arm64/configs/defconfig           |   1 +
 3 files changed, 187 insertions(+)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261126-b4-jshekhar-maili-dcp-enable-eb2ce69fcf55
prerequisite-patch-id: eecfd66a55b8f2b7b2fc7d76d815facca0489d00
prerequisite-message-id: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
prerequisite-patch-id: 08ffd8da137637eda4fa6d64a4a7fc5a24ea80a6
prerequisite-patch-id: 90c366a8c836eaef364385e48b1c6aea04e018f1
prerequisite-patch-id: c9ac35e09855efb26ae365ae6f914a2b9889611b
prerequisite-patch-id: f8ba8209c71597b55f5903168c5871256b6bfb4b
prerequisite-patch-id: 3263d4ca08492441a2f3c4b7d7724ae97535de29
prerequisite-patch-id: 54c7c8d04f11036d716ec23976e94f962d261750
prerequisite-patch-id: f6e5093f779820655cdcc0f8d5693c040873a823
prerequisite-patch-id: b953a903835aa938748c3e82fdf09685e5395d08
prerequisite-patch-id: 3781ec8f73d18aaf0bcada2e342ae451e16ba92f
prerequisite-patch-id: f795b46c3e85420649a5feb21c68802e688481ba
prerequisite-patch-id: 454946194f4e106d886519a2d5c58c8b11e9bbf2
prerequisite-patch-id: 8d018a2a4a2c2fd0a0989c0e43d02d40f736cc0b
prerequisite-patch-id: 15025d3b58e7f3b7a23533111eb26df3554e8c08
prerequisite-patch-id: 0f7ba84e1fc95da57aa9d15bf10030f0faef8d10
prerequisite-patch-id: 824412ddb416d43256347baa0dbd47ca8485f6e0
prerequisite-patch-id: 097f6129ac5933b9e22699e3698f89315279a21f
prerequisite-patch-id: 58da7873bb288df93ab9d6e8e9cb6e8e3d5c8ebd
prerequisite-patch-id: f05029b3917b8b1d22b353a1eecbeef2c3898347
prerequisite-patch-id: 55422bddd11f48b55d4d8659875a2fe510574a5a
prerequisite-patch-id: ab1785a727dd02b39afdedb0e0623e5c0c35f241
prerequisite-patch-id: 7af4537e38ad58e2a78a9506c496205dff05b74a
prerequisite-patch-id: 22051f0c24b9eb0945398648edaf3482365a0933
prerequisite-patch-id: a036601e6280e82b4d8f1ba0afdbf04285e76f73
prerequisite-patch-id: 529aec287f758d98fdc7760353a50297b737e87f
prerequisite-patch-id: d91efded22f868b93ee8f56a04be04e3189a377c
prerequisite-message-id: <20261109-jshekhar-nt37802-v2-0-a8e9efdcabd7@oss.qualcomm.com>
prerequisite-patch-id: 3e049a8a6ef8ba6dd748d88d60c5c76dda51e308
prerequisite-patch-id: 4b91b15bbaf8654013056643d40fdf40bfa043d4

Best regards,
--  
Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

