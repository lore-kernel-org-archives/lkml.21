Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797949486;
	b=EojZmVggEBV7M6kAYoVHwpwkb4owZo8w/iurAN7zbFiLUkHH1fED/zohWQd0ZD+3PwXB
	 4GfBxw8n9z0mKqyKA444Cyc7QHG9NEA285tLnkFVvj+QcM0VATEuBgJsVarMrxvbMEhWg
	 CoCWpySR1AuUQwDRGSwVTbZUnxsQpwHZQC+PBuRJ3WAjjMjPCVa1aABvXLrsi7lds+3E+
	 FvoYH6vkRhlideFG+oevqTlOfg4hwGMbml4Pjr77EDXnRnDCtX+o+mB3Ld9n/2sLA1Kdn
	 xoYnex5n6xptQSOrGOkL6Fzmrb4Jg/WEaXIH4lUwo/7N+n1JARSFnxaZCpwjWJkoxhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797949486;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Kc2CMFdELNIpcmQ85UizFS5mIiU1mtf3c7IOf+w+HOs=;
	b=SfH10rzhtlX7K4E/qz4qMA4ZJa8CfsUkJbfXkn18hYzcQMjLjARHWTclZmf6F9XsJnaf
	 KJ5OIhrUgY0PLudw5NN1WWkgaPUz4Y5WA92QPbGYANi7dBF9n7kllJFO7ML89iaH2GuEu
	 4pVVUvlMTj1/VSDxu5iLfkrFd0IAYhRhKXhuRUjZ+Bi5uhZSsBU29dCDWv+PDjvkZmgjn
	 A98xs1AyN1NqNnSLEJVfwHGi3Ypg/x0ttQy7ZeBQYNaH+RD60vmdEo6bQ5/vxu7AUEz6b
	 vXROqxJPOUSvQG4pLzX6qQqIkyhf2UHnJgnN87CvITGn3UfcHTHsWy1jWyG1p28Gsxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=msG0ZP88;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F+DglZuY;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D120E606A337
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:24:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D120E606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=msG0ZP88;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F+DglZuY
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMELfAM3484140
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:24:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Kc2CMFdELNI
	pcmQ85UizFS5mIiU1mtf3c7IOf+w+HOs=; b=msG0ZP88pC3caXCbYrAdi2RmwZq
	7Ghq1rZW9f4z62xjOzkHNnhAuqCvuvVvpkNzNjowyGsRmWrqGMPrp9jKV6yZ9Jr6
	NclCzAxq44ElWkXcsoqUFz/s+LwPFlhw6w13Ncf8qcajevRENqW+qM29/jVhR4Ki
	xdp1KuESx9gcZ1evRyJEsHg9qLZJlyuXWAkJxnwc0H0nk1Clw+QJcwgNjXIgyuui
	nuwLJarMstVKsqgFv2gJQFUE0/ROeKxhunrHgWW0ysuM+RW2UZSiKU5DFMCG2Z1m
	puJS2QkObTSBbEPAKFEQsvpSsPm7ixvYVpr4xnJ+UL/LUv/l6AphNbVm/2g==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqaw6k8eh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:24:44 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b7f8421792so646771a91.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:24:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797949483; x=1798554283; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kc2CMFdELNIpcmQ85UizFS5mIiU1mtf3c7IOf+w+HOs=;
        b=F+DglZuYBAD4If1AOQITD3kOJhbTZtLG9AVdA/75ueb0Awzl70HzTFZvvNtK5Dr/wp
         jp97JnqQRLe2i5WPv3Ih4YFb5IS9w7P5vi+Ap/u7YjwB8KL8XtQlznPR5szBQGDLmZz/
         yPE0IMrolfydBynlYmut+BlExkcS2gz0p8dckhqMrDw2tacf5LA8aL2F/pwuVB0KpwuQ
         43bChX/dAcOGV7V7ApFpnVT3y80Izl1wkHZHWHifOMpi4qWQhROgITLudwDPQkkwcazp
         zZsDldMHS3UZxoH7vNeXEeLIEriLKBtjrC+fx7R4iZLk/tz/qc8h6cR0ywjQruXuzYv/
         ChLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797949483; x=1798554283;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Kc2CMFdELNIpcmQ85UizFS5mIiU1mtf3c7IOf+w+HOs=;
        b=qL6PNSgHR0Rp5//Qb7bPzGksJtk0yRxAOZCyCHs7J+zxA2SkiPWFsjfoikJsYgg65u
         QLF08I5hUV6/WZjm0WR8s4Ka6jtccVd38eh16JsCFfKV/bjFgVEufhK/QZv3p1tlPGOR
         jzx1YNCTjFcXgUEw5ZJGlky7I1+w5niFNA0rceLkxrPAwQ77QsghU453q+bhu2XwIo8I
         rpQaxvohZNPUhChBFhvSGJMSIcOKLrEH7W6JLvISz7gia/xUmlXAkt/ws2asRwWDTbZX
         3jhlzSoLEbHA6/01kej7jmDCAtgo5Q1rMYjeFQdwxY0QmgeqCt+gSr8lPz4wU6pkjr/i
         Ofmw==
X-Forwarded-Encrypted: i=1; AL+hErFWwoHDB2M71/pKavJvYd9ELbzKJAkGfEcYEJLZqk4k5scRrFgFxZYUT4P/omqrPAY7rtDajAIkahBZJFA=@vger.kernel.org
X-Gm-Message-State: AB4q+uE1WnI4lWQqylU/kE0qUb+KHJ5FIdTuvVyoilCHgan+l9tRHl8M
	yVR4Dkg6cv4yUfdijcgS5nedJ9rK49tnYWhEKjokthwSJfPOzejNF/3ydXuSGDfN71eLFNs2x27
	Dtmm6hU0qAcKUJpjWrNU1Ldib4JWwkG9knQ14xTs160k/85CqMEYXFV4fCh+g7BX2w4Q=
X-Gm-Gg: AZFdTZfm29odflPZIi5S3WS7aZ829cxtV2VbqsN+NUX3uGhjSxDo/rSAtDTYR9wRF24
	lHhSzbcc6j9vkPJgmf8YYCgYJkcRTfRCghN3QJ6MpqRrvfeGIeAjNaQRXfIJ1wOs+fqET63FQ7L
	WYyn+B89nCIDleEiOJgc1EVX1iza8ddaxS/v+ohXkUSx/l34XAlczkbeBBUqJIXxFZMSooIe/94
	kIEUGkWYxdZAgQy/zAqmYE9jiFiJZA3geV4cCPXFNz6p6pn3uEAtfxLPUu2tIT7TDBlz6eWx5xf
	gwQvCXr/0zDu1Cq/tgeSdFQcJa6aUqZZalZpPvaCG+IWA+XrPodWe/zt8/qO2RU7Nzu+Q+P6nDD
	2RZfcUzdZ7G86ZKXgz+t3QHKbc+QwRVZ60tRAFLhVyRDsBHn5Q3lDVojFkJ2U9EdzvUB/0OrzOd
	rSXl/D1SJ/Vv2nFjnk
X-Received: by 2002:a17:90b:398c:b0:3bb:7416:20f6 with SMTP id 98e67ed59e1d1-3bbbb48b5e3mr1977517a91.19.1797949483263;
        Tue, 22 Dec 2026 06:24:43 -0800 (PST)
X-Received: by 2002:a17:90b:398c:b0:3bb:7416:20f6 with SMTP id 98e67ed59e1d1-3bbbb48b5e3mr1977496a91.19.1797949482739;
        Tue, 22 Dec 2026 06:24:42 -0800 (PST)
Received: from hu-faisalh-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6fb3441asm13124863a91.5.2026.12.22.06.24.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:24:42 -0800 (PST)
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
        faisal.hassan@oss.qualcomm.com
Subject: [PATCH v4 0/2] usb: dwc3: gadget: fix request unmap and linearize SG requests that exceed the TRB cache
Date: Tue, 22 Dec 2026 19:54:36 +0530
Message-Id: <20261222142438.3231920-1-faisal.hassan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261124111321.2731905-1-faisal.hassan@oss.qualcomm.com>
References: <20261124111321.2731905-1-faisal.hassan@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=SPbXx+vH c=1 sm=1 tr=0 ts=6b2a882c cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=FxsZexizFdCLjwdwYt0A:9 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0MSBTYWx0ZWRfX4L7b8KtTS1k9
 xn6aXXNJVhYAhNyQY+h7ZTlibl7w6mSg2kC6jvZf4IQftRuiMX80YDUEf/edqJ5NG8hg4zvtCiv
 CQ4omrfdMpNuta6R1eHocayKvhCv9CU=
X-Proofpoint-ORIG-GUID: K40Heu3Ak8rCj5w-EzYdD8ST48AHYpgW
X-Proofpoint-GUID: K40Heu3Ak8rCj5w-EzYdD8ST48AHYpgW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0MSBTYWx0ZWRfX17tRFkylJJ2T
 dwwpwQ05/Cuv8dt2POhV0/ybBFM50Yil5L7cxXU5KE2qycyMcWB1hHtGynfKr1hKRQDmd6XZAy8
 NlSHQZmWXtRyj/hqcQMi0xNEYq+23H3V3Ekzd5qU+9tIyq0yyZhxOu/qgUOAoHusBe2O8Fl0hKx
 26SwF5yQET4bNFliAH/jmBgnKZJwe9PCx5aaav2ryL/O21TV18Z6Uzqm7Gvy3q0iwwxtrEaCEaK
 0iTjH9X1PXzwJHHYEd1DPZDrdDYq0pfSt+Fs31AdJ52+Pwstb72xykuybJgrw4j8WV6TDQH6469
 1+TvO+RQdR8zCS144lEnGHdCbcQU2Zf7C/zTVoLlYJTxCtyTfAcLOK1+ZNTHal62zY+DSboIxB3
 u9iVR2Fu5yxEB+mnvX3jtHCACbqIypcig7px3kEPtt7e856yFAuK9X9JIG9PRmtQpN427jQMerR
 EZTZEgWN1gorB0KbgsA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220041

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

v3: https://lore.kernel.org/all/20261124111321.2731905-1-faisal.hassan@oss.qualcomm.com/
v2: https://lore.kernel.org/all/20261006172254.1058992-1-faisal.hassan@oss.qualcomm.com/
v1: https://lore.kernel.org/all/20261004031445.1450196-1-faisal.hassan@oss.qualcomm.com/

Faisal Hassan (2):
  usb: dwc3: gadget: fix DMA mapping leak of requests without TRBs
  usb: dwc3: gadget: linearize SG requests that exceed the TRB cache

 drivers/usb/dwc3/core.h   |  10 +++
 drivers/usb/dwc3/gadget.c | 150 ++++++++++++++++++++++++++++++++++++--
 2 files changed, 153 insertions(+), 7 deletions(-)


base-commit: d6ed2c3c5bb60dc173b2edf38044695b6aefedd2
-- 
2.34.1

