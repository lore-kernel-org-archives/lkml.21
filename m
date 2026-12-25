Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798185337;
	b=lREL4XF7UjRlyVcs3io6rixVkQYUDromORIiC/Zp/aHpcnhbLOeLKoq2hS2XAEQDq/A3
	 s8rmjdAvhAki11DmP+cZvV7YLpzr1HAu4/mVCTLYPm3Hj7eWjGuEwo4a44PgxbQ0+XDFQ
	 ImyPa/JcHgyEvjyXLEkz2EqpzOHwrlXlRroDxzu0d81qBAkNkSbEgtDN1gJjwHI3Fy7FH
	 cxNS3sanFEzroS4/DcELmKBzPEdnWcEo1E8GBC513iLqj1feC2leCqs/3ZlxT7/xw9l0N
	 gTg7FnFbqEryhwLEvA6xFRvizFyLDUBYmLvmsJNZRRYLvIJjFTV0hDrSWJHdsy/yLxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798185337;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KllCt5l4mgLY3CRmTWEOxO2jBtH7/gCFoKGdomhKZ88=;
	b=GeAEu8H3RbAjiUaXDpBJMdqYFjq3+P4af4BHb96BALR8vJqlyyPrnGdbf3O9ssu6aPXD
	 i0ztptEWwmzj9tr5dk/xSN21e8JrYzfigRnRYT+iD3KQV7hL2XvjObSuEbQehodzqFIxT
	 y3qr/lDrWvJAMXe7HRnf+IIDpxTN5JpMkXMNF/X41aJrQyUvT9BozbrkLHOGwyNt8MfI2
	 8xcgOkm7jeUaKTkrng9UPmL3YhbmpeeK1VUKscoSac/7rG86TnamiqebBA8tWGQniR8qL
	 kk3AWGwhKAzquS1kDcM64ghIdYPPxtYo4lK6vz4NqQMvyZnbyuFRVTgobvu8bhSrGxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FOmOAeJn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ckj6GSBo;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FBE2606A691
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 07:55:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FBE2606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FOmOAeJn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ckj6GSBo
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP41Jph418278
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 07:55:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KllCt5l4mgLY3CRmTWEOxO2jBtH7/gCFoKGdomhKZ88=; b=FOmOAeJnd3aB+Lsp
	gIErgkwm09xhguLFUwbuvotGSXZZsE8pmzV2wkh10BhPqDelmAdjVReYckxG+dkf
	5NXIuawt86qy2aU4h5OSzlIwRvXA680itlTNh1CkZJ8r5O0fhV4sggXnMG8q9zTE
	xBaxxDYSgsvfgO3pDYDhJE0917fuP9ZuU4UoHlRVhQJ0VL082uxsF804OvWGxVC9
	0NK7NldxoefTvJwNYJnBqGltJGvl9On7oeS5hJl+8mnAwvRwiJgaOBqXepUt+Fv1
	djGWlQn4jaPImffmjaOPNJlQOsR0jNbzVPyJmcnQFkzoJXT9URBJKyAodTOaBnpy
	UAlZ5g==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js1ndjsgw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 07:55:36 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5fdc87860so4214129c88.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 23:55:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798185336; x=1798790136; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KllCt5l4mgLY3CRmTWEOxO2jBtH7/gCFoKGdomhKZ88=;
        b=Ckj6GSBoP3lC0a7qy0zHXGPW3cMIlqosl8Zfmr8ky9my3+TYLoioSWFFOmyFQJwNSj
         zcJdA8tL36HEAbIU1xqE2XKVMjuB+Me3Bi2qNxY2Ypzmenvd2YUcuBGr4xRX8GmocxCm
         OkBGS8T4vnWXI7/pwyZ2amw/oD8KgM+WgGEk+ND/aV9uEJMTo4nkZL+3HWnGRZLS3CKC
         veEfGurvnZnmog1AIltNB9VXi1uXvQhHLgIeW12Mi/6siAkZhAYQfAUz6L3gGYnit9r3
         sgoBzU0oZUfNvnLgUMrEKfp2Whb0bGJKCmVXXQJFyQ2FfxZ3nyhQ1PH88cm8QCZ5ixbf
         OI/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798185336; x=1798790136;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KllCt5l4mgLY3CRmTWEOxO2jBtH7/gCFoKGdomhKZ88=;
        b=ldjWO24azgtDMFyWcTzMJrzK2aWBJt7BytIzLUqs8Q60If5b0mFjbys8mqnL9vlwFF
         yu68FsiEhwxT7/fUbxe226tP5QeQ0fMtqdHu8WjiJSikoLBXLPR1a8yDaISo1WMrJOlu
         HS9PgfiP1ANdq6DpGv364WLUZgCH8yWhzyEt/upjeoOWUVco5ff8GKZpfv7uUZKPIUtL
         /krcKFLKDVM9H30bHyl5q6xp9uFs4IzG2a7qmUopTAnWD5XJhVoHVWtvo6e/oh+/k1uh
         xc0ohBc97ENYoQ6AU7de1M49ByiuOBKQeXSEKpx/EXZx95UgeWc6uX2L+Nk9XOP+YKi3
         2wnA==
X-Forwarded-Encrypted: i=1; AL+hErF3g/wcnSPxMFXhsarkeVXI6r4mVmxe4quCtV9Trq/wpyJqfWqoAiDHiYE2bZo2qziVexhRAt7BVPUuwzE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGO+5nug+hNCY+SGjj5ZuLVnU5imb76157Z/oDAzFReVTsbcnuI
	QQlXJ9vbjElC6AmIrbpLIu+ufNsX5cv+hKqle7nRUZdXU/gy4OU26RWww5MeAZpfdJubVjrVxtW
	0CLE/qaz6nOUkLBESghqyLDqSJazoM95Y0K6btJWgOpy/oNCvndob7ZY0wuBHTzmEIis=
X-Gm-Gg: AZFdTZfn2hP3EFuEvSoaRSn+pwHTd7PvF7ifmMZl70KIjiXM64zPy3IksxWBeEtB7Jk
	LUoMhpwQLqFmawjfn4F9aTEURLCc7sZP/Ca2mxDkHKnIzMFq4pWVxPfL5zEZpfOZeWwc/V8iL7M
	OF36q3jlQxqwlXofCkctrFr4UOp+LRs1OistHsO2ZA2JH9db8bnGIl3+9x2335V/Prw0B+M8UwI
	s3RuyGUDc4eMIjnXOopyVrCYTyWvPZj5ciApFjegtzblKq1klE9aSNgpU7JBkos1A0Vb2MLN35/
	P1nwSvjNtTn48RZKMAWkGfwyHkhNQiZSuK4Jej1vXT0OcnSwbmMA3P1Ey92cJXMEDsBA3I1jVy0
	/J1zAtjV++WiPDp3tQIpl260Bk3Ly+znGb2IKmsFxYL44m1Othj7csg+jvhbRPWVBiVES4W+c3+
	j27qHIVbQRY+WrXQW7/G0Wn10FX72nU6kAEuSO
X-Received: by 2002:a05:701a:cc5d:20b0:191:a5b2:ef4a with SMTP id a92af1059eb24-1c9b7bc8203mr9879173c88.28.1798185336047;
        Thu, 24 Dec 2026 23:55:36 -0800 (PST)
X-Received: by 2002:a05:701a:cc5d:20b0:191:a5b2:ef4a with SMTP id a92af1059eb24-1c9b7bc8203mr9879136c88.28.1798185335524;
        Thu, 24 Dec 2026 23:55:35 -0800 (PST)
Received: from hu-fenglinw-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb45204sm56529640c88.6.2026.12.24.23.55.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 23:55:35 -0800 (PST)
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 23:55:28 -0800
Subject: [PATCH v6 3/4] leds: rgb: leds-qcom-lpg: Stop the channels when
 clearing a pattern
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
Message-Id: <20261224-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v6-3-04ebfb794771@oss.qualcomm.com>
References: <20261224-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v6-0-04ebfb794771@oss.qualcomm.com>
In-Reply-To: <20261224-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v6-0-04ebfb794771@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798185330; l=4205;
 i=fenglin.wu@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=tutkpkWXn97qLvkM27XcTfI6bYgxDdyW9MhfH1sBolM=;
 b=XsnNkjQARqT3LK/FsXLn7Xp7G9DemiSz2JrdCJtbedUdpL7XSQ83UF/eRVhX1sf/tadymwdyg
 /2oBG/kCedeDbmu+MBFUWTzhHCe5CXvIV5Ow2fCXpMjIULpdQsyBt1M
X-Developer-Key: i=fenglin.wu@oss.qualcomm.com; a=ed25519;
 pk=hJdt3E7o54lql+miD2GaxwF74cDyhgNwMbmFOZ46bRU=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAzMSBTYWx0ZWRfX4ET/Vh1rbNYU
 zvJIvDMnM9iMrHUrLvRPnd//U/isV+FO+wSuTztpKgy9ugZ8H4UL3+2/wUlhnZYf/HzHuqsRKbn
 asZjjJRnojCWvERwPgTh47GelgrekBs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAzMSBTYWx0ZWRfX/WVGJ3ez9kaT
 FhN+c8BSjdf1etIOfjkmVHNP9zBTzZlY9mO5t8E1YrwYzC3+3zerQz5Dgb3x8LGbOgZKqmUE0/H
 Oj2rdOMeWoq3HBfTLD07+s/49gcMXCbfoWjY6LA0o3Deds6FU0E6QQ8kunnk/SiKLIikGn4SKlj
 qxFU/3hB5jf9XkVytq9+BBnyFGP2ZCQci9UMdqX14e9QR2au59PxD/whI9qU/IPM6ldTdlzzzWA
 l/9V0xNFPpgX/WEU7aQ1FyCUdv3lhR/YRrKbNhe724/v3QBWqT4WofUWtmBMT7JjW4WorZeZ46g
 yN+xS+iJRgH9VOQNi+6JGGLHKtemKQkn5mLQTkkhqzUYkiHQWvHNuHl5DznYbTcwqaGoL+iPE9B
 00rqTknEkK/r/nKwdW/gjSY1xrX1DVt0MPr+o7f3c74z+Rfvw8r3LqrhZeE6MqCc5ddKsYCjiMv
 W8B988JK9HxQoPYu19w==
X-Proofpoint-GUID: wB-fyE5x59E8SKNSIL17Zib03oIE2sZ_
X-Authority-Analysis: v=2.4 cv=ePqGH3p1 c=1 sm=1 tr=0 ts=6b2e2178 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=JwN4WyBOuAHebKbHXuwA:9 a=QEXdDO2ut3YA:10
 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-ORIG-GUID: wB-fyE5x59E8SKNSIL17Zib03oIE2sZ_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 adultscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250031

lpg_pattern_clear() releases the LUT range of a pattern without stopping
the channels that are playing it. The pattern trigger clears the pattern
before writing a new one, so until the channels are programmed again
they can keep playing a LUT range that has just been released and may be
overwritten by another LED or by the next pattern.

Stop the channels (TRILED enable, PWM output, ramp generator and PBS
trigger) before the LUT range is released. Add lpg_pattern_stop() for
that, which tears down every channel even if one of the register accesses
fails and returns the first error, as the LUT space is released
regardless. A LED that has no pattern is not stopped, so that a LED lit
at a constant brightness isn't blanked by a clear. The brightness is left
untouched.

Fixes: 24e2d05d1b68 ("leds: Add driver for Qualcomm LPG")
Fixes: 6ab1f766a80a ("leds: rgb: leds-qcom-lpg: Add support for PPG through single SDAM")
Fixes: 5e9ff626861a ("leds: rgb: leds-qcom-lpg: Include support for PPG with dedicated LUT SDAM")
Signed-off-by: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
---
 drivers/leds/rgb/leds-qcom-lpg.c | 80 ++++++++++++++++++++++++++++++++++++++--
 1 file changed, 77 insertions(+), 3 deletions(-)

diff --git a/drivers/leds/rgb/leds-qcom-lpg.c b/drivers/leds/rgb/leds-qcom-lpg.c
index 9cfac8c1a120..0c78697c86f0 100644
--- a/drivers/leds/rgb/leds-qcom-lpg.c
+++ b/drivers/leds/rgb/leds-qcom-lpg.c
@@ -1172,28 +1172,102 @@ static int lpg_pattern_mc_set(struct led_classdev *cdev,
 	return 0;
 }
 
+static int lpg_channel_stop(struct lpg_channel *chan)
+{
+	struct lpg *lpg = chan->lpg;
+	int first_err = 0;
+	int ret;
+
+	/* Attempt every step even if an earlier one fails, and return the first error */
+	ret = regmap_update_bits(lpg->map, chan->base + PWM_ENABLE_CONTROL_REG,
+				 LPG_ENABLE_CONTROL_OUTPUT |
+				 LPG_ENABLE_CONTROL_RAMP_GEN, 0);
+	if (ret)
+		first_err = ret;
+
+	ret = lpg_sdam_configure_triggers(chan, 0);
+	if (ret < 0 && !first_err)
+		first_err = ret;
+
+	ret = lpg_clear_pbs_trigger(lpg, chan->lut_mask);
+	if (ret && !first_err)
+		first_err = ret;
+
+	/* The hardware state is unknown on error, force a full reprogram */
+	chan->enabled = false;
+	chan->ramp_enabled = false;
+
+	return first_err;
+}
+
+static int lpg_pattern_stop(struct lpg_led *led)
+{
+	struct lpg *lpg = led->lpg;
+	unsigned int triled_mask = 0;
+	unsigned int i;
+	int first_err;
+	int ret;
+
+	lockdep_assert_held(&lpg->lock);
+
+	/*
+	 * The callers free the LUT space even if stopping fails, so stop every
+	 * channel regardless of errors and report the first one.
+	 */
+	for (i = 0; i < led->num_channels; i++)
+		triled_mask |= led->channels[i]->triled_mask;
+	first_err = triled_set(lpg, triled_mask, 0);
+
+	for (i = 0; i < led->num_channels; i++) {
+		ret = lpg_channel_stop(led->channels[i]);
+		if (ret && !first_err)
+			first_err = ret;
+	}
+
+	return first_err;
+}
+
+static bool lpg_pattern_active(struct lpg_led *led)
+{
+	unsigned int i;
+
+	for (i = 0; i < led->num_channels; i++)
+		if (led->channels[i]->pattern_lo_idx != led->channels[i]->pattern_hi_idx)
+			return true;
+
+	return false;
+}
+
 static int lpg_pattern_clear(struct lpg_led *led)
 {
 	struct lpg_channel *chan;
 	struct lpg *lpg = led->lpg;
+	int ret = 0;
 	int i;
 
 	mutex_lock(&lpg->lock);
 
+	/*
+	 * Stop the channels before their LUT ranges are released, and release
+	 * them even if stopping fails. The brightness is left untouched. A LED
+	 * without a pattern is not stopped, as it may be lit at a constant
+	 * brightness.
+	 */
+	if (lpg_pattern_active(led))
+		ret = lpg_pattern_stop(led);
+
 	chan = led->channels[0];
 	lpg_lut_free(lpg, chan->pattern_lo_idx, chan->pattern_hi_idx);
 
 	for (i = 0; i < led->num_channels; i++) {
 		chan = led->channels[i];
-		lpg_sdam_configure_triggers(chan, 0);
-		lpg_clear_pbs_trigger(chan->lpg, chan->lut_mask);
 		chan->pattern_lo_idx = 0;
 		chan->pattern_hi_idx = 0;
 	}
 
 	mutex_unlock(&lpg->lock);
 
-	return 0;
+	return ret;
 }
 
 static int lpg_pattern_single_clear(struct led_classdev *cdev)

-- 
2.43.0

