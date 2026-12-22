Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797922749;
	b=dfY0uqhVeKh0KUtspJZNam1StYsxxTm3BXIPkrDsmQcUY3vDnv8vWTPypSRw14PyrAQF
	 pVE7TjyN9OhCbu7TAqzRbcA11sa84nsUfTUzCUaDw1vt6AyzdPDVvUbDZNcEO84R75j8R
	 eheJFCnsY8NeLjNjvlOt2Fhi/pi8U5nSiCHeo9whYEd7SjMleRndOXR0GxxUVK0POQhVj
	 eXZNvc8gv1MeXqN+wztHY7gGwz5H/9T9Uf8ej8Z7WnPA3cu/feB4RxCFWY6CafjqjjnsK
	 ehMpJ5/g2MieFOvWVGd4u6R3syZh4m42ExXmgd9ypL0a6OCGh/3DOjm8mbaAGNOgThg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797922749;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Developer-Key:X-Developer-Signature:X-Mailer:Message-ID:Subject:
	 From:To:Cc:Content-Type;
	bh=VSTyUcHQxu3SMYnrKWNaWlcUbRbTz3o0mK49X7JUC48=;
	b=aNnSdn3axczdUSa954U22+rM+k7r7NZ+tL8fMYNwRUGLXIr/3JKsBHnEoiCphAzlW2D6
	 uUhlrX8/5mVgo4rNX98/GFm1NMgz3TlTmEg1gZ2Z1gRxNkgFU86R1NFIqTqm/PMr9pDCZ
	 qvdihgsV1TW8r321FsmIzaH0kcH9Lc0x4ha8HAac/rytp3cRRIxAH5vNtlUm4g9uBRS7V
	 2k+H73mr2mlMgc+Qp01Fcqo9INUHxP9G/o/i3TxAWueSYgyNP5a6ppZBzVJIbqG5Op4ry
	 M6a+I/xQt+TR/rNigsQf7RiByEA2NdP4tzvsZ+JLT8W64dQdcFqtOJPDWWypiI2babA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rdbabiera.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dmv1Xf0l;
	arc=none smtp.remote-ip=209.85.214.200
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F0C2606A689
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:59:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F0C2606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rdbabiera.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dmv1Xf0l
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f7316bfdd6so5855715ad.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 22:59:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797922748; x=1798527548; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VSTyUcHQxu3SMYnrKWNaWlcUbRbTz3o0mK49X7JUC48=;
        b=dmv1Xf0lXhDDVxz0evS5XvsTgyFzX3lYNUP8Lys9KGUnN/XJNFraqCFN/aLSyYTjYX
         oRagPB3RG3cU7PGxOIEnvjeA9OYD0j7PZZmtp2dgBqJXq8Ny8XL/WqY8OWlcUfbwf4nb
         hiAzcuruGH158utYmwHNmc5UaDDgkx5syysG528SQFYeRy5NvlxbghcaRv2HuLeykDw0
         nO6svYZowgXbT4pOt3TNRz++M/GMxFuCaPTz+gRstPJSiFLvo0tP6dybzPTIsU2jpbRN
         OtM0GEy+gt91R2wtuJLgMg5PSW/K9XBJK6EG6bAigm14X2fLpMPjK3qrANROILPOYGBV
         SDLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797922748; x=1798527548;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VSTyUcHQxu3SMYnrKWNaWlcUbRbTz3o0mK49X7JUC48=;
        b=1U+lB6YanEqnWVKVWqpRHMXbOxlG+8lRX5GgnS0oEXcYO86/UgjFKVRWDGlzQtlw5a
         m7NhuOb7f8QdoZZ2SpbDeoYVjK+VooK38OL5GoEkwe+Gkgjp9MlmhjV7tcoR7M0ewOvh
         bMbXpmUXksUYagWDSUC09IHRM7LvHN7khKjmiPaqpfzRtzNXozO1XYIxhSN0Sjv/AfGN
         s9lHgc1sMXL5FA/IXMg85CY8E3dsstLFVVmfnpDRTebWE4riXDlqZ9fTP3s3jFxILoME
         CNRE2bGS3K88MhXMYEFuzPwpw8ggfijH1U4MWx/HwiWhQljMC9Rhb1mRSGjkrhlu+Ie6
         4slQ==
X-Forwarded-Encrypted: i=1; AL+hErFoYO5A4MGwXtOkw/fWfGoQNza+Utrdjf/4beKUC/+8WBztVMJptKUdBZToDFY5z+0pJzFExevaASK+ySU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGaVLV7F8cRdM98xkcHKedQfoJW7mYMe554WGWVJlPAjVIlL1xX
	hbJmZ9ZemurjddOjPG5JjgAotQHjVWxyLMBkYwBD1rz2WETlsoCVzevbJSLT/TFRHXgf4F3PJg8
	//EVuYGqNvv6SPAsOew==
X-Received: from plei20.prod.google.com ([2002:a17:902:e494:b0:2f7:4961:94c8])
 (user=rdbabiera job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:fc85:b0:2f7:13f8:9017 with SMTP id d9443c01a7336-2f772373accmr11354505ad.56.1797922747664;
 Mon, 21 Dec 2026 22:59:07 -0800 (PST)
Date: Tue, 22 Dec 2026 06:59:05 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Developer-Key: i=rdbabiera@google.com; a=openpgp; fpr=0B74D21BCA57BD40083A73A0DB00FC8CD80B20A1
X-Developer-Signature: v=1; a=openpgp-sha256; l=5433; i=rdbabiera@google.com;
 h=from:subject; bh=9rmHfgakuwI+pJXF8732O6b6IkCZMu11mvC7ei4N/Ck=;
 b=owGbwMvMwCV2m+FPzw1uhYWMp9WSGLK15HfI6swQs/mv3P4nen3EjoM213Xzji7/luOw/uK0G
 jmetRXiHaUsDGJcDLJiiizcJZekT4XvdeCwKl4AM4eVCWQIAxenAExk0wVGhtcXF1ctOqeg/HPy
 1z9RF5V2/Dm8d2e9duvUpHleHac7pKMY/mn2fOdge952UWrD8xlJfP+r1Aqy1DTjPfgev+c57vg gkAUA
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222065904.3533035-2-rdbabiera@google.com>
Subject: [PATCH v2] usb: typec: tcpm: stop VDM state machine and skip CC
 updates on detach
From: RD Babiera <rdbabiera@google.com>
To: badhri@google.com, heikki.krogerus@linux.intel.com, 
	gregkh@linuxfoundation.org
Cc: kyletso@google.com, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org, RD Babiera <rdbabiera@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

tcpm_reset_port() does not cancel vdm_state_machine_timer, clear VDM
state, or reset port->pwr_role. If a Source port detaches with the timer
armed, it can fire after DRP toggling restarts and reach
tcpm_ams_finish(). With a stale TYPEC_SOURCE role, that sets static Rp
and disables DRP while TCPM stays in TOGGLING, blocking detection of
source-only chargers until a sink attaches or the system reboots.
Incoming and local Hard Resets likewise leave the VDM timer and state
active, allowing stale VDM work to clobber port->ams or CC during
recovery.

Add tcpm_reset_vdm_state_machine() to cancel the timer and clear VDM
state in tcpm_reset_port(), _tcpm_pd_hard_reset(), and HARD_RESET_START.
Gate vdm_run_state_machine() on port->attached and
tcpm_can_send_vdm(port->state) on entry and after tcpm_pd_transmit()
drops and reacquires port->lock, and skip source CC updates in
tcpm_ams_finish() when detached.

Fixes: 0908c5aca31e ("usb: typec: tcpm: AMS and Collision Avoidance")
Fixes: f1fbd950b59b ("usb: typec: tcpm: Fix wrong handling for Not_Supported in VDM AMS")
Cc: stable@vger.kernel.org
Signed-off-by: RD Babiera <rdbabiera@google.com>
Reviewed-by: Badhri Jagan Sridharan <badhri@google.com>
---
Changes since v1:
* Shortened commit message
---
 drivers/usb/typec/tcpm/tcpm.c | 59 +++++++++++++++++++++--------------
 1 file changed, 36 insertions(+), 23 deletions(-)

diff --git a/drivers/usb/typec/tcpm/tcpm.c b/drivers/usb/typec/tcpm/tcpm.c
index d839695f6f34..9bac681eb34a 100644
--- a/drivers/usb/typec/tcpm/tcpm.c
+++ b/drivers/usb/typec/tcpm/tcpm.c
@@ -1122,13 +1122,15 @@ static void tcpm_ams_finish(struct tcpm_port *port)
 {
 	tcpm_log(port, "AMS %s finished", tcpm_ams_str[port->ams]);
 
-	if (port->pd_capable && port->pwr_role == TYPEC_SOURCE) {
-		if (port->negotiated_rev >= PD_REV30)
-			tcpm_set_cc(port, SINK_TX_OK);
-		else
-			tcpm_set_cc(port, SINK_TX_NG);
-	} else if (port->pwr_role == TYPEC_SOURCE) {
-		tcpm_set_cc(port, tcpm_rp_cc(port));
+	if (port->attached && port->pwr_role == TYPEC_SOURCE) {
+		if (port->pd_capable) {
+			if (port->negotiated_rev >= PD_REV30)
+				tcpm_set_cc(port, SINK_TX_OK);
+			else
+				tcpm_set_cc(port, SINK_TX_NG);
+		} else {
+			tcpm_set_cc(port, tcpm_rp_cc(port));
+		}
 	}
 
 	port->in_ams = false;
@@ -1763,6 +1765,17 @@ static void mod_vdm_delayed_work(struct tcpm_port *port, unsigned int delay_ms)
 	}
 }
 
+static void tcpm_reset_vdm_state_machine(struct tcpm_port *port)
+{
+	hrtimer_cancel(&port->vdm_state_machine_timer);
+	port->vdm_state = VDM_STATE_DONE;
+	port->vdm_retries = 0;
+	port->vdo_data[0] = 0;
+	port->vdo_count = 0;
+	port->vdo_retry = 0;
+	port->vdm_sm_running = false;
+}
+
 static void mod_enable_frs_delayed_work(struct tcpm_port *port, unsigned int delay_ms)
 {
 	if (delay_ms) {
@@ -2981,23 +2994,15 @@ static void vdm_run_state_machine(struct tcpm_port *port)
 	u32 vdo_hdr = port->vdo_data[0];
 	u32 response[8] = { };
 
+	/* Only run VDM state machine if attached and in a VDM-eligible state */
+	if (!port->attached || !tcpm_can_send_vdm(port->state)) {
+		if (port->vdm_state > VDM_STATE_DONE)
+			port->vdm_state = VDM_STATE_ERR_BUSY;
+		return;
+	}
+
 	switch (port->vdm_state) {
 	case VDM_STATE_READY:
-		/* Only transmit VDM if attached */
-		if (!port->attached) {
-			port->vdm_state = VDM_STATE_ERR_BUSY;
-			break;
-		}
-
-		/*
-		 * if there's traffic or we're not in PDO ready state don't send
-		 * a VDM.
-		 */
-		if (!tcpm_can_send_vdm(port->state)) {
-			port->vdm_sm_running = false;
-			break;
-		}
-
 		/* TODO: AMS operation for Unstructured VDM */
 		if (PD_VDO_SVDM(vdo_hdr) && PD_VDO_CMDT(vdo_hdr) == CMDT_INIT) {
 			switch (PD_VDO_CMD(vdo_hdr)) {
@@ -3137,6 +3142,12 @@ static void vdm_run_state_machine(struct tcpm_port *port)
 		for (i = 0; i < port->vdo_count; i++)
 			msg.payload[i] = cpu_to_le32(port->vdo_data[i]);
 		res = tcpm_pd_transmit(port, port->tx_sop_type, &msg);
+		if (!port->attached || !tcpm_can_send_vdm(port->state) ||
+		    port->vdm_state != VDM_STATE_SEND_MESSAGE) {
+			if (port->vdm_state == VDM_STATE_SEND_MESSAGE)
+				port->vdm_state = VDM_STATE_ERR_BUSY;
+			break;
+		}
 		if (res < 0) {
 			port->vdm_state = VDM_STATE_ERR_SEND;
 		} else {
@@ -5190,7 +5201,7 @@ static void tcpm_reset_port(struct tcpm_port *port)
 	tcpm_enable_auto_vbus_discharge(port, false);
 	port->in_ams = false;
 	port->ams = NONE_AMS;
-	port->vdm_sm_running = false;
+	tcpm_reset_vdm_state_machine(port);
 	tcpm_update_vdm_discovery_state(port, VDM_DISCOVERY_UNKNOWN);
 	mod_vdm_discovery_cancel_delayed_work(port);
 	tcpm_unregister_altmodes(port);
@@ -6118,6 +6129,7 @@ static void run_state_machine(struct tcpm_port *port)
 			port->tcpc->enable_frs(port->tcpc, false);
 		port->hard_reset_count++;
 		port->tcpc->set_pd_rx(port->tcpc, false);
+		tcpm_reset_vdm_state_machine(port);
 		tcpm_unregister_altmodes(port);
 		port->nr_sink_caps = 0;
 		tcpm_update_vdm_discovery_state(port, VDM_DISCOVERY_UNKNOWN);
@@ -7115,6 +7127,7 @@ static void _tcpm_pd_hard_reset(struct tcpm_port *port)
 		break;
 	}
 
+	tcpm_reset_vdm_state_machine(port);
 	if (port->ams != NONE_AMS)
 		port->ams = NONE_AMS;
 	if (port->hard_reset_count < PD_N_HARD_RESET_COUNT)

base-commit: 190437dbf86ed6ae20b8d57d45f9c559c49abfe9
-- 
2.98.0.rc2.307.g244b56dba8-goog

