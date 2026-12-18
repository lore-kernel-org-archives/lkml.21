Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635210;
	b=UwV+Z8jr2jBYFJRYqzOtFggVW7VhuXWiZBYM2tZJPd+7WtdEFYr28mrSlLegRbcKLrms
	 YeOLO/6mdLezskrDcfggDJ2VtokEKiZ8Zf0IHGc0agVSor0FocbHdZWPgoz+z0vdFVfDN
	 wjxKwKfTSXL4gBx7BxQ0NZkk1N++HBwG8bjUG42oy077nnoI1IVsUvYGhFzoQVGMruMDE
	 /7k2IbgQfsRnZFoYjzLd+wbKtwUn6ITnWx6EOnF9L6N+7zNHMmmvVZrNsVE6NYUFY9EMj
	 EwxtfgYj271GscN26wCXG5NtZd+KuQ3/fD2IBnkgldPGy+KSmfAzQm+IZDY0yQKDEXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635210;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nnVaxJyIXd1MjEaiBR1Kt52rPK6ghDNp9O/00NuZk4Y=;
	b=3dOk5dMpH3JzMLyyRgZKcXSRC1M7CrP4nHlSGKsStQHamp5gC5+5o1kFIWKWxJuogF37
	 c/CmMxFEWTv24M8Zp7EgRkSgCLuzqGesWMFLiEYWeRnIvWIOFyocOufg9LCgPb+sRJane
	 Z81s/qoWZlP/MINbueYkYiC9mHDf44IoBSk8/VAV5Xx+b5F37j0s724TGXauqRoGEqHvf
	 PojmUuNj6KtkFpUJMzNOKNxWpLK9RZhhMTEVOl+/vkggiUirMlMn3kTUz8p63Ec+SVXM1
	 Mr6wXQraaMN+h646Q8CzPo3zA3cSxdzTlalWlwlE/WLpwvJgG30dXcxLL22AyeEhjng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V7Zuemiu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kNU9S5Xf;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C4B4606A33D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:06:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C4B4606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V7Zuemiu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kNU9S5Xf
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQfBI665666
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:06:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nnVaxJyIXd1MjEaiBR1Kt52rPK6ghDNp9O/00NuZk4Y=; b=V7ZuemiurZUeRmhh
	c2VRHzMKxX5GIbR41Gj+FxjOtAsqbJdXvc2ZxI9JNGhLRZi4JZK99/ZsrNJxWia/
	x3YpYFFwRCL3UaNd+RBlUD4hNCMAW0MHrTJqEmOTVCMx367ZwtHFowmYGbeFKPPa
	AFPjChhNbQCC74u8EwqQLm1XhlZjSLq0nrqdGDGVPKbcs7+fmRAVwY0b3V6zMD2k
	oP7lpU8IfX0Rlwg9BXr6xMCy/xHbcV+nhNSBKl3q5z8PBNgJz/UPQr8fdhaN+wvC
	Wf95Q3Prk9DRUJdyqYpieV/AfFtyx6ym7RiJfxTm3/JsvarhhCyQI6cSmvD7+3L9
	V6ghoQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn5anj6rn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:06:49 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94b075c37d7so584181385a.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 15:06:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635208; x=1798240008; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nnVaxJyIXd1MjEaiBR1Kt52rPK6ghDNp9O/00NuZk4Y=;
        b=kNU9S5XfYxeX15VU4BrvlRXHLyK/nQYTMIgWdxatbTss1ybQf0LizaQD4CtZJT9bXM
         SgpEmYQVfi3GggFs5Vt1ShJjq/O9Sjx5zDcvHlzdnwkTkKTj6YEdBN5IaM0H5cdAdeCk
         DKb+6oj4wS/YjPaY1ImxMmHfTTRIWBBGGS4wqb9FsFS2mZWef1p+eQqD8Oe4ADYVh9am
         MV9dtjp12apvPnUghh7XqQvlx87ibsOLWcluYhTqOoMLsD+SaQmWPVlQmFRHzeMIQsl8
         coFU1cFX/Id5CYc4sMG+1fh2C86bmnv9BMm+FoI9XWTcEdXjyByZ0XFp83lJxtxAzoQK
         ZuPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635208; x=1798240008;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nnVaxJyIXd1MjEaiBR1Kt52rPK6ghDNp9O/00NuZk4Y=;
        b=EsCKE5/J9KqsGHEu6OxTvtb9veKCyxw8uXKrF6urU40+FaRqY17SKp3RBMRXl8Ay9Y
         D1bHuNRNgSw5/LGcPW0kcw9ozsmE4lhC9F8TZL6D9YslqANJBu9yNt8BQhD+olbJ/QVJ
         Stg4rjflWCtYvLKsm4SoZZv5HJZkxD5l9m7/NohZyaiQJo+J+eQcAuICDqPLMdCXfawD
         NkCIKJm1odagxsGh3SCsc4hifTd+lkuKwDdCeR0buKiC2ib/iOlmol9uodcfEFYp3rU4
         Kk9XRIXwMwNPPppZFm1S65PgBQBFIRoPHIuCAJbhBi+oSVSfyeRfv8GyrLsh4gxth+sm
         Mu9A==
X-Forwarded-Encrypted: i=1; AL+hErEJ21i+CODjznNbpgr7qRoTRPpSTYPRwVH5PxcB6cuVSHf2Zf35sw6Y0eVYiWZ212OmCc/7/rUpJCYkm8c=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPTR/lNHYZkKDf8JRm5/eXfxu34+C0G1ChXnG20MsXcU4Jb5kT
	y0sfBNwKk2SpML12emLtCpK1rYxn8ZlWGbJ6Alt6g7hDoXw7Zvj0q6XK4QQGwiBu0QfLXepsPUs
	P22dpP7IyoTFhFhCRa1tfN+ezaxVV3ryVcLKt6Btb2gcPNAheCrRUZA0Wj1/yKVjaevQ=
X-Gm-Gg: AZFdTZdglFPzmjh7syvX03FdShwHLDlFRt43/TWSD0C+OK+nJsB0kr9zqmbX2EHEP42
	Spp/ZbWv9EfznDvhVc3TkOybsU7uY1dYyPAitlQZkK32jsMoPNcJOO38TZgYxWztMcVT7CzRc7R
	8Je4Rpa3PPDSfz9MC05Ek46oOpZJmobfIgSCdnZGVtEybwQlsXX3CRMFRulIn9NGs//MEjTeJdl
	Ii+CcnADu0QRA488aGkPm8pk4h4gTrLaVK7wur7ehzH9UkKPoFiCMVzkU01B2l+nQbOU4aL03ls
	Nwgot9S+xyMryONuc5/isGhL+0Bdz5wy5yJHSxtA4+DGhtkD/tXXBvHIQeT0WdHgSd9o+49/WeW
	70HdAXTKWlsloWWFtfurPafwbAT8ScQ1/K4sHC1ZMUXb92wpXJ5FdgEg+9wYUzAKa2UivYaRcxw
	AF8WhFGk0eee1slpDKbih2Y5epZBdrLxgLs/P5fgB2eHtauFoYSy0ZVtJkh51NMErRl7MvZUEJ
X-Received: by 2002:a05:620a:c44:b0:94d:81c9:82c4 with SMTP id af79cd13be357-951dc91a320mr10240285a.26.1797635208555;
        Fri, 18 Dec 2026 15:06:48 -0800 (PST)
X-Received: by 2002:a05:620a:c44:b0:94d:81c9:82c4 with SMTP id af79cd13be357-951dc91a320mr10235485a.26.1797635208040;
        Fri, 18 Dec 2026 15:06:48 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.06.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:06:39 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:00 +0200
Subject: [PATCH v16 16/70] dt-bindings: soc: qcom: cpr3: add the GFX CPR
 controllers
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
Message-Id: <20261219-cpr3-gfx-v16-16-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=7586;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=wnzGcBrEIk5sqR0fJSIIjL5+Sk2/N5q9sY2ZTCZ7RXg=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwmKikmvDQc2S7Zv/lAdBsfWh8E4Yd2ugEzq
 tG/SgYqCVKJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8JgAKCRCLPIo+Aiko
 1Wc0CACF1DG+Q7kpvOw7b3Il1yuwfjIeGYwmPNxG9nm9MExeTN5aA+zILtdYMFxXY3TkjAv9A3e
 fzF0SQ+3Wx4/oaBXGVg1fEny0IxWx3+rFmTs2DzmFZlfLYxDY0tUc8N4r/pSh5QEXWffmtgZ3Cw
 641sfXZD/nxA3sahVyXlSPl8KIz+/zu7fnjDF8w3iwD6Svg28Y/Ige5mACVBAl8/pj0X6DOj4IE
 83/x782sl/bzpYosELE3ia1osyd0kCKcKlFpYJ8TNvfhc+26vXpOoic03Og7W32F2u7bF5CBPIC
 YDn7JctkZp+dXzHHjbHCH4GwNqby2ZDu+Q8EZRiQjZMICCrp
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=Q4JHcI2a c=1 sm=1 tr=0 ts=6b25bc89 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=ejYalVLd6710kaiIS14A:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXyVl7KGcRfYlq
 7Ol3mFbxAWoF4rETcVFRSYvge6sABLtcfAzvEVAZg0pdLxwsQzshdWgHGUabPfttexG48HNCT1p
 UjOvQJ0sMoTaYPGHJCBxaSknWd9bbfEjf/4CA+krX5asrBogaYj2khRkAKhVbXeZIaT89UQARi5
 iCtI/N+yQoqI7DI+aIvQTS6yHFjy6jo4C6/w9aOcwCjaKiJm+29mcZTe5oURndjmMfo+EidwnBc
 EfYq9l2rOwWl85kT4nPVyJENzvQzrVjNePYY7HEAMz/ORjEWPLco4qJucvggzDA1G8yuctWHBTx
 Njvjnq6XRjVpngg3xM0ZdCRc/T0j0KR9NZw7hmt82rVO5XXzuofD7mPChHPO1FxyIDWNrf3j6e+
 /MgcXBZGbHFyz654zjgj64+oizyaKRKJUzm3n2+9aUzmAY31NbKdjEj13LP0XT21IATGld0HVbQ
 58D87bFHFqpEFRGfRkg==
X-Proofpoint-ORIG-GUID: 0-GAf5qluPlHmB0EFBkRIh3AJkT44FQY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX3vqjFN/JKIiC
 +cJBiCrnPaAlZe1j1wxavxKc9OqV05TG38+JeJWTkNF/+FapAkTLFTWlDaGrx0Opo1JJPo1bBA5
 QLqIR67CuLKJ+JxoHQmCvo1JcyZQSKI=
X-Proofpoint-GUID: 0-GAf5qluPlHmB0EFBkRIh3AJkT44FQY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 suspectscore=0
 priorityscore=1501 malwarescore=0 phishscore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092

Besides the CPU CPRh, MSM8996, MSM8996Pro, MSM8998, SDM630 and SDM660
have a CPR controller for the GPU, which the binding cannot describe:
it has a single register region and its own clocks and fuse layout.

- MSM8996 and MSM8996Pro use a CPR3 controller with core, iface and
  bus clocks. They fuse the speed bin, the fusing revision, four
  initial voltages, the initial aging sensor difference and closed-loop
  offsets for the SVS and Turbo fuse corners.
- MSM8998 uses a CPR4 controller with a single clock. It has no speed
  bin, but fuses a limitation, a force-highest-corner flag and
  closed-loop offsets for every fuse corner.
- On SDM630 and SDM660 the GPU has no rail of its own and runs from
  VDD_CX through a head switch. The controller is described with CX as
  its power domain and no vdd supply, plus the TCSR holding the GFX
  memory accelerator selector. It fuses six fuse corners, offsets for
  the top three, and per-corner LDO enable and LDO closed-loop enable
  bits, since the vendor kernel closes the loop only while the GPU runs
  from its LDO. The SDM660 controller is the SDM630 one.

The MSM8996, MSM8996Pro and MSM8998 controllers set the GFX rail
voltage and run the closed loop, so they require the vdd supply and
the interrupt, as well as the memory accelerator selector.

Each GFX controller provides a single power domain, so it takes no
power domain specifier.

The TCSR holding the GFX memory accelerator selector is referenced
as acc-syscon, as in qcom,cpr.yaml.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../devicetree/bindings/soc/qcom/qcom,cpr3.yaml    | 171 ++++++++++++++++++++-
 1 file changed, 164 insertions(+), 7 deletions(-)

diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,cpr3.yaml b/Documentation/devicetree/bindings/soc/qcom/qcom,cpr3.yaml
index cc26bddd0b01..0c5462898a12 100644
--- a/Documentation/devicetree/bindings/soc/qcom/qcom,cpr3.yaml
+++ b/Documentation/devicetree/bindings/soc/qcom/qcom,cpr3.yaml
@@ -19,12 +19,21 @@ maintainers:
 
 properties:
   compatible:
-    enum:
-      - qcom,msm8998-cprh
-      - qcom,sdm630-cprh
-      - qcom,sdm660-cprh
+    oneOf:
+      - enum:
+          - qcom,msm8996-cpr3-gfx
+          - qcom,msm8996pro-cpr3-gfx
+          - qcom,msm8998-cpr4-gfx
+          - qcom,sdm630-cpr4-gfx
+          - qcom,msm8998-cprh
+          - qcom,sdm630-cprh
+          - qcom,sdm660-cprh
+      - items:
+          - const: qcom,sdm660-cpr4-gfx
+          - const: qcom,sdm630-cpr4-gfx
 
   reg:
+    minItems: 1
     items:
       - description: Register space of the CPR controller0
       - description: Register space of the CPR controller1
@@ -33,14 +42,22 @@ properties:
     maxItems: 1
 
   clocks:
-    items:
-      - description: CPR reference clock
+    minItems: 1
+    maxItems: 3
+
+  clock-names:
+    minItems: 1
+    maxItems: 3
 
   vdd-supply:
     description: Autonomous Phase Control (APC) or other power supply
 
   '#power-domain-cells':
-    const: 1
+    enum: [0, 1]
+
+  acc-syscon:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description: phandle to syscon for writing ACC settings
 
   nvmem-cells:
     description: Cells containing the fuse corners and revision data
@@ -72,6 +89,146 @@ required:
 additionalProperties: false
 
 allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,msm8996-cpr3-gfx
+              - qcom,msm8996pro-cpr3-gfx
+              - qcom,msm8998-cpr4-gfx
+              - qcom,sdm630-cpr4-gfx
+    then:
+      properties:
+        '#power-domain-cells':
+          const: 0
+    else:
+      properties:
+        '#power-domain-cells':
+          const: 1
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,msm8996-cpr3-gfx
+              - qcom,msm8996pro-cpr3-gfx
+              - qcom,msm8998-cpr4-gfx
+              - qcom,sdm630-cpr4-gfx
+    then:
+      properties:
+        reg:
+          maxItems: 1
+    else:
+      properties:
+        reg:
+          minItems: 2
+        clocks:
+          maxItems: 1
+        clock-names: false
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,msm8996-cpr3-gfx
+              - qcom,msm8996pro-cpr3-gfx
+    then:
+      properties:
+        clocks:
+          items:
+            - description: CPR core reference clock
+            - description: interface clock
+            - description: bus clock
+        clock-names:
+          items:
+            - const: core
+            - const: iface
+            - const: bus
+        nvmem-cell-names:
+          items:
+            - const: cpr_speed_bin
+            - const: cpr_fuse_revision
+            - const: cpr_limitation
+            - const: cpr_init_voltage1
+            - const: cpr_init_voltage2
+            - const: cpr_init_voltage3
+            - const: cpr_init_voltage4
+            - const: cpr_aging_quot_diff
+            - const: cpr_offset_voltage2
+            - const: cpr_offset_voltage4
+      required:
+        - interrupts
+        - vdd-supply
+        - acc-syscon
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,msm8998-cpr4-gfx
+    then:
+      properties:
+        clocks:
+          items:
+            - description: CPR core reference clock
+        clock-names:
+          items:
+            - const: core
+        nvmem-cell-names:
+          items:
+            - const: cpr_fuse_revision
+            - const: cpr_limitation
+            - const: cpr_force_highest_corner
+            - const: cpr_init_voltage1
+            - const: cpr_init_voltage2
+            - const: cpr_init_voltage3
+            - const: cpr_init_voltage4
+            - const: cpr_offset_voltage1
+            - const: cpr_offset_voltage2
+            - const: cpr_offset_voltage3
+            - const: cpr_offset_voltage4
+      required:
+        - interrupts
+        - vdd-supply
+        - acc-syscon
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,sdm630-cpr4-gfx
+    then:
+      properties:
+        clocks:
+          items:
+            - description: CPR core reference clock
+        clock-names:
+          items:
+            - const: core
+        vdd-supply: false
+        power-domains:
+          description: VDD_CX, which supplies the GPU through a head switch
+        nvmem-cell-names:
+          items:
+            - const: cpr_fuse_revision
+            - const: cpr_ldo_closed_loop_enable
+            - const: cpr_init_voltage1
+            - const: cpr_init_voltage2
+            - const: cpr_init_voltage3
+            - const: cpr_init_voltage4
+            - const: cpr_init_voltage5
+            - const: cpr_init_voltage6
+            - const: cpr_offset_voltage4
+            - const: cpr_offset_voltage5
+            - const: cpr_offset_voltage6
+            - const: cpr_ldo_enable1
+            - const: cpr_ldo_enable2
+            - const: cpr_ldo_enable3
+            - const: cpr_ldo_enable4
+            - const: cpr_ldo_enable5
+            - const: cpr_ldo_enable6
+      required:
+        - acc-syscon
+        - power-domains
   - if:
       properties:
         compatible:

-- 
2.47.3

