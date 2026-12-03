Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796284273;
	b=oqrr5z9ljdpEJ8UsKLsBsPhw8jvMhXmEkQ4L/cpMOu0b6Vh9mfjuTtPuvMHFWDrvqH7O
	 YMKO2Kn+piZhHvQIlkHtRxgwT0Zb6Jq8N7FZPBucnoDug5u2I0LyJ66ssAHepspFBw49S
	 rdo0KwcENZ01VsENwujNP4yRa/tRZxAFZR/49MTxp1FVJoE6bGXVER+izkg/CGbiq4X3q
	 QSshOdoaEY5sCUIz7I3nki55eNCdHemqsPALbFMjhwpHcisxsQjLoEGaddsUfG5tZ2S1B
	 QMOT1D1dj5RJpFNixW7b1I9L6QMmNWW9x6VfN1rnOHlGX/zWqS2XQt6AGdaifa4ObNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796284273;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MK71kKctT9vcPX67FUGFnIn3sPvOikE/3hduCgDfV4Q=;
	b=A/6NMpwLxSnVVSjVfa6zI8mBlyU//xNwDKFU6oEvewVmB8BQSbW+jUNFai/nMy+xz0xo
	 xJx9vIUfHmH2V2YyYt4nZLGkKUjQVLl9CrKcd/p/YFMLOcl5Xmeiy8RLOdaHjVoJeUyqp
	 CUm+HE+UmzPWB8Y63dpklJurnyavV+EqmjCUUpp+xgbZrN2MS1L3xyy7QSYg6BCE7JCIB
	 2yDBw4OvGWm6wWi3z84eZzpH2Fp4NbeSTkvb60NTnk25PQ/HiI37j3CC6wrT5+J7fL9qL
	 SAECzzNoLDqg7ZOWB6I3dEHsKDJmwszWIH95WazlAFlfH+5WQ1I8ExlfsxD7yB/aZ/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Udns86bP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aASc2yaE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71D13606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 07:51:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71D13606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Udns86bP;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aASc2yaE
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36k5hL1201761
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 07:51:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:message-id:mime-version:subject:to; s=
	qcppdkim1; bh=MK71kKctT9vcPX67FUGFnIn3sPvOikE/3hduCgDfV4Q=; b=Ud
	ns86bPOKg7/bJd3LVQNHjjsYXEjssdGY7BA87A+Szj2UOd4j+YxzxgZpIK0zJ53K
	nQhqpyUMuLV3AjNb6+HeGDtS2JDxyaS8lmtX7jQwh6R0wZi8isriJzGsfkDcOp/C
	UOpKnP7ajZp/RpOxvbm1ASn9v3175GUchDdA90TQVHU3P0z7z5TeYrVHWIT5UMJR
	e+O7WXGsFZQ75EPkCTZWZxYsPrz9tbdowzFu6rPh9mSn9eMSX2ezKI/vWYVJUtBv
	T8v7gc/Ryd5gosp4Ehbc0X77OvErAm4KCN4DmwpkuGJmvPebJxLYhiLZZLYAgd06
	hbCE6fBQyKuuZuf+LrQA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaqrtb3nd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 07:51:12 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-934963b2bc0so2496104685a.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 23:51:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796284272; x=1796889072; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MK71kKctT9vcPX67FUGFnIn3sPvOikE/3hduCgDfV4Q=;
        b=aASc2yaEBUja9ooXqfzMF1l9O2rwEox6hSozq+KGwI+fkPtu39gXdBNcZSiu1jzdBJ
         irujmzJqYZax/34xNZON4xbxfqsl80eoQQ4XmIC5yCW5or/okdiYadFd6i6dMk8W5oRi
         U8cjCVhh5q7wsIpVIVX2No4w5RV+0IoYheFMUN7UaWd1Hv9PGmY+rhIBbZDkysaElfnJ
         jsLftSIgfvVh3wyNYYs4nlykTGonYjYfcaWPLaNcb/2LslKQdv/gwkNAkNBHsHg6d6cj
         6kLYw5EN65YZDTLvHttn0MN2DjdtYqr9ACLomPIJo4Fi7X9gWO4RiV6ISNa8/7uX4hS/
         s8cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796284272; x=1796889072;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MK71kKctT9vcPX67FUGFnIn3sPvOikE/3hduCgDfV4Q=;
        b=bpKQs9/xptp/D72qNC1i6cDqEnwnJhcH7OBisnWJYLR7nFw+ascjL6pgDONPhJSt28
         1AULGZNCsFDlj1+3Zv6X4ZxEa1AQktX8PDxmhm1mOX6ut0/0mvHG0gZNN6h+rNq4LGQR
         IM3CQCHORXW9e+hV4VwYTdsJ0GDRgBqDVVsCGeFtuGRvHH8VDbUdd6T3qsWPy/2mLhjo
         cSI9+vwDND5Zd2lCiJdSVozurWuu9dM3EJut/a3GIU6x8d+WzfrPxMYJ2kV7s1TG/x8u
         MJmp/L79juXojiuB1QQLbLvXOalBDJa6NCPMO6mN34vC2o2BgC+Yj/Mt1b0MBOHFvinh
         Bwxw==
X-Gm-Message-State: APuU4Z/NyeXSgyeQI0llrmVHvmA2PPIs4WPdnIs4ooH1n9UqOVBcqzeG
	OCETGQILKLPe9EmcPvCMTwFCIysVCo7RNaFe+x0yJ/CepBJjw3SXeWLqQNaJO/blPxQfNCaL5ET
	SGNJJRykbeo3QprcPlp0dMARL0FhgIL1L0ktaWu5DXvXqx/iu8Q0H6+TxKrtXQYpz26I=
X-Gm-Gg: AZFdTZcocS3g7CW5yYjI6g1Rwb88o3wHjaUd8jQOVCGZrb+BOXrWEdJiCifpSTAR10Q
	FJkWNwiCMsD/F44tnJeG6MiQ+CgYypnlwCY6Yq1g43aDJqv1kckpBALlzKdUR5APaWWruggeRnb
	qCJPjX0BwbsVnA2IadylBGI/b7VCFwNOxrv5WbIcvU+nlb3lDMm4fmTPrbTF3oD5GSynvZsGKw2
	TbCkuK1XRJDLo+vCAg34Oa6qNI8p67r0syCa/q7/2spZUf8gEZ34g4ZBpcta2AMuQOCb36zL4R4
	Q5VHT6/VrwjapZ53/fgOBV/11vYQ/MlRCnv7RdZnUSe8AjWacIFboqKoDmrt3WSFFw/4Rd7VTTW
	qqHYVyxkkLq6TMx2Rp0wznqrwImM8LxJbjJw25xbWJmWvFl94jyqim/+EKxdE3BGop70zbY7OI8
	4cL0yiIyQ6GtwL1PpJPX+m5fFHG+aWxHdo/ebAD4S7719WXNPT0SQPo+DqoUaoATwNAyWzhTPW+
	Es=
X-Received: by 2002:a05:620a:4625:b0:93e:c12c:43fa with SMTP id af79cd13be357-949bab78b0bmr7814446285a.71.1796284271715;
        Wed, 02 Dec 2026 23:51:11 -0800 (PST)
X-Received: by 2002:a05:620a:4625:b0:93e:c12c:43fa with SMTP id af79cd13be357-949bab78b0bmr7814442785a.71.1796284271169;
        Wed, 02 Dec 2026 23:51:11 -0800 (PST)
Received: from rayden (h-79-136-84-34.A175.priv.bahnhof.se. [79.136.84.34])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aea8063sm1419723766b.45.2026.12.02.23.51.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 23:51:10 -0800 (PST)
Date: Thu, 3 Dec 2026 08:51:08 +0100
From: Jens Wiklander <jens.wiklander@oss.qualcomm.com>
To: arm@kernel.org, soc@kernel.org
Cc: linux-kernel@vger.kernel.org, op-tee@lists.trustedfirmware.org
Subject: [GIT PULL] TEE fix2 for v7.4
Message-ID: <20261203075108.GA132277@rayden>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
X-Proofpoint-GUID: AEZSMHE5klHmmZLnBS2Bbeh_L0k3FCSp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzMSBTYWx0ZWRfX8U5BoX2UeZbq
 8ra9AKw+5/sKvIlVLyKkf+0Xgnt5KfRMPuUMqsm8eWZxOPcIaR02uGcJZoe3l+hWY0dPDk2hT08
 5xqJlg9bmcCEiobINp/v5cByOPwOlyY=
X-Proofpoint-ORIG-GUID: AEZSMHE5klHmmZLnBS2Bbeh_L0k3FCSp
X-Authority-Analysis: v=2.4 cv=B54sQ+tM c=1 sm=1 tr=0 ts=6b111f70 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=dMv3lA6PLLkT9/uWe4YCGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=KyRjHmHKXXPnJxnbqygA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzMSBTYWx0ZWRfXxRKcN7rodO/C
 s/pDO802z4geXTA+/3A4ykhP3bB/6ASqTy9SJg3ZgP40VXfuXOU3m+1FkyMWBQ+eDi3uNs+hKz7
 yC8NBHV27IByn38yVLtDMAqxXkESjcGJRqns3/UiQ/e8ZkFB7VV01rAh+oW/u/evGJdAhMuyCYm
 UwjY+UevaD7cUhuCoPfHISphWh9pXlUQjeKG4YrkXU7X4qdJwvQmjEChPBjArW4j4POyGgE8Huv
 04eQH7NTov/8ZVd+HQ/4QdrN0ktXWnpaXfIdrDB7B3dvVai2A+d/4qz/p3Qm1RNShnjXSY5LRpt
 8LwmPjvSlVXZfE9g6lgwKoQwrEOc5bmolu6XxbSltPywDg7AT+7bCQx7XcTG74BHFjz+bFIerKf
 TYBCL2/2Uv3VT1EiB1Ho9aJZPT8s3soPv8Boe6F+0uhTky0jlSiIjQO57FdrIOxj03fcLDwz0L8
 ClV+r5xDCQSuyTgXN+g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 spamscore=0 bulkscore=0 clxscore=1015 malwarescore=0 phishscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030031

Hello soc maintainers,

Please pull this small fix for the TEE subsystem.

Thanks,
Jens

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/jenswi/linux-tee.git tags/tee-fix2-for-v7.4

for you to fetch changes up to e4284bb8eb05d78cd1d79f618bd4c931d9ad33d5:

  tee: shm: don't warn on an oversized page array in register_shm_helper() (2026-11-05 13:41:58 +0100)

----------------------------------------------------------------
TEE: don't warn on an oversized page array in register_shm_helper()

----------------------------------------------------------------
Georgiy Osokin (1):
      tee: shm: don't warn on an oversized page array in register_shm_helper()

 drivers/tee/tee_shm.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)
