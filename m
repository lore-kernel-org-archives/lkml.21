Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798012768;
	b=BeKb3WO9H/nTC+lU3vGgdI7wW0i/c9Tq21v9pXm1+6njhRL+KFiT3GHrkVQHof7KJszK
	 RJsw3lua578HHpuG8c+aNFrVjCB3fyOcEpA+gATsPuuPQtOyVKIlW/uw1WRYlmhI3dJr4
	 Fgb7xQdBSid45S8zfHTklnmn1bIitfxyCShNGoICIqYrYBc09LRO2U4Vobacx745nxP94
	 WvFIHSziImaatdchDpQE95ttBizt52Up33N52dwM2lfk7RnTqS/hrljXR9DDSr+0ZKaMg
	 B2qJ49lPKVJU+cpWmk3XtYlFl8ZpO8Dsz7cnqv/inlxGOaI0YGqeLfA3N0wmHVnL+Xw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012768;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=wFYXbxsJUsHm9Xik/RZqpUauBMq6pDf9Er1q5JfFZ9c=;
	b=veKjjtVUXp6y12tMZ5LEuZ9QtoUxuA9yV/6v0LUqlbrLIKzShhKAQNcOm6jA7q5L1nMj
	 4Yty4lbzJ3sboHr2YDO+fE9aeWComHPhniXjUaCugSwSU3SAWGfMYnEuMluTkR78mOuds
	 3CG74wS6Ehqz4u0nJ0GKg0Sjgarxk3egnRLdAMZo3Y0ClQA0D/Mu6u2x98SVDCFQD/3I5
	 HWirvHowRHGIlmMvffiqpvYw+0X8oIbVxgYuHKDN7bOh9tOB3E+/Iztlsht2t3pHOeyM7
	 za5LxkW+/kO87eNTrv+NdOIu4FKmOLnjBtCTPLWR3FUayihDt6SGOgqaVQv6jrU3FVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AuPv2HrK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D50F0606A685
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 07:59:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D50F0606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AuPv2HrK
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6d3b66201ceso1097403a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 23:59:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798012766; cv=none;
        d=google.com; s=arc-20260327;
        b=XKKguA7ZmDet4MOivviyPwkv5/2EqhQH543JMMeEOOLQOZK44wcMkf4vdTwoyRo8tS
         9YJ2adHrwO3diuZwS2Mw9SsCEX8IHzF+nxrLziAZEdBwa3FtMBEIosypIzIU3vDVBZ3m
         s7WyygIDJJjkEoECJF6p00oG9wISDrRb8Wxo8X/LPQr4YslzATnXqRZbgobz7fMQ+rk8
         mYwFrTUj8s3bA7ugr5ecqTJ/I4+A1T0hUK7BcONpp6D4ha425Dcn4sAA/UB93tCwj14f
         3B0olpEro7Z+yRL4c0p3uMkv7hDMOOSB5y5MDBZcxUZ3y7Gequ98b2FemyBKmYPofYs+
         fhRw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=wFYXbxsJUsHm9Xik/RZqpUauBMq6pDf9Er1q5JfFZ9c=;
        fh=ynWVBkgYT2t0hk1Vi8vYP8wWS+T0aAgKTo+XeaRzGpw=;
        b=TwcY64LlYseItrwqb6rRBpWVDz91X0XLMsU+mL95qXnwlPrfGiWD0eAHY6tKJyA7Ha
         fi6FB0EpZ/Uvq5JwspyEJn9bpz+uXwH+/lotEm/Sdt5R18ugLA+j4plewiYC1ipuj7Nu
         xdyA4JhtjJzq+s6SN/NvTBeqvgxrksVi9V65eiFE+gVdA4cf6m9NyrgdDUkqJq9aZ4gw
         5/ISSZ3xPKzNO6qIp419nxPi70HOclNu72UaGuUM2TpIZoY/lj6gVy5EkaY5H++qPLAT
         /mbmRubbumF+OhegpcRV2wvp/B3XQNybON7fWDMJml1ty56ggBkFVHgzCYhOr0+AI33M
         7/Ew==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798012766; x=1798617566; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wFYXbxsJUsHm9Xik/RZqpUauBMq6pDf9Er1q5JfFZ9c=;
        b=AuPv2HrKVe1ecZCJO2ebcm/rdOqZ70rVLnbN52HAIQsu5Aw7Q6GncbGCS6ZzD2MfpN
         3MFS5/uqB0SMoiznMmLjuYcn7QoxXBpYo1DzUrM76zIzzI5M64PHWmyqtnMUTdyYz9jw
         mza5MucYRZS0a5cF5Tl+8XOR5Vig4od7O4qyOA10fM4E/7CXiYds3AOwyaHL8+YwHCzD
         +kDiDGIO3vVYfOon8ZMg5wkM1BVxweiFUv+qWGz1CuN+flVvoJ2e/cb09b+S2neghB/u
         lgUsJ48rnNnPuskRPvuDitNSz4EDYwm15MfwBE3XK3yx6nQ5AeODRRy2LTU0Yjm95gXZ
         ZX5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798012766; x=1798617566;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wFYXbxsJUsHm9Xik/RZqpUauBMq6pDf9Er1q5JfFZ9c=;
        b=0v4IqYvjxL3Ky7WMceNRGFo9DzlnKx3mPr+M6kUwQJyQLH6OAxkDqkg+/vfwq/fPDY
         3V5s+YTDPz5i7kFJDk1XBmikw7+SfeFOhAiEbocqc+TOBwRPz541By2nbzQ5zqpIgiSk
         RheHM9EFpXWUKoj/ecoHKdZUiwd9ko97cpzgmO5TgnU/oKxIHNCXAkUES7XW4lnIRriy
         CNMmMhrH7AkODgIyaiYeUVK0iEj4r1Q2X9Fga1ABbR7q5nPE52p0oXhfGimTDeTC8YOl
         5Qu8ublurQMkP0fv1Eq+UZRbbqZOaxKTxARqUfuHW/trlmeVQm9wEtlETLy7jh3wHQZh
         fj+A==
X-Forwarded-Encrypted: i=1; AL+hErGQt6Y+MhZospbDjo8x4hhfdLWkBtf50XFZEVEV1NzVEciUF3vEDHeWT1XhxQXugrwjkNc6wwgvonMwjcM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGGLn+B4K1tQVRFXSOb/Fo7cgoIqZxTjJnCZVPNtwUIdf6byYEs
	NqCoXXHcouaL5sfsbjDkHXsarqqq/Ou8mJjnUmZkv6PbuC7+4o9xDf+bDSSEwYv1nA/zZqQGx4B
	uNSbxowOKtd7no3y4J2kY/LWrOcbX2HU=
X-Gm-Gg: AZFdTZeWbMsE2BWIea9Ow2ESRMYtHrzPBOl0qJBtIHctqyectB0tisV+p9p3EmYIfXg
	JlW3Nbwd8v/QbloswE1zZtlsOSkn2KSHuLn8REC7guQ6FiX3+DR06EnGiRkevE4TQDcA4XJY0Ad
	uLOD8/9LkCOqB8cyRJUbLFFIJezYQ9BN1fk4pPmZwc/cPM28Wliyoo0oRE/oxmIVOIMa34rpSGu
	+1u3cp4x96ihsG3A+qqw56BQzATVT7+kKu8XvdXDlhVHErS+nwdkgV9B0whCFNGMUVEyzUuf4KA
	le0VGEE4NTz+Gj3ZNjF8kVKyuDIg4inGxx5waqRsjBP36ihl/BwPr3I7Hdp0IPh+Uv4/PEwMZHm
	jd+SnIaXNR8n8azm9sMb0kQdvonXbAE4z1z27z1lbWN786jzWhOVDJv2/BjgCtT+tk3SSCpt5uR
	hj5a+tmiBIkr5Kd7GVCsCuNBl/YZHMLyHlAfDhhCbJcWG7gKnu1b+0BzkWBV0n1M4J5pEVv1bHJ
	QhlJjEdzdZVhOVKqImGxPI7iQQRXbLBrdTLC5Xiq4zOxxsahoPRPM9J/d8sZxJimetJwfEcdrdT
	8j5wa51ZudSeakHhQ8+J5+V1yTw=
X-Received: by 2002:a05:6402:254d:b0:6d4:6572:501 with SMTP id
 4fb4d7f45d1cf-6d465814b84mr870136a12.39.1798012765768; Tue, 22 Dec 2026
 23:59:25 -0800 (PST)
Received: from 407408718192 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 23 Dec 2026 16:59:25 +0900
From: Coldboot48 <fpestudios48@gmail.com>
In-Reply-To: <CAKtGcbngxnS2k73hFMZHUgFivpVanCuvx8+680tQrdMogqEkCQ@mail.gmail.com>
References: <CAKtGcbngxnS2k73hFMZHUgFivpVanCuvx8+680tQrdMogqEkCQ@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 16:59:25 +0900
X-Gm-Features: Aa3M54q6HZp1T2NTw_iV0Y3DoH0Cwu-8PSO2wSqIu39dNkwRWM0ZezV3NW5ZwJU
Message-ID: <CAKtGcbkZoZP6sDfHC0ehctmyQjCBgpDBCB_0_K18O+B=dVHRDQ@mail.gmail.com>
Subject: [PATCH v3 2/2] power: supply: qcom_battmgr: add OPLUS OTG VBUS quirk
To: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Sebastian Reichel <sre@kernel.org>
Cc: Aditya Choudhury <mail@inferno0230.in>, Abel Vesa <abelvesa@kernel.org>, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

OnePlus/OPLUS SM8550 charger firmware requires the AP to set vendor USB
properties 17 (OTG AP enable) and 24 (VBUS regulator enable) before OTG
host mode works. Add a quirk selected by the board-specific
"oneplus,salami-pmic-glink" compatible that sends property 17 when the
service comes up, tracks BC_OTG_ENABLE/DISABLE notifications and replays
the last requested VBUS state after service_up, so an early notification
is not lost. Use READ_ONCE/WRITE_ONCE for the shared state.

Signed-off-by: Coldboot48 <fpestudios48@gmail.com>
---
 drivers/power/supply/qcom_battmgr.c | 80 ++++++++++++++++++++++++++++-
 1 file changed, 78 insertions(+), 2 deletions(-)

diff --git a/drivers/power/supply/qcom_battmgr.c
b/drivers/power/supply/qcom_battmgr.c
index 9015e73..19092f8 100644
--- a/drivers/power/supply/qcom_battmgr.c
+++ b/drivers/power/supply/qcom_battmgr.c
@@ -89,6 +89,17 @@ enum qcom_battmgr_variant {
 #define USB_MOISTURE_DET_STS		9
 #define USB_TEMP			10

+/*
+ * OnePlus/OPLUS SM8550 charger firmware expects these vendor USB properties
+ * before OTG host mode (VBUS output) can work.
+ */
+#define USB_OTG_AP_ENABLE		17
+#define USB_OTG_VBUS_REGULATOR_ENABLE	24
+
+/* OPLUS charger notifications (values from oplus_battery_sm8550.h). */
+#define NOTIF_OTG_ENABLE		0x50
+#define NOTIF_OTG_DISABLE		0x51
+
 #define BATTMGR_WLS_PROPERTY_GET	0x34
 #define BATTMGR_WLS_PROPERTY_SET	0x35
 #define WLS_ONLINE			0
@@ -336,6 +347,11 @@ struct qcom_battmgr {

 	struct work_struct enable_work;

+	/* OPLUS OTG VBUS state requested by the charger firmware (BC_OTG_*). */
+	struct work_struct otg_work;
+	bool otg_enable;
+	bool oplus_otg;
+
 	/*
 	 * @lock is used to prevent concurrent power supply requests to the
 	 * firmware, as it then stops responding.
@@ -1333,6 +1349,14 @@ static void qcom_battmgr_notification(struct
qcom_battmgr *battmgr,
 	case NOTIF_WLS_PROPERTY:
 		power_supply_changed(battmgr->wls_psy);
 		break;
+	case NOTIF_OTG_ENABLE:
+		WRITE_ONCE(battmgr->otg_enable, true);
+		schedule_work(&battmgr->otg_work);
+		break;
+	case NOTIF_OTG_DISABLE:
+		WRITE_ONCE(battmgr->otg_enable, false);
+		schedule_work(&battmgr->otg_work);
+		break;
 	default:
 		dev_err(battmgr->dev, "unknown notification: %#x\n", notification);
 		break;
@@ -1739,6 +1763,25 @@ static void qcom_battmgr_callback(const void
*data, size_t len, void *priv)
 		qcom_battmgr_sm8350_callback(battmgr, data, len);
 }

+static void qcom_battmgr_otg_worker(struct work_struct *work)
+{
+	struct qcom_battmgr *battmgr = container_of(work, struct
qcom_battmgr, otg_work);
+	bool enable = READ_ONCE(battmgr->otg_enable);
+	int ret;
+
+	if (!battmgr->oplus_otg || !READ_ONCE(battmgr->service_up))
+		return;
+
+	mutex_lock(&battmgr->lock);
+	ret = qcom_battmgr_request_property(battmgr, BATTMGR_USB_PROPERTY_SET,
+					    USB_OTG_VBUS_REGULATOR_ENABLE,
+					    enable ? 1 : 0);
+	mutex_unlock(&battmgr->lock);
+	if (ret)
+		dev_warn(battmgr->dev, "failed to %s OTG VBUS: %d\n",
+			 enable ? "enable" : "disable", ret);
+}
+
 static void qcom_battmgr_enable_worker(struct work_struct *work)
 {
 	struct qcom_battmgr *battmgr = container_of(work, struct
qcom_battmgr, enable_work);
@@ -1754,6 +1797,31 @@ static void qcom_battmgr_enable_worker(struct
work_struct *work)
 	mutex_unlock(&battmgr->lock);
 	if (ret)
 		dev_err(battmgr->dev, "failed to request power notifications\n");
+
+	if (battmgr->oplus_otg) {
+		/*
+		 * OPLUS firmware requires the AP-side OTG enable property before
+		 * it reports an attached OTG adapter through UCSI.
+		 */
+		mutex_lock(&battmgr->lock);
+		ret = qcom_battmgr_request_property(battmgr, BATTMGR_USB_PROPERTY_SET,
+						    USB_OTG_AP_ENABLE, 1);
+		mutex_unlock(&battmgr->lock);
+		if (ret)
+			dev_warn(battmgr->dev, "failed to enable OTG AP: %d\n", ret);
+
+		/*
+		 * A BC_OTG_ENABLE/DISABLE notification may have arrived before
+		 * the service was up; replay the last requested VBUS state.
+		 */
+		mutex_lock(&battmgr->lock);
+		ret = qcom_battmgr_request_property(battmgr, BATTMGR_USB_PROPERTY_SET,
+						    USB_OTG_VBUS_REGULATOR_ENABLE,
+						    READ_ONCE(battmgr->otg_enable) ? 1 : 0);
+		mutex_unlock(&battmgr->lock);
+		if (ret)
+			dev_warn(battmgr->dev, "failed to replay OTG VBUS: %d\n", ret);
+	}
 }

 static void qcom_battmgr_release_client(void *data)
@@ -1761,6 +1829,7 @@ static void qcom_battmgr_release_client(void *data)
 	struct qcom_battmgr *battmgr = data;

 	disable_work_sync(&battmgr->enable_work);
+	disable_work_sync(&battmgr->otg_work);

 	mutex_lock(&battmgr->lock);
 	battmgr->client_gone = true;
@@ -1772,10 +1841,10 @@ static void qcom_battmgr_pdr_notify(void
*priv, int state)
 	struct qcom_battmgr *battmgr = priv;

 	if (state == SERVREG_SERVICE_STATE_UP) {
-		battmgr->service_up = true;
+		WRITE_ONCE(battmgr->service_up, true);
 		schedule_work(&battmgr->enable_work);
 	} else {
-		battmgr->service_up = false;
+		WRITE_ONCE(battmgr->service_up, false);
 	}
 }

@@ -1809,6 +1878,12 @@ static int qcom_battmgr_probe(struct
auxiliary_device *adev,
 		return -ENOMEM;

 	battmgr->dev = dev;
+	/*
+	 * OPLUS quirk (board-specific compatible): the charger firmware requires
+	 * USB properties 17/24 for OTG host mode to work.
+	 */
+	battmgr->oplus_otg = device_is_compatible(dev->parent,
+						  "oneplus,salami-pmic-glink");

 	psy_cfg.drv_data = battmgr;
 	psy_cfg.fwnode = dev_fwnode(&adev->dev);
@@ -1819,6 +1894,7 @@ static int qcom_battmgr_probe(struct
auxiliary_device *adev,
 	psy_cfg_supply.num_supplicants = 1;

 	INIT_WORK(&battmgr->enable_work, qcom_battmgr_enable_worker);
+	INIT_WORK(&battmgr->otg_work, qcom_battmgr_otg_worker);
 	mutex_init(&battmgr->lock);
 	init_completion(&battmgr->ack);

-- 
2.56.1
