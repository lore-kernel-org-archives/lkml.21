Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326400;
	b=Ua0+fplrz9FHB4KIb+jdP3s8HJ3bfLTR4XdARvvGrJGJbTH48cUcOQiKKcdBpENDJ1k8
	 a2NGu5nwpQmIIAtQ0BZpDJiGdxGVIGMeJ+4CBZEwnm/dUYBaRKsBN6Fg3sf7+rLpUbDhj
	 gwEkO0ImYUcOgsGYekiBH9Rg11zPpfTB53UIUSPJg+kQm2JG1/WFKfG5o8kjGt1MubHHz
	 iyb7IVi5pthWeys9RijNErDnXnRo8MXRUV6OKcPBTUW05f2p0uBZ8aXue8ruE+JgbvnFa
	 rIiBnEJnWY+YpjJXWlTIFfNTQ4jPbggfOjsk9ZiOC1qXbc9BNjhhMeYo+2+4/fVAQUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326400;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=TVRgRZv1SkgYBRmdKiipRFNpeczgCdGVj3KDr2B/0qY=;
	b=ynmdHWzhAILcybXiAqCtbl5Y4MTAQY5sa2Yu2Ugt9vPFVn/5Dpj+UbERoDPYWdWVIdIt
	 1uINBCO12qUgvEASGNa0qvxXv35C2Sq74VkH9WdEO1cGTTPtq736FKTiqLFmVL3mifjTg
	 lkKiTeQo6+kOxqp/FmKfHW248Fg/rq4KGwbJsY5SqXlG+AAfyrOkpGV1SDYm7cjbfIK4j
	 VDATPASLsog7ygrQu0wL+x/y4zIjDsAC3q8H/lP6BCte9mF67XnMyaF2yK2hvEyolWZaP
	 1acE7ToMLRKZsA0WFOd6apJqsXu9+5mECPN7wWUQz+0fdCf5AB5s9OG65uHmgc/jIqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WtOpscv7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Soyt2ckJ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9158E606A334
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:19:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9158E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WtOpscv7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Soyt2ckJ
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7cngh3917521
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:19:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TVRgRZv1SkgYBRmdKiipRFNpeczgCdGVj3KDr2B/0qY=; b=WtOpscv7WSPpTxzR
	1cfopEJUIh+WRYVrvX9KbRtv9MRS0UYha4ugJ/SaIsahBmYD0bL9y+l8qJ3ULtZx
	gPzN80XIYGiJfupuwyu3LuoHvXc9fM/95gCbIjlns+SDcQtF7+KeyoN0gqWkhNh3
	bliQN1wii0zYXRkPuBPea+ByLw98zz4YpZekDAOcJfMFI9RncYrimts6MkxXR0mL
	tTVeNMT94MrpKXkPY3qZDAApEEY1YnLE2CzEweTCpzkl3tb3/D3LwnGWMj7YPQYj
	7QrC2GzGxfaNucuyOnrU18ByV/OD/CRZGPRbYDrfIq8hpZcF5LBwAzHjDwLvMrzY
	u5m6GQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgreqr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:19:58 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-56022179fdcso8712361cf.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 01:19:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797326398; x=1797931198; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TVRgRZv1SkgYBRmdKiipRFNpeczgCdGVj3KDr2B/0qY=;
        b=Soyt2ckJW3BN5OfmFkG4urWcDQ5TOhCfUwPJWwxlw3SEbrRYHZWXinV6K1uWLynEwz
         qc0s9f8lFFNUU5Z0ZCY3MVinQYxz4Shf0twIMMAU3SmCjfDXNAjjRdWAJSs+4BMKdCdd
         Bcs31/m4OB2nz+NtK4SRGUrsojBzj/wM65Jwr/VSrml1VRXwMAIJSPURWXA7XBgjinCZ
         AiGFmKCoCMB5DTsrE9U+Z00kA/uvePIDCxGQx53kkL8N7GNRBjCVwdL3Z6yPqjz0d6vQ
         sIIUfOt+0/7cI6VzSr42LygA49rC3fJYgvYK8OdRt7bPzm1Wq9XA+8VuOJkvFpDtvCh+
         +ouQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326398; x=1797931198;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TVRgRZv1SkgYBRmdKiipRFNpeczgCdGVj3KDr2B/0qY=;
        b=g92sgXVOn8uugKvPqr5244p/F8fL7rEVnJjZ7aGMIkCszehGHtyJaP7v7CkxoaQsn9
         e+jpcPfd6QCBdBubuT5IThXOhb/2oUOsfxpFIghx+C8IBV0XyRE/Xj3ca99fcyvXDll9
         418x0ChKdwJKuZxXXqouEVdCUWrOsGBaaTnKPwDydgn6zNtNiRdgd0p7jAZKlxGvtqhu
         MHuSIaZJw5D69IbRmCXcR65ALgt8iQyqEDWmuxmnknnIlX8nviT29sUTuBqDYAYWfGrX
         BUpPukptFt9qur1lZ9cQyGpdzA0btTJ064U1wVBhPL+LAohLkbHAbz4C0GVhiyLyytEo
         ViCQ==
X-Forwarded-Encrypted: i=1; AL+hErF4TnRV+VBDySNOjy5tXMJRWMkhKLPxriddf901i4eJ4UKRfOBIM4Xg+gLJtdhQVs8ZnVGopKUmm5Sroxc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/N3+hSs8Bom38GFHQhjj2rpvw+6lpFI/NM1nui9ELTeuCKTSRI
	+CN8wPSepgoF5S2JXdKRdCY8nI2e6O9eP/1c9cToHQBBkQYE+UpN4nefCimrR7bVfPQ7JLeU9bL
	nDh2s7qVektiEho811BZrgri300aoTH39KEA+PN3sgNdSnySZBXbGBZqBipq8V49ojiU=
X-Gm-Gg: AZFdTZc1ULQy1voWX/FUhj1ivqTAl/QwaDuIA8TTDP4M2LbV45depY1T0nnsOgC8x0r
	cWu+mc6LrtsY1Kae28V5kLYQ5YFXCUj0e/ZoYSXz/9GkQqpr9gQZWxnSFWrnwNppjNhXfogkDfQ
	n5+QDqGXpOZKOad0oLC5uKHYKPXOBJSSCSx76lZVRrebMAf+dFq2M/aIH6ZOKYcA7OcbkzszE/f
	fpv/XtsEFQZT2CG6X4Okwdhwziyu4AMr9/cDPGs9r0Pu7YHwFrnDeEeQtpANNrNfh8Q1N999776
	sGSV+jHFMSEwGyHPeHpWvT/RMCX16WbmSjOHFUmfdmR4qHeDD8r8XeFPYKfYRCFRVznTocM0q7N
	qLdm/s1drB9j0jUdVqFmwWS2C+0Q4tfkcub64hDPXGpr4Jt0zSzm1oNRuaFEwCxd1hqVjALQuo1
	gI87T1/wxjDOG+aK8x1Z6L+y+TzYsVRUM2pdHjcazpoCGDLRX+npaf3P17CotJYQK5Hys2vYW0
X-Received: by 2002:a05:622a:38e:b0:55e:c53e:6b5f with SMTP id d75a77b69052e-5602fdffb1cmr32986191cf.27.1797326397772;
        Tue, 15 Dec 2026 01:19:57 -0800 (PST)
X-Received: by 2002:a05:622a:38e:b0:55e:c53e:6b5f with SMTP id d75a77b69052e-5602fdffb1cmr32985901cf.27.1797326397271;
        Tue, 15 Dec 2026 01:19:57 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54046b0d9sm308978e87.83.2026.12.15.01.19.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 01:19:56 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:19:49 +0200
Subject: [PATCH v2 1/2] serial: qcom-geni: Select the sleep state before
 requesting the wakeup IRQ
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
Message-Id: <20261215-rb2-bt-fix-v2-1-4917e6ff4a5d@oss.qualcomm.com>
References: <20261215-rb2-bt-fix-v2-0-4917e6ff4a5d@oss.qualcomm.com>
In-Reply-To: <20261215-rb2-bt-fix-v2-0-4917e6ff4a5d@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2091;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=vb5ZDIMVwz28GSw5MU/Bopuc+h9h8RpLgiK57/kl0eY=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIQY5CFQYyPhG0ZLL76G1Hs72Bjyn+gmSYTxC7
 26jGgogYQWJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayEGOQAKCRCLPIo+Aiko
 1fYfB/4wanVJQfGjnmAfAsyYf1p2AWf7MRAx4eOBVYTIiVeM49biuogmOQMxrM4vKmutpskn1iC
 b/TYXo6ujmzB0bUOM4f0VCh6xlvvWzesjGk3opBY4rcxNLNh+k7miiaoJaVgzLuNUk5fN/iMAgN
 xCz6lpo7Evncpi3o9yCPmJV2kSUzv4gSz8F+sqOpyyZq1oJyUNO+vUuJ1ZwzZT3bhSQ8vXghEbn
 H5kyP/LLKmsmXGGB5oEAMMRAcoLQ72QCARaE1+hH1K6CjQ0N98oPiPjqovYdwJOfQSLQrtl3jCa
 ZSXw75p451hhtYEvLyjsNAjdlyHqbHmmDtiReJDfShhDJCAF
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: AdDTIUkBedDDHnYPjAgxACym-C71QNgp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNiBTYWx0ZWRfX4kqfCUud9IeC
 bzpNTf7mqtnEoOSowJ+sEAlxnoVKmPNJS/n5GEaRZwH+B3Xr0RsIsg4PY2rP/0wIdWkwpmF5uBU
 iS3YnotvHO8Hfx/AtRsV84x6E7ZbZeA=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b21063e cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=jbOtsAFOC8SzzrdQwKIA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNiBTYWx0ZWRfX8sf3+1QV4pOX
 N6TMxzawHi4gVAKAjlxmOBZsAahZonfeGi46ANeuNyVga97Iwd2UOo0tmraixwDkLyuy1r7vajr
 BEPs2Ox5Vh5Gsv0vidG6ZdQcCqg0bGCQSm9oZ7raPYT0ZtdrQ3V1jhqU7lSJFq9qCq2DkMh8yDH
 OQxPYDV8Y98WVljpXhA1XPT3gU+5Y48fsfpai5KXJrbqdTSqnfo7uArpnDlc5sCvCSmj6kVoA1G
 fNMYLw34uas4U9xOSVWzvujQZ2HfqUGa7wzYARpx5SyR0Hf0m9pMFz+vGPC+9Rs7f2QMzovMtbz
 ZFWW/wbrREYN8ll5YaehyqgrHDdX+juY1Bo0UVv5DsRFgg874XhPz5xtfnm6b1vIZm7RYYI1kDQ
 9TsglkaOa6fv9E6a7RTRHmod9O2tNnDjdipTTlqfdRER+kHVt5Z/C/e0mMQTNph/iClBaVWO3Wh
 B2O/jMOmVRR/xjIA2Eg==
X-Proofpoint-ORIG-GUID: AdDTIUkBedDDHnYPjAgxACym-C71QNgp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150036

Bluetooth fails to initialize during boot on the Qualcomm RB2 platform:

  Bluetooth: hci0: command 0xfc00 tx timeout
  Bluetooth: hci0: Reading QCA version information failed (-110)

Qualcomm RB1 and RB3 Gen2 are affected too, but recover on the first retry.

Requesting the wakeup IRQ muxes the RX pin to GPIO, but pinctrl still
considers the default state to be selected. Selecting it again on runtime
resume is a no-op, so the UART doesn't receive anything until the port
goes through a runtime suspend.

Commit fb47423dc7bf ("serial: qcom_geni: Fix BT failure regression on RB2
platform") depended on uart_add_one_port() suspending the port before
registering the serdev device. This is no longer the case, as probe now
holds a runtime PM reference across that call.

Select the sleep state, which has RX muxed to GPIO, before requesting the
IRQ. The following runtime resume then switches the pins to the default
state.

Fixes: aee1f94dab13 ("serial: qcom-geni: remove .pm callback, use runtime PM in startup/shutdown")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/tty/serial/qcom_geni_serial.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/tty/serial/qcom_geni_serial.c b/drivers/tty/serial/qcom_geni_serial.c
index 123d1395c7ce..35cf65c240de 100644
--- a/drivers/tty/serial/qcom_geni_serial.c
+++ b/drivers/tty/serial/qcom_geni_serial.c
@@ -20,6 +20,7 @@
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/panic_notifier.h>
+#include <linux/pinctrl/consumer.h>
 #include <linux/pm_opp.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
@@ -1995,6 +1996,11 @@ static int qcom_geni_serial_probe(struct platform_device *pdev)
 		goto error;
 
 	if (port->wakeup_irq > 0) {
+		/* The wakeup IRQ requires RX to be muxed to GPIO */
+		ret = pinctrl_pm_select_sleep_state(&pdev->dev);
+		if (ret)
+			goto error;
+
 		device_init_wakeup(&pdev->dev, true);
 		ret = dev_pm_set_dedicated_wake_irq(&pdev->dev,
 						port->wakeup_irq);

-- 
2.47.3

