Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797487011;
	b=OmEqDaD2qmOFJsp+VF8r9Vik4aw6OU64jWLxAwDvzhhJKaaCNUG3+iIMYct2uScgZ7f2
	 odtpZvlr/gQc8eVCBcwr7cnrNvwRi8UJlplTnSbpr2oWa8T/NG7TGGFzXyRRp03kqTLQ/
	 2hmGIzVJ9pXSguJtjhdTejK737DU/I11uAZxL74XpyqmFY9pf9h6KZmiNCwP1Qhtw4pcy
	 cR3r6fFjMZ4SN5VSQB1h2Z3+H2E7imnNPKzuUBTk7dKVDsjwovaHFKuOFOVum52AkZC1q
	 eL6MleAF0TM/UigBQiFXMV2lI2VHEmggbbo++RkMHAo+m0Z4kyhMHhN0m+jQot2QCVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797487011;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=dBCM6mbGugPPfHilrYiSJzwTHI7h1NbEMmQDJOflHtw=;
	b=0j9/dk5shv1ZI6aDM4yGGNm6XmDPDQOFR6erLztXBf7bTqF1smQCGHTH/prr0HvC3qwp
	 1amPIgnZAa3aZaaO6YuR9lStI/YG7/SvMj7IQNbXIwuyE7vj5X9U5wZ/HIWLkBcdNFy9y
	 03BJofz940q0373F/LzaIsr1DYIqVecUPYDad613eWg8oUPuBWdL1U7PxaCIieqEBzVTI
	 t2TDT5GPZWY2pWMn3k8auTQB0No9+VFTf/pmBmSMdidahWotHsirV8TIifWsG/GcnVm9U
	 KMSXxmQgG/83Zc1uTFSjIcs6y4obLbzGhVcT0fcsCwYhag0dJdlwwkXmJaV8dtIvfZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--madhavadas.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qKp7mM5e;
	arc=none smtp.remote-ip=209.85.160.199
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99EB0606A336
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 05:56:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99EB0606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--madhavadas.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qKp7mM5e
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-544019b1831so7947241cf.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 21:56:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797487009; x=1798091809; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dBCM6mbGugPPfHilrYiSJzwTHI7h1NbEMmQDJOflHtw=;
        b=qKp7mM5eX4altCamw1t2Jqw5phgCGioORWsM6DsBD0Y+vhK2w0YvE/r2/8f1NLUtP/
         /YPYCoqii3pTIYv+YYWSyGPQFaKPMaESJC4pNtlzttbs7X9fvsALDCKpmCxmeA4c3jd7
         ItVCxsNq21BMA9+FKHlqoyU+/Y6zGz2+698I939LPDfFqG4sb3HXuqaeCMENleG8AEaO
         tWNLaRMqHgTtesMKyTDsOfXU4MnoX6QxxwwKraO9iSWJ4OaGCfBpfyn4afIR+8QKLiyA
         YMZA2jDdIkZleX/JZiyrdd3C2p426CFikghK3T0tnkJwsQgGnfNOcS1pZpNCUhyzITSX
         LbUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797487009; x=1798091809;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dBCM6mbGugPPfHilrYiSJzwTHI7h1NbEMmQDJOflHtw=;
        b=lXzsoH9qx5zlIOOh7RXJkj74c/FtvDrZXUqlglb71gxVokNMlnbiwGdQ8Ol0VHk8R9
         /FlRXP1mbIy3yYMGOhaJZO3keY6grm+5Cq2ufMOMoCZkIuk3QOfNlm1W6RMToktMXUP5
         22Fs5JCQ2luy4pV2plJUdDXcm8xVGLS/AiEJESUzHXkd4du4BBi9dTpcBdqPeq8lGFKB
         LxPxSy9PnfjNJjvVJiaTvNLu6mztG0NMwMxZAFb8+60Qt7clHUDIp4kxi27wqPMt8Qon
         GBIkx8Z/naGxb3Nb5JvxkhgECH3djDiPxm0pGz7dhuxPbpdrwa9+va2IfMANmANydfxO
         zqLA==
X-Forwarded-Encrypted: i=1; AL+hErEkckJ1NTWpYPT9yvV6CugGGKv8iEoebM9tfcntY/R2uD7djTYEmFAojfNPyXQzxFwMXTr54Vk7Ulm3vvU=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2mg8Dn1N9P5woH8Th9f5/lB39a89378jQZMuJCPFvv8+xu8Sq
	MWZR+FMa3p/dSx1PJg3E65vQMgGM+Ho13DcMz2ZOHLOu5smB75PTeEWl5kUNUO2iH1QQyncpwZ/
	+faqt9CqS/yGQE8VNmnNO3A==
X-Received: from qtf17-n2.prod.google.com ([2002:a05:622a:6811:20b0:560:4f05:d7ce])
 (user=madhavadas job=prod-delivery.src-stubby-dispatcher) by
 2002:ac8:5e54:0:b0:537:af99:ad44 with SMTP id d75a77b69052e-56050a08bd9mr9601831cf.57.1797487008981;
 Wed, 16 Dec 2026 21:56:48 -0800 (PST)
Date: Thu, 17 Dec 2026 05:56:45 +0000
In-Reply-To: <20261217055646.2906771-1-madhavadas@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217055646.2906771-1-madhavadas@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217055646.2906771-3-madhavadas@google.com>
Subject: [PATCH 2/2] usb: typec: ucsi: Retry partner tasks on -ECOMM
From: Madhavadas Pottekkat <madhavadas@google.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Benson Leung <bleung@chromium.org>, Jameson Thies <jthies@google.com>, 
	Dmitry Baryshkov <lumag@kernel.org>, Prashant Malani <pmalani@chromium.org>, 
	Guenter Roeck <linux@roeck-us.net>, Madhavadas Pottekkat <madhavadas@google.com>
Content-Type: text/plain; charset="UTF-8"

During Type-C hotplug and initial partner discovery, transient CC line
communication errors (UCSI_ERROR_CC_COMMUNICATION_ERR, mapped to -ECOMM
by ucsi_read_error()) can cause partner polling tasks such as alternate
mode discovery or PDO queries to fail on an early attempt.

ucsi_poll_worker() currently retries only on -EBUSY and -ETIMEDOUT,
dropping all remaining retries and freeing the work item immediately
when a callback returns -ECOMM.

Retry partner polling tasks on -ECOMM as well so transient CC
communication errors can recover on subsequent attempts while the
partner remains connected, with the following safeguards:

- Cap -ECOMM retries per task to UCSI_ECOMM_RETRIES (3) while still
  honoring uwork->count, and pace retries with at least HZ delay when a
  task is scheduled with 0 initial delay (such as ucsi_get_src_pdos()).
  This avoids firing retries back-to-back and prevents a persistent
  -ECOMM on 30-retry tasks (ucsi_get_src_pdos() and
  ucsi_check_altmodes()) from running 62 command cycles over 31 seconds
  holding con->lock and controller-wide ucsi->ppm_lock.
- Read into temporary buffers in ucsi_get_connector_status(),
  ucsi_get_src_pdos(), and ucsi_check_connector_capability(), updating
  con->status, con->src_pdos, and con->cap only on success. Because
  ucsi_sync_control_common() still reads MESSAGE_IN when
  UCSI_CCI_COMMAND_COMPLETE | UCSI_CCI_ERROR is set, staging the read
  preserves cached connector state across -ECOMM retries (such as
  prev_state in ucsi_check_connection()) without altering
  ucsi_sync_control_common() behavior for UCSI v1.0 DisplayPort entry
  or transport wrappers.
- In ucsi_check_altmodes(), only call
  typec_partner_set_num_altmodes(con->partner, 0) when !ret so retries
  do not prematurely clear the -1 pending state or emit spurious
  KOBJ_CHANGE uevents. When ucsi_poll_worker() stops retrying (or when
  ucsi_register_port() calls ucsi_check_altmodes() directly) with no
  other ucsi_check_altmodes task pending and no altmodes registered,
  publish 0 so number_of_alternate_modes does not remain hidden at -1.
- Unwind partial registration in ucsi_register_partner_pdos() via
  ucsi_unregister_partner_pdos() on error (and avoid storing an ERR_PTR
  in con->partner_pd), and make ucsi_check_cable() resume from the
  incomplete step (cable, identity, plug, or plug altmodes) instead of
  short-circuiting on con->cable or tearing down a valid cable device on
  non-eMarked cables.
- Suppress dev_err() for -ECOMM alongside -ETIMEDOUT in ucsi_read_pdos()
  and ucsi_check_altmodes() to avoid repeated error logging across
  retries.

Fixes: b9aa02ca39a4 ("usb: typec: ucsi: Add polling mechanism for partner tasks like alt mode checking")
Cc: stable@vger.kernel.org
Assisted-by: Google Gemini
Signed-off-by: Madhavadas Pottekkat <madhavadas@google.com>
---
 drivers/usb/typec/ucsi/ucsi.c | 166 ++++++++++++++++++++++++----------
 1 file changed, 120 insertions(+), 46 deletions(-)

diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
index dbf3a80c9561..a5226b9e3a62 100644
--- a/drivers/usb/typec/ucsi/ucsi.c
+++ b/drivers/usb/typec/ucsi/ucsi.c
@@ -37,6 +37,15 @@
  */
 #define UCSI_SWAP_TIMEOUT_MS	5000
 
+/*
+ * UCSI_ECOMM_RETRIES - Maximum retries for -ECOMM in partner polling tasks
+ *
+ * Cap retries on CC communication errors so a persistent -ECOMM does not
+ * inherit the full retry count of long-running polling tasks and cause
+ * excessive ppm_lock contention.
+ */
+#define UCSI_ECOMM_RETRIES	3
+
 void ucsi_notify_common(struct ucsi *ucsi, u32 cci)
 {
 	/* Ignore bogus data in CCI if busy indicator is set. */
@@ -301,14 +310,31 @@ struct ucsi_work {
 	struct list_head node;
 	unsigned long delay;
 	unsigned int count;
+	unsigned int ecomm_retries;
 	struct ucsi_connector *con;
 	int (*cb)(struct ucsi_connector *);
 };
 
+static int ucsi_check_altmodes(struct ucsi_connector *con);
+
+static bool ucsi_partner_task_pending(struct ucsi_connector *con,
+				      int (*cb)(struct ucsi_connector *))
+{
+	struct ucsi_work *uwork;
+
+	list_for_each_entry(uwork, &con->partner_tasks, node) {
+		if (uwork->cb == cb)
+			return true;
+	}
+
+	return false;
+}
+
 static void ucsi_poll_worker(struct work_struct *work)
 {
 	struct ucsi_work *uwork = container_of(work, struct ucsi_work, work.work);
 	struct ucsi_connector *con = uwork->con;
+	bool retry = false;
 	int ret;
 
 	mutex_lock(&con->lock);
@@ -322,10 +348,24 @@ static void ucsi_poll_worker(struct work_struct *work)
 
 	ret = uwork->cb(con);
 
-	if (uwork->count-- && (ret == -EBUSY || ret == -ETIMEDOUT)) {
-		queue_delayed_work(con->wq, &uwork->work, uwork->delay);
+	if (uwork->count) {
+		if (ret == -EBUSY || ret == -ETIMEDOUT) {
+			retry = true;
+		} else if (ret == -ECOMM && uwork->ecomm_retries) {
+			uwork->ecomm_retries--;
+			retry = true;
+		}
+	}
+
+	if (retry) {
+		uwork->count--;
+		queue_delayed_work(con->wq, &uwork->work, uwork->delay ?: HZ);
 	} else {
 		list_del(&uwork->node);
+		if (ret < 0 && uwork->cb == ucsi_check_altmodes &&
+		    !con->partner_altmode[0] &&
+		    !ucsi_partner_task_pending(con, ucsi_check_altmodes))
+			typec_partner_set_num_altmodes(con->partner, 0);
 		kfree(uwork);
 	}
 
@@ -347,6 +387,7 @@ static int ucsi_partner_task(struct ucsi_connector *con,
 
 	INIT_DELAYED_WORK(&uwork->work, ucsi_poll_worker);
 	uwork->count = retries;
+	uwork->ecomm_retries = UCSI_ECOMM_RETRIES;
 	uwork->delay = delay;
 	uwork->con = con;
 	uwork->cb = cb;
@@ -854,15 +895,20 @@ static void ucsi_unregister_altmodes(struct ucsi_connector *con, u8 recipient)
 
 static int ucsi_get_connector_status(struct ucsi_connector *con, bool conn_ack)
 {
+	DECLARE_BITMAP(status, UCSI_GET_CONNECTOR_STATUS_SIZE);
 	u64 command = UCSI_GET_CONNECTOR_STATUS | UCSI_CONNECTOR_NUMBER(con->num);
 	size_t size = min(sizeof(con->status),
 			  UCSI_MAX_DATA_LENGTH(con->ucsi));
 	int ret;
 
-	ret = ucsi_send_command_common(con->ucsi, command, &con->status, size,
+	bitmap_zero(status, UCSI_GET_CONNECTOR_STATUS_SIZE);
+	ret = ucsi_send_command_common(con->ucsi, command, status, size,
 				       NULL, 0, conn_ack);
+	if (ret < 0)
+		return ret;
 
-	return ret < 0 ? ret : 0;
+	memcpy(con->status, status, size);
+	return 0;
 }
 
 static int ucsi_read_pdos(struct ucsi_connector *con,
@@ -885,7 +931,7 @@ static int ucsi_read_pdos(struct ucsi_connector *con,
 	command |= is_source(role) ? UCSI_GET_PDOS_SRC_PDOS : 0;
 	ret = ucsi_send_command(ucsi, command, pdos + offset,
 				num_pdos * sizeof(u32));
-	if (ret < 0 && ret != -ETIMEDOUT)
+	if (ret < 0 && ret != -ETIMEDOUT && ret != -ECOMM)
 		dev_err(ucsi->dev, "UCSI_GET_PDOS failed (%d)\n", ret);
 
 	return ret;
@@ -921,12 +967,14 @@ static int ucsi_get_pdos(struct ucsi_connector *con, enum typec_role role,
 
 static int ucsi_get_src_pdos(struct ucsi_connector *con)
 {
+	u32 pdos[PDO_MAX_OBJECTS] = {};
 	int ret;
 
-	ret = ucsi_get_pdos(con, TYPEC_SOURCE, 1, con->src_pdos);
+	ret = ucsi_get_pdos(con, TYPEC_SOURCE, 1, pdos);
 	if (ret < 0)
 		return ret;
 
+	memcpy(con->src_pdos, pdos, sizeof(con->src_pdos));
 	con->num_pdos = ret;
 
 	ucsi_port_psy_changed(con);
@@ -1023,7 +1071,7 @@ static int ucsi_check_altmodes(struct ucsi_connector *con)
 	int ret, num_partner_am;
 
 	ret = ucsi_register_altmodes(con, UCSI_RECIPIENT_SOP);
-	if (ret && ret != -ETIMEDOUT)
+	if (ret && ret != -ETIMEDOUT && ret != -ECOMM)
 		dev_err(con->ucsi->dev,
 			"con%d: failed to register partner alt modes (%d)\n",
 			con->num, ret);
@@ -1036,10 +1084,11 @@ static int ucsi_check_altmodes(struct ucsi_connector *con)
 			con->ucsi->ops->add_partner_altmodes(con);
 		ucsi_altmode_update_active(con);
 		return 0;
-	} else {
-		typec_partner_set_num_altmodes(con->partner, 0);
 	}
 
+	if (!ret)
+		typec_partner_set_num_altmodes(con->partner, 0);
+
 	return ret;
 }
 
@@ -1065,41 +1114,57 @@ static void ucsi_register_device_pdos(struct ucsi_connector *con)
 	typec_port_set_usb_power_delivery(con->port, con->pd);
 }
 
+static void ucsi_unregister_partner_pdos(struct ucsi_connector *con)
+{
+	usb_power_delivery_unregister_capabilities(con->partner_sink_caps);
+	con->partner_sink_caps = NULL;
+	usb_power_delivery_unregister_capabilities(con->partner_source_caps);
+	con->partner_source_caps = NULL;
+	usb_power_delivery_unregister(con->partner_pd);
+	con->partner_pd = NULL;
+}
+
 static int ucsi_register_partner_pdos(struct ucsi_connector *con)
 {
 	struct usb_power_delivery_desc desc = { con->ucsi->cap.pd_version };
 	struct usb_power_delivery_capabilities *cap;
+	struct usb_power_delivery *pd;
+	int ret;
 
 	if (con->partner_pd)
 		return 0;
 
-	con->partner_pd = typec_partner_usb_power_delivery_register(con->partner, &desc);
-	if (IS_ERR(con->partner_pd))
-		return PTR_ERR(con->partner_pd);
+	pd = typec_partner_usb_power_delivery_register(con->partner, &desc);
+	if (IS_ERR(pd))
+		return PTR_ERR(pd);
+
+	con->partner_pd = pd;
 
 	cap = ucsi_get_pd_caps(con, TYPEC_SOURCE, true);
-	if (IS_ERR(cap))
-	    return PTR_ERR(cap);
+	if (IS_ERR(cap)) {
+		ret = PTR_ERR(cap);
+		goto err_unregister;
+	}
 
 	con->partner_source_caps = cap;
 
 	cap = ucsi_get_pd_caps(con, TYPEC_SINK, true);
-	if (IS_ERR(cap))
-	    return PTR_ERR(cap);
+	if (IS_ERR(cap)) {
+		ret = PTR_ERR(cap);
+		goto err_unregister;
+	}
 
 	con->partner_sink_caps = cap;
 
-	return typec_partner_set_usb_power_delivery(con->partner, con->partner_pd);
-}
+	ret = typec_partner_set_usb_power_delivery(con->partner, con->partner_pd);
+	if (ret)
+		goto err_unregister;
 
-static void ucsi_unregister_partner_pdos(struct ucsi_connector *con)
-{
-	usb_power_delivery_unregister_capabilities(con->partner_sink_caps);
-	con->partner_sink_caps = NULL;
-	usb_power_delivery_unregister_capabilities(con->partner_source_caps);
-	con->partner_source_caps = NULL;
-	usb_power_delivery_unregister(con->partner_pd);
-	con->partner_pd = NULL;
+	return 0;
+
+err_unregister:
+	ucsi_unregister_partner_pdos(con);
+	return ret;
 }
 
 static int ucsi_register_plug(struct ucsi_connector *con)
@@ -1191,6 +1256,7 @@ static void ucsi_unregister_cable(struct ucsi_connector *con)
 
 static int ucsi_check_connector_capability(struct ucsi_connector *con)
 {
+	DECLARE_BITMAP(cap, UCSI_GET_CONNECTOR_CAPABILITY_SIZE);
 	u64 pd_revision;
 	u64 command;
 	int ret;
@@ -1198,13 +1264,15 @@ static int ucsi_check_connector_capability(struct ucsi_connector *con)
 	if (!con->partner || con->ucsi->version < UCSI_VERSION_2_1)
 		return 0;
 
+	bitmap_zero(cap, UCSI_GET_CONNECTOR_CAPABILITY_SIZE);
 	command = UCSI_GET_CONNECTOR_CAPABILITY | UCSI_CONNECTOR_NUMBER(con->num);
-	ret = ucsi_send_command(con->ucsi, command, &con->cap, sizeof(con->cap));
+	ret = ucsi_send_command(con->ucsi, command, cap, sizeof(cap));
 	if (ret < 0) {
 		dev_err(con->ucsi->dev, "GET_CONNECTOR_CAPABILITY failed (%d)\n", ret);
 		return ret;
 	}
 
+	memcpy(con->cap, cap, sizeof(con->cap));
 	pd_revision = UCSI_CONCAP(con, PARTNER_PD_REVISION_V2_1);
 	typec_partner_set_pd_revision(con->partner, UCSI_SPEC_REVISION_TO_BCD(pd_revision));
 
@@ -1417,33 +1485,37 @@ static int ucsi_check_cable(struct ucsi_connector *con)
 {
 	int ret, num_plug_am;
 
-	if (con->cable)
-		return 0;
-
-	ret = ucsi_register_cable(con);
-	if (ret < 0)
-		return ret;
+	if (!con->cable) {
+		ret = ucsi_register_cable(con);
+		if (ret < 0)
+			return ret;
+	}
 
-	if (con->ucsi->cap.features & UCSI_CAP_GET_PD_MESSAGE) {
+	if ((con->ucsi->cap.features & UCSI_CAP_GET_PD_MESSAGE) &&
+	    !con->cable_identity.id_header) {
 		ret = ucsi_get_cable_identity(con);
 		if (ret < 0)
 			return ret;
 	}
 
 	if (con->ucsi->cap.features & UCSI_CAP_ALT_MODE_DETAILS) {
-		ret = ucsi_register_plug(con);
-		if (ret < 0)
-			return ret;
+		if (!con->plug) {
+			ret = ucsi_register_plug(con);
+			if (ret < 0)
+				return ret;
+		}
 
-		ret = ucsi_register_altmodes(con, UCSI_RECIPIENT_SOP_P);
-		if (ret < 0)
-			return ret;
+		if (!con->plug_altmode[0]) {
+			ret = ucsi_register_altmodes(con, UCSI_RECIPIENT_SOP_P);
+			if (ret < 0 && !con->plug_altmode[0])
+				return ret;
 
-		if (con->plug_altmode[0]) {
-			num_plug_am = ucsi_get_num_altmode(con->plug_altmode);
-			typec_plug_set_num_altmodes(con->plug, num_plug_am);
-		} else {
-			typec_plug_set_num_altmodes(con->plug, 0);
+			if (con->plug_altmode[0]) {
+				num_plug_am = ucsi_get_num_altmode(con->plug_altmode);
+				typec_plug_set_num_altmodes(con->plug, num_plug_am);
+			} else {
+				typec_plug_set_num_altmodes(con->plug, 0);
+			}
 		}
 	}
 
@@ -1985,7 +2057,9 @@ static int ucsi_register_port(struct ucsi *ucsi, struct ucsi_connector *con)
 	if (con->partner && UCSI_CONSTAT(con, PWR_OPMODE) == UCSI_CONSTAT_PWR_OPMODE_PD) {
 		ucsi_register_device_pdos(con);
 		ucsi_get_src_pdos(con);
-		ucsi_check_altmodes(con);
+		if (ucsi_check_altmodes(con) < 0 && !con->partner_altmode[0] &&
+		    !ucsi_partner_task_pending(con, ucsi_check_altmodes))
+			typec_partner_set_num_altmodes(con->partner, 0);
 		ucsi_check_connector_capability(con);
 	}
 
-- 
2.98.0.rc1.299.g237ac43ce3-goog

