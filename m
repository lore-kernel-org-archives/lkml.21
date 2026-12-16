Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462949;
	b=koM3HowqWdafMRVj3mxnlN9PvCHlZCRBO4j25vdiefKdvonCryjGxiagDhJU3DsBjrgD
	 k5WyTa4Sx7v+r4onUVAE2jbhH99cCA9XWuyk2peU9rESeWi+EzguguTYvdAiqg/hXpViC
	 qzFpuvkOqgTKZl0x6ZG4Xfj+V/aLNhXE5oPnDm72GmPrLpK2LE7jjWl/kv/5/HpCt4/tA
	 A/9IUcH+mu/FUjFcs/EOzX19PXNM8C4HTQherYcVDHfiE227FqCcP3hJiHbBIgF1Viw8t
	 bh09upo6UrIciACRbvB3juf5hMZfwNBvYUU1KME1FcN4xOY2XmGiIeLqK8N8SDSMxTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462949;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=emvk5+RDzPySOSHYS8RsOeuGIMkYIQUoD1CoAAFdZ8Y=;
	b=d2WDzb+VR0xjagcrnA68guvH+hgPUnXex1xzyLyxSqxp9LN1dJBGvt+bhcaZo2K13GT3
	 +X5JS8VA4Wiv2e9bii7vlcTAQ+360V7m9+pr7I9bpyg3B10O3pWCINyMxffFOM1QFm7j+
	 VFn8+KD/Zzrub6ajsohzZnPutLrBb2st/BOa8+ZenVLqfB/RFJTWLOB+6RN3wrs3OoPXr
	 ltt16Ium3YrTP+/a7KI+SJ+El1J5QfceIF7Z6Gh10wsXBxPjTCuMBLN0k3WaBTjRlMhh2
	 74A3YGzRvpfftIh7vcnotoidL7DM9O1gTZepGjEiO2UrDycTTkWBbEFODRH358rXNgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p7opNFPf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MRQvSTa3;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 685BA606A685
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:15:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 685BA606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p7opNFPf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MRQvSTa3
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6kph855418
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:15:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	emvk5+RDzPySOSHYS8RsOeuGIMkYIQUoD1CoAAFdZ8Y=; b=p7opNFPfEHDY7OYh
	k9y5yDG8ogx2IX4ELEHaKXpU3CCJLA2fAB4Kkdd7o0RQardTzVD67WLA6CxDGeGA
	gGoYkEy1RX4j/b7IBhjSoXXiiWIVnOtuZOpqZZ2rs7vFY/OPU7FlsUJ8FuU5eYKb
	4l5Z4B/CpTeQ2iSrs+I/ZXuH4mv4SANhfKTYKvUmKwGQJLIMfdedMYzxCnw6Vi6I
	RIgz81BnLJSkZQFnklXDqbrCqG0/dvDtaSqnIE8GCYLr/tgqR2Yct1vy8wFRr3iD
	IyyBGxiPj1e+q9bAPBRWrmofJ5q5AiKSRfAXT4ZrUYe/S+O+wniXx81wGaXMb+4e
	+Ltxig==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxhe63-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:15:48 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f2373e9b4so22687285a.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:15:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797462948; x=1798067748; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=emvk5+RDzPySOSHYS8RsOeuGIMkYIQUoD1CoAAFdZ8Y=;
        b=MRQvSTa3uH0/v5FoHWAbIKYpc0sIDnymjsMQ9pxELlGM/8aKzXdadwZIHg1+PmRfTD
         Jct7aGB+63QrM7er/GWdJbDUO8hQQUHaD9532lkxAo51KKA/n8iFTp2kZwlw+GvyXXZ2
         uBaCJqSjqkGtR+w2LiEioSPciOR263Y6kSIIUkGtRpNZQPm27n5guRncRK4YNlcJRVqZ
         D7fvQI6dw96BDLzisWJH/C7fBj7WkVzWzit1PxPqCPv/dMEvG9z2B0YOdexlj1ZMOLcY
         VYw1jeh27Cyek7+vF+iZwCjKU1XNsz+XUeOSFQJq5BqoTqobgNd420UulwydxJWsbW+x
         ctrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462948; x=1798067748;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=emvk5+RDzPySOSHYS8RsOeuGIMkYIQUoD1CoAAFdZ8Y=;
        b=U0AXCKBebDJcjB2iMDu59qZGELHEQyUDxrbKgxoIUMdU/Ut9Dly5J3rDCmdU75VWJU
         ggmRaBMmF0sGrPSpTcfRskr4288606XfgjBHsUESUcAQNm7PSAIea7Nwu1YZq73qAEKu
         RXESUy0g5vGpQW+DZpnMMYDfClUqx5gG9UPMazLf0ImGie8MeuFjUzYkkVfHYWUvz3vD
         ugSaKdl6mquAaGx/xl47pNlJ/WCHJhi0o6+xrobsbxW4y8yhWBCXnd3q//sKGxzVLL6M
         jajZJz+Egil9XqQPGd6qjaWpE+z9LbTLl4oLkJyPP8uiTGeyNlm+HnpNbg39bYnNKMGp
         8kzg==
X-Forwarded-Encrypted: i=1; AL+hErHOUzld6bXvLJ8jS0dolbXy6eUv/0eW8NZVGxSc7uZ80xxCcJUWe1nevHpq9KkJsIL7Hq39idd43iiloCA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFnl9o03/ipF4GNqMDx9Gehlw6U4mlQgjLIggmHEEl027HTYbH
	yHlj8DIMr2FwsdDbK7RIjxIgJiXeAF6HDQNOP0LNHKy360CVWB1ZbAwwunFbtByxWgCpzW+WK4K
	zIQFh0n8x3wJf32szLdGNQDnD+tggtgkACaVN+uRhhbyw2HbOyzh3jZg7Kl6Ud5qEtEFN391PkS
	M=
X-Gm-Gg: AZFdTZc1mLYsZWQJbRc0Ka0goBU/zTPewX9t9AUlDWNsywOj3iJmf+IwoqRdFbwDzJ8
	Lxxi6aopJo1eVrLzxiootwamS5r2/ZR/zAZ5XWLuyiqtQDtKGaasyRIv/6zFdn2iXa3aBN5K045
	l5s7X8S9aTsDrQSRjr+alKi1eUImByM10JDTNWU8Vk9zA6nzAD/iZEQU+Gj1oCgoFDEbd0qBh0V
	bVDzeeaz0xDzEjEVK5x2caQUf3ZT3ZjZw9mKywlWnpyZTE4vyZ2QRhjfLxRrB8V2/vG1GWx7xBO
	lmKhP1XYshak48SWXzNLa2baM7pv8T5e9XXlUrIieuWgkPdbQVi+2GN3015CgOxYVve4K7tablV
	MNmbaaiK3aG+23p+qNn60R5hq3dgD932hX2B6/51oqKprSZwhzcXTb752Yx3Syoriyh9YC9xWmn
	4JHzCks/QmdWQWhBKVlWkZzz34Vk9W6C56503VL96TUvvcbE5fjraA/+v5uEGF2h+6bQN1ydUA
X-Received: by 2002:a05:620a:45a8:b0:94b:735:c04d with SMTP id af79cd13be357-94d8071dd3amr736056085a.56.1797462947752;
        Wed, 16 Dec 2026 15:15:47 -0800 (PST)
X-Received: by 2002:a05:620a:45a8:b0:94b:735:c04d with SMTP id af79cd13be357-94d8071dd3amr736048885a.56.1797462947154;
        Wed, 16 Dec 2026 15:15:47 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1439337e87.70.2026.12.16.15.15.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:15:46 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 01:14:51 +0200
Subject: [PATCH 20/27] media: iris: return empty Gen2 capture buffers to
 the firmware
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
Message-Id: <20261217-iris-gen1-fixes-v1-20-8ee658176c5f@oss.qualcomm.com>
References: <20261217-iris-gen1-fixes-v1-0-8ee658176c5f@oss.qualcomm.com>
In-Reply-To: <20261217-iris-gen1-fixes-v1-0-8ee658176c5f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3982;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=8K8NdvdAiLLXY6MviiaLhnUzqfOEmAOLs68+AH7PRtw=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIxtwadItWYc7DjrqyABDz3WLxIGYJzMM1D4ny
 znVtm9xJPmJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayMbcAAKCRCLPIo+Aiko
 1XGzB/sG9ISXU8AZP2qMKWAG62oqBP+/P8PadJdRh6d2gv8OQKK7NZorphXDZFqgy8UAIzfk+r9
 bPSby2P0CXwfHFnqHKTu5gzysRduEwldUzEu1V/082KZ5TC1LEN+cF8PMTN94PMV7mPxdB5vTLv
 ntycLdt7k3xzlMaCdNuT+O8p2yjM9XgDEwcROA/nBeS7wKeP2jPS4rOhW9odjQPmEhkZHFkwUCY
 b/fsFcBLv4REXoki7iD0ezwVZA/E+WPYVtKGN+maRiu9zJK0isubZAViNcLI+tpwuEIH5szHxsb
 txqEFtkIMWpC1gr6aSwaBftq9qwvBMucqVlpt+K0fIs2muwD
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: EjmP6d2HoJQPqzlfnQj4npJgvf-_tzK4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX7mXoas2hEyex
 hczqOUITjRledlk/GKWXSxhcbjuSZy7hTDlJJJ3wOamIhvuWSm4UHRHUFzouZ/Yp+l1qAgVGa50
 Bx9pONidSd+OAViadEAfcpczQnz3FzM=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b231ba4 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=Ma74aL6h8Socul6nPIQA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfXzOpr2A16P7oY
 27kwUoPYKBVDpWtYi2uJqcryccHSR7gbj+j0KdztP2EZXDFb/UcisuQRsGLNhmjhIeomI5VrvHE
 WAAXkgXjUGaFKxb6Fo1AH3o+q5te+sfEqBK/ONYBTZB0xPGWnbFKriqNpUBRbbxvLtVcEOzezQU
 eQVNHlENHdBKK6LGbEOphZDBqkTFU38GeyoY+ik3XL4VTwKBhEduQhrTc87eT3cbHiMs1qAowPu
 iec+BMIcZjybJGZRPxAjbOxI0MxlUg/2dAuTsWDz+OpZ303f2chEuRFWC+kS/z4NSEGFEVOerQL
 L6IJcLNceV0QtiSR0/6/QZriJXDkugAc3zf/L+uupCofwcHb0aDGXDgtqj9WutJppv+78PSDm3l
 svU7xmBGIp/OObFpcCCjUJABX9zsg8r1aC3R0tJZ3qTA1GnV8yU5pNG0uFOckJ0uIamKsFiTjOX
 xxk9G3wimmBr1g2BzPw==
X-Proofpoint-ORIG-GUID: EjmP6d2HoJQPqzlfnQj4npJgvf-_tzK4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092

Gen2 firmware hands back an empty capture buffer for each picture that
is decoded but not to be output: pictures with pic_output_flag unset,
pictures dropped by no_output_of_prior_pics_flag, skipped RASL pictures,
hidden VP9 frames. The driver returns them to the client with
V4L2_BUF_FLAG_ERROR set, expecting the client to drop them. That flag
only says the buffer data might be corrupted, so a client may still
show it, and FFmpeg does: it outputs each of these buffers as a frame.
Every frame it decodes is right, but the extra ones fail HEVC BUMPING_A,
NoOutPrior_A/B, NUT_A, RAP_A and OPFLAG_B/C, and 16 VP9 vectors
including the superframe and show-existing-frame tests.

The stateful decoder interface has no capture buffer that carries no
frame other than the empty LAST one, and these buffers hold nothing for
the client, so queue them straight back to the firmware. Buffers
returned while a port is being stopped are still handed to the client,
as are the LAST and PSC_LAST ones.

Fixes: 7adc11e6abf6 ("media: iris: Send V4L2_BUF_FLAG_ERROR for capture buffers with 0 filled length")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen2.h          | 2 ++
 drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c  | 2 ++
 drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c | 5 +++++
 3 files changed, 9 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2.h b/drivers/media/platform/qcom/iris/iris_hfi_gen2.h
index a6104e5278ba..e85a51d9164f 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2.h
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2.h
@@ -23,6 +23,7 @@ struct iris_core;
  * @hfi_frame_info: structure of frame info
  * @src_subcr_params: subscription params to fw on input port
  * @dst_subcr_params: subscription params to fw on output port
+ * @stopping: a port stop is in progress, the firmware is returning its buffers
  * @src_change_pending: a resolution change waits for the firmware to end the old sequence
  * @retired_dpbs: DPBs returned by the firmware that it may still read as references
  */
@@ -34,6 +35,7 @@ struct iris_inst_hfi_gen2 {
 	struct iris_hfi_frame_info	hfi_frame_info;
 	struct hfi_subscription_params	src_subcr_params;
 	struct hfi_subscription_params	dst_subcr_params;
+	bool				stopping;
 	bool				src_change_pending;
 	struct list_head		retired_dpbs;
 };
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
index f14bceabbffb..74fc23e9eefc 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
@@ -1167,7 +1167,9 @@ static int iris_hfi_gen2_session_stop(struct iris_inst *inst, u32 plane)
 	if (ret)
 		return ret;
 
+	inst_hfi_gen2->stopping = true;
 	ret = iris_wait_for_session_response(inst, false);
+	inst_hfi_gen2->stopping = false;
 
 	if (!ret && V4L2_TYPE_IS_OUTPUT(plane))
 		iris_hfi_gen2_free_retired_dpbs(inst);
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
index 07e9811d7d96..c39db04d02f5 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
@@ -398,6 +398,11 @@ static int iris_hfi_gen2_handle_output_buffer(struct iris_inst *inst,
 	if (!(buf->attr & BUF_ATTR_QUEUED))
 		return -EINVAL;
 
+	if (!hfi_buffer->data_size && inst->state == IRIS_INST_STREAMING &&
+	    !to_iris_inst_hfi_gen2(inst)->stopping &&
+	    !(hfi_buffer->flags & (HFI_BUF_FW_FLAG_LAST | HFI_BUF_FW_FLAG_PSC_LAST)))
+		return iris_queue_buffer(inst, buf);
+
 	buf->data_offset = hfi_buffer->data_offset;
 	buf->data_size = hfi_buffer->data_size;
 	buf->timestamp = hfi_buffer->timestamp;

-- 
2.47.3

