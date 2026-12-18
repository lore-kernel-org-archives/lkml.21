Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594954;
	b=QwzUqLbEM9SyL/jHdUfckmoBqKVZyNCxyU2SXe3Wlkdr0/XF9BLMpgqdyY3xHwF8rwPA
	 vqhygI4k4PyD4XqGgb7TPplfKZk9imSThS4O4VUwff81eifTS5ruA9bqJO9zszzBucnva
	 tPQXmlPcPQ7+w1ZInY4kbpf2ivogTv9/QTt79vsBhCA5+H/3jYze+G0wXIe36v0g6kWHz
	 7C7IwW4aNXXpohq/SnTz4pAANva8TF0LrTBXe0IXuhfIrLuvc/1JVEGhgAeMUDHglDJlw
	 deGGdfScFTWnnNTjd8R6JJ/pO4SmE1RfLkjM6HauweC4omoI/NHG8z7yck6/f7yaHHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594954;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3qTI8/Fy6SLlACQUaI2SlW1qLVPJiQ854b2nLzh28qo=;
	b=IFdyfPYqOw5GRKGvO/7KIWenkhKqIwZnp3Gjs7LVOIQslyHRpjFc98ZYOr+hhNqhFeUO
	 FzvqZcqKzfixwQu3tZB+rMlH0yZxglPnTnGmJgpxBBeNZEcSp+7G11zqCffbzkLgpY8hF
	 +A0cg0tmbnB2sSsQEOF3m5AVK7TzKE4csy+l3LQj3RgSwzbFRMCh9kQ4SgTVe6t4qzg6b
	 sIQchC41O6eIGDIRRCvzaYEgyn6yPoKJUri4PY060jCcjUPubj3FcIC07+r1oW7k8Cykb
	 I2fPAbBVoBa8/HoxrSByo7Hgs1UtSyXm6OSTu8KGGfxr7ay2isWGhq3jDs4jpb2xt4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bkEvYjk4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VrQexR91;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C9AD606A69D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:55:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C9AD606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bkEvYjk4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VrQexR91
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfmFG3727560
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:55:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3qTI8/Fy6SLlACQUaI2SlW1qLVPJiQ854b2nLzh28qo=; b=bkEvYjk4pPwjvx55
	3OzL4RvpDf1AJK1vOefGpmFEnOnuclBlsJ83OkbDPnXrLTlVgJeKRLZjP1N9ju5g
	ZSmZm0p7R8Bw3MiIl1OLhqsX0JM7GLubacHQVHkQGSg+Inesd/5YuhPJvVkkPIhq
	VPTvvkSO3nTeqJ7T8dOdWfvX5Bj2LB4zBnPvI8lUMw9r5WHy8ksjGUanGSidA3lG
	gm6qdSck6qgXOwS6AGFsyopKZdbYzuiPhCbX9AORnE5Gx8F0Ase2rG0hyNLMCkVQ
	HLHA3eqkcf3tH70a+Ka6EJfo5jc+83L87ZDKnnSF5oIIJRjZIjJslFAz10bEFgHs
	Vt/YFQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea9a0m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:55:53 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94a7d3639f5so342345285a.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:55:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594953; x=1798199753; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3qTI8/Fy6SLlACQUaI2SlW1qLVPJiQ854b2nLzh28qo=;
        b=VrQexR91FAtu6VVGhffXyyLAHVw5s2+ZyUYFgEE2+p7NZR9D9VXd36iTwpVao6SBcZ
         kEJYmgf2tJFnT7xlShK8pAogsU1LG6wm5h6JMYYIi6iXxW4YWCUEEzZl4rQYKTqjvWvR
         QxhRssLs6WLqXZOfQ3sv7tZHRXbSCiMchc0As9+cZVKhvJOoDHivqHk4xMqaDMop+yup
         ia2Adg+vB/gGRjTBL6m4cC34HBIvg+1Y0B8s/IQgVAeVHU/k6s34DqVDzSGUuLxIeE6x
         +Ae53+pl+H/Vw+ehf36qfjEnZKtEg2mP/+mLCYmsmLJ5qTCl6B1JjtuNY7yDgcGsp8gp
         RGMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594953; x=1798199753;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3qTI8/Fy6SLlACQUaI2SlW1qLVPJiQ854b2nLzh28qo=;
        b=DVDMHgQc2VG/auITS3d57+4FURmOszSTT9YTFPcSuG+LRrSO99tD7wO5gSC57WXyfJ
         mAAMBg69945xLgmN4T3GVVqCppFajdy6cOKh7aNPLXX0QN9vDlQPEQfllsBDN6gYgsbw
         7kodcw1jJLf3DEnIezcIAJ0K+H0ZNUarROPrFajf11zn2QJg61NmKabuX9ixmD3gwPF9
         1qZsSWlnBgxJz5l6b9KXqG5V61xsVBnJfG/elxJ2TIrOI2oUa7v3vs8SgOFEAL0CFLnM
         A/7fy/EOD3HjLyzMgdpoQfa8h7rPGyJ15gYPtIYCI3iY2wmnu29eQ+aGW/G3Jh6zUqGB
         dfHQ==
X-Forwarded-Encrypted: i=1; AL+hErH3Mr21oyXMaEE2WiAwjZFgEXEfXg+X+21zgWg+b0mQXL7g84kCZR3vSG7LhPS6E9RIT0SBqI2xzRdH5tE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbgf5JX4SFACWzhWoxOlmv3Wh6fBX4GSpc/zGc5lZpe7z50xja
	O+qXu5M0TIv+HcRe+82sOHqbdN6/cmnKt+0JICjy2ELXh/jFg6kyaTgteNx0FWqmZBBGJ7KmpI4
	F4n3URhGq3fW6JXKAiz0lLR1CiXzfppDW0WMr0ZB2NXZ5DWeYZOhkPz3Xv+/iRgPUV4E=
X-Gm-Gg: AZFdTZdSVhUg/RyRgSEUghUM3k2/WH2YVb0+aHSkqNweR288mIbFp2p2qOfLVxXX2MC
	09xcrSDK8UdPEXyR8KYrl6v9VGWA6iwsN1lsB3I81leBqPztJGqehi804b4p9ekpr9geE1dinFu
	orpvYQOQoZwDuscGC5nDMJIHfyRGquatz9vPwBtA/WGAsFickprxy66swxrbxVcKI1+gC1/jvSI
	c2cIZbJ7+79QwbgY/Iwq0Dj6A7Z312+rCC3bbYyoX1xR7PozPYUai1LogvVy11wzi5IKBsadiF1
	1HPaRQrapoDZrEME+6w8IfJ1+/AHIWppF74u8Hl4GYVHR/G7Omnip32qptgkVqN5vCs1rhTKzjh
	i5ed2bxmVs49sgmVbL4SyignZvyNMcWS8R3Vzn3Ror+dQEzkaPsFvo+8WYyRt6sWzCMOwBNA6DP
	aH4PB987Lbc3cwPnIyUnACIYLTwqrDeWOiA+pjLf4p4H35DkREI4lGtp1hgF15NBUe4YMGLevr
X-Received: by 2002:a05:620a:5408:20b0:94d:4e7a:fe6f with SMTP id af79cd13be357-94f126c86a9mr718024485a.65.1797594952501;
        Fri, 18 Dec 2026 03:55:52 -0800 (PST)
X-Received: by 2002:a05:620a:5408:20b0:94d:4e7a:fe6f with SMTP id af79cd13be357-94f126c86a9mr718022485a.65.1797594952027;
        Fri, 18 Dec 2026 03:55:52 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c569802c1bsm536625e87.44.2026.12.18.03.55.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:55:50 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:55:27 +0200
Subject: [PATCH v2 04/26] media: iris: don't free the m2m context while the
 session is still live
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
Message-Id: <20261218-iris-gen1-fixes-v2-4-5eaaf1d8b652@oss.qualcomm.com>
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
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5311;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=k9XCgzuTBCcX1BhdiXPZfUNVtOAfwfxbq/y5/os1N34=;
 b=kA0DAAoBizyKPgIpKNUByyZiAGslHzKhxks83RmXOFbxekkOZ0gVZLBgkhIMY4eta64BakixF
 IkBMwQAAQoAHRYhBExwhJVcsmNW8LiVf4s8ij4CKSjVBQJrJR8yAAoJEIs8ij4CKSjVyFQH/jWv
 Q4sv1z0obRo2IbAYfEmdg1X/iC1wnujDbHBoPZd2BXYERVUs7/YPGFVMppy8X2NTtQBDD9JxWIS
 OjqJFl81n8z597fZxUSwseiyVfosLuupcAVBxQH5T+GRUmj4f80g3ssg3Vzuojdmi+qfUXf2cvg
 koAIogD7gPDuG8VUDCnTiJrOLOCpEFINnNRl7WpaerxoFMZa1AMUwtQ4OBc2DdEMFu/VkhDVM7a
 mV8w73ZIzpQD7R7cbScRL2cSpQ7CbmywNBqUuZ/mf+pDzWAA/TcvM98lHNWIp8vEr6Yissv/v/d
 i8IGRMalajrAKO6CuTGD+wVx6BSdA5Z6vYzOyGc=
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX5wnAg/z01aDL
 Mb3OueVLDf9WGXy1/pTr0PuDO4hNOEUI4kYV2mKqu0PjIqUhBtwTJpbX206Cs5LzBxfJrxSVkUT
 7c/helxTBkclhkyxt9L291SuX/DGkWj4iXgKG7IFh9RPhWzp4QwJceiZ2kuLqtAtfKfVuDLXiBh
 UwoL90MD/YbhLSgT2taGAhYU3W6uTc8AheWjN2g8zJ7RrCNLtQosGzf01EF2K1tkrTCJzE4XvjZ
 dIz7foc73VMn0Ery5aTaVPf2Wde3K9Mko7FjLe0xzcAs2mgicYqGgBldcMS0euT4oTy0tH4T5lM
 CbGUZ6yDy4NNKqkr/nrey0+SJt1DoN02j/L35DfUcz1eIdqPYzOXXizoxEi0tooGdBP5B0sVVoe
 pftpwlSXkNRWEd/fdikQhpRPSay2ifHqntRe9cqhrX+ngQDrM9v2oPfj+9Y9quMO1BMBqrAApRI
 3/oqtE9q14qMntyvyrg==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b251f49 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=GGMkajElDPkVJ2xR9HUA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: X87DD2soUphmITZs7auUFi4TfGobDRkJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX2m4Y0GDOaSAQ
 gNd+fJQV2E988GKOHKuoLN5KHlXgc9ABco4eYz6HEW1oyXHXOJUZ5xOAjqxBE/LohH09srW0QKX
 gR2eH6MjbCgM4BVh1HJqPq3JKNuWj6k=
X-Proofpoint-GUID: X87DD2soUphmITZs7auUFi4TfGobDRkJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180047

A firmware session error that arrives while the instance is being
closed can oops in vb2_queue_error() on freed memory. iris_close()
releases the m2m context, and with it both vb2 queues, before it takes
the instance lock and long before the session leaves the core's
instance list. The response handler still finds the instance, waits for
the lock and then calls iris_vb2_queue_error() on queues that are gone.
On RB3 Gen2 this happens when FFmpeg closes the device while a crashed
session is still reporting errors.

Stop streaming on both queues first, so the firmware still gets its
flush and stop while everything is in place. Then close and unlist the
session under the lock, and only free the controls and the m2m context
after that. Response handlers that got the instance before it was
unlisted now find it off the list once they get the lock, and leave it
alone.

The controls now outlive the file handle, so drop its pointer to them only
after v4l2_fh_exit(), which needs it to unlink control event subscriptions
before freeing them.

Fixes: 38fc8beaba55 ("media: iris: implement reqbuf ioctl with vb2_queue_setup")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c |  7 ++++++-
 drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c |  4 ++++
 drivers/media/platform/qcom/iris/iris_vidc.c              | 12 ++++++++----
 3 files changed, 18 insertions(+), 5 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index 66992c1a212b..63fddf658f3f 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -710,7 +710,8 @@ static void iris_hfi_gen1_handle_response(struct iris_core *core, void *response
 		inst = iris_get_instance(core, pkt->shdr.session_id);
 		if (inst) {
 			mutex_lock(&inst->lock);
-			iris_hfi_gen1_session_event_notify(inst, hdr);
+			if (!list_empty(&inst->list))
+				iris_hfi_gen1_session_event_notify(inst, hdr);
 			mutex_unlock(&inst->lock);
 			iris_inst_put(inst);
 		} else {
@@ -729,6 +730,9 @@ static void iris_hfi_gen1_handle_response(struct iris_core *core, void *response
 		}
 
 		mutex_lock(&inst->lock);
+		if (list_empty(&inst->list))
+			goto unlock;
+
 		if (hdr->pkt_type == HFI_MSG_SESSION_EMPTY_BUFFER) {
 			iris_hfi_gen1_session_etb_done(inst, hdr);
 		} else if (hdr->pkt_type == HFI_MSG_SESSION_FILL_BUFFER) {
@@ -749,6 +753,7 @@ static void iris_hfi_gen1_handle_response(struct iris_core *core, void *response
 				complete(&inst->completion);
 			}
 		}
+unlock:
 		mutex_unlock(&inst->lock);
 		iris_inst_put(inst);
 
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
index ce353dc11d72..f928c27cfe08 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
@@ -981,6 +981,9 @@ static int iris_hfi_gen2_handle_session_response(struct iris_core *core,
 		return -EINVAL;
 
 	mutex_lock(&inst->lock);
+	if (list_empty(&inst->list))
+		goto unlock;
+
 	inst_hfi_gen2 = to_iris_inst_hfi_gen2(inst);
 	memset(&inst_hfi_gen2->hfi_frame_info, 0, sizeof(struct iris_hfi_frame_info));
 
@@ -1016,6 +1019,7 @@ static int iris_hfi_gen2_handle_session_response(struct iris_core *core,
 	if (dequeue)
 		iris_hfi_gen2_handle_dequeue_buffers(inst);
 
+unlock:
 	mutex_unlock(&inst->lock);
 	iris_inst_put(inst);
 
diff --git a/drivers/media/platform/qcom/iris/iris_vidc.c b/drivers/media/platform/qcom/iris/iris_vidc.c
index 0ba96a86cba4..17b7a6b85c2c 100644
--- a/drivers/media/platform/qcom/iris/iris_vidc.c
+++ b/drivers/media/platform/qcom/iris/iris_vidc.c
@@ -36,8 +36,8 @@ static void iris_v4l2_fh_init(struct iris_inst *inst, struct file *filp)
 static void iris_v4l2_fh_deinit(struct iris_inst *inst, struct file *filp)
 {
 	v4l2_fh_del(&inst->fh, filp);
-	inst->fh.ctrl_handler = NULL;
 	v4l2_fh_exit(&inst->fh);
+	inst->fh.ctrl_handler = NULL;
 }
 
 static void iris_inst_release(struct kref *kref)
@@ -304,10 +304,11 @@ static void iris_check_num_queued_internal_buffers(struct iris_inst *inst, u32 p
 int iris_close(struct file *filp)
 {
 	struct iris_inst *inst = iris_get_inst(filp);
+	struct vb2_queue *dst_q = v4l2_m2m_get_dst_vq(inst->m2m_ctx);
+	struct vb2_queue *src_q = v4l2_m2m_get_src_vq(inst->m2m_ctx);
 
-	v4l2_ctrl_handler_free(&inst->ctrl_handler);
-	v4l2_m2m_ctx_release(inst->m2m_ctx);
-	v4l2_m2m_release(inst->m2m_dev);
+	vb2_streamoff(dst_q, dst_q->type);
+	vb2_streamoff(src_q, src_q->type);
 	mutex_lock(&inst->lock);
 	iris_session_close(inst);
 	iris_inst_change_state(inst, IRIS_INST_DEINIT);
@@ -318,6 +319,9 @@ int iris_close(struct file *filp)
 	iris_check_num_queued_internal_buffers(inst, V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE);
 	iris_remove_session(inst);
 	mutex_unlock(&inst->lock);
+	v4l2_ctrl_handler_free(&inst->ctrl_handler);
+	v4l2_m2m_ctx_release(inst->m2m_ctx);
+	v4l2_m2m_release(inst->m2m_dev);
 	iris_inst_put(inst);
 
 	return 0;

-- 
2.47.3

