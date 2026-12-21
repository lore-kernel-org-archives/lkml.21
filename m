Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797866463;
	b=Ztb/yPrm8p9XnrHOHeJKevg2ueF7cQkBvshhWXn2BIm0C76IeL83dt8n3lYApwnGwri5
	 2343Y5vfR4HEatSPvzu27IUEmRv5qzM2x0HTl9pR5sXEtD0gB1Foox3QjGFowrHDUv2Up
	 IcReHrfVOsu9p9SD1omQn6uPeB5kXrAGlH2jzv/mVOSMRGEaKpdoW/AuZAsUGj4yjkT/6
	 lAqv1LLXbbQvRe6sTiiVVytQA+9DEIZgvjiADF4Yl+lgKfZytt8Z0+DmUvXdYiXFO1+N7
	 bgcPmtnFAIzeNbMEs3Wpvq3Eq2jACg8iEIJnsOYgCeuqDyHEn1zzVQOWScQEndHS9rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797866463;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=5Xm8594ho5MbWezF/RhVw6zmcQlEsAZOoi/ugdovxmw=;
	b=1as89U+P9TFx+oG/XK25BrJye04yJHcsAOUILxGJD8YgtGkhIqa6IZtFEEfmOWbmICA/
	 uMMDEW5oHKr2xcEyc+HCcX9qMsLX1vRzR6apf/ikASOEdWXGoqpM3HCVdfO9zocdJrfwp
	 0Zb5tGUC/yjjmshMTgJn4xVP/NNM+mbv+71jhE6/SrrokqmYECCy537Mxxd+VeruCrFVW
	 hyo7dMFfz3+Py+RV6arOXSl4gCxh1J22eBMaFPEh5j9KjrpGw9rBkzNPFUIgQaNQd7rwY
	 JglspVOlWyvIhhh5vYYb8aVGAINew3XikhKm+TCTl8jbelj5+ZMJd4+db3Pofppo89Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lsueJlFs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bQcqAovV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E241606A33D
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 15:21:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E241606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lsueJlFs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bQcqAovV
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLEfsZ61718306
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 15:21:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5Xm8594ho5MbWezF/RhVw6zmcQlEsAZOoi/ugdovxmw=; b=lsueJlFsLaAIJ9oH
	bBFHK+Zzn76zXGEb6yphIe8vlsiuyYqiZws3LGDdnMxHWxbESFOhaoe8DhhlHRmj
	8Q/yb84bDj33rXmpXvG6bMBPvRy6/XF/BlEt8iwK2j2iFPtqGj7JQc2d/Re0RbGo
	hqHG3rwTN5NgH89j92SY7COAldiSXM/h9ElRPisYgJxO4KP2a4K5/8b488trYA9N
	N2YvD0sqnzA0GWPscZuWJgBCBckk9Y+6RtHAUmGr9dwHyT4uZdB0G0HRjo5PWZdN
	IjPRzDNm5XVyjKEmTMNJih32ulW2R2nY03pgSWrBEkTw3YbUSqEPSBx2Y4xrpIwK
	wDVkmA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq63pg4fp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 15:21:02 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f72c98ec39so8656335ad.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:21:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797866462; x=1798471262; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5Xm8594ho5MbWezF/RhVw6zmcQlEsAZOoi/ugdovxmw=;
        b=bQcqAovVLi4RyxSOebL1c2cxhnhq3QeZU/D4l9oPlfU3cqfplh8qNIa1dedu/mMuRT
         +vif6I7XOmvWbtPD/2cBuQ/qoxFeCSw/K9Jm61cWd4h8Sv2vLBu+uZsPbHzcAEpNnZxf
         02YWL8ppMMZfSNtGckMDvBvc5VzhsqVorw0BJ4e4MuiSbBwcHNTihfUmHuSSdS2cv77S
         9jl9+rSi47jr5uHo+Ks/Ot7rxLov/HWt9Ro2M2+b0BxHdL83bVTW7n7ACc+NbV914Ciw
         DKS4klJO0iNZksQi9cgPe+Kwn2uEwkcYyTSczHfsTMCbFayZoABNaJEMXx0zpULvksuS
         HXbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797866462; x=1798471262;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5Xm8594ho5MbWezF/RhVw6zmcQlEsAZOoi/ugdovxmw=;
        b=I0Ki6zvBxmQv1KabyxzHd86wCW6A3KAJOyNrFz7aTTsa5aeO26cuUshQtQVTIrl+qH
         bS/CAWmZ/G/zZVFuI1uKo9tlnC8q4zW+nkWQh8PY/Q0m7S1Tgre3i1Z5r8eaBFOOHXF7
         WDTDWH/aV5clD1feWBAHKp/QC0V93hGqENx4IKMDz3vMEfYi67AimgjZjZat6x2Nif2j
         vZWpGaZE+U8s89arpccA6uEOQd7ljmHV4NZMmfl8vjjFVZB9P08xFHR5MIaFiiSqrtna
         8Q982H6PgtXW756U11LH26z2EUn1ppaoF/yEzNsYXjmWYEGwpYGSdAX87XyS29oXATJx
         JShg==
X-Forwarded-Encrypted: i=1; AL+hErHFRaiWTM7BumtzHa2kViN07FZ6VO/iEx0XWl+NBD4rgRKDstziRvn0+OIUi1w5JIdHLhli9lO8N77HPxs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGdrS6mYXtl2eLPwGAEICIZGXspSSRlfYdI6gpF+zxGj8LKCmK6
	llyeRKrsFIGR7dvR55Zo05YSDekblUTWDpLBRWlDy5b3gGi8bGj5So6vLixrT3zWidpOca6SJ+m
	LNoDa7EFkAs5h1E9XAv4BrQzGGMnLTYBZj3T8A3imJiYjEz5gAS1mtYTvA7iBQjov3zY=
X-Gm-Gg: AZFdTZcvwesVVfQKVa/maNRYFAbBM/yZ8LW3InQwMxBN7/WcxP/2EFyP7xQ2rM8n5aD
	7JIlQtcLsD2tfta5OALTCsvUfCyr40Cpvy+8TK52HjngnbKknA9C9Zx+RH7SI2KDVwfzG0q66MX
	jF/jZ7yidOHCMDALdKslcU1CoF27UuhEZhsKrYoCM3NAtV363oDZHNfxTNthicBRrFAeM7rF1qw
	S8x0JJ9z+Q2NaP389tN34VQWmts9CjwWQyl+sgyYST7SrW46dauwc3in2TBY9v+oZRRvOd3l1q2
	bljjLTZP0pVpE9BtMsWhWi+pWVokumJweaaoEwN8KlFk9izDeNsCsCa4ZbNS5W2wzOH4Eq9yBaw
	YFVQyn6KEyIDq21SMw+tLAAPRsaaE1OYTFJUiyRd3rhVxEmMsCgwTkpiX/fLUCtJ3KF/X75tOtq
	LKHH3z/GFAM8nXmUIn
X-Received: by 2002:a17:903:983:b0:2f7:2a25:633a with SMTP id d9443c01a7336-2f72a256606mr29545545ad.60.1797866461681;
        Mon, 21 Dec 2026 07:21:01 -0800 (PST)
X-Received: by 2002:a17:903:983:b0:2f7:2a25:633a with SMTP id d9443c01a7336-2f72a256606mr29545345ad.60.1797866461187;
        Mon, 21 Dec 2026 07:21:01 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7323c9782sm22230175ad.57.2026.12.21.07.20.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:21:00 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 20:50:35 +0530
Subject: [PATCH v6 1/3] tee: qcomtee: Register qcom.tz.tpm service for
 discovery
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
Message-Id: <20261221-tpm_qcom_driver-v6-1-56e85a9ce48c@oss.qualcomm.com>
References: <20261221-tpm_qcom_driver-v6-0-56e85a9ce48c@oss.qualcomm.com>
In-Reply-To: <20261221-tpm_qcom_driver-v6-0-56e85a9ce48c@oss.qualcomm.com>
To: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
        Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>,
        Peter Huewe <peterhuewe@gmx.de>, Jarkko Sakkinen <jarkko@kernel.org>,
        Jason Gunthorpe <jgg@ziepe.ca>
Cc: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, op-tee@lists.trustedfirmware.org,
        linux-kernel@vger.kernel.org, linux-integrity@vger.kernel.org,
        Sumit Garg <sumit.garg@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Authority-Analysis: v=2.4 cv=Su0Fe/O0 c=1 sm=1 tr=0 ts=6b2943de cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=JgD-YUzshqXqmXQyjHwA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzNyBTYWx0ZWRfX/2b3Tne4vfMn
 nnnhR+5of0jI2fvxZIS7b6ZobOgHxW37XNampP3fDmGq6qfqdiJOZRZYHrBGhyZlMjrMdokyt/T
 JZKURcf3i9RksvKEn7fwcimKzO9Cbnw=
X-Proofpoint-GUID: RL2uKha__XhMGGPPXL2NCWdivbttj1BV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzNyBTYWx0ZWRfX5l+LZhV6uWMe
 5fu8ply6nYUlJ5IpdsJ0RIOxA277UIEk387Q+vQtYreoEvSJdBfPpsNOc3z5y+bVc9YPDc9yQy+
 s+dxPMVZM/iVDbfo3PQlXRniRBilUpNWKVhm/xUP2e3iv5lx+feHH3H1NcgEcj8KrFqWD/wLMDc
 lMnX0dv/Joayrld+WhoZ/3GiXlID9Zk2EoTphcvOnmCQgUyUx6Qx+bbYBVPxZ8EFwaaTomaUubJ
 QFLkRsy52LXoi9x4ajIkAkdvh48gOKuTI76LBx/D6dHu/qheRzbIo8bWezFg3jXLneiwbm34QTR
 hyqooda9CtKPl6l7XHQNybMDwlK2t3u/fmf06gIJC41mOF0ZriACVsR6Uy3eeMixVWIhAss3MYC
 Pae5UJlhXsh+Bi5rdfZ69YFconmDgGUFGVKopTrlaq4jtEWshWBvXLP3KbgaioZY5jg9HMtjxQk
 ZvUIB0OsA4Fl+MxaYMg==
X-Proofpoint-ORIG-GUID: RL2uKha__XhMGGPPXL2NCWdivbttj1BV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 suspectscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 bulkscore=0 impostorscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210037

Add "qcom.tz.tpm" (QCOMTEE_TPM_UID) to qtee_services[] so the TPM TA
is enumerated as a TEE-bus device, allowing a client driver to bind to
it via its generated UUID.

Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>
Reviewed-by: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>
Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>
Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
 drivers/tee/qcomtee/call.c        | 4 +++-
 drivers/tee/qcomtee/qcomtee_msg.h | 2 ++
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/tee/qcomtee/call.c b/drivers/tee/qcomtee/call.c
index 96badaf98795..0c9fec95c9aa 100644
--- a/drivers/tee/qcomtee/call.c
+++ b/drivers/tee/qcomtee/call.c
@@ -747,7 +747,9 @@ static const uuid_t qtee_service_uuid_ns = UUID_INIT(0xe1b48857, 0x6154, 0x49f9,
 
 static const struct qtee_service qtee_services[] = {
 	{ "qcom.tz.uefisecapp",
-	   QCOMTEE_UEFI_SEC_UID }
+	   QCOMTEE_UEFI_SEC_UID },
+	{ "qcom.tz.tpm",
+	   QCOMTEE_TPM_UID }
 };
 
 static void qtee_release_service(struct device *dev)
diff --git a/drivers/tee/qcomtee/qcomtee_msg.h b/drivers/tee/qcomtee/qcomtee_msg.h
index 9278a361dc70..9fff9dc5fffb 100644
--- a/drivers/tee/qcomtee/qcomtee_msg.h
+++ b/drivers/tee/qcomtee/qcomtee_msg.h
@@ -106,6 +106,8 @@ union qcomtee_msg_arg {
 #define QTEE_VERSION_GET_PATCH(x) ((x) >> 0 & 0xfffU)
 
 #define QCOMTEE_UEFI_SEC_UID            413
+#define QCOMTEE_TPM_UID			81
+
 /* Response types as returned from qcomtee_object_invoke_ctx_invoke(). */
 
 /* The message contains a callback request. */

-- 
2.34.1

