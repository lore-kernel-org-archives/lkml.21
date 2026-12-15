Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341591;
	b=q9GUvTrVGGAsiZfPcmJ6rZ8NTDPc915Nz+wv4OesN/gN64Ky9igaPF6/Y5iMMpv7nipd
	 lix5JR0M3dVFt9KLPNlCYKLemHbom8UFfbH727ijdyCCkgS9yM4zIotyd9zJWssP2ZNyw
	 9wuRZztXBJgvM0EGbZlTWeiZO48G+uNwdcjrg4VVBfrMoBCOugslhaxi5cWV9KfMalT3z
	 XFvgVR61ynYRM6Q5PUO+YrqRFR000T3hc/iXl+aPSuR7fsxzNusls2t0/UJDkjLOZpRPA
	 KBJzKc9woSZoCNe/+Hb/6FFUY7QDujoWGidBWq5nU0VtX2UUmBVtSdhnghhtEjL1q1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341591;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WNGhJwF83wiKtiwz2DCk+P6LkhTto9wZlInELenpmfc=;
	b=YW2VoSV9fYV6obcJOv1S7XaefmcvH+1wr+HCcdOZEuiNficIX/xc13kIvj2jTI9UCqVs
	 z3Ym2FoQo/rm3TWQNuRhE7zX+v+z2a5aIPL2S8Y8hz/oCe4hvW7uRDTqb3NO/aoXgp6mU
	 N5vdqqMOKxlCSibuFt9vjq5bT7FS+USC9LmVtPbbJRYrohcvl0RML2N65Ig+A4IDHC2z0
	 F7jGzz/A8Hkh7KpVbRFwakYPTk+r6zbr+n73kHOM9Z/2Vo2mTI1uV5Wn1FSzUFwnHuMUz
	 393w2ZoL/w2Egndpo2W2j1dXSCrXBihEVnZJ9rzse64Aj9MebgMHOaLh7eK1Ggn476A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ef0l1v4G;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jol6HKTV;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46AFB606A327
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:33:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46AFB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ef0l1v4G;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jol6HKTV
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1SWO065246
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:33:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WNGhJwF83wiKtiwz2DCk+P6LkhTto9wZlInELenpmfc=; b=ef0l1v4GDq1Ieta/
	CVmMl96kAV4gsjcN9wCT/gIdA8C10Cxr4FZ35IYzOM6W8osBnlNb7gffsQeupINI
	uDPg9ZfxGrVen2F5UnFKqgzMuN0Xw93rW00DYCgRTF0yFRB3EBPocdv5tqclGMWh
	SPIbPsLFew9rNdwCYt2xblbAjSOgg3q2Jb8XzeGNn7ULsbwe2Uj+s71DVXlq8NWj
	/ejSMhcyklRMG8rkf3IpDElxNJZ/3l0fsQcXlbIIC3Or/nl4j5AYO95P+++rml3E
	w7WCJ+DFnJNllxrl+IMXK1YeOzkyukvnsBkFhaBtE5VG3E59CLAXLZGIVG9yVJuv
	oyRlvw==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd52h1g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:33:10 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e0f756c8d0so674781b3a.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:33:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797341589; x=1797946389; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WNGhJwF83wiKtiwz2DCk+P6LkhTto9wZlInELenpmfc=;
        b=jol6HKTVe9mVBBfA7TZpbdfwmmSCrPlwvH1i0xAkSHFOU9hlPUuQPWj5Xb/D80YC5y
         wocXV1hGC338oLtUvt6wZ6+c77wQ34ijf0JaV/gLFV4xIXMyV+zgBsv5zay637TgCBMm
         badn1jIFswux1m6XqO6NwAAFTtR4TAuJL8pQg2rD/8EcCqyATLVkO6GdqzAfUA/PxYWn
         ohoMwbvM+sGw7090I4L3ftY11u44V6KNKPQLyaUND5FByWLXxfmkrTRPhn0hWsYqsfwM
         DDWCVCkzogJiGfYPcQ94cRXvqbIAD0tdpPDszJdHHoYTSYoQAr4fIwNXqbtZTQ5R4IRy
         DLkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341589; x=1797946389;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WNGhJwF83wiKtiwz2DCk+P6LkhTto9wZlInELenpmfc=;
        b=gEA7DdQMSyXb9+U6Q4eZX/WmpqLZFzYVFCaPePrJB+thgmBd0ZNIH/cGxp9wsNbSvf
         ZIyFiynm76pUpcGxgme/g6Hw7fd4yaKQpiPTBvmJXsxREXeToX/CpIbjLgenOp4L6EsW
         ChlEI2neIEnv8A5Zl3GvvxrJlPo6UHPcYny9ONgFI551+dxdYSG1Tgv7YO31sWtya3zs
         7/joIDDYRg4tB5hRwxyUkza3iyNMnK5vpyKVHrR2+i7WWYzmvSFvIyxgrJ8SuViOqnaM
         ZJV+auPSLFEE31ObSR77ib8KfUYb0oEuMAAy3+1KP2G+kB8dbGagW0gMPD34HadZN1sV
         kGGQ==
X-Forwarded-Encrypted: i=1; AL+hErH36+Pnex3LeKmk1DTzmJEy/Ccjrk/Fr3YlKhsTF0KEIeDbNniYbgp7cvnuOub4OK3BrkWaDSQD/6NhePU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGubtWnwp0/hUOIqWA2tjoJ18TJfxkFKFuns3sxCI7uVmD9amKV
	ZNGGwIw4OyjTYvDfsfJ7UClf3qhMcQ6nZC5is4LwQNWbB7UZscJiYvcdHyFpx+UqWTw9KSvfbQf
	RKIQnkb4zWyUObgez5Y+kb+G6qV4zDJPHKD2TSEX+bPrhf9iIx7bRwkrfEk9IsP6zPS8=
X-Gm-Gg: AZFdTZcvSJjfTw9j4Oyz7JnyDy32iZ3S3X1ReR6w7Qv7TZ9osRVW2U0tQy+MsuQanWF
	asA930wYpKNTHsg8vOxlZVP6PfVt0TSWcvulNKuh5F1tQAvRRowYY+2nNKOlDcvbGcoaH1CKLeu
	58RShPQ9cfMY+wxpYkUN7nMvLuFPfUuCJT9AMdbSZkeIrhrJ3ChQC/yMPfIrJpBli0abjFzD8V4
	BaXRfvkUQBag7XLOEzS35OPmwc7SxPGnh/UpQwrxjhawwKCxn1r/75UhVXBSYnIRZaZOm+4z0dm
	6xa/TdgIXFluctGd05iCuL36So02zI3Tfoy59RMuTqFB+xu0xPaF+F8wKyN9+EOpWYWOs9vhcGX
	2lror28YOzqiU5NO37Og6MWVZuAMM5gnx4eBm1S/BUSVO8/LmUfv7+9mRHbuyhriiQ5/yyoLDww
	==
X-Received: by 2002:a05:6a00:414c:b0:8e0:e24c:85a9 with SMTP id d2e1a72fcca58-8ef3c885c04mr1431020b3a.14.1797341589139;
        Tue, 15 Dec 2026 05:33:09 -0800 (PST)
X-Received: by 2002:a05:6a00:414c:b0:8e0:e24c:85a9 with SMTP id d2e1a72fcca58-8ef3c885c04mr1430990b3a.14.1797341588577;
        Tue, 15 Dec 2026 05:33:08 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703697sm2297559b3a.13.2026.12.15.05.32.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:33:08 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:00:29 +0530
Subject: [PATCH v2 04/17] drm/msm/a6xx: Reject malformed GBX RPMH tables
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
Message-Id: <20261215-hawi-gpu-v2-4-25da554ab8bb@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797341542; l=1132;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=JqXdjts41U3Uy+o8n1gMWUnuurat7xiBwqAmR+nhGNI=;
 b=AM1OJsKvkCPVnw5WPhXowl1arFDlDW8N3GdmQ8hWnpp/lej1OWUrg5sMa987SR4fSEXnNhACe
 SHSzzp/eESmCAnkOtRjIEIq1GQ0QWy7qAd5/Wh4SfIhluD5TAInHr2n
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b214196 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=yqKxnA4B9vU82hv16OoA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfXxuuEvvG1iZTO
 JP+M5cALm69QqGlS02X+ubbR4MRzmnTyVIYNCrkNFZNNc0s0I/b/GiPspuSFwa+Bl0wgKiJIy4o
 +m8d/sTDonCSyPovStfopf5ekr4MKhoNUJBnHnUwg4BrvASOA/Rz1ym1NRNuZTH7pYTjHvaEy/4
 Xk4jeM2kasdzmziuzui/QOz1XiUc4dxG4TdMhwem5mHTE5iSOmUCaJ9sVacUaYBRid+zANy5hgV
 ueyvapTLoHygHm6IOHWXIuK0RXe5sexd1FKYW6KMG4j1f+E1dipTnXuiFcEwAT32E0B6Ub0LK8b
 Uz9k2msTtw9cDo3v5KjTzVBlDX44kCjVNt3vX1auUGEviWaQ74BWQUZZZ2rsbcmQxlH1WcdxQEG
 Oodss07ThUnFE09yDd9ylo+kJw7tfcboxTEW4b2/EE0wY7Zl/lTmTUfJZbWWnRP9oj0fDvck8en
 UlgszHHRHrUq/yiXfLw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX7Nd7k3RbbEgP
 f3CB044+C8wFsTol4w3qLPf9aNM46F+R9P5tMGSr6QnmDSFBwRGNGkV5wQ6Xw+EqhLrxAgK9o4J
 Gj9kRmvesyAxopRoCljBrEMZTnvuFYE=
X-Proofpoint-ORIG-GUID: lFpr9ZgMCpovRGE5lRkkkDHU782CIjiS
X-Proofpoint-GUID: lFpr9ZgMCpovRGE5lRkkkDHU782CIjiS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150053

An error reading gbx.lvl currently disables BX voting silently which can
lead to hard to root cause issues. So, skip BX voting only in case of
-ENODEV. Log and propagate all other errors.

Fixes: 020b8eaa1db8 ("drm/msm/a6xx: Add BX rail support to GMU dependency votes")
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
index 48f61b62b58a..868026558112 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
@@ -1846,8 +1846,11 @@ static int a6xx_gmu_rpmh_dep_votes_init(struct device *dev, u32 *votes,
 	 * are needed as well.
 	 */
 	gbx = a6xx_gmu_rpmh_read_arc("gbx.lvl", &gbx_count);
-	if (IS_ERR(gbx)) {
+	if (gbx == ERR_PTR(-ENODEV)) {
 		gbx = NULL;
+	} else if (IS_ERR(gbx)) {
+		dev_err(dev, "Failed to read gbx.lvl: %pe\n", gbx);
+		return PTR_ERR(gbx);
 	} else {
 		gx = a6xx_gmu_rpmh_read_arc("gfx.lvl", &gx_count);
 		if (IS_ERR(gx))

-- 
2.55.0

