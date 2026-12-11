Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796970898;
	b=Km3sZFMNAW0a1627uNocxmqECfw1ci8lkYKdU4PBsEecl7Dq7ja2+sPu2V0ekjKK37+6
	 vIfoKd6aQ84udOkBuoPPR8VrjkXRzB45bo41/AH9TOkanEUZcBS93JlYcKnF36ew5cEmW
	 YUF4yXH2hJEEbSex95V953Z/ho5ovXDHu0JKXLAPdkwQNV8iy5/y3Kbdx/y+dxKvM9ol4
	 r5ZpQsg1YaCAFvO9/btUlXJRGPF/nD35e5Ja4xVlRm6/T7JKHdvMFX7Psz2KTl4b2iiDq
	 abUe9Be3Y+5G9mqT6qINxYUDSU6bqqpm7Nhk1ZMFLdE88F//MrtG9q4dcVAUjGrWEFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796970898;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0NDgLhoQRqApxiWe1Gk/sJN/Bpktj2XRDsHlgO1v2RM=;
	b=CB22SF3zh5VSWutp0AQLO4RZdrqbdZVGxWaYPmdsxdChU5lYCXKcetTVz2XcXvWINH6m
	 X3RYvD1JB4r0tsKfKunN1fUJ51169BSG1NTa/XDlVtce7u+2nZkSDG/wb7wDsDJ0x4qfl
	 s2q5DI+C9tiX3pxChk3YdetgWhFaq1Z9dzHfcU7XP+ksn381HIzyjMqH2zxs4B+JwhjH/
	 fCJaQF/BUR6iXv6FBPuDRWNo8kYZifPQcZT+rw3YbYiAqFPDiGttgG/0irxIsn0Y/byb+
	 Y1TzjrCYWmVBDA8i4+f4v55IXCfXA29Dx317U8GdhsnDAYhRLMxYOgp10YGRLS5fw6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="nYeCC/qX";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hBn8zWD+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 433FF606A685
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:34:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 433FF606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nYeCC/qX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hBn8zWD+
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4ufcn2576906
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:34:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0NDgLhoQRqApxiWe1Gk/sJN/Bpktj2XRDsHlgO1v2RM=; b=nYeCC/qXODwKS/Hw
	tyJmQrHWWoiGvJRqnyV7K+JfCQ0TdFKp20lCPRSmXtCLnKVk+LpXNULDrNBOncpu
	58KhL6RR0qfs3K9P6MoMP2RSFKAfrUA0dPSgVDmcZgVl9CLfui0vjLomTzJM1xAr
	CjxrVsKwdOkJWOaP1MP+Nr0Lzx36BW95k+KpFTV9FTW1yP4sG9B82pLBx8xMIXJ0
	M9KLBRZbZ/EsW3U9Yn55cb4BniEfgiYW6GauxwrmtwCwALoNQV/7k8LoccPreoKJ
	Epg1kX3rb7z3i2+0Itoi6UVsoPcQBA0ca7MsNwlRj3j7JOEmFgSy25Yl58R/w1Gg
	gHsRNQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hthrtj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:34:57 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b5c5797c3eso537142a91.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 22:34:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796970896; x=1797575696; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0NDgLhoQRqApxiWe1Gk/sJN/Bpktj2XRDsHlgO1v2RM=;
        b=hBn8zWD+WgQXZqnzEZplq/WRcUR1GqjQ2PCy9VIbrG+O33h7lBP6y5Ej6Nzy6hzIkv
         +/Lbzm9xRyT0pNI0x/HvbvBcivfSQT3p7ZstVN9L5iXUn53/sMMkG0I18s7/w+MIVxnQ
         nnQN11TrK8L3JiAw/8Uk1oH/HUioAcLcT+/u1mFwsOPYKyW8NV/g364AVU+y0W1kTQBp
         Ff1HXjbVkQaihJFoqkLRiqso+sCUt53Hql6NDsExO+u2qlM6HmDk+kLByQtE/OVTAhBr
         Ou4ztFEiqwntKFZBZVMa75bQexJW3MOYfV0yixAotXU5LuIoEBewYy5v9fuv2XCb3Aj1
         vdgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796970896; x=1797575696;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0NDgLhoQRqApxiWe1Gk/sJN/Bpktj2XRDsHlgO1v2RM=;
        b=aufIf5LwrB3YD0Kdkoul2+qK1tSJr0qDNwhtdyEd7jzWkhKj4iZ0BYFrLkZrkqfZkQ
         yVgPsLcoPeP5zSmrgUvGjqRCkhDuRnQSxVbqzukqFkc9RUYnAAUBb93U5PSUJGi9Pdng
         W9YmECPxpj5XJy98KC7B5nWWsVwM2tc7k/NaXddQNV/7dLBRp2H5VZ1rp/OvKmLmvBFI
         rPrPeap+leR1rJK0e+dXXNl0qEtlIwVEbYzCbXQ1Q0tVRFw9SC/2wW3DNpc2Z3O1Uy4l
         WSKE/0RKaQOMoV7s89c6Qi7k+dw4v3pNK+ARreyFzeTjd4hBWLX6e/0TPgxio4AOA7Wy
         vOvA==
X-Forwarded-Encrypted: i=1; AL+hErElXgYh+8sRn9iTxYvzqfi6ystLDgWOFzyYs7N2pm3kWhv4gzCfzHOAgb99nLLecXssUwP6aHdJF5UFkcc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHhYkHOqn1jvJ2EQ6Lv3Q4Eto9SwsT+kjLgSY+OR9f0mJgD45o
	b1UPJTv5QnfeUFAtQ8F4g6Xs2SAjnOIWjzyOvIip8NZHDAjyyOlAR3O0QlUHI5OzR2EjUVLhCqp
	6wcEDkfRpi84vhEzHqo1aextoZw8e8Zprg+ZQlJl7t0+30sd49si820dG5jrKUp9ATAdbRfV5iq
	CZQw==
X-Gm-Gg: AZFdTZcFH27ypdRYLhfLnN9W2aPiJSCyRVvBkuDCaaWFRz9p9oh5En1zRTjyiwNQ+VQ
	idigqbEwkJrUpl7kzXkJWYZjs+fJkHKL6xXWcXNfd1MZAVAUVPfQINKairYr/bYIelpEMrGMZsq
	ytCRvKzC8KnIptL1PguuB51xuabGH7uwNaHvCTLXTbvaTu/PtfjHTtaUp9kOzwNpIFH6oO10481
	qcL+882YoYnWxjTzx5TAn5NhhTaIee3ha/dwzkKLsU2rlXYqU6YhtsRggki0hoi1m/WjrDuYOoy
	RI0SmKvrW9Ze5C4we968qLPBiBQSuCVLhN5o2CdHITPMmnPLu0DwC66biJGmW/KyyqkHSkQEQrr
	fbBugB30vAJL48iwXNHGTvPl5MitbzMw767VlUJThifcP7kheCOXdwy8aSUSHTOLWaD6slHf419
	dUwqaf48KbRBAjUQ0x6leIbynf
X-Received: by 2002:a17:90b:1646:b0:3b0:96b4:ceb7 with SMTP id 98e67ed59e1d1-3b8ba1c6699mr1434404a91.8.1796970896103;
        Thu, 10 Dec 2026 22:34:56 -0800 (PST)
X-Received: by 2002:a17:90b:1646:b0:3b0:96b4:ceb7 with SMTP id 98e67ed59e1d1-3b8ba1c6699mr1434368a91.8.1796970895443;
        Thu, 10 Dec 2026 22:34:55 -0800 (PST)
Received: from hu-fenglinw-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc421227sm1213606a91.3.2026.12.10.22.34.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:34:55 -0800 (PST)
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 22:34:47 -0800
Subject: [PATCH v4 1/4] leds: rgb: leds-qcom-lpg: Fix single-entry LUT leak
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
Message-Id: <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-1-0c26c69df009@oss.qualcomm.com>
References: <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-0-0c26c69df009@oss.qualcomm.com>
In-Reply-To: <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-0-0c26c69df009@oss.qualcomm.com>
To: linux-arm-msm@vger.kernel.org, Lee Jones <lee@kernel.org>,
        Pavel Machek <pavel@kernel.org>,
        Griffin Kroah-Hartman <griffin@kroah.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Anjelique Melendez <quic_amelende@quicinc.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
        Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>
Cc: David Collins <david.collins@oss.qualcomm.com>,
        Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Pavel Machek <pavel@ucw.cz>, linux-leds@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pwm@vger.kernel.org,
        linux-doc@vger.kernel.org, Fenglin Wu <fenglin.wu@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-17187
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796970890; l=1815;
 i=fenglin.wu@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=YMWRIDXyPBG1SSZb3nKSx8QJ5tuY7K+AmXfS57hQb9Y=;
 b=a/1UxpLl5sB2eQC8JpbUEG0b4xpRAoC/rRtJb6JnAqTNHF03zvbeyqu6Nmgwn8EY4t2wr5+Wi
 4KCns0fma02DT96esGlN4Fv+nQrRrd54wcvtD4X1U/DxibB4wl4Tq6o
X-Developer-Key: i=fenglin.wu@oss.qualcomm.com; a=ed25519;
 pk=hJdt3E7o54lql+miD2GaxwF74cDyhgNwMbmFOZ46bRU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyNSBTYWx0ZWRfX0/QYzAjM2z26
 YdygtJjJArnnv5YZjhvnx68XzhzCX0OAzjg4aEls6g6j/oyDmYi1pMoZvmeYbu2LjlKWQBV7iRe
 T/lFFp414N8d2j4cdRg9FLvpNnhyRdEp6evGko5owt/lUwxKAwteAwS/DZWv570iRWd93RhE3Hv
 u5HF+qtCjQiLJy5Oby8VfSefknxs943rjEP6CsFbbnjj6ZOKf6nrfVm7WOnLYplLi8slKhBS+Rx
 HjP5tCdpg0m3Zabg4PrS76wG3uXW/vVwms5g0KQB9CxBbYF8unmeGOMUnZSPW6X3InqSx4qSnwb
 2R/GNKXjAZLu4irsnnp4DgQTa6DWPAkGEGQi8XiQu+TDGx57eGOWnuv6PRCVMt/mF/rEDpTblQr
 dsEbLC9ue21B20Cqx1nYlOARce+JimDTcLD0pLqvuzXrd7GnLNp0MQbYc9RoWxUgoGsoTCwykY3
 BV7+S7xYfcnFuHSS48Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyNSBTYWx0ZWRfX3x2ifyVsG1xj
 viASYdTCMzuKGF7scNOnwEF8ZRV36Ee4ffM7rIeIpmKdBMMQEqQOD2+1sZZV6MFJKj/z11vjqdJ
 coTHLRi3pC6uu+CM9Qx5sE2XkoVok+Q=
X-Proofpoint-ORIG-GUID: 6OOFWfhvVQTvgjkJYwKTohvIg6AXO5UJ
X-Proofpoint-GUID: 6OOFWfhvVQTvgjkJYwKTohvIg6AXO5UJ
X-Authority-Analysis: v=2.4 cv=F+HC5ahN c=1 sm=1 tr=0 ts=6b1b9991 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=D5s9qnzRQ8v5-tUEqgcA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110025

A 2-step palindrome pattern is compressed by the "ping pong" detection
to a single LUT entry, so the high and low indices of its allocation
are identical. lpg_lut_free() treats identical indices as an
unallocated range and skips clearing the bitmap, so the LUT entry is
leaked. A single-entry LUT range is also something the hardware must
not be programmed with, which is why patterns of length 1 are
rejected up front.

Avoid ping-pong compression for 2-step patterns, so a LUT allocation
never ends up as a single entry.

Fixes: 24e2d05d1b689 ("leds: Add driver for Qualcomm LPG")
Closes: https://lore.kernel.org/linux-leds/7e474cdf-fcb2-468d-844d-f8afb5976d16@oss.qualcomm.com/
Signed-off-by: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
---
 drivers/leds/rgb/leds-qcom-lpg.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/leds/rgb/leds-qcom-lpg.c b/drivers/leds/rgb/leds-qcom-lpg.c
index 24ffe079f221..653391c6f893 100644
--- a/drivers/leds/rgb/leds-qcom-lpg.c
+++ b/drivers/leds/rgb/leds-qcom-lpg.c
@@ -1042,8 +1042,13 @@ static int lpg_pattern_set(struct lpg_led *led, struct led_pattern *led_pattern,
 	 * "low pause" and "high pause" with a dedicated SDAM LUT.
 	 */
 
-	/* Detect palindromes and use "ping pong" to reduce LUT usage */
-	if (lpg->lut_base) {
+	/*
+	 * Detect palindromes and use "ping pong" to reduce LUT usage. Skip
+	 * 2-step patterns, as compressing them would leave a single LUT entry,
+	 * which the hardware doesn't handle (see the length check above) and
+	 * which can't be told apart from an unallocated range when freeing.
+	 */
+	if (lpg->lut_base && len > 2) {
 		for (i = 0; i < len / 2; i++) {
 			brightness_a = pattern[i].brightness;
 			brightness_b = pattern[len - i - 1].brightness;

-- 
2.43.0

