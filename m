Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635194;
	b=FAyf5BJcJTYb0agfEeJcslx36dnRH1MhhAZLEsBBGcVLRccGwYdXOrhmQVAkKZ3I2w6p
	 61+ww8QexpQ33pcubRqLw+sFatvnYhzUQfj7xgzwn1WEp43FFli+f/pbMNbDZp/AwUUxr
	 RSw/R27YvNKpWHEWgmn3/wJQY7/Pws7zIpopSclgeVKwjIpFzfb/Za3glC1Ci6ALf/xu6
	 JXLnQkAK8IuZnVhOQJYcc8JPmCKiVX4v5AB+e8doNgVWZBL1clHEhTc9/AlcpKVt/T1Yp
	 k9Bzy8bQNNGsuq/snRkx2UOmRg8zR+2VuqQGnyDE5NUdRBBy9cUCHGgZSHCENqg0boQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635194;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=kd3q4jKq1+Cksz8IIL4ifS5RfIKoG+sNyQ22kdzG6ok=;
	b=GLEdQlFntkkwtau61bcY4NXqpeRIagBjexf5ByjU7r2+YKINGhzfi9DBFan7cOiOlLnd
	 gKDsiaUakzqe3ha1s2raWFWCh00QHcqS91V3jNu/92wC9L6fRtK3jKiZ+NAt3gk41vSYB
	 ojzt6nU7/vQoHfPYOwyNadPvIx4lLDjwvxxAp06pjkt7jfihIchNcQMMGSeu7ZuGV31pa
	 QI/OzJV5BiSdxLAT14VA35NajiFSOBk8vzRUJoD/xjQeKAEQk27FPW89CMLffe4wFGt1c
	 vXPjkLc8ooQTft9YjbnZDaZSE8oGHh5NMqyzTQxUcNGVeuRonwObKHmfTy5lF3rq/gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nx3HzAw7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="CbrRv/ws";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B577A606A33C
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:06:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B577A606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nx3HzAw7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CbrRv/ws
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQZtm3678764
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:06:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kd3q4jKq1+Cksz8IIL4ifS5RfIKoG+sNyQ22kdzG6ok=; b=nx3HzAw7eHxo4yl1
	PSRjbetpiiNT3y4DGQ2uiz1zDYNrrX2k7D/UssYc7OheY8ZH/m4XomanBrfyNJs0
	UyRAS2+m9mOXGqJGJdAHWm9ORG83o+HhfYGObereVHT7ONfbQ6eo5qD1L6AdmRZI
	3h4qCdNyre8UzH8/99ZuSVJ+sWQj14PC/SCV+Ma73xFA93gnZ++cdj2XzEGriLbI
	WFH5ZRgzh5sgNXcDjypxhTDIBRAi9CcRvGdj3Mhk617BeTg42VM84DSehAwqnHVQ
	0v9yUglyjHee3R9uxhWF1rTXvJqkWZ0fDXplP9hWEdUtvc4S0Ukjc11vC6If49r7
	Pko7AA==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn8hf1815-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:06:32 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-9a186e39401so346126241.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 15:06:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635192; x=1798239992; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kd3q4jKq1+Cksz8IIL4ifS5RfIKoG+sNyQ22kdzG6ok=;
        b=CbrRv/ws+mP0aqTZglFw78iV1GmQOxx76Bgwl2Q3djnH+SLbSdQw5sz6kZNEG9tImi
         eEexy90U2SI3pmnHaQgCUT+Z/OngktMmRnViQGKpRpxX18z0gw2+Jc9b69nPsuLuhAEn
         cw9lf9oRdYp5nkcgaIugti86HcmSPem4n9inVtCOyT7NZEWEbqlXe96WWCm7BW6m0gAl
         NXKYqz/LHKlLRVGdBH+tMYmuCuUbcDuDfUwSNNC1ybUmFuCUC6zprwg7VXV1qX291gso
         3WVXtVHoDVKvKTyQNWRhUjdMjpQEcAIlLgcWxGXdRPfB7NhE9GTO8VPHuMXbgtPeMxAA
         DLNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635192; x=1798239992;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kd3q4jKq1+Cksz8IIL4ifS5RfIKoG+sNyQ22kdzG6ok=;
        b=sjk030eV98AdZP7pg5PqVIyPV50mNEKRlmfJNTtRvfM3TOxoVvrjZXOGMKLJHGdER0
         qkcVx42VWJu8Tr93DIms9t67KCv7dB43dz/REfizzMM50mwIBqMIboINpwze0UxoM1yX
         QOtu4PInLls7uxxdRWjDgv4/0X3G/jDWRJfnR1+v/c0saREL8Q62kGTJV1vmji68SHHB
         WRN6sVrzyLj7j3F9+102priKeTsPA/7OEkTjBAdkJQSPExjsycSBb/ak/xICc1Hp9huR
         ee84R5kMRwP78HrjbJE7++8aVQ8syPYDCmwm4OiTbYbjaQksCI9RZmuM+f3yxZGjXfOQ
         kOuQ==
X-Forwarded-Encrypted: i=1; AL+hErGMsDerfA24O+z1u6hKtDClfTdXvHz1PW7gsBspVgTMpH34ENunm7rSm770qX3hS+FWi9Q8ks/rW4w+kus=@vger.kernel.org
X-Gm-Message-State: AB4q+uGC/IWQwWYyQypdcfjbmx36cSk0459bmz4arMHa0dzTqPCfiwnE
	JlUTDvu+uLSxDxceuHkuPeqZ/dwdrSwkc17qM0IiHY5mQ/5K+zRpCDbK/LgTfmkbQKl0LbtYYJJ
	2YTHRBvv/CjwDcxzctz/G2f7JBbFwDwSreCX2pqu0yi5Uv9RTMpjHbVBDKilGX6sIRFk=
X-Gm-Gg: AZFdTZdV+Kdd0xy6kUW6YgfuX1HV8RbZW3r06BMGhvfe1eHIFLZU1bYeUVVWzAXNpTj
	XHl+qv5NAK7hGGL9gVSiN9x/F2WhwpwvIPYj6XeQp27J/PEfq1BZbjujXQQpy5/BzP9hHTG8Kkl
	NzNR/Ov1veTFMhLrztDtfppO9EzRQM8m1Wasb00rqx43tz95Zz4JDsV3vZE06+b9qpx2Njn8zDk
	3AJXQyjtDM+Fv9gL84XfHSLLz2XwUeygGM1bx6ym0Vk2MBa6JZMy+VhkdVThBw8HzNKyNt+mfbm
	yTQPiNSF8GcyDgdVP80CPzipvFSxIViuk3gvGfrqJiCSNwJGR9QJLvuBTIl6jbbT10e0ZsubCcI
	QLrIt4nvsw6SIbjyjVUu9q6KZDOCFO7RuwCj8YUkWBLdfDXBX2MN5RmkWUyUWiKzUdrHGSf/O3R
	vzzBPySQyATYWIYnN4/6oj5xG6waCXkRUpeXvF9xYMxbD/Slk8LHqdBpi0fGuCkpooetwTHtWy
X-Received: by 2002:a05:6102:390d:b0:7db:32a8:63cd with SMTP id ada2fe7eead31-7dd908bd443mr57955137.22.1797635191793;
        Fri, 18 Dec 2026 15:06:31 -0800 (PST)
X-Received: by 2002:a05:6102:390d:b0:7db:32a8:63cd with SMTP id ada2fe7eead31-7dd908bd443mr57925137.22.1797635191320;
        Fri, 18 Dec 2026 15:06:31 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.06.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:06:29 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:04:56 +0200
Subject: [PATCH v16 12/70] dt-bindings: clock: qcom,msm8996-cbf: describe
 the CPR power domain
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
Message-Id: <20261219-cpr3-gfx-v16-12-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1206;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=noFFIJ9QEE8FGik5e+wKffVelwJJRqsXdZFz4EQLsSk=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwj3T00csQDrgUg/tzHMo9Vx79sfqFseuz9m
 fl34/DUKkyJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8IwAKCRCLPIo+Aiko
 1df4CACeEJmLg6aZ3x7WD3GFj9Tbwr7f+jfhQL7mpG45vL36O51tgRkL7XU3JPrg0z8IGcypz+W
 q83lwzHJkWSGKgTS/+UrdT5p7sYWJYDS/DGx7k5ZyEXjXiMymMMTdyalkLAC5cqx+LxIvukmz/U
 P6Pc9KE8uKwcRr+CSg7yJ0fIX60NWpQ3mTwQxPaeAt5DSsfkW19xyzmqXj/TFxGo1zKZTsLbaDP
 JyA3WVSNK8Qi8Ew67m8Iu2bWONCCPAo1++glOkD0tNv9MTVKFPCuGXZ3xw2nHYs/WsnWdMt7EpO
 aUNkJZS/njhk+hvswrAItmaO9XBPgJd1SsLE7CS9oYcPZJNe
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=J7Q/fwnS c=1 sm=1 tr=0 ts=6b25bc78 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=3c_CfuSFmBJ1uGK0ELwA:9 a=QEXdDO2ut3YA:10 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX/gk/6Ol9X4Ro
 rIGW6ZZF/Ags/nkUnzx2gTe0dXNDlaiiSWZjj6E9gdjEgSWyPKCPlc3fYuLZfT0Xbs/1EvG8mRe
 8g0x3pEtAkifMmFpP+rZL/LgfVtyTjE=
X-Proofpoint-ORIG-GUID: ejN69n9P6dE6Oqbc-nHUnKWXj4DFiJyY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXyEhSMDhf5JYa
 Io15h6lDIveFaTilS7nuWWggoiTghqFvbr9FVoLG9xcA8dgjuHXJT30FqsZzGVK2qYm44/UqeRM
 ieciU3zEYp9LHb7qyBNhQw80L2piJvHhlbgozqgbe/l5VE6ZgHdywJWeHJii5oLcLUiOLnn/col
 M6LiWl9Je1xEu9YldygYvvtyTvnN8TR62aKVRVrgacKBIEM3EdFXec2GAHqED1yYJWOUzHBw/XE
 MfT+diiENSAxOhxYzkksGEObK094/60z00Cym5D4AhgZnRz/tUswitpgPl/68Qm8e31TgcnQK2p
 9UiLqVaftomLE52RICncofU1dEyuyzdmVkWcnpS7DAoklWQS4housBHXz6tdmbfEkv5zFsHLUrG
 6eXFuPtDypl1sqyPzrmDLfMxHuXGnkQSIvRoznHEp+OSDo5PR+7DVIZkB1icFNLxCcaulzpgtyO
 nKI9wiujBQYEGqBPyXQ==
X-Proofpoint-GUID: ejN69n9P6dE6Oqbc-nHUnKWXj4DFiJyY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 adultscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 lowpriorityscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092

The CPU bus fabric runs from the CPU rail, whose level the CPU CPR sets
for the fabric rate.

Allow the CBF to reference its CPR domain, an OPP table mapping the
fabric rates to CPR levels, and the speed bin fuse selecting which of
those rates the part supports.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../devicetree/bindings/clock/qcom,msm8996-cbf.yaml         | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/qcom,msm8996-cbf.yaml b/Documentation/devicetree/bindings/clock/qcom,msm8996-cbf.yaml
index 0dfbd8c4d465..09db7bed59c1 100644
--- a/Documentation/devicetree/bindings/clock/qcom,msm8996-cbf.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,msm8996-cbf.yaml
@@ -33,6 +33,19 @@ properties:
   '#interconnect-cells':
     const: 1
 
+  operating-points-v2: true
+
+  opp-table:
+    type: object
+
+  power-domains:
+    maxItems: 1
+    description: CPR domain scaling the CPU rail with the fabric rate
+
+  nvmem-cells:
+    maxItems: 1
+    description: Speed bin fuse selecting the fabric rates of the part
+
 required:
   - compatible
   - reg

-- 
2.47.3

