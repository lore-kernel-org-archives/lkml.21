Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797126875;
	b=iNW471V6uFR3naWunoOQ1PMZ+kMuRWagIyF/Ip1KR4CN8iI8xWL/yDn0X3o7uYGZZWyD
	 o+l8eRmcp9/AFW99NM0c78YuRuJts2ztW740aVpF8JKGGJ1qBu1FkHiJZs35C6cG22fWZ
	 GF/Ofmtc5pOK/AdH7kltNdUU6uuTtjCt1eDp6+eyHpPkfqqYbUc9mTQaPlz5igDWBaA0W
	 OikwzYr1tC3WhX781m5WM2Q8xzaS3FUsjyK/Sjn48u2Z8jmc4EIiUAcjKseaK+++3f2zp
	 Oy/j6LKVNu8e1dyWWNpM+Uumhtmop9VMq9dWspYZUOoPPDkVtJlLkjcCt0gOR8FB2aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797126875;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MV5xyNW4W8Jh4Nd0BsOqKtudHQ99QZX2iOrU+jksJX4=;
	b=y0nsAqTVSo6QiOJ8VEGYAKn71owZx6rA5hRmVTqqOs1Z8FpmlzVssQ1mWsxFxO7RMGER
	 D0AfNGwmlWuNvSjNamAzbIwuTeaAIPva10HpE6U/+2OHM/Do08Ywkr17L/yTc6/mOuuJa
	 k/JMYgkyRg9k8iN1LoIHC317yS03ykaTng32ifeyHyStu/32HpKr26imsza34/vkwnfwD
	 Rp2fVBWCJeWDzBaTEesgMEeQSIES4+KUd8ONIQgLhTdiz1bbn1Ctgs6vEkaLPYvfN/2ho
	 Q0ABndSf+e4dtMsmuR4XOQ/Hus/TzP3zV0H/5LAf2aDVnYafWwOi7ga67wTvidcr3tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JyeWDxDW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="inzYPyA/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27B82606A68C
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 01:54:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27B82606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JyeWDxDW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=inzYPyA/
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaE4T2221844
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 01:54:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MV5xyNW4W8Jh4Nd0BsOqKtudHQ99QZX2iOrU+jksJX4=; b=JyeWDxDWlN37gQTi
	xw45XtHLPyulFSIi826ERXRy1BegpYs/FKQjUgTCtvAeoFKiVYSm2muuUS2xQuCK
	K2FA64I4CGvAph3K9IHcUHGPIMVaKuuxJNYcfm28gyWBFXmVtqMtasJ+2VKFmh/8
	1Omu3J+2DOxCiSS3Jnge6ZHIvqUqDawDGYCUEp45QCC4rqH3lpOG/RPuD5O3pCLH
	msvD1t0nKnEG4ihtSWrv55ZW/0fqymqDybNjTlY4670auarPWUok/DNQcQfIQ1tF
	hpnPjIRi3oWlMhzEcpms4IINR4xLP02/AsxbF/XuX4lguTys4ALBMPShcwxgKcVr
	C5ho+g==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfrhug9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 01:54:34 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55daa76673aso62734281cf.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 17:54:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797126873; x=1797731673; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MV5xyNW4W8Jh4Nd0BsOqKtudHQ99QZX2iOrU+jksJX4=;
        b=inzYPyA/1oMgUM89au5yqpRngVRe0I6bPNdg7ecFvbwUta5gNoZWGC8GI2vVVhRREx
         ESJ3iEQUm2qR9Rd4mP3zmR2I3dgRKBj/Y8Ayr38VlbQPKDiB6MyhrfiNz1dQMjvDZW4i
         qczWbULZd6WxcHSrM0oL/yL8wchhaUesyHgYy4pme1Y3Mcj7yH0Dh9TSJnE3klHue39m
         xx1OCarlf0Cu5ZkH5AIxu8S/WVaFkNbPQ7JRxSl6ywtKrsseqBxxedsc/SFmz+CY78Wa
         9v/GkGVlPz7Sn89MnNez5dIyZfn1v7T28HK1U1BVri4oPyUh/ekmACxZA/6X7UgJk9EQ
         dGlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797126873; x=1797731673;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MV5xyNW4W8Jh4Nd0BsOqKtudHQ99QZX2iOrU+jksJX4=;
        b=GFmH6sCFoaksrxD175CSVoZhZ2fFS0L3uQq+X5FGbYLm4ENBE9B+qPGDPo25TnFKf9
         HA3STmkdx3DHB6/lXl7dJ+jurfI4saoDbP4i44mSXhRAGdI5YiKzUjWfe3PSKbduk5Tz
         Av88HBpXaPIRGfDor9sS/3Y616VLeHHSf4K3f338gO0ZmXfAYKxuECgfGKpGkBs+R5If
         fvDqFeuKrgn1qw/SaovmspI3aV+lagw9wMQHNATRb82aJZOfjA+acMHBAAE1Qy5q6DeM
         ub17E8WwBu5sExYQw1P4/QOU3Na0XIXk0QDxHwmHmX5Dz8+PgYm4xJVGvSZxm+2W8aYU
         hxFw==
X-Forwarded-Encrypted: i=1; AL+hErEAZKYjcdPPUDFFT65gu9Y8mYHTfc0k8mzS2U2XjUn9v+hOTDCm2JWS8Wt5Vg2xE5R1JuMcvkSz6p2OIyM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/1qlIgKPD6nozizs2zbjtmhWRrK6QwoJIq090I1jFjf0XdJgc6
	J2agi5tB+BmJh1lNIP7A/0di06veFjpgiKK/Hnf4ELotXJ7cun1bpJFtqI4RqdhGWAKC2qbmdBB
	gSPNOjQpxLshHWyz9CDlCiS9BdYFChYoiWDKCGN6TCqyH5H9NHrhYX/M0/4VJ9thA0B4=
X-Gm-Gg: AZFdTZcaTzp4JbDZ392d96u7c6p/ApylM+f5YV/7lt9xdQqABYJ02feM7zBEJNwv3J6
	aZ4fG79AhF00YxbPtwyD9jhn5dV5C1E4AA5n6h4ep6ZuIH0Il8KETNiGZtLMIQZslIHAEZ0Nbme
	lCufUdo+eThGzC7AIr0o85BdmGzu1K9uyT17hQhbaDMU6esoFN32t7CqeEXcm4YY5B6y7F7cbBf
	YCjtgKT6mnMvcxJ7AJoiLBRgTPOBiUJzzbvcscA4NnrHnghLl00MZYpwWR09yTIcVtdroH5ps1a
	Dpmhbg0mG4c6QhkT/+NETFIVUuPVzEStPFr0Gc+RE3GhkgjP6HJVMy7OLA6DANipI1Q7btXn6vp
	o4zfDS/4fI1uBFKm/zd/JQkVC59U0XyuNU36LRgoQHW8XB6rqqHfR5cvcTEavPrCiOkpy7m5WxV
	RoLHqTv+AYXqEjHwebyN1IqCK9uYNXQJQmNk+Ljl5tJYMEm2suen5OYjt8C1CONQ==
X-Received: by 2002:a05:622a:164d:b0:55b:fd16:a2b0 with SMTP id d75a77b69052e-55ea9db587amr52408311cf.70.1797126873606;
        Sat, 12 Dec 2026 17:54:33 -0800 (PST)
X-Received: by 2002:a05:622a:164d:b0:55b:fd16:a2b0 with SMTP id d75a77b69052e-55ea9db587amr52408071cf.70.1797126873161;
        Sat, 12 Dec 2026 17:54:33 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51af89fccsm425242e87.17.2026.12.12.17.54.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:54:30 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 03:54:00 +0200
Subject: [PATCH v3 07/15] media: iris: support read-only controls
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
Message-Id: <20261213-iris-vp8-v3-7-5ad9bb1e08a8@oss.qualcomm.com>
References: <20261213-iris-vp8-v3-0-5ad9bb1e08a8@oss.qualcomm.com>
In-Reply-To: <20261213-iris-vp8-v3-0-5ad9bb1e08a8@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Gourav Kumar <gourav.kumar@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2327;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ke99eJjIGG9GCoYHQRkgxav+dIHvhAwNXHRO2eZs/CU=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrHfq38YPdLUNYIlrVqUlrD1O3iQ50ixsXRxLFN
 7mGML/OxXCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCax36twAKCRCLPIo+Aiko
 1eK+CACq122gVsyb9Wwi8HqCZiLY6C1pdfMon5k7Q1rbzOfeij1jk7jPCdWl2F6alPDUfpOZmQ3
 eOQgNLQcyiSNYcHF15DYqJZOJmon0podQJhRiSuYxABPS89nwVmLeV+0GDaFDopwTEtNteWB3fw
 054xlsBZj4VWAERR/XG53rCE86XnZ+NsLcpgXIWf/04lbBVmxsyDsaLB0Ka3ABlkwc+HKDbtFpg
 qK7/53oC7TTmdFYdfAOyLbMfxUGghC288qYGYH9cbPU9tBrjiuYhTtTZT6PybP1yEhAoqOTBe2H
 0Ha1rr5nYin/tFlbx4xEW1tZ97xeGUARpeH0GBsgq81Y/wwf
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfX0LY5Jrp4xxj0
 sbOR8WI3dObl0MwvyAH+e2HUhCLcI1W6ip7s+NP2EstIfGxG6SBgL0vP6Am8MgRwPUyOfWEJsX7
 xJg72BF7GAESAJyi/qHFpu6SxhfVxyIdrVIlYCPyz3fmGHDY8W1inErn03TKAOshrV6hqv5Zpz/
 JMoVGuBq7dM8sP4mG4dOGHF5oTYh4qoygHmWk+tv5tGAnfq99XvdGdZz44IuZX+u+KPQaJooaTV
 V1eLWK6+BfyOVeAxbtmHrBoK5UMPlnx0uxBFkrrh4MBMoJcSaLYrgbHCoxrw4q/cLufXdYBUQfl
 sIJI9gbqcqC/XVuUBQwy1bBGZ5xyl29RlTUW2Hq3259r3t77rgjmhX88VUwvDCMaIqa5iK2E2s9
 VRwtm8EevKobJ02a+xz64TPiXH8J0QGH2WI3Hg6ccARIAW9sEt8HKMpzTQ1BB6+0DPaNyDaX+ga
 yRROoEq0UmjDF0lu9ZA==
X-Authority-Analysis: v=2.4 cv=AMzCycPh c=1 sm=1 tr=0 ts=6b1dfada cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=zz1aA_tLVwifCAq67G8A:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: q6r37Gsr0WO25t3cmUDQjwzfVra0v5JB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfX2pcWO/L7WORu
 zUfdS/6YEUBTVusPivDMib53xVLeVG+XhMEVhIDrm4R/pHarMUCdyr2p1KNB5+OHfh29b6l5kc4
 ZE1flxmR4drHdmGOkEO34C1q457K3Bc=
X-Proofpoint-ORIG-GUID: q6r37Gsr0WO25t3cmUDQjwzfVra0v5JB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130007

Some decoder controls describe the bitstream rather than configure the
decoder, for example the profile and level of the stream being decoded.
Userspace cannot meaningfully set them, and the driver needs to update
them from the parameters reported by the firmware.

Add a CAP_FLAG_READ_ONLY capability flag that marks the V4L2 control
read-only. The V4L2 core already rejects writes from userspace to such
controls, so the only updates reaching the s_ctrl handler come from the
driver itself: store the value without the streaming-state checks that
apply to client-set controls, and without marking it as set by the client.

Reviewed-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_ctrls.c           | 8 ++++++++
 drivers/media/platform/qcom/iris/iris_platform_common.h | 1 +
 2 files changed, 9 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_ctrls.c b/drivers/media/platform/qcom/iris/iris_ctrls.c
index 4f2633bbb49f..f1903e028ea8 100644
--- a/drivers/media/platform/qcom/iris/iris_ctrls.c
+++ b/drivers/media/platform/qcom/iris/iris_ctrls.c
@@ -331,6 +331,11 @@ static int iris_op_s_ctrl(struct v4l2_ctrl *ctrl)
 	if (!iris_valid_cap_id(cap_id))
 		return -EINVAL;
 
+	if (ctrl->flags & V4L2_CTRL_FLAG_READ_ONLY) {
+		inst->fw_caps[cap_id].value = ctrl->val;
+		return 0;
+	}
+
 	q = v4l2_m2m_get_src_vq(inst->m2m_ctx);
 	if (vb2_is_streaming(q) &&
 	    (!(inst->fw_caps[cap_id].flags & CAP_FLAG_DYNAMIC_ALLOWED)))
@@ -406,6 +411,9 @@ int iris_ctrls_init(struct iris_inst *inst)
 			goto error;
 		}
 
+		if (cap[idx].flags & CAP_FLAG_READ_ONLY)
+			ctrl->flags |= V4L2_CTRL_FLAG_READ_ONLY;
+
 		ctrl_idx++;
 	}
 
diff --git a/drivers/media/platform/qcom/iris/iris_platform_common.h b/drivers/media/platform/qcom/iris/iris_platform_common.h
index 30cfa3d793b2..47bca539d50d 100644
--- a/drivers/media/platform/qcom/iris/iris_platform_common.h
+++ b/drivers/media/platform/qcom/iris/iris_platform_common.h
@@ -223,6 +223,7 @@ enum platform_inst_fw_cap_flags {
 	CAP_FLAG_CLIENT_SET		= BIT(4),
 	CAP_FLAG_BITMASK		= BIT(5),
 	CAP_FLAG_VOLATILE		= BIT(6),
+	CAP_FLAG_READ_ONLY		= BIT(7),
 };
 
 struct platform_inst_fw_cap {

-- 
2.47.3

