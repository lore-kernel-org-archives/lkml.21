Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728105;
	b=o0o7tmi223/4SjkmTRh7O5o3moeNsqGudywITpKAN5J9iwU6iXHq9XL6ARDNRV2xf3D5
	 1vNKxiqltrb4cpy798zBToHfk2o8n0Lit8ZtQBnZ/mvXRb2yhLL8Hm/cT7zX2XCAPXOUh
	 oqplzzAvTJ+hn9xOFiZSk5KocQsTTIii2cCmx3wLp7OuTS1Ko2BiYoYEa9668zxsQ1yx7
	 ts7Yv2ex8Tf70Y+hNOPPWNhR4z5fuJs6XEVof5aaWS5IvTdwsNDnyiP4DctE3MAFS7MQ5
	 eWTAYbsmZCylpVwFNhtZ5+nuAulp+Mod/H7nmRlfJHiXWFf5tQpm9uZ1ottju21r1kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728105;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=7Zu74fqH/Z6nCSsqv6cSIPg2JjscwUiG6FhC/o9sL/o=;
	b=RWNixhmdYioKYWs9NGxoYMq9/rFUPrGgX1856DgiP9/p/XkMis5QQ4HPeCfTXAxp++71
	 uacThtrC42Bu5z0zckewVpcmfXu3s73s3VyAkxL9OJftr5RNTtlU4AXgv8gebgOtv7Cbz
	 XRTr0hDihdExUHXrPQEVOQnmbkoxGyM+kbi44Bwd4l1k/kbVbOxbc00MQo84hyglItY01
	 Pqod1ZyEpOULygpm+XcJ7rkRFrpT594G1rRwTnHbgiKoccvDUqNiBkWZx9O3x2CXHYy5P
	 /YzzLZ2QE9H/iIPcxkhNfXDh6Y14q4xGZWPK+PSdmyjCsxab3KhR20pxFfwuQ9NRlgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CaU5sbQx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KD5dCJMd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 321CE606A680
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:08:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 321CE606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CaU5sbQx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KD5dCJMd
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B87osjD2448658
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 11:08:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7Zu74fqH/Z6nCSsqv6cSIPg2JjscwUiG6FhC/o9sL/o=; b=CaU5sbQxPDbtu1cH
	2PjwOblDgRz/iYPfGS8YMq2GMXmCqc4Qtagf1G2d/VDTD3v6p1BgXm6dbKZXCiag
	TnSygtZ/G/g5EaR6gKccAPsOZZZfnB+V4AgYAFTtyN/zFo5mUHvQzfJEp+jCO7WX
	9RllAvqtEK9sAdpjFBeUfoe9V72TdqqplZIZkXyI2iEbi4Iugm/Q/F07nqDgWOV3
	fbELhh9qGLkyKkIPsHAVAlWJL2NjJGuw+FFW0Q1lsslB4pK0+B2/g3D1X6Tio3sL
	Suc2yDDMGI0of3HSOpN5sgQOLn6VeQBW6N9LIAJZy4CQ8Hgy/AwvtzndsRs7s88c
	9S9O+g==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedv68q6j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:08:24 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9495c71055bso154535285a.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:08:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796728103; x=1797332903; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7Zu74fqH/Z6nCSsqv6cSIPg2JjscwUiG6FhC/o9sL/o=;
        b=KD5dCJMdxAuitj8c348oWcKGGua7kQI/a+OTaK/wyPvQbmrOCGhy5T7418wxyAtMkZ
         KjUwqaAe8OHvVqqu05ckFGycCrbdYg4HTirDbJta+Hl+paoL5jG8s2lf0Rr+rRl0xiQO
         QVu5bsN7/g2E14BWRtywuIq961R3rKqq99djiOCTKPSPP17ABxj1BGyY55Vi99t2wsvy
         L5BckcclgUTAq7EZ3kVD9jAFNeamGQ+uEUhhvr0fm1igjO4Bwa/1+FZBIAG0dhePXZ1p
         huYssdz9fEDD7EdxY5/vj12vXbSJwlIF5krg3djXAbOzbNQCxWulBrgTviPbRZ+Ih6G0
         mFNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728103; x=1797332903;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7Zu74fqH/Z6nCSsqv6cSIPg2JjscwUiG6FhC/o9sL/o=;
        b=CcyeuvQjxz53oet0I4SBZbadvI18dopeGQ4AIUDVKk/R7xeNX3WDy51oDH67O7tK8o
         AtMn6vToe/knzhvJ1MDygFKvMC1J4Iqgl7cd63HCEsEk9WLW9kgeWmFpvEOjEyc5quLa
         LIRzwxiPskJhrZtznDq1nWvWiwjro5oyXAFSkPjY4mghkKdFf9ST8ONnRoawgrwIKjMR
         0LBRUWwQhvIgooBoxzDrTP3Heo0cyXSTXh0Tt9dCW6+LFUSD91/iDQB7aMY5wzNTmw14
         W7MmBFnBLv01QVavGPQyh10BdR7kz81e3yVVi/u1Hy+sTpKCDyek0RnI2ITgqHilJbWY
         KdaQ==
X-Forwarded-Encrypted: i=1; AL+hErGLaGQ+mFQJR+ex8GIgDPGuq+Cr3XVok6rAGnaiulIlozQsl3kKbwk+Ry2CSRTTFcVogGLOJod73Bz2EHs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/mu6Hj1B6k6g5fmmN2GRtp+BdWpn6bXA6kxVMyMZGpZVU8cVfN
	LMRG0Fk+988Ox7dsTRAVASrWcABcZrBdbw6fDkJQCks85BNTJMLva7RWpRJ/EXyIElANjUTT3Ur
	khyhaPnrjNTjAlJWNyV72+1+8NphdE/EGZNqWZlLPHjfGt920eGafXIANcLuVXRasfnuDbyKibW
	8=
X-Gm-Gg: AZFdTZcFymw4UNF/syJ50EWSdACXgZvXIiRRyFsM9laPZvlkecWZ6jafZ2FAr8YsfE7
	idpLH+hVXpFbqMEJ/UpoJ+tVMyE06gb+H5CXXmq2LccwVGGaq0DjCq9FxrNKi3Ti/ZqZEfpyP0m
	4Ilcz5rE9AI4l6E7IO3Z5GhVCMTxS1Ffqrz7kTiJoN0FesHIA1cus4OdhwHk4POt/Hdl23tMcj3
	O8LecbS60q5pH+opuZ6g6U1NruoqugfEbQ8RLZjNRmReFnNh+R4UfZfKKeV136XzdYSSHjJnlJ1
	ed3rqdA+bIX2NIjhE5Zx/XWUOAOB4LBV1gTpXFIt9oj9UYTwnFA6IBapgJJ4X5F8lWqdQcsTq9y
	OnjmL5Ij7g+zzoak9zpp+/IejfjkozZf4sMZyBk79kUTMhYJfdWvVQj790/JAQQq55wZWS7zyPa
	wBAceSAZj/ffTgwkT3McR2GXGFFlF0n+5Jb+eT
X-Received: by 2002:a05:620a:458d:b0:944:2e2e:69cc with SMTP id af79cd13be357-94a82dd3acamr2055986985a.49.1796728103242;
        Tue, 08 Dec 2026 03:08:23 -0800 (PST)
X-Received: by 2002:a05:620a:458d:b0:944:2e2e:69cc with SMTP id af79cd13be357-94a82dd3acamr2055982985a.49.1796728102733;
        Tue, 08 Dec 2026 03:08:22 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f47c80esm1157761685a.12.2026.12.08.03.08.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:08:22 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:05:55 +0800
Subject: [PATCH v10 31/31] drm/msm/dp: don't forward PLL_UNLOCK_DET to the
 AUX interrupt handler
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
Message-Id: <20261208-msm-dp-mst-v10-31-22c4606f51ac@oss.qualcomm.com>
References: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
In-Reply-To: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jessica Zhang <jesszhan0024@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        Yongxing Mou <yongxing.mou@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727933; l=2394;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=aWzyECg0qHT8tjW9mzR9b0yotRLh4bn8rwWh/jCQXTE=;
 b=nKrYQDVZzSLBaJT340wd8pzYVebObfjHQ5yAAkhGva1Eb6nXZgvqRFbRkzEtrWWFmBLsaqXI+
 aNBAIYW2z5PBjVhIRPjnGjaDGrZbT/DCJLHHsac4Ce9EokM4ZupZjY3
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Proofpoint-ORIG-GUID: 8-48UpIqTL5idpzr27SumduWzRnGs6GI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX0wRpnkcFe75u
 hpMnmd4hZJfDzTtx2V+48dKmCKTF5ROyOroTGzgm1SNaBuZV8mg/p5WujHi5z8mGLKlHeLYtklq
 cv04zsgjlV2CgReZ9goVjTiOq6dcjro=
X-Authority-Analysis: v=2.4 cv=afP0Dhot c=1 sm=1 tr=0 ts=6b17e528 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=M8gZ17ILSS2YGlsJmqwA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX2/MGlxeB8aSb
 UialGtm/Dx9//ca3F2FDPfa/nGthMqaRPev2ONkrWthXdDBuzA99DGMR1a06H6u+hFi9zUBTFpF
 /sb4+VwN3qI6xqP7rn5b9y5jSR41R5R5maOvXhYONcXKEXCmeHZ6v6cmSRij6jsC7sL3teM7XDY
 9poNAXu8+QCEgUqms08UD5ktfiIcYuok+NsIBtq8m5mJLSF0KfMhfglKRdWfGMTZ3kdlR6FhtbE
 9Mmm3X1XHfH4lciZSbb8HwAGwcxUxShq17sDwTLZAv3TquRwJkNEHAkFgC+E5wXH0hBhm9Il3u7
 y8ypG8RV95CdpHbR7n3UjmHLP8jJ8XK2rrIzPumxh0zKxz74bI/D3yFaxXYyeVRQDgcsX0NzFxc
 Q/YqjjmocOETCAduDzzEhR32AvsR4RTa6xr0tFA39TWsGbtJbMkQqDxXL2vfKAYrgxeGY8ROP7W
 LgogPmH3jeSJhPKNFQw==
X-Proofpoint-GUID: 8-48UpIqTL5idpzr27SumduWzRnGs6GI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 suspectscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 clxscore=1015 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080037

DP_INTERRUPT_STATUS is the "DP AUX/PLL related interrupt status"
register: besides the AUX/I2C completion and error sources it also
carries PLL_UNLOCK_DET_INT (bit 24), which the register description
defines as "PLL in DP PHY has unlocked", i.e. the PHY PLL that sources
the link clock. It is not an AUX transfer event.

The driver enables all sources in this register, but msm_dp_ctrl_isr()
hands the whole status word to msm_dp_aux_isr(). The AUX handler has
no case for the PLL bit, so when no transfer is in flight it reports:

  [drm:msm_dp_aux_isr [msm]] *ERROR* Unexpected DP AUX IRQ 0x01000000
  when not busy

This is the error already noted in commit b20566cdef05 ("drm/msm/dp:
Clean up handling of DP AUX interrupts"), which was left in place in
the hope that someone would track down where it comes from. It is
raised whenever the PHY is re-initialised while the link is down
(e.g. msm_dp_ctrl_reinit_phy() after msm_dp_ctrl_off_link()): the PLL
is not programmed at that point, so the lock detector reports an
unlock shortly after phy_init(). That is expected and harmless.

Handle PLL_UNLOCK_DET in the controller, which owns the PHY and link
clocks, and pass only the remaining AUX bits to msm_dp_aux_isr(). An
unlock while the link clocks are running does indicate a real link
clock problem, so warn (rate limited) in that case and only emit a
debug message when the link is off.

Fixes: b20566cdef05 ("drm/msm/dp: Clean up handling of DP AUX interrupts")
Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_ctrl.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
index 1989000592e1..30d3ed89fa0b 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
@@ -3049,6 +3049,18 @@ irqreturn_t msm_dp_ctrl_isr(struct msm_dp_ctrl *msm_dp_ctrl,
 
 	/* DP aux isr */
 	isr = msm_dp_ctrl_get_aux_interrupt(ctrl);
+
+	if (isr & DP_INTR_PLL_UNLOCKED) {
+		if (ctrl->link_clks_on)
+			dev_warn_ratelimited(ctrl->dev,
+					     "DP PHY PLL unlocked while link is active\n");
+		else
+			drm_dbg_dp(ctrl->drm_dev, "DP PHY PLL unlocked, link off\n");
+
+		isr &= ~DP_INTR_PLL_UNLOCKED;
+		ret = IRQ_HANDLED;
+	}
+
 	if (isr)
 		ret |= msm_dp_aux_isr(ctrl->aux, isr);
 

-- 
2.43.0

