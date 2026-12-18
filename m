Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594999;
	b=3WIOJ7l6SzA9VUTxPBZp2avhOd1URmM3kq+TLB+193xt440BcWuRTnOmpzKhSvePMTmZ
	 ApiQoWAjJdK+wMlh8pbqfSf3IrGZbs8jMbnS4MokpR1VFL5VkxHYlkU+0hAfml4yJGQEQ
	 St8hSbEH24Oia+3FsO2koLWhrCehxC+H/EPEh9wYvBD/i9l5yY6oYWbyOWD+Pji4BZFUD
	 XkbPPosk0I82ipERIN5AAuSSDRU8Id+nRDtYExiTn0RCnCFOTeSxSuum3qkfGuI9NSGl3
	 6nszZc+9wrISlpF5Ohy+l/REbHPSoSYd6z3wksWKUA+dGXFK6yhO9dz15fFuvbOR5BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594999;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=EhAyM/Uq2FiLdqS6Cn5u5q36w52+LC2+NVyE5M35V7g=;
	b=MESSDZ8tFQ2lWe2oF7tvvysJbDp79Odnt6omxF+gRzvRfMlTbRcimI1MLFAzjtERJPqc
	 VqzZONdnSChmwjrJK54vUwhflunztT1QmWQ+uzhMRHzLh7mut4s8Ta/rxjqMFN9Zfaz1e
	 WooMuftQBLphyC63OBGf/vGgYdDTZ2lQ/N5DvMdYlr3N8UQFftyPAb1g4d8OnuTf+RNA3
	 o6fDudCN2nsK2xkMj9V4m0yb8gFgX4V1qZfmKDpRfk/j/8OqvSZiQbyQrDWCZ67erxnVv
	 QexMHryLYNFFZ5v4dvhYlIQ5VuRD6UjH+zSMEbS+x0h/zkNNYpVfHTTrLKqq9JIMz6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AyV8IRyc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lgw9nsJF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DCCE606C346
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:56:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DCCE606C346
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AyV8IRyc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lgw9nsJF
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg6il173556
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:56:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EhAyM/Uq2FiLdqS6Cn5u5q36w52+LC2+NVyE5M35V7g=; b=AyV8IRychJwwQ2V8
	UExOmVynl8ly87KiPxl4eRx3puQqzJf1zbA1UgnIjg/EgVuc8uoiyTTFdaMnFrMS
	9POx6D5MG0JqEWCFK2TM+Z49WD82+GKDrUWNvlAU9Mox9GjPQLQUeSJKwo1aZEaL
	33muwhw7jGxX0DFqkh4niwoD5MRU8xZC1bTm7fiXzqZA8xhQCLXUN/0hDawja7Rz
	Iq1015z0EN405YvxtWiNDKZn3ZHjlSiKKu4zCaN7J3Vjw3XL7nwFminbk9HNSYDV
	pFraKhAeBlwUX3enm2ivzBa55cDfNZJmIZt2cTGWVGdH0rXl1AW4dRzM0fe3y3z/
	/iynDg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90vmmf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:56:38 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-947a607ec40so199993485a.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:56:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594997; x=1798199797; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EhAyM/Uq2FiLdqS6Cn5u5q36w52+LC2+NVyE5M35V7g=;
        b=Lgw9nsJFCLwBUVP9/iF3Q/NfYoOnz6fFLAVEyvG6o5NDaEQW3tXVpM2q51s+QQlxk1
         lLvy5t92qB2f2yGGb9FFBwKFy3CxCHqC3kNXYrRbUYI+w5SGN/z+7ZSrYGHmtVxYOU0K
         sUegTY4GEQRLisNvntIXcQwkY7PvYQsOttpTzldsPKStlXpXwUuxn7i68SFijOYDtRGZ
         QgXkd2CSDHkJcrv7Kai1qEnkrvUpFblceJeYYRMj1B3JGBNOYRHBHsKdebQrkF03d2+w
         FGyv4W4K30piG5A3vX9094F6fRq3VAO6KbfiGBKptxmGvsYAsK04uFDV1WXylaaNzF9L
         /gxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594997; x=1798199797;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EhAyM/Uq2FiLdqS6Cn5u5q36w52+LC2+NVyE5M35V7g=;
        b=fxOAhm479I88zLkMTZcsrHixYk/h+XAMPYBjLxjh9l9xRPoaQx4HaoSeI2laO0hl4m
         uJL14j8gx1atidMLxVicz44HZXZGCjkyOZlR6Fg5Awut9e5mIz6whT5PPfgSSBuNGC/n
         KhaB8PaiZOdKzKsVdld5xYwAakon6I1qIjdxE3EzL7649BosXB4+GxMOGDU1IzRhxhZ9
         jYX8oWjaseCu3Z2KHA6pZwjY6p24UgoJz2xNS5Pe7KCOeHHpsh/KCrGJ2de+Umzw+fsJ
         AD34U0iQPZ1MQ+2zrmEtswsAc7wk4JcAQ71LX706faZhuPhL//TEZYF7rZBMlJVC6GM4
         YQGQ==
X-Forwarded-Encrypted: i=1; AL+hErG7K7qxA0OXwssXl2EFQH0PWdmVPOtZWsCXoHii1lPjcxSx/GQ7Wodw/sva7ZyUZGNooFuOM054UpDoIoU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEds9y39ldTyUCCFGTWXI2vl+tSHkJaSAtTFDk21byXWCv5JXrQ
	LyghTsS0/crdngUAiHN+TrMhCc6R6t4CwaKnAefL3G3WR0VKW0v8qePMRAch165uY3Wo9J9AdBH
	6Pq4wIeNAzLHkncDTFHgm5WC8EVL6tQ5X07UUuSCtUbS5W3esL0y+2kIaECFoC5Pt38g=
X-Gm-Gg: AZFdTZcWu/GCYDbd0VbBitx5pW9Jofwx1mG00hIjTug+ceIR26ubr+HwsJRVH/kOdu+
	mdSvl35yEI5/7mTJVM0BP7NKSyY2z0wNvm4wW3lx7sU3pzS8kMYgOYc1fCmxF95M89G0TuPnf04
	QL6lWh//c3W505471mEfaCyxf6dv9iMTO/KQlptPB4F0aLxz4NG531ata/x3lJvJeO0UvoBpYy/
	xCH871ycLpStr1nGzOuQnIMqcvUc0n0zCAf/yKXVINWa5Wu2lB9wyihgif7D5X6YgEA+K0beZb9
	cfKBGsH9G6nNaoOFOXDhVVyV1oND3xDXQMfWqo2w0Aq/Rbecr+6Eh/rDLPu7BAR97qACUs98AHO
	snbR++qdZONvsMHPHcYCMogK/xrOmCJucQ/LZeCwd8KLCgKXQPtoMV9/+1/7gES03vvsrVzX2K8
	C6lDOA1Rswym0Cpn4caky2His3E7TbIW0gnypRCV+Ajcn0GNhulQkjmuZbgQ5vN/H/qbumFk5v
X-Received: by 2002:a05:620a:4116:b0:94c:b888:fdb7 with SMTP id af79cd13be357-94f124d799fmr1017757885a.61.1797594997529;
        Fri, 18 Dec 2026 03:56:37 -0800 (PST)
X-Received: by 2002:a05:620a:4116:b0:94c:b888:fdb7 with SMTP id af79cd13be357-94f124d799fmr1017754185a.61.1797594996903;
        Fri, 18 Dec 2026 03:56:36 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c569802c1bsm536625e87.44.2026.12.18.03.56.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:56:35 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:55:48 +0200
Subject: [PATCH v2 25/26] media: iris: ignore Gen1 flush returns that carry
 no buffer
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
Message-Id: <20261218-iris-gen1-fixes-v2-25-5eaaf1d8b652@oss.qualcomm.com>
References: <20261218-iris-gen1-fixes-v2-0-5eaaf1d8b652@oss.qualcomm.com>
In-Reply-To: <20261218-iris-gen1-fixes-v2-0-5eaaf1d8b652@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hungyu Lin <dennylin0707@gmail.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1303;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=uDP211mkP4o5vuho8aetkxmwDhRdI6felG4KZ4SoMII=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJR8+BJuCrtnEGz5c6cjw+w6BlcGWC5ea6SL/D
 w5kurv7ikaJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayUfPgAKCRCLPIo+Aiko
 1RdpB/40/iCGodLqGw5yb087f5npr3C65XFkCCsNRdMIq819xUR/j1nBgw3XaGme+JU6hXcGeLr
 5qnQ7OZYXsB4OuRSCxApKWiIHWA0iZMrPpYa7XP6SoGqHilWD1NqFzbjjnS0NtuvMqJ1njUMypU
 zf7piUZ/HhBYwfxyf6OWPP6X/EGFb1gwT6Y4Pn96mujXBOaedapV0391xVqcgsjbGYSZw+YBuMS
 nYB229e/2fBiWa/VsAb1GG3FsmaSeW7Bg/qod0EiLAUnOBKYuqaHdMgUilGfJuqPSXj+KbQqJEm
 y0SxtE862bVq18aFSvxbV2FKmXtSZ+WX9N5iAZV4okwAGW0/
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: rmKkxBGGu3lc5oLpmjiepo30sZaILguQ
X-Proofpoint-GUID: rmKkxBGGu3lc5oLpmjiepo30sZaILguQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX/Nf9FZz4mDt+
 0OY4YmLansgrw6Zmb0ZD7pcuJiC0seZfRPdBb7U672Cmeg/c/M9uEb9Y+D1cNJPqr0+/9YSGYGj
 LN2Wff9CBylzEqRQurfiTibtYGbaUe8tWsE6C4mCMMHajeXlQZQn9Nz3VlSnp03QZuUYtJwpXzd
 9xr9xcWGJ0zC8kzCyjC994fNerOswdVSM21lzKdF8vsU+ZqF0rVslG9FsUDMKZ3xF/D0+H7veEk
 HAuAMUFI70u/rMD7/3f/BcQsObm40jYOSEGutc1Rqg2NCQGWuSqxfy+zUVvstuc6dBrm7vQ/iWv
 FpI+33KXBqRABs1YQ2Ko3kbueOcdhCtjybAYf9BuxBtKWQcR+3GLE1NqkDvzZ0UXjO5aei1G7D2
 m//hp/VZzcs6t2bEfZ2MLtemBBNe54nysIiNTU357XzQM5XVI48rA00KrUMEKzf+gPGVz/rOtFe
 aTw+fwHN0EDPZAyNIzg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX0gy2e4f1+YI5
 SMCbFGJOo4iNLLHXsdynOPBInUqN4QOD00U9C14dpcBXau/x95aORlW2FBnp725M8VPXb+pQ2lS
 wrwv443s+SxOmrk2t+7t7kvjPZk0p68=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b251f76 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=hJGSUtoe9r1DIYRHtv8A:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180047

When the Gen1 firmware is flushed while it holds a decoded frame but no
capture buffer, it returns the frame with a zero buffer address. iris
finds no matching buffer and moves the instance to the error state, so
the teardown fails with "error in ftb done". There is nothing to
complete for such a return; ignore it.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index 069d7f9deb9e..e08da01b0958 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -437,6 +437,10 @@ static void iris_hfi_gen1_session_ftb_done(struct iris_inst *inst, void *packet)
 		iris_inst_sub_state_change_drain_last(inst);
 	}
 
+	/* the firmware returns frames it had no buffer for when flushed */
+	if (inst->domain == DECODER && !uncom_pkt->packet_buffer && inst->flush_responses_pending)
+		return;
+
 	if (iris_split_mode_enabled(inst) && inst->domain == DECODER &&
 	    uncom_pkt->stream_id == 0) {
 		buffers = &inst->buffers[BUF_DPB];

-- 
2.47.3

