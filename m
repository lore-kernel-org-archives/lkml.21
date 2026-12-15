Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797327384;
	b=xwPryrBPKyrDKsoNp09pmPPHgmzvbT/AeY/jSLDK/jYyOOHU1RWLOy2tN/jxwke1NFEE
	 LNQiPahJtv8mhb3gsu7XRK+5GH2E4gWaF2jKUN72tD8vEqawlbYjvSscW9jRUy/Kwebyw
	 ey2JECMWT/7G6ThE3fmJ5WmO6Kx6Aw7jTjI5LHbsZMdmmKn9cE+k8Nk+fOq2ki+7ab54Q
	 qXU19MzR3p0HDCReex4R2B5s5jtFp8SLGClB7Gtntd8xH9dt0LUtL/cxijE4iy2ugqfEB
	 yxc51Q4lrdjPQ3qc2qecRRzV4MMGVD6q/54GaoYfh9O7DfbuYRfSEdxsTyqd+2d94nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327384;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uZJ/CbQRkiY+G7k1vZU43fqp3ZE7RCMZ1bqDDTNukbc=;
	b=Bwl4DR/64sf/HGNhzh9hiZDIIaFDcglpQa66T6lhrlHBYLcv58Q7CEAGuTqk5C3INjMT
	 0TX84QLvmwPS80ebiW+9nws1kbDQluEPX2EXFSyWFVI9gNchhfI3Vcrtn8rjnruMuwnH0
	 a/zhaqnr11RO4tVSeCZ0IEOi7h8EmnuzBT/s+sdbT2qjZfYzveLM8jdCZgqUliy3VcJEO
	 XggHdygQNKAIMSICEFh5CZY9r3YhPEZdrHSl68qQJlqN4hlXgQTITLH5ot6n9PU6b3xd8
	 TxsiTgtBWI+WvBidMfN2nIwBRJjuB70i6XhmSD9WskUezX9I54lwH4c8O1qDe9oAg4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="UMBdb/pQ";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Pi/qdj5l";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 433B2606A327
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:36:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 433B2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UMBdb/pQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pi/qdj5l
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7U2X62433937
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:36:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=uZJ/CbQRkiY+G7k1vZU43fqp3ZE7RCMZ1bq
	DDTNukbc=; b=UMBdb/pQZWvSdJZqv7SJREnguPLMGCNMptsv6zxSNICQ70Vytzp
	W3kpQDnRJ/tgE9CMU2K0xKewzH8z+KMB0WBMJ+WBj+5nDHgAFp0KyJE9Tqck9LlZ
	V2dDFJmNwVxQXLyQX6HCq26u7ESb26XgHHpw5d7Gu01KvVW+hzqZLl48wmsHPbMT
	V7zH0+4uKXU9cuy7wI88izdkUY9mdq4IBOKtUSxmAEsP0DCMVtbqZAB/W1zMvNWk
	0YXdjkUzmx+8b+IAIvv+HFrtu2vU2LtlKVmyNm65T1ikQLir5xBURYJIpaJ0zVRK
	UEID3eLPOzLYBKpAUOAvEubYfOxbHM+ShYA==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e0hk3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:36:23 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-921dd762487so13576576d6.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 01:36:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797327382; x=1797932182; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uZJ/CbQRkiY+G7k1vZU43fqp3ZE7RCMZ1bqDDTNukbc=;
        b=Pi/qdj5lMHog2+nK0wOLGcNsmetktEfT2CYpIDlt/zYW8PkynzZqO6SGMYaCEN6gb4
         7tq0nYwtfSpiyizXCO9BVTK1AcXsg7iG+8Eh9AJaFWxwapt0B+fIY97EjIXI9uiayw02
         0xuMg8Dp0W5WdVc18iXAq8AJzD+DcWQq1Lb8iR5h4EYR2rDhLK6mGVqjyqvRc9SkTI9V
         /efv8GPDr26vaVhATsNhF3phTaL26lLrdT2bcGaYcjxofP8RNK472VEM1qqYxSyaY+Gk
         dxIp4TNHGN4Ilrzf4GO8GGBfNfQyVuiIi/+dCXXe31pxGP2BZQQTc6j+t6401wOiiIr3
         LbfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797327382; x=1797932182;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uZJ/CbQRkiY+G7k1vZU43fqp3ZE7RCMZ1bqDDTNukbc=;
        b=rRucaZCcS04YefqkrkR+ixwxBp06v8TReefLdDAMg8ELnX4gd8lXvj5FMVf7xC+ZnZ
         /okERJl1REUf7N++AY85oHO/7ISKS1Huwenhb/IupSzSRBGikcDVGQ4NpQSQ8R0Owf2Q
         Lqo0S6WhsFazVl7pH43qYtTBc4fIVPH8v6IxFO7o3ZlYQWGRP6uoqeg7mvoGhYNX5U+8
         hFKRMWbtWzhMA55IAdQd4ikHg4J4nH0UeyXfC8uaMfUv61kWVEpX5C1QNb6Nt8TIZ2kL
         kiCWXxzZQDi2fIwjP0F7wX4StjEuQ82b4D5epUJpoyFceeTZjJcjbXOYiA9tRZvQs1Yz
         EonQ==
X-Forwarded-Encrypted: i=1; AL+hErFIb0kLxCpzwQcnarP7U1rG0qfnh9Jw5f5BQHtuSrDCvshYYf9az2c8pvjYf5xEYgpVvgjPRN+jA87UJl4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/zITxTudf3s9wiLWPh7ExRA4F/MvWpm8tUSwC97UCX4XXloqKF
	fA4NHI4XU16Ji9ypGun9Gavt1F6xHO0640HjOQHkSUsp5rneZeFlyX1MLQMNK63xtQb/1ylXmoa
	ZhFriSuNW6AwhEIWSl21Nb+k1kXiUouweOMaYYv2Jw60JcW7b5Cxv9fPt8efrf7kyRHzAugddHz
	o=
X-Gm-Gg: AZFdTZf1fVWa/gsuTffCrNzNXXeKt2Upc9ZO4QDSPy4DenwL2xaIM1ZsNYWeuq9xtpq
	ujfwGFgR2THzOa7fom3uQDmOvgeIwbpl3RtMREi5f/ibFP1yllShNjY8JV55MYWRW/cYXVBINdO
	TOMAws/JOVdG08+3PDaZDvB4O/a475P6xo84lpm6U+kysv/YCuUofKO0OkpvV/NloaQJjDrFqCS
	LIO1YLD0MPP4mhrqxTbwKYrbLPGmP9lPPjbsmnRhnpC+EFbz6ESE8Y122wG5sUuRyUrwl2e3BmD
	JCGePhF0PLDXdBAKVbYETZiraksjUIrpmnR99E6o4+Qk9p/C3DIvEzVvSmwxr+kpOttE5jI//qN
	gjuBRAl/X2tF4GorR7vevQ6wGb7ePLv+Vq+BRTTYgo7yeuqxvQCqoMTO/FaRfPco/0DGkOFtTyg
	==
X-Received: by 2002:a05:622b:1c3:20b0:560:36bf:21a4 with SMTP id d75a77b69052e-56036bf3af7mr1977601cf.0.1797327382424;
        Tue, 15 Dec 2026 01:36:22 -0800 (PST)
X-Received: by 2002:a05:622b:1c3:20b0:560:36bf:21a4 with SMTP id d75a77b69052e-56036bf3af7mr1977421cf.0.1797327381968;
        Tue, 15 Dec 2026 01:36:21 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578d72bbsm37022966b.83.2026.12.15.01.36.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 01:36:20 -0800 (PST)
From: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
To: djakov@kernel.org, linux-pm@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>,
        Atanas Filipov <atanas.filipov@oss.qualcomm.com>
Subject: [PATCH 0/2] interconnect: core: Add an optional commit callback
Date: Tue, 15 Dec 2026 11:36:18 +0200
Message-Id: <20261215093620.3244788-1-atanas.filipov@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfX15dNhYcNqERO
 OqseEUgp5j+IR3qPcSBPqVxMG68qc1ynv7Y7/MVcFfHw+Av5g2C0OcCkkpprw/nGYNm0RoxxWjN
 /5rAjJnaFCphChhoc9cn8YJ91fwcQN0=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b210a17 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=KPoYOrkJ_P--I5ze_6UA:9
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-ORIG-GUID: 8o5o0J9zzsj_7utnpTvCuqFyEbHpehHr
X-Proofpoint-GUID: 8o5o0J9zzsj_7utnpTvCuqFyEbHpehHr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfX1+cBwGQrQEn+
 2Vg9TL6ANQFJEwKGgCjhI/YkkAki5fWEZxDPLdPxAj94rSqHuiySmX8ThA9rxpYFeINMUCDzT7u
 ruUbAHLpeiv8VeTM9w6/CkNVkUlJ3GmYjZYkpj9OcarU5ZkuElp6bZo7eKyPAlxQJVWhyFtd13u
 13BSsDta+mGzz9woKW3R0ZdpU8AdMdr19pyZPG2zwl8w24CHFnKD6k644fz1jGApJ3iw+KgCDQ8
 UWcgC6QCw9E59ePpeYmDwYjsnjht7GR/ezT8gGtZoylAE02WgcbO/W3rR0Mhc/el6FDY0HEFow/
 vmVP2B0kDrTCPAFoFCDYxuC44gpEB5NpvhLHe+g8u2NdYL99B7kFkG1igCepUhuoml/GqSZ0qSI
 lxiPwO1cNL4qH2zBIdbRMFkvwHI/INr/iqbIs9m5p5+B4B2ONRBkF/CJmpCfoq1tc59MrgUDYu+
 lLiJoUqWsapSWnszIdw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150038

Some interconnect providers scale clocks or power rails to follow the
bandwidth votes. Today they can do this only from set(), which is
called with icc_bw_lock held. This lock may be taken during memory
reclaim, so a call into the clk or OPP framework from set() is not
safe.

This series lets a provider split the work in two steps. set() still
records the new state under icc_bw_lock. A new optional commit()
callback applies it later, without icc_bw_lock held. Providers without
commit() work as before.

Patch 1 adds commit() and the locking around it.
Patch 2 lets a provider with commit() leave set() unset.

Validation:
- Built for arm64 with W=1 and sparse, each patch on its own.
- Tested on RB5 (SM8250) and RB3 Gen2 (QCS6490) with lockdep enabled.
  The test used a provider with commit() and no set(), together with
  the other interconnect providers of these boards. Camera and JPEG
  tests and an interconnect stress test passed. Lockdep did not report
  any problem.

Atanas Filipov (2):
  interconnect: core: Add an optional commit callback
  interconnect: core: Make set() optional for providers with commit()

 drivers/interconnect/core.c           | 98 +++++++++++++++++++++++++--
 include/linux/interconnect-provider.h | 11 ++-
 2 files changed, 103 insertions(+), 6 deletions(-)


base-commit: 0caf783ff13f7742f816097f9beab830026a5983
-- 
2.34.1

