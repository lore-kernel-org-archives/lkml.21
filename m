Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798395790;
	b=3fEkq2GcmCAhwRbEP13sA3wCobNE2SWxK97hCqsw8Q6bp3SGU2U2y0rAUW/4sTgm78bl
	 p49VDCZ1hi26b31wogl+jJW/HbETRmxK//S060nve6VgNHkB2wMKownm3zVSxU2CIihuX
	 vbxOjozi5Zur37RmDt4jiDL5MT8ede+vKKVTVfUndTb5rzS1kUllYzb5yxSsdqvzRC5sl
	 sxATAK/NJw0/fea9Vnn4NTKSQUJxSl3EWXxK1xyr3yGx+6J1cJ6K1hxjKjauB9yd0k7y2
	 Dlo+MSiKRMv/jaB+ByY/+rJvwSfX6BtC6Ib/rFydPhk1u/KQ0hTTADc/txdQ/Zm8Elg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798395790;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4tGChAIcv/F038bRgxSpwAYxiYKbv91FRgI90bKvoAE=;
	b=Crlz6UCdVXbknE9oGMD5gQ84r1YiUSuAFjJF2Gf360A/ikzWQDDmCsU63c5YsirJMd7n
	 ZTOE347f9yFoDyB6vnqkco3ypDxLdJ7tUYJtvUWLM1A2coX76f1EcLbwXYsQorP83zuet
	 NRPpWRRaod/+y2WNyuNLyT2nYSJEZEJG1zrZnyyaccQP5iDEViUH35qM2wWgll8/g08jR
	 jJPDs+dO9ITvtlXpadWCSE1/SCl2vrSwyDt+XhqjmHS2nUw1vUIEmERX7KPqAebN61sO5
	 dSYhHro6G8LpzuZ91+Y3CNRTu0t/PsY8jLrljG8191x3jshf/5nNj0r1WNILbu/S+IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V2nSDCB3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AiR9qqXv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E016606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 18:23:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E016606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V2nSDCB3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AiR9qqXv
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BRBlpfm3015267
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 18:23:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=4tGChAIcv/F
	038bRgxSpwAYxiYKbv91FRgI90bKvoAE=; b=V2nSDCB3bdTTrxfPJ6mxpw/yjoT
	YGp964vZUlBhR5iRJ+KWFZPinZAsR4xpYjRUx4F82kC4hjuTWFcWnVX+4TZiqPaN
	vE49k0ejj04zwrzEpKlTlYkCY8ZDi6a8wFHBPFSuL3mjHomYtzzhCuJhR9haeINL
	Xjd3oFloVSenA/xbP3i7zHVnIQbBbyQsnq7MO4kZ6oTq5MS92DBJ/ZiFMmi6iKyR
	4IX0gbzhGcOqMkNctaeoj0dwrN3VB5/3aBSzIqZU4MMECyr0mLq4FgxTEwiXOB2z
	sbE0FHlcoHG0XdBCJN7mv+oWs1ahUm6vj6u95p+rZw7Jv8zNjEPXmPVIZjw==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6bfjvkx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 18:23:09 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1d46385cbf3so4348724c88.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 10:23:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798395789; x=1799000589; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4tGChAIcv/F038bRgxSpwAYxiYKbv91FRgI90bKvoAE=;
        b=AiR9qqXvSp2Mt1kqoaXieHWuR+5nw5nARktZljY604iQQ1KR/rFmFroMECutBbyj0b
         bflEPI5bpWVdRdMP5HFS5T2IBC92Brl6613jfXBX7Fxj5bgjmjMrQf4j7tc2lkzkqMkm
         4x+MUy55Ow6t+x0L8nIKjlEnWKo4vj2GdK69Rw6gZ0CuxamWNDkazcYSs58wguyyBPyE
         EcvZ5rGo/Uiu8eT3POwqZQ/uCaTQpD8E+axhhAMJby2XumVraHZe7eCALvkzdp3PEVlF
         sQq0Qh7Wh9Z72lGANfl5puwbx6aAPZJe2U286/rlqVXv8kKMkSdsJhW3261Jiy3irOCl
         JFcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798395789; x=1799000589;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4tGChAIcv/F038bRgxSpwAYxiYKbv91FRgI90bKvoAE=;
        b=uPDWpALPga3UP8nUY4qb/ufidPAjzosq3++TFZ1W3w4nmVk+B/s1qf92pdpDq31pF/
         ZJc5OKcOUlNUNza7Ly9dTiHOyJrBNg/DtAhiG3WeXsVg5R1wDx+n7o8miZBH20+aBopj
         Z6TFUbTsmjTBxNXu/zCpEn1UVBqzuEmmpO/TV8cxX4OWSIMg+Z9LRgVEyka0f11VXFph
         XjFEpNixJ/icJxZKmV/ruuXXMOj7/G4i8rJmKe8ZYW3bIRUHz5e3dZanJ2E/0Vm55hLF
         u4htTBrQ7SoUbMwbEATuVRXv3o2myLVAgFKALbkjw3hUE4sxnqNRhL22p9Ii+A6YWDT5
         bbzA==
X-Forwarded-Encrypted: i=1; AL+hErHtbExg2mDfwiDrjRwzHHQc3sFkAvy9jxW1Xef9yreUUn8PwVcOEbcHxJyuilBM1F07PBRB5Q1UBIVOjy4=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/ah5lghWR9QP+8HvpohMR+qVjrjOmeTiDmMQ6vfT5UKN1kJDK
	Cb4daq0bMo13AS3c7wZL44WOBFk9/FV7rP2WvoxFFtXmFyGOqL9uWrqHH11pNOJ3FVXKN6UENOl
	RvzJF95ZVQlfrOTRPONJX88+aEZWYgi71s9zKoIcsy65f5Q5gylKwsswQ95g5NtsPiyA=
X-Gm-Gg: AZFdTZe2o7LQdEeCrfaeHp/CodGId6xS1819o30v7R7Cd0iOhCP113e7/ch5QHViY2B
	exLKeUTpBuGXCMf+9sqKkzAeBMPXu58qgXbB9esWVW438Pt4Ql8zlP5wBEfg1BuojIJRAH8tGXE
	tnWt+t8TDW9XX3qu8gvnhM3SN+EI9xB3yhxF3UJyFlxWEwaHEiAL+KjToD1Y9pgtW9Tt4C0NZAb
	EoLan/70SglN1VwohYSLnfJ2LMn5Bcxm0/Ri3bgkuSraAwrZHmXESBx2AKx4MuIsY1O70BNTin9
	aOeNrqnEEqBF7TUECVoxVdvwPJ/+5jGeM1kc1H4ZWvdrd/zLMqro6RmjJY4J2qZ4NuHfmJJt3pM
	+amUo85e6GfZSnAWNSLcb0XZPdDlTs54mGjzAfBhMlGmi1im3S3UKMz7V0Ue+ozDg2+nmHfXEr2
	udr4t2jDVSNM3FI+qP
X-Received: by 2002:a05:701b:450c:20b0:1b7:79d2:99d9 with SMTP id a92af1059eb24-1c9b818888fmr17713182c88.18.1798395788428;
        Sun, 27 Dec 2026 10:23:08 -0800 (PST)
X-Received: by 2002:a05:701b:450c:20b0:1b7:79d2:99d9 with SMTP id a92af1059eb24-1c9b818888fmr17713160c88.18.1798395787779;
        Sun, 27 Dec 2026 10:23:07 -0800 (PST)
Received: from hu-faisalh-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm84337086c88.8.2026.12.27.10.23.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:23:07 -0800 (PST)
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
        faisal.hassan@oss.qualcomm.com
Subject: [PATCH v5 1/2] usb: dwc3: gadget: fix DMA mapping leak of requests without TRBs
Date: Sun, 27 Dec 2026 23:52:59 +0530
Message-Id: <20261227182300.1387428-2-faisal.hassan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261227182300.1387428-1-faisal.hassan@oss.qualcomm.com>
References: <20261222142438.3231920-1-faisal.hassan@oss.qualcomm.com>
 <20261227182300.1387428-1-faisal.hassan@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDA3MyBTYWx0ZWRfXzF/vEAeyt0Eu
 bLDKUXTgGDFCEqML4ygEUk/Wiy5ar5pSBzVAP56E1xsweqPUwjFWBYarXWsThp9jilERlHRV/6M
 iOnYR/Mp/4kOAT7rJS3Pc7fkaBcV3NAKcIOpYqCgAGbEwLOVX19rt05bzobDKlWeCALtasnV+wh
 Smethn/pu3Q0lc8Kv5wkw72zsf3FGkJ1HbnSJQ15bpozwDIYNW0/WQJOjAPyFz7QGNQkChMDUNh
 V+eUgXjKba9QiPqdu8FViGcFPSE7ZDlfSCazEKAO2zmXbsjX2dXzlwHUHzRpzhJT256vfGCm66d
 cpuxnFtwcrtJfuhn8G2OoI7OAP+38RBSlguxtwyv83amVPmIVqliUTBn9BwjSqT0uoDNNTpkzb7
 gNdgxVwL7MWyk2wAgkfeNBa+vzaA+anoF5o6A23CyyP8zW8mIZz6qu6Bem6LdmTq5HRIdmcnbAj
 GESl6LlCVa0z19Y0ajQ==
X-Authority-Analysis: v=2.4 cv=YYUodARf c=1 sm=1 tr=0 ts=6b31578d cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=jIQo8A4GAAAA:8 a=Q5tkd2OBlz4b3Mc1XJkA:9
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-GUID: pp0J-_SmyEUtw9ziCmkY0KFGJsADSTPr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDA3MyBTYWx0ZWRfX8TkXG+GmHb3b
 k3ls4STfWh/P0755n1VANTFpxnGknIbay/aSRcOVq83+0JwLXU/TSofCc4gg58RnJDBDputj3zU
 yI5EtJ406Oq9GtG2kJeu09Zl7ZtV+mU=
X-Proofpoint-ORIG-GUID: pp0J-_SmyEUtw9ziCmkY0KFGJsADSTPr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 phishscore=0 adultscore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270073

dwc3_prepare_trbs() maps pending requests lazily. A request that needs
more TRBs than are currently free is left on the pending list, mapped
but with req->trb unset, and is mapped again on the next kick.

dwc3_gadget_del_and_unmap_request() only unmaps requests that have
req->trb set, so dequeuing such a request, or failing it on
disconnect, leaks its mapping. With an IOMMU or swiotlb this leaks
IOVA space or bounce buffers.

Track the mapped state in req->mapped, skip the mapping if it is
already done, and unmap unconditionally on giveback.
usb_gadget_unmap_request_by_dev() does nothing for a request that is
not mapped.

Fixes: cdb55b39fab8 ("usb: dwc3: gadget: lazily map requests for DMA")
Cc: stable@vger.kernel.org
Signed-off-by: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
Acked-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
---
 drivers/usb/dwc3/gadget.c | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/drivers/usb/dwc3/gadget.c b/drivers/usb/dwc3/gadget.c
index 9164698fffd8..fd6786345ae9 100644
--- a/drivers/usb/dwc3/gadget.c
+++ b/drivers/usb/dwc3/gadget.c
@@ -203,9 +203,9 @@ static void dwc3_gadget_del_and_unmap_request(struct dwc3_ep *dep,
 	if (req->request.status == -EINPROGRESS)
 		req->request.status = status;
 
-	if (req->trb)
-		usb_gadget_unmap_request_by_dev(dwc->sysdev,
-				&req->request, req->direction);
+	usb_gadget_unmap_request_by_dev(dwc->sysdev, &req->request,
+					req->direction);
+	req->mapped = false;
 
 	req->trb = NULL;
 	trace_dwc3_gadget_giveback(req);
@@ -1659,10 +1659,14 @@ static int dwc3_prepare_trbs(struct dwc3_ep *dep)
 	list_for_each_entry_safe(req, n, &dep->pending_list, list) {
 		struct dwc3	*dwc = dep->dwc;
 
-		ret = usb_gadget_map_request_by_dev(dwc->sysdev, &req->request,
-						    dep->direction);
-		if (ret)
-			return ret;
+		if (!req->mapped) {
+			ret = usb_gadget_map_request_by_dev(dwc->sysdev,
+						&req->request, dep->direction);
+			if (ret)
+				return ret;
+
+			req->mapped = true;
+		}
 
 		req->start_sg		= req->request.sg;
 		req->num_pending_sgs	= req->request.num_mapped_sgs;
-- 
2.34.1

