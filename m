Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593232;
	b=SZAOcw9XQWaytkSqscgzElEZ65nX9O7NK3dUWpDGOhygpURmmCj/n77/q+ASRtx/DyYv
	 mFU6reOktI+E6Ml8ccoQyTeLCdWohYcIMdaahk/gXG/qKnLUTX1RnbKUZQh9Pr6UQh+Yg
	 vkKq5ZZm6kauwS2IuYUyR1qjSzux6iRKdWgvld9z4jnFDZbut+7to18aH4KUDVrB+MG9t
	 26tX6UBAy4p/O2CObonqfnOPYDdWNj5uU4pjoJSbVn1cHqnvYyaCLvLcIlcqSJ69ed9bF
	 pNAoTt3THocj8La42tLkiGlRbVQTiAQvDHotf1RxI7lFUSPSRVnQeFSbiMgFMX8o3rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593232;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=KDIyw4pWKYFQo2zp7i3JRLM4SN7FPEv+LijrqClavi0=;
	b=lClUF7B0wFrIezPVqwIaUywfZAJRVGDUnCmU99e2n8zl+GSiY8AY7HDjLBR5NSsgvX8+
	 XleHUY9lk56dkJolx2ou9ng/PGo9cdUxBZCFkusg6y+sB3Q0B076ah3yYefsaKrm59GwJ
	 9fS5KukEzgqvqgyqPdeBoSh0xiIhG37zLU8GASfLFnQmM5pEZBxcAmzrTuL3NqI6wC47Z
	 z+xgCpvCRHlIR7Za7DMWZ5/uPRz8y0EYCrYpD2jx7AwXaiMmgKrCwrqVlmOoXHsTX1sPN
	 C+cMb30tKB+Vi2LN9IM/YpOMoCfcRD9J7o4tvb1w3DVhYXFexkfdIr1dw/C/ujLYwaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NmdhqISE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FJZ20bAa;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A587606A688
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:27:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A587606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NmdhqISE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FJZ20bAa
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7PspY1844289
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:27:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KDIyw4pWKYFQo2zp7i3JRLM4SN7FPEv+LijrqClavi0=; b=NmdhqISEqWW6aWD1
	A3WZ92Y2UZ8UtqWTBUZVEiPXKSnfhFDd5xgNiVo46lZT6tTuuCd3rS0LNiWnSuvg
	wnsV2Y/4u0tCIPh/AA4JkpylQoCxzlAh/VBt5sMFMt2g4CzcWdmtqsKBBRkemz5h
	8eQTJiM8ZenDeNA/EVTPEt9sCutoukUfWjf/zQWgpE3xQeTSqvxFtmSl/0wh0k2l
	9Ahl6DbDqFGwYy7eEIMkoX5XqsgXNWvxpfshRW3xSJGK28lz7BIp5yG/QiM+Je0r
	tadYjc2jGsxTaQictukoHe4P2kL2pw19nzJ1BXNqDf2cn2MRp3zT6Tf7i/WHgXMt
	QXRgWw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp179s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:27:10 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9495dd0f07eso413168885a.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:27:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797593230; x=1798198030; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KDIyw4pWKYFQo2zp7i3JRLM4SN7FPEv+LijrqClavi0=;
        b=FJZ20bAaF6V6w10+mbGn97RXTo4gPu8FJl48NyuX8zGh/nqtkWUQIzNk+GTaX5TvCP
         sNs+ZTrgYnHDkh6fTmHgsEDInOI3k4BRrEDujPGZmF/B5KVSfrjE8G48mM9Cb9EZYpvk
         DmkzwDtng4MSc1yesFhX3KsHTQYZeKcS1Za0FIJScdSU11Nlv2n3CiVAxCzKAkUgL5zh
         MpovE/QMvxvobPDBQQZ+dW4oazTBrhdU7z9eUM5QVGXkF/vj3I0+i7TVoUxIO6wcKd74
         pxpAnaXv1eg56tEX+E08yfopogt+gIxZ/whVq0nqtOOu5tGcUZ2B9qSrLAqwsh5uttZ8
         AtuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593230; x=1798198030;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KDIyw4pWKYFQo2zp7i3JRLM4SN7FPEv+LijrqClavi0=;
        b=CdrKAp4CNSxuO2T0vV9IZ9ZURQ4iZonDEFSJFsSBCsy187o2YhKQLW8VRYr+7TYaPu
         cNOdpjFmX0aYTdHBwSwgCSwHUhbVSFpLHQ3J9U1+Q9usX6/HeBbZGHtDT4DRUUfwcSGL
         xVHSjg8IHZPvnZsM4bCGOjJD8l0htb48TPG7Fgv3LBVMZ8WeS7LsWrVVejwjcOnEJ6dI
         M3oE0mD8CYuyUSsiut8idde4vWyGsthnU541q8THC3bWNg4P+jGDa0pdaTeN3sJjn9RV
         kAZix6O32EVARQIkk1qu8UcgJitNkE+OoRFHSryUnxK6g25gCQRZ+fFz+RhNjRUMMBvm
         acdQ==
X-Forwarded-Encrypted: i=1; AL+hErFV6ZOI1VdJ8XOXxkQOahW1vTya4R3qzXW4eWm50v16jdp5rzIMq38ToPWWyLHQsHYvKQ5wKlZQOX0+RFs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFyJtMsQqcmXH6pNU5ljSspjt0xro4ezKOXUkdl/uaKumtAnRfh
	gBBiIlCJl1MHgvi56UJyZlQZmlxVo0NEtGbTcmp9uUBwF/Z/4BS0WmrFavBuDQ9zkUpYrua/ccm
	E8ry7/yp0wsxcpHM0YUaJNk+wwf4EFGi+h0lc3xM7y0lyBHQ5wh8lLHOG/atw63XnFg4=
X-Gm-Gg: AZFdTZftlVrbuyZei8FmsoG893FtoGDKQvrjf3nsyVI5cg9QqP1/gOfgce6ZGT4dUke
	yrSAaXCzC7yAq4a/as5bQPRM1+SXygRFbcHyzdvdFHjQvW0p2wKWZzYPeLPrAZt7bCW9Ims2TWe
	vDjaHZF7oWuIuENJ75zwKZZMls5Q5avvlMARL7LVYK51pz5E0LSJx9c4/EZPVov3jgZpr4vAZvD
	mRn8vzcyuz9uagSDGCAfL13SYSrBCUS0wZFVbrBrpHDOHqQZZ8zgUzFuK90DY9X7ZoONBnjQ2SS
	OvieLkQ2fvQIaEWdpBwdOW+7s71/wDTcopdT6dPgo3KZYnEnd0KkbbvtAdmRQuncQCEc8yOQWNc
	oqSLkCVQ7HVi2w5Ej7IocN4I+NCDoRyYqxlw+Pk7U85PcuUVzMqw0yJu2gIpAGjKIYf5830thGT
	/OHNXj6rFKpsb5Z+OFqv8DVxgBdzLQZVuxP7xchp8zQqsYkKsbrG+Zr0e5QCTIA2piPCyOW5xm
X-Received: by 2002:a05:620a:26e6:b0:949:710e:2ccc with SMTP id af79cd13be357-94f13e1e0fdmr643254185a.77.1797593230002;
        Fri, 18 Dec 2026 03:27:10 -0800 (PST)
X-Received: by 2002:a05:620a:26e6:b0:949:710e:2ccc with SMTP id af79cd13be357-94f13e1e0fdmr643251485a.77.1797593229465;
        Fri, 18 Dec 2026 03:27:09 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de496873sm18542761fa.15.2026.12.18.03.27.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:27:08 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:26:45 +0200
Subject: [PATCH 04/11] media: iris: select the video core for HFI Gen1
 encoder sessions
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
Message-Id: <20261218-iris-sc7180-v1-4-2600d5dd35b2@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1193;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=sZqYqU3FjBDijtWycGbYqJDi8GdqTF3eZvcLN+WEEU4=;
 b=kA0DAAoBizyKPgIpKNUByyZiAGslGH/ISok5ofTrHNDHj+Klk3Ve9i/uHqZ+mA1b1vLntE3f/
 4kBMwQAAQoAHRYhBExwhJVcsmNW8LiVf4s8ij4CKSjVBQJrJRh/AAoJEIs8ij4CKSjVovEH/jug
 FsKCuS3WZZP7DE0q5tQ9GWJm92rCw85SQwcwwTt5sWyKOJF2uCW6+X7N0iiAyamEN0KY4C7QIXJ
 J94UY1Ek+CtXImd/qJcgkojNH1NbRsaXAPl/EaB8aLyTesgZ36+lBSda2OD7rAzqK9b0gyinuQj
 /GOl8mSPqb8YDGNEb81iez+mFEwaI70jOg3pVIpMBFWK76R92YyFQ+Mc/dPtTuBVlP1ffAbsEOw
 SrJWuz3+H3a6u/YnDjyDm8gcbjLH2pjD+Y8a9JsuXaWlXY83aYTNkYQQ4R47Ws5ulX4L2kbYXDh
 MMD1k1xgNNY2Ki2oTK3y4oup4MSY6ePKvRZWRuY=
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: 6z266LrWxSxPNz7jE5QJXIuDgZqgYOlW
X-Proofpoint-ORIG-GUID: 6z266LrWxSxPNz7jE5QJXIuDgZqgYOlW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NSBTYWx0ZWRfX+iVPMU1MiIZq
 ZBgi/gyK1GXTuIhefOSFX7JPggrlH+8VdIjYX2YWcUWIgKRfJJtMk56kNfiTE5Vg67PkJEP+udn
 i0RJkVryYiZH6olQjXetFHPI5+DGMvZGdot8yvAbZLWQHDGShUmgArCFH5bqsXl/Ocb8fHMeY/O
 6h1ptwlQ6taFoI8Y3xFUEjYzdVVAQvJP4Z0csqFz8J7PBNVECl2ICGwN1IZyXCqMS3E8WUsSIxg
 4QgO9nQdQskAQknha40BRcSPNiYvhCiXfJdMzyxlxZrzKwg/Nv5G+eosiXvmrMW2QwsO6385k+m
 XgLO2OE8smuXsgMRH8oaAqe3EQC6p6cM4YLrA5iuDjnGjyzKKgcfsNSi8T3U/TM9Tu8OifFzXFf
 ztOg0UEmms/r58mI8EJyNlPWeEKUgdFGIlgAPFgxuryOtJXCnCKoSGXKJEasaHIsGRGj91eGrY0
 3SpyAFwkcR6RUztihmQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NSBTYWx0ZWRfX8UKsjXJBSNsj
 OZDWdiO0IhWfsLwMbHKl7ktRmi4mvyrY/JzsWNc/wNSe3NAJrPu28HyUDNVDHTe6f8ZFjqEvpMp
 mq16QZp4Nt45iIbBN87ZgMDW5JQzQew=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b25188e cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=ClRbyBwZYeV4lDUphtoA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180045

Only decoder sessions can set HFI_PROPERTY_CONFIG_VIDEOCORES_USAGE. On
SDM845 the firmware then runs encoder sessions on the second codec core,
which is not powered, and the encoder hangs on the first frame.

Accept the property in the encoder configuration, the same way as for
the decoder.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
index 47e9147a9b6d..54abd4550117 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
@@ -1084,6 +1084,8 @@ static int iris_hfi_gen1_session_set_config_params(struct iris_inst *inst, u32 p
 	};
 
 	static const struct iris_hfi_prop_type_handle venc_prop_type_handle_inp_arr[] = {
+		{HFI_PROPERTY_CONFIG_VIDEOCORES_USAGE,
+			iris_hfi_gen1_decide_core},
 		{HFI_PROPERTY_CONFIG_FRAME_RATE,
 			iris_hfi_gen1_set_frame_rate},
 		{HFI_PROPERTY_PARAM_UNCOMPRESSED_PLANE_ACTUAL_INFO,

-- 
2.47.3

