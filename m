Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798109514;
	b=Q4yfbrokYF1pL3zjgszax3WGxh1FZ0o5rRZEVtF+72A6d9DsmMKFP8f7jT46Rfl/FtAe
	 jSK/ZrDXdB6ylmWdLdNGZhYoltf0ssWHnGtj+BXxySJcSpxU8H2c7R8ngAh1CYcvWNYEV
	 1n4nthhyFRTo/MjMYv2uHLv4CMsY7nhxcBlbmgL2tD8kxbSc+tS0BPwWDB4UPYe0I8Qvs
	 aTJtKBy60eOzY+Jg9cv5CI5TrjmNaNdC1okMpiUyyXIg9KrUdfto1+ecLYnyoiSIEWS0d
	 ed0S/noDS238JgDS2ZJ1MdSk4W2bfgqUOCywP3BeVIHx0m52mSXZqTFhyNIHpEFrsOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798109514;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Reinject:
	 X-QCInternal:X-QCInternal:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sXQHInMrt/cgPASJAZZkri88FAPv2YJ0snVlswdV4FI=;
	b=bNq8tE4QxhOwJVthy65EvszZSRokx5t+GAzqkIrvlUrTb31ght+9FI7626AphWa3QECl
	 8cIBveiRjJHjdXquDiNr6GRt70/y2gR4S4MMujn2Lrh0bTo509SZazYDY5TXloN3nKhnG
	 Ila4iqc9qq+izKXqJia19vYhJbp9EVqHBr3Bovi/12trU3yNyxEIHN+gUubCtEUL6e0ya
	 z+ATj9J7rVRFDMfnAUGmg7PZEpE51EaGySYemN4871sryIyod/pIY6kJVHNPOfZPhcpug
	 e2Cf0qujn/EcbfzPiZ79WQ7iydVkvWdJvhnYLUW7N7ZAFYyX78e0VUVdRo6dBrDba4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oGDFrwvz;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 798CA606A320;
	Thu, 24 Dec 2026 10:51:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 798CA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oGDFrwvz
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOAYMGW151132;
	Thu, 24 Dec 2026 10:51:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=sXQHInMrt/cgPASJAZZkri
	88FAPv2YJ0snVlswdV4FI=; b=oGDFrwvzBWAmG8bUzrcy5F+5OSMkLRQB7X9XgC
	rcCxVxtVRXPiiuSUioVAxN329yBv87TJWg8+tzBD5rSGLlx14DeVoF2HdmL1mwo8
	CmhMvDFIA+wbfoM9ytBZLTURF9YBXyt1KDFQlSfAJNVrUkGgPWxK+p3HDYDXYgmj
	2BQsypPlfqNW4g8F1XE1JRXexEhGXkvsLkgBuFVFJtHZ8OrIrXoU8WXVWZz7MzPD
	j9Zz806KG9IvHimQjTFzFussrD4243+I7PoUfxQsQ/jfGxUyNWAzPYIYaq657kA3
	p2T2SpPPufmZ61jJlEKMo5yscMt/INdrN0JFQqayDk5Cjekw==
Received: from apblrppmta01.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com [103.229.18.19])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js1rng1c8-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 24 Dec 2026 10:51:39 +0000 (GMT)
Received: from pps.filterd (apblrppmta01.qualcomm.com [127.0.0.1])
	by APBLRPPMTA01.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOApbEp044534;
	Thu, 24 Dec 2026 10:51:37 GMT
Received: from hu-devc-hyd-u22-c.qualcomm.com (hu-arpisain-hyd.qualcomm.com [10.147.248.17])
	by APBLRPPMTA01.qualcomm.com (PPS) with ESMTPS id 6BOApaRl044528
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 24 Dec 2026 10:51:36 +0000 (GMT)
Received: from hu-arpisain-hyd.qualcomm.com (localhost [127.0.0.1])
	by hu-devc-hyd-u22-c.qualcomm.com (Postfix) with ESMTP id 950175D6;
	Thu, 24 Dec 2026 16:21:36 +0530 (+0530)
From: Arpit Saini <arpit.saini@oss.qualcomm.com>
Subject: [PATCH v3 0/2] drm/panel: add WLED supply support
Date: Thu, 24 Dec 2026 16:21:34 +0530
Message-Id: <20261224-wled-supply-series-v3-0-4ba7851bb5b0@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIADb5LGsC/33NQQ6CMBAF0KuQri2ZFivVlfcwLmg7ShOg2EqVE
 O5uwcQVcTPJ/8l/M5GA3mIgp2wiHqMN1nUpFLuM6Lrq7kitSZlw4Ac48iN9NWhoGPq+Gel3S5G
 B4loYwaAgadh7vNn3il6uKdc2PJ0f1x+RLe1fLjIKtBQGKlmovQI4uxDyx1A12rVtng5Z1Mh/E
 uNQbko8SVKhlpoxLUq5Ic3z/AEYNcvLBQEAAA==
X-Change-ID: 20260929-wled-supply-series-e10b2c5d5103
To: Neil Armstrong <neil.armstrong@linaro.org>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Arpit Saini <arpit.saini@oss.qualcomm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        devicetree@vger.kernel.org, rajeevny@qti.qualcomm.com,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798109496; l=2168;
 i=arpit.saini@oss.qualcomm.com; s=20260929; h=from:subject:message-id;
 bh=y+3zt2bQtew7AaM8v884dbfz+6Ioy2dnAFum6kV+ZQo=;
 b=KdpSAA2T5VIksf0SOrd112Uc6VEdzaGPSO+NzfIuNrbZYKFkG1V1vylIcdZNoCuBHv8g9hd6Y
 VKhFqQ+F1oTDHLj8yQt0gQuXFSeSZdl3JNe6UlbKcOhsMs4b80xw4+O
X-Developer-Key: i=arpit.saini@oss.qualcomm.com; a=ed25519;
 pk=hAgg8uNgzV2UIXcMolGFuWsdQLeg5F/siao+So2kbBc=
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA0MyBTYWx0ZWRfX6/Xq7Kma71F+
 px5zOX9rxO4L4u59EA3W/EOZ398DnHjUUyZuplOsI7JZAhpVWCCqCdrZykMEeinxCMX31NPnmtw
 fvsG3PYavLXukVlhIGUGUkspy5mFWlh5GuIqygL2fM8nKs5zW7oO+98wb7hCwcQWH2msLcN/vDp
 7UeEOIc+gdWVSNrLb+zHI/gshnELZkhFgES7nUZlyEoY9txI/IcLb2CmCfbRCNfHNIRXSNe/Iy3
 f1ilCM3Uq7tocoVYH30f58gws+4KzQQMfWKEdR5VezJogclCyLhdEzi/LoSWMKn6OO18hvUl3Nb
 y4dshnUJR8rgxjoEgOL5enu1ILQaDlfPyulOUhmjOC20i97pVJBY4fkbjShjqv/IZ1ncbrrSFo1
 iNEdzrmkXQEm/gFumUo2nXUfN8OJWTobkULK+5pddOMwasdKl0VOTVtGqx9XedEMHDhAVIHnWNs
 2blWcKTKQrXK9hc4BNQ==
X-Proofpoint-GUID: PZrGM4OK-bPYQju0XYG7-FI5JyGn0ptW
X-Proofpoint-ORIG-GUID: PZrGM4OK-bPYQju0XYG7-FI5JyGn0ptW
X-Authority-Analysis: v=2.4 cv=FPiOVOos c=1 sm=1 tr=0 ts=6b2cf93b cx=c_pps
 a=Ou0eQOY4+eZoSc0qltEV5Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=IDqtXWul_x15K3bW19wA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA0MyBTYWx0ZWRfX6ji0sECLBkaH
 5pObWtSQ+BfBuvRM/JYxaiKvqjQe851Pw4sUDQF7kxFUYMXDocIDX2T0l7gnb6dJTWGl2c0+akq
 eEG+FDc2nSrc0XzPy+XoQ8QaCthHGVQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 adultscore=0
 lowpriorityscore=0 phishscore=0 suspectscore=0 impostorscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240043

This is a follow-up to the applied ILI7807S panel support series.

Link: https://lore.kernel.org/all/20260701-ili7807s-v4-0-c7d76d4780a5@oss.qualcomm.com/

On some boards, such as the Qualcomm Shikra CQS EVK and Shikra CQM EVK, the
panel's backlight LEDs are not driven by the panel controller itself but by a
separate WLED driver IC. Its enable input (LCD_BKLT_EN) has to be asserted
before the backlight turns on, while brightness stays under MIPI DCS control.

Boards without such an external driver can omit wled-supply and keep using
the existing DCS or external backlight handling.

Signed-off-by: Arpit Saini <arpit.saini@oss.qualcomm.com>
---
Changes in v3:
- Rebased onto v7.4.
- Driver: dropped wled from the bulk panel supplies. It is now an
  optional supply, only requested when the panel registers its own DCS
  backlight, and switched from the backlight update_status() callback so
  the WLED driver is only powered while the brightness is non-zero. This
  follows the bl-supply handling in panel-himax-hx83121a.c.
- Driver: register the backlight powered off, so the WLED driver cannot
  be powered before the first drm_panel_enable().
- Link to v2: https://lore.kernel.org/r/20261207-wled-supply-series-v2-0-8bec8c11c578@oss.qualcomm.com

Changes in v2:
- Dropped the Fixes: tags; this is new hardware support, not a fix.
- Reworded the commit messages and the wled-supply description to describe
  the hardware rather than the devicetree modelling.
- Dropped the regulator-fixed node from the binding example.
- Link to v1: https://lore.kernel.org/r/20260929-wled-supply-series-v1-0-75d0a83b4b00@oss.qualcomm.com

---
Arpit Saini (2):
      dt-bindings: display: panel: add optional wled-supply
      drm/panel: ili7807s: Add WLED supply

 .../bindings/display/panel/ilitek,ili7807s.yaml    |  5 +++
 drivers/gpu/drm/panel/panel-ilitek-ili7807s.c      | 39 +++++++++++++++++++---
 2 files changed, 39 insertions(+), 5 deletions(-)
---
base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
change-id: 20260929-wled-supply-series-e10b2c5d5103

Best regards,
-- 
Arpit Saini <arpit.saini@oss.qualcomm.com>

