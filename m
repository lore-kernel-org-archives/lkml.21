Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798874303;
	b=iS4u3bgxeRUwNqjUAQgl6416+7+3rLfKQHKv+URgf/GwAb9YKAkKVEdm/RXEv7Bbsyg3
	 rLMMOzn+slVZpEjvk42PsPb9FUW7FccpQa2dpEr/OFL9T7CWCAcOg2Tp4evVepdp4NOzd
	 BVWcYBqmVRiImUs5NweUdJJ51bCXJ8RxINjUtOQqFHTe+F8y89ouQBXHsNaad0eVBhTsw
	 Th5HwGYEfRCJ8AaUZ0JReINVXHWx6EQtfIN7TIsxqd7a5/sU1d7p7YjBbCK4Ijyp9B9DT
	 dP8b2oXg6Tk7TCE05d1YueeW71aPFutW3Bwm7pI+FdhR3BfIV+ol+el0ee369f+oioQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798874303;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=OlKUE9ylFAD8NCtlw73fnFqtcH/esRsqk0VoFtGwfZs=;
	b=cTShkjqsLgjRnJX1Mb6RCmOvJiaFTLhfcv0Ec2MVQQxt3uRnpjq8/BHgquZmCStEOR1M
	 QDAskyS5OmXCtnW541KX/vxmBB4f4/+EkeKikY3srWmUqn9cnfiLeA8aVdO6yaFUKhHwr
	 NSxAetD66ReW470nPG9y5gkLBvW7ZakgDZBFydVwfOTN6n/V56RYsl2G7Opfx/sM9ySfO
	 wAM92DA9RD3axZBfCK7ey6R4IAjzIS3d0rEJB7p6lwx885m9GcW3/VCI8z+vJiK5z1TwU
	 m/wDnDqmwIKu7IVlVIdUzCNigo+r9jJLfka6n6+xuicXuMe/Lm8cv+V41eKUj9VGMXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iqPNCAL0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IAkkFnrs;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE087606A685
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 07:18:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE087606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iqPNCAL0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IAkkFnrs
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 7026kIWs2108998
	for <linux-kernel@vger.kernel.org>; Sat, 2 Jan 2027 07:18:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OlKUE9ylFAD8NCtlw73fnFqtcH/esRsqk0VoFtGwfZs=; b=iqPNCAL0EOXPVH3Z
	h+S0m77SAnMBT0PYHj0K29MycLz5RtW1K5FynOmRDPJVAguYYbAOwgnwyPhDvA1D
	Gp47Kn930V2krNv8YGSAkd4gFVvF/W6gtsiZ//UW5uUKC4vtwjr41kmN+LHucvhs
	v5SdoHURbl2dQ66i+6vHE/iiBGzUDySB8V1p4+QB3IImwVyAze8VquabCy5fIStq
	QU4Jt8f3gO/gcrMqvPvpoELaYBhWStShtjc4U+YHuA6hXMH26d1zYMGfF3vufxMn
	8M5ILsDXhM6dVKifQ/QsFY8d1vAc6XpP/ToUf/xoQj6PsLKInUKttEP2UcLjHMKU
	9Je+dg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jxr870cqj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 02 Jan 2027 07:18:21 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bb813188f1so7833159a91.3
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 23:18:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798874301; x=1799479101; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OlKUE9ylFAD8NCtlw73fnFqtcH/esRsqk0VoFtGwfZs=;
        b=IAkkFnrsMvksWITr5Kt9LId8FER35lnLFE5/J1xzdoKq3Bnyss9ZRNiSUdBE9F9VNJ
         TTCEDXPbJXd3GWsaRz62ER8hPLJHpZJE5vjg0Wr+8Bs8hMyUQj2CUg395aeU74cb5vyU
         40cMMtpGJXU3xFf2Fx8t07P5iQXwXXvl9BfxeMoU17HGPvatLSXmvxwP4mB5hk/T1rys
         OJS/IdwXNOIVBDHpj5Wtfshdy4aLKde9mF2pOyiyDsYpnK2f2mBQ6JRtuI8YKop9BwMp
         zypy8FOS5PqP5JoJWkWzk7b/D6jk/Sun2K/8cO7MggdOapmYjLYINcg+G0dByym+ddM5
         d7ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798874301; x=1799479101;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OlKUE9ylFAD8NCtlw73fnFqtcH/esRsqk0VoFtGwfZs=;
        b=LbAEJUPZPm6gQk54cvt6ukkD1/jeC/3YW0OtozImZ9zsPNdPD0BdNKgPDTZDCYuI9F
         IM6KAW1rhQ8DTYi7pgxoZLDyexIHT5OBZwVqYOy0Q6uq6V/jmRn1jX56PwpA+U6+ek0v
         ePSinH7pr8p+CJKl9fy+YZJS4B39G5vTW70IE2snxNp1IyWw+ZQIW0t0gozjzhFLtsJv
         Yg6VufMxzEgpTGISRry72z/no8+4mnpS9gfi0sEhEzRAVS5zLY96JCa/jTmfETXww9xq
         03/tjlTQv+Hga9egz69d7vEoemeAZRZooZSDvVfHmjibaquifeTVVwnSYddvOkz4JJFD
         6+Sw==
X-Forwarded-Encrypted: i=1; AL+hErFPl6mGdIKOAAGmuBHGOxViq0YpxRqYJ7X4yTpzK9OcQ9Jw8f+BJhp7nIN6SusErwjHsMvGLsrrkPv/a18=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDFkzfe3M3Je+GCTpsPKBuOa7aNqu0QGjoReHgpMvNumXPSJwW
	ojHfQLAxHBEc0hFdA2otjISWEEABp40c1aSYcQkGT+ClIerIpYX4PIGNVAVuvjvWJ9dvdAvAg6e
	Xy/+sSH7TfOl1ENqgu73+Cax6wixTgLMZ2SWCwQ9mcOmjv7VtCZ1uRIv6PfuTlxmw4Q==
X-Gm-Gg: AZFdTZem3Uv6/tLzNQQ0Q/6ZXxv5czi/iZDM4bopodCfUePBJsCyt2zcVUPWsm1CHeJ
	txhT0MQZITLLUVm16VQjJQDzSSCLimlcwAYhQe83JYWNPnKE3RvMJtf2Hj95D4Il85eNdTn65zf
	5h5DtFHcN1VppLHYl6NlIpv+187Ru2GeFx2S91sPxS5HUPxofOt2J9E2vXWoYGugZTlFNuQZv0H
	cHSUSFkWJ7LVhUmVZOma7enw1jjlhhB5jzc//1SN7OxTkuxWmP/fQIUeEIO2Ot6PVLzLKGlWxBz
	A76jesPP6aNs1ykv/bwlbBgcZDL/7eLCnJYzChOZPyuw2XB5bifGvaVG9kcveO52Eybp2OOUYjC
	TTNEnd25GD1DcBsUBJRJgXhR0Jb9M3JcpD2u1gkt7ajGNBVWLWNc0RsRhZmvWLpcwfrZMah0I2w
	Ka153J6jca3DiVORzwiw==
X-Received: by 2002:a17:90b:5584:b0:3b5:29e:11b3 with SMTP id 98e67ed59e1d1-3bbbb7b6fe1mr28680953a91.61.1798874300748;
        Fri, 01 Jan 2027 23:18:20 -0800 (PST)
X-Received: by 2002:a17:90b:5584:b0:3b5:29e:11b3 with SMTP id 98e67ed59e1d1-3bbbb7b6fe1mr28680919a91.61.1798874300154;
        Fri, 01 Jan 2027 23:18:20 -0800 (PST)
Received: from hu-ffaruque-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628fc32sm29602822b3a.49.2027.01.01.23.18.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 23:18:19 -0800 (PST)
From: Faruque Ansari <faruque.ansari@oss.qualcomm.com>
Date: Sat, 02 Jan 2027 12:47:41 +0530
Subject: [PATCH v18 1/6] power: Extend power_on_reason.h for upcoming PSCRR
 framework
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
Message-Id: <20270102-pscrr-framework-v18-1-51cecce4faf5@oss.qualcomm.com>
References: <20270102-pscrr-framework-v18-0-51cecce4faf5@oss.qualcomm.com>
In-Reply-To: <20270102-pscrr-framework-v18-0-51cecce4faf5@oss.qualcomm.com>
To: Sebastian Reichel <sre@kernel.org>, Benson Leung <bleung@chromium.org>,
        Tzung-Bi Shih <tzungbi@kernel.org>,
        Guenter Roeck <groeck@chromium.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Matti Vaittinen <mazziesaccount@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>,
        Neal Gompa <neal@gompa.dev>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Andrew Morton <akpm@linux-foundation.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, chrome-platform@lists.linux.dev,
        avaneesh.dwivedi@oss.qualcomm.com,
        Umang Chheda <umang.chheda@oss.qualcomm.com>,
        Ulf Hansson <ulfh@kernel.org>,
        Sebastian Reichel <sebastian.reichel@collabora.com>,
        asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        Faruque Ansari <faruque.ansari@oss.qualcomm.com>,
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-ORIG-GUID: yHZBDKpOtWEqWH-tx7Dz9FY0AQvYadsT
X-Authority-Analysis: v=2.4 cv=MsLHeGae c=1 sm=1 tr=0 ts=6b38a4bd cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=YY_-XKmoFe4A:10 a=s4-Qcg_JpJYA:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=QX4gbG5DAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=7kjejDXy1mYeYQkWB3oA:9
 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22 a=AbAUZ8qAyYyZVLSsDulk:22
 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-GUID: yHZBDKpOtWEqWH-tx7Dz9FY0AQvYadsT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAyMDAyOCBTYWx0ZWRfXz+DJa7mt92f8
 yw+p1iVrSZkTyYwrn7CMUNqIVAypwdkXfgiXI5ldz3xr7kKRgZ+WFlRVufjHug3QrmHzTDJjTAS
 rsgbVRaDNgdwQ80ENq27TKK9gRnz4Y907uQgfeb8xi2AiZ1jji8lQZzkrKhwn7taRLYqApY008+
 MLTzXZZe2ZTnKFJwbaq+sfsH0WU4D5+Bj691MAoBaYbLqbOxIP4MEIIMviErcO+vU8YGDaBIXmz
 zmHUg+WfSMJd+ZB1oRiWs7Cq3J4nwVImyZt24KHP2rdpfN7t1cwpagAdykFJNEnI6UpPt0XVlIB
 /Q4baTRlPeAvVWcagqTaP3qxlN1YMK+wBaIWZeupDiw7y7wlmsBNwfNa1WJdN7Uq8xHIgWOW40n
 XfaiO5Ni09hSAZ5Qz9ICs3o94MIs5UuzMWbJQ3macGbwTxO3YGKPh9+YUIDeNLWCh7+YNnpxaVi
 uSCOAXpcvWQdfEFA4Nw==
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAyMDAyOCBTYWx0ZWRfX7CpRm+Cpe+D/
 xcBiiW8+TU5mht5BFwV5+SKk3Ci9RhhiQ9JedLTgeYdpFsSb8SXQ81yxgYwR8XqmwLbFBKd5DJl
 B5Jshl1f0w5n1uP2JaUsCaMOdlOjiRI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-02_01,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0 impostorscore=0
 phishscore=0 clxscore=1015 priorityscore=1501 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2701020028

Prepare for the introduction of the Power State Change Reason Recorder
(PSCRR) framework by expanding the power_on_reason.h header. This
extension includes new power-on reasons:
- POWER_ON_REASON_OVER_CURRENT for over-current conditions.
- POWER_ON_REASON_REGULATOR_FAILURE for regulator failures.
- POWER_ON_REASON_OVER_TEMPERATURE for over temperature situations.
- POWER_ON_REASON_EC_PANIC for EC panics.
- POWER_ON_REASON_EXTERNAL for an external reset source.

Co-developed-by: Oleksij Rempel <o.rempel@pengutronix.de>
Signed-off-by: Oleksij Rempel <o.rempel@pengutronix.de>
Reviewed-by: Sebastian Reichel <sebastian.reichel@collabora.com>
Reviewed-by: Matti Vaittinen <mazziesaccount@gmail.com>
Reviewed-by: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
Signed-off-by: Faruque Ansari <faruque.ansari@oss.qualcomm.com>

changes v12:
- add POWER_ON_REASON_EXTERNAL
changes v10:
- add Reviewed-by: Sebastian Reichel ...
changes v6:
- add POWER_ON_REASON_EC_PANIC
- s/POWER_ON_REASON_OVERTEMPERATURE/POWER_ON_REASON_OVER_TEMPERATURE
---
 include/linux/power/power_on_reason.h | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/include/linux/power/power_on_reason.h b/include/linux/power/power_on_reason.h
index 95a1ec0c403c..13e61ace14f5 100644
--- a/include/linux/power/power_on_reason.h
+++ b/include/linux/power/power_on_reason.h
@@ -15,5 +15,10 @@
 #define POWER_ON_REASON_XTAL_FAIL "crystal oscillator failure"
 #define POWER_ON_REASON_BROWN_OUT "brown-out reset"
 #define POWER_ON_REASON_UNKNOWN "unknown reason"
+#define POWER_ON_REASON_OVER_CURRENT "over current"
+#define POWER_ON_REASON_REGULATOR_FAILURE "regulator failure"
+#define POWER_ON_REASON_OVER_TEMPERATURE "over temperature"
+#define POWER_ON_REASON_EC_PANIC "EC panic"
+#define POWER_ON_REASON_EXTERNAL "external reset"
 
 #endif /* POWER_ON_REASON_H */

-- 
2.34.1

