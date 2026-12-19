Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797678718;
	b=TfatVbDqhobCtIhUI2ZsHeD2BXhCfbITQ0j2K+rqcbLvNYPLbJ9/lJWIOy/9B3XG9QjY
	 2CUYCN3dBMkAruG9jiGX7siWasgRYhgrQ4fjI2BZC76MX3iRF/dxgtOobhqIioBAmM+Z3
	 ZPuny9f6vyLuLvxIQ+wyf9KsBdxwYCyCVWXm9X240BV7LLRxoL9bkjFlfELKynqSaFDgf
	 2ewk/5GlJ/uwJRi4jg67g6V+VOKLO0LNyiWXB0FQ8Wyy9kEKC6goNVQM54D+qFQOdnb90
	 8/qp3g0I/CkH3J7XxYnZml4gxlBKLa38ZWS7RFTAmiDV1oEAQY5vGOJNh6M0P8IrRJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797678718;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VesUSolqUK7dmKTwFuEuwz9D8j+c2lq2MGxE/C3y/+M=;
	b=5koT5M90gGqFl8oUePZqZb03/WDAinhFfDbba6dXvcN2FOxTgVJWlT17asRqL5+fGWn2
	 amxMIv0HhCRSSy/vXSyXHTQECb7s/OGxrBdhpPZo7i+a4kaH8nVp0HgLOB7DwGMgOqGLJ
	 L5IfDzdr30bEiV9a2Y/H9fMlXU7eD4Aq2z7U19UW4ImoQucYqLa/Ask18dU1j8TEw/0qU
	 ZJFvtJoMZB9aO5YKjQfudDQr6r18vKYledFYJU/bd73g1eLFBbNE+G7BE3PjkboQoHUMd
	 c6Gq2f+nxnA+0IBwJWXFWat0Z3jo0h1S5q4Dc7kcANMx279JTuiwPAarJUzWgyZgMBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LNy2cAcc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GjFBfR2d;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A0D3606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 11:11:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A0D3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LNy2cAcc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GjFBfR2d
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6uEsY803271
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 11:11:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=VesUSolqUK7dmKTwFuEuwz
	9D8j+c2lq2MGxE/C3y/+M=; b=LNy2cAcc7pphg3e42gNaHn0k74oFcVXNTJYCoo
	6CbxB7gcUDVc23MbrudLOQrXw2olnu4R+YrN4UfcQEbYrs+x8IxTPD+0x8bGlUDW
	+jwOG1xBK+86V7KvMi1lQ7gFer8kAwF9JpTPyBVYEqFeyvBdgbwTQeSz7QVan3xg
	LUG/vLbmT2cybT+XpHF3LBQRBfM7uYjGS5K9R7HtZBaWGuTKfO+Ukvfg7FxyqODD
	MQJ/B/crkNGGnh5/m+mdqHr9p0FkI0/F1rqiJBA4ujMDBPGcOgcE6sqFnC8524V1
	ObhPhT306pylPjtJgHMuKqKbFt0nZ48pQn7u4g0iwLZYmdNQ==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngx6gxdb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 11:11:56 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-91256a7b7b3so38159856d6.2
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 03:11:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797678714; x=1798283514; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=VesUSolqUK7dmKTwFuEuwz9D8j+c2lq2MGxE/C3y/+M=;
        b=GjFBfR2d/9J8fKkWQWjAxfvaeI9Ra3zwQZPaQzcUAVjtTcvgPKbr0apYNYK83zEsm7
         nApXpPVUjf6RgZTqSfpkgF+ysyDeyAXJKz6sYp5JyCqYl87LStKa5sP6ZQWYJpEhIoIz
         THNf4aZpRBjj9j4x7zF5TIQNU0lyCStSt/er460EPFwfGHEbwQTwN6KkGN5KDfSAnjsk
         E0JanOFfUN9G3h7J1jV02Tz//bJLKfKZ5HlxvtLzIqpucUH+ygXprOlhFxD+bXZ3q8eo
         6+i3piVWzad5sAU/ir3M2ysIryzviqpGv2St0UvWI1BEcXnsNUBcs9jOCeJrnds7WY+M
         GItw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797678714; x=1798283514;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=VesUSolqUK7dmKTwFuEuwz9D8j+c2lq2MGxE/C3y/+M=;
        b=OKYrHhzPsESdAEhxlMSF7iSNR5iQHt7YMW4vSZoD2ju3O+NCwlnGCc8S1mE33r+1Yo
         rcX4XWIVXnQkczGMnBpca1Vf+vdxyc5EWnQje3tCK1H7XczgknBoX2VwyriU+KGIJ+U8
         jI+nCycMPLlfE3blAhNEFxgEQk57LjPeacUo3c8Xpx8WcwQa958o69BJZ40G8LsLn1UU
         8rEBjMwDJYO7xKP7t1lxSNf8VsaNvOd4nekPWXQtPKCARKza9lxpX9sDnF3Z0eR1ia3q
         MbaLY58Z0JlMS6c48311T7b18UbzsFMkVpjmCJEIykUncI/pD3DtXhvlG+aN6lAMuh50
         Gg6Q==
X-Forwarded-Encrypted: i=1; AL+hErFWt/hQZJMRvTYNsCpKVU/4Z7h/s7sfWvJukvhmU0Yhg75DxdLIzMFVDWjpg8Ddu8YSaKvtQA6JV+cEP/g=@vger.kernel.org
X-Gm-Message-State: AB4q+uHALLct/cO7hxDEe5y8DxCmt8w074WcOKpabTe+vHsczz2oFGCR
	KCd9WkzB87IVFZmAlmZ0Ie8WMjT2sOolEW0O/myhy7nhkBa+XQX0M2QK6aC4Rnp8sGcD/8ojbM9
	4KQex821gxGNqLWho+sm5brVenkO2C6cC0TRTkEZTs+7ngjCOYFK+yA9SI8VXNQDv7XKeqOKGDc
	8=
X-Gm-Gg: AZFdTZe8QTTv/4k3WOXdAEVaqnvd/t1j7i8qJ6DSxKAKQbK0jH8o93fIp8nH1cId1qN
	dEzMYsFrR7HODXQM+9cPY6ZAwZ7XMzMBvKnDdhSoA43UikCuJwHQBYqpNxxR8uZ5VbZoicEIDB4
	uzUKtWedUjEnLd83YhwHj6knRHg1QtqwMacBAAFSU2nxhtP3TpDTxlma8NkfCqAoidvhJv2Hep4
	FDEGv1yeESt4tj75W2sR8pIPy15E513CnVJA3GOku7BmufTGYlc9PlF47M4XXohXjyW34aVKgKa
	2CuVbTN9dH5aD1oiPVcDeaOefKEInBnH4WySEEiH/Gphth2P9Fp5CTeTaAH8P5jlIS20QjqQjrf
	kcUriM7fQ5vX610G7Ao/EgkIdz/EGM0YEheLaLDGyX7zS4pxxd6NjOUqERWosm9JPjb0AVdwqJ1
	7JlnV9l7pEehZVkeYebfnvxLTs1vmZlwOpFEYgDw6KiHEE+9RdeuKHh9qqpYnuLkUKfgNIPdOP
X-Received: by 2002:a05:6214:3101:b0:924:4b7f:d9cc with SMTP id 6a1803df08f44-9246eb9efe5mr21418666d6.21.1797678714618;
        Sat, 19 Dec 2026 03:11:54 -0800 (PST)
X-Received: by 2002:a05:6214:3101:b0:924:4b7f:d9cc with SMTP id 6a1803df08f44-9246eb9efe5mr21418366d6.21.1797678714128;
        Sat, 19 Dec 2026 03:11:54 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea1a5b6sm317158e87.73.2026.12.19.03.11.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:11:53 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:11:46 +0200
Subject: [PATCH v3] regulator: qcom-lcdb: limit short-circuit restarts to
 ten per second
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
Message-Id: <20261219-lcdb-short-circuit-v3-1-68dfec635d6e@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAHFmJmsC/yXMQQqDQAxA0atI1g3olIrjVaSLTsxoRFSSsRTEu
 3dsl2/x/wHGKmzQFgcov8VkXTLutwJofC0Do/TZ4EpXV67yOFMf0MZVE5Io7ZIwxuCaOjQP8h5
 yuClH+fym3fNv28PElK4TnOcXkvygc3YAAAA=
X-Change-ID: 20261219-lcdb-short-circuit-ffb286b85c99
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2311;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=zBYYjuFBMlYzZtlqskKI5o1MaGt+JZAE1G+M0CnXHRY=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJmZyPlsehYVb6LVcsPOVpIxy9KxfJwMg5Rki9
 vJEYwNVt7KJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZmcgAKCRCLPIo+Aiko
 1VA0CACLk3Eu2IugJUnQ/+9T3cL8Gb3qKLZ77C1x7kiEKUDVEtpjLmlHDoak4cjMgdHNGvBkHPN
 aad7FthjqIvoQ7it8cCqEWDVNd/QYt2x/vfvf9d9p8iDXKV+eDG4182MBr+gDUMPECMD0POZXLd
 v7LIcMi0KuvlxHPfTwJHju9DkH1VKknbiunBNIqPRoc0QBvokOj082C7rJ1OyPXIhkhgxC+eLDF
 2nxmyu4EPBrJu+gK9k9pm2EELN9vH95uSBNcTsoZESUlFwAiArDabkgrwbMrSy2eA00ucJp8G81
 8uiXSz6mbWmZoBshyVkRITHd/1vXZLl43BMwWi5k/MllNksU
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX4y0vlP1pYiRz
 ZSawDmh2mNdDft+tkaaK9Tc6nTwJwo8E0voJAMxVUlnq9pF+lTTH70+l8ZsupfqqmS2zV00dT2C
 miO28icY6CAqYO22E1pH4jHXuVE7rJMMsIkOZOTEhPmPDsMv2EVXUFl+CwYuLmRWmMACrjMvPMe
 77zFojA9nDTF/+ksVg3a8BmjRryLf3mC16hJjwXIuPmMrjUaqwa0F4CnenZ1684XPbbBMlm4JUA
 edRTt3VFRMhcyDYXib2R5fx/33uhsjTSb/dBpM0SHEWFZhJ90TeCg5dYK1g/OVUoBmrj291Atfg
 KwMHA3sGEWipNfFhtkNaWkVpaotIDK4K94NlYp+bIkNxdnWsZTFH4v1fdaznWPVjUf59R2H2109
 IvRfT4Fg0j6eYfKvcykJWQ6wnXtWKYWSabQIY8Rx7zKt9EUHrP19VLX8aQT0l6E4GnsC40Jj32N
 Bx2zCFfqWonPngcBeug==
X-Authority-Analysis: v=2.4 cv=Crcq4X4D c=1 sm=1 tr=0 ts=6b26667c cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=UVjZIggBxWk5ew_BLvQA:9 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-GUID: 0_iipitauSgWySIUPOXbpat8h8RWCSPF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfXxIbpKi4lOJFJ
 fThr92RKPBCMIGC0pfuszELMQHUrpf5Rk08UqVy7LeOkaYki0qYUXMjY6BH+ri+a9qmwt7BnLbO
 Z3Hdc0QrVnm3TB4SUoB6lU0NzSHrJZg=
X-Proofpoint-ORIG-GUID: 0_iipitauSgWySIUPOXbpat8h8RWCSPF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190044

The short-circuit handler is meant to restart the module up to ten
times within a second and keep the outputs off after that. However the
window start is moved to the time of every fault, so the handler only
looks at the gap since the previous fault: occasional faults coming
less than a second apart, e.g. one every 0.8s, never reset the counter
and eventually turn the outputs off for good. On top of that the limit
is checked with a '>' before the counter is incremented, allowing
eleven restarts.

Start the window at the first fault only and stop at ten restarts.

Fixes: be8c26474857 ("regulator: add Qualcomm LCDB driver")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Changes in v3:
- Posted separately from the SM8150 HDK display card series (Mark)
- Start the short-circuit window at the first fault after boot too (Sashiko)
- Link to the previous version (2/7 of the SM8150 HDK display card v3):
  https://patch.msgid.link/20261217-sm8150-display-card-v3-2-19c16f1f2afe@oss.qualcomm.com
---
 drivers/regulator/qcom-lcdb-regulator.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/regulator/qcom-lcdb-regulator.c b/drivers/regulator/qcom-lcdb-regulator.c
index bb2d4ee23ad5..f8a3687da07e 100644
--- a/drivers/regulator/qcom-lcdb-regulator.c
+++ b/drivers/regulator/qcom-lcdb-regulator.c
@@ -354,16 +354,17 @@ static bool qcom_lcdb_handle_sc(struct qcom_lcdb *lcdb)
 
 	qcom_lcdb_module_disable(lcdb);
 
-	if (ktime_us_delta(ktime_get(), lcdb->sc_time) > LCDB_SC_RESET_CNT_DLY_US) {
+	if (!lcdb->sc_count ||
+	    ktime_us_delta(ktime_get(), lcdb->sc_time) > LCDB_SC_RESET_CNT_DLY_US) {
 		lcdb->sc_count = 0;
-	} else if (lcdb->sc_count > LCDB_SC_CNT_MAX) {
+		lcdb->sc_time = ktime_get();
+	} else if (lcdb->sc_count >= LCDB_SC_CNT_MAX) {
 		dev_err(lcdb->dev, "persistent short circuit, keeping the outputs off\n");
 		lcdb->sc_disabled = true;
 		return true;
 	}
 
 	lcdb->sc_count++;
-	lcdb->sc_time = ktime_get();
 
 	if (qcom_lcdb_module_enable(lcdb)) {
 		dev_err(lcdb->dev, "failed to recover from a short circuit\n");

---
base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
change-id: 20261219-lcdb-short-circuit-ffb286b85c99

Best regards,
--  
With best wishes
Dmitry

