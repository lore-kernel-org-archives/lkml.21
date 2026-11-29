Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795982573;
	b=rcdN04CTQciUuRFC5McRmm/zVuMNWWmJo+d5kfmMPG1nYwMQEBSTczj4UdcG5JYwGNU8
	 YueBEQ/xAD4BQ/trQ8L4HgIMXog4bEHB2BxXTGyNBsgU4v+LQhOQoy/XCM08DvUYMRS9j
	 YZqUyojf2T2k5Ei2oxE5+t6UogEjWzROS79NuyWMdA3/+tAImTmAMCvQCvIiywd4skIq3
	 +R8xQIICd5MNxXSYuiAmtIKGRrrFMbZw+pDahT4Vx2p+1ohSO7eQKHA8AJVl2yul8kVE4
	 ZrsuCcqJlyLRC5xXY0m6URv+Ze4V6XoEeHdYBKO3JrGeWx9UqUfPWc7HIJduvpePSGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795982573;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ecfhAzwDgvi7Mldfgtfc90cpm9hNairKqKiH9MMmmDw=;
	b=Z8xfvfUSDpSzpSvF9CsjeLezj5f2ZmtWMqF2XTTxNUnqG7jcO04rj73dCt4709QAlp30
	 dwB3uyWqFmLTc12no+jRfDSgb5nMLxDzEHyBWw0sQxXv50TsPta50ESgloEnPBENpbbq8
	 rP4BTzQG0yQK0mecBUBwgUtFtZ2wkyl3No9EsImSVFSEGfaFHlM6s+nUiUNxzWFF4dn9h
	 NQ+kP1anklrtn2CjPyyNy1m8FRK8GZX2dUMoaJ341Ao8I+fRpfL+9mGcGYdTEPaRyR/sf
	 uNIOskmSAfibOjSxod8ymUE1YQWZ6PrKO1oan1zZdGoAgAR8UlAY0XvOZfL/Bz+/19A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W4xvoe1g;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HCqVBkea;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34875606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 20:02:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34875606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W4xvoe1g;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HCqVBkea
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6ATALNfu1885087
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 20:02:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=ecfhAzwDgvi7Mldfgtfc90cpm9hNairKqKi
	H9MMmmDw=; b=W4xvoe1gigdlwj16m2g1DbXfuvrRBnYpDwv2n4iUtTYkH4yuZGU
	xYDZzZP4B0lkCxqVpkQnKW3VXx623t1Ha9thC4bZbbCJnEBVmhSeEky8mfjHU2S3
	BOffzJKGdkYF8olOGT1EnHPkE5+ui+vsjpkA8tEkHekdFFIfaYX3SMhv3KOELPOY
	6E599/jsEhvuaK/XIBiT7rCh5ORy7sZYsNVTZxfwXvJZIKcUvjG2dtac/g+uB+Qh
	YnghvkOUJDX8d1okyORVXfI9CgA9khGcSlybmkUF5YTNz4VD+fHbjNrt+M1JqE9v
	Pk5XQ+ZfKZmfd07EUoqov+ajwMMdW7Dkntg==
Received: from mail-yx1-f71.google.com (mail-yx1-f71.google.com [74.125.224.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7r4jbgsb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 20:02:51 +0000 (GMT)
Received: by mail-yx1-f71.google.com with SMTP id 956f58d0204a3-6798fd97f3aso15672482d50.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 12:02:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795982570; x=1796587370; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ecfhAzwDgvi7Mldfgtfc90cpm9hNairKqKiH9MMmmDw=;
        b=HCqVBkeaBtAgL4g5qBISRXlEmjYzZkUo2nFnXFo7b0DUuIqhoc7vGdKwlMCVlcpKYg
         /MYI+eK7OYaxcZgYqm95Y7EXhDA5M6iFUjdLd7+7DsB3Cch/vkc+Ui9KwSbrhmY0Mus9
         PVwtRRglFgfS0Kgg+YhKOw6vSOphQnBMMUYo1JnLHkn6HxWaDQb6gQ5DghHoblcwgNV4
         SHHRaK9ZWknbw0pp4kqILk5X0gOybiRgfitejGFRc2mAw0k8D0gY/VEn0vT1J55qpIPR
         GdyR2umu28NIvcIfjJ95iOB7JqeLuibFANLfoCxpDZVEuJnAAoGCg2GYUnl77oHzSZpn
         TR7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795982570; x=1796587370;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ecfhAzwDgvi7Mldfgtfc90cpm9hNairKqKiH9MMmmDw=;
        b=TDQuMS2oURDutmlnWPqW79Erz/lmMJILrcyGT/+GoZNoHW6N8oMU/XsWBRJC884naR
         WLboqwmE9kNwOcBPrpWFw62ynA0aafGBpbP8wtkp70Nqh8UCVHTzAp/2jIYIz7Iw8c8M
         tM5C76gN8HosPJHjIPVWMAJP8Xc1FerAvTQvPtIlP/7Vk/FG5KQzlSw5iTfPaqt9pQNl
         czApXLzUh0oHTIeSQ0y5Yq2E02y7yrG8fUiscS52dh5qnng2Kh66XSdCYk+Lpl+K1xTP
         nVLka/xsJztz/HRP7+gOvhNR9QsJf2qV21EkA2Szm59mCo3SmvvtoFVPLaWKVZUFZo5+
         rHXA==
X-Forwarded-Encrypted: i=1; AL+hErEX6eigJ2Tv30s43jTn5qQf41y854cLc/Cq5V9Z17b3ey+f1mb1lCRNKBQULnXDwZz9h95RQIc3XHprmG8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8RIVA45PFvU6CXx+/E0UauPEO5nX6KCCBbwY5EYnf20q8GPLUh
	neRP4r7gDbD9Z0xpiartdCpw0HrUldojMdLVomGN+WDh4lM9nW2WSF5i3Ugy5jzcuhKqIooMjiz
	serHCm5g6QI6hYxPZKWLoN8Yo7xF38xClNbvtf5Bz3oCrWb9LTZrGX4DKSinTdQFwEVk=
X-Gm-Gg: AZFdTZcqlG2tLZ4JPfKBV64DLtziaPXmvlRrWJXwxy7Fc+dUpMMQk4mlMVD5Q2tzIUU
	J0hVDutcKuxJtdn+VrwsZ/cThPjzfqNTZwnposPMnjCTVl9XsyIb0TrSm4yHqto4b2UQWS9j4mH
	KjLRUzd8Tnbf53ngw0yzy0qHlazKkkJe0a3P5O1HCucewpSiqVusLOyofK6LGFqW/F6KZAPwEyS
	mvXTgD2Gou/xvpzjIFr4Ka8VYjSzNBeL90Q+UQCqZC8CeIHBzXSljfrq8bPI5bIWrxNB3SP6hFB
	VDuvH3ikLyY/TYel5F+22QkgvvLsqcXvTlpH1PsrI+tTN3z1cLtIbRUPr/7BCBA96yy4LH+Bpnk
	yV7S8+BW80c/Y6DZut8Q1sQ2MOtlzlHXXKBGQNJfvj3JZ6YGHjeqtfrn0yxTo731omliwonC/wj
	aHQl37bI969qoNclTPmVaJUKvxv6Er+/5V7dp9FayuOc8FtcsmEUk5tCXfSmU=
X-Received: by 2002:a05:690e:1388:b0:67c:1cf8:84fc with SMTP id 956f58d0204a3-67df44f731dmr12790936d50.125.1795982570234;
        Sun, 29 Nov 2026 12:02:50 -0800 (PST)
X-Received: by 2002:a05:690e:1388:b0:67c:1cf8:84fc with SMTP id 956f58d0204a3-67df44f731dmr12790907d50.125.1795982569689;
        Sun, 29 Nov 2026 12:02:49 -0800 (PST)
Received: from hu-sawahn-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb38c903sm2362443185a.19.2026.11.29.12.02.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 12:02:48 -0800 (PST)
From: Sawan H N <sawan.n@oss.qualcomm.com>
To: will@kernel.org, mark.rutland@arm.com, anshuman.khandual@arm.com,
        robh@kernel.org
Cc: linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org,
        linux-kernel@vger.kernel.org, ganapatrao.kulkarni@oss.qualcomm.com,
        trilok.soni@oss.qualcomm.com, ashok.raj@oss.qualcomm.com,
        jonathan.cameron@oss.qualcomm.com,
        Sawan H N <sawan.n@oss.qualcomm.com>, stable@vger.kernel.org
Subject: [PATCH] perf/arm_brbe: fix shift-out-of-bounds in brbinf_get_cycles()
Date: Mon, 30 Nov 2026 01:32:17 +0530
Message-Id: <20261129200217.3193798-1-sawan.n@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: nAtWNZogCN3X2U6YZQer_JBKa1IS4lBG
X-Proofpoint-GUID: nAtWNZogCN3X2U6YZQer_JBKa1IS4lBG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDA3OSBTYWx0ZWRfX2xg9/LrOtJ09
 bvG/ofPxLyIMWhaqss2osKZPFLZH5kSLHJPBLPJiK/dxoTx12xrLT2xflrW2nUMdpP2Sa7ANfcb
 IdJKEBYG7bzcLUAv62XPi9cIkgdd0o/D7bCp1uN20qMnrGkAVhjEImGYBpoa+p5e8FsUquJsXMZ
 aISfMNSytEQHu6VFMo/NwntH4G0iVUunTcnYA6KyQFI+2n6rFMtedScBgNBn08Jbz/JCJXDpQ3d
 syhR5pxSSlH+wpocqvaI2s58pKdm+hBLuW6rb7H/NWWIqWgvqma17v9qHw78f8VMyA03t8R9R6i
 DqQGpSXazpEIVkU4S8n3lPlfdPoapjKOYwjjxxe0C/Gq/Mul0IjZfYo1Swfgoug5eV9eT4UF/lc
 oUKsh1PkgRa1UQzSmfZsCgx9VGFnVG90f44MITaBdg2V07e9UMPxcpbwakZmNmvofDuH56r5CVW
 7hCaKY0HIUHFap/xKKg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDA3OSBTYWx0ZWRfXwdVAFmTZxMVm
 PPOyYvqLqhLvirkbwUEmRxGJSuG0nqODC7M1+sZmUlpkYT0oEV2Z79mhUkF7nTy9J0TnHJMwOhL
 F64r08y9ouvXr86eul9xGkWt9ROQMOA=
X-Authority-Analysis: v=2.4 cv=Mdr5KJ/f c=1 sm=1 tr=0 ts=6b0c84eb cx=c_pps
 a=ngMg22mHWrP7m7pwYf9JkA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=b4QbMQgcCY26UlbiE5AA:9 a=yHXA93iunegOHmWoMUFd:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 malwarescore=0 clxscore=1011
 priorityscore=1501 lowpriorityscore=0 spamscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611290079

brbinf_get_cycles() computes (mant | 0x100) << (exp - 1) in a u32, but
CC_EXP is a 6-bit field, so the shift can reach 62. Shifting by 32 or
more is undefined: UBSAN reports it during "perf record -j any", and
in practice the shift count wraps, so exp == 33 yields a tiny cycle
count instead of a saturated one.

    UBSAN: shift-out-of-bounds in drivers/perf/arm_brbe.c:200:26
    shift exponent 62 is too large for 32-bit type 'unsigned int'

Since (mant | 0x100) is 9 bits, the result exceeds U16_MAX once
exp >= 9. Return U16_MAX for that case before shifting, which bounds
the shift to 7 on the remaining path. The min() clamp is then
redundant and is dropped. Decoding for exp < 9 is unchanged.

Fixes: 58074a0fce66 ("perf: arm_pmuv3: Add support for the Branch Record Buffer Extension (BRBE)")
Cc: stable@vger.kernel.org # 6.17+
Signed-off-by: Sawan H N <sawan.n@oss.qualcomm.com>
Reviewed-by: Ashok Raj <ashok.raj@oss.qualcomm.com>
---
 drivers/perf/arm_brbe.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/perf/arm_brbe.c b/drivers/perf/arm_brbe.c
index 073d14584741..ee096d8eb2e5 100644
--- a/drivers/perf/arm_brbe.c
+++ b/drivers/perf/arm_brbe.c
@@ -187,9 +187,13 @@ static u16 brbinf_get_cycles(u64 brbinf)
 	if (!exp)
 		return mant;
 
+	/* (mant | 0x100) << (exp - 1) exceeds U16_MAX from exp == 9 */
+	if (exp >= 9)
+		return U16_MAX;
+
 	cycles = (mant | 0x100) << (exp - 1);
 
-	return min(cycles, U16_MAX);
+	return cycles;
 }
 
 static int brbinf_get_type(u64 brbinf)
-- 
2.34.1

