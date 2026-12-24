Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798156059;
	b=We+24x+dZjnKn1fMaVPuFUlAnoOy32R8Y1BrNHFv34jnA7O17sz5fmujHQVjTrjt4nnX
	 DZzEioCfd+HzFuNZ/z1SZBeHWu0pjrMZO19xyIqFrzlr2dmv/qQ9fR5GyzbqX9xNdxEiP
	 gKlY4ppLFEzIhyhI/DVHdhKTKTQvOixfE6NqF5e9YL6GdNozyAqVFcNM4McqApLxD7RGt
	 v6nV9QNAAi4IVwKTObVsu9XpEuS3xSR64Om2R+V6Omr2/NkPMofJzo5sO6RopvyDwHZ+n
	 Z/Z4h10SNqXxvbCT10Ujg9s5q7O0auzs4xA9FsTJ9PSg4pmMQ+d+Zf/PM+iEsY8i4aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798156059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iW7qi6CrDRKzaKzxEb+T8CHWWAyDxDuPt4kKaxSW+4A=;
	b=IRKYlpB/hzaPmci0d8wbkHixS48vVWyvmWXImQrg8r7sF6MFupJkNmPXl5SLyg+9NQU7
	 EfSLwegbigpZI9gF80ntXAdfzOoMOErQDxVG3mZlgrBdAe8nq4uI38PBlDiQ7ZtTQwp35
	 O4kmtNZaXSHHnoMDS1kHk69TdQGKxZ0MfStifbRf7OyOmr3MpbiyphtfyjdsoknHkS0A9
	 agHxpAnD+XkMEU3YQ1m0DXiljPJgcCICVaoM62LpBcApmwye2N7Eyxy93OxOqKa1ZKOPi
	 00Vxe12DOPhl2dfc6mW1jV3gFxMClXOZNgZbC4pByH3hM6zcBX8AnmZ2wBPKYibM2Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=thinkoid.org;
	spf=none smtp.mailfrom=thinkoid.org;
	dkim=pass header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qCL9Su4z;
	arc=none smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D591606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 23:47:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D591606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qCL9Su4z
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-926505c05cbso21402126d6.3
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 15:47:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thinkoid-org.20260707.gappssmtp.com; s=20260707; t=1798156057; x=1798760857; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iW7qi6CrDRKzaKzxEb+T8CHWWAyDxDuPt4kKaxSW+4A=;
        b=qCL9Su4zblrm7V1jrTIz0cvx1fZBx2xxN/8nvJcaWeXxLn946bNLft2IIjTjMAPKkY
         o+p77OEnRBPn2UuUeOd6BaP3EMZjA4xstsHHlotox4wCDBq8OWaXA8WNagNvJlyiTe5n
         NtL8wKkbS7v0et3yT+uAPG025ICehU1HT6TNpQGhvMfFZWMMpnYrmhruvmRD9rAspxct
         qUsraIIsqBgReQX9SvFEa3z9ef8YDw9p8x5FO0a8P2Nle6K8rg8w8L5fDkgBX7YPmU3o
         jvVyFhQGWpkbRJa7x7kgDRgnMkAo4ds2iBGyrWiiPuCdevwp4j2oRX+RIB/0iJtZXbMe
         P4Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798156057; x=1798760857;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iW7qi6CrDRKzaKzxEb+T8CHWWAyDxDuPt4kKaxSW+4A=;
        b=CnnTP9rF0DiemX8fmHqerzqq2dgFyeZz6MljKegZjhtTRs77nxedfFzM/JKNFU7p+A
         j3jMeLJTGvuEavF2yfPGOV8V/WCCBPvOl1sJlvyMXZQdvk4s/sDZwv0nK5q+5PWX8Vgf
         qW1m9A70t8Hg1nEeWMPEQJQyoDmGOg7SUJ7HXkrTh6FvScdPzHLvAwhxtzxJ8y9c5oRz
         R/lfp/djbjoqiwLfz88IlKC/TDn2SOWikoo/wwPukSierWfDbrk1r2vuBZNu4IPIWbcJ
         J3sekFB2CTXYlYXXtEYtOPOS1fNBKSyhbyJatUlfHX97uOhWwfocK/Ur0jvE53yp6eex
         CSgw==
X-Forwarded-Encrypted: i=1; AL+hErEfgoQFegJiuuLD4Q+V8Zkhsh8BNrRKgcOI04yeIeTgRH3W083eSLDodHTYKoCCVPCHRWMYgWiUNhJlm1M=@vger.kernel.org
X-Gm-Message-State: AB4q+uEHQjvd0sg1MUK65osqLLhWgFgZNoakcMNlkU5FJCxeuVK7uOkC
	dK+9r6tfIJciMUD86D4MN0nrp5f00y9c2XtpqlGCHnhrJNhhfSmSQnTW4FqoQLzV+1U=
X-Gm-Gg: AZFdTZeyP7dudbW8GhmxPQKZ1wc5DWVRtHUpBMU0n+7DoT3FfijEX61eTrR7DwXiqJG
	fCZA0pqnxy597nlq5qKO79pI/3e6YCTqvn8ACdea0TqhXQG+Xc1n2F44gaE7QwklYGv3/+zsUFD
	CbEfWyBqrdqaEGykQUB+Lj9+EtXwtmzAtg0L7vILxYeYQWyz26BCoE+Bvnrkc035RcbNlsaJHyr
	CBj/GNYVbS+1l8UYjYd9JqV1/Z+DjnhU4V3s0MzKw+GQvvzmoD6ktf4S69NaQhf4bLTdFFgyGG/
	/D4J4D54y+7JWMkTDClFRDesm2r3XWhnTrsMlJ/Lt9pc17ULvVDB6y5wor1mETzK6dzHdFh9/oh
	aRG5/M/trgJvywg6IB79z6y+kzRZymPQAP/dO1qoNMNORIwHt+qd7hpvCJcyvI52Z7AWGSNPXeF
	KLJSqa20ADNUyCiAb/xooKEuBvkB0BNg3RbTj9ZCwRY+mJehaSjTQVauCQOe8mDfvcXIiFA543g
	v5kj+x0JQqWzgxSfhbcka8KdqVhZKLflxyVCGLakhoZ+jpomJCr6Bn7kJofEqaYOtWjyxbfFNWu
	9o3z/qqjyHztVMOUo32bo+jIOjavQRXYh/Il3FTwPHIAMIce
X-Received: by 2002:a05:6214:dce:b0:923:c549:788c with SMTP id 6a1803df08f44-9249fdada53mr184377426d6.37.1798156057427;
        Thu, 24 Dec 2026 15:47:37 -0800 (PST)
Received: from armok ([2605:a601:9b7d:cc00::9])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9249eee1920sm86210086d6.1.2026.12.24.15.47.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 15:47:37 -0800 (PST)
From: Liviu Nicoara <lnicoara@thinkoid.org>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] soc: qcom: pmic_glink_altmode: synchronize port state between notify and worker
Date: Thu, 24 Dec 2026 18:47:20 -0500
Message-ID: <20261224234720.26254-1-lnicoara@thinkoid.org>
X-Mailer: git-send-email 2.56.1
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

pmic_glink_altmode_sc8180xp_notify() and
pmic_glink_altmode_sc8280xp_notify() update the per-port notification
fields (orientation, svid, mux_ctrl, mode, hpd_state, hpd_irq, tbt_data)
from the GLink RX callback without locking, while
pmic_glink_altmode_worker() concurrently reads those fields across
typec_switch_set(), mux/retimer updates, and HPD notifications.

During rapid back-to-back Type-C attach, disconnect, or HPD events, the
worker can observe a torn combination of fields from two different
notifications.

Protect the per-port notification fields with a per-port spinlock and
snapshot them into local variables at the start of
pmic_glink_altmode_worker().

Fixes: 080b4e24852b ("soc: qcom: pmic_glink: Introduce altmode support")
Assisted-by: LLM
Signed-off-by: Liviu Nicoara <lnicoara@thinkoid.org>
---

Notes:
    Tested on v7.4-rc5 on Dell XPS 13 9345 (X1E80100) across repeated Type-C DisplayPort Alt Mode hot-unplug/replug and orientation-flip cycles; build-tested on qcom/for-next.

 drivers/soc/qcom/pmic_glink_altmode.c | 108 ++++++++++++++++----------
 1 file changed, 67 insertions(+), 41 deletions(-)

diff --git a/drivers/soc/qcom/pmic_glink_altmode.c b/drivers/soc/qcom/pmic_glink_altmode.c
index 1fc96d878ad6..d4f5edc0d809 100644
--- a/drivers/soc/qcom/pmic_glink_altmode.c
+++ b/drivers/soc/qcom/pmic_glink_altmode.c
@@ -11,6 +11,7 @@
 #include <linux/of_device.h>
 #include <linux/mutex.h>
 #include <linux/property.h>
+#include <linux/spinlock.h>
 #include <linux/soc/qcom/pdr.h>
 #include <drm/bridge/aux-bridge.h>
 
@@ -116,6 +117,8 @@ struct pmic_glink_altmode_port {
 	struct typec_altmode tbt_alt;
 
 	struct work_struct work;
+	/* Protects notification fields shared between notify and worker */
+	spinlock_t lock;
 
 	struct auxiliary_device *bridge;
 
@@ -213,9 +216,10 @@ static void pmic_glink_altmode_enable_dp(struct pmic_glink_altmode *altmode,
 }
 
 static void pmic_glink_altmode_enable_tbt(struct pmic_glink_altmode *altmode,
-					  struct pmic_glink_altmode_port *port)
+					  struct pmic_glink_altmode_port *port,
+					  const struct usbc_sc8280x_tbt_data *tbt,
+					  u8 mode)
 {
-	struct usbc_sc8280x_tbt_data *tbt = &port->tbt_data;
 	struct typec_thunderbolt_data tbt_data = {};
 	u32 cable_speed;
 	int ret;
@@ -255,7 +259,7 @@ static void pmic_glink_altmode_enable_tbt(struct pmic_glink_altmode *altmode,
 
 	port->state.alt = &port->tbt_alt;
 	port->state.data = &tbt_data;
-	port->state.mode = TYPEC_MODAL_STATE(port->mode);
+	port->state.mode = TYPEC_MODAL_STATE(mode);
 
 	ret = typec_mux_set(port->typec_mux, &port->state);
 	if (ret)
@@ -263,7 +267,7 @@ static void pmic_glink_altmode_enable_tbt(struct pmic_glink_altmode *altmode,
 
 	port->retimer_state.alt = &port->tbt_alt;
 	port->retimer_state.data = &tbt_data;
-	port->retimer_state.mode = TYPEC_MODAL_STATE(port->mode);
+	port->retimer_state.mode = TYPEC_MODAL_STATE(mode);
 
 	ret = typec_retimer_set(port->typec_retimer, &port->retimer_state);
 	if (ret)
@@ -271,9 +275,9 @@ static void pmic_glink_altmode_enable_tbt(struct pmic_glink_altmode *altmode,
 }
 
 static void pmic_glink_altmode_enable_usb4(struct pmic_glink_altmode *altmode,
-					   struct pmic_glink_altmode_port *port)
+					   struct pmic_glink_altmode_port *port,
+					   const struct usbc_sc8280x_tbt_data *tbt)
 {
-	struct usbc_sc8280x_tbt_data *tbt = &port->tbt_data;
 	struct enter_usb_data data = {};
 	int ret;
 
@@ -356,43 +360,60 @@ static void pmic_glink_altmode_worker(struct work_struct *work)
 {
 	struct pmic_glink_altmode_port *alt_port = work_to_altmode_port(work);
 	struct pmic_glink_altmode *altmode = alt_port->altmode;
+	struct usbc_sc8280x_tbt_data tbt_data;
 	enum drm_connector_status conn_status;
+	enum typec_orientation orientation;
+	u16 svid;
+	u8 mux_ctrl;
+	u8 mode;
+	u8 hpd_state;
+	u8 hpd_irq;
 
-	typec_switch_set(alt_port->typec_switch, alt_port->orientation);
+	scoped_guard(spinlock_irqsave, &alt_port->lock) {
+		orientation = alt_port->orientation;
+		svid = alt_port->svid;
+		mux_ctrl = alt_port->mux_ctrl;
+		mode = alt_port->mode;
+		hpd_state = alt_port->hpd_state;
+		hpd_irq = alt_port->hpd_irq;
+		tbt_data = alt_port->tbt_data;
+	}
+
+	typec_switch_set(alt_port->typec_switch, orientation);
 
 	/*
 	 * MUX_CTRL_STATE_DP4LN/USB3_DP may only be set if SVID=DP, but we need
 	 * to special-case the SVID=DP && mux_ctrl=NO_CONN case to deliver a
 	 * HPD notification
 	 */
-	if (alt_port->svid == USB_TYPEC_DP_SID) {
-		if (alt_port->mux_ctrl == MUX_CTRL_STATE_NO_CONN) {
+	if (svid == USB_TYPEC_DP_SID) {
+		if (mux_ctrl == MUX_CTRL_STATE_NO_CONN) {
 			pmic_glink_altmode_safe(altmode, alt_port);
 		} else {
-			pmic_glink_altmode_enable_dp(altmode, alt_port,
-						     alt_port->mode,
-						     alt_port->hpd_state,
-						     alt_port->hpd_irq);
+			pmic_glink_altmode_enable_dp(altmode, alt_port, mode,
+						     hpd_state, hpd_irq);
 		}
 
-		if (alt_port->hpd_state)
+		if (hpd_state)
 			conn_status = connector_status_connected;
 		else
 			conn_status = connector_status_disconnected;
 
 		drm_aux_hpd_bridge_notify(&alt_port->bridge->dev, conn_status);
-	} else if (alt_port->mux_ctrl == MUX_CTRL_STATE_TUNNELING) {
-		if (alt_port->svid == USB_TYPEC_TBT_SID)
-			pmic_glink_altmode_enable_tbt(altmode, alt_port);
+	} else if (mux_ctrl == MUX_CTRL_STATE_TUNNELING) {
+		if (svid == USB_TYPEC_TBT_SID)
+			pmic_glink_altmode_enable_tbt(altmode, alt_port,
+						      &tbt_data, mode);
 		else
-			pmic_glink_altmode_enable_usb4(altmode, alt_port);
-	} else if (alt_port->mux_ctrl == MUX_CTRL_STATE_USB3_ONLY) {
+			pmic_glink_altmode_enable_usb4(altmode, alt_port,
+						       &tbt_data);
+	} else if (mux_ctrl == MUX_CTRL_STATE_USB3_ONLY) {
 		pmic_glink_altmode_enable_usb(altmode, alt_port);
-	} else if (alt_port->mux_ctrl == MUX_CTRL_STATE_NO_CONN) {
+	} else if (mux_ctrl == MUX_CTRL_STATE_NO_CONN) {
 		pmic_glink_altmode_safe(altmode, alt_port);
 	} else {
 		dev_err(altmode->dev, "Got unknown mux_ctrl: %u on port %u, forcing safe mode\n",
-			alt_port->mux_ctrl, alt_port->index);
+			mux_ctrl, alt_port->index);
 		pmic_glink_altmode_safe(altmode, alt_port);
 	}
 
@@ -452,11 +473,13 @@ static void pmic_glink_altmode_sc8180xp_notify(struct pmic_glink_altmode *altmod
 	}
 
 	alt_port = &altmode->ports[port];
-	alt_port->orientation = pmic_glink_altmode_orientation(orientation);
-	alt_port->svid = svid;
-	alt_port->mode = mode;
-	alt_port->hpd_state = hpd_state;
-	alt_port->hpd_irq = hpd_irq;
+	scoped_guard(spinlock_irqsave, &alt_port->lock) {
+		alt_port->orientation = pmic_glink_altmode_orientation(orientation);
+		alt_port->svid = svid;
+		alt_port->mode = mode;
+		alt_port->hpd_state = hpd_state;
+		alt_port->hpd_irq = hpd_irq;
+	}
 	queue_work(system_freezable_wq, &alt_port->work);
 }
 
@@ -491,21 +514,23 @@ static void pmic_glink_altmode_sc8280xp_notify(struct pmic_glink_altmode *altmod
 	}
 
 	alt_port = &altmode->ports[port];
-	alt_port->orientation = pmic_glink_altmode_orientation(orientation);
-	alt_port->svid = svid;
-	alt_port->mux_ctrl = notify->mux_ctrl;
-
-	if (svid == USB_TYPEC_DP_SID) {
-		dp = &notify->extended_data.dp;
-
-		alt_port->mode = dp->pin_assignment - DPAM_HPD_A;
-		alt_port->hpd_state = dp->hpd_state;
-		alt_port->hpd_irq = dp->hpd_irq;
-	} else if (alt_port->mux_ctrl == MUX_CTRL_STATE_TUNNELING) {
-		/* Valid for both USB4 and TBT3 */
-		tbt = &notify->extended_data.tbt;
-
-		alt_port->tbt_data = *tbt;
+	scoped_guard(spinlock_irqsave, &alt_port->lock) {
+		alt_port->orientation = pmic_glink_altmode_orientation(orientation);
+		alt_port->svid = svid;
+		alt_port->mux_ctrl = notify->mux_ctrl;
+
+		if (svid == USB_TYPEC_DP_SID) {
+			dp = &notify->extended_data.dp;
+
+			alt_port->mode = dp->pin_assignment - DPAM_HPD_A;
+			alt_port->hpd_state = dp->hpd_state;
+			alt_port->hpd_irq = dp->hpd_irq;
+		} else if (alt_port->mux_ctrl == MUX_CTRL_STATE_TUNNELING) {
+			/* Valid for both USB4 and TBT3 */
+			tbt = &notify->extended_data.tbt;
+
+			alt_port->tbt_data = *tbt;
+		}
 	}
 
 	queue_work(system_freezable_wq, &alt_port->work);
@@ -646,6 +671,7 @@ static int pmic_glink_altmode_probe(struct auxiliary_device *adev,
 		alt_port->altmode = altmode;
 		alt_port->index = port;
 		INIT_WORK(&alt_port->work, pmic_glink_altmode_worker);
+		spin_lock_init(&alt_port->lock);
 
 		alt_port->bridge = devm_drm_dp_hpd_bridge_alloc(dev, to_of_node(fwnode));
 		if (IS_ERR(alt_port->bridge)) {
-- 
2.56.1

