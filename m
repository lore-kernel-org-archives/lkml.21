Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797908763;
	b=P/NKd/A5kNETDok0jYCE0Pq0qpItAOX88iKdNi8nU2dgX5t0yJFLDL+SvCn7/h35q5FE
	 gQWGMMvkMetZ5S9KkOb2hFPkjMu1+B7tB35TFgCguMBsD6+736tIZcWOXZyrAkP+svxC6
	 vhKPrfmKDVsBaqG/Oa78hf1QRkvYxIl6JjnzuEXDhBPYTzmWOI6YN8X75oSIKBLvhPQ6/
	 +KfkGQaMv0i7ITNX9qgEJ8VTu+7StwQy/4rNmXjThZmgcoljINAZnRLXK224oEukjLkz7
	 Pv0J1dfhKm14JxW6S1l7BNfPU5NJ/wkGdml9Eu9mKuVl/80jVvbSoEQ5xAX03roX+5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908763;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vwICWSgKkG4fW7ae9DcHBe9+D4HN/hkFH4mftlzNAhs=;
	b=FzIRBWTM690GNDx/Kg5bhga9ZLiZDDpdxz3H0W/8rhP0cdF6b4A/ghqUE50pWVY9MGIw
	 v8nQnSDsjdMxuB5Jxfz1Vgf9u0At10+xdb31m1rtxqYyI5AGGlvz/Atp8iAQhlu1ankn9
	 u1s9C4jYVH9nZ587SpWcd7IKwDMi5i8wqXfkBd+V2YFdnhNNcHigaL4TFYlsryq+7r8VQ
	 VXQH6peJnMp237Jp8TijT6PKFvWUVRk1746fIl0oQf/S3pdHgS5n7vWIrtMcLTfIG4yaG
	 sLaNzKkgWP4d7ajC0XaBe6wyDiZ8zWOuRfMnc/ExbdUS4qCKLSGswww5i+KD0VrlzaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="cVu/I63p";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UewLJ6aM;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07C26606A6B7
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:06:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07C26606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cVu/I63p;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UewLJ6aM
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM0khIP4131949
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:06:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vwICWSgKkG4fW7ae9DcHBe9+D4HN/hkFH4mftlzNAhs=; b=cVu/I63pFQEgiQce
	DQiAvYh8Owls1/+D0Ai36oFJdZlNA/LJjpCEeuTWrmPxhRMNLeRCOKrWKxIoA34p
	/ibtoWmB6qIOHfsqNNElLsRT7RtxHZIhWXgYi8yhfSmD/ZQvF1dfk+f+SLFqZ4hj
	QGvGWXEn9bxpyZF3VasIbfhLzH7/cav8EWh55lyA9IGiuaOUSowjheLO1yn5m9Qs
	lc0ADRAXbnc6WQDK2i6SwJXUdt6vcUXAa8upfVxuokIH6w7vSmNZrr+FbQ/hD6WW
	6kkNJOP9rOD+TeK40OlI8kvynQlS3486ryltFynJXATajxKuekotG0HRwZk4ocnH
	JKdlBg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqa0u9bm2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:06:02 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-934963b2bc0so52812685a.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 19:06:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797908761; x=1798513561; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vwICWSgKkG4fW7ae9DcHBe9+D4HN/hkFH4mftlzNAhs=;
        b=UewLJ6aMMkFH3qnzQF2iQsZ9l/G/angBROdoCn39TGrQrwGBnnQbVTVduVowV82fEp
         ugSe+3TKcwSQILQ0V5wLiHCkWmI1KKQKJc1++JIgPRkbEVaiqG9SKdOLWePJOaPO+11S
         4Tx9orT9yMrCEcvzIQ0fMu73XE2lu5w9d4Zs89f6ANtVxTN9AB6xzBXTVcCYkyHlVqfy
         J42qgAAA4s9cJRs70RdB0lGVo5qiUtyob8AjoVg8zrUzZuA8laf/U2yTK0yQMg5bxZeV
         6mPMeUkQR15rz7ATJp4vd8nAXAJoahKzRsVqmbWjH9gFRLgURiEv+r1nbN1sF2pEcpRD
         cKUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797908761; x=1798513561;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vwICWSgKkG4fW7ae9DcHBe9+D4HN/hkFH4mftlzNAhs=;
        b=IjP6uPJHkMmvfWUs8OZu7ORTulKB0y6QpkVuQhqFo8pbCCV6vwHMxSpnk2ew4t94DZ
         NAle4sURCO1BR7lZR8LpPCiMNZsckB0bj0tzOS3ikuw2OlwGSMvF81qTswbobw/CFNyD
         AIWt6oC+b96ylI1eftVELuT1xkSdQR0Gpnmt2YvpqY1p7vfJ/0rV2xuwCX1UfNW/heO6
         7sf2QaDrtZzD0HA7BSeEBShvH1n9z4vSy2S6MpWMdmU/96EPpj2azq6xD6QPbcN5m3y5
         AgoxG6yA59iFL8Qcwwj9XvMMWYb1ObeQKAsMD3HU7RCQCOBo7rlf4kh9ojLhdwAyMF2M
         E7Kg==
X-Forwarded-Encrypted: i=1; AL+hErGmweyBKgA4EQAEG5w6Vr8/18cb5mDxCMRR99DXMxhG83dThgkuBXnWXhGdrZInDF3Pp+Y/FtEhkEBe3yU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfOqScOe0h4U1LdAH9L2sKIDvZozbEJAa1zevdoqkNIiggfdKt
	e7uc/sHPAft9aisfaxgLfe39voKD/Y3xDJD0SxYZF1BeICzQ2nL/NTJI1OXYzdSwJd69E4/UbK5
	BnS0vNW5iUpKbm2hXksf6DYLqObYRDypLP87Rds0WS40lOEmPtzIKbs/p/4nGB8YEfVU=
X-Gm-Gg: AZFdTZdpQx97Xj7b26VGJl1lKmQBxPq9GOTLX1xeW6yYIlqv9WqnQesp92PaupjfTtO
	Ga90iQhTlJSIVnFuRwoAA+uFFJTT5mm17nEqCH6U2E5i/3BGRDNtwH6IPxb6SFS2vVPpHgDv/Cc
	hzCMvBEOok4zi7mMH6HbrWV3mKOVF+yBBmNxcMP7SLV8jXDKAq3RJTG8nHRM7OYMIAQD04Idtak
	1glP/8bQta1gTMisNEZttNvnw6iudaIMsG3zEgdutYufAK+4U0wC+qfloQR0lwan1rQSwmq1yKs
	5hLfxu4/tPpS5EYErSxWmJPNFU/PO+3P51+36Lu/qWUzjwlxqovQofo3cn7cndizLnogZfBzP0A
	usKCcU6p1Szp01+jeXC9yIUnFgtXIS97+B/ucZFhwyVF2RXOyerTkCmK9kfk5wI2aInlqs90Vwc
	PGxElIblinhYQj0sGpzgafLDQjOcqTt6uB6YkBa18ZkzK0USXKNWBiP2JuGNdx8VuJfwfxHbgf
X-Received: by 2002:a05:620a:2587:b0:94e:9214:31e0 with SMTP id af79cd13be357-95627d1617emr103089885a.4.1797908761132;
        Mon, 21 Dec 2026 19:06:01 -0800 (PST)
X-Received: by 2002:a05:620a:2587:b0:94e:9214:31e0 with SMTP id af79cd13be357-95627d1617emr103085285a.4.1797908760590;
        Mon, 21 Dec 2026 19:06:00 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea0a49csm1815411e87.62.2026.12.21.19.05.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 19:05:57 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 05:05:37 +0200
Subject: [PATCH v2 5/7] media: venus: vdec: stay in split mode once a
 session has entered it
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
Message-Id: <20261222-venus-8996-v2-5-08c60b614b83@oss.qualcomm.com>
References: <20261222-venus-8996-v2-0-08c60b614b83@oss.qualcomm.com>
In-Reply-To: <20261222-venus-8996-v2-0-08c60b614b83@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>,
        Hans Verkuil <hverkuil@kernel.org>, Tomasz Figa <tfiga@chromium.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Mauro Carvalho Chehab <mchehab+samsung@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1870;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=UFWLfDS4ES8ytUKN1julZoJf6pRoId41MdM3hUAB8WQ=;
 b=kA0DAAoBizyKPgIpKNUByyZiAGsp6QSg7i58uu2GLLgojcuHL7gTIb6uwdyJMTFIz0GyqmWKj
 IkBMwQAAQoAHRYhBExwhJVcsmNW8LiVf4s8ij4CKSjVBQJrKekEAAoJEIs8ij4CKSjVTgAH/jlv
 g3HbIzlPmFXQ1bzKqz8gQeNtuL7Q5zJpmSVutGz+DliC8zRkGVbV23bs4YlgRd9HozhsDb74GRA
 +zCXi2V/vDPQ25QfKCW11oqRNOYEegMHG7qz/At+UhSU3PVOVNbZ935/ML0v5wCj9v+VVSDJvsU
 mnW/5NQbExZBr1gOmpmrGpXjxz6MV/v1FL+XcrUUXu+Fm4xtsBKF6yV2sOHDkuSvvYgcc0gRkYI
 AETdoDXvec+vqxV3NqTQckuKrzZ3qozWt6DaFjlViRh7fO94lLwdJ6XENB37mXKXT4wq+YUDbuZ
 9CeQ0F8Qq+OTpvER9qiZkaKTnw5RHHgDhSw4UTM=
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: 5kKTeeURfDb8NbfuYb93VKaMBGhxVDsY
X-Authority-Analysis: v=2.4 cv=XNil2ghE c=1 sm=1 tr=0 ts=6b29e91a cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=u1_7pvm1po45IwlhK90A:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAwOSBTYWx0ZWRfX3xk6ZdAfmzNo
 D5fm98DJE0idT9xMFTHh9aAhFg7WOn6/1+Im6wS6xBJZQ0Oj9ciD/cuRMeeZm3Z0bSqTqR4X11g
 oJONSjez+lCjs3cdpxNlGSb2/XFEuKk=
X-Proofpoint-GUID: 5kKTeeURfDb8NbfuYb93VKaMBGhxVDsY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAwOSBTYWx0ZWRfXyUz2DnZppbXR
 AYVwL730cdLD5fRXGz8rOTE+1NxRqM7gZzww+3oQVpnSeY/0rZMGxIJ/SoVsFMKNDoXjr5H0Pcf
 3k76Tt2fc1zaVrn3W0+GxCcLPicliwvwXkadL2vb1m+uMr0NTFjo6VKpeMCak8GAr/cwUaeWX+9
 m5kZZmxVCfbAnCuRVUhmalQYk89aoRGZvDCsHCLbss5aMTbSCEqRHNLwxIBHqJBy1e3spgEL4KP
 bOlCk/fWXaHY1cJ6Cr9CdUMe2H9xsxwrReHTqQSxdizOpSf6PCbOIWbMS6i0CaNxKN/TMzgIgj9
 3Kn1p7f0ui8KNj6sdB7KfWjnQnSmv+9AJJnqcz39GBjJYguBAcp0exCpqYAYs+exfTluPajMkbo
 mDuN+Q0H7tP/0bEX3pOwUFurMZ01cb8NvNmMDMjYFacBfiReD4RH0GfhTKX/FepMxDv1mcQUFm8
 Vfu1y0E0+7I7gbLhhJA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 adultscore=0 phishscore=0 clxscore=1015
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220009

On Venus 3xx the decoder only uses split mode, with a UBWC DPB on
OUTPUT and the linear frames on OUTPUT2, above 1080p. A stream whose
resolution crosses that threshold therefore leaves split mode when it
shrinks and re-enters it when it grows again. The VP9 resize vectors
(vp90-2-14-resize-*fp-tiles*) switch between 432x240 and 4096x2304 that
way several times per stream.

The firmware does not survive re-entering split mode within a session.
Its two-stage lockstep pipeline is not re-armed: it reports a NULL VPP
frame info and starts VPP on the poison handle 0xdeaddead, after which
the decode either fails or the firmware writes to IOVA 0 and triggers
an SMMU fault.

Once a session has used OUTPUT2, keep it in split mode for the rest of
its life. The smaller resolutions decode fine that way. On MSM8996 this
makes 24 more fluster VP9 vectors pass, with no change in the H.264,
HEVC, VP8 and MPEG-2 results. Always using split mode instead is not
an option, as it breaks field and MBAFF H.264 streams.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/venus/vdec.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/media/platform/qcom/venus/vdec.c b/drivers/media/platform/qcom/venus/vdec.c
index c012f550cd31..5116eecc8573 100644
--- a/drivers/media/platform/qcom/venus/vdec.c
+++ b/drivers/media/platform/qcom/venus/vdec.c
@@ -792,6 +792,13 @@ static int vdec_output_conf(struct venus_inst *inst)
 	if (width > 1920 && height > ALIGN(1080, 32))
 		ubwc = true;
 
+	/*
+	 * The firmware cannot re-enter split mode within a session once
+	 * OUTPUT2 was disabled.
+	 */
+	if (inst->opb_buftype == HFI_BUFFER_OUTPUT2)
+		ubwc = true;
+
 	/* For Venus v4/v6 UBWC format is mandatory */
 	if (IS_V4(core) || IS_V6(core))
 		ubwc = true;

-- 
2.47.3

