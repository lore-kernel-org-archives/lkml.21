Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330319;
	b=nXvqj2ZVl35gkLByMK7HTW082Y3iU0j+IhKnHtnOTDm9GZthJWmUqwfKCs5mhI/U3Tk+
	 sgQxB1hcheEbtGxl9qnh4tSrBhsdn25w894vmhEKOy5jYtHFnpyUY5huc+EYDqDAhfYQM
	 PNao2nLJI+7JT9ZQJV+VSVpShElEEfSVR0rnbF6SQkqDART+ak4W31ZyU+LVUf5HDFf0C
	 d6tJ94cmFyq6TpFL6RvZ1ZhdprQJVKiZ7YXhy55NM6z96CJX45a+EkXXQK3TIPM5KLsQj
	 HukO/MOkd/QMwNYcieQbLBbBn2e+q1nZRxKNH3VZuUWRVK6SomZ1SouLbNBUS3Ulh0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330319;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=PHJEv8/LoiCSNpuEiN2edUFjEQ+m1rHXgwnwEl3IV3Q=;
	b=qSslZ1VJh/T2tT28N5m1Q2rbzog2VF7gvX8xRi9/0C6ppccC1gOlMWWZ5/4mrE0eQDeC
	 B9PElMtLAHYKUJk2Qq+ZVdPxOusTKM2fJzVPiW4Yfg44vGYjCSQ4kghBCJS3DtIkRF0mk
	 8iWsFIvj+D/pdqKMF9X6oQix0AKXzQsv4vKt2Cc6GxQDW8zzf65Ro9pNHqJYfVlqpCC8n
	 cS9ketzfZrpOZgD+IYwf8GOYm+OqR6+7v/eGUvGqVkPavO1SEC9vmxmsTKGD352dS+BZ0
	 x8Wvkv7dPyMEu8FeKp24ovqKEtTwCg15xywWMOITj1/xefb3f8nKTbt2xG8MrN+YyCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="boGf//a0";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OSvuXpQ5;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCFC7606A6BD
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:25:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCFC7606A6BD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=boGf//a0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OSvuXpQ5
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9NOlx2763032
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:25:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PHJEv8/LoiCSNpuEiN2edUFjEQ+m1rHXgwnwEl3IV3Q=; b=boGf//a08jjh0lfU
	RjQR6niWnXjbSEVRuEid620PlQAfe7sZhyGWT3utNgFo5v/I/dgKIj9nUteOuF7s
	HPR4ZWhEE5ZdimqlnWQYaLBgceXj542+eipKEcpkraY7Ski5M5lDaEGCNDt7w4d/
	Yoc+041qSIQDV6uqDheiNG7ZwH8GQKFuAc2ZDZVMpI96lGEklFeb8KUU6z4Sxn1W
	CXyk5S7uVpXvVvLoVXfS5QSllszczvWL10gT8qRXMZKjAt+FXkGptEG237XfzHai
	EnadPxEAtf9hQ1HTFtoNVOfqx/2r9o7GPvDbTu3iDflT/RA1vgDKzlATRKt3a6oJ
	EmGoxQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5sasp7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:25:17 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5364f562140so10873781cf.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:25:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797330317; x=1797935117; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PHJEv8/LoiCSNpuEiN2edUFjEQ+m1rHXgwnwEl3IV3Q=;
        b=OSvuXpQ5lAGmcGva/zph4Qki69a2sOKu+Imi1684cd0gYoFGn7I4g4mhmXduUCiT1W
         d3FLRYYYwMgqkPBC+zcLpeuhV3dOJ2eHtaqWTnnjDsa+Gk/YAUDc8dZVDB8hLrWOEQZv
         Vn4+KkJ1CHOZ7SysgRP05u6TMLKVQzV9JjMlfblLYnnupsnRL4rQeIaKd8dQNQ1OHI4F
         29tOev8kQSQECBpej+8BOmDx6HtZd0ETxex7m9QoNPvfiBDu+wmtOuW1ZrUfeVKx27bV
         cXE4ry23i7LdqGlgxWSurJNsyidKnJLafsdHa27U8LdCVNAXepFBo4VoLtH/eH5+iqGq
         Upyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330317; x=1797935117;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PHJEv8/LoiCSNpuEiN2edUFjEQ+m1rHXgwnwEl3IV3Q=;
        b=xkFdDF1R2wy/YyNu/3TPg37tuekF6fvYHEsYGElZHmHiIWycVq4StaU59N8CqqOSKK
         J4zGekbCRmqPlAzrR6gQATGsXOiheswCZf3xmGrl/A6iyeIdyatpQTciljT9hX3xQbl/
         YPgD/A00SpzLAExghBWkAjV7Tbv68q1F3bF5Toky4+i1UkuMQR3rZSeH9t7O7Qxz3UYS
         +UWuiBUDcLaQvvR4zVEtT3wM+enZkKVD8nJmiStnghWPBtDUufw//J5dxEESG5UOXOEH
         Ni7UJMp9WpVVIcVhoOIWJlOETGHiM5rauY/dsqX5G9+ENKm+LmNPRmmplzfdcjOxbEcA
         wLWw==
X-Forwarded-Encrypted: i=1; AL+hErHDCw8zUzoYKHokK/pvya1D050vcdjyrAzHPXkuWdOaozA3HpV5jkQ4XqEW7w+A7aE99o1DYJJIVi+9v1s=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZhpcxiQw2CiaWPen4tDtABsUjcWGpzUPUSc4VBJcAKbXe/toQ
	Nxrj0Hnn6wzzg/ScJyBuj9rVz47XnT/ZpBUdGirtCRfyq4bz6WOVZIAEFs5NfXmj+RSKKW5YbwP
	1FsWluBvRYGH7JcRmi/H8snvJM7MgjNvOxUb0rmdqef5mBF3yR2Ebmtb+YGhBTAP+7YfWk6JV32
	/iPQ==
X-Gm-Gg: AZFdTZfkaU7oxck39T2d7/REcXO+ZwchGZZzphvcRQ7PPQGYs0V51x+GZLjQWFTF/55
	TbhKccRRyeESXmbO5qw8Ps8g/skdjIzADq5KIJaG2gqiHzpbU+gsADjk9wmn7fnpeaG2LgOGgki
	l3hCX0Mns6jEGByTbwYL9YtYwmW3UVE8TSYhUiX9nIq26qOF8dQWk4DTMvExUr0OjsHKzOChVyo
	DQXUn+bwxAyapqla//XTlouwQCrDJDu4Kau2j3YXa/kUfCb5Yhf4SyZp8poFS9QNiHZfZu1glv4
	oCC75BrBj6392Zny8hApJ7jJkdGgR2xrU6hCBcki9p+yFTSHlJzgTLt/Ei9nbRemCDn3vEBsFvy
	HsN8k8jdpbSzRwxTA70EJRp6K0SGE6UnOT4SJdo/jepOWMFFK1AMkvsrIsP8AmasRmYCLlnPi44
	C36RzRrITTZ+RIkb+ZRREQ8/0zC5f1ceKTWk0XMEh+PZPm4pqVvaJd6bP8Gxnhp0Qk3rTG03YTv
	0AX7X1wDGbV/fAyMqtNeL5IdhjcEonIO7D2kpA=
X-Received: by 2002:a05:622a:5a18:b0:560:2216:960b with SMTP id d75a77b69052e-5602fdfd85bmr27990051cf.5.1797330316904;
        Tue, 15 Dec 2026 02:25:16 -0800 (PST)
X-Received: by 2002:a05:622a:5a18:b0:560:2216:960b with SMTP id d75a77b69052e-5602fdfd85bmr27989701cf.5.1797330316326;
        Tue, 15 Dec 2026 02:25:16 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:1de7:174e:8f08:d5c7])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c803625fc5sm558981a12.3.2026.12.15.02.25.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:25:14 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:25:01 +0100
Subject: [PATCH v5 10/15] media: qcom: camss: Stamp the buffer the write
 master is filling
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
Message-Id: <20261215-camss-hw-ts-v5-10-122f2ea5108f@oss.qualcomm.com>
References: <20261215-camss-hw-ts-v5-0-122f2ea5108f@oss.qualcomm.com>
In-Reply-To: <20261215-camss-hw-ts-v5-0-122f2ea5108f@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfXzf1NTkE0Ep/e
 Hh46NB/csUSnsdk/u/6UnwYGKw3HXoYyXzYvBZAE0pGn9u9Qxv/ZEMCeXQSV5uzPcKtgyStcqHv
 QAbPLw3pZAO+DKPANBzAi+ccLaDnEn4=
X-Proofpoint-GUID: 9nmARJ6j43moxAH9R5Ir-wr3e166IvQA
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b21158d cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=kJHroovViXRfvOx3rJoA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: 9nmARJ6j43moxAH9R5Ir-wr3e166IvQA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfX7sL3wowE/NRW
 iKpPyzAvopqYvLo2XA3/fyZHNRnsUXQc1K+GuVYtMioQh7KCFP8pL4sDRAqZFuX+3i5KCFxRZ9j
 kbtXi/9E+F3rzqTH7dbehL3DkmZzT5egMCustIikzYJLddfOwPFjPOO/TDqy6DQEK3Tqd4C9BQa
 eVvSL54Ou1UVEpNdlpQu1fjYnGO7w4dkOTFT11UQ4FVsLQMwZUxuYJbRFfU7GT60L3/Tr96tw+M
 SkAgp2+K2vyLkLJLLTjZDlpwj00wiOGcD57p093rS+UTbpQHNfvf7wVbaFu9WVISfTVX/tSmKJv
 ZXBM6g+hUj009ERnBDRSyUzFw+TzkL39aU77HNWz+OT8ZF/Hn3ScAE79zy+1n9X8+UH0dgqY3Q3
 9w3zRM5zGJW5OtJ8bQohnRatYMKGgWCiwmmaQUf+Y2crpH4hvyoqN9NwkpIhySWoZsrE+RM3zZI
 +Bx0RydLA+0bEWjtkPQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150041

The SOF timestamp is read at buf done and applied to the buffer that
just completed, which assumes the frame that last started is the frame
being handed back. With two frames in flight that is one frame out, and
the state the CSID published may already describe a later frame:

  SOF_0 BUF_DONE_0 SOF_1 SOF_2 BUF_DONE_1 BUF_DONE_2

BUF_DONE_1 reads back what SOF_2 published, so the two buffers end up
carrying the same timestamp and the same sequence number.

Describe the buffer from the frame start instead. The CSID calls the VFE
from its interrupt handler, once its SOF state describes the frame that
just started, and the VFE asks the write master which address it is
filling, matches it against the buffers the output holds and stamps that
one. That leaves vfe_buf_done() to describe only the buffers nobody got
to, which keeps hardware without an address report working as before. A
zero timestamp is the sentinel for that, which vb2 guarantees by
clearing it on every queue.

Buffers are filled in order, so a frame starting into the second slot
while the first has never been described means that first frame start
never reached us. Say so rather than describing the wrong buffer.

The CSID keeps running until its own stream is stopped, so a frame start
of the stream the VFE is tearing down can still arrive. vfe_sof_notify()
takes the output lock, which it needs anyway to look at the buffers the
output holds, and rechecks there that the output is still on.

Suggested-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-csid.c | 13 +++++
 drivers/media/platform/qcom/camss/camss-csid.h | 14 ++++++
 drivers/media/platform/qcom/camss/camss-vfe.c  | 66 +++++++++++++++++++++++---
 drivers/media/platform/qcom/camss/camss-vfe.h  |  9 ++++
 4 files changed, 96 insertions(+), 6 deletions(-)

diff --git a/drivers/media/platform/qcom/camss/camss-csid.c b/drivers/media/platform/qcom/camss/camss-csid.c
index 4d435407c8e6e9c5fd86c22bf1972e39169d36b5..8f74cd3a05b062e86fd062f65595f7c517e1bde0 100644
--- a/drivers/media/platform/qcom/camss/camss-csid.c
+++ b/drivers/media/platform/qcom/camss/camss-csid.c
@@ -27,6 +27,7 @@
 
 #include "camss-csid.h"
 #include "camss-csid-gen1.h"
+#include "camss-vfe.h"
 #include "camss.h"
 
 /* offset of CSID registers in VFE region for VFE 480 */
@@ -1395,6 +1396,11 @@ struct csid_sof *csid_get_sof(struct media_pad *pad)
 	return &csid->sof[csid_pad_to_port(pad->index)];
 }
 
+void csid_set_sof_consumer(struct csid_sof *sof, struct vfe_line *line)
+{
+	WRITE_ONCE(sof->consumer, line);
+}
+
 static u64 csid_timestamp_to_ns(u64 ticks)
 {
 	return mul_u64_u32_div(ticks, CSID_TIMESTAMP_NS_MUL, CSID_TIMESTAMP_NS_DIV);
@@ -1484,6 +1490,7 @@ void csid_sof_event(struct csid_device *csid, unsigned int id)
 	/* Read before the sequence number below, which arms the first SOF */
 	u64 ts = csid_hw_sof_ts(csid, id);
 	struct timespec64 sof = ns_to_timespec64(ts);
+	struct vfe_line *consumer;
 	struct v4l2_event event = {
 		.type = V4L2_EVENT_FRAME_SYNC,
 		/* Ignored until the core takes a driver provided timestamp */
@@ -1495,6 +1502,12 @@ void csid_sof_event(struct csid_device *csid, unsigned int id)
 
 	atomic64_set(&csid->sof[id].ts, ts);
 
+	/* Internal notification, while this is still the frame being captured */
+	consumer = READ_ONCE(csid->sof[id].consumer);
+	if (consumer)
+		vfe_sof_notify(consumer);
+
+	/* User notification */
 	if (atomic_read(&csid->frame_sync_users))
 		v4l2_event_queue(csid->subdev.devnode, &event);
 }
diff --git a/drivers/media/platform/qcom/camss/camss-csid.h b/drivers/media/platform/qcom/camss/camss-csid.h
index e9c22b985011431766bcf3c7b45834ba6532a6da..29b3b39132cdb867d6a3967106940a066bc66cc0 100644
--- a/drivers/media/platform/qcom/camss/camss-csid.h
+++ b/drivers/media/platform/qcom/camss/camss-csid.h
@@ -165,14 +165,18 @@ struct csid_subdev_resources {
 	u8 id;
 };
 
+struct vfe_line;
+
 /*
  * struct csid_sof - What the CSID tracks at start of frame, per src stream
  * @seq: Frame sequence number, -1 until the first SOF of the stream
  * @ts: CLOCK_MONOTONIC time of the frame start, 0 until the first SOF
+ * @consumer: VFE line to tell about a frame start, NULL if nobody asked
  */
 struct csid_sof {
 	atomic_t seq;
 	atomic64_t ts;
+	struct vfe_line *consumer;
 };
 
 struct csid_device {
@@ -316,4 +320,14 @@ unsigned int csid_index(struct csid_device *csid);
  */
 u8 csid_hwid(struct csid_device *csid);
 
+/*
+ * csid_set_sof_consumer - Ask for a VFE line to be told about every frame start
+ * @sof: SOF state of a CSID source stream, as returned by csid_get_sof()
+ * @line: VFE line consuming that stream
+ *
+ * vfe_sof_notify() is then called from the CSID interrupt handler with @sof
+ * describing the frame that just started.
+ */
+void csid_set_sof_consumer(struct csid_sof *sof, struct vfe_line *line);
+
 #endif /* QC_MSM_CAMSS_CSID_H */
diff --git a/drivers/media/platform/qcom/camss/camss-vfe.c b/drivers/media/platform/qcom/camss/camss-vfe.c
index 4e0a75f5652e6a487ac1feb0747b3a5dea29efea..6b5983681b592f536c68f2f5b7a14d812f7450c4 100644
--- a/drivers/media/platform/qcom/camss/camss-vfe.c
+++ b/drivers/media/platform/qcom/camss/camss-vfe.c
@@ -455,12 +455,15 @@ void vfe_buf_done(struct vfe_device *vfe, int wm)
 		goto out_unlock;
 	}
 
-	if (line->sof) {
-		ready_buf->vb.vb2_buf.timestamp = atomic64_read(&line->sof->ts);
-		ready_buf->vb.sequence = atomic_read(&line->sof->seq);
-	} else {
-		ready_buf->vb.vb2_buf.timestamp = ktime_get_ns();
-		ready_buf->vb.sequence = output->sequence++;
+	/* Tag TS/seq info now if not already done */
+	if (!ready_buf->vb.vb2_buf.timestamp) {
+		if (line->sof) {
+			ready_buf->vb.vb2_buf.timestamp = atomic64_read(&line->sof->ts);
+			ready_buf->vb.sequence = atomic_read(&line->sof->seq);
+		} else {
+			ready_buf->vb.vb2_buf.timestamp = ktime_get_ns();
+			ready_buf->vb.sequence = output->sequence++;
+		}
 	}
 
 	index = 0;
@@ -491,6 +494,54 @@ void vfe_buf_done(struct vfe_device *vfe, int wm)
 	spin_unlock_irqrestore(&vfe->output_lock, flags);
 }
 
+/* Retrieve the buffer starting at a given address. */
+static struct camss_buffer *vfe_wm_curr_buf(struct vfe_device *vfe,
+					    struct vfe_output *output, u32 addr)
+{
+	lockdep_assert_held(&vfe->output_lock);
+
+	for (unsigned int i = 0; i < ARRAY_SIZE(output->buf); i++)
+		if (output->buf[i] && output->buf[i]->addr[0] == addr)
+			return output->buf[i];
+
+	return NULL;
+}
+
+/* On SOF, associate the current buffer with the seq number and timestamp. */
+void vfe_sof_notify(struct vfe_line *line)
+{
+	struct vfe_output *output = &line->output;
+	struct vfe_device *vfe = to_vfe(line);
+	struct camss_buffer *buf;
+	u32 addr;
+
+	guard(spinlock_irqsave)(&vfe->output_lock);
+
+	if (output->state != VFE_OUTPUT_ON)
+		return;
+
+	addr = vfe->res->hw_ops->vfe_wm_curr_addr(vfe, output->wm_idx[0]);
+	if (!addr)
+		return;
+
+	buf = vfe_wm_curr_buf(vfe, output, addr);
+	if (!buf) { /* the queue has run dry */
+		dev_dbg_ratelimited(vfe->camss->dev,
+				    "VFE:%d line:%d SOF while no buffer ready at 0x%x\n",
+				    vfe->id, line->id, addr);
+		return;
+	}
+
+	/* Buffers are filled in order */
+	if (buf == output->buf[1] && output->buf[0] &&
+	    !output->buf[0]->vb.vb2_buf.timestamp)
+		dev_warn_ratelimited(vfe->camss->dev, "VFE:%d line:%d missed SOF\n",
+				     vfe->id, line->id);
+
+	buf->vb.vb2_buf.timestamp = atomic64_read(&line->sof->ts);
+	buf->vb.sequence = atomic_read(&line->sof->seq);
+}
+
 int vfe_enable_output_v2(struct vfe_line *line)
 {
 	struct vfe_device *vfe = to_vfe(line);
@@ -538,6 +589,9 @@ int vfe_enable_output_v2(struct vfe_line *line)
 			ops->reg_update(vfe, line->id);
 	}
 
+	if (line->sof && ops->vfe_wm_curr_addr)
+		csid_set_sof_consumer(line->sof, line);
+
 	spin_unlock_irqrestore(&vfe->output_lock, flags);
 
 	return 0;
diff --git a/drivers/media/platform/qcom/camss/camss-vfe.h b/drivers/media/platform/qcom/camss/camss-vfe.h
index b0921e348f2c73a5533c196400c70da187be2cee..6381585487bff1f386b9f1c07419862641fe1911 100644
--- a/drivers/media/platform/qcom/camss/camss-vfe.h
+++ b/drivers/media/platform/qcom/camss/camss-vfe.h
@@ -122,6 +122,7 @@ struct vfe_hw_ops {
 			     struct vfe_line *line);
 	void (*vfe_wm_stop)(struct vfe_device *vfe, u8 wm);
 	void (*vfe_buf_done)(struct vfe_device *vfe, int port_id);
+	u32 (*vfe_wm_curr_addr)(struct vfe_device *vfe, u8 wm);
 	void (*vfe_wm_update)(struct vfe_device *vfe, u8 wm, u32 addr,
 			      struct vfe_line *line);
 };
@@ -290,6 +291,14 @@ int vfe_enable_v2(struct vfe_line *line);
  */
 void vfe_buf_done(struct vfe_device *vfe, int wm);
 
+/*
+ * vfe_sof_notify - Retrieve SOF information for the buffers currently being filled.
+ * @line: VFE line consuming the stream that started a frame
+ *
+ * Called from the CSID interrupt handler on every start of frame.
+ */
+void vfe_sof_notify(struct vfe_line *line);
+
 /*
  * vfe_get_output_v2 - Get vfe output line
  * line: VFE line

-- 
2.34.1

