Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796970896;
	b=T7kzMvs32H7I3mzUWnusZgspafLid8gCsZFUDVBfCVjE0AXB+GetxwcSA+1u6tOQuIM/
	 UmdhjuR3fdophMm+wszqaKnO5IngopanRd+saE2Y9sPACSHY7dj7k0UkbCYtDGtxy0C44
	 1wyStXRVFOrhzJfc1aAq1PHqKIWrdUtCW1BqcUfC3C6SxCuNBgHTsNXYYFaWEnpemk8uA
	 2EZ+S3IMiQfb8WCbSjpsH2cFCR/vfIepA5+5VY1xKqmPEm5Rrgr4k9s34M+y1TB043jiT
	 oNpg1DWZHV4aVFRGab6daczeaSKWkwVF8Rhr3ns7U/HSieuheDgvKCXku+GN7LzAgjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796970896;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MHon5h3tKgHsn3k/gpIbdjWmGKGGMYOc1Hu2HZgGsSU=;
	b=TQWzk9aqNfvuQ7NLS9uIMiaDzzPPxZQKGu1RJ2hklYwgVBqLADhw4544zP9oezFPhh0R
	 Jt2dc5PpPQYb60ieGJ5xFOmOnQQYeRDTSNFTdqmUuKVZexL3yqMzz/pvYrNb2C3n88VGo
	 OytiSJ5Tf1quR5AmTEiF4UoIZWKAVeTpybIbur9C3xUvIE6lajtSQNUySzZDCkX0tTb+p
	 jGtr0AbzTXyuJDQoOPV0h7miOQkUwugVD3GcKijsbFJvEfzttVEUmtd/nTsoJeXCUCa1y
	 Gbrv1WRAWQWPSkLIKqF1xQPNICdxQ0QkSRRmWHnEKMLjS1MtLsvAS3TwRI8t1taUe8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UQlQW9Tq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G1xdeJwY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69AAB606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:34:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69AAB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UQlQW9Tq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G1xdeJwY
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4u4dQ1847333
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:34:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=MHon5h3tKgHsn3k/gpIbdj
	WmGKGGMYOc1Hu2HZgGsSU=; b=UQlQW9Tq5hvXqV987qSEIiPxXEkNjyyjWp8O6P
	Ko0OKKJfKsnrAGWprkfW44QeGn31sQ+d/FmO8WubGmNPBwAsQEh/SkYXWxmNT7p0
	McLhTd04oK9btTOcPt4bxC2MaWAaLcJims189Xl5XG3ftRDfGh9ILQ4GUOdN8VyT
	nfchQ5mteaduifSwmXAjEVlboNhZvpRbXl8BdYVyLAtXlV07IBwaAOXQsMt+I9Mw
	7yS2X2CO4dWSCutz/89GZHAKbvOU8i2Nwr5FhAqdutX8Vmo7JKfvfMtaWJkS1tNG
	Ndowln8ZTfhnX4rKR5ncZ/LjLQNrN9z4rFK6r7TeIvX4kV0Q==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6fb956v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:34:54 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b85db0745eso322190a91.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 22:34:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796970894; x=1797575694; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MHon5h3tKgHsn3k/gpIbdjWmGKGGMYOc1Hu2HZgGsSU=;
        b=G1xdeJwYi8nyibn5vWuFd5hT1e4BQaQsx1PRp/HESQOvj5rN4GqbGyOwWtlTugbb9w
         ogP4SGULTXiMHxagYy0lj8Owrm1nVo2JDrSPnLwazYWsA2Sv0oYUWBL3wzMw/aoDO4ho
         Zrq1BDC9IbkD9OvwTV6NrfcnrqZCrHW1C/RDrsKEHopAIwRR2t8xuQOx4XHYVtIJHjvx
         xYJaw4cil9otWWqlhQDsNMDSCjGxejjtbZUSzIcrU6n5VbWpeP7TkT1cc+qnqhUvkSAe
         Co2znuXXJIkGTZgjRlfpJy8Rzb/sx+IFAv15o7KSMrzXfz5BGTdqAyX5vIWgs0YiqFGx
         VALQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796970894; x=1797575694;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MHon5h3tKgHsn3k/gpIbdjWmGKGGMYOc1Hu2HZgGsSU=;
        b=u6WSI8V7hcg5EzTzfipw8CoJpwd0cUHTv5V0TwQMeKORe0iih06MSs7xD9oBJTYQaU
         kMN0GdcFyVhHFtO6Nu+gA24WlSHMHZRRsC3leC/juC1gKK0aIWCF0iCZ6fQQgKsNPHpt
         1zKoNAso8nEn0up8oEJ0IRQZlmCq/qK0OZGOh15KzGMgut9oYIltrxgKxSsmXu0BCWKu
         Ulq05SSoj0zgJeklpkil2azluHc32WfZyQvlIvmhFW6yOMXuauPatQ3afcnsBf2Li2xn
         YuhDDCUJOArYOoJFLweViqbPpGJncLdsePnic05krw/4DEa1AGJ4W9ORarTHBjm78C8l
         /Pag==
X-Forwarded-Encrypted: i=1; AL+hErFby1tsSe1pgN+8ErIsNGzjJIOZ8Vcxhb9AHWmVayrlg2uqxySrkcbSgUw1Ig4Myqsy36DOnFNZFNvNtBs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGrsEQYXaFfZiHMqYtezmbB+OAJqEC9Aruq956RotRPd2qTyUaN
	j07ayPXswOQTM33oYPiS9vrL7yIMoMUc/nBPiM6x/PKf+Myvr3Ef/pzapz8jqa3qU0fB055emo/
	0bql/b3RKbrg0a4A8KT+MscvgKSMuYDHuXHfgl/Q8SObVEA3Yt4ogHvJf7cAHcWkIj6I=
X-Gm-Gg: AZFdTZeN2Aphw9yg+QReFG2ADsSW4v1hDTgb2Ghq3Bb1Sd6iXr3TzduK3tqrGRbfhqC
	/BPylf8TXz1r92PhCbf2fcJmNbYEueXXYL6402rTqvmg26GppVTumNBE591vBMr3j2AHXI3ir0B
	1/ImTU3C0+CoygKIif9UOWj0ISD90E8c/SxTRW8E3VV++yPGQBgplLkwqj4TotXyKNldlBO8yOF
	WycphPHa4yv9Fhi391rr35+HijTUqGjjOPfukl5C0u/YKQWlHjaIUv007+KhQ1YGFhhBdfdJzmA
	/liEp+NeCF83DKGlBV7RjEXOTnlHFSD5U3Cy5rYiXGbvl/Li524sICsyHIAewNEqDJUAHm3PxJc
	95VPgj62hWx7S3x08oeJWaTEna2kf0D/j2uNRJD5+2On/QjEJY/fVC+DtgEOirYjEY5actoGzau
	evUdvUPWlpNRkHvWkcYRYozp3K
X-Received: by 2002:a17:90b:58f0:b0:3ac:860e:1af9 with SMTP id 98e67ed59e1d1-3b8c312d5e2mr407127a91.41.1796970893592;
        Thu, 10 Dec 2026 22:34:53 -0800 (PST)
X-Received: by 2002:a17:90b:58f0:b0:3ac:860e:1af9 with SMTP id 98e67ed59e1d1-3b8c312d5e2mr407107a91.41.1796970893042;
        Thu, 10 Dec 2026 22:34:53 -0800 (PST)
Received: from hu-fenglinw-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc421227sm1213606a91.3.2026.12.10.22.34.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:34:52 -0800 (PST)
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
Subject: [PATCH v4 0/4] leds: leds-qcom-lpg: Add several fixes and the PWM
 frequency mode support
Date: Thu, 10 Dec 2026 22:34:46 -0800
Message-Id: <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-0-0c26c69df009@oss.qualcomm.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAIaZG2sC/6XOTW7DIBAF4KtErDsRP45Dsuo9qiywGRoqYwhjO
 60i372QdtFFu4i6QTzp6X1zY4TZI7Hj5sYyLp58HEtonjasP5vxFcHbkpnkshWCKxjQwqWPoX4
 IwjxMPg0Izr8jgRktpGsAF4DmlGKeQBneOL3rW94dWFlNGe/dMvpy+so0d2/YT5WpjbOnKeaP+
 0mLqL1vXewf1hcBHPZGt1I2vNXKPUei7WU2QxkJ2/KwesQifzBSPs7IwkjUeuda7jrs/mDUPxl
 VGHcQAq1tuFHiF2Zd109lgtiM1QEAAA==
X-Change-ID: 20261103-led-qcom-leds-multiple-fixes-and-pwm-fm-support-3a04f85c60b9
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796970890; l=5315;
 i=fenglin.wu@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=G3duO5rJ1nRbUbfcOmhmhcEPx2YweoN2HQG6xqgO29w=;
 b=cjmQUYEsUTiRJY4jWxJNOOH8ZES/LftMzPBCe7rggeD+MgxpZCzkeMqI1fBECGdt+6yMx5zxq
 KqTM+ikS2a1Ay/Bt7+EOnTqAGfVK6lHZPbJszYmRT+7l7wqtnNQnNBk
X-Developer-Key: i=fenglin.wu@oss.qualcomm.com; a=ed25519;
 pk=hJdt3E7o54lql+miD2GaxwF74cDyhgNwMbmFOZ46bRU=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyNSBTYWx0ZWRfX8R0fT74bp0v6
 3LzR27BFkcjDUjjOeeq/Z2a732V8tygh6I7lGFOZ+KqtNtpcvcUxK6ZTa2/khhfd35Re5AcN/TW
 NAf7OzPXD7pLle1bJ6HanL8Af6xLGJU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyNSBTYWx0ZWRfXygKcBushOkcd
 EE0jWo0nlnP0KZI1jjIBoF03KI3+UhqsQf2pZVWtyqelR0agt/Yg7NVUyAr9K8e30UmdxGlhp8e
 uRPbuu6UgNTOCkuRWzBZbYjQH7py7m30f3bGi3boSvzeQuJ9HX3kqNKW12NI5MfiqE8ynq5BC51
 IHwMN+6IEnIx3ukw7kBOaOcubAOAVY5dT92u8rGYPjjjqNJ1QNzxxHwJugBfsPvRvUwtoPIJWsa
 hZyM9SrL41AXRBaOScqdN3odRRir+Rr7Z/ITHEpx9QFNo0SViiX/ooQz0aCDexC45J8/nTh5c4d
 HdTSc6le7db3RB1Gjrumlal3Qknv90sggEENXRPc6IXkbe5OjIhc25XfSY9WJAhTjYgtaPpPY+q
 pgEZZW0lPB0JG37YAP509x8kW0AQuYl9+DIw+UYf1r2YPL+Ypn1GLfe0Y/J2Txa1iPReDLR9Qf1
 xEEetT3Jr22Ihe2j4Hw==
X-Proofpoint-ORIG-GUID: FJXZUnzvbUR4TLzlvUvr00N7oQ0KooI_
X-Proofpoint-GUID: FJXZUnzvbUR4TLzlvUvr00N7oQ0KooI_
X-Authority-Analysis: v=2.4 cv=BvoIUoX5 c=1 sm=1 tr=0 ts=6b1b998e cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=1XWaLZrsAAAA:8 a=bC-a23v3AAAA:8
 a=xA6I2VO-wgQQWOrQSicA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 adultscore=0
 malwarescore=0 suspectscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110025

This series of changes combines and rebased these 2 series as they were
changing the same driver file. It is easier to send them together to handle
the dependency:

https://lore.kernel.org/linux-leds/20260716-lpg-rgb-color-balance-fix-v6-1-b49d51528f61@oss.qualcomm.com/
https://lore.kernel.org/linux-leds/20260827-lpg-pwm-fm-support-v3-1-88ae5208c57b@oss.qualcomm.com/

Also, a new change is added to close the discussion in here:
https://lore.kernel.org/linux-leds/20260827133753.GM770273@google.com/

Following are the Changes in this series after the combination:

- Added changes to scale the pattern when the brightness and
  multi_intensity is updated while the pattern is active.
- Added a new change for explicit LUT ownership tracking to fix single-entry
  LUT leaks during pattern cleanup.
- Skipped LUT allocation for zero-intensity multicolor channels to fix
  comments from Konrad.
- Renamed Frequency Mode identifiers consistently from `fm_*`/`frequency_mode`
  to `freq_mode_*', and clean up the code and fix the naming issues to address
  the review comments from Lee.
- Added logic to compare the timing accuracy between standard pwm mode and
  frequency mode and select the better one.

The change series was tested on Maili QRD device with pmh0101 in these scenarios:
1. Tested the RGB LEDs by randomly adjusting the brightness, hw_pattern, and
   multi_intensity when it is working in HW pattern mode, and the LED pattern
   and color were confirmed to update correctly every time.
2. Exercised the PWM4 channel on pmh0101 by requesting it at different periods
   with a 50% duty cycle, confirming that the frequency mode could be configured
   correctly.
 

Signed-off-by: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
---
Changes in v4:
- Fixed review comments from Lee
  1. Updated the LUT leakage fix by simply checking ``len > 2``when detecting
     palindrome.
  2. Updated to use BIT() instead of raw shifts in lpg_pwm_get_state().
  3. Updated to check ``ret`` with non-zero value instead of negative value.
  4. To avoid forward declarations, relocated ``lpg_pattern_mc_preflight()``,
     ``lpg_pattern_stop()``, and ``lpg_pattern_mc_update()``. Also added
     ``lockdep_assert_held()`` to all 3 functions to ensure ``lpg->lock`` is
     held before they are called.
- Fixed Sashiko offline review comments:
  1. Updated usage of ``lpg_pattern_mc_preflight()`` and check if enough
     LUT space is available before replacing the cached multicolor pattern
     or recomputing the sub-LED brightness.
  2. In frequency mode, if applying a new configuration fails, program the
     previously cached configuration back when the period is not zero.

- Link to v3: https://patch.msgid.link/20261122-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v3-0-f911edd40a31@oss.qualcomm.com

Changes in v3:
- Fixed the review comments from Sashiko
  1. Avoid ping-pong compression for two-step patterns to prevent programming
     an unsafe single-entry LUT range.

- Link to v2: https://patch.msgid.link/20261122-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v2-0-2e885f60fbeb@oss.qualcomm.com

Changes in v2:
- Fixed the review comments from Sashiko
  1. Replace the ``pattern_lo_idx == chan->pattern_hi_idx`` checks with the
     ``has_lut`` flag, which is also used when releasing LUT allocations.
     This correctly distinguishes a valid single-entry LUT from a channel
     without a LUT.

  2. In ``lpg_pattern_mc_update()``, scale multicolor patterns using each
     sub-LED’s calculated ``brightness`` rather than its ``intensity``.
     Document the resulting multicolor pattern-scaling behavior following
     feedback from an OpenAI-assisted review.

  3. Add a LUT allocation preflight in ``lpg_pattern_mc_update()`` to ensure
     the complete replacement pattern fits in the LUT before stopping and
     releasing the existing pattern.

  4. Stop recalculating sub-LED brightness using LED_FULL in ``lpg_pattern_mc_set()``.
     Scale the pattern using the existing calculated sub-LED brightness instead.

  5. Update patch 3/4 commit message to clarify that the lock in lpg_pwm_get_state()
     serializes register reads against register writes performed by the LED
     callbacks.

  6. In ``lpg_apply_freq_mode()``, preserve the PWM_FM_ENABLE bit when
     disabling a channel so that a subsequent get_state() call can still
     report the correct period and duty cycle.

- Link to v1: https://patch.msgid.link/20261117-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v1-0-7a862240683f@oss.qualcomm.com

---
Fenglin Wu (4):
      leds: rgb: leds-qcom-lpg: Fix single-entry LUT leak
      leds: rgb: leds-qcom-lpg: Fix LED color balancing in HW pattern mode
      leds: rgb: leds-qcom-lpg: Add mutex lock in lpg_pwm_get_state()
      leds: rgb: leds-qcom-lpg: Add PWM frequency mode support

 Documentation/leds/leds-qcom-lpg.rst |   9 +
 drivers/leds/rgb/leds-qcom-lpg.c     | 744 +++++++++++++++++++++++++++++++----
 2 files changed, 669 insertions(+), 84 deletions(-)
---
base-commit: b59f5b4ad729d93bdee9fb7fdad39427241c7e92
change-id: 20261103-led-qcom-leds-multiple-fixes-and-pwm-fm-support-3a04f85c60b9

Best regards,
--  
Fenglin Wu <fenglin.wu@oss.qualcomm.com>

