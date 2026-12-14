Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797279359;
	b=12jvIbKXOcG9KSfpz5MgYcODi7hH2+/6jfcDFoMjk42NfquFXTGYYq08W3c2zJVNDMWh
	 ml4v3xBX0xXlnwwUYnKg+2cPMorJTzXBxYAH7p4Vb+1JE4e10xFlSPM2p7rfhdroS2QR/
	 PHTyiQD76icEHXa5EL3hQMCaWm2Zu68+kemm85Ca6PBrc/0YCUeMj7uUQT6FyFhuJteMQ
	 o/goWf0K4BQsLkuaP0DCWlMdp/NU3GaRev0wClUY4jqGYbduckVXEpCxhYUYsrmPfp7H0
	 XCs+rGkYRiL6lJzpLjDNOEnu7z1tA6bzude62ircrxAiBPwIx9KG9zP70WUNwWIEUSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797279359;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hQlXqb74EkWbgghjEFphY4qGGMIlZwCzslzwyY67ahg=;
	b=N/dVzFttFWfik658XxKQBzU2AJcWIU6aj84uFtVxEbv/5Crl89uNUJNordEhMXBjpCZ0
	 rjPQOBrtUTddVYxFR793qf+VOHvz+Exme4fss1YmQk7t9IoChY2rLndkGelqfjnnwJs23
	 MUzcUL/LQ3oI8hgWNSQpw2UQRqg0XKHavLY53H3w5DCcdw8ybcjfwxsuDv4rM7q7PuWBD
	 haMnex0VjUc5IjNBflWr+4cqMy4aYUCS9bZsAs+Ndx7sqaMaXpByxU7IGdPsjY901M4Dc
	 AnLWv0dGeCmhTUXiXXjQilFB+CiJf3elt11Ak+3mcc2NG5DbzzOB1modsP8hkuJZfhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZOMxSAaj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bzE9AZL3;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33379606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:15:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33379606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZOMxSAaj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bzE9AZL3
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEK9Huk3987921
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:15:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=hQlXqb74EkW
	bgghjEFphY4qGGMIlZwCzslzwyY67ahg=; b=ZOMxSAajIk72JU2ILXaEJegMRzV
	rzvCFn07lrKiih29HDpViw3nNXCCYnbUu3r8xsPqG/Nhkc7+povN/bbQReaqwgjO
	7Aixl1taaymsFSroxWqin2tMsqx6ETdM7+u609rd+VGrOuXsqHIS7TeYTlJnpRHc
	luBrt1HXCBgHim1BBJXmVRNdaCTJ5AO6blHG4Iuiy1/PX5/PY2E6xfXXb7tTsVWk
	4ppwQy0BnF6FfPEfHFHQTpqMbFAsTe6qQ798ar8tSNXxQYvCSdcI6yIWWG++0/9v
	Gz7sN89wulot+TS1ks38d7QVS3C5OuXmc07VdeJIomAWfkMF7RZoM6HIK7A==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjgtfhxcs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:15:57 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b456fee3b2so3554800a91.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:15:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797279357; x=1797884157; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hQlXqb74EkWbgghjEFphY4qGGMIlZwCzslzwyY67ahg=;
        b=bzE9AZL3wQSZfGgwqE/m9/s16lnCCLA9lcmoZ2z9w0bsmiY1gYfWY7kNWyt9MGTSJV
         GgEf9tixA6DbNuMHJbWA5h3Oxbmt+A9In0REs5xmScyhuBtenLsV/nhiFsYMd7kJWHYQ
         rgkI7iYHysx1spEMQ2c6kjWLv6sHUr6GMecrdCx7hpbr1ftqr+olPL1D0/B1of2AKCUs
         ToAKHdJ438MUCZwdkyo5OckmzI4e92B64NpgZvkoRsAZjlz62JAH4SeRrXs4W8Ywx/9O
         JPkNXSnNa7rSxH7uwXMBf1+pn3hyGn29o5EN2RMW1ljaGp28nEpqo2oMxG8KYfDquSWZ
         FRbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797279357; x=1797884157;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hQlXqb74EkWbgghjEFphY4qGGMIlZwCzslzwyY67ahg=;
        b=y4I1Mi4rvOBuV9iPRLMnQEF+jVZBKRYHO8iemuGkvUILdZHz1aNCaJicf+GjsjOcwm
         3lLbYLBBibCi0OoLEwd/41JJZ0X26pAHKAa4paJntimeDpDUNOu/g3Q0k+DkW14JQQ98
         ISgmK0+YMwIX+4ku9jpNAX1LIt8r1qW3LsUMThxjPPQy+Xr6sVEN1xW+xOso4wieigOK
         woic7rMTAi3txjl1jqI75GR07FGESNY3d2s/sWX1h/V9SW1s0gSe7dfXAwH1kwLKudTM
         bx7ip/YlHREP0iZi7tmUnpnVyrvk0MPr7TlWifM9Vy6LDCBF/OSK0czN+aC7cFQ9kP25
         FISg==
X-Forwarded-Encrypted: i=1; AL+hErEwCkUtSFEzfRn57eo/CZHwCZkbfovWJNZ74QaD9hiL/sFalPY5FFvnyN8TbWIbRT2xymMFismSWqyHH1Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7Rxo+NQXnIf6hvYp76+yVT9a9t2QvPV7HnEPh9ekiSHkS+j1U
	e8RC6cf3L/M2EN9KS+CSDwVzIkXxuMxFLoQ9X5Zp/GKCpvmkkgXGveISq6D5h2bgrH62f3QniWz
	4r4w0aPlUVEUs9dgjmBhcx2Gd1T3Dl8I8aqWCKKZsZiyuE5Wtxaxx4/3IE45EGj3wXZU=
X-Gm-Gg: AZFdTZd3ZFrb7ORLCaWdJmrieKQD11MO9BlW5g2wajAM2sTMz3bMm1KPnW93LkDkH6K
	+0DVRUkGnlufhr5Mq08k4XrjbHlIGsqTX6EPVQF0YgBkACAd/lGoThPTbK0huzbgHVY+Zgrc0j7
	KavYWnEpkUhD9JtWDxp/hLmXOnpY1ZNPHsEkw4Zx5KNSqw9oOjF1gdAAwjhPW5ffD9lmgLz7ho9
	2CmCDdicOKkkLI870aFlOdB1CsLNgHr4GtfAFQ24cS6QzAmNu04GNM6GFRZh8Pl3IdimB104Ohb
	MZ4HWOPE0NMflLDenCKQ/t2VPxOJ50TgFPCCM6wOzGqLYe0gNM+xBbVs1fGbNfnSlw2Wl/Q0R2c
	10MJMiIM1CA45hrw+TvWg+QCuNEv4ogu7b77tAC20jCI5CwatdZAMIkHtFhs0B0F5hF6za589W/
	27uLAt+KlSVbAlGniauoRBQqlbfWKK82rutFBOAPRwg4yVsssTrVqK1Hb9Vd0A
X-Received: by 2002:a17:90b:3944:b0:3ad:3e8:12 with SMTP id 98e67ed59e1d1-3b9314c8fadmr69970a91.48.1797279356884;
        Mon, 14 Dec 2026 12:15:56 -0800 (PST)
X-Received: by 2002:a17:90b:3944:b0:3ad:3e8:12 with SMTP id 98e67ed59e1d1-3b9314c8fadmr69947a91.48.1797279356405;
        Mon, 14 Dec 2026 12:15:56 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b61f468sm1366910a91.11.2026.12.14.12.15.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:15:56 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Daniel Almeida <daniel.almeida@kernel.org>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>,
        linux-media@vger.kernel.org (open list:DMA BUFFER SHARING FRAMEWORK),
        linaro-mm-sig@lists.linaro.org (moderated list:DMA BUFFER SHARING FRAMEWORK),
        linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v4 2/7] dma-buf: Add some cleanup
Date: Mon, 14 Dec 2026 12:15:37 -0800
Message-ID: <20261214201546.1569466-3-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214201546.1569466-1-robin.clark@oss.qualcomm.com>
References: <20261214201546.1569466-1-robin.clark@oss.qualcomm.com>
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
X-Proofpoint-GUID: 1tmU--eouSJBRdPUAj9fB3Gj2L3j29gl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA4MCBTYWx0ZWRfX9VrRlKnDJ7Pn
 6IXRU5DsGjZoFDOjmaRElkq7ejCEouuvCmbfftt2n+PQq0lGHZnrCZdQLQeyBUGBoeCyTQE44l8
 iJDOnq7WQKPw1bEwmXoyHdh1ocHTRWZPRBa0Pjkfw3E1n6C9/j/jWLMF9lId1N5D6AUpOQJmIBo
 Qzk0Fq7unSJcnBSqbng4XjMIBa4w1BTWxggtEBCcZ42bxZeyLgKNs2b/oe9o3Ad4EbrlQJru0jT
 2Lm4h2zAP//vVo9btpL51uQfpbLZ+MF7g3O3C3KzVh1pQHFYd0my1Zj8WI9lN62LZOS2YeeFtd6
 OamnZYsBNExJ3ePpvIf7fSTmjZeVEhSr1xFveeO8zLzMLlXvTBLKXIfc43lHEev/Q2iIdKrY6t1
 XSInL0jZc5odwx3ji+yRbWsLNyQg2+5g0/4AXmxakeAohnI5LD0DG8qJXblAJn/0a0nOUxCatdv
 x00MVG5k55wR29nBa0A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA4MCBTYWx0ZWRfX4J4bz8rpdnWm
 fLKjWDEmunyY0sn8tgukIv/8PpjJHwlSVqbbF7siewEMuS2TAx0KOr9h4sCNSK6lVmfvVkmtY21
 mCljdic4TcNtsealpPewTNNWE5tkSeY=
X-Authority-Analysis: v=2.4 cv=e+GT2qp/ c=1 sm=1 tr=0 ts=6b204e7d cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=VOolQKjqcHa52rGnd3QA:9 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: 1tmU--eouSJBRdPUAj9fB3Gj2L3j29gl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140080

So we can use __free(dma_buf) for automatically dropping a dmabuf
reference when it goes out of scope.

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
Reviewed-by: Daniel Almeida <daniel.almeida@kernel.org>
---
 include/linux/dma-buf.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/include/linux/dma-buf.h b/include/linux/dma-buf.h
index d15b2b31d3c9..16c026524578 100644
--- a/include/linux/dma-buf.h
+++ b/include/linux/dma-buf.h
@@ -571,6 +571,8 @@ void dma_buf_fd_install(struct dma_buf *dmabuf, int fd);
 struct dma_buf *dma_buf_get(int fd);
 void dma_buf_put(struct dma_buf *dmabuf);
 
+DEFINE_FREE(dma_buf, struct dma_buf *, if (!IS_ERR_OR_NULL(_T)) dma_buf_put(_T))
+
 struct sg_table *dma_buf_map_attachment(struct dma_buf_attachment *,
 					enum dma_data_direction);
 void dma_buf_unmap_attachment(struct dma_buf_attachment *, struct sg_table *,
-- 
2.56.1

