Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796122359;
	b=HNMRdds28j7JDu6SlKsbZEvg8/HqQae1mjyQ+c386mlIaMmrFd1ct2OuGgYUN4eubHqC
	 E03sv9s9u/2EUGe9Ft8Vy3SJ4hOpx5Ytjk8Far06MIszkmHeXsbxg09bA+hy+aY2Q5Lyl
	 NjCR9Q3jpEbB0l6/eaREAabJBtXrLSWR8MsWuU2j+zSfGs5eRWElsCOqSIlzNO2WWXVH9
	 cFSRLa2RrQ4v2dKfs2B9+RU3uS3z/HQ0rvLaw0OZfGiBztwwBWFPQOZvKT0E8qoTS2sCc
	 cEmyH43hI4DxnA3i66r/7NGTknLhX8sBoekG6i3fcDIclWoIwGfXC8uAuwY6/OyHkkw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:From:In-Reply-To:References:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=erqLXmzZAMcCPqAkV2bx+exQ4IPkBtvm5WAzS8N5F90=;
	b=lKEx0Kdi39LoyWZlVZnRj51gm1WSwkCXS0W7mj+QImn/6s2UJ3ff4JRpHP2vJuO+4M5N
	 B3ZN9ZwT7Dx81EN+3Cg05RROymBGMwrxYEdStX1GYk7cTMEtEaczZWE1VHigpKIY5H4u/
	 8Ct1Aseq9dkmMtBayNwbiFOCSiV9RXsQ8thFP9pd2imXsv8zD6w3MWexEDSVJ/0AYLC4E
	 7LJk8AMhDvKPw9aV8DAxcqs6JKKQxVIX9tRatDSA2CGT8E1ZQRVn8qUZhiEbBP+vhbo0b
	 YvcKPNub4ie/c1wVVZYCsb5AJSeZFVkaV89wSQo9ezgLOsPdmX6QE8Ch+gRe4JqOzaw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="J2/u9Oo/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CC67606A325
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 10:52:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CC67606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J2/u9Oo/
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-717080a2d50so10673264eaf.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 02:52:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796122357; cv=none;
        d=google.com; s=arc-20260327;
        b=frdjrNFxjKBtXCvItSPTxvfODhd7Kl9iddgt0OMiwgWfqdDaaNEzfekolu1OR43JGy
         vr1EMtFSeKYtFZV3xDZ96Z17tA9UqSG+QttoEa89BsTJ0jhy14LFAhOlNVZsNqLjHBXo
         VXyfrYeRq9GZ9XwDjLyqlIhtumCKtQ9C9a6uBlecM2bU/zoZDnO6UQPCzohUUkg+2TWr
         dtuK3BB6XvTS06WCrNDwHTeIFc3Lpf8D0G47cMwcIvLRqIKNpqk5C1cz1umz23FbZbJu
         puXCbuBBWxOamfWG7xUc7lGACUZluv46abxCWV9IjJecRgIoO5muqTV+1aSWVy2G/zsJ
         4xZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=erqLXmzZAMcCPqAkV2bx+exQ4IPkBtvm5WAzS8N5F90=;
        fh=vJIWP4EmEGliQwoHUf0MsMU7Ze5OYfpaF25HcGmF5ac=;
        b=CegjK1N6TJ4R+LXZvdcya3yLhdi5twtGcOT60ZiO2Ws6Uoo0Ojj3JH0p64YrPnOhJq
         4nl1sm+DjRvwQwjN7TZFSWD1bimka05Enzm5PcPPRXIoFTXrQiAQrI/v+7Wwn0TZQrLd
         SRysVlX4WDlsEmpGcNV905aH+eT/KNDtOItQ19PkSU99xz5Aka6qJCOVGbtRRxSh/udB
         DwLxv8HRz30RXM53Lt4JPMyD7yXYCzPaQrRFQrXMvKVwqD81j6g7WPXtamrijn6CalRe
         yDMC7tA66K9kZClZx7QI9K4Na6Jmde1mlGmqdDtGjaOZtHY5imIV6z43siyDjUo4geJ2
         4gnA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796122357; x=1796727157; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=erqLXmzZAMcCPqAkV2bx+exQ4IPkBtvm5WAzS8N5F90=;
        b=J2/u9Oo/bYlRguSiZXb4O9AEd7A3rmHrG7lS71XaSZmSxbpEA/KFT3+KththiyYiD8
         Y2nQLhu4qy4K+wdVoxZNUhHGud0KQFfgKbm5sST6X526m0HaXGPBkVUHIlbPZtLCwgIg
         K3jTdL32lpnibypYZamliNmSJ5Da8PGMbKYNuRqpbzcQ2dBk4ZKz7sqNESfejTDhBell
         ooAV8kdnTI0Ctn3i+TLQTWqjFe2VW0iMfTNgDvwzS4Ke/P4QjvaYJKE6XKhpfV1HbVFO
         BvUWD0M2Z4WgdrU5zvfjzAPVmya1cnP36x3ZzFKp2RQxKI3RjHYHFjck1bl1wNEFBdo4
         rtzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796122357; x=1796727157;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=erqLXmzZAMcCPqAkV2bx+exQ4IPkBtvm5WAzS8N5F90=;
        b=gITmulUrs/B6YjIU7z/67CkiNc4lsA2S3/PtYX3hUJe1Mzd+a4eBvUYu1AkuJ8sCZj
         D7hkvGAF7vsiLbQGOfST+y9Ou+IECW0KiIPAnOPArNu0NH1OLP1V3uIteuaUSKQ8Hhph
         ZUwmj1VySntymc6+tdshGIW8LHV2a3WzX0BUpc8GxktGwVfjpxpz2XGWCgr+61wQJp3M
         Ax/kfl9f8lvCFYqw0J9ThQe9EROk50/CAKJtB2L/8I1wxoqMqtG/XmJ+xxwHJ5aJ5GwQ
         xnKz2LAtJzh7i4+Ixi15PbiMhrfX+ZSIsYuXRHcDl65arm/lQg4PeBsZPBH/rQxioSod
         ZNTg==
X-Forwarded-Encrypted: i=1; AL+hErF0vm0bilCmO1L3S5I9N5Mud3GBFjEsIEFDeLOMZRt8ICngSNk1TyZk+W9nJ4TjvKCuWOValDiYld0jauc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9J/yiuTG4xRv+8fBnwECLkdhNYi3z+cuT/8YRN0MSGusxOd+Z3
	HuG4KGRYLAEWJHIw9E6v5dPk4CxJdrXHlthaShoLIEU/pIFNUD9FhLeRcNS+2LTS9uCJqCKzcaB
	e65ZEV2CunOWwinv5YMLwGHpvf7QWcS0=
X-Gm-Gg: AZFdTZdRKXGa/C8muc9zGGRIpmIpbU+otSQu2FlG3wkB4FUU8VsgCrvKW+ObHhXkXok
	RZC7rMyvP89RcnozFhW6IiDxfjPIQlIz0uT6GZN+AiPLtkOZWNhMw7QaqtQw9UM6Ii7ZiqLxQ7H
	n8F51BbjClST8uXbBzVuzgSWZc4qYRVGRLVDQ/EmOtdpXDHEXXDz8asq6HzVBBwxbfoFEyZ2KJk
	k1utPzTpnsCMDqQq8Q/iqMMIkOKBWx9jqhumOqupz7zA4VEJVLwrngpgVKTJKD2CoFTRKiHzEbC
	d0h6JWgKATo8xBChLe/lPLA9NXO4n0kSPjU8IzTXWc73wKa4p4jE63LwPAPhjrwEuIblg8Zg1Kj
	Mf99Cban54eEaUnHmKSjjwAeoGbPbTHootoyDAWu6FqnrFIUsTs8RYFr3cvxgr0k1fj9KUo0rSU
	/SqNbOPyCTLr0=
X-Received: by 2002:a05:6820:7083:10b0:70d:7aa9:8618 with SMTP id
 006d021491bc7-71b395250fdmr22672885eaf.63.1796122357237; Tue, 01 Dec 2026
 02:52:37 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 1 Dec 2026 04:52:36 -0600
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 1 Dec 2026 02:52:20 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Tue, 1 Dec 2026 04:52:08 -0600
From: Lee Youngjoon <getfeus@gmail.com>
In-Reply-To: <CA+m4KrCh1XOQ7GzVYtUYaZ43TzXbQBf7tzhypxwVi4Mr24qYmA@mail.gmail.com>
References: <CA+m4KrCh1XOQ7GzVYtUYaZ43TzXbQBf7tzhypxwVi4Mr24qYmA@mail.gmail.com>
Date: Tue, 1 Dec 2026 04:52:36 -0600
X-Gm-Features: Aa3M54or5HV99_6bosDxp_LVtPOPx0eY9nR7fwRlo2Ynl742f0TPPyDFOt1CrbA
Message-ID: <CA+m4KrANgBTDgyKsnNHw-DKsqASBi6o=rBLJhXtCGyPa+tPr9Q@mail.gmail.com>
Subject: [PATCH v3 1/2] usb: typec: ucsi: gaokun: Distinguish empty updates
 from EC errors
To: Pengyu Luo <mitltlatltl@gmail.com>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Hans de Goede <hansg@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	"Bryan O'Donoghue" <bryan.odonoghue@linaro.org>, platform-driver-x86@vger.kernel.org, 
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

A failed port-register read returns the same sentinel as an empty update
mask. The USB notification handler then acknowledges an update without
valid register contents. Refresh also overwrites the port count used to
bound the array allocated at probe.

Validate the port count reported by the EC against the space for port
records in the D3 reply. Use that count for the lifetime of the device.
Reject inconsistent counts and out-of-range update bits before using a
port. On a connector timeout, consume only an update for that connector.

Build the PAN acknowledgment mask in the UCSI driver after selecting a
valid port. Write zero for a genuinely empty USB event. This also avoids
shifting by the negative no-update sentinel in the EC driver. Passing
the mask to the EC driver leaves it with no need for a second port count
or another D3 read.

Fixes: 00327d7f2c8c ("usb: typec: ucsi: add Huawei Matebook E Go ucsi driver")
Fixes: 7636f090d02e ("platform: arm64: add Huawei Matebook E Go EC driver")
Cc: stable@vger.kernel.org
Signed-off-by: Lee Youngjoon <getfeus@gmail.com>
---
 drivers/platform/arm64/huawei-gaokun-ec.c     | 16 ++---
 drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c   | 64 ++++++++++++-------
 .../linux/platform_data/huawei-gaokun-ec.h    |  4 +-
 3 files changed, 47 insertions(+), 37 deletions(-)

diff --git a/drivers/platform/arm64/huawei-gaokun-ec.c
b/drivers/platform/arm64/huawei-gaokun-ec.c
index ac21f732d..ed9a1deee 100644
--- a/drivers/platform/arm64/huawei-gaokun-ec.c
+++ b/drivers/platform/arm64/huawei-gaokun-ec.c
@@ -445,27 +445,21 @@ int gaokun_ec_ucsi_get_reg(struct gaokun_ec *ec,
struct gaokun_ucsi_reg *ureg)
 EXPORT_SYMBOL_GPL(gaokun_ec_ucsi_get_reg);

 /**
- * gaokun_ec_ucsi_pan_ack - Ack pin assignment notifications from EC
+ * gaokun_ec_ucsi_write_pan_ack - Ack pin assignment notifications from EC
  * @ec: The gaokun_ec structure
- * @port_id: The port id receiving and handling the notifications
+ * @mask: Bit of the port being acknowledged, or zero for an empty update
  *
  * Ack pin assignment notifications (used by UCSI subdriver).
  *
  * Return: 0 on success or negative error code.
  */
-int gaokun_ec_ucsi_pan_ack(struct gaokun_ec *ec, int port_id)
+int gaokun_ec_ucsi_write_pan_ack(struct gaokun_ec *ec, u8 mask)
 {
-	u8 ec_req[] = MKREQ(0x03, UCSI_REG_WRITE, 1);
-	u8 data = 1 << port_id;
-
-	if (port_id == GAOKUN_UCSI_NO_PORT_UPDATE)
-		data = 0;
-
-	refill_req_byte(ec_req, &data);
+	u8 ec_req[] = MKREQ(0x03, UCSI_REG_WRITE, 1, mask);

 	return gaokun_ec_write(ec, ec_req);
 }
-EXPORT_SYMBOL_GPL(gaokun_ec_ucsi_pan_ack);
+EXPORT_SYMBOL_GPL(gaokun_ec_ucsi_write_pan_ack);

 /* --------------------------------------------------------------------------
*/
 /* EC Sysfs */
diff --git a/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
b/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
index 56f8bbab9..ebb58d4f4 100644
--- a/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
+++ b/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
@@ -33,6 +33,9 @@
 #define GAOKUN_HPD_STATE_MASK	BIT(4)
 #define GAOKUN_HPD_IRQ_MASK	BIT(5)

+#define GAOKUN_UCSI_PORT_DATA_SIZE	2 /* DCC and DDI bytes per port */
+#define GAOKUN_UCSI_ANY_PORT		(-1)
+
 #define GET_IDX(updt) (ffs(updt) - 1)

 #define CCX_TO_ORI(ccx) (++(ccx) % 3) /* convert ccx to enum
typec_orientation */
@@ -217,7 +220,7 @@ static void gaokun_ucsi_port_update(struct
gaokun_ucsi_port *port,
 				    const u8 *port_data)
 {
 	struct gaokun_ucsi *uec = port->ucsi;
-	int offset = port->idx * 2; /* every port has 2 Bytes data */
+	int offset = port->idx * GAOKUN_UCSI_PORT_DATA_SIZE;
 	unsigned long flags;
 	u8 dcc, ddi;

@@ -273,23 +276,29 @@ static void gaokun_ucsi_port_update(struct
gaokun_ucsi_port *port,
 	spin_unlock_irqrestore(&port->lock, flags);
 }

-static int gaokun_ucsi_refresh(struct gaokun_ucsi *uec)
+/* Return a one-based connector number, zero for an empty mask, or an errno. */
+static int gaokun_ucsi_refresh(struct gaokun_ucsi *uec, int expected)
 {
-	struct gaokun_ucsi_reg ureg;
+	struct gaokun_ucsi_reg reg;
 	int ret, idx;

-	ret = gaokun_ec_ucsi_get_reg(uec->ec, &ureg);
+	ret = gaokun_ec_ucsi_get_reg(uec->ec, &reg);
 	if (ret)
-		return GAOKUN_UCSI_NO_PORT_UPDATE;
+		return ret < 0 ? ret : -EIO;
+	if (reg.num_ports != uec->num_ports)
+		return -EIO;

-	uec->num_ports = ureg.num_ports;
-	idx = GET_IDX(ureg.port_updt);
+	if (!reg.port_updt)
+		return 0;
+	if (reg.port_updt & ~(BIT(reg.num_ports) - 1))
+		return -EPROTO;

-	if (idx < 0 || idx >= ureg.num_ports)
-		return GAOKUN_UCSI_NO_PORT_UPDATE;
+	idx = expected >= 0 ? expected : GET_IDX(reg.port_updt);
+	if (idx < 0 || idx >= uec->num_ports || !(reg.port_updt & BIT(idx)))
+		return -ENODATA;

-	gaokun_ucsi_port_update(&uec->ports[idx], ureg.port_data);
-	return idx;
+	gaokun_ucsi_port_update(&uec->ports[idx], reg.port_data);
+	return idx + 1;
 }

 static void gaokun_ucsi_handle_usb_mode(struct gaokun_ucsi_port *port)
@@ -305,7 +314,7 @@ static void gaokun_ucsi_handle_usb_mode(struct
gaokun_ucsi_port *port)
 	port->state.mode = port->mode;
 	port->state.alt = &port->dp_alt;

-	if (idx >= uec->num_ports) {
+	if (idx < 0 || idx >= uec->num_ports) {
 		dev_warn(uec->dev, "altmode port out of range: %d\n", idx);
 		return;
 	}
@@ -321,23 +330,23 @@ static void gaokun_ucsi_handle_usb_mode(struct
gaokun_ucsi_port *port)
 					  connector_status_connected :
 					  connector_status_disconnected);

-	gaokun_ec_ucsi_pan_ack(uec->ec, port->idx);
+	gaokun_ec_ucsi_write_pan_ack(uec->ec, BIT(idx));
 }

-static void gaokun_ucsi_usb_notify_ind(struct gaokun_ucsi *uec)
+static void gaokun_ucsi_usb_notify_ind(struct gaokun_ucsi *uec, int expected)
 {
-	int idx;
+	int num;

 	if (!uec->ucsi->connector) { /* slow to register */
 		dev_err_ratelimited(uec->dev, "ucsi connector is not initialized yet\n");
 		return;
 	}

-	idx = gaokun_ucsi_refresh(uec);
-	if (idx == GAOKUN_UCSI_NO_PORT_UPDATE)
-		gaokun_ec_ucsi_pan_ack(uec->ec, idx); /* ack directly if no update */
-	else
-		gaokun_ucsi_handle_usb_mode(&uec->ports[idx]);
+	num = gaokun_ucsi_refresh(uec, expected);
+	if (!num && expected == GAOKUN_UCSI_ANY_PORT)
+		gaokun_ec_ucsi_write_pan_ack(uec->ec, 0);
+	else if (num > 0)
+		gaokun_ucsi_handle_usb_mode(&uec->ports[num - 1]);
 }

 /*
@@ -366,10 +375,13 @@ static void
gaokun_ucsi_handle_no_usb_event(struct gaokun_ucsi *uec, int idx)
 {
 	struct gaokun_ucsi_port *port;

+	if (idx < 0 || idx >= uec->num_ports)
+		return;
+
 	port = &uec->ports[idx];
 	if (!wait_for_completion_timeout(&port->usb_ack, 2 * HZ)) {
 		dev_warn(uec->dev, "No USB EVENT, triggered by UCSI EVENT");
-		gaokun_ucsi_usb_notify_ind(uec);
+		gaokun_ucsi_usb_notify_ind(uec, idx);
 	}
 }

@@ -383,7 +395,7 @@ static int gaokun_ucsi_notify(struct notifier_block *nb,
 	switch (action) {
 	case EC_EVENT_USB:
 		gaokun_ucsi_complete_usb_ack(uec);
-		gaokun_ucsi_usb_notify_ind(uec);
+		gaokun_ucsi_usb_notify_ind(uec, GAOKUN_UCSI_ANY_PORT);
 		return NOTIFY_OK;

 	case EC_EVENT_UCSI:
@@ -411,8 +423,14 @@ static int gaokun_ucsi_ports_init(struct gaokun_ucsi *uec)
 	int i, ret, num_ports;
 	u32 port;

-	gaokun_ec_ucsi_get_reg(uec->ec, &ureg);
+	ret = gaokun_ec_ucsi_get_reg(uec->ec, &ureg);
+	if (ret)
+		return ret < 0 ? ret : -EIO;
 	num_ports = ureg.num_ports;
+	if (!num_ports || num_ports > ARRAY_SIZE(ureg.port_data) /
GAOKUN_UCSI_PORT_DATA_SIZE)
+		return -EINVAL;
+	uec->num_ports = num_ports;
+
 	uec->ports = devm_kzalloc_objs(dev, *uec->ports, num_ports);
 	if (!uec->ports)
 		return -ENOMEM;
diff --git a/include/linux/platform_data/huawei-gaokun-ec.h
b/include/linux/platform_data/huawei-gaokun-ec.h
index faa15d315..9e7b8ab93 100644
--- a/include/linux/platform_data/huawei-gaokun-ec.h
+++ b/include/linux/platform_data/huawei-gaokun-ec.h
@@ -13,8 +13,6 @@
 #define GAOKUN_UCSI_READ_SIZE	(GAOKUN_UCSI_CCI_SIZE + GAOKUN_UCSI_MSGI_SIZE)
 #define GAOKUN_UCSI_WRITE_SIZE	24 /* 8B CTRL, 16B MSGO */

-#define GAOKUN_UCSI_NO_PORT_UPDATE	(-1)
-
 #define GAOKUN_SMART_CHARGE_DATA_SIZE	4 /* mode, delay, start, end */

 /* --------------------------------------------------------------------------
*/
@@ -74,6 +72,6 @@ int gaokun_ec_ucsi_write(struct gaokun_ec *ec,
 			 const u8 req[GAOKUN_UCSI_WRITE_SIZE]);

 int gaokun_ec_ucsi_get_reg(struct gaokun_ec *ec, struct gaokun_ucsi_reg *ureg);
-int gaokun_ec_ucsi_pan_ack(struct gaokun_ec *ec, int port_id);
+int gaokun_ec_ucsi_write_pan_ack(struct gaokun_ec *ec, u8 mask);

 #endif /* __HUAWEI_GAOKUN_EC_H__ */
