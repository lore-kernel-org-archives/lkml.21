Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798465907;
	b=Rpopdl5n+NXta8xY8X/ROLdroRWmG7aVOLZNQll3lPdQighGIfw5Y62wjpu3o4fU8nbQ
	 zgHIuuX+bYlYZwWk6cut4XkvDUCJGYVCko02pFg1pgbz9OUe2xPLrE4SLTqtP76GrtP+p
	 8f4pla03l0U3ovbhJC3XX72akmXOksgdpD22DL/QVM53O5I72yP3J7oUKvC/WcqRtH2lb
	 f/iYcUg9sUuFcHSjxfvXJ4V40PmMWd+9M8aBLrZu5STsHSGdiyqHGYLElSvjaNs8Io3EG
	 SmVt3VFD8Bo+BYbXHDwx8areYEKBmB3APsd65ClvVNqahU/uXr+DAf0H7vxgABiP4lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798465907;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VZQWsayO7f5ePXTEVWZLLZsHh5HzsRlStnrHWB++exw=;
	b=tJDiqpWCnuE9l1mXZgdHvJjQGlj6KipZcteXNWQ+MQEpVhQyldISa/yn84Gp4uPcByi3
	 cy/ZB0QRsbWjmYm9RjsLFYawdAoBgjtyu4dEvHHxLiOWiN7bb72Iy8IbzI3J08ORcwivT
	 VXm0vbMEPD1niUkn57I4j6m0ti0opUMZYlBN/id6dAG/FBxxgJ9R0qWJmCpWqxEYXwqJD
	 qtsC+2snHu8uG7WKpgW7a1F84PjSZGl+ovNcE+wpCJzxqfy5DJZwWBXvalnR/wrEf/S5t
	 +FoT4KimTWkR6AUB4h0b2lm2zCHNZ3CpZq15Kc0kiyPZt1MZreE1nm89pMn1woMOR/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GvvpLzBR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W2qZ+0B6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0273C606A686
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:51:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0273C606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GvvpLzBR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W2qZ+0B6
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BSBpcsO2065756
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:51:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=VZQWsayO7f5
	ePXTEVWZLLZsHh5HzsRlStnrHWB++exw=; b=GvvpLzBRhCxecIKFVeCetRJAraQ
	P5WZ6ltbLmngKwdYg1vxJsfyVqbemlxjJrW9xX8A5PfgOdBCooltopkA+vF4OsFf
	cjU/DdzZg9vzbxFZA0PIp8mz3NbbtuEXxLkFP9hP+14013GkrVCQJE37tiP+N3bu
	arpbryCIQkhV26quyOwGFF5GzFHgzcsaEeBLQq8LWGqRdrYnmI/PmCpnqaqXqA+n
	nuLpw4UeGDvaoOPoA9CMrnjt6JjBtE1D3dblxOtBZVSPTZ5kOZAHikIChgvfdQw1
	MPUrQ3JrQVS2oEoKwBp1gVKyKnVjc301RXdKXy9BWZ4CPWbJLHldJKsXuEg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6v9w8vd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:51:46 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b933ce3f96so4676763a91.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 05:51:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798465906; x=1799070706; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VZQWsayO7f5ePXTEVWZLLZsHh5HzsRlStnrHWB++exw=;
        b=W2qZ+0B6qsUcaSMDipMLbq+fvn0BbxfVHQjFmVWaMvlAwK1Ll6qz9Ia5v3YmEneQmY
         ePXPiu+qwh+VNsKblqmt4Vn0FvtL7VbEVxBV1XTbjpuVjhpS3ZffHw6FrEmFjO00OQ6i
         yNjwmajJ9/4WJWbkxWduowZ00VglgghhbGAxA65S02dLfDaHoBFG6Cies10cvYL6fMmN
         wTXCS49pGfGtjZyx98okjpYrybUoc/Zi7w6bDsnfl+AHLs1szauuqX7o8Z6iDIfacLZ1
         okDOXO9PtTLZPcaxxN1SZXIWKYsUSohZoF3JI6hV2S5NOzSBczBWhAWmGhS/O2v3CkYL
         2+fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798465906; x=1799070706;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VZQWsayO7f5ePXTEVWZLLZsHh5HzsRlStnrHWB++exw=;
        b=pLxBuooTWJ2spaxF4Fbuajan7/IDv3WUYb89+bMG8yxDyrhamMuli7OWFK0Jv75MNY
         biksEqJ7VTAILaIQKhxz32yltxXq8VMtGWw124OsplxkYr5yRP+c4CnoTdIHO5tfrCSX
         oqv3nzbzO04cbP+uvVQ10TLPAVsWs/bSzDRJyPtui84uPhkiWSeD9MInpoH98zPXc+KO
         V8xVC5qLsioneaHuj+27iia98DlGHGxFafhVi72kq7uVciLNycUI++8VKaIJi5oyShqw
         G5t9VVc+3Z2R3H76pe3+RB6dOc1Lq42XqEW0Su8bzJ2v6PA5G+zE8B8tKtbt1O3kOG7d
         JjpQ==
X-Forwarded-Encrypted: i=1; AL+hErHyGu8vqjyshPW7ZhKUAsi4UNAj/qD1XMI7+QP1oo/QIScw3IUlhjihsyRvU3QJPGAPdqaj+Ayx4htD/RU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEart3Iuhm9fg9E2bzdymHUKtPoIHS/8A84RczQI4M2SP7IDT5+
	lRcUsKU+4zeqtRubvywu3uosPlv0vqyDdzuDn1PzWAnFhPf57OAa8O5jwnRmFYXjJIkXFs6AcLv
	7S0FS1H5iQP+ysTthsK9ncxRkXotEBSfLAPsddfaytB+UBEOOLawneHqBcnm06gzoRks=
X-Gm-Gg: AZFdTZdk97r5R4MyKOLtcM77BbzCwdu2xqnGFzwvmR5CowoWkEZ1noXDzO7yarAjjlk
	lyz2PZ1B2wZTmF5tGz+Y2iU+0fDXff4mMV2X4MuJaV7Eu5T7s0ma/Hzmpus/WMfPtfPqCEGm/dN
	YvyTQpyynBO14Jy1rBBF2cs9LYSSEKHzjJqxtkCWaSJjo8ai7G6W0B6dgH2NANk8lOVJdMUIjsw
	C4sZz/hVM3nHKhbMzpSwvCL/DXtDkYiKlrsGWaZ7EM9NWkCh75QG81hEhrlHnV7h/alU2/skc9C
	1Jsdr2a7tQHQtR/s1XUwfEU//Nw6Npo0eiPj02Vic5AqP1vqkPcNxhhrhq251vjQ5xPhfY/tg85
	vsgv3LtFefOtymGm8KuUbDA+1aPFIjGxdDkHhmOC3Mt92G0IWKrJA18VJykwSEgxb9z743M0vzO
	a+DJ9DZDb5jiEti1c=
X-Received: by 2002:a17:90b:3851:b0:3bb:884c:a563 with SMTP id 98e67ed59e1d1-3bbbaeb4882mr16118131a91.1.1798465905610;
        Mon, 28 Dec 2026 05:51:45 -0800 (PST)
X-Received: by 2002:a17:90b:3851:b0:3bb:884c:a563 with SMTP id 98e67ed59e1d1-3bbbaeb4882mr16118100a91.1.1798465905069;
        Mon, 28 Dec 2026 05:51:45 -0800 (PST)
Received: from hu-faisalh-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc919094a3sm5919130a91.2.2026.12.28.05.51.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:51:44 -0800 (PST)
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
To: Thinh.Nguyen@synopsys.com, gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        krishna.kurapati@oss.qualcomm.com, peter.chen@oss.qualcomm.com,
        krzysztof.kozlowski@oss.qualcomm.com, robh@kernel.org,
        conor+dt@kernel.org, krzk+dt@kernel.org, p.zabel@pengutronix.de,
        wesley.cheng@oss.qualcomm.com,
        Sriram Dash <sriram.dash@oss.qualcomm.com>
Subject: [PATCH v7 4/6] usb: dwc3: qcom: Restore VBUS override after system resume
Date: Mon, 28 Dec 2026 19:21:13 +0530
Message-Id: <20261228135115.2721732-5-faisal.hassan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261228135115.2721732-1-faisal.hassan@oss.qualcomm.com>
References: <20261228135115.2721732-1-faisal.hassan@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=BKgmP1QG c=1 sm=1 tr=0 ts=6b326972 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=RQiSzOUphahMK7gFWXwA:9 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: TYWeZnRaV0miISJUEBRzfIO7w10PTR4B
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA1NCBTYWx0ZWRfXxGCJl2yUvXpA
 kjmFIj6u2UEWZr0/LIVCbVQ8r849a5bfKxUJ8BqisC89GWvr8IRt+BBz+HkeQT92qITfqMaTdRf
 kTBsTvuuSUdQVX4T6jrdy2NT4s8yK2Cj/TtmVjCrwdB3hv6VAS1ary2gH/c2m3/fV1JPzVaJk52
 ebkDfR8AoOWDLmfd/8E6RHmfVoFvG0KlGV8JrDzhI3OdgdgmKiaWIB46UB6yfEZfMe8EMWFaVZg
 rhYre0xAPJDWUF/j0smEKkc68y7GXIXYueuCHEg3GOJ5A6UJICvXR6tFJyWBfKocQzE/xmd4rQr
 PWHwu1GZdKdDBbtxiO+R6FqTXEJbHYHoJ0jtgygSj8YoUrh44uX0oXjJn0jeuwRHIQ6lROC2UmI
 hSqBR73CrUts3cmPWs3TdwTOpcrKlUkpnTQdxp6Jn6a4vnUsO25faqyRiSYCy4OgiYjKehFz8/1
 /TTq5PjowPjo0k8cP2g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA1NCBTYWx0ZWRfX+nvAzVnwYxNC
 /M7iX8u10gzDI6ZMGiawX3Kt1kB25oKIUevmPQuTE88um+dRnVPr8Uw5Ay0v3U6fP8U3oWjmgdL
 n9KyzWPJAVLxZfdLhF4DxTk9Xr804Tc=
X-Proofpoint-GUID: TYWeZnRaV0miISJUEBRzfIO7w10PTR4B
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0 suspectscore=0
 clxscore=1015 malwarescore=0 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280054

The controller reset on system resume returns the Qscratch registers to
their power-on defaults, which clears the VBUS valid override that was
set up for device mode. Until the gadget is started again, the PHYs no
longer see VBUS as valid while the role is still device.

Restore the override right after the reset so that Qscratch matches the
current role again before the core is reinitialized. Do it only when
the override is wanted for device mode: the role is device, the core is
not built host-only, and either dr_mode is "peripheral" or a
usb-role-switch owns the role. In host mode, or with no role set, it
stays off. Put the condition in a helper, which a later patch also uses
at probe.

Co-developed-by: Sriram Dash <sriram.dash@oss.qualcomm.com>
Signed-off-by: Sriram Dash <sriram.dash@oss.qualcomm.com>
Signed-off-by: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
---
 drivers/usb/dwc3/dwc3-qcom.c | 29 ++++++++++++++++++++++++++++-
 1 file changed, 28 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/dwc3/dwc3-qcom.c b/drivers/usb/dwc3/dwc3-qcom.c
index e310d6c9a3a4..a3437d44299d 100644
--- a/drivers/usb/dwc3/dwc3-qcom.c
+++ b/drivers/usb/dwc3/dwc3-qcom.c
@@ -140,6 +140,26 @@ static void dwc3_qcom_vbus_override_enable(struct dwc3_qcom *qcom, bool enable)
 	}
 }
 
+/*
+ * Whether the VBUS valid override is to be forced on while this driver
+ * owns the role. In OTG mode only do so when a role switch owns the role.
+ * Roles set by other sources (e.g. extcon) are not tracked here, as the
+ * initial state is applied by the core without notifying this driver. Never
+ * do so when the core is built host-only.
+ */
+static bool dwc3_qcom_vbus_override_wanted(struct dwc3_qcom *qcom)
+{
+	if (IS_ENABLED(CONFIG_USB_DWC3_HOST))
+		return false;
+
+	if (READ_ONCE(qcom->current_role) != USB_ROLE_DEVICE)
+		return false;
+
+	return qcom->mode == USB_DR_MODE_PERIPHERAL ||
+	       (IS_ENABLED(CONFIG_USB_ROLE_SWITCH) &&
+		device_property_read_bool(qcom->dev, "usb-role-switch"));
+}
+
 static int dwc3_qcom_interconnect_enable(struct dwc3_qcom *qcom)
 {
 	int ret;
@@ -498,6 +518,13 @@ static int dwc3_qcom_resume(struct dwc3_qcom *qcom, pm_message_t msg)
 				  PWR_EVNT_LPM_IN_L2_MASK | PWR_EVNT_LPM_OUT_L2_MASK);
 	}
 
+	/*
+	 * The reset above returned Qscratch to its power-on defaults, so
+	 * restore the VBUS valid override set up for device mode.
+	 */
+	if (qcom->state_lost && dwc3_qcom_vbus_override_wanted(qcom))
+		dwc3_qcom_vbus_override_enable(qcom, true);
+
 	qcom->state_lost = false;
 	qcom->is_suspended = false;
 
@@ -717,7 +744,7 @@ static void dwc3_qcom_set_role_notifier(struct dwc3 *dwc, enum usb_role next_rol
 	pm_runtime_put_sync(qcom->dev);
 
 	/* Role changes are serialized by dwc->mutex in drd_work */
-	qcom->current_role = next_role;
+	WRITE_ONCE(qcom->current_role, next_role);
 }
 
 static void dwc3_qcom_run_stop_notifier(struct dwc3 *dwc, bool is_on)
-- 
2.34.1

