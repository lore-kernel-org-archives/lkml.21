Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798395789;
	b=o0f8RqVnkYMddp2bckv0yDyh7rEIjYp+MkJfP7G91tFDFGIigyZZCdDxxIHhsJUF+WeE
	 owk8T0mDWYIrL5CSh5U0SPkc7I7MHEMLtryUvyMy9lAqpmRE0zxg9SPGM1orfJAxmtn4l
	 ZZ8nwZk0FwwaMaoM1WTJ39xlwwJ3I/tE63h5hnwhYD3l/yUogZ9wh4Xy/KrcI8mI/4f53
	 YP+7AwHFqw2oKgoi3AsyPjE8xrboQ4UDIVIwgEoDTOelCKd7mjVYQ6qlwDvrAfQy8snoN
	 gDvFe6Nk+Z4ypGRdTOAuWiiGsl91kWqZvSO7zboDSr9jCMh6DRLNZqCjm1ozIBFfNUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798395789;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Ys2DGJFDove2O3N+KvXtJqX1GpvKzSDGF7Np+szKHoU=;
	b=nQMaeKmqhhmsEadp5Z/WiYkS0Pxfodwt5h4hzvEOJB+r+NL11AAfHpmolGMHwahbX2Sq
	 YByUCUGiez7id2tdcQV2zDOQytJ1Qvrfo3pPN52DfbESscBS3wk4q19ibLqYaYxmVJYf1
	 u+YecZ1dEkyuOZDGX5Rxdr6GJxwQ/rATf0MkRsEjsr9Ol7QXM+d4BNo5J/6d8r6psKv+h
	 sRhjKDvt7OviErqspVbor8CapT1K3J1NCrJ/+uSpPeKXK7NYbNQETbIjf4sTd/ophexzb
	 YHM9WnVP1Kf2nYbqWZ0Tif6e4kAUS0NbORC5juyxx3KbLKCXJz0l3llOat7jqU5wXyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oWz4yjcG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QiCM18nI;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23085606A31F
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 18:23:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23085606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oWz4yjcG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QiCM18nI
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BRBna7N3767790
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 18:23:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Ys2DGJFDove
	2O3N+KvXtJqX1GpvKzSDGF7Np+szKHoU=; b=oWz4yjcGtdfiNwnJHF8mVfvSTf4
	7pMm8t4Axf1egrehuvDn4BQ/i1+Yyn3aOe6yP2SzgK0JBMuCjtWgC/TQN1lWDn/z
	JPT1+OC/kjlgJf1hdz6nbandmHF2JpaimQOZgVGdkGiSizLBQGgZ/D7xkldpU01R
	ey2oTL6FHfJjwJGe9djxHTp3IkU9WZ6PgGJivZU9pt/aG0Z5cTTAmlj2NMohb1uL
	6SuNOKts6+8ej2tL0X0Eh2kxojyPRBmbbO3B8Q6GyL8SrtqY7LDdJIJf0FWRLZ1S
	oo1drkZuULzHW5dIeSOoE08fwKE4A0gWgDtdPdwVEOCRl+ycGJnOOy6k+QQ==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5y7jx5a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 18:23:06 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-389fc8cd3c2so6868135eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 10:23:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798395786; x=1799000586; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ys2DGJFDove2O3N+KvXtJqX1GpvKzSDGF7Np+szKHoU=;
        b=QiCM18nIghA4Iie1WgEM9cGZ7etVjBme3KIUZ39Z3cU1Rs60C63kU3aQ3mCCREGdIz
         91Y34jgoNu8PFHhTCmCpW96HpCJ3kdlyhhtATm6DlQi17mViU5WWiA3BIAk7dNDMgKVL
         lGNJniTnpOr02dwZ0+hQAD1EJYFouL1tDZPn43c+MEnMsElR7SKb7SpL0NkvjqAYSdgg
         yXBdAerSB3OR8ZlxZovwkMlmaNNv4B5hF78Qrjop/zUtvLiStBujbYt/895lClT6Mof1
         bFwz7pyA+/ELx0wjaPQZvOmXyYAi9GGPxri/ZDuKt31Lt9IFvzbiGFQ8SzRBM0mRlIzz
         L4kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798395786; x=1799000586;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ys2DGJFDove2O3N+KvXtJqX1GpvKzSDGF7Np+szKHoU=;
        b=F0AxfqD88oqOXJJsJznGOuNvbJmBgbuAeZOlcWyvdWB0Cr+dfrBIL0jlhMcHjeJQlt
         WGIvWR2yOy9lroKvsQqphk3gFTCx7xMH/j0trIgkzkejJiO3YDvfIhXLwmQcAhY9WFZW
         hMG7aRo3D1M7YV9H9M2lC3FLVmvHAV+PdmrBZFR3iivqqgrmC+KE4T/iY0YlMu91Zle2
         4ngTIJ7OHsJ8G4wvDEwryIsuXCh9TMcwKbHJI8G1FgIfd4OeyQQDLy8cHOjHMZeRMAT8
         J/5942NrgzDaVwiKJ5WlEI4JBQzRrMwC+EmMoR+qv5cIDZv62ShAt4OE5bHPFEVUbqFy
         5P/g==
X-Forwarded-Encrypted: i=1; AL+hErFqGXPffY4hHXXi+AiK/dzfN/r5VEQYTNTAwKBMpF7eMnMsIvP/CG4maEZE/4SP5hVbOXeTwxgiHRs2nmM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGosZhUgq+UyXI3ggVPZi9V+LP3z36DIKplwbAqahkDgX/S8/82
	5lQJ4qJZx30b0WRAwu2nMddbPStsDBlDVmdJiWO2ClI0R7eC/bkyzAlbgLu0NRKcxkl5d6P1fUP
	zGV+7u9lPD25odpgv0dMqmfR5TPdRbySjW9ujZZqXuKRALWQvozO6tTnhJ4hsQhppEYI=
X-Gm-Gg: AZFdTZdr9S3ab8kt6s8BkxEn7hTNXqdRPHVpVj5++Y2o0W8LtIGkJ//XqtEWs1rOVI/
	9TIlIIMSz6LAOIqv8m2WkrCq61ZSIg9P+QDf2yTVS25XmvA7dnlqK8X8SFjWfqB1EH/6IdcYY1t
	5xb1hc7u9GjCghbaoeIUGl5rEto3ctmlxuAEZrXT6kKe8eX0IhZRjlVrgPljaWF6Jhb37atXwRy
	kzGKf5LMt7WACm8gvMAvM/yTQmbUgGnesn3nfoyshBASDBb/Ut582lkaejxsNQwtdHYk8sw2avF
	QIg4LZKcg6bHu+AExePsqrL/gVrNjUR8HcbOxhW4PP31ZywTAOtcZ55W4Dd0N54XwjFuHNNZG0g
	BEBuXo2srlq0DXeMUO1IBAIxI13sP19tshYG3SWIyuE1o0claVg6+MLOs2s3OeUgX90RW9GnG3s
	Zyl8Xewyh/PdN9dt+J
X-Received: by 2002:a05:7300:80c8:b0:38d:ae9:2fcb with SMTP id 5a478bee46e88-38d0ae936ddmr20645565eec.26.1798395785683;
        Sun, 27 Dec 2026 10:23:05 -0800 (PST)
X-Received: by 2002:a05:7300:80c8:b0:38d:ae9:2fcb with SMTP id 5a478bee46e88-38d0ae936ddmr20645542eec.26.1798395785134;
        Sun, 27 Dec 2026 10:23:05 -0800 (PST)
Received: from hu-faisalh-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm84337086c88.8.2026.12.27.10.23.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:23:04 -0800 (PST)
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
        faisal.hassan@oss.qualcomm.com
Subject: [PATCH v5 0/2] usb: dwc3: gadget: fix request unmap and linearize SG requests that exceed the TRB cache
Date: Sun, 27 Dec 2026 23:52:58 +0530
Message-Id: <20261227182300.1387428-1-faisal.hassan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261222142438.3231920-1-faisal.hassan@oss.qualcomm.com>
References: <20261222142438.3231920-1-faisal.hassan@oss.qualcomm.com>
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
X-Proofpoint-GUID: ZWdAXflv65aLCtH3kLl3q1YqamVUW1rf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDA3MyBTYWx0ZWRfX1olCsrJTJbnv
 NF8YffPmKLsBBx2Qocl0DWboS+3H/IO9p61msvs6VWplJnA3jKgfbTpMhOosbzM9x5CjfLCfwcm
 yxMdD1lfFUuJqgXn5iFy5YLQkWpJZb8dqxzqK9TiyVhSWyimRSGRojkq2Umfv1JnYVi59hpgsVE
 rNswQJpIaVODotUTnE0CHHI6DVvkEoNuLYLPemqkwTvM+nhjpsWgqMWTPo7u3LpuRYcf+V/vO7P
 pf1zUbIYOWwP3vya+JR/7ALWhxps9StZaS9PRI87kcNl1ngHT7qZxOA6m4ESIaPD3m0rTUonYi9
 QenT13ZkfLrjzQCv6jHUkMaaPkQWCpW4rZBsVT8QRmDA8GI0jyt1OkLVbMqF/EWGYfIBkvXxQIf
 PrglP+KyC/CVR7W0sge/qK30VakgdeRzyvgFeATngbGrcWxxzwXUm3cjA6vLe8QvTtwB8AjGBrS
 I6SYEbbegcUYYYKhQcw==
X-Authority-Analysis: v=2.4 cv=M77YuCws c=1 sm=1 tr=0 ts=6b31578a cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=UTwwdyBykExwjxJU-YAA:9 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: ZWdAXflv65aLCtH3kLl3q1YqamVUW1rf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDA3MyBTYWx0ZWRfX37prDA+6nUCr
 mgs79VaPD7S5knZQdbqaUjEskmMPAoZ1EETygO073d6+PzmNbwg98k8f+PowvLVABhpyCdB36Xw
 YYMYVVoWV5E90cne5MqMNz7/dZD5Njo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 lowpriorityscore=0 bulkscore=0 adultscore=0
 impostorscore=0 spamscore=0 suspectscore=0 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270073

The DWC3 TRB cache holds at most 15 TRBs per transfer, and a packet whose
chain needs more than that is never assembled. An SG IN request built
from small entries, such as a 1024-byte request scattered over 16 pages
of 64 bytes on a SuperSpeed bulk endpoint, stalls with NRDY and never
completes. Patch 2 copies such requests into a contiguous buffer at
queue time.

Patch 1 fixes a request that is mapped but gets no TRB being left mapped
on giveback and mapped again on every kick. This has been the case since
requests started being mapped lazily, but linearized requests make it
easier to hit, so fix it first. Patch 2 no longer needs its own unmap
condition.

__dwc3_gadget_start_isoc() errors are still returned from
__dwc3_gadget_ep_queue() after the request has been added to the pending
list. That behaviour dates back to 25abad6a0584 and is not touched here.

Changes in v5:
- Patch 1: no change, Acked-by from Thinh carried over.
- Patch 2: replace the per-packet subtraction loop in the SG walk with a
  single boundary check and a modulo, so the walk stays O(num_sgs) while
  dwc->lock is held.
- Patch 2: reject requests longer than the 24-bit TRB size field with
  -EMSGSIZE instead of queueing a truncated single TRB.

Changes in v4:
- Patch 1: add Acked-by from Thinh, no code change.
- Patch 2: cite the DWC_usb3, DWC_usb31 and DWC_usbx_ctl guides by
  version and section in the commit message and code comment.
- Patch 2: drop sg_trb_cache_buf and sg_trb_cache_bounced, and key the
  restore off sg_trb_cache_sg, freeing request.buf.
- Patch 2: rename dwc3_gadget_sg_trb_cache_limit() to
  dwc3_gadget_sg_exceeds_trb_cache().
- Patch 2: reserve the Link TRB slot after clamping the cache size to 15,
  so the budget is min(GHWPARAMS4[5:0], 15) - 1 rather than
  min(GHWPARAMS4[5:0] - 1, 15).
- Patch 2: stop the SG walk at the request length, as the TRB builder
  does, so trailing entries cannot trigger a needless bounce.
- Patch 2: note in the code comment and commit message that the guides
  state the rule for IN endpoints only and that requests with an SG list
  mapped by the function driver are not bounced.
- Rebased onto the current usb-next.

Changes in v3:
- Add patch 1 to track the mapped state in req->mapped and unmap
  unconditionally on giveback.
- Drop the req->sg_trb_cache_bounced unmap condition from patch 2.

Changes in v2:
- Linearize at queue time so allocation and SG list errors are returned
  from usb_ep_queue(), and restore the original request on giveback.
- Apply the workaround unconditionally instead of using a DT quirk.

v4: https://lore.kernel.org/all/20261222142438.3231920-1-faisal.hassan@oss.qualcomm.com/
v3: https://lore.kernel.org/all/20261124111321.2731905-1-faisal.hassan@oss.qualcomm.com/
v2: https://lore.kernel.org/all/20261006172254.1058992-1-faisal.hassan@oss.qualcomm.com/
v1: https://lore.kernel.org/all/20261004031445.1450196-1-faisal.hassan@oss.qualcomm.com/

Faisal Hassan (2):
  usb: dwc3: gadget: fix DMA mapping leak of requests without TRBs
  usb: dwc3: gadget: linearize SG requests that exceed the TRB cache

 drivers/usb/dwc3/core.h   |  10 +++
 drivers/usb/dwc3/gadget.c | 157 ++++++++++++++++++++++++++++++++++++--
 2 files changed, 160 insertions(+), 7 deletions(-)


base-commit: 190437dbf86ed6ae20b8d57d45f9c559c49abfe9
-- 
2.34.1

