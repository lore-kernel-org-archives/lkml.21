Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635190;
	b=vAB87iu4ebiJUHnt/M8UMK4LJFzYWnI+VDsoHchF+rGAzy2ncAz7Te10ucSm7HZG8R7T
	 zwxuaGKXjJi71/ESu9uIrG8wonrYJ8maKqjIHtvyIALtPVP+/NUgYCsNIE4dgZhNhz4ME
	 +yHEXI0ztnjFCu4BBu49MSESr0mApmYB80k6l8LcGhfuj8p7aO7bKgFia7dWvBeojIUxI
	 HfryGg2AQnXhQ12Q3vlhD8ZxqsViK5zNt/XVea5nz9I1/JtTrEkhqL/O9mkSJ1zU9yh4U
	 c1eUgv/evhyUXhFO0cNHpueRD1AzY5IabEzpgK7k4nNSmKGCNUiE0K7UuLfv5Iic6uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635190;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=O72/QeThFJCqDxBF4o5QWmGwnA9wje6WEOJvUmM2nRo=;
	b=MPSh/vBuW41U7c/ca6wxYHydEA1RaS53yF5hdscDTaU47DaHu2uJDSw4mwckt9oOSm0c
	 K2Wa42D4nFufvpi6D66IxyZDZ+dkR9MRzOvVXO4LUBhgDYG9nFJuUI9BHj6zESXZf/PFT
	 uEh+i7cwsUsI05EdwTsaIfXzNZ0ZOyNYwFIidA2z3vYeTAuCofwQdZSLQvnJdquLCoDJZ
	 pLsih5omyEOPR2704nu34UK7aZlyzjlVAeCOP5BKC26OFXuwIcqrZQmaRnx6SZELZpvTh
	 0BEV+q5Ldzl+dzxA7iL9B5zPH2VHL85rrwz0V1rwjNYoPcCDtFDpUtQbSdWThNcUCPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ULw54aDo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GlHprJ6k;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57E6D606A68A
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:06:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57E6D606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ULw54aDo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GlHprJ6k
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQcPA665633
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:06:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	O72/QeThFJCqDxBF4o5QWmGwnA9wje6WEOJvUmM2nRo=; b=ULw54aDoJCdRWaL8
	E2hNzbMj9mvKUg8iM+lgbng4bo5OpS4eMlbqjVrd/MjCD5jZtwZDxJHJnzViKn22
	lFUk/xE6aXB+Lq3z7X0/aVQsu0wXw0RbTkoR5ApZNaApk2huizhPvxOwVolhW2MZ
	Qa5oGcBuSnoBJaERzuDbwAGwY1XWjs7woygSiWWvTmkbuu4pae71+13r0Hpjf529
	GuvDEqMKE1F6B3pmYjf0hwFpUsM+390CQAx7cpd8WoB1c6ze/OTNQ7reTZAseZ+F
	AtCky2lJyncJy4+TD0CULt1DolboyZq71t+6Gs8fZq7hNz75iS2lhHausGOoVoqi
	hpvWkA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn5anj6p9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:06:29 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94ff1ac3a60so234244985a.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 15:06:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635189; x=1798239989; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O72/QeThFJCqDxBF4o5QWmGwnA9wje6WEOJvUmM2nRo=;
        b=GlHprJ6kW8rBhKDpAI/x2BDA67eMN5wJFiE4ueMUEeYr1gJplr3J4MRjcFGYqaECK9
         VE7Yc7QyVocNHyGGObg2V/g1dxCTSd8j9e4Yvm1wI4+FwxCXoOAC1yhSXZ8s8X1bcHjK
         P1fiG/5vwT9lnag6a+iYtuQ+qRkP8kp0gv3m0v5yglbWiYs16pJ16x6kAvnp1cbK/u5C
         aeQJOFwMCHk8wMD6sU+6xqxNMytF8y56SK/dzIwcajS5YOyqhL9GACXkeJXCxifZK0Km
         UKT838CpwYqXpPeGXeq6iUb18V+cT9kuj2RjGC0UBBAc1UNNHZ3vffzoT+Y8sBc7179g
         SUvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635189; x=1798239989;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O72/QeThFJCqDxBF4o5QWmGwnA9wje6WEOJvUmM2nRo=;
        b=pYPAx0c9qRdtzUd0Lc/a8dS/UBQEytVyWqQAqgYvWI0LJl30wzIp2s52MxIhG8BMca
         chtwhQkOatBLcOxak2UuqPnjhazui/jksem2KE61LGCO3dOwX2ric3f7k3WZsN2HzgWK
         3xfc/dTcmza3KQtmkVOyjSdpz8YTZVnRvpeVYpBStMh71rhDaLRJMZuRnb9z9TdEprSs
         yeddglS5u+USyEI9evhCDI+o2XzNDY6HGoKHEXJ/7THnFXKPrECnt51roZndeKLxlUex
         aZ6QUeBQWJf+DrAbaj4u4/H6MPsQAaLXIbRRRG/CMuRbIVkxyrF5KuKdASbNWv3q/wBK
         olDQ==
X-Forwarded-Encrypted: i=1; AL+hErE6BDLUiRsqxP7OKkJouy5UPjk071VJsl4rMHnTM+2Qrcoj2qD0hxBhrT4adsOz0moevz43nNjBaqTiZZs=@vger.kernel.org
X-Gm-Message-State: AB4q+uG2irFTFXfX8twAPj38D3JKqP8K7pfNSoZZY2EqypsW/t2z20Fp
	fKyVoLjPTOgj1ItE9kBtmYQeq3MQm+ttSeD+Ls+YkK7Gx+2OWGpKNMgOWlyyw2VbNtnnM4Dxqph
	HsV7p4hUg//gEnvnaooi82SyYqYAcXqsAFkTf9gq6YgMCoAOa0y7+nDImLrqMtXXbI0Q=
X-Gm-Gg: AZFdTZf4B3eboRiczpsEjWs82uktZY2kVtOAriuM2G8zRBYvRrH519pojXSCmGEjbvF
	ZkgDfowUpobvZNRaLq/fPSvydFeh4cm4/hLbUfafySM3GJyHUyTnZpr8+JHp9+7PZwFTKSX3K4w
	Y3iysPrvez2gQulZagXcsv2yWEC+PTuCe78pYEmGWRxiszU1SSJ3KHr/7US6PXBobkSyyKjnA6p
	YOAbMf3YEz9tcZvbeySg7Kcn8oDbt2ckG2xrgPxekPpaO6Ufvgag+QA0XNmygJrN6u+22lqNtrW
	i0eSQqdJ2UIuHyU4hm+X7zuuwX6IiE+ZVT8PkoBipGWRMYz9aVB/gr2Zq8AcGb3OGz2VmV8jx30
	3+8HgYRc3kCCfBmgUQe962Krs7X5eAA29gVEDxeU06kvotVerWP6rdFYUIAlwKvVza+VGUnrLjK
	JrcjqCQDdo9H+zLg9MLJ0mxLpJJh/DGelkCZYkT8+QVAHBEuEajc6MELtcX7c1jWFHlpEQR6nt
X-Received: by 2002:a05:620a:4621:b0:94a:7620:2b7d with SMTP id af79cd13be357-9515ca08759mr308921585a.33.1797635188585;
        Fri, 18 Dec 2026 15:06:28 -0800 (PST)
X-Received: by 2002:a05:620a:4621:b0:94a:7620:2b7d with SMTP id af79cd13be357-9515ca08759mr308915085a.33.1797635187969;
        Fri, 18 Dec 2026 15:06:27 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.06.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:06:26 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:04:55 +0200
Subject: [PATCH v16 11/70] soc: qcom: smem: add a helper to read the SoC
 version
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
Message-Id: <20261219-cpr3-gfx-v16-11-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1998;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=jd8Lb37q9OnsShQq78U+mn6GW96V4daOP09QZnIGV7E=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwjasgfsm/3fhy2MbKTi+RGz7Y3gmC+ojVGf
 RGAsLRHn4uJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8IwAKCRCLPIo+Aiko
 1SsJB/0YrC29T05/jwqsYEGh1IM3cxIfP1oL7gUnob3UQnKbHhnftKYcLrdlpI3/YTlLDb4Pj0S
 pBAZgLbimz5KobR3JFMvJiwMzdH4xVEVJLf7qwPilYaoBy9sZ0N+IEDGSxx/sBjUdUTvnfqHPGO
 qMfUfX9+qLiRst+W+2uqxvlGPlISQN86cL8oExxKb44stDqZlpflxeGy+ZkuiF29qbP/cBtNZgE
 iGEZfbLqd7JHE3dpB6GSsjEFcBAOSt+YGmeKfT5cuiqd9vGcRiKcC2GE3xui+98lSp6Ru97Vxzx
 z6OwRDa2cHk5eYKx6qTA00gkTzqz80DA82VdIsvMHw78Gjdz
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=Q4JHcI2a c=1 sm=1 tr=0 ts=6b25bc75 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=yFs_bUkeSZloGyPmVYIA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX9riHf09U6B8U
 QOYkJ42egm/Y1yB83xXO9ecgvKBOzn9T1vHnI7FhEwqfAy7vd/7vQLEyneI0CBYagnN/g6Baof5
 gspuuI/T4qfysHEUttwsvdXQGnnFzFX4CDRZHnRB/ry4q9o+XVQ/PUPoJsd/H8W4gxDVVWJWzTm
 zgLM92sjJppo6OeiC49sjW42AhT57uTuDxmIec7x0rTSHaMOcCKm3QmJ5jME5xRU2p4QlytOELi
 I72pFhUJKV3jTuRiny6cNyvduKHL1/kmtlOMa5N+XkwraQKoD5xgHRGWUphBOJtoVU0pYT1WP1B
 zrme1R7nB7u7CK2lc075QjjObVNGv7I1ToLJX78FbRv6FxUMPwfwuv7ARAv3SphnsnMTu9l6YnB
 wex2rbpuo/+eXR40bAKryVNVDesZ8Efm/ktu9SgqWH3jtoKK75qEOKnh00pqPVo8Kb4OjNuyyiT
 8k7CydKXRXDiuWLPEVg==
X-Proofpoint-ORIG-GUID: D0oHAajgPHDQtuk7Olk1stcQlqkxtGYj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXyx1POUwlzGAK
 qyfk+6/PkgEfAu3Y9RZz2Kl51PWYW0aos0oXI3KTdJ3QXJaYAYKDCgaO+6Pd2lm+ZpMRlTtYXmJ
 y8AWoRuf+0Se0V71aPFvJAhUb8LiysQ=
X-Proofpoint-GUID: D0oHAajgPHDQtuk7Olk1stcQlqkxtGYj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 suspectscore=0
 priorityscore=1501 malwarescore=0 phishscore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092

Drivers can read the SoC ID from SMEM, but not its version, even though
some SoC revisions need different tuning data, as MSM8996 v3.0 and v3.1
do for the GPU rail.

Add qcom_smem_get_soc_version() next to qcom_smem_get_soc_id().

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/soc/qcom/smem.c       | 23 +++++++++++++++++++++++
 include/linux/soc/qcom/smem.h |  1 +
 2 files changed, 24 insertions(+)

diff --git a/drivers/soc/qcom/smem.c b/drivers/soc/qcom/smem.c
index 78b9d8b9229b..a5129cd6ba6d 100644
--- a/drivers/soc/qcom/smem.c
+++ b/drivers/soc/qcom/smem.c
@@ -879,6 +879,29 @@ int qcom_smem_get_soc_id(u32 *id)
 }
 EXPORT_SYMBOL_GPL(qcom_smem_get_soc_id);
 
+/**
+ * qcom_smem_get_soc_version() - return the SoC version
+ * @version: On success, return the SoC version here, with the major number
+ *	     in the upper and the minor number in the lower 16 bits.
+ *
+ * Look up the SoC version from SMEM and return it.
+ *
+ * Return: 0 on success, negative errno on failure.
+ */
+int qcom_smem_get_soc_version(u32 *version)
+{
+	struct socinfo *info;
+
+	info = qcom_smem_get(QCOM_SMEM_HOST_ANY, SMEM_HW_SW_BUILD_ID, NULL);
+	if (IS_ERR(info))
+		return PTR_ERR(info);
+
+	*version = __le32_to_cpu(info->ver);
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(qcom_smem_get_soc_version);
+
 /**
  * qcom_smem_get_feature_code() - return the feature code
  * @code: On success, return the feature code here.
diff --git a/include/linux/soc/qcom/smem.h b/include/linux/soc/qcom/smem.h
index 3249cbd2016b..98908e426e2f 100644
--- a/include/linux/soc/qcom/smem.h
+++ b/include/linux/soc/qcom/smem.h
@@ -13,6 +13,7 @@ int qcom_smem_get_free_space(unsigned host);
 phys_addr_t qcom_smem_virt_to_phys(void *p);
 
 int qcom_smem_get_soc_id(u32 *id);
+int qcom_smem_get_soc_version(u32 *version);
 int qcom_smem_get_feature_code(u32 *code);
 
 int qcom_smem_bust_hwspin_lock_by_host(unsigned int host);

-- 
2.47.3

