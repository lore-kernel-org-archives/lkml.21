Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816678;
	b=02crb5cdRHojyRQQIyT2uMhj1Ck6wKzmt+FX+nn59CzA6MS+evp9+z/rhkBDw84rcJen
	 XKEIXwx/V+X1cc2OL8IkAOIhBDC0f7rWB/ZorvPWwX8D4zEEzOxF3XKZJidfKrtIiK5U9
	 eWMJ4ATYTc3MaQbyqfMGEqr319TGuwWQTRlTE5kxz7+OPxpe9EyP1CIUVN11KXVJOuiHH
	 j/veO1siNgnD0GgsQffB7xDT9Z9lNrRCBsFTCBNprc8XeLmPISwXRbQn7uJeLtITQor1g
	 hklZysFR3ntzia3nvPKTTY9XNKSaDfhvqUqvNGX5nSqGImmjQXjVVRguJuL8gG0lROg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816678;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0GSAOHgUtYRBTJx8UYzF7hnBHuuHH2zm0UUPqSUKyms=;
	b=RDLjzAkcPX3UOY6QrIMxCk20O29cVmdJUVbYSrlECGfszALZlRhlbYBWxRxfknCOJ0Ar
	 pMrHRsLVRsLC6r5uKZcf1W5EiNrcriVDwLISfcS/DTjmoHt7gH7rnfUXyGJ73q4dLDY0f
	 vuk+qrTazemVvfiCAeIe8vc+QF3257Vazks8zflIkFw+pwl7oY8WPTHP+Kft4nejqRVQ7
	 pq0252K3n1nze25SUwrtHQMBq3uvdoOYPUPis79QgpxgosRUMmrdc4LqzgLNJpzINz7am
	 oZaJ38/VBajWcVuMwdTI1Bg7GDHhlMYN7oWkkheF94cQH0jZw9GRDy42zJZvtIO4fwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HoAo3r0b;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fp9wGXzm;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8CB5606A338
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 11:44:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8CB5606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HoAo3r0b;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fp9wGXzm
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASkGk3088312
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 11:44:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0GSAOHgUtYRBTJx8UYzF7hnBHuuHH2zm0UUPqSUKyms=; b=HoAo3r0b+o+3uIZI
	sfAbxEVFVLqLBGtOkU4i55q4h28pfMk8ijYT8o8Hu/J0e8UGQ5tty90hrccK/X1O
	GaRcdH4H28xmrZ3VUaEYm8OLrxzIaYT10zD5EYAh8UesypiMm0KHmm/VDbIJMIAD
	oq/WS6AmrD3QDboEMWx+oYEnpBkp6NSpPLL+zDAR5CVMxcoB/ghPasKKTrag1wtW
	zNOJmHCY5/Z+wTeFD8Whi2mhW5e8NPeKiucHGWzdk51hYbXdwXx53tHTcWDAAVmS
	tk51da1EF3aJWRhOwFBWOy9LDMDCWoRPoyC6QRTkcuMrBwSEGY2NV82Pi+QxTYLI
	Szb5Mw==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf173s9jk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 11:44:36 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-99b8fbf29a9so144017241.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 03:44:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796816676; x=1797421476; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0GSAOHgUtYRBTJx8UYzF7hnBHuuHH2zm0UUPqSUKyms=;
        b=fp9wGXzmVv6JQcCKGbJ25GzoHDYU0hMgkxETVmJo5IXL1oqnhjWwvizuaCwT0KuXV5
         8fwAMlJ7SixHOPO6DaROPzMUlrTTLOwEegUsy+5Le6og+Fq0G5c9/bH5+0eI1R4QfyZj
         n3OO+3i+5y5yApEyvSchFEBgykZBXIgyjAz/6JbX+2DNX2NzSWaPNEL0x9dcEjz/798S
         M30tilWA4PAeONCdNv2JmpjsYgUGr559ULX22PuWfiAA6P7wb7CcdxG/A3ELWMV4r0PS
         JviNUY2NSu+oZbJhsALV71+69eaSdSBi5l044gOLcZhIv+rkeGT0AHnp51MTXWfoZFYe
         0K/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816676; x=1797421476;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0GSAOHgUtYRBTJx8UYzF7hnBHuuHH2zm0UUPqSUKyms=;
        b=DElCxVQG6tgynMDn84d4eZ4m65CB8WFgT47UEgXz4Pl1153mtHoyYdKLqEq8T/A9Z0
         RfTFmzWxhaimdVPKUKiZBPc9O5cJL6AJCcvw6r7RB7B0+AfWw4MmfvXKY95uLEX1JE/p
         fj5TLFjlwAN9rfhj9cTISboWhWvBdtleUNwq8kJBpOheHa+NMag9yNO8rEdo1ObcQIM7
         XSt8QVXUwtevMFdmULS5WVRrI2TKGJHuSbeIv8ZCTJC9K033HBuGxscI78l4MmI0Ja34
         9+m/gJg8LmdS03u/TnN8IT9kSHnzBYe9eoIKepYEHreXoVOgnJfZ0jNSMz4wsQAYt5MH
         nODA==
X-Forwarded-Encrypted: i=1; AL+hErF5cREKoyG9+MWBeTr4ZQMnL511BTfC3lOQYN4/dVx5ks1klYsLJNJJelVsYhlNFWE2GKhJCbX4kFmcR1w=@vger.kernel.org
X-Gm-Message-State: AB4q+uH20bX0Z87iyJQPldKVwABIzgzancyjFRnd5Bil+9RylEnhhg2B
	G2qSAcjUxta8RdPPvM7d80WGXdB6gmhj/sCx8AGXjA5RgU+G2Q2N99A2WeP20wqBGKpfK1Y2878
	giHHzKzWuuludViTe52W13R74kcMvOuF4cvgU7oVfF+4QQW6DajgXAnuPfxnzmGelzmA=
X-Gm-Gg: AZFdTZcmCSMmmYj4JbZMMwPGKEMBHjYgeldJaf/w9gnjz87LdZzVxoxzZuIFpweGaEG
	2/l1B+igAcgAzQHN/ArDKKWrsOcNyWbbPGmQYZm9HXTv66mYkWPQ/4wYiIJ6NnPGUcuWYLCxLyh
	d5SttUV+FS/n1cDGpk5Ehsq3Kh/wHredrHjCVgAjj+a+gC76r4HJTsCWOtDwboXvD6HH1NoGecQ
	51Ck6boohfgyoiDEPK/CbZU4VD70XrmxHPiyZmL95V0Fg2is7q68YhSNvH1J00kbJeeGb/MBivI
	3cxC9L1w+ei+ZaqnVWpmjddJc0pb0jMf3EZNVhe2dpdVPWcWm3GTJ9yrccwtGmqNcteIt4kT8gc
	VXqwoRJDXveR5LjclUSurKGcKzsycCKMWP+ghfN+7WSXI/x0OI3U1Qgo=
X-Received: by 2002:a05:6102:3f16:b0:7cc:1ace:fd06 with SMTP id ada2fe7eead31-7db48fd3b1bmr688463137.20.1796816675667;
        Wed, 09 Dec 2026 03:44:35 -0800 (PST)
X-Received: by 2002:a05:6102:3f16:b0:7cc:1ace:fd06 with SMTP id ada2fe7eead31-7db48fd3b1bmr688454137.20.1796816675045;
        Wed, 09 Dec 2026 03:44:35 -0800 (PST)
Received: from [127.0.1.1] ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298aa84fsm5721920f8f.45.2026.12.09.03.44.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:44:34 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 13:44:22 +0200
Subject: [PATCH 3/3] phy: qcom: qmp-combo: Defer mode switches while DP is
 powered on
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
Message-Id: <20261209-phy-qcom-qmp-combo-orientation-mode-with-dp-v1-3-b2df06ac46f1@oss.qualcomm.com>
References: <20261209-phy-qcom-qmp-combo-orientation-mode-with-dp-v1-0-b2df06ac46f1@oss.qualcomm.com>
In-Reply-To: <20261209-phy-qcom-qmp-combo-orientation-mode-with-dp-v1-0-b2df06ac46f1@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Johan Hovold <johan+linaro@kernel.org>,
        Bjorn Andersson <quic_bjorande@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=4228;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=PknPr7c60Ca2Pux1M/yYwO/6ZCyFwc7O2rxM5M4DFMY=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrGT8atdcUDN0H2gKDqKPP85CdeI+BZiXRgWHT1
 mjB36lGOPOJAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCaxk/GgAKCRAbX0TJAJUV
 VntDEAC1uV2TsYue27ypDIPIDdTIucnamHKo8FjwCXH9OIydXUb8zmpNW00URFHzCKRB1Wb0uvN
 3Icz49BxzYrsT8N1deFZTIr1/XESOvHQq3BsLOqyDqOwfdAEKnp8UNSLk9tnBUW1cS6zjXpdxX8
 dzskaSnkGIe0H5hBQeqzenLijqBPSm64JF6IVnuPGYx0QHwAkJgw+N3cRFTwXM7FYK720s15S8n
 exGM4i56aAEQ/3Keg1g7ZaLRjIJy+hqOdcJkfnhCZI/e1BT+mIG9FVyAKAjgf4BicOi4/q6HQh1
 2wLmYL2I4nzXfqB7n7F3V2vMqrQ+R0+ciy/aoaKtFAMyAawTlSIUyl6R17Zs2z4Z+Q0++kXLZWV
 lhDcSsLmtdJyfV6RHzXCW3v7+ZH0xzSb15N+24tQ0b055wRPH3D4ulni9p007H/jVn1Sfm9knDR
 fMaCacosS5k0h9+EdTqcNXIgSEaACIz5A3dWR0QzDAJaTDBhvPmZy0oKLB/m/fL74n5gkj+ntcV
 zUL28vHhBkDhdZJ9/HbI/Za4xqIrcEbik1gIE6KuRDiiDAm9m7eKkAV6TOKD0SarcieiM8jujzp
 a4vFRCU6lKcUaOJyNQ412rQSbV+U+UyyPt8XpFJSh6jzusfk8HkrKwoMsgV38U2fyWVbMAJi6om
 YhI2/HPYYPWIMhA==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Proofpoint-GUID: 09yb_weyaVgkkbtg-MGLNJDSb2jFIApb
X-Authority-Analysis: v=2.4 cv=Ut72pOwB c=1 sm=1 tr=0 ts=6b193f24 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=7oRZy31-tUYBJ0RT_GYA:9 a=QEXdDO2ut3YA:10
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0MyBTYWx0ZWRfX5ULz0l3uVpIG
 2k3wv2Lo6vzoZRc2ndcGeEAxLtXPr0f82SMPoHSR5OAguUrDPI4xDjrKeHTR81nmYjx2pw3LCo8
 7mkklizpNgLJQJSsJo9LhNby/KEKGLM=
X-Proofpoint-ORIG-GUID: 09yb_weyaVgkkbtg-MGLNJDSb2jFIApb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0MyBTYWx0ZWRfX6f3rNi6H44Yg
 I3xsC3Fd/kj7EX3KyikhecOstYBLqaN007ZBxEtFq9FCVlUHqIlGIG0T7cmAmXRRwDSPH7R3POS
 3QEJRUlvA0XyAq24Y/GFB2CMyU18uZEkeLRmMaJxNIfz3S6wQqFh6S6C0Vvt1Kxc+yia5A+uXZ9
 I4I1Rh0DufbxRKNaYLYbUwXullM0cM16UimF5U8bm9Z5ljSFfc7yX+Hpzkz/sv5vfs7P+rAFjoL
 y68QoW91B9NKSSwfFMFUTJRw0uQS0NM6G07hJCGXOU0WvPZ0T50goNCs32MdBsCPBG3NjMmRJba
 K4cxD4qvmzDlsWgBFOwWo1XkoPwIkeur2tPAQokxCUJnIgZewXtSjdLeL3sPXhk21LEJ7z36hFv
 D6Zx4QUozxFnx3qHpvXMTSjf5tPu0P+0Q1njKb3zKH6pvigd3BsAM+pUuE5jHMc3OJZZH3RRf1o
 aFmk/THNeZv+eLteJqg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 bulkscore=0 spamscore=0
 malwarescore=0 adultscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090043

qmp_combo_typec_mux_set() refuses to switch the QMPPHY mode while the DP
PHY is powered on, but the request is simply dropped. Nothing applies it
once DP gets powered off, so the PHY stays in the mode of the previous
partner.

This happens when a USB-C DP sink is unplugged: the altmode notification
leaving DP mode usually arrives before the DP controller has processed
the HPD low and powered its PHY off. When something gets plugged back in
the PHY is still in the old mode, and if the next notification asks for
that same mode, the switch is skipped altogether as nothing changed.

Remember the requested mode, like it is already done for orientation
changes, and apply both in a single reconfiguration from
qmp_combo_dp_power_off(). Drop the pending mode if the PHY is switched
back to its current mode before that.

Fixes: 896277138c13 ("phy: qcom: qmp-combo: register a typec mux to change the QMPPHY_MODE")
Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 34 ++++++++++++++++++++++++-------
 1 file changed, 27 insertions(+), 7 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index 745d2c9810cf..956157cbe387 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -2656,6 +2656,8 @@ struct qmp_combo {
 
 	/* Requested while DP was powered on, applied when it is powered off */
 	enum typec_orientation pending_orientation;
+	bool mode_change_pending;
+	enum qmpphy_mode pending_mode;
 };
 
 static void qmp_v3_dp_aux_init(struct qmp_combo *qmp);
@@ -4330,19 +4332,27 @@ static int qmp_combo_dp_power_off(struct phy *phy)
 	qmp->dp_powered_on = false;
 
 	/*
-	 * Apply an orientation change that came in while DP was running,
-	 * unless the PHY got switched to USB4 meanwhile, which has no
-	 * orientation handling and must not be reset under the USB4 router.
+	 * Apply the orientation and mode changes that came in while DP was
+	 * running, with a single PHY reconfiguration. Drop them if the PHY got
+	 * switched to USB4 meanwhile: there is no orientation handling in USB4
+	 * mode and the PHY must not be reset under the USB4 router.
 	 */
-	if (qmp->pending_orientation != TYPEC_ORIENTATION_NONE) {
+	if (qmp->pending_orientation != TYPEC_ORIENTATION_NONE ||
+	    qmp->mode_change_pending) {
+		enum qmpphy_mode mode = qmp->qmpphy_mode;
+
 		if (!qmp->usb4_init_count) {
-			qmp->orientation = qmp->pending_orientation;
+			if (qmp->pending_orientation != TYPEC_ORIENTATION_NONE)
+				qmp->orientation = qmp->pending_orientation;
+			if (qmp->mode_change_pending)
+				mode = qmp->pending_mode;
 
 			if (qmp->init_count)
-				qmp_combo_reconfigure_phy(qmp, qmp->qmpphy_mode);
+				qmp_combo_reconfigure_phy(qmp, mode);
 		}
 
 		qmp->pending_orientation = TYPEC_ORIENTATION_NONE;
+		qmp->mode_change_pending = false;
 	}
 
 	mutex_unlock(&qmp->phy_mutex);
@@ -5206,12 +5216,21 @@ static int qmp_combo_typec_mux_set(struct typec_mux_dev *mux, struct typec_mux_s
 	}
 
 	if (new_mode == qmp->qmpphy_mode) {
+		/* Switched back before a deferred change got applied */
+		qmp->mode_change_pending = false;
 		dev_dbg(qmp->dev, "typec_mux_set: same qmpphy mode, bail out\n");
 		return 0;
 	}
 
+	/*
+	 * Don't pull the lanes from under a running DP link. Remember the new
+	 * mode and apply it once the DP PHY is powered off.
+	 */
 	if (qmp->qmpphy_mode != QMPPHY_MODE_USB3_ONLY && qmp->dp_powered_on) {
-		dev_dbg(qmp->dev, "typec_mux_set: DP PHY is still in use, delaying switch\n");
+		dev_dbg(qmp->dev, "typec_mux_set: DP PHY is still in use, deferring mode %d\n",
+			new_mode);
+		qmp->pending_mode = new_mode;
+		qmp->mode_change_pending = true;
 		return 0;
 	}
 
@@ -5223,6 +5242,7 @@ static int qmp_combo_typec_mux_set(struct typec_mux_dev *mux, struct typec_mux_s
 		qmp->orientation = qmp->pending_orientation;
 		qmp->pending_orientation = TYPEC_ORIENTATION_NONE;
 	}
+	qmp->mode_change_pending = false;
 
 	/* The mux still receives Type-C events, even if all PHYs are uninitialized */
 	if (!qmp->init_count)

-- 
2.54.0

