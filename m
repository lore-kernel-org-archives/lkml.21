Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796887282;
	b=A2HrLDmQqpG1XSuAsukW/GyILJuK9R7FvehcCTkLyqkE8/DTGmG/iFUUVjWPEUEwfZyP
	 0le990tefCqrNAzBJJ4Bx+n+S6npvTcX961ZCDxfo5As+NK4LmSczd0L9V8VLuN2IyqnN
	 QBtiWTK+uGvWDxf2auwFZ7rX7O8WkmDZI8uDujL7sxYkPgluul6u8wNjeiDVNdl2o0TzH
	 oT7LZg0Ufd9ii5rQGRGccmnsfVYh/9bQFzDQtAyqYYd4jjS7NNGywxmngQX1BZTdsnfqy
	 bJt31xZw4qa7rAlzF4I4u+8p+kMpcYEpl/m7xInf6lMs7j8RT1QDkhI9Ff+gw75fpIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796887282;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Q5Q3hDVWI/+hl2ye5MBcNmryNwLL5CAbUvgikk3Bj24=;
	b=06aTXvFgQ5BiPagIfTCCGC3fqjQdd/SwFQsqsiLZ7HuHePbD0ad4d/oaI8+6WxTQJyoc
	 21MSnIFK3ZhSJA2fL2Y2RS4R9c4/incHD5TnOBxQ09g9HIoC2SPW4Bd6hrJzYECUpP1L8
	 yKq333V/UuYXE8IeOn5KHqPczrcccCYkqxU5cxEqltYKhQ0ysCi/I2q/lLzccxOhpe+0u
	 7Ox9ly+B4twgtLWD1WnCFAyGvH+3i5BZ2xA0tGIQXWNiKODRxCkhFqYsYLTqv78uESQOM
	 k8d6SBDdfYaA4DJ3QbmsvrFFob1Z9aS7gvNC6ddKBRib1JKtAi6EUu23GT8DVWFddNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KdDgGvGL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=abYXFM7x;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F0FE606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:21:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F0FE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KdDgGvGL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=abYXFM7x
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA6XZmZ2749078
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:21:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Q5Q3hDVWI/+hl2ye5MBcNm
	ryNwLL5CAbUvgikk3Bj24=; b=KdDgGvGLmEWuVT7hbcuYx0952Ztr1WfprNwkl2
	v9S1Kni648xH+Dla5j7qb2oRaj007PtU6onfLk86h0Ls8eGQbzNOfL9xYQhfq/en
	AyC6im7i0IdcK6alp2FBb3WsyiizvS6/ExJinYD9jcEafxMRVooXxd4vCNBgOUd9
	tpeKmMlA2CnwdnpJBkjHs6c9t/V/8BOPts2BSvYKFYi181fv/lZJcSlvOBXs4j/+
	tN1nRsgCOKBWtrLVrwDUY1DO+CaPkqIwr/GucKCQ1IquzBDx6iouwAEdshwctA5G
	QlB3wy7Edpi+V6u4dhiQyBSJjLaUIUMdILjxfgt+vXlsbMDQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb3bb1jm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:21:21 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b5dd3ea77eso1685949a91.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 23:21:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796887280; x=1797492080; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Q5Q3hDVWI/+hl2ye5MBcNmryNwLL5CAbUvgikk3Bj24=;
        b=abYXFM7xnBxeDDH9UBOroyW0p+M+cfb2pUcVAQbUDTg8xWE6nHvhuErnh7GnAC8tnZ
         E/iTeqYobSzVXUEV2G+2CWsyLCr/K0sFTxmtUB595aeqU/W1o24gfa4XfaqzCKW/8L8k
         xWxizhwr4Dr6yemF6qfIIEqYrubqIchMwCImPtx419xNN+KLsd/JYO2ICwpUVF+cjXyE
         qnmgf5vkOKup+XkXXYQXSDQkaR70UAwaZXXe+m6IfrMAa2C8XvQ3F1MHBnQakvKK8sH3
         VDOPL3t1jVm29IWhBf0z+2SH4AsJaqZgNbBXX+vJZwEAVDt+UEJSQ5mneIwDWFXLzHhJ
         +sBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796887280; x=1797492080;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Q5Q3hDVWI/+hl2ye5MBcNmryNwLL5CAbUvgikk3Bj24=;
        b=v8H/40yGtpnJP4FRWs9yAlVwK5pfR1Mb2Du5SeaqSiPY7mcTnDSGfNG47yLU4RlS2p
         gdcEZc0FVLlooWrgp8H+NNEdADDHiPc0q4vNWwJJFLFtumIw02orrq+wKRRgTjqD472t
         xnFIFOM2znvFrU+jXIDBmYkZtOaIZAAotv4s80pEpHkyTUFVdGeHUFfY2KRuLZTprKw3
         ugGlX2FV2+wXMdQbYd8sdIhN9TD3ikANRBV1i7S8QB7SYuhK0ig4wntP3aHsV5E9+i2E
         Jtx+uCv32RiUa3dP+Hlsquwj0hPvfaBF8k/SQGS1g3OUUocmSlyXdJ1nhJTJlWemjrcj
         2qNQ==
X-Gm-Message-State: AB4q+uGTUyT6Eq8kbYHYymiJxpsU3OsQFqibhwbas3FdjoQSBnTAqQBW
	6VxrMO4KdtJgfmelZhfb8jvrj5BPX83gkzUKRmt7mvoEFukHGWksrtqo4xSt3O0xHyaIZZUHhVd
	74iGrqyN+O/mPghG4oUc4EByEnea00lNUb/IycLwK87qFkMyk441zIr9RIZq8Sh7+6Xk=
X-Gm-Gg: AZFdTZeQM0H6+sP7YA7ePtTU1iSR2+epdejXmqD8vHIy8cILEvAAs347W5Fwa7saJVH
	wg+8lh002KZL0QRhDwakgbYe4nz29sNEbmnORrFey0fWpelfJiokNgK6yJB2v586Wi+IdFKxIqN
	vGtPssqXVGAalgNyoYNXjoxmziLpvIJux07L9QTYq6qwRaKIMUq1aE1Sw+JUqopYnBhuu7xBlkU
	Uso+JQsn5KKX3mnwpgw1ndZC1hgkYMeHpLyqxpbhsNPxB+BJBwmAu/UqPz1b/nZMzepxOAXCghr
	DfHxuhzE7sR2OwZ8LCX3sOGRbsrlpOnq0W8Dxur2Hc4T3jmwydewnIT4fGt4wCf9rGOLJeiDLD7
	wMyoxMYqJFawnTCjWW/06xjYeMv/7Te3vKOducRLKem3wsLBUdBarPxGN6PRF4d00xWD9vn2bUU
	iPwWb9cQ4fuVCkXWoF1KdXvcNI1zYw3qyh9idzQhxk1eb0q/aM74qu2K7RWeBT4TqQmW9H5w==
X-Received: by 2002:a17:90b:380d:b0:3b4:22d:e066 with SMTP id 98e67ed59e1d1-3b86f38687cmr4953198a91.5.1796887280482;
        Wed, 09 Dec 2026 23:21:20 -0800 (PST)
X-Received: by 2002:a17:90b:380d:b0:3b4:22d:e066 with SMTP id 98e67ed59e1d1-3b86f38687cmr4953180a91.5.1796887279987;
        Wed, 09 Dec 2026 23:21:19 -0800 (PST)
Received: from hu-pankpati-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a0543f16sm2059959a91.9.2026.12.09.23.21.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 23:21:19 -0800 (PST)
From: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 12:51:10 +0530
Subject: [PATCH] arm64: defconfig: Enable BINFMT_MISC as built-in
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
Message-Id: <20261210-enable_binfmt_misc-v1-1-f4f81c7db2e9@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAOVSGmsC/yXMQQqDMBBG4avIrA1kshDxKqVIEn/bkZqWjJaCe
 HdjXX6L9zZSZIFSV22U8RWVdyrguqL49OkBI0MxOesadmwNkg8v9EHSOC/9LBpNGDxzi8hNa6m
 En4xRfv/p7X5Z1zAhLueJ9v0Ay49PxXYAAAA=
X-Change-ID: 20261210-enable_binfmt_misc-bda118ec1680
To: andersson@kernel.org, linux-arm-msm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, Pankaj Patil <pankaj.patil@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796887277; l=896;
 i=pankaj.patil@oss.qualcomm.com; s=20251121; h=from:subject:message-id;
 bh=ogoA0Y2LQK4bAoUO/Alo3Oll7EjguOh3QTtaLTJnXlI=;
 b=0eH0VZXwyalFJ1BkAXWlZVvdF5TDNSngdrjK0x5na2ol1ScAZuYLnRleMuxv/zmRbxPOfv1Rm
 SJeXtTyT7z0Aj+BZrQ43Rprfn0VGu/wN5sPctEuRkVvpzsOKGkuUzuN
X-Developer-Key: i=pankaj.patil@oss.qualcomm.com; a=ed25519;
 pk=pWpEq/tlX6TaKH1UQolvxjRD+Vdib/sEkb8bH8AL6gc=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyOSBTYWx0ZWRfXyiPf5tTX3YnY
 6ZfSHK3ogWX1R7i+3Np2gemPhn6gPJReHzfTn4gtbPuWAxIPFRgF2q0VZmfpaoxq4nGQmAsml8g
 zaLL3hTesA0f7Kk+MTjeDQ47yPrEN3g=
X-Authority-Analysis: v=2.4 cv=WYSZ+EhX c=1 sm=1 tr=0 ts=6b1a52f1 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=DpqPDEqfASQdQw75iJAA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: cQ3LiLHjEtmU1Zw1ndbmmLvWdEvZBn3r
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyOSBTYWx0ZWRfXwll3mfa3H7v3
 0aBqN3/K9YMykNYEhdpHr6mkrJXz15scXZkuzJpOxJNFDUfwGDiIdQfGOwMa8nYYMLaU9idcdAq
 alb/Vy5S4J50JlvBNGZ/uc5AB8P2c8rE2Vwmu4oUEFntIgrFY9Wb5/sJkouxpSTTcRCmSl50C23
 62xjNxwBanwSddBRSYsSrsRzqTueyWac4B1U2ECCM7/YNTWCkg45h5Jnl22PC3HspP53IFarfSo
 1W5iLoQ0AEoBri6twiDYPA4T7Bb7oFKe1cMg1YoLrhgIbJmtLuz26EF8QafYXsq2F9w1LcBO1Ht
 eK/odFGfBc/jCp/XKvk52hrfxj183ieA8HBpbHsW3tHuwvjpnfNJ+49MMUzRLE1L4r0gv919Hni
 OEZjU98NnkKCInOxdapBc3JTsiHJbkLj+V+fsfIULmp7/nX21v+JtjTEEx8xhd9Skck7xt6nv5d
 FkX+GpvfoUsdLuK5QVw==
X-Proofpoint-ORIG-GUID: cQ3LiLHjEtmU1Zw1ndbmmLvWdEvZBn3r
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 suspectscore=0 lowpriorityscore=0
 impostorscore=0 adultscore=0 phishscore=0 priorityscore=1501 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100029

Mark binfmt_misc as y to enable plugging in of wrapper-driven binary
formats in kernel for arm64, E.g - cross-architecture dockers
This config is marked as y in x86 defconfig as well

Signed-off-by: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 815d609dcab7..06beb3641bdb 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -16,6 +16,7 @@ CONFIG_IKCONFIG=y
 CONFIG_IKCONFIG_PROC=y
 CONFIG_NUMA_BALANCING=y
 CONFIG_MEMCG=y
+CONFIG_BINFMT_MISC=y
 CONFIG_BLK_CGROUP=y
 CONFIG_CGROUP_PIDS=y
 CONFIG_CGROUP_FREEZER=y

---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20261210-enable_binfmt_misc-bda118ec1680

Best regards,
--  
Pankaj Patil <pankaj.patil@oss.qualcomm.com>

