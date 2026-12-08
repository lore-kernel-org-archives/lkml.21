Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796724259;
	b=lOoOAJXk2Q7vvzTTN+JZvqk/3ej7wBT4PhAUK0YQKl0Ivvez3mZub8gBBAaZDuAQwaa5
	 Pc+Gu+UeN36JlNQIBDlcheI5AtIqINPFPimdHU/rvaizpkwcIQhn64FqVY99V3Lvm3rKg
	 jKMLIfckcAP/dL09uXPhyIqIhHacv81koGZdlJrQDXr9uTD6/ErMK8Zsp/pk6VR0wU6J9
	 K6U71JLKyoPfQJxJZh13ZHmi8BFX6bXjfjn17j814aApwQTu3U5jHIBKCD2U8oH0KlWQw
	 5M7WiH1Sidql50W9BDKAPYTTh2b+ndHJxPCAj8WWDqBvhVGAcc5M5CjtjZAlO6BeWiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796724259;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3PdlFsVEQjNV06ajaYPSFDyYFHH3xo2lL9EPwIuVAzw=;
	b=weWtgoEhzlaiYPIKjJG9ku0rI8t/QX43hmmD4wVSR0qvuRa9U371e6/hgxn6AV3ozJ70
	 covKReKMAeTK7vhuaVtc8m4nUiAwfHZNDP/9GPn0ltEWdx/Hn/NvIzq/ZnK6DdxVJZc0s
	 j3MUx0Y0LzrEDto4dHA+76xFXLXf2SSO86FGJyNaKnrAv+I72241/hHAvyGZ+9t1dhdiB
	 2l7qOGHUavkZOZx3BjvXLKgmUCbeMshDz+nASu1SWSXDDOFR9CEVPopg92EEUSp29zUiX
	 8juu86oZzY9ZsPA9L3vgUuEzp95XtqhVKtIbX/rr7ks5cYU/vdku+i34zI1ET/VF2TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ShDSMuWJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z0MonjOa;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9D1A606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 10:04:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9D1A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ShDSMuWJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z0MonjOa
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B887g722873546
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 10:04:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=3PdlFsVEQjNV06ajaYPSFD
	yYFHH3xo2lL9EPwIuVAzw=; b=ShDSMuWJkYkYAjiwckMFjMMzQx107F4sYPnsI9
	ANwrCb9gKAkukHvieYo/c3nCEn2iIzrghzxjmhpE0Y8Jspo0HucN7O/Asxvc2HnX
	pxFsPa+/hfg6nuhB7WZRHmC1rXjrMgmpOpxH0ajwFvw55AKb4jkKJVSSFyWmOtPp
	P6Zvo3Ks8chc7oPaYAsMXd+P2A9ybo4hb0+DIgsI9BVEjTWoDj2ym62NuvPxqlHo
	uGmVhBRXP8UJgyTKTia7mUYSBe1AVAf1Gf0BTTHXZ4r+1dplfUJWQGNVL8HIFAKu
	ZDin9fzJNMAx1FWjMi6DTIumPw5wiiI4m3Zd+xfBrOxvvM4w==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3n8ec1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 10:04:17 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b41e8c1ac0so6657468a91.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 02:04:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796724257; x=1797329057; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3PdlFsVEQjNV06ajaYPSFDyYFHH3xo2lL9EPwIuVAzw=;
        b=Z0MonjOa4MecRn6hLK2jCDlt+6X6VPqGN6Y4kZSquZCYNYfrmBwoQ03Pns4VypSGWh
         /hCZjXXJn7+fy9gyRjBT1/vtikiXW/5XIJFrrerEfH4siVRDSrRbIdcQSGHFvOkKRfXi
         gjCLBYgRrN0YRC/Fqzz008fh6ZdSy48R1aKnpWKj31g+swPpZtJoEWI92CTjYC6m/Z8b
         HtPQgWSYJ9k0PRdLpKPVvvHStWCY8A9zd65+/LdQjGuDEO4sAfe/9UNMP+sDicnPi0Xx
         WHP7BkWYGpHmv+QG2ZiAd9aAiCY77cVPT7QzZnuEHmf1jxcq+qRPdGqxHMLreBthskTI
         zHPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796724257; x=1797329057;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=3PdlFsVEQjNV06ajaYPSFDyYFHH3xo2lL9EPwIuVAzw=;
        b=xs4qUo2jKpLBJxNfVrFyek0MK13UBHmExDwNtxp7jeOZfAp3CJVi4/rTrFHWVEcNs8
         zBqrhzcwAyZXY2DgsOVww2MvKDhz4LMdBlCmoSyOFl5FsvDojfxRjwL2w9QKZF1VUz3x
         C23oAzmsTf3XEtmlIGI9hE+apli6DSAoWKfsY6AznxQ02xsObu4FxLpp2J/gyXsDSFkJ
         OD/qlf1arsTPUbFU60VNdH8ogpeVBf0HdzbKA3ZLcRK2RBGeU08g0t9CAtcZSEFBL3bW
         +jybrEGRrcCCByfA6AS9SX/oQVvCA+LJehMWGkYylUnErrUDTpDhQZIunBxIFQbjHkNY
         PYhg==
X-Forwarded-Encrypted: i=1; AL+hErGmhbzbviUEZKLqhiwYwON3gFJqAopYTaNkE3wHzOXDVlLJM8YHe3j51fzHM89m4Wc3mrqaTGTeyYx3EQ4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFC9nsfCNBIppKEePKZ3A1CSSj6ljfNlbHAZcDF/lfvUvlLR8+g
	v/s4P844yhrfxJYXHQWwo/aNc+5RpmbQLaoRSgoeRmQAVmHf/cEgdvAQSxNgQKGSXsNnHJJs59R
	jBDQsw0MLqsdg1BmDBbp/w+enY94a2pLv1IcRd1nT9cWm8QT85CSv5i2rusC3ju4qQr4=
X-Gm-Gg: AZFdTZceO4bhtl1JeZH4Zsd3WIPMM45CXf0IC6U8mv3xHIT70S29DdkCzPJjRnYvG8z
	NfNMD/OGulx+SRLLaFHARf4f7BYWAcOUAP7/jqRDGMaEQnLCO0KVcrycMgSqPHN8HTHuQdy+Y72
	JG2bkwQvG3tdrUlaq4gtDbLTeQ4olu1ySTSLmuVBbGzIUQzFHIzQiKE3rSIxfzQCqBRxaMSuK4n
	8XUMsKhRm0vHlAlMXZDYA/4PcNCC685AT7/y8mZhnKGLbWh34C7MEu/ZtJo1X05x1wHlyqGL8sx
	+AyDV/2wpx+uocSbKfD3QjNYYPSlUWy6MjKh/qjQUnWEgMVALUHpbtfITiZ+y3pxGyMxqiFz5xm
	UOgnPOC+YF+mOw4lQBEBfQzli3SeJDQcieER6Qc1eBHr0BlMIhViwaVnpNcTbQVggHPt2CQ==
X-Received: by 2002:a17:90b:3bcb:b0:3b3:ab74:74f7 with SMTP id 98e67ed59e1d1-3b5e0680035mr12159860a91.39.1796724256723;
        Tue, 08 Dec 2026 02:04:16 -0800 (PST)
X-Received: by 2002:a17:90b:3bcb:b0:3b3:ab74:74f7 with SMTP id 98e67ed59e1d1-3b5e0680035mr12159839a91.39.1796724256266;
        Tue, 08 Dec 2026 02:04:16 -0800 (PST)
Received: from [10.213.108.22] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e371f9c65bsm1569962b3a.13.2026.12.08.02.04.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:04:15 -0800 (PST)
From: Kusuma Harish Etamsetti <kusuma.etamsetti@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 15:33:53 +0530
Subject: [PATCH] soc: qcom: wcnss: Validate message header size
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
Message-Id: <20261208-harish-wcnss-fix-v1-1-16ad36317f48@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAjWF2sC/x2MQQqAIBAAvyJ7bkE9KPSV6LDYlnuxcKEC8e9Jx
 xmYaaBchRVm06DyLSpnGeAmAylTORhlGwze+uC8jZipimZ8UlHFXV4MnIg8c9wswciuykP/y2X
 t/QPgpY0/YgAAAA==
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org,
        Kusuma Harish Etamsetti <kusuma.etamsetti@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796724253; l=1607;
 i=kusuma.etamsetti@oss.qualcomm.com; s=20261116-oss;
 h=from:subject:message-id; bh=H7zjpfsTYbX4pKUq/6KoYSYKjm9ZBIDzSj9Mks4KnfI=;
 b=TTVJdgmiOFrxq7cnrIyucKLyLszxlcMgq2ngFzniQfIUy0rvwhLhn/J26X3cOSMC7VGUM3aV+
 GKJRSClKLDmB4y79GWtTI0TZufXZ26Zg5fXleJ6FbFu3uyqokk2gWOk
X-Developer-Key: i=kusuma.etamsetti@oss.qualcomm.com; a=ed25519;
 pk=fgP5l8HzvAhEVM1Q1CD+AykWgb0nWHPUKt1k1DpEbvo=
X-Proofpoint-ORIG-GUID: Z9AFJt_ttq6BoTjCuASWei4GRkT_d4mT
X-Authority-Analysis: v=2.4 cv=WZ+Z+EhX c=1 sm=1 tr=0 ts=6b17d621 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=x8wJ-HsOgewZw3GjXdoA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMiBTYWx0ZWRfX/kVmOVkZVm/q
 HJoIGSaKxaidqrwH8FJfDiXPC62OS0G50Q/3DexRIL3RgrOT496q4UW/IEPVQnOcIkYMPeSU9TW
 vTzbIcVCVkJh/ADg8FqAPtKGg9gkgDo=
X-Proofpoint-GUID: Z9AFJt_ttq6BoTjCuASWei4GRkT_d4mT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMiBTYWx0ZWRfXy2CBAs7qMgHq
 zr/a4shfHADv5Tn0LrQrrcbM0vJzAV17dlggNQrMWqTLsdn+8sMNwLmgYG9x/lYnTtLeXFvL1YD
 6WZ8UYx78CtX2LYRskWLoJNMD1Gu+MaBK/lpoynlbKNGtWmMIFR7w/OTxChf1UAMh5UA0p734qh
 tfP6Vpdson6tCYQUAZ05YOMQ5UjGuXOyJyPU/mmap/GecMrA2rSneLvQLlhRKZ9rjsBvi2CbgYu
 zcjOUgWN+SRJ2vK+/zlV/wV0oXw52U45PVShdUMD3kRofNHL7mUMCZZKB/O8V356fanIf14Kqzc
 CERSfoYOUns6mLBaXy3cyu0dxBPC7gYpq/iZyBVAC3oyc54Bqbm3Ud69m1AMJ1fHFdrJqsd1KLG
 OamfN/dk30uILxpXru8csuowtndR4woXPfdQ0TYzcl4IupxPeSG/ZV0lPRIRuHMY+wc/m+qC68b
 JvHFX3XKkjazz5gTpVw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 clxscore=1015 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080032

wcnss_ctrl_smd_callback() reads the message type before verifying that
the RPMSG payload contains a complete WCNSS header.  Qualcomm SMD can
deliver nonzero payloads shorter than the header, so a malformed message
causes an out-of-bounds read.

Validate the minimum message size before accessing the header.  Return
success after rejecting it so that the SMD transport consumes the malformed
packet instead of leaving the channel wedged.

Fixes: ea7a1f275cf0 ("soc: qcom: Introduce WCNSS_CTRL SMD client")
Cc: stable@vger.kernel.org
Signed-off-by: Kusuma Harish Etamsetti <kusuma.etamsetti@oss.qualcomm.com>
---
Validate the minimum WCNSS message header size before accessing
the message type to prevent out-of-bounds reads.
---
 drivers/soc/qcom/wcnss_ctrl.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/soc/qcom/wcnss_ctrl.c b/drivers/soc/qcom/wcnss_ctrl.c
index 942e11feba65..19b36353834b 100644
--- a/drivers/soc/qcom/wcnss_ctrl.c
+++ b/drivers/soc/qcom/wcnss_ctrl.c
@@ -128,6 +128,11 @@ static int wcnss_ctrl_smd_callback(struct rpmsg_device *rpdev,
 	const struct wcnss_version_resp *version;
 	const struct wcnss_msg_hdr *hdr = data;
 
+	if (count < sizeof(*hdr)) {
+		dev_err_ratelimited(wcnss->dev, "malformed message of size: %d\n", count);
+		return 0;
+	}
+
 	switch (hdr->type) {
 	case WCNSS_VERSION_RESP:
 		if (count != sizeof(*version)) {

---
base-commit: 1745cacf888d9be5893e00692bbca6259cc46fca
change-id: 20261207-harish-wcnss-fix-6ecaa2ee7d0a

Best regards,
-- 
Kusuma Harish Etamsetti <kusuma.etamsetti@oss.qualcomm.com>

