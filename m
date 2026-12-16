Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462958;
	b=cTIY34kHw667Lm4eDnTJd2zqtU1Ewnxuk6bEiPiR/aCG6Uv7w7JE7xvEWOdfiGu2qhcr
	 VgzqBojV5C6vm0aX8IFoaHdB6StL3Pa+uPXFgs3FymZf3Vc/QhHAyrd3gFVIlcxL0j5cX
	 gwoZe/jL7rerlasvZ1V+9OULsCW6lydwek575d2AtcKEyQDBu3J5tzRWwNG74V1kvPuHe
	 ELgxWxzSnzIbvJ04Uud/uh2SbUmd8XwefzPZVttGhnTs73MLShT3gIRZGUXbgRD0ztBbW
	 31TXPi3Xej79LochpdQ3cDA1OVD96zDqIlPYnGUwJqOrBylLYT5ZqPP5dnbvg+uOvIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462958;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=1pBwjaxokkDHoV5ChZ9KkPhkWE6j/zkpyHcIE9JAgAI=;
	b=3VC6WdgCrdD6LT79qmOyfKWngnkYNWtVtJfhkEKpyJlCQytHHT7l/tWvYQot+xKpuXKm
	 0CaVUOT03gzKKu3n5dR6JqWj4EJF6RcfcFkotjsmzm0UbxXBEx+wYM3Cm8AJRiVEZ3jYd
	 BvHAu437lL7K2LBJi+opzl7norIyAbGPOoRVdGY3zlEDjI7jMDCOZ+uj2cJjstqs4gQjf
	 1Jf1/EclTFU7zXmj957US7QVYDNnHfStJgwbpkYLeH75Z4+OBHxaV2NkJO/WZfg9NOccl
	 U77a69fdAZU63HrW7Nek2nfllHoNw6Ac0wl5U82F14EPwycoz6/cZ5dp+DNLgJqU0VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ESgxzdn6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XUxr3pH+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 546F360A2601
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:15:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 546F360A2601
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ESgxzdn6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XUxr3pH+
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6cpN854799
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:15:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1pBwjaxokkDHoV5ChZ9KkPhkWE6j/zkpyHcIE9JAgAI=; b=ESgxzdn6ebRWaasp
	iZDbNJxzLIl439KxhfYgZXFW2UXU23d8Ktt9XEhOUC9HWaycZ+cMeKGeoCYpd6z+
	Xl3lXViNRd2CcZppNe1u4qaEUrkocBea35wtR/GHF09PCue6lkEP9kxV+0acW3RL
	qR8L0Xmt1vtORX+SpX8QNRztrii9D950zG8twTfBOzE0E+jGLVBCGIUF8/81mK4W
	fQRK18uNZGqfjA4iY9VCQYkULCu1V28Fl0zybuY5ImiItSsdID4Zxl0rIvMssEHX
	fqRh4zvYwyDL6vRaiBXRnOVOuHv6WxshBlzSlc1c/5LyY+V9GncvcyE3Yb9j40lY
	DzOwHg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxhe77-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:15:57 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94c92342b0dso29242885a.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:15:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797462957; x=1798067757; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1pBwjaxokkDHoV5ChZ9KkPhkWE6j/zkpyHcIE9JAgAI=;
        b=XUxr3pH+anyF/mmBGf92XIyT3qQPkzTKCqKudMnsVTb56zIbT3SYqIhwj2x9KHV4hA
         zsknONXiUxIevCTyogyLce2fCKOIwjOwid521OagEh34rEYmgilovYIbJX5dntM+1ZUF
         Q7oeOtRoZWaeTEZtRLSI3t6MaHLKwS26zrYBhfgYIbCDVfPOitDeW//MaZGPSY5JK4lV
         8OiZLvetzZDHLjhpGO8Z5ByZEzwOmP8S6SD3S/IaVW9thM+nKoI0a656NVvnIOQQPXm6
         E3PV68nibyad4Kuke/Cx2dq634wsNtwOkk3p30JTKoU+lu3YtyOoh4vG0+kn4QL5BzHP
         g4RA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462957; x=1798067757;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1pBwjaxokkDHoV5ChZ9KkPhkWE6j/zkpyHcIE9JAgAI=;
        b=VNe6T4wi+Zqg2X0r+HE5L5q8bNXEbn7MBPHx3HwbMlwl/o5T8D4AVCDZ+4un44w40m
         1Zj7aVngzGILGPcqW9gJ4Qi5YHGSACVlGQCeOxBmkaQCpONz96CT3Sou5EaJ8RRmq1O2
         mb8kNYYUraC7B/pwpw8on4jUSTOcEZrVOhEWrWsIeiOkzdvRdxIrOj99NphS22POPTiw
         S5wBgMWtGl62Z1p3B1PMHdbQXA39oVQlxgyKP7NQnS8bM9W1MUmswnHo+hHJKnWcNKZb
         Mj42+HarNEv7lxgoCsHTNIH3RYALS/AUUA46kjntCEgtT52UQi2MOap/2kFhaIVqzAGY
         ZWcw==
X-Forwarded-Encrypted: i=1; AL+hErHUVm9RpKMlEzShl9UKFi3iCaRe0UT8nfU82i9SF0kT5jrGFnswqPed2Fid4emfH+tqpK+c6zjQG0J3SZ8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvRunTuHND7XHHmga+2u8dB3Lj0W+yQhVEIqvximb5GwMp2THY
	5cuiDkLuPnAVe7Jn40qvzKpqY7Fkp0HiTvvgFXY+wnOvpugQRkDesf894K3mNwAEK0QdxnnIu0P
	Tywz30pPEAKyo+L8DW9XCx9nCg7mxCb/pcXJW0lG3HERqkN1axWpPwY3fuIEO5bYcNT2JYzrYAd
	4=
X-Gm-Gg: AZFdTZencDbwr0yMAqIzWx1y1ZBsr3EkeQv7tLVU0a0DwwRrUtP+DCHL2Vjl7wbJrxv
	x5/yH2jBy9NV/xOmOZfgqjTGIDJJ7UgPuw+WYR1iSiTMqKOhimjnvoBgmqMHVLxrsc1A8HIzZH8
	KE0kui4zq8+5i15rnz9qvpn3rRG8ZjF0rO00hSIm3bd1027D/K5jHvBu2s1pzcbksaVDvpmINOQ
	8WDgnqKk/1tpXbN3Id97yl1e2rQdxGp3HHu1vP4IJeesV9y2/B5t2mv5RK2c1746HdhkKbfpRrk
	pcGlmxECpB0rxBvL2jLioYxKyUav/PIY0AmiL7f9UFohyWb0V11hdeeEsSA/a6Kme63PxvcpP8y
	EQ5+N5Osvksfyx0imY3wcGmxUpm+dL68Za3FD3JXNVsOTG1+6+NRven/hBSKL4AnYBAkD/pqwx8
	tHVKK9nmuqNRkzDUFqWd5wi2agKidNAdnMl1m/TXOngOymEHzBc00h/gCeQoeIdwcGoSi5K1tO
X-Received: by 2002:a05:620a:540a:20b0:93b:eb9a:ca47 with SMTP id af79cd13be357-94d80139e1dmr487924385a.31.1797462956713;
        Wed, 16 Dec 2026 15:15:56 -0800 (PST)
X-Received: by 2002:a05:620a:540a:20b0:93b:eb9a:ca47 with SMTP id af79cd13be357-94d80139e1dmr487919185a.31.1797462956141;
        Wed, 16 Dec 2026 15:15:56 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1439337e87.70.2026.12.16.15.15.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:15:53 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 01:14:55 +0200
Subject: [PATCH 24/27] media: iris: don't reprogram codec power collapse on
 resume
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
Message-Id: <20261217-iris-gen1-fixes-v1-24-8ee658176c5f@oss.qualcomm.com>
References: <20261217-iris-gen1-fixes-v1-0-8ee658176c5f@oss.qualcomm.com>
In-Reply-To: <20261217-iris-gen1-fixes-v1-0-8ee658176c5f@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hungyu Lin <dennylin0707@gmail.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1648;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=3WDhpjh+Im0GSDkpL3yxeSkYiFwdH9sCWbXIsvFpv0w=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIxt0sZGlPu9paEJqrXe+nw6ahM6YIOhoVFpVj
 2iJoX84xGKJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayMbdAAKCRCLPIo+Aiko
 1WFWCACAuOwfJZYwF4NtsKmzJykLnrEmY24OM3IChhK36mLclJG3ECpH/yWm/8fJA+gA70x+E+g
 o7X36K1IZdvAeWPDiFJ2vXOznwU9JZF5LBYvLCb9WEMJeKgx1LnLJelokwJwW1zYocXfWQCa8WY
 wP/ugr4bD4ccTtGn7cipLQqMdFeEBKoP3KpdsdbNPYAGGYYtwNq1wvvDcY84ukbx809NSXquDbN
 Ym8cwYSsWmJq1HR8Czig3Mczug8HJyNWpmyVot7J8TzphcWSTw4xl52LSN2y/5NgtL0bkAVHiUd
 MnuISvO8lcxpPcLxl+eP/Dih++7FVCEHjI/rmY6UgT8oml5n
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: tVeAzqW9Br4Vjz0DkJM09EIAN0Hq3EzB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfXz8me2AvUXURF
 pklQ3KAlDza5CvXqwaLunDh9Zjge+MuHuINH1eTX7cbyQ1cDFEZzVI4WkCRRIEEw+3ehqh4Byc0
 EcQQX+u8pjEQVYshYrXT8tmUKN+9L2c=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b231bad cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=oj3awCtuIBH5lvURozoA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX8WvcaUdEyrkg
 QzQwOSnZ5Y7d0tp8TgWnxtjXBnwld21afDGuirvfBFZoLJCYkKRMEUF2JIy1FHnxUa1NliR58g0
 0Qg3gsQe9AjCAkO9r0rQaUX0uwf3zd0oizuSbvZTqlI3bES+9P+H8c7hASJS51Cs3Qoh0o82T6i
 imD6hsXwSEaStM29ZKDjVjjal56zDshrzMoEiBJwHAviGYcKgbP2nFcPq2P2Y5vxgakfy3IOStE
 xE0T62hB+pNP4LtdvmSeHYUYFfh6NnyZl8kVSXTI13vgiDNvrdkfnUsCbsU5FKSTJiu5JhwBl/t
 AclxZLcTLrD74jWClMSZJFAChoGHNV32Gt0WtFL8c3M4oMSLTDKX33hf2W7SOweiTrARX7zCsx7
 xjt6cJIuQQPJhASnZhcvxTfYjYcyE+dpdS66mKSnMppxlrPhyPzW/e074+eg04gqRLWV3s9bR5s
 EHAMZSdHT1ZANLJRtsw==
X-Proofpoint-ORIG-GUID: tVeAzqW9Br4Vjz0DkJM09EIAN0Hq3EzB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092

Each resume sends HFI_PROPERTY_SYS_CODEC_POWER_PLANE_CTRL again, right
after the firmware boots back from power collapse, possibly with a
session still open. The property is already set at core init and
survives power collapse; neither the venus driver nor the downstream
driver sends it again on resume.

On QCM2290 the Gen1 firmware occasionally stops reading the command
queue during long decoding runs, and reprogramming the property on
resume is one of the differences from venus, which doesn't show the
stall on the same firmware. Stop doing it.

Fixes: bb8a95aa038e ("media: iris: implement power management")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_common.c | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_common.c b/drivers/media/platform/qcom/iris/iris_hfi_common.c
index 7ae38a2d1b94..0ae3d28c9a2a 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_common.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_common.c
@@ -147,7 +147,6 @@ int iris_hfi_pm_suspend(struct iris_core *core)
 int iris_hfi_pm_resume(struct iris_core *core)
 {
 	const struct vpu_ops *vpu_ops = core->iris_platform_data->vpu_ops;
-	const struct iris_hfi_sys_ops *ops = core->hfi_sys_ops;
 	int ret;
 
 	ret = iris_vpu_power_on(core);
@@ -169,10 +168,6 @@ int iris_hfi_pm_resume(struct iris_core *core)
 	if (vpu_ops->disable_arp)
 		vpu_ops->disable_arp(core);
 
-	ret = ops->sys_interframe_powercollapse(core);
-	if (ret)
-		goto err_suspend_hw;
-
 	return 0;
 
 err_suspend_hw:

-- 
2.47.3

