Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797949489;
	b=rxf7WECoEg82ZqUuFrk9cL8fqGyYJn2qW7a41x3qkParLUd/Oat7/yC2orPzcPXkiAZF
	 ophpP2GnrMhwNj4I0ZQgjRqtYAZy5/xxUn9f6Lw8iD7uFKi139uhMS+zU8tm5v/81fy46
	 p0q4Ts/utGbfvsm7KI7/aOAG1HUVW2OXl8z78ojUKgnorswF6B6yomMcTsIic/gyXl5++
	 yve3rKy9RWVu0ALPtRjeRCSZWSbNn3FZPrYXo+Ym0lga6G8w7RHnxDqNFKLU9cLt9uGFz
	 PVh/Jicv5IuWdf2RK2MShppABxbPdZfaE0W4xHX0sI6jZSHvFQUBHiGnW9Lrsiw0rWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797949489;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SHeX9QXGxQSPkLeTcMLnHqrZvF7zY/QlKz4wTR1zJBg=;
	b=3rIRw2fZsiWqOKIa/jbbXRYF2ldVdF5Uw+AnbeKkcS4/YOIHeiiJHWwNV7M9U3lh9Tgh
	 4yxi5bjCngM2FqIUHqgPFhPIcAJmb85Y/y6fQSWokAbXZUgaQJ/Ks+XHqfm4/0c0m3uNs
	 kaKGch61R6wzzqPF2Oei3v8sz7eCR0U1Fq2i8r5lPQ0lvL5lHnJMJ5OWI97bFXI4s2u7U
	 naso9h+aaJcsc26KEYtncq5f8QpgeHAvK9BlM8lPLhCF0nylHvABMCx2WRHoFf3Li/QUA
	 lee8o1DP8oN7bGC1Ng97CGAuZ4ZQ+Sj9vJFRELXgpBoP8E7LbN51UhKDJnSPuLowEsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L5hwpR6h;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WkWqNRKl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FE6B606A688
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:24:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FE6B606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L5hwpR6h;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WkWqNRKl
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMELQcU3716568
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:24:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=SHeX9QXGxQS
	PkLeTcMLnHqrZvF7zY/QlKz4wTR1zJBg=; b=L5hwpR6hNNCd0hUodNsVu7ZSD4b
	7Iv9/BzoqanbRRFtJPZY94F52xArh5QFELGUZ0L3otodm72EWGcaLtfbrZbqm/dq
	D5iEmgBeGp/ADjlb9XXNm3Plb6vHRXkaoCLU1o2U/uu248DDhHRJ2HxgcEUbWwKt
	4oRElJ+Y/g4ukpA1q3zpxsMEPaxI4/KxlgrhjzD4+YVhU1+Ell/PIQj+0+VLXJRF
	1bH1f5OeCNUrpZ+weEEuoWXdMcsN+Aknh/2ZlK3G9TIEafjQJQuIE0t2R+IneqLZ
	A0lxgBBoRX8RM/j7w4wowK6QIDsjmABAZdCn/PdE+9OyfDXMSo+F2c+m2aw==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqj29a09e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:24:47 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8f250928625so754455b3a.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:24:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797949486; x=1798554286; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SHeX9QXGxQSPkLeTcMLnHqrZvF7zY/QlKz4wTR1zJBg=;
        b=WkWqNRKltKUXb5XsxJpbJV+gQtlDZ2ksLeR6x7N26REymO5w3UApZNdQ4F2+PQvDM3
         wecQKiKZM4KS5tmqDqOXTkvXnTCHcjUzslUeQSQY8oE/qK6IVq7u5fQKbymKR9MB9xbv
         Cujjk0oyJR2mgfVKCZdjmQ9T1lFhLeOJTfUgvA++ywXSgXzopMWIAA6A3nTOlDEvJQbS
         skW+irIbNDnJPc3e2pL1r14yNGbVwjeKdEC9sW6pm+21vdwLBG9CwrrOB2+zNZwFffTR
         LQP9V7d/DhALc+BTvz/tekDDUh28g2iR0OVrkjj16i3azgtU+7xUUHYFzNv1QCldEnUj
         AQNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797949486; x=1798554286;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SHeX9QXGxQSPkLeTcMLnHqrZvF7zY/QlKz4wTR1zJBg=;
        b=PLblP1yJyojZOnAsSt/HHgC0ZQza+1okMVkf/4BRHI8Pp+IfPcFtVnDV/CPHwDOhco
         RrQIvDmomjostyvGgA1P4Staw+OtdoLyxySrTOJY3m3qcFOp8/j0V4mfzeki7+35eDpA
         GHHYXy8gyMbVAiJ3aD8Qkur79IN9+QsFmmDy7QopN6sQIjARMZKkRU9BkwgWxn+urYIx
         mMxFwXFaX69GPYMduqqZWW3HG1jxIut6GUFlAiZ0deX+dnFz+UVR+mVErWCY/4uF4a7b
         K3UCL7H4ZW4WuNASOo49KWlOlihbqHaN6u99mA8ZnhBD43y4zKYE1rnOxg4IqtGpEb3A
         G29w==
X-Forwarded-Encrypted: i=1; AL+hErHB6qMRlwSFzw2nogGD3PVIyo6ZPzf5LMU4XOtEuXBlEtASk8nPoQH++GqBs0q7SlNBu6JA+Y+TEaeHNwY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGaxGDfW3usmSGgxT1lP3JRJYX536pM+ezuyiM6FyBlFO7mZkGf
	WovHTeXvIsJtv1YBRlQEFJSgl05BcrCt8JrabB7JS8WJ2TBSndUa6OaIAQjP9FT0F6Pw17fAxUK
	+zjDFk7qBoVfF6QZKhiGShPIDqem12gPGY8RGEz+AXwJ2vnAU72pe8uQ2lDjFR0wbJRU=
X-Gm-Gg: AZFdTZdUzcMB9gvLnierdTzNmeXttzVQ10n12O8VbnsfR3GZ0QqSmZwgCfTs5ZXwICh
	mhh5ciqwY7j6wwp/UZMLJH7LjTxbRo0lw9WE9aFtWi5TLoGjkCVJgHM4slb0nlX47j4H9MkpH2n
	wxteH1u1nKFQQ9KPi/JRnqtI4C7NeHY94UUDAeJFXv45Dv8ohgerlyimCMh/DR4F+1yV5sDSTsH
	Y9NJzZlsuNJydaKdSL3lVhy/Pt3ePkULjHzeJqD1Jo7BR5X8yumtDF7tWu05iswMac29Qiq7Rn9
	GzXV8uocdVJ8jFVerBmz9T3ZdlVGCuz6Lp57DK2Mrsuw1xqU41QXBE4uWD6JZn0SB3n1vtt9XXD
	GFuw2vSX3bIZfYKVX8cB88uBT9fITkEqRHflOeZRWTCZtNJxidMGwmHRmtjY82QJGAtwzHRgNxp
	zbc3sTwW3VeHLrz3Uz
X-Received: by 2002:a17:90b:39c5:b0:3b9:c8cf:7b36 with SMTP id 98e67ed59e1d1-3bbbb7b44a4mr2095304a91.39.1797949486022;
        Tue, 22 Dec 2026 06:24:46 -0800 (PST)
X-Received: by 2002:a17:90b:39c5:b0:3b9:c8cf:7b36 with SMTP id 98e67ed59e1d1-3bbbb7b44a4mr2095279a91.39.1797949485423;
        Tue, 22 Dec 2026 06:24:45 -0800 (PST)
Received: from hu-faisalh-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6fb3441asm13124863a91.5.2026.12.22.06.24.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:24:44 -0800 (PST)
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
        faisal.hassan@oss.qualcomm.com
Subject: [PATCH v4 1/2] usb: dwc3: gadget: fix DMA mapping leak of requests without TRBs
Date: Tue, 22 Dec 2026 19:54:37 +0530
Message-Id: <20261222142438.3231920-2-faisal.hassan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261222142438.3231920-1-faisal.hassan@oss.qualcomm.com>
References: <20261124111321.2731905-1-faisal.hassan@oss.qualcomm.com>
 <20261222142438.3231920-1-faisal.hassan@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0MSBTYWx0ZWRfX8UzlINcxW1ch
 51R0cp41Er4ZKt6m886KJwnojd6TSUiFl26w6c4105nbmh1ZXZZyXSdhtk42XlJFl4gziSpOIXR
 r7SQuxiyfHFSIj1oExw4mm206JM03wA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0MSBTYWx0ZWRfX/ra+Mmynd+4X
 PblLEEbIneKWerZpAl2V9K59itfFUTMGdMk7NeIV4MErzxfv9zMIBU/q+0C56UNaf36FktZFTyk
 1M3/Q89WHFPTns1eRdUf2kMsurlVGFnZ4EDq+t+81pXWlIzuhe21YG+jy/DcEROmoUgyjjdUWT1
 Drp1NvITsfu6DXb6BsM2o2rF2V+9OzstpGKf7uxosgPqfT7OaHqHkwZyCErh/GYaTKoF0Jc1nGG
 aagYmSdos1VLwZJAgSz0i4r+XbkOA4zUvW6mMAd/VDbj9N2BZnIcuSnqNSjKGqOCfnGCctogyuC
 sCfw09UYyA8qoRWV+5DoKxf1sCkrcJC0bcyXPcxenOo8vhFeqNg1r/iwaOXh8G6uFo4xVI5P7wB
 W3LrYXHwNRnnaqWWXw9+x87BnFyJaRhAqjrurbgKoJiQKZ9yTIUc5aQ8XHdV1Ny+SxID9sXOxj0
 0d9SC2etRTLtdbWNByg==
X-Proofpoint-ORIG-GUID: gNMLohZD3gQwG1X-PJ1m1gkDGKoQm5N1
X-Proofpoint-GUID: gNMLohZD3gQwG1X-PJ1m1gkDGKoQm5N1
X-Authority-Analysis: v=2.4 cv=B9EsQ+tM c=1 sm=1 tr=0 ts=6b2a882f cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=jIQo8A4GAAAA:8 a=Q5tkd2OBlz4b3Mc1XJkA:9
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 adultscore=0 bulkscore=0 lowpriorityscore=0
 phishscore=0 spamscore=0 suspectscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220041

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
index 702cbc8475a8..623a6b0e316a 100644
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

