Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798185337;
	b=QaNFD0oBIjkj3w64ZddS/+QF5W8jfXKbDOb9BgPZ87O6NzsYcdZNBc66ZJIIXwf9UkJP
	 dQ22W9hpxg1G2wG8QstpVMuX0GcmvsKM2y9dsAOFoTc5dX1j2XUyo3jo1mZeTdxgK5kfV
	 XtyfEL+TsWhFFfDIEtRXUWyDpOPur8RzJCPM/nNdS1hjEM4P9owwUTtCPQxSflTGRYnRd
	 NvQrCv9XQ1A2lvs93I0d0YVruM/j5SeyvzWhNZtDhj9/hTUhWRTxBQO+1FHJF3uxlatE8
	 jLDKdYrbfuJIHphH35eQFhDx8JDN/NKKGrkautHn39FCp7TVOPfqaztkH3dJBuFg/Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798185337;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9f6V1AgXkoW167/UdSV6dmbqPvhSTz6YKqpllkbNHvg=;
	b=Pz9ngWy+k1E8Mlb6l+7mMwTnwQJRQBxdL9FMfs5Q9zhTm0IXqRLj3aENqAQZi0eu2PEd
	 SG+rZbHtPjKngKzFowowSjpMfxU/ciKAJHP7Sq19LX4egTa/XRLB76+YOn95FSDD4f1qA
	 dhi1FyMig/aqBMXpLRChvgZY57INbht90OPZcLVm/iqycqRRtp8gxxUx9Ck3MDo2voAXm
	 Wwh4QfzCZH2EMhPbCO5FNPhq5joVH14pLfUZM8w6M23nNVFpz2sGAZJUnEXQB9STVD5m7
	 215xkq1eswOtYEY+C+Y0SVHmpZRWudy0/Mjmu26gcLpDfWT0ErrNXB2fraxPZZsn8kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k4+0vZRP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JThbH6BD;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBA03606A33A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 07:55:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBA03606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k4+0vZRP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JThbH6BD
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP41DQS2453026
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 07:55:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9f6V1AgXkoW167/UdSV6dmbqPvhSTz6YKqpllkbNHvg=; b=k4+0vZRPVbagrPWd
	aRQac9y/kJGKbinLZyYf66q7a9r7InqkGcs3HeKmvRs4GqtExQQRhvTI33O491vS
	aMRgxOxeuzRyh8XJS3/gYNPkJeHzgbL0cP+5v80c2n0reviGcGBAWtHg3zkjwYDh
	hmomFOODzw3neoNfb1as6trr1x2OBo2xAeho9sCcavLjK0FxuZL0SsV7mu9ncnTW
	1N2LWwgz56Q6PXjlYSKJK9SEePFwzR3+Q5yjkbSRN9Djql2fgUEL327vaJKbtxyd
	jkaL6eq4dKddSSIJpTLiK5KTSllmxxaIp9oXxYq3wNRtFIbjMaxJJ1fG+wg71L09
	yPKJIQ==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js9g019g4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 07:55:35 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-139b62317d0so9223018c88.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 23:55:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798185335; x=1798790135; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9f6V1AgXkoW167/UdSV6dmbqPvhSTz6YKqpllkbNHvg=;
        b=JThbH6BDWOnp+nb5a3uRHOpb67I7FNK9P7XnvFs0Ru6v5cDQzGyNxM2GSFqEk/pC4W
         8z21ihFeVnRTWdRv+g0kQr8xsBgV1Q+99W234tiLvciyfNF0K43zt6ucw7GhItctg588
         BzgTY7RgE7xZoAbTDa/VxIZvk7NcVSj1TnACJQAgT0Ag+oY2Ar154Aoq0NwJQYDTu7Yg
         Wd0R+tSXDw9z4vh5RZIwSA3NRzBl4br/GZoJLnT0ERe6+CI7lO+cSuwXFK/8OVfVs9fR
         CBNqMNRgLtalebE/yYh1gJCqV0BUW7fVgGTVHsbrU61xn099k3IVHKPkiVd2BBHnyxh9
         QvgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798185335; x=1798790135;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9f6V1AgXkoW167/UdSV6dmbqPvhSTz6YKqpllkbNHvg=;
        b=NlT0+YArScm62xnP2Ld8ueo+rw1Yfe3HzRiPetIwkag309GjLi3h2duo0SVqwrkDBQ
         zwu6CHrQyflW5vd+Y/HRbjTkRwiUyV4hgsjr0bIvOGd9wtt8EVYemWsLKd1jku9p/tZs
         SwG74GP2870ISMgw2bvZkwzQs9Q3XE6d82b00QFwNGpLNcxkmLTl2ENeHx3CB6k9Tj/6
         uKT7LvzTi3xPHUjuYOz0NkNO0Rt4iiLZUes3NnPgbQhGdKMeNMwXIlcvRytdkL3BJy2l
         LSylt2QYaXrfGi7tPHjf8mWcDzOd9jRUP+vyS5AvEVc2yXy6IRxapulvHJ6IUiI3SvM/
         IP0g==
X-Forwarded-Encrypted: i=1; AL+hErGLuiAIHj7fEhcP3F0kNwg04xSTbyNWsA1HwVmfZhso/pLR7tBZb/3JTzsUog+DLAOQfNafzIgTZYHsD3E=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWhz2y94t2Qfz42Izlj7icQ7jJEKBheROAqp7xWwTa2Pa+VG51
	mFpMR+Ing7O6XXTgl2epgxdBgq+P8R9yutVfrq5cFGL+Wmhj/wVmthVD3v7gqjDWvQ5aDm4TQWV
	ukEiRG1LePAC7pG1Rtb87u7cDDXjuHkv8yXWz+wBELT1BHEzCW3t3voPuvZzVGIm5Cz4=
X-Gm-Gg: AZFdTZcF/x1jgymFSPgg3NhcuqbsL9D+ZknpVMumCLxRHZ3IHajdd2l8F5B+QZl4dZO
	QKA3H+AIYDTz9OEwaXBgxdiwrLVrLYJTybeeWt2nJHEWgts0nMxFe4p9oqXruvgarcIkaIPhLc4
	Xx1Qa45jG6NFKWgqD05aW4oR9bpUZxxsm5p7YvFWqD4GNQ88EgWwqJRMmo3B4zJUuNIFO5SZ9Cn
	CDOHREGpdug4vcjz57gYyd04AkH/dDlXeXhs31M163yqdizJ3aHszXsRQAqTA3V7PNRcdjbYxDn
	4TcgB6UC36DIX1yRA8UQ4vmxnvU2YBUGqE1XXzKICh3YH0R4a8O2bHIqXT6CZ4LrcEUVNIViG/D
	M0tKFoLgORFEuG2j9fDfmbcQKEeUOXGcBJooflN0tDkX3BUOytmUfODQqYVvuM3q438HjhPM7FR
	BONhi+bGfU3Y4YOx/uiN/PNRSyfROAMfS/ZXDa
X-Received: by 2002:a05:701b:465f:20b0:1ba:97e5:8d82 with SMTP id a92af1059eb24-1c9b96c8de0mr11061463c88.32.1798185334838;
        Thu, 24 Dec 2026 23:55:34 -0800 (PST)
X-Received: by 2002:a05:701b:465f:20b0:1ba:97e5:8d82 with SMTP id a92af1059eb24-1c9b96c8de0mr11061448c88.32.1798185334363;
        Thu, 24 Dec 2026 23:55:34 -0800 (PST)
Received: from hu-fenglinw-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb45204sm56529640c88.6.2026.12.24.23.55.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 23:55:34 -0800 (PST)
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 23:55:27 -0800
Subject: [PATCH v6 2/4] leds: rgb: leds-qcom-lpg: Add mutex lock in
 lpg_pwm_get_state()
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
Message-Id: <20261224-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v6-2-04ebfb794771@oss.qualcomm.com>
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
        linux-doc@vger.kernel.org, Fenglin Wu <fenglin.wu@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-17187
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798185330; l=873;
 i=fenglin.wu@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=O+nMddb/NhOCBBbKQFUZVuMXNSY6SJLOeOy4bnhXYZk=;
 b=qoOS5peL2KJqdMQZ9ZFQBJfwxfLKEk3iLr6Y0iHkAVeLB5s/xmAlPVz7Ou58NVTtlNAoQcKb9
 56vfGN+KOkdBOvpsJ/jbf0NsjCXQyXlgY4OmvLzCgQwU242jaS56pRz
X-Developer-Key: i=fenglin.wu@oss.qualcomm.com; a=ed25519;
 pk=hJdt3E7o54lql+miD2GaxwF74cDyhgNwMbmFOZ46bRU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAzMSBTYWx0ZWRfX7GPyMRhlqxZ8
 2+TlDhN1wyCIRd6VnNTJ390gW+NxuPQBtjKFkeBQsLbhM9nylyMsVCqOUMlxQASQOqeJ6amUqVG
 osiJ+QtbBlz35mzNF87zxFlFoIxcMYf0p6EjXlcHc5tCb6Jr83DTetGziyx+epOckAq+V2oCpQh
 HhwA9rywhDV0E2fwJc1yUqCscPU1E6m2Ybzr7KnY7Y4t8i/tgUsMPY9/I0FC9zHyg3ZKQ2HkZJP
 WN26uFYwPZTwRumKeFRxVg/0puzgN7K9EnCa48IFZcoUi11/RFYEHCj5a3XuiPQomNADPqOmnIq
 Z2q2ek/IVkykNlXWTmq59CHK4l0QBAqnxDNhwESMHBZkYrmBPqa6b8UKlqAyymguQw0wQqVJ1GB
 3rUrYzquRxo7JiRpOc2OHVV2ybEgrHgNGdmPQWFnLhgxNTQpByhPQfp0Yxo1nt8zYVmnwDcgYxT
 zrkyAAP5a2ekCE1G40A==
X-Proofpoint-GUID: zSJmoIiaG9is7UxWhPMtloE2OmqLAaxy
X-Proofpoint-ORIG-GUID: zSJmoIiaG9is7UxWhPMtloE2OmqLAaxy
X-Authority-Analysis: v=2.4 cv=E7ZYNqdl c=1 sm=1 tr=0 ts=6b2e2177 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=_SGh9dyU8YcHfL2lJxYA:9 a=QEXdDO2ut3YA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAzMSBTYWx0ZWRfX1wKmU/oi1kgG
 5PYJw98o3mWjbzj9Cpvzy6+/EJEchP02HGVl65RfO4vIskMXtSShl6iCJTHWaeH7L2ONhLgs/eG
 qmIfC+mBgs8GFb9Uu2Du32ncJHCvWD4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 bulkscore=0 adultscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250031

Guard mutex lock at the top of lpg_pwm_get_state(), to make the
register read atomic against the register write in LED callbacks.

Fixes: 24e2d05d1b68 ("leds: Add driver for Qualcomm LPG")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
---
 drivers/leds/rgb/leds-qcom-lpg.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/leds/rgb/leds-qcom-lpg.c b/drivers/leds/rgb/leds-qcom-lpg.c
index 653391c6f893..9cfac8c1a120 100644
--- a/drivers/leds/rgb/leds-qcom-lpg.c
+++ b/drivers/leds/rgb/leds-qcom-lpg.c
@@ -1273,6 +1273,8 @@ static int lpg_pwm_get_state(struct pwm_chip *chip, struct pwm_device *pwm,
 	u16 pwm_value;
 	int ret;
 
+	guard(mutex)(&lpg->lock);
+
 	ret = regmap_read(lpg->map, chan->base + LPG_SIZE_CLK_REG, &val);
 	if (ret)
 		return ret;

-- 
2.43.0

