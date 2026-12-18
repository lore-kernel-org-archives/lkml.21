Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635248;
	b=XenPVnXBsvOmJ0PmHgkTLjSd3S1sSxs/kpiSVkdXbxvlP/gNiqSgPh3fM2S0aEetHmCH
	 tTX5tuvWTnx8X/rWyY+UI+67GzvyT6wxxSQisLwAJT9HUPf6pLO3uKP4bo4lhUFadc29a
	 Bj2PPUSyIXuxeNUN0Y0W2IgZS3ajuSVpEN2N3c9LLkLFmGeLC6+ggFZtvlyXbszj5UHpr
	 9nhrbbOVbJuVx4zzeEuiLYebTMYpBS56wdjR+OwliUbM/EvBMKYoHOlwqAVdaBbZto1+N
	 XDS8xi6KcjTYIt2BJe83BLDocDDn1WqAyFRU1qkqOy7vjP0TsahIXkcpjPuQzcO7mLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635248;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=kJmbrGgV8bH8YxlGZGWyi0iJ28F3kUeRdZ5Cn8jQt7Y=;
	b=cxYo/bAt58vmaIcHv8mp3XQx8wTBBJ9qgOZ1Sb+LCIIYYbIHLCU5JvPanUzCHQo4XGPt
	 zJ3I0aQYA35fm1ukxxzKlywRaSbhoPV83PZGiuJPWTi4A2CKx3yLRZt67JwBwNeUWiEoO
	 wv2MraD++qlxWFRxECx+Puw2jwuF5oBlOuzq8SUtMLTD3UB0274amGzRUv29EgV0oo4x+
	 u0jzlWtnlrZ0a0H+VnrcKqSm3EKKRYVsBkhW2I88yTjHGUxc6L4PKSS7j1KackRwUqqqf
	 WDN3o3SrGAZZJObafSDU3WO+uk30qQfUYc1aEuawxGmnMszAn2Ufj1EhBF6nchdWxKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jiOIcsKg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T8sdLOwz;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A14C060A261E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:07:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A14C060A261E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jiOIcsKg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T8sdLOwz
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQTgE3678690
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:07:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kJmbrGgV8bH8YxlGZGWyi0iJ28F3kUeRdZ5Cn8jQt7Y=; b=jiOIcsKgkGnJhBDQ
	lBJgu6825uWmB0BGLjEoJiKfugB9j1xZotxG4ijhCEFX4BqvfMpiFo6ePzh49OLc
	MN6kmwg7IIUcjRTKTBMQUM/UkUOyOrH2J6YqLYhS5/wkR3n+DDgOLYLVD3iBsJ4L
	RqbWgOSeHHjJSJmHoYcRJe9cjV9vDgiGrtWD/fW6C/9pSauqx8d9ArClN47IDgf0
	rLdBDtPb3bqxY/Pmqj5xfW0Q9OCFPXhbRqIJwjlAeE52A5FG7sAqvfdeq1BbtKgd
	is9GFDtNHx8lNfw4xEMwPwB9VLuA8whwGQVqNdgNLrvWf8o/g0s7kEHpF6Jc8c5t
	TVbbHw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn8hf187y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:07:25 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9496ff065bcso382870585a.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 15:07:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635245; x=1798240045; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kJmbrGgV8bH8YxlGZGWyi0iJ28F3kUeRdZ5Cn8jQt7Y=;
        b=T8sdLOwzjexPjNhYR6QCcvfek/hs9QfAzPrIZsTzyUvDsadWHBLjnCKJ/QnswyZi4s
         uh03ezx1VNvQv9a5jBK2R1wkU3ipPfjJf3z4414bsNM/IEluS5qJjJSsckOxVvtulL5z
         HAiJpbyWVJhznpbCRdRLkX4TtdEmzYvFJyaQPzdf7pWAY688CNT1avaKkWITVpscwdLJ
         BFBHxO4DlzKCtJmoCSFl83ZdqHFjWheHwO4KmDbnIXkUYfY3nK8shGw4vHgqtfJl3Z6u
         936t21T0re9m9CUzwc8M7ONbF8muJfRyg4QQF4dOJkwMQ17B3P7WnMk+x8TiWDvaebPv
         ZfHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635245; x=1798240045;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kJmbrGgV8bH8YxlGZGWyi0iJ28F3kUeRdZ5Cn8jQt7Y=;
        b=gRFbNCgh6iGBvNMaTVDLlL167D7EPA6JhmtWfSdZxmfnf/q5AjJeITstx0gRjiIYfZ
         fv3Vr0mn3gFYzdTpSeveWT3Cnm2KnfcxPeJNDigw41kBA0QBRVzHvCCVHifjVKnrNn0J
         K+FDyve18EQXE65Ax4ycAaK1dZzBjG0LSzWJqOk79HToyB1nrHB0ColXZTMCVlf1HeMZ
         Z9u/bUbB0D6k2UiEdq0mPgvOvkDYQpIfrt79BZb0hPCo1d3e30JC49MyEWYs5iS0RPyf
         pPqgchlGEBpaF1reJC8Ly+NgU8tknGMEr4T+JQd+XwODITvg18sON6uRLJ+VKLUV/buQ
         W+5A==
X-Forwarded-Encrypted: i=1; AL+hErGAMu0QSvRw0WcK4SfYWvvQ12zRQ38CTOd89r98Z3EB7BdQjPGk9skICd/d8HmLIT2G8k1nVXdXOKpnbO8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFY+3OK033SrWbwv9OQwf9CGUqb9+29UKt1kIii3sTPhc44e66N
	9Yj/GYpF6YsyyN2BAeBf30FZ3PFfxReW8o3XMkunOirs1BmecDMOsBio7x+0GudbVMtccz5NXOm
	cEYs4oA87neGg7t99a9munI0g7xxcC28iNj0iY2Z+FAxuJJeUa5ugn+K9WZXNcOReraQ=
X-Gm-Gg: AZFdTZcOg+BQ3PEs7uZzHTFi+GyMhAFghoSnkqMJYwoR7YHASs6uDAXOCIhJTWXK772
	g3e98N5pRtXHVIiE0PKipLzMmo73U1FwWjN+d/gAHPOD17t/DJXj32GXsL8EB6CD/Xcrp3YyNn/
	xm5BkrfPSXuy3xW/Ev2fVAgze0aynLwS3ZIUsYW/YQOmGwFuXOPNEfPXOJB4OsOCJxRTuKB4V0b
	mk2cKR9+en+f2OKzMPBH8N2CIiiUlKtgMZxdoNqlz1O3iEAJv0wJFwSeDUrQ3thRv614SRVMfVN
	jYGvWxMmf4lypE96MMfgoCr8aR9uatNvUfq6iUs7i7urqQlNSovpMNc4hLmSWBH/oUu0PXhN9CN
	lMQiSFi95HvFeIDRxYKjdSMmTf1bYIWL/VLeAR7xC0415kmDGcKDwHu00mlkW8DmO0wAU3b8NGz
	1iYBRy/mc02wMZb7HkqZ19KSYTNgtpsS0FCUGVx4A8/gXdF3Sm4cLn6arnL7HhlaMelpmjeldQ
X-Received: by 2002:a05:620a:4550:b0:94a:cf7e:3d0 with SMTP id af79cd13be357-951dc72b485mr11330685a.26.1797635244652;
        Fri, 18 Dec 2026 15:07:24 -0800 (PST)
X-Received: by 2002:a05:620a:4550:b0:94a:cf7e:3d0 with SMTP id af79cd13be357-951dc72b485mr11323885a.26.1797635244055;
        Fri, 18 Dec 2026 15:07:24 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.07.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:07:22 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:14 +0200
Subject: [PATCH v16 30/70] pmdomain: qcom: cpr-common: add the corner
 threshold restriction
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
Message-Id: <20261219-cpr3-gfx-v16-30-1c47a84870e3@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Jon Hunter <jonathanh@nvidia.com>,
        Romain Gantois <romain.gantois@bootlin.com>,
        Robert Marko <robimarko@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Lee Jones <lee@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2180;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=pSq13Snovegijqn3/GbVqTnoHKkcMbRgSTb27uJFNZk=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwuD2eiU0ipmVLrXsxRmsc51/pjD2Cx3VV+V
 oiW+smWJ3KJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8LgAKCRCLPIo+Aiko
 1ZahB/9BMeyysOVQxxvMYE5bS+5+JRZIPB9uRwDFWbjWp/4S1IEjnFjknK1rKlRdYON5EWJeuSE
 mpzqdrIfy2Hz2V1birvj7MllKw71oT2vkmSuo67yPlzZpnd+KmLo5qXpxEY9/COIXYPCGVNCTyi
 pS4kSWykrj8TgpM+eGnIMmFe0V8PE/dvSh3oFIJ5RvvpDNH0hrVjUqER9cl0pB6j0M/J+f83cA5
 rxp1o9Q168eUSX7uFB0/blJHwvzE2BfG62zihroMqOBVH+x7zy0olx5/+w3Eydb4Q36gVjFC/FX
 Z/8qDQHuQmT0aKLy41pNwLWWVDbgm0WBB1gC82J0dhbj+nNY
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=J7Q/fwnS c=1 sm=1 tr=0 ts=6b25bcad cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=i4JxwNjBNGTLWFtv6fsA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX9RMapRasPjG4
 DYYuPLsNmPOk1TS8RH2ku2ZSFd+Xn6vXcK5EuYW4ButbK6QvFvligxVVqNW/BzkXRRe/If9C4nt
 Pk6JWvH2Z8GzdiOvz+YNzDkxxzeLxME=
X-Proofpoint-ORIG-GUID: R7ucyLX5ydslPIJZnqZa05NJSFLPhMnj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXxRWUjedfXaZK
 4ckLVO5IZy3kjVmGIG3vug9g2sAs+y3sr0DCdauwYmI8BdRk/BWhg5dZA89gLJP53J7yHFg6W8K
 iwUhKuP81fVYTTIP7vxIIkbNwIjGCoM6stBCFRo9ISE2bnznR3vNZ2S3DWKsRRRA0qqi1i201J8
 BN52orPzOGSNa+ozu/EASLpd0/f9aYHswSJBFchukoijNGMhxvEwaYZZeOGzURb73ACS4sMmOW+
 vEv/w1pMMS8p6gZmI170NkApR9Rues2vbFDkyc5PccR3dFr67yDtdAZK7Kp7uvfdugMtjwPKqqr
 36tVvS98l+FpiH49G1akw68F4OwcjUk3x11ZVh+Z5GY29nlWI5MS+yQvGMePc8s3Igfky4A3wuA
 9DqTVntmg5MvxaXC1rpkS6YCdrHXlKYoJZDcGkRsTJCa4C0UcoeKIshfO3PqgdkBLrQGNGcD00O
 RB2KaF20v5/0AnNTnxA==
X-Proofpoint-GUID: R7ucyLX5ydslPIJZnqZa05NJSFLPhMnj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 adultscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 lowpriorityscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092

The vendor drivers keep each corner's voltage range on one side of the
APM and mem-acc thresholds: a corner running at or above a threshold
gets its floor raised to it, less the hysteresis, and one below it gets
its ceiling a step under it. The CPRh and the GFX CPR3 drivers that
follow both need this.

Add the helper to cpr-common.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/cpr-common.c | 17 +++++++++++++++++
 drivers/pmdomain/qcom/cpr-common.h |  2 ++
 2 files changed, 19 insertions(+)

diff --git a/drivers/pmdomain/qcom/cpr-common.c b/drivers/pmdomain/qcom/cpr-common.c
index 7a44cd6ee00a..d028dadabef7 100644
--- a/drivers/pmdomain/qcom/cpr-common.c
+++ b/drivers/pmdomain/qcom/cpr-common.c
@@ -396,6 +396,23 @@ int cpr_check_vreg_constraints(struct device *dev, struct regulator *vreg,
 }
 EXPORT_SYMBOL_GPL(cpr_check_vreg_constraints);
 
+void cpr_restrict_corner(struct corner *corner, int threshold, int hysteresis,
+			 int step)
+{
+	if (threshold > corner->min_uV && threshold <= corner->max_uV) {
+		if (corner->uV >= threshold) {
+			corner->min_uV = max(corner->min_uV,
+					     threshold - hysteresis);
+			if (corner->min_uV > corner->uV)
+				corner->uV = corner->min_uV;
+		} else {
+			corner->max_uV = threshold;
+			corner->max_uV -= step;
+		}
+	}
+}
+EXPORT_SYMBOL_GPL(cpr_restrict_corner);
+
 static void cpr3_write(struct cpr3_loop *loop, u32 offset, u32 value)
 {
 	writel(value, loop->base + offset);
diff --git a/drivers/pmdomain/qcom/cpr-common.h b/drivers/pmdomain/qcom/cpr-common.h
index 1e410803bcad..f01bf0dd8358 100644
--- a/drivers/pmdomain/qcom/cpr-common.h
+++ b/drivers/pmdomain/qcom/cpr-common.h
@@ -115,6 +115,8 @@ int cpr_interpolate(const struct corner *corner, int step_volt,
 		    const struct fuse_corner_data *fdata);
 int cpr_check_vreg_constraints(struct device *dev, struct regulator *vreg,
 			       struct fuse_corner *f);
+void cpr_restrict_corner(struct corner *corner, int threshold, int hysteresis,
+			 int step);
 
 /*
  * Voltage of a fuse holding a sign-magnitude number of steps from the

-- 
2.47.3

