Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502155;
	b=atFdWVa5bruu2cd9Lw47/HvKHzePP5TbPsUBr1e67u2dUtjQaai+siTg1UchjJonhVlW
	 ZMjC/0D8BLInnjdTBGhI1BWjTNCHmDwXTow2N4+1E0JeMJikH4YWnKtV/RH+HdJ/2IySM
	 Zf2+oIgCK90kxJxiQh1mUi+8zqWypDYzALYt2Fi/Sb0y7MKoJEmuZQnCb5gUey5TON3+D
	 9i/AoBGDv4S27JTTCKk1X7m2Bt5fXmWEtLfej3EMJHl7dviImglQ9LayRwU8Nl5I+FZA7
	 J2GV6uuHwo6CcknMWOW/vqKdnL1neOPwYLDhqbT5hS5pj8PwOQA9SSYrzUj3Eu+Cufg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502155;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=F6XRJDhvrt8/oV28jblcZP0vmx46dB8mwfB/iOSrPNo=;
	b=VMLahQMJKx6CnLH1+8Pt6NMr2e2BQi6VQNs5CD4w+fYXldSpuznQBDjeV6Olt1VTOelP
	 f68hVsiZSlTpZenUTdvwNtXdSkks/zqw9bWlEe6poy2hTGioOrtikw2lV3PtxY++ztTCX
	 YXDkWrYFdAchOswHhePwOk05UzBAkHACvOpIqG1aFX/anX7gQEqw0PvGDlmWI6SjGczav
	 7KP85naEJS1UZfnn/lIZaiCQcL2GOg77o1Q0L4gh4R4r8/FOKHjbYt1N6aTgiJSnhs5jV
	 7ZAlwv1mK5gKqUdpWAWrRrL/jYESphNJiH0EglUEyr24OMPp7TY1z+IjT4TmvbRtRAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="dB1Y/bUS";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Id6aDrJK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8152E606A33F
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:09:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8152E606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dB1Y/bUS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Id6aDrJK
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH9AKb01013097
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:09:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	F6XRJDhvrt8/oV28jblcZP0vmx46dB8mwfB/iOSrPNo=; b=dB1Y/bUSHZExxYwy
	GSOp5G5f/aq2ceLPbVLnaPz1PSSNX+1xFWOKUWYp0373q8ZiQpQbpwDNd9484xG/
	mCZIs6BYC7xBXEEZl8/GiCxSwh0EDwyQxC2l2Un7cR6MFoUol/8erKCLg6+BJIkH
	GXdxBoi57U2seSL1db2xXfcUkfqNs+Q/RsZxyIGnKkValHJQPlFkJ6PA4uavpCXt
	RLzskFfCtbM4YZRjK359WveSbNxcgZnl9wxstzZ80LGZD4erLpgwovahdMXUCGHJ
	g3fSgj/kzr2H7gk1AUz6iX3BDRqT3cgoRoVd/cV1hxznOXVFmzEARm5M7XZqWwwL
	7uNYmg==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmcveg7kj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:09:14 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-923d5f78210so9594756d6.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:09:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797502154; x=1798106954; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F6XRJDhvrt8/oV28jblcZP0vmx46dB8mwfB/iOSrPNo=;
        b=Id6aDrJKG4XoqJ5DM/gSgYhq87rMdN7H7wpm/rBYTYHMUQrVnUPIOu0NeozOIYO19G
         /7mu4CK+H3LxBs23SNoCUN5ZwSOw8jDqDRdAagXIKyu2vctg2Qz8krbsiXoZ1NULzQh4
         IIexfntioANUhoGjR3ba0yG5pcw92kof+LDZNu0G4kejgpH0yMEE/ojpYn+2IYE5a5qu
         Exq7gOM41hduCvtNwe/8UAkbOi+nsq/oD/0Cx9S7D0RePaqjYywsBXRSYY8NSzUJrLWU
         eJougLpMooHTZF1N10m5L8QSdVWRyrLiS+PZ1EzJ+1a1jyJsiVDk39dI88cPYfQ7o6fs
         r3sA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502154; x=1798106954;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F6XRJDhvrt8/oV28jblcZP0vmx46dB8mwfB/iOSrPNo=;
        b=tWS+6JnVZsd6lK0iMMkwr4WUBAsTg+HzAwTgTfJZzYPcJt1UkRWnUbA8vn4zOg1oyY
         vWgrNTGSm8XmF05SF4M6Q6tfVB2prf2s6Frtbtis4ObZSFcnqNTUzlkDAtKytaLG18B7
         QPcKt550PpREmq9bwb7oNK7VTebLWb7vkrYnhuX8ZtyZlea1DPN9JqGXYvrCkMhkHILL
         QP5SPvWBbnMABLqfRUIjRj6cht1aZddK7b1Q34Qs184QREL6/eeTuISX5v3Xsb1CMqW2
         8GREA7HMBDXCxk7rp+sHa8svjaK9bMELNeS9hsLegGKVCo4rMUdCnoOdweA2BPhXzMyd
         EdWQ==
X-Forwarded-Encrypted: i=1; AL+hErFzW5YLJSqhvRbjPpSJCcHbzTGdq/BpozRsQvciVIzrninDPhmxm0tYsvlYXp2mUCmBTglynoQ/IL3Vdbg=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+cg/fJdMy18FfJdc5NZMIpCwUNGVMzhD3PFhfhb62lOSK4GiS
	3d/VEBNBwUr6nLnSsEXP4oyVImbVjcf0y2Dgf9/8Tw/eCfRTSOxYpddxcBW8Qwq5zjpyfx0stlD
	q/gNtqCyou1rMfk2ErqEXCZOZcr0KXYuL4DwmgeBSHdP3sPLeJHi70E3Ya5o1fAvAgHs=
X-Gm-Gg: AZFdTZerNowKw1SqN6y1xvXToim0kMwEJY8uGAmV7na81kLgts07/dHdvmNFBULywiB
	1CFS3SdsrVBbZpcWlzC7OpaCV5fAu+89EwAo+aJd8Dtv0cSNz/zLLVAgOcRNZ/g/lJN2Bgbqzfh
	IsfaKwDrcrYkA3FiOTyk4FTXb3Nvyhmdz3Z7Cni5aF0tUay2ZFzJeGM+/6IDnj/HOyz16+pRlcl
	8Ht1lweNUZhPi//l+EWnjRF6uvX5ILgS0sSJcawrWZusgDfSRfQ6Wdt/yXU3EvuCnuW/Qx2ljAK
	ESbD83FEAa64qSlu/iNwoAJb5sFuH2rKXifQUn/xmNNMQfRXV5sZPG0s1MhiXz6Ia0SPi7GLNSN
	tgTBydVYRMCSZDnZAiqymgMpyIXD6klTYu/8mWyJieyfoym84kxGrz2IpPRjfT7Muzvk3y9Jrs1
	CLqzwqXSZryHTMjbKEIF214Ky3aDFDtfgr6WR/GqDmbhxonmYQ4Z/mUtdLLMrUgK/k5Gku9F9i
X-Received: by 2002:a05:620a:199b:b0:949:7fc8:c71a with SMTP id af79cd13be357-94f0e883ff5mr200332285a.3.1797502153731;
        Thu, 17 Dec 2026 02:09:13 -0800 (PST)
X-Received: by 2002:a05:620a:199b:b0:949:7fc8:c71a with SMTP id af79cd13be357-94f0e883ff5mr200329185a.3.1797502153263;
        Thu, 17 Dec 2026 02:09:13 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de3a15e7sm11926671fa.14.2026.12.17.02.09.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:09:11 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:08:57 +0200
Subject: [PATCH v3 1/7] backlight: qcom-wled: fix string detection
 brightness on WLED5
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
Message-Id: <20261217-sm8150-display-card-v3-1-19c16f1f2afe@oss.qualcomm.com>
References: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
In-Reply-To: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
        Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>,
        Kiran Gunda <quic_kgunda@quicinc.com>,
        Subbaraman Narayanamurthy <quic_subbaram@quicinc.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, mfd@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4555;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=80a381R6+57qbn+NhL3zoQIJWdJcgYvFTBZoeej4jEA=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrI7TATt8WAtf7tr+MnVSVtFXTfaerXc3P1xoJL
 vk9wpnrbIiJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayO0wAAKCRCLPIo+Aiko
 1RGvCACgkld0/xEj0zLOv3UKuH80lHZxXB+vc6mXQoR2UDqT2XRF4Rjg+KaJAMlXH4X86eKAvL3
 BqIUePVFWvLLj/KFHKM3B8FqHS/vdiNErt+6/y4X6GZ0hFwR3GIW0sj1GYaK3V+Nu0fPfL82Zwc
 LKUDshV46AzVIYPRZOdhAYC5q6kdgf6FDGxvx7vHGv4dfnz6fGkzAa8viOUq+00pWPbfwib0juT
 4LU+WWipB5w3V7Zuj+LqB6nG2CWmZTRLL4ISuRLqb92vVisgmji+7vjz7KFL0r90/+jHl4pXKqx
 zbDsj86yRuIfMgogjkXOqi0uAapqzCwGdeCESfhIuiIeloTi
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX+t78UXUniun5
 nr3qQi+stggv4jZIJfwpUGbQk2KFdxv6qycDsnM0VLhyhQ8aQBH+ssHV4UynuQ7cLrYTFw9QHxh
 CYaZ7XaZrzDWS4P8iaL8AZmHvT4lqbA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfXxstcAZ0dBATs
 58OCHoi1X0TqcWZP9tvXiobzKPKDsc0JdH0W/Jene28h7uG0BQgtm3AFKRJJ2+rmLlDa7/6Lq4e
 kujmK8ncUwRSZjR7lgeOFMVHvd7j5gco6NT/QJggXwj/k/zeH1CqMYu7F1wx3OKCyy9plu/Ifj1
 oOh+65sY3eNtvV57WqzSO9L71rRO3Gg/lRJx+pqClGFXNO86zcW2M5Uli39WdlAlHqmaghZxT0A
 9Sv60SR4N2TqcTzAi9FQmEHtJwZSovcVP4arlWioC6yNVfzodibn9WDMMJylOUKgCE+wwb52qPy
 ajPKBgtEOLTXBqLwmoMgrOf2eXaFfltSsm7ALh/v9XgOtIJlshQ4jpIO4B0Q/sKDryuAc/9Kp3f
 mUTiD87kOA69NDKf6wgTmrkDZ71WDXIR0MA7qtRaU93GONm8zCBesEXW5nN54P6k9iDpFlrS3ZJ
 fUptt8PTe3HDEIGaChg==
X-Authority-Analysis: v=2.4 cv=TpNzFzXh c=1 sm=1 tr=0 ts=6b23b4ca cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=hFKwaYh5mWT670dYNJEA:9 a=QEXdDO2ut3YA:10 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-GUID: GrBOCOAZjXr8T6RBe0Jv8PgzLc9XRXFM
X-Proofpoint-ORIG-GUID: GrBOCOAZjXr8T6RBe0Jv8PgzLc9XRXFM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170040

The string detection sets the test brightness through
wled4_set_brightness(). On WLED5 that writes to unrelated registers and
the detection runs with whatever brightness has been programmed before.

Use the per-version callback. A WLED5 brightness write also only takes
effect once the module sync bit is toggled, which so far was done by
wled_update_status() alone. Toggle it in wled5_set_brightness() instead,
so that every caller of the callback gets the new value.

The detection runs at probe, before the brightness is read back, and
restores a brightness of 0. wled5_set_brightness() raised any value
below 0.1% to that limit, so the module would be left lit and the
backlight registered with that brightness instead of the default one.
Clamp only non-zero values, as wled4_set_brightness() does.

Fixes: 62a1d3f623ac ("backlight: qcom-wled: Add support for WLED5 peripheral that is present on PM8150L PMICs")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/video/backlight/qcom-wled.c | 58 ++++++++++++++++---------------------
 1 file changed, 25 insertions(+), 33 deletions(-)

diff --git a/drivers/video/backlight/qcom-wled.c b/drivers/video/backlight/qcom-wled.c
index 6643ecc96576..27fe5203abcc 100644
--- a/drivers/video/backlight/qcom-wled.c
+++ b/drivers/video/backlight/qcom-wled.c
@@ -270,6 +270,24 @@ static int wled4_set_brightness(struct wled *wled, u16 brightness)
 	return 0;
 }
 
+static int wled5_mod_sync_toggle(struct wled *wled)
+{
+	int rc;
+	u8 val;
+
+	rc = regmap_update_bits(wled->regmap,
+				wled->sink_addr + WLED5_SINK_REG_MOD_SYNC_BIT,
+				WLED5_SINK_REG_SYNC_MASK, 0);
+	if (rc < 0)
+		return rc;
+
+	val = (wled->cfg.mod_sel == MOD_A) ? WLED5_SINK_REG_SYNC_MOD_A_BIT :
+					     WLED5_SINK_REG_SYNC_MOD_B_BIT;
+	return regmap_update_bits(wled->regmap,
+				  wled->sink_addr + WLED5_SINK_REG_MOD_SYNC_BIT,
+				  WLED5_SINK_REG_SYNC_MASK, val);
+}
+
 static int wled5_set_brightness(struct wled *wled, u16 brightness)
 {
 	int rc, offset;
@@ -277,7 +295,7 @@ static int wled5_set_brightness(struct wled *wled, u16 brightness)
 	__le16 v;
 
 	/* WLED5's lower limit is 0.1% */
-	if (brightness < low_limit)
+	if (brightness > 0 && brightness < low_limit)
 		brightness = low_limit;
 
 	v = cpu_to_le16(brightness & WLED5_SINK_REG_BRIGHT_MAX_15B);
@@ -288,7 +306,10 @@ static int wled5_set_brightness(struct wled *wled, u16 brightness)
 
 	rc = regmap_bulk_write(wled->regmap, wled->sink_addr + offset,
 			       &v, sizeof(v));
-	return rc;
+	if (rc < 0)
+		return rc;
+
+	return wled5_mod_sync_toggle(wled);
 }
 
 static int wled_read_brightness(struct wled *wled)
@@ -392,24 +413,6 @@ static int wled3_sync_toggle(struct wled *wled)
 	return rc;
 }
 
-static int wled5_mod_sync_toggle(struct wled *wled)
-{
-	int rc;
-	u8 val;
-
-	rc = regmap_update_bits(wled->regmap,
-				wled->sink_addr + WLED5_SINK_REG_MOD_SYNC_BIT,
-				WLED5_SINK_REG_SYNC_MASK, 0);
-	if (rc < 0)
-		return rc;
-
-	val = (wled->cfg.mod_sel == MOD_A) ? WLED5_SINK_REG_SYNC_MOD_A_BIT :
-					     WLED5_SINK_REG_SYNC_MOD_B_BIT;
-	return regmap_update_bits(wled->regmap,
-				  wled->sink_addr + WLED5_SINK_REG_MOD_SYNC_BIT,
-				  WLED5_SINK_REG_SYNC_MASK, val);
-}
-
 static int wled_ovp_fault_status(struct wled *wled, bool *fault_set)
 {
 	int rc;
@@ -495,17 +498,6 @@ static int wled_update_status(struct backlight_device *bl)
 				dev_err(wled->dev, "wled sync failed rc:%d\n", rc);
 				goto unlock_mutex;
 			}
-		} else {
-			/*
-			 * For WLED5 toggling the MOD_SYNC_BIT updates the
-			 * brightness
-			 */
-			rc = wled5_mod_sync_toggle(wled);
-			if (rc < 0) {
-				dev_err(wled->dev, "wled mod sync failed rc:%d\n",
-					rc);
-				goto unlock_mutex;
-			}
 		}
 	}
 
@@ -652,7 +644,7 @@ static void wled_auto_string_detection(struct wled *wled)
 	}
 
 	/* Set low brightness across all sinks */
-	rc = wled4_set_brightness(wled, AUTO_DETECT_BRIGHTNESS);
+	rc = wled->wled_set_brightness(wled, AUTO_DETECT_BRIGHTNESS);
 	if (rc < 0) {
 		dev_err(wled->dev, "Failed to set brightness for auto detection rc=%d\n",
 			rc);
@@ -792,7 +784,7 @@ static void wled_auto_string_detection(struct wled *wled)
 	}
 
 	/* Restore brightness */
-	rc = wled4_set_brightness(wled, wled->brightness);
+	rc = wled->wled_set_brightness(wled, wled->brightness);
 	if (rc < 0) {
 		dev_err(wled->dev, "Failed to set brightness after auto detection rc=%d\n",
 			rc);

-- 
2.47.3

