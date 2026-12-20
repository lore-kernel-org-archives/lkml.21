Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797773907;
	b=jImY20Xrgs3VFdCcPnCYHYMsodkQKv3/GJgnoDKZ/2AonYdcjecZ15g0BEz9+2M97yRh
	 r+noDNbZuz1Tp76StYP/9SCNypEvZ4nl9dJCRkQmWvl17FVrt2OkyS76whbdb0t28XmLk
	 ESrZ3SUqCZQHcxt0040NGzAgbLvCf9GeZZXZuHP5mH1hMWJH/t4XCOeIlGp+If3a6B0HV
	 OrbzBmr1tGHdxOkJJ8k+9cgJpMPO1IdMksMFeKrtkllOyM7viXoyGtmv2/mwctizujTGA
	 I0nWfypRL1RK+zWHjg4I6vrnql+PWM4AIt+6foe/LclRhTPKXVndiil7sko7uMaf6UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797773907;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=e7dVAbtfpoyPcmHW83XGr74RkY+h3/LEwX6a5gBfsLw=;
	b=iRbnFC6VOo3ziect9lzwrpy0P/+GZ2LPzCwBq9HrtFpi2gNNcAXOfIiSvT3hRyFeQxea
	 XEZsCORvk7m2tEe67pJP2EX8+5qA9//r21/P6ncTqHFPMW5tNdgY9UpC5io6v5IpjiXkl
	 uA0T410Ae+Vp0UMjJNrexat7IxJoVr+Mq4XSTOFufPmhYGk6TIUEAA+iuPaovK/CTxKy8
	 hxxLSjU10nHmRsEJI0QYmTCAlZlh5uHV0KTguXAmx9znW/I/sJAHbO9/5aIYaR3jhM4uN
	 9mJRvDRrsxwmpogB7AinupJdsOYPD3JxVzxlbQ09st5MOiVxc1Tc+0NnXDWUuanLkfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PBykhruU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Sh6QRQ4U;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E335A606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:38:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E335A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PBykhruU;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Sh6QRQ4U
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK9oun94140708
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:38:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=e7dVAbtfpoyPcmHW83XGr7
	4RkY+h3/LEwX6a5gBfsLw=; b=PBykhruUjkoxLXhGPRaG3npAA4SsEYoetPhLtn
	DEZQ5Ns84y/43q5oXaWAoX7VEV9pPLK9Nmk1XYAWV1tiZWFm2mV7yjhOSC/z58ZO
	0lvMvAyK5kuDR4VNrONxKHoxZwpS21uhzcuhReTjUHdu+7KxcGYtQd3OnNQmS1Cf
	4CIbkXAs7uvWl0zZKpqwRYY97iMP7IfoYTe+9Wz5bYFzBAdvyWYsMP01ReTIcqF2
	rsH8neXz7jJDzjbMb021vzqGThVK4T2g2eJbOvjU6GeWnBEPb11kucch2DhB+xNI
	Ws6RXlNAJ3ItzIGDGLkQQBDPThQwF7EGJu3BI4SjWlTbLLLg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnfmeuj86-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:38:25 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b9b67a813aso1107386a91.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 05:38:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797773905; x=1798378705; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=e7dVAbtfpoyPcmHW83XGr74RkY+h3/LEwX6a5gBfsLw=;
        b=Sh6QRQ4UA+0Dpgz5FOYKJLMl+88UVf/3PEfAQlZ1RqqTr7Z+/rE9mDiP54uE6SunbL
         6A74RbwRgVBBXKFom2Eo4OUC3GmW08snov1tA0SlS9xgK6bfDDFY3MDfX+sNf7PIeQcg
         zQkKm0ejosBhY1/svdJHwo9sHuv1geHDW/tBhT7DdSvbiBfepoWIkRbcIHIyFk6O1sYQ
         /r9c0+e5mKcGtjaAme/KenQlSgpTMltCWQto9XxVu9mJ9EIXEU44T2iWRY7wgyxmPMO4
         IHrDN5yAGuALHO+PBASGYXGGRupu/ZQQcONjCTcro8aySdAP1JTuxCUjksY87ADOOxoY
         MNVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797773905; x=1798378705;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=e7dVAbtfpoyPcmHW83XGr74RkY+h3/LEwX6a5gBfsLw=;
        b=XWsR57AFq3tg5u1FiL7rp/dCQMZPd61J2DLwQ418ZKc0K5bivY3uMAKX6uX0j2PmTA
         Dr+ga2LbfIkaVTRsperTrmae6gchQZ+5ZCzVLmlrOzzdxwS02yiGt7Hq/bNcPaMxIZ5e
         +fEzdQ38kKz34iey7vfPRwVAGHOCrJFpmmEWwAv9wAYUTM83SwRqW1Az3c0U5H6Ye+65
         PLscumy0eUUJ1b2jx5orV9hDgtKKH4bLyR8oSW8G9/c/25zN9ytXjMv2EK3tsKhKuDVY
         KmPNSI9XqWVJJpJ/xZ0zCUHoLA7m1f/MzQlDkgxP3gELE+C8tIIcCpzpWkpxKntLe7rS
         TzoA==
X-Forwarded-Encrypted: i=1; AL+hErHTbsie7KKAt9dC+m5fHRZyGZu5JCjTd0e2SwMNaPX7RolST2lSWRBc3xzu4meeoQ2MJHlMHaXVUmhd290=@vger.kernel.org
X-Gm-Message-State: AB4q+uHwyfxj8de6ktuFovqClVR0kNFiXXFAIBfWjR0pESjQ1ukvytgn
	XyflwQ9bU3C4pTkZxdnHreNnTMCFVmFopW1pNiRznM2j2fdCNSHE32VVMMuWWCXXB7iuaeWFpsv
	UYq6PsGeTTjQgGGQmXM6cKTJqEMA1IOoflbREvy4FTbPzIxvDG6ymAEc4egT3e/En4RXNlx9NmJ
	8=
X-Gm-Gg: AZFdTZdrxzvn7nBFPC1iXgRkkid74khfQqAFzjNRFDIEIY9SXvYzXgrhF0X6hb78aj+
	PsrMue4veozU+fSc8V2q4vxiwbPywo3FAfwns7YLUpMVZQxoE7a8quAJz4jX+299S38VRWSJOHJ
	zPE04ZuDtQjvKP1+QMuyAk0VxZvP9xkIxFAcjXAOYYLSeQWjxMa7i5EVH5PKGBZrfuDpGYVOZal
	vi8ZyH4qei2iwH2pvpCURY46GB2TyxNZpVmHnd8Al6d6NcZbfSKsJlJqcX42aZ0oKSTqMPqFCzt
	SGhRQi0sKl69WFfuVU9DyJW4YvCWQ1DTN0g9Xo7xD2hArJd0KFzuH3kMFX4mUBtOxxiybMnWVFw
	lgF/2DYxHaZ9zB2F51ir/Wetmw2TxTSbJuXwWJAOLVS/5b4yMeDebzHCeK9C73mh/ptPN2SbY7J
	NI9xttlE4GJMm9qozrua99
X-Received: by 2002:a17:90b:3d91:b0:3b9:7cd6:c9ca with SMTP id 98e67ed59e1d1-3b9b423fe2cmr3389763a91.37.1797773905084;
        Sun, 20 Dec 2026 05:38:25 -0800 (PST)
X-Received: by 2002:a17:90b:3d91:b0:3b9:7cd6:c9ca with SMTP id 98e67ed59e1d1-3b9b423fe2cmr3389741a91.37.1797773904535;
        Sun, 20 Dec 2026 05:38:24 -0800 (PST)
Received: from hu-bkalkond-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm2508152a91.8.2026.12.20.05.38.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:38:24 -0800 (PST)
From: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Subject: [PATCH v2 00/15] drm/msm/dp: add DSC support for SST and MST
Date: Sun, 20 Dec 2026 19:08:11 +0530
Message-Id: <20261220-dp-dsc-v2-mst-v10-v2-0-2b43ad5759f6@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAETaJ2sC/12SW24bMQxFt2LMdxWQ1NsoiuyjCApKouJp40esi
 dEiyN7LsVEUzp9I3EteSed9GnKeZUzbzft0lss85uNBC/qymeqOD89i5qb1REABCbNpJ9NGNRc
 y+7GYC4KpHbm5lmLqdVLf6Sx9/n2d+f3pVo+38lPqsg5aFbt5LMfzn+vSC666CUN0LieKzgTQo
 Wie58UMOTQje55fzOvbXH/82o1Zdo/reT7Uh3rcT08ftxVn0e6Yl9ve6cRL3Wn27cYmAt8I0Fr
 rM0Hr1tlKDjoD94qx5BRjsNfo/10+ie/WN+cIHJakJbUkNrMPjsFbhp4z3LtyClAy14JUsFLwJ
 E5yd9rOITFVtjZg/+TyVgUSssecekzeAUaNF7uzkYrmtb6XQJ9cVRN5ZIje2x5bRYgQLGMrUrE
 59Jhcz7Hcu5ILXEJ2MfsaViXZhq260CJ7C6rvPrvS712kF07MSQWAoTtyRVdUxsy5EEimrgCUc
 O+KQRildifYkq1C4qMFZhukITtPrqMXf3XtZQy+0rbdfL3BBkkR26/A/SMNDJFGhdD14vXxOMb
 D6xu/KAb7lYVv66DCQ8zamRfNnYsU0p9QQjkSxJCpUAu5V59abeibvoZkpejjL53kZWALAwAA
X-Change-ID: 20261219-dp-dsc-v2-mst-v10-cf1ad4d878fc
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Kuogee Hsieh <quic_khsieh@quicinc.com>
Cc: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797773899; l=8409;
 i=balaji.kalkonda@oss.qualcomm.com; s=20261001; h=from:subject:message-id;
 bh=i02GYzfrfZCgYy3NNVcQrufaqnyda2/YCXXiJiFlPXI=;
 b=ynCPUiEn0QnO5IrR8AE7nrWrpA6LpksRrdkby8cHwoLAccEwYhNvzNcKZDv7VxV2HPdDUcNvV
 nVvSs0TBmLxCFUPC+5hqgSqjiGEKxR8+9gT1mKmS+vWCJVbAp9PSc3T
X-Developer-Key: i=balaji.kalkonda@oss.qualcomm.com; a=ed25519;
 pk=U+unGox551qPLS2mzIlN+b5cHksxTMGPnDwePd6KEnI=
X-Proofpoint-GUID: 4-YFc8QFNGh8jSD1TXxSMCsZwXEGnvO5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfX2hu4jSZI0L0Y
 2RanJ07/OJs3KctbON1hJ2l+3ssKhwg5lTPlbky5a1OJpM/T4f36y9FUjRNu7KeF3nuf1RWWMPK
 hq2fQZ+PbglsvFn0O9k19HazqmJL+UFd9Rwr0cFBfWOdrx+OE+2e+UDc3W63MTzOW3RCeXTgaS7
 Pp3RJnkm3DWLM+DEU1L6mXIlX+y3Nv8+hU9F2ZkjHh6SwVMvccw4WbAHKvZPzp+rQ7wMHRygRTs
 KQNvl0J+Jlkg8ophdloHeajlFY6D6GmIXEgejR26votWNy2qXFC2PunMYneXOXPRp6NmuemXv4r
 llNTc5MLA722MDf2BYKcvAbesx0yC38AifGkKHdU2YkIoFbkEBDsD2+AZjm2oa/+CeSDfReYt1v
 3SHgTTWc58SwMVrH35G52a2a2N++uU7nn/x9KA5WVpNMvBMOyqRw9S/SWmn/HIbA0PKmvv5QTrG
 P0P6f8FUJBOwhYO2XrA==
X-Authority-Analysis: v=2.4 cv=V9noQuni c=1 sm=1 tr=0 ts=6b27da51 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=bC-a23v3AAAA:8 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=tVI0ZWmoAAAA:8 a=e5mUnYsNAAAA:8 a=-7l4IB8aI9-8JpR1gp4A:9
 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22 a=FO4_E8m0qiDe52t0p3_H:22
 a=TjNXssC_j7lpFel5tvFf:22 a=-BPWgnxRz2uhmvdm1NTO:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-ORIG-GUID: 4-YFc8QFNGh8jSD1TXxSMCsZwXEGnvO5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfX2gm88I4cUnv/
 gxvuCQqb2FSiyD+fgLc+HLqQz47mrm1Y76x/woP6roQvqnnIXuV42GE5OrpFo0RPP21f9njo9fy
 rH1UnqN4ECeaLgdR6O5Qk8ah7MBqcNA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612200040

Display Stream Compression (DSC) is required for DP modes whose
uncompressed bandwidth exceeds the physical link capacity. MSM DP does
not carry a validated DSC configuration from mode selection through DPU
resource allocation and DP stream programming, and cannot use DSC for MST
payloads.

Add a caller-owned DSC mode representation built from DPU source limits,
sink DPCD capabilities, FEC overhead, slice constraints and available link
bandwidth. Use it to program PPS, data transfer offset, transfer units and
DPU compressed interface timing while preserving uncompressed mode
selection when the mode already fits.

Extend MST atomic allocation to evaluate compressed payload candidates
across the topology, including source encoder, endpoint, branch
decompressor, throughput and downstream-link constraints. Sequence
decompression through stream enable callbacks, keep shared FEC active for
the MST topology, and clear branch state before AUX teardown.

The series is based on linux-next-20261204 and depends on the listed HPD
v8 prerequisite patches and MSM DP MST v10. The MSM DRM changes have been
build-tested for arm64.

Signed-off-by: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
---
Changes in v2:
- Rebase the series onto linux-next-20261204 with the HPD v8 and MSM DP
  MST v10 series as prerequisites.
- Drop the obsolete DSI compression exports, private DPU DSC helper
  implementation, DSC engine additions, and SC7280 catalog changes from
  v1. Use the DSC infrastructure already present in the current kernel.
- Split sink FEC and DSC capability discovery into separate changes.
- Select DSC configurations using both source and sink limits and build
  compressed mode candidates during atomic modeset validation.
- Program PPS, data-transfer offset, compressed transport bytes, and DPU
  interface timing using the selected DSC configuration.
- Derive DPU DSC state from the atomic commit and flush the required DSC
  peripherals for each frame commit.
- Add DSC support for MST streams, including payload bandwidth,
  decompressor allocation, stream enable callbacks, and teardown.
- Sequence FEC and DSC explicitly during stream startup, shutdown, and
  link maintenance.
- Start FEC before the strict video-ready wait only for DSC or MST FEC
  streams, while preserving video-ready timeout handling.
- Split SST and MST DSC enablement so the existing SST connector paths
  remain unchanged.
- Link to v1: https://patch.msgid.link/1674498274-6010-1-git-send-email-quic_khsieh@quicinc.com

To: Rob Clark <robin.clark@oss.qualcomm.com>
To: Dmitry Baryshkov <lumag@kernel.org>
To: Abhinav Kumar <abhinav.kumar@linux.dev>
To: Jessica Zhang <jesszhan0024@gmail.com>
To: Sean Paul <sean@poorly.run>
To: Marijn Suijten <marijn.suijten@somainline.org>
To: David Airlie <airlied@gmail.com>
To: Simona Vetter <simona@ffwll.ch>
To: Mahadevan P <mahadevan.p@oss.qualcomm.com>
To: Kuogee Hsieh <quic_khsieh@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org
Cc: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org
Cc: linux-kernel@vger.kernel.org

---
Balaji Kalkonda (12):
      drm/msm/dp: calculate DSC candidates within source and sink limits
      drm/msm/dp: program the DSC PPS and data transfer offset
      drm/msm/dp: use DSC transport bytes in the TU calculation
      drm/msm: pass DP DSC capabilities from DPU to DP
      drm/msm/dp: build DSC mode candidates
      drm/msm/dpu: derive DP DSC state from the atomic commit
      drm/msm/dpu: program DP DSC compressed interface timing
      drm/msm/dp: sequence FEC and DSC with stream startup and teardown
      drm/msm/dpu: flush DP DSC peripherals at each frame commit
      drm/msm/dp: enable DSC for MST streams
      drm/msm/dp: sequence MST DSC with enable callbacks
      drm/msm/dp: clear MST DSC state before AUX teardown

Kuogee Hsieh (3):
      drm/msm/dp: add configure mainlink_levels base on lane number
      drm/msm/dp: read the sink FEC capability
      drm/msm/dp: cache the sink DSC capability block

 drivers/gpu/drm/msm/Kconfig                        |   1 +
 drivers/gpu/drm/msm/Makefile                       |   1 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c        |  61 +-
 drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys.h   |   1 +
 .../gpu/drm/msm/disp/dpu1/dpu_encoder_phys_vid.c   |  12 +-
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.h     |   3 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_intf.c        |  12 +-
 drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c            |   3 +
 drivers/gpu/drm/msm/dp/dp_ctrl.c                   | 220 +++++-
 drivers/gpu/drm/msm/dp/dp_ctrl.h                   |   2 +
 drivers/gpu/drm/msm/dp/dp_display.c                | 316 ++++++++-
 drivers/gpu/drm/msm/dp/dp_display.h                |  26 +
 drivers/gpu/drm/msm/dp/dp_drm.c                    |  52 +-
 drivers/gpu/drm/msm/dp/dp_dsc.c                    | 240 +++++++
 drivers/gpu/drm/msm/dp/dp_dsc.h                    |  31 +
 drivers/gpu/drm/msm/dp/dp_mst_drm.c                | 767 +++++++++++++++++++--
 drivers/gpu/drm/msm/dp/dp_mst_drm.h                |   5 +
 drivers/gpu/drm/msm/dp/dp_panel.c                  | 156 ++++-
 drivers/gpu/drm/msm/dp/dp_panel.h                  |  15 +-
 drivers/gpu/drm/msm/dp/dp_reg.h                    |  29 +
 drivers/gpu/drm/msm/dp/dp_utils.c                  |  28 +-
 drivers/gpu/drm/msm/dp/dp_utils.h                  |   1 +
 drivers/gpu/drm/msm/msm_drv.h                      |  30 +-
 23 files changed, 1900 insertions(+), 112 deletions(-)
---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261219-dp-dsc-v2-mst-v10-cf1ad4d878fc
prerequisite-patch-id: 38205d2013335920df343c240fa0afc17b987763
prerequisite-patch-id: 358e5f35d442041b88e52d8e39a564a053a0f990
prerequisite-patch-id: 9860b9acb12b1c2652e4e9f4860968a2ca3361f0
prerequisite-patch-id: 53486e695198f785401740f7f4372bdf335fb620
prerequisite-patch-id: c8e551a07553f7dc107063a1dbec1d415184f97b
prerequisite-patch-id: 846ab694795c6bec123d1dc46d7a53097bf594bf
prerequisite-patch-id: 2a058aa8309016f424b1d4ca19a9b20e92f4d8b6
prerequisite-patch-id: 76ea1ecf4e1d83ce2e5730aa36ed1a4524f15e56
prerequisite-message-id: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
prerequisite-patch-id: 812fa5530b955946702ada5017e5707c984b68d1
prerequisite-patch-id: b0ed971c8b0f44300646ed07d6f02f247d9af2c1
prerequisite-patch-id: 2d675a7515da435bc5962f183f14b8ff2a281645
prerequisite-patch-id: 4193036311671a86afab1e1248b607508638e9a2
prerequisite-patch-id: 7b63b75b9428c8c8d88df6aa6bfcbaa43a2fa14c
prerequisite-patch-id: 69d0a042e15a36549a4d45282774e7c854d4f3a0
prerequisite-patch-id: a0bbbbd3bb16983da4c0e096c9985faa484cd938
prerequisite-patch-id: ae5aecdc99ea99b30a26ca11765463f15b7bb9fe
prerequisite-patch-id: c5ade60a7bda866f7643935fdf83ad9a091b0c0f
prerequisite-patch-id: 186a1bcd20365cd78ca1b00e132662050e7999ee
prerequisite-patch-id: 96cf2fe907afbf396118af4ec76847d72686ecf5
prerequisite-patch-id: 0dafbb3dda5256f3eab3ce0d6d13f9b58071f019
prerequisite-patch-id: 82c5839fa68af23f081b8439fe9c848433f134fd
prerequisite-patch-id: 8d408748a3918d561d5c5797a8e1a37ab7dca783
prerequisite-patch-id: d769daede8b8101ce65e4d550198cb8c76f1d6a3
prerequisite-patch-id: 4235e4cbe6bfc14d281db2bc288edb59b53e2dfa
prerequisite-patch-id: eedde903ed52bfae8661095d97bd45a506b62dc0
prerequisite-patch-id: 473cff8bb66ff90b0a84bb60f5e5f84362eb8416
prerequisite-patch-id: 2b4aa132c8c4b313ea9385c55693856328a1a88c
prerequisite-patch-id: 81487e957944afd501b3f7bca8f7f3002da9411a
prerequisite-patch-id: bcf0e31b259eb11e09c7ebfe848bc9398f85e133
prerequisite-patch-id: 29db588897edee4fc8e8dedef67250d0a2958128
prerequisite-patch-id: c1562cb70c7b0b830604f293bfe4d4d7374371a9
prerequisite-patch-id: 9ed96d7a90770a01d34f79eac26c893d63f30621
prerequisite-patch-id: f5e4d1c002d9a732eb9165ccb9d86b25c85d22da
prerequisite-patch-id: 5724229b5c3cd84cd7632f7704c27a69ee913580
prerequisite-patch-id: fcd6ad48ce4b6e3cdaad2f15b18a344387bc8728
prerequisite-patch-id: 73859451242704eb45dc1f09117cc46c7cc9758d
prerequisite-patch-id: 3688a5297a1aa0bb28c3b7db2a3f3719c46814e5
prerequisite-patch-id: 6fca610008a7e5b099ee17498a7cbbcbf8e495f3
prerequisite-patch-id: 9cfc11b9b0a2255c76ee368496e5876272d6a2c3

Best regards,
--  
Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>

