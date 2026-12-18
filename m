Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594978;
	b=wDHJxfTNSDthrxvQ8AcNCp6JcipNVdX5v4x4e7ruzmiztnBfmS0FVMXo2u+wVvBKNjLo
	 bU9yVCMdwdmPmWMPPNIxjK4iKvd5TJ/EWI2/WUsm0E6UIKrNBULi9YMT1fhNYYmunZ24d
	 imN961d1qeeX7bNHQqP/24fLoUAhEDezNd/QZhhMK6HoNnoQZ1xSvoHajPIpeG4D++1T4
	 YviofihdIIviZubHtAMUtnROFtUuaQJBRw9YEt4pdC8P3ljGJ69VPDdmdr3KKL8UaFPGQ
	 44Dze1T6hyiWZalDxqSpIEbMyqlBitr/bK9vSfJS/vhrahEScJzLAx+IMnPJBofz2Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594978;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9NUyyxE98uH5B+BmZMMqh0kv1Cgk6o2n/3T0UHcSHbQ=;
	b=m94bJ1ay7gRxEHLvNoZ6vSSem1DT87V7ADj3QV8VNEITcR8btjLRiCW1rVYnW++Iv54o
	 FHSriuTeirShgH/jA3I9RXqImuWPIhdwoFwrU5dKG3C0atUb1aj526QVvTxYGFp2gix2s
	 QknBBMPYgL5hncwNy/lj8coG1mqOf6hqnHkz0QrA8lEczr3jD7jFnSt2OzliwVE5XQ7EP
	 hTV937k8JrMvn8zAPGohC243JGXJ0EhaylTuoAOp9mns5m5npTQqrCUn2QsKWMGgiHEvX
	 zpf2CaANRuhf96y6uO9QiZHwEQuEjxwL3G8C0G9o4QOSqEO3kZr/SMBSyI7fH8GgwoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mnxwKceE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T+vgNde1;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F889606A6A8
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:56:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F889606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mnxwKceE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T+vgNde1
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfsRD1523781
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:56:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9NUyyxE98uH5B+BmZMMqh0kv1Cgk6o2n/3T0UHcSHbQ=; b=mnxwKceEPiT+VdHh
	yE749ckd5zEYlFoy7z18XcwBB9zDvC1NVBOPYkdENAsJpG8MNrA20MwUgQkv4VzD
	D1K8GAHRH8ZDg5FTtx9z2VOrvGwoPPvd5iXIYS9ICrZdwE6e9EM8t3NG6Ro2BsQo
	v+VjwVITqrhnpc3CireuY0dTbfCjdd5PWUsjNoxewj0J90rt1M15BQvDMMP+nJtu
	LYwZ2j3hdolKEvf+6LBmQ/s6sAMsFSFcoUXX4sJ3+IEaPYnde2N+98oNK5Tm2bI7
	FHah/m0FszLdz+ChBlKTXXOj4ScSHyuWBwBsdxGa3FLyhQhKXIXWu6j1q+l1+DYJ
	x440AA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp5hugch-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:56:17 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f5844e383so359485985a.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:56:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594976; x=1798199776; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9NUyyxE98uH5B+BmZMMqh0kv1Cgk6o2n/3T0UHcSHbQ=;
        b=T+vgNde1X9kbtDVvb6iU0IovVRfXC5uNxlRY7dnttwf6P/8AbTKDMFrqJz2jleY8yj
         J+Jrt3QF+ak+gEBJMmJjtvUwM+MPpGlUWkrxJZP0R5nk15O4YHgUYrTTGEVdSS81DfFs
         WQjrlgBNvSDDKjyO6ZEorFHOMAmmyoP32+Z3bQLluzjjuzOwzoZt2QC/W2qSFHy4h1eV
         WGSpLFUQ5mCOytqjr1muo0w8I6byEINBY2aJHAq+osnXiJ08/OYARrDNipTv18JeH4Vq
         g8ELnZACdpQDxHCbNNqk2ZeNMkUNhpUPNaDKg5xFgcidQTaqvFtYbMR/KDCgyzS6/Cny
         X52A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594976; x=1798199776;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9NUyyxE98uH5B+BmZMMqh0kv1Cgk6o2n/3T0UHcSHbQ=;
        b=QPiqSpO5K9XaUY2IiISN2lviAiWA5xEA4+SM0ebrbJKUDHNeya6g/Igc5mOtemJn5V
         EIY0UFjtSSWPS2Ctsmu9AuOP5qOKER74ATPzqleLWHs+pbH+cHVZrSlb91EgA8LJs+Sd
         6iRLhuRV6ypgcCksdAiqTkfTR+5al4HlnN5jmWNi/3zeuISOapqT+akok2yp+NKSfBmA
         bVhw2hpfGuddFr3K6AeTmXGmg7V1bNA7WSc0LwZhuhR5Ss43IkROidrcCtoDP+sksnV8
         pcygYPo7ySEiWtTfWYwVqMOsDoXphlD27eedS1nqwN8BadXHekblSLTy19xY25fh0y/w
         irAg==
X-Forwarded-Encrypted: i=1; AL+hErHq2qK9dzq0nnxKDC0Ht21NCJVWUtv2BA3Gh4GWVYSCYx6fSat0ab6w5+qDx1W6dCiDkfe3f1X3GQtXLiY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXpfvMQoc/IbU17eezUSd2upyb9Wm4myDypVMgnHtE7HVgEyz7
	cOte21TfN9JBnBARzwVCVIOL9jSEoQLRhzMAeNML9+xoeL6ZCzf/30egDmUlq/92pL2hUQqElbj
	4F+ANML8rYF8AIe3HIBD4M0FBd8KiJAMvxVjrmBmtRerMr6otj0Cu+MstyYJ78hP7aeI=
X-Gm-Gg: AZFdTZe904TGQ/FXgO5M6UBzsvINh8M+sYAOqrGtol9/se5tqTrrco9nvmjVgdweGb/
	Qr+6x8kvaZfjm9bzrtusNGbae68KRHizI1Gx3Kiv7oleoHrOL6xfGKbA1U5zuSB6tsW5yLlhPqX
	4lXMALX5xc69vxP+vygMbpkTpCufv1gkRPdqPWoPN6QA28u9xvnY0REkXHn86BnqyTBMG1agiHc
	HeP+9dxsb5vDo+IfxM6fXuPny+XYQrDNA8ivXUhjRMPWrCtxJhP2jPFeJMMBwJfFU0PbZvp9/ab
	0zOITwVIPxGx1vLcrpt/SoEL7uAx1KG1PkRP9gORD/qG/pmb3v2wBMkz0Pft49G5MbvcFn9YaeE
	3t+HIruyakBY7B4Ryox7K0Sd6M4qmituRSwgcNo9AyY4qrJqnqN91qfvEnKnVZrDTftmSa09bbr
	f1f1gYgOy7eqP4CAPKPjF3CLQUsclLjQ7PiqgehOscrpZkHfbroWoUSGiGkKp5GiLSCgQ+m+Ja
X-Received: by 2002:a05:620a:28cc:b0:94d:7587:2d76 with SMTP id af79cd13be357-9504d8002f9mr348753285a.43.1797594976493;
        Fri, 18 Dec 2026 03:56:16 -0800 (PST)
X-Received: by 2002:a05:620a:28cc:b0:94d:7587:2d76 with SMTP id af79cd13be357-9504d8002f9mr348750485a.43.1797594976095;
        Fri, 18 Dec 2026 03:56:16 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c569802c1bsm536625e87.44.2026.12.18.03.56.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:56:14 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:55:37 +0200
Subject: [PATCH v2 14/26] media: iris: free the DPBs the Gen1 firmware
 returns after a resolution change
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
Message-Id: <20261218-iris-gen1-fixes-v2-14-5eaaf1d8b652@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2296;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=15VMOIn7CKsXERVQEtj5TiCcx1za795NlPZyZl5ffqs=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJR84Euj7UK3RXb4xGH3iaqt32zNDTL9Uux1Ic
 eQEjY/mSHCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayUfOAAKCRCLPIo+Aiko
 1QQTB/9T/tfQQp+yBSGUwQjCvjPvAJ1/Ij4RgFoHNwA1mF12BUiH4RLUg0sVb9lR7qmAnfTlBmO
 r7GImTS36SHmbBobTHHUjFAAvWk5VJ4hFFx5gmmYhos6aASDnu50Loab231AfT/zQ+FYql6UyGy
 HV1n5ZxTxvohCRv4fqUctLDF+BdKhDr3TBcuVLyaasPhKFZW/ALs5f04Ek9w5bUxOuTeGR4OrCY
 Ox+IHO6Ydb9Bvng9hUpLgB3/d2RQHnWnwFAnum8Zp486EAvM5x2IYZw3p48ybM/Sxx2wX4QNXPs
 /0lT5DTQ5oE6xAyK16Uhg6ZWOttMKXrMmsDcatCgWt0jkz0m
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=L/2I0OT8 c=1 sm=1 tr=0 ts=6b251f61 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=uWSumr-rqZn6uDwCHqUA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: 5RPy8z8YjWdyMHjhRFylAN-cQxh3cyJY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX0oji+vNxFDkd
 a6ougu6gp4JQD0hThxjJht8Y8RuLgCzDzH7OWScbqm1libg1xiuCs5iMVIKtm5eFUgGzEXPkDgO
 uooXQe15N8DJQILhrBuIDc+PPSSRrZ1JUFW+/j9CMLZdSi1yutWuOOlKOPUyXLm940/UQ22L31p
 VG4VX6LhwghQdgIFlln70WYYxlnwDXTr1h98h3f3XjKzkVoAWxygjKv5gjoRxy20DjqOrivf776
 Fi6PgzqNW8HEEPkHNNQXualTWLwmEZ+3rFLvFfbSL/8QILQTuirrkIEwtJCD8e7BWA6tjwMelhs
 gLVr1MuOn+gxl15RdYPH1ii0Wb/iF/kptsZzcvm/90rfay4Y4MoVFijKzIQZutucv0mT2+vb8zJ
 UNLjXkM9Oky7bx+ptRVDi7YhmN1NLXF1pOtiUtZTYtxyvWMwD3y42oR2gxch6ZYe0nVlHV3v4H5
 XYYtm+JhAlTec55dd1w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX8rHsQmpJVS+e
 hKPQ10DGzhifX/4tFMbgSjMoAbBjVDGSTCVbwZg8Y09o0Yz5ygr9o5pp7uHMmaQUaGtvv0E1diH
 /IZk+LJEFJU9yySFcZAoec0CZihE/7c=
X-Proofpoint-GUID: 5RPy8z8YjWdyMHjhRFylAN-cQxh3cyJY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180047

vp90-2-22-svc_1280x720_3 crashes the Gen1 firmware on QRB2210 RB1 and
on QCS6490 RB3 Gen2, after a resolution change that needs bigger DPBs.
The firmware keeps some DPBs over the change, as references for the
next frames, and iris doesn't destroy those. The new DPBs, however, get
the same indices as the old ones, and a DPB returned by the firmware is
looked up by its index. A new DPB coming back is then marked as an old
one being returned, while the old DPB is still in use, so the next
resolution change frees memory the firmware is still reading from.
When the old DPB itself comes back, iris treats it as a free DPB that
can be queued again, although it is too small for the new frames.

Look the DPBs up by their address, and free a returned DPB that is
smaller than the current DPB size instead of keeping it for reuse, as
the downstream driver does.

With this the svc_1280x720_3 decode no longer crashes the firmware on
either board: 6 of 6 runs complete on each, though the output still
doesn't match.

Fixes: 7c452ffda30c ("media: iris: Skip destroying internal buffer if not dequeued")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index 7f32c16f75a9..94c40209c32a 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -447,8 +447,7 @@ static void iris_hfi_gen1_session_ftb_done(struct iris_inst *inst, void *packet)
 			if (!(iter->attr & BUF_ATTR_QUEUED))
 				continue;
 
-			found = (iter->index == output_tag &&
-				iter->data_offset == offset);
+			found = iter->device_addr == uncom_pkt->packet_buffer;
 
 			if (found) {
 				buf = iter;
@@ -473,6 +472,8 @@ static void iris_hfi_gen1_session_ftb_done(struct iris_inst *inst, void *packet)
 
 	if (buf->type == BUF_DPB) {
 		buf->attr &= ~BUF_ATTR_QUEUED;
+		if (buf->buffer_size < inst->buffers[BUF_DPB].size)
+			iris_destroy_internal_buffer(inst, buf);
 		return;
 	}
 

-- 
2.47.3

