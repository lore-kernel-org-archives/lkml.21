Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635221;
	b=i9lZfoAP9fESaCq0YNIDY613YqLSw6tk28QSVWG8Tf3potobldJj2/OEpQcexFY8p3/5
	 icp9CP6uvJL6BI+cTnMpD9aY4A9ia7EtFur/Q6r6gyBe/KnirGDkmTE3Ho4NsfE+3xsGF
	 GHOoz7np0a/O/kXxiYYeD/a1WiAK8we3TdP/HKFFk/EXo5NU46vZ3rzrCRLVymnmwpSYD
	 EbMjfzNr/+4oeHzEZiCV9d7V767q+ROtDoqIZ6fTETFZSXB4I/v1Mk9EzJ/QHiZkRyoNM
	 u9qi2fMwTAh9yWBg0PkJv3PL117fp0uTEHI4yffQmtR38mlkr4il7phBxGpU74Dottg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635221;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Eg4x5hlh+IpOHnf2lqXyneF/PB18vRFtkQLgnNwpqo8=;
	b=pcetSlWh/lNiZk+TZXTYbD8GUoDeQH32B/d+Ml7/eDbRY3ZsYA//TnN0O5Vr5QTZkXRe
	 loQX+VlZEoPQtFcNd+2KXITfS6PoIpgDsuW+wHhjJH7ekeF+JvmCCBTBBwmi8IrkwtpcX
	 wLKLh4TdpNCqBNhLuwAnl6iIvdGN/sQeIPRxY/QOfCPtEx7GOTMN1+I9IL/Yf+E8N/2ye
	 zK1xJRxu2mmRS8YGB1PJRuo4me28A3o5OpfVaAdZye5VvDqheCHpQVy2XRxMEbTGTL6lm
	 uGf90d53c6Mi7pYyTKOb9b28kya5FfPiWMmVpt+lyowLeWngNjMlyYSNbMg4mJZNZ+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WF0lvqvL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jfwPt0cl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA8AB606A690
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:07:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA8AB606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WF0lvqvL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jfwPt0cl
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQTtV3678557
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:06:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Eg4x5hlh+IpOHnf2lqXyneF/PB18vRFtkQLgnNwpqo8=; b=WF0lvqvLqz3Igmz7
	W8jfEFCIel8kmey/uNMjJKJbyi6kFDW/OSsNLSNChBdvzemSHTdphfxjOFdBKpRF
	GTxoUmVsoPHNFd+YHRq0ytb4sfBpWOL3vL5rxYiW6puvrq7VbGEjQuwYBy6hOtrD
	cTobeWqo1dQYx+xv/v46swWtOGPSZNd6aMd2ve44OaS2BYPHPTwWa191AssSZgl2
	yDJJ7iZpL9gZ7OlSQ7zTukyZYisfxPWhRAal0koV+cGXUgzGb23k1VT5P17iUndQ
	E5R0czZiiAx5UN9YCUrVLmuaikOIStE12V15tIxe0Nhcd98Z/prgmEXwg6GL17+j
	ADY5lg==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn8hf184m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:06:59 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-921dd972129so49272306d6.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 15:06:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635219; x=1798240019; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Eg4x5hlh+IpOHnf2lqXyneF/PB18vRFtkQLgnNwpqo8=;
        b=jfwPt0clBDSPQQeRbj+XOO6PCr5P/0fSu+H2B4aMYJrrbvHdz1LJupypIXAxrsUiu4
         DbF2SMoQnp7QfIe5B5dGVSKujc4m9heU7lJqjvS/sSVzSn6xojkfJGvV9H5Royk18lDt
         Y9kpRshmStiPmGOPdD6+OaGFBDq6QzWgZvqazeaCUIK1opKsJVMVZiKgCjQUNx5d+G9I
         6xDC419hUVu0BqYB3Y6Z2pPPVpdNJp60covR9nWXyTUmmHwtuWwVu5r2VVMCSaqljVmz
         MBT8A8xIGJeucIGtyTKqsGWez/nDIYdW5Li4sH7h5z6QC+5B6kDmpWv4OcCXDy92mg3c
         Sy0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635219; x=1798240019;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Eg4x5hlh+IpOHnf2lqXyneF/PB18vRFtkQLgnNwpqo8=;
        b=NeKNIDhzG7u5rR+8SzBO9LC+hVAL4IxAjpkOSK3jbeE3zBZ0hil9Yjxf8kGWQp4XD8
         qOfBWxz142L5eNUsMjzDinv0A2HatszGtCYy5VOO8oDfK7MdSTprAeD6IJz+bd84+PY0
         EsxrWvfGvrZJWyhMjJoaciO2PGbJQMY/dYUuLxvnbO7ZGZ5k6eFPFEKJtF4UrkULRH2Y
         D0rm2Uu/P7UzHfDk4MQnpft+NAKjf6pV68mvVCqd10BzRImTYxknLxLOsD7X3IKXlQC1
         pKAW22g4Cie72NqiH8qfkmu/xSiol/VUh8OwBL0u8uEwuVV7N781S6FLKuWhelEUIYS7
         RqgQ==
X-Forwarded-Encrypted: i=1; AL+hErH+VLsNCiIyXV3UlWarn9XPtpzbuGydQrJ+p5zNdoiPRcBOGXHQ892Ln03hYUmpxWRTLqlF2CK9aEwhdDc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqyhZku9kRBh/zcOkN34UtZKmwL3gHlV3iNwzlKMv6smi+cD0q
	hwlcieWIOf/6L8aTmw+Psyl0BGA0WhTcxe4zR8XauGckZgrYAfTgBa9GcYQJDjPdDR5pW2EiF9w
	1Mru+WkYOaLydGlcCHG9Yl1evoYfk8A6vHvZfyFcX5/2az5UsjUjyRxjiyJw8UrkCTWg=
X-Gm-Gg: AZFdTZerdoU3POyHgOv1wT+70bcsQRj/TUuJscFYdqmypQ5a8ock7qg/BSXiUYzpv8y
	LQtCOSl+gMaduupkxGznZ5NmvmWZUY+2qMn3CiY09EbpQ/CHTQ24SDb+oLcV+LM0KKiCj3KYQGT
	JBkmUC+6mp+4IQnf8ZDCmAFwp7FHzOdmeiFUUTGL9aXJS7IO1fWd+qnCptXgVEzIDwmHYQ4ew7k
	3y6eX/Bl84shXBDUzhBxOtwQPfkKk7ueb8eMaCTL34XtOO4Jje47C+uk10U4f3/HrW0QzX9MC0t
	ve5QXICQSgTsVqEVov//4Ul9InpC4FMdy/ogruc2OJbTmOpQn6W42FOcqfHkgusc/riZSbINRMz
	TDW2igEeQYt/8dMw8LkMtkBkzZHbI3+ickVPQUiyljs/5Y17/5G5Nj63PcZb8W/m9mlhSCMW463
	aiCM9FAKppJaMXHG+MgFcYL4YwJ9qM/1C7VNXRWIDazwpLe3lF4ArZlzkPQftXUnENrMxHAq+e
X-Received: by 2002:a05:622a:13c7:b0:55d:bd82:16b3 with SMTP id d75a77b69052e-5606a653e73mr835261cf.77.1797635218642;
        Fri, 18 Dec 2026 15:06:58 -0800 (PST)
X-Received: by 2002:a05:622a:13c7:b0:55d:bd82:16b3 with SMTP id d75a77b69052e-5606a653e73mr834271cf.77.1797635217971;
        Fri, 18 Dec 2026 15:06:57 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.06.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:06:56 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:05 +0200
Subject: [PATCH v16 21/70] pmdomain: qcom: cpr: Use u64 for frequency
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
Message-Id: <20261219-cpr3-gfx-v16-21-1c47a84870e3@oss.qualcomm.com>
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
        Krzysztof Kozlowski <krzk@kernel.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Konrad Dybcio <konradybcio@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5665;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=lI7Ezjd/xqcY4BWl0rYBZw4XjemxwsNy8UyHjHXd+Tg=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwpj4W2jw0hrrpgXdK/YxDNCbKGmzwJQEYTQ
 7xvzpLihbeJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8KQAKCRCLPIo+Aiko
 1RxEB/9i3m6HHxDn0HRFAO1JPAA/7QVsmbe0TZG0h5cbgrDdOsepOOV2jbHTm1cXzhxAdTqdoCR
 tHoyhQxaZvB0B1PACbzCICMbF96VbbcEjh0mlM6sq6xv0ROPbbxw7EqS4gIdLZ7p/LuqQRmaP5k
 nJxHjwO9UvoMVcWFTA6CRNg+HHQ4Vmf/SK/L+scFverzuekIp6Ka9Psg7HYHUnHTaeV2ObAOr9Z
 8/dfIPkhIDPIc9xqQa3rbWXJonty5aR/WRwUuupNDtsSRBkpM/1VwMgd9N5O4HFNIMBVGJuHVfr
 aoke0r16+Zany2oFVTN24bSV02CERhsKBxQ72qVMOv3sx8mf
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=J7Q/fwnS c=1 sm=1 tr=0 ts=6b25bc93 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=KKAkSRfTAAAA:8
 a=QX4gbG5DAAAA:8 a=EUspDBNiAAAA:8 a=51LZQSSYf826dxUHzOYA:9 a=QEXdDO2ut3YA:10
 a=OIgjcC2v60KrkQgK7BGD:22 a=cvBusfyB2V15izCimMoJ:22 a=AbAUZ8qAyYyZVLSsDulk:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX6Vqbpn0YLG2I
 yd4g2VjjhWmoMJLv3RGeQcRIgHvQC8IPTyhNh575T3KX/RVQxUEIiHXnYrROK1MIK0dl6jBG01r
 dFm2tPxiuYeExPYi742dvnsOwc3tkEc=
X-Proofpoint-ORIG-GUID: jikRzi5G2j4TRtOLSg-QViSBPycRT7eY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX/gE4wilsn/+8
 83OfzWAisCxJ//cp98atAVk67fd2+w0nY5lC/JJ2EtOp56XBMjV4l0XWkgH5ITjPeeAFqypWA3R
 WQP4xxwe4tSFYYaAtF+GuKc73quRKf1jXeeTAs2EhY/jamo55A4p57qukHukR7TLwrHHpeCkRco
 XVv2FiMeHzcjahqivOt1TjtcYqE+BNOrE0qZggzzKS6oTySvtjmL5AB65MOSX/JNjBAZQq7mJNQ
 Covu1cKvvnv5VBPT3NGoIZVEXdDdgxtzNUQF4ucr6sIeB36nj077oCh0DzPlIKLTStrXogviDbA
 kXi68WzgBqcX4N2Y/A/GODelvDr31arVGYYPq2mGcn8nJByXzy6QYxB3BolA/4prByXIzRCDG8Z
 rjoAe+8PrgHiANtds0w4ukHZIlCN5IcmTznR9t+dwjiamopS3SU0aRVVmfcNGJL/EDsKfvPZo3t
 +Wb/4evevOFrw80z/Fw==
X-Proofpoint-GUID: jikRzi5G2j4TRtOLSg-QViSBPycRT7eY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 adultscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 lowpriorityscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092

From: Konrad Dybcio <konrad.dybcio@linaro.org>

32 bits is not enough for over-4GHz frequencies. Move all variables
that operate on Hz to u64 to avoid overflows.

Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Signed-off-by: Konrad Dybcio <konrad.dybcio@linaro.org>
[db: use div64_u64() in cpr_calculate_scaling()]
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/cpr-common.c | 18 +++++++++---------
 drivers/pmdomain/qcom/cpr-common.h |  9 ++++-----
 drivers/pmdomain/qcom/cpr.c        |  8 ++++----
 3 files changed, 17 insertions(+), 18 deletions(-)

diff --git a/drivers/pmdomain/qcom/cpr-common.c b/drivers/pmdomain/qcom/cpr-common.c
index f388263bfb55..50c27d5e14d0 100644
--- a/drivers/pmdomain/qcom/cpr-common.c
+++ b/drivers/pmdomain/qcom/cpr-common.c
@@ -218,8 +218,8 @@ unsigned int cpr_get_fuse_corner(struct dev_pm_opp *opp)
 }
 EXPORT_SYMBOL_GPL(cpr_get_fuse_corner);
 
-unsigned long cpr_get_opp_hz_for_req(struct dev_pm_opp *ref,
-				     struct device *cpu_dev)
+u64 cpr_get_opp_hz_for_req(struct dev_pm_opp *ref,
+			   struct device *cpu_dev)
 {
 	struct device_node *ref_np __free(device_node) = NULL;
 	struct device_node *desc_np __free(device_node) =
@@ -240,7 +240,7 @@ unsigned long cpr_get_opp_hz_for_req(struct dev_pm_opp *ref,
 			u64 rate = 0;
 
 			of_property_read_u64(child_np, "opp-hz", &rate);
-			return (unsigned long) rate;
+			return rate;
 		}
 	}
 
@@ -254,7 +254,7 @@ int cpr_calculate_scaling(struct device *dev,
 			  const struct corner *corner)
 {
 	u32 quot_diff = 0;
-	unsigned long freq_diff;
+	u64 freq_diff;
 	int scaling;
 	const struct fuse_corner *fuse, *prev_fuse;
 	int ret;
@@ -274,8 +274,8 @@ int cpr_calculate_scaling(struct device *dev,
 	}
 
 	freq_diff = fuse->max_freq - prev_fuse->max_freq;
-	freq_diff /= 1000000; /* Convert to MHz */
-	scaling = 1000 * quot_diff / freq_diff;
+	freq_diff = div_u64(freq_diff, 1000000); /* Convert to MHz */
+	scaling = div64_u64(1000ULL * quot_diff, freq_diff);
 	return min(scaling, fdata->max_quot_scale);
 }
 EXPORT_SYMBOL_GPL(cpr_calculate_scaling);
@@ -283,7 +283,7 @@ EXPORT_SYMBOL_GPL(cpr_calculate_scaling);
 int cpr_interpolate(const struct corner *corner, int step_volt,
 		    const struct fuse_corner_data *fdata)
 {
-	unsigned long f_high, f_low, f_diff;
+	u64 f_high, f_low, f_diff;
 	int uV_high, uV_low, uV;
 	u64 temp, temp_limit;
 	const struct fuse_corner *fuse, *prev_fuse;
@@ -305,14 +305,14 @@ int cpr_interpolate(const struct corner *corner, int step_volt,
 	if (f_high <= f_low || uV_high <= uV_low || f_high <= corner->freq)
 		return corner->uV;
 
-	temp = (u64)f_diff * (uV_high - uV_low);
+	temp = f_diff * (uV_high - uV_low);
 	temp = div64_ul(temp, f_high - f_low);
 
 	/*
 	 * max_volt_scale has units of uV/MHz while freq values
 	 * have units of Hz.  Divide by 1000000 to convert to.
 	 */
-	temp_limit = (u64)f_diff * fdata->max_volt_scale;
+	temp_limit = f_diff * fdata->max_volt_scale;
 	do_div(temp_limit, 1000000);
 
 	uV = uV_high - min(temp, temp_limit);
diff --git a/drivers/pmdomain/qcom/cpr-common.h b/drivers/pmdomain/qcom/cpr-common.h
index f3a297860c2c..e52509e99694 100644
--- a/drivers/pmdomain/qcom/cpr-common.h
+++ b/drivers/pmdomain/qcom/cpr-common.h
@@ -42,7 +42,7 @@ struct fuse_corner {
 	int step_quot;
 	const struct reg_sequence *accs;
 	int num_accs;
-	unsigned long max_freq;
+	u64 max_freq;
 	u8 ring_osc_idx;
 };
 
@@ -54,13 +54,13 @@ struct corner {
 	int quot_adjust;
 	u32 save_ctl;
 	u32 save_irq;
-	unsigned long freq;
+	u64 freq;
 	struct fuse_corner *fuse_corner;
 };
 
 struct corner_data {
 	unsigned int fuse_corner;
-	unsigned long freq;
+	u64 freq;
 };
 
 struct acc_desc {
@@ -92,8 +92,7 @@ int cpr_populate_fuse_common(struct device *dev,
 struct corner *cpr_find_initial_corner(struct device *dev, struct clk *cpu_clk,
 				       struct corner *corners, int num_corners);
 u32 cpr_get_fuse_corner(struct dev_pm_opp *opp);
-unsigned long cpr_get_opp_hz_for_req(struct dev_pm_opp *ref,
-				     struct device *cpu_dev);
+u64 cpr_get_opp_hz_for_req(struct dev_pm_opp *ref, struct device *cpu_dev);
 int cpr_calculate_scaling(struct device *dev,
 			  const char *quot_offset,
 			  const struct fuse_corner_data *fdata,
diff --git a/drivers/pmdomain/qcom/cpr.c b/drivers/pmdomain/qcom/cpr.c
index 5a679bb16f1c..dae9476efc00 100644
--- a/drivers/pmdomain/qcom/cpr.c
+++ b/drivers/pmdomain/qcom/cpr.c
@@ -812,8 +812,8 @@ static int cpr_corner_init(struct cpr_drv *drv)
 	struct corner_data *cdata;
 	const struct fuse_corner_data *fdata;
 	bool apply_scaling;
-	unsigned long freq_diff, freq_diff_mhz;
-	unsigned long freq;
+	unsigned long freq_diff_mhz;
+	u64 freq, freq_diff;
 	int step_volt = regulator_get_linear_step(drv->vdd_apc);
 	struct dev_pm_opp *opp;
 
@@ -851,7 +851,7 @@ static int cpr_corner_init(struct cpr_drv *drv)
 		cdata[level - 1].freq = freq;
 
 		fuse = &drv->fuse_corners[fnum];
-		dev_dbg(drv->dev, "freq: %lu level: %u fuse level: %u\n",
+		dev_dbg(drv->dev, "freq: %llu level: %u fuse level: %u\n",
 			freq, dev_pm_opp_get_level(opp) - 1, fnum);
 		if (freq > fuse->max_freq)
 			fuse->max_freq = freq;
@@ -925,7 +925,7 @@ static int cpr_corner_init(struct cpr_drv *drv)
 
 		if (apply_scaling) {
 			freq_diff = fuse->max_freq - corner->freq;
-			freq_diff_mhz = freq_diff / 1000000;
+			freq_diff_mhz = (u32)div_u64(freq_diff, 1000000);
 			corner->quot_adjust = scaling * freq_diff_mhz / 1000;
 
 			corner->uV = cpr_interpolate(corner, step_volt, fdata);

-- 
2.47.3

