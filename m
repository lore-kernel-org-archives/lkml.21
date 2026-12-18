Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593230;
	b=0c8T4Vxkv6Ey3VIn9tCU6XMdyLA5DQiA53WMQUHUVZDF6aSo923g3TfV4/qFZ/Om4z9K
	 h9IrKp79UlfmZ+dRewRMYul+SnMqSuuATPeXl4avAPpxOMjku227tqF0oLkujbEkKP/3S
	 EiH4Er26vzLxPEjTS7RvFxnJU3S84Kbi6kpK9ac2RgI8ui3aIjK3y6gFJUhAoAcL/ZLTV
	 /9g1/JuWbf4+pK8BUYJUJ5cJ9ZwCpw3NMOmPHQhtAyUl8imBp+oieBlxA56b0dG6XazpP
	 AryphwZ4kKWjY0GChRE/6+N6kYI6RPBgZPp6ZCs08BwrmtD500hT8JJIbB+AiJ3rgmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593230;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=yXUIyEFedFFA8uJBpFH188FKR33uBVvEbD6z/EMMoC8=;
	b=MD9SC54fhlnls/oSQ30e8nYKWjMyaBxVoe9WBWRrOrebEB/aGNvom7ssQ4lM+qpUsaO/
	 /PqBerqBeNoa0vQCFEL8WQrXfMhdZkwfSxCSmt4hKwDR1EGtnXe39OwRk7pTZyCrl1giV
	 ejMEyn6MJUFXJjPyFGH5nwQdS3V1bx2C6nvRSKx0Qk9qKJzH/RdLPQ4OgoTrrGDpopGBw
	 PYHsBO4GFXZcZznBF04Y9cLiIjqW2sh93hNxQcn3TDMFG6+lLqLC17Xpdp2fDHRt51ydL
	 O2h6cIwgpgDqE8B69cS2BisJuVWsod8D1WBvt0Z7nXeqyrhRyVq7unRjZrl7c0vnF4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h6kIt+rX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TjgBqDBc;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCA98606A6AE
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:27:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCA98606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h6kIt+rX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TjgBqDBc
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QDUJ2853080
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:27:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yXUIyEFedFFA8uJBpFH188FKR33uBVvEbD6z/EMMoC8=; b=h6kIt+rXKo5zOTXg
	lJnR48jzvMMYo0S11ASrueGBOLNl0GWqycFfb5b5kWRVED9Qfyyb0Ks7Ay8VBCOL
	NZXpGQlewMpWrD0hgI7ZYdg4T91iSIpjN87ozloNW8tfhJyaE+JUrOBc7eua8vOj
	2/S7sDb1Z9MuQq/lIJ5qGac+ThDeKaMu7bS6UT6y1fifNTn+xctqDI9l8mzmluos
	6tUTkIYctna24HJUseGJidNvfwkFcfzcCoY81COMwZqFxH/oG55pV8dncpJ1Xl3S
	DPqN1hksmCIl9L0HObxomJfrEZY87vZEkjjXmrgbVErnqIu9NM4zWD6AilC0wMbt
	hlxqTg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb965s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:27:08 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94ff1ac3a60so120477585a.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:27:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797593228; x=1798198028; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yXUIyEFedFFA8uJBpFH188FKR33uBVvEbD6z/EMMoC8=;
        b=TjgBqDBcTH1nIhWdE+z73W7I6Toge8FziFUhPm/vGF0dMWeT5Wj5gef7XvFFUcJD+3
         a7gyI6lFUcTvzWlzVW7q+Ljmzawyw43UA05ZMu56gMMa+q74NmFkI9C+Usb+FKrxRb2B
         POrKSOH6JE8L9boDj0k10fxYkQ/mPL9du5dXry9IQprGD9xmh/uAA3BDNNeZjFoB4o2H
         Ytsxbcu+SIdeCWox/E35PbYunIt15zOwvLK1Bd9QlQGlSg9pIhwO5JmOxgbzpqX8t4wE
         G+sFyZDznC7KIjZe5sO6O7dzz7/WbY7C3i/d+793BIKMe6ETNMMSw0r6iUdKvJ7ZYnAm
         3zFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593228; x=1798198028;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yXUIyEFedFFA8uJBpFH188FKR33uBVvEbD6z/EMMoC8=;
        b=imNkAJcOL8Bv53nlLvYmEC6SJIGq6p5OD3iWrEjei5KKqjRGCQFVGeC86kSEeY4rJC
         295pDWyj+vC+A0YXN/0+XY9rU528WP0QvWFHtlTe1l+CW1DHrR9B4L/I6RuSehFEksU2
         kboqr/04TrSjfaLyi1smBUyKMSRuJVO2Q3bjGbmvodocuMS7oDVgzxc7IgmmB8bizc9w
         eLLduUNkFBpNINmPQuxhgzux2z7OOlKZgvf6Z/c+e/cfdALkgZVULX97Ej8OUQlryCNa
         CiCPoSqltJTEdqwka1AIR3TTPAZgCg/6I/MUzH4nHQi3LHofnXwgs3jFNQ/I9kXz0MbT
         eQ3Q==
X-Forwarded-Encrypted: i=1; AL+hErGbGYz4K98eX9yLGc4Dr+MU3SBfWzOy1MCb0Beg+zE2psZyiMTRXeUYxE6icsEz5GubGpxl2m/aYyd815k=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPmKBwC6Nt9Gci7p3ZDrpTqkQRZhJgiKB5w37PcKIXr3uFyj3m
	7Zw1qBcx+QGm70iJF9724qlTOliEMpmpnZWKKx8B9iaiPlorXPN81W2CL9X9SwmPaEucePUvK8P
	zcnCNs72cS6FLjGJnu7uvuP5x22qM3JNwo1Gow+7+QrivBwq57dE1/HIx1OEij2eFs0s=
X-Gm-Gg: AZFdTZdmGYsE0ovDzB8seBd8vwl+SqVOjFJdgHVyBvtcncRrXyf/ZX42CADmc/Sq7Xq
	3l72PcHGVG6k3xDv3nPvo95f8l+wkW0KkGOAi2Md5N3/QGEfWu/92D12UiJhHPTkNjmg/ir7AAT
	J0L4pnUmmsnR0yLsSsKWymm3bt499TxZBmKOJ1SeSrDtEpouRFCm/YYREc18X3qbAoPbL8Xxldt
	rOhCxcubPCyOz6sc64B9ZWfITgU/urmQZjdXbb65iTiQY1jEOtcwt+5UGTld/Ku/hix+TJDYLBk
	/v/zPEeinxQivKp/oPUph4lJxEo0jUp5M5D8xhxyyc3q/x4exTmjvhvyIhCiR3pthv19bYxtCC3
	EN9/SkhjRMJBSpdecN0Hjh0s8NkdQWWfvP5uzIcz6k0W5jJqWwbXU0zXOq2XtEa8uo8d6F9wpSk
	NikqEz8javoHzmIC3Qv3H6RRFRNzmIu3zwZfX9gDOLZELrIqa5LqJ+vfpXb0mksOBlhEyIuIqv
X-Received: by 2002:a05:620a:179e:b0:93f:22af:ccdc with SMTP id af79cd13be357-94e6a7603f9mr1198596885a.4.1797593228260;
        Fri, 18 Dec 2026 03:27:08 -0800 (PST)
X-Received: by 2002:a05:620a:179e:b0:93f:22af:ccdc with SMTP id af79cd13be357-94e6a7603f9mr1198593885a.4.1797593227707;
        Fri, 18 Dec 2026 03:27:07 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de496873sm18542761fa.15.2026.12.18.03.27.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:27:06 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:26:44 +0200
Subject: [PATCH 03/11] media: iris: use the HFI 4xx minimum buffer count
 after a sequence change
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
Message-Id: <20261218-iris-sc7180-v1-3-2600d5dd35b2@oss.qualcomm.com>
References: <20261218-iris-sc7180-v1-0-2600d5dd35b2@oss.qualcomm.com>
In-Reply-To: <20261218-iris-sc7180-v1-0-2600d5dd35b2@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Robert Ijtsma <robertijtsma@gmail.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2674;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=Pucer/1CLM6/5xEJmMKG6FrWHYs4vmCsgCdnBlHc5+I=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJRh/IugvmjijX1fwGoMriCg9SbuZ6A651J9ou
 Acw4/ecTy6JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayUYfwAKCRCLPIo+Aiko
 1U57B/0QAVF8rTacR7hTjgeka0p1fq7OkTpS9Qps7Un2Uan3sL0+OXtLlzNEhEE9sUSzDdaajjO
 yV4X3oX+EuCr1w7dnR6Ndp3dMtEDri4CKkzMff4U8kM5Iw0oV+MB+Q6erdVkJIczSMVGgTJa6Td
 tG8t57SvK/zdzAGCckrKteID87Nx0JkIOGm2pGUa01mPq7lxc/cnuGkYvRH0yZVrf+gTeRMVb6b
 aQ8UFpFv8zbESHDM3oRxX6aBnOGYwcHKeN0IWGSOjhATYXwdNB4yUNUTBzy0gfG6ZcVsJ4Vzhub
 bjS5y1jXtvF7k4+YfJlBNjgP85ewG5hfNRczIv44yjI0Uy6y
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: kuQzAhhGp2vd5XwnZ_j3hYGQytDMJzVT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NSBTYWx0ZWRfX4i9Xz74KnNCH
 GMioNNs3E7sjmYPHEhly7TqZ5V3xixygeQPzap2g+9UT0kyGrevyLnwbQ3BQGkBSqjJ3kfJAGn6
 /ZUi/yb/4rQvr1MLz0t1YeBoiLJDb/s=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NSBTYWx0ZWRfX9x2DA/d8Bb1J
 tuXcjgXR7G2LjxIw9+9r4uY15+5k4y8z9rf5Jt+v9j6MBxnM6ss+kbiNEOZm19wfZFbtEGKeQfY
 jxoEgnxqn2sOofhBad0hs2ixFuC8EAEQs2TpC0Dvmq9ruwu+Udsttywm1hl/vbaJbeFWBdWVinT
 ogoObZSYc6rDZTTYdz//GoroYtb+bZ24X0u+fKV4kxEzmGRWpEt5sXHpxVeBijfzR0zgLZLVBnZ
 Iks9RbDGi4hhtFgtY3vWMaEg+4Z8cMCRpKLcpPj26l4dahjo2V6M6JRVkF0GW2d40k7JTTpMA88
 /HDswXcyPZ63CqfLNFMJ3oOJ6LuvdpWhwSjJCPBQ6st+z/rSY9gNTdlOA5TmdKd3jdPI7c1VFz0
 B12uPVA0TNrdSua13zC5ZRKyOH08dJYCDyzxwxHCSs7iZQmzS8A9rhZwn64wt54tLW2x7rd4nXn
 vAw7Pp+ySGEiukY54UQ==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b25188c cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=7rZOKkeLVQi7lGMphp8A:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: kuQzAhhGp2vd5XwnZ_j3hYGQytDMJzVT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180045

HFI 4xx firmware (AR50, Iris 1) reports the minimum buffer count in the
hold_count field of HFI_PROPERTY_CONFIG_BUFFER_REQUIREMENTS, count_min
holds the host minimum and is zero in the sequence change event. The
event parser also always reads HFI_PROPERTY_PARAM_VDEC_DPB_COUNTS as five
words, but the SDM845 firmware sends four, so fw_min_count is read from
past the end of the packet. The driver then programs too few OUTPUT2
buffers (4 instead of the 18 the firmware asks for on SDM845), and the
firmware crashes as soon as the decoder output port is configured.

Use hold_count on firmware which reports its buffer requirements, as
the Venus driver does for HFI 4xx, and ignore a DPB_COUNTS entry which
does not fit into the packet.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index ffa98139f0eb..b0e275125e3c 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -19,6 +19,7 @@ static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
 	struct v4l2_pix_format_mplane *pixmp_op = &inst->fmt_dst->fmt.pix_mp;
 	u32 num_properties_changed = pkt->event_data2;
 	u8 *data_ptr = (u8 *)&pkt->ext_event_data[0];
+	u8 *pkt_end = (u8 *)pkt + pkt->shdr.hdr.size;
 	u32 primaries, matrix_coeff, transfer_char;
 	struct hfi_dpb_counts *iris_vpu_dpb_count;
 	struct hfi_profile_level *profile_level;
@@ -79,7 +80,9 @@ static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
 		case HFI_PROPERTY_CONFIG_BUFFER_REQUIREMENTS:
 			data_ptr += sizeof(u32);
 			bufreq = (struct hfi_buffer_requirements *)data_ptr;
-			event.buf_count = bufreq->count_min;
+			/* HFI 4xx firmware reports the minimum count in hold_count */
+			event.buf_count = core->iris_firmware_data->query_buffer_requirements ?
+					  bufreq->hold_count : bufreq->count_min;
 			data_ptr += sizeof(*bufreq);
 			break;
 		case HFI_INDEX_EXTRADATA_INPUT_CROP:
@@ -94,6 +97,8 @@ static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
 		case HFI_PROPERTY_PARAM_VDEC_DPB_COUNTS:
 			data_ptr += sizeof(u32);
 			iris_vpu_dpb_count = (struct hfi_dpb_counts *)data_ptr;
+			if (data_ptr + sizeof(*iris_vpu_dpb_count) > pkt_end)
+				break;
 			event.buf_count = iris_vpu_dpb_count->fw_min_count;
 			data_ptr += sizeof(*iris_vpu_dpb_count);
 			break;

-- 
2.47.3

