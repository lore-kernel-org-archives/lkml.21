Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797487010;
	b=FZ+7H0z/nq/gcq0BG28W/88XEzZ1OQ1ELqKkL0SmCe6XZc4Bq6alTJK4a5dRVBs8tnxQ
	 u2KdRsrGIdMW68r2jgZAjyv1t85T4eUrOoSks0dMeQlf5LNFgGbzZT/jkFCkDrmVPe1o1
	 GgiJyxlB+2KVwYlvlO56WLaQdk2sgJAfEeMYzJTmjTQvF9iAgIVQuvsioRgi9R5aNUWmK
	 Vi84n5fGZcSpCGgL27f+WR6uD5HA2kocE9t/Idjqxm3ulpJvs/3A9tJmKbctxsT228Dhw
	 BBQhouSyamf/UWKdSp+6kQVGq+tyj7QfC0d9GuP6egD2iN4LNZcmtyTIcSMHVMBtBhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797487010;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=aYZXezKQxUR0wO6xPoUGrAt78SMKqTIdPPSE1p3EJ2w=;
	b=kRjBGBIdCP+kukCHqQVORQBboBWhICY64vbZYryaq3PfQExtIKRJdp17MHkamlQGp+M0
	 vSMjL16b7nc1QSn57bsNdzPf0ONQV/y5qvzmZfuu/tzs0ZKjH5zMTtS/EmDwvBDVsCnxz
	 DAD9CVd36h2JV0+yh5CAU/pEyiJMCP3qIyNySSA24k3py+F80tsf/6iAP55YvhtXgqg0N
	 GBdd6+wXUDjyeIR6X0CfKJm7Wn2tYq4tc4rcSNbd8LKoJ8NQBQylDPekezdzp/A8g91DC
	 Oz/m/ZT9nxNLmmcYTM5XL3DItc56gIO3TLB8WQf0QIA2kpF7Gi8Jw5e4uP/H1oAY59A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--madhavadas.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lzwnmEDQ;
	arc=none smtp.remote-ip=209.85.219.71
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69DC2606A331
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 05:56:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69DC2606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--madhavadas.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lzwnmEDQ
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-921db6a9009so5118326d6.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 21:56:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797487008; x=1798091808; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aYZXezKQxUR0wO6xPoUGrAt78SMKqTIdPPSE1p3EJ2w=;
        b=lzwnmEDQjJEJP0YuGMvHijlhxRwRS45DoWRne0/dpmfqvmmnmnWIPJHdimovOlIo78
         Y4EqbPQxMWb/7ypy0LIM36T82+HFSqkLnyzFFFy44UPhYY+pgOP0k7DzYULHVpa0Fe8m
         D1+wxrwkBma/oOTNu/ron4UXr5Qp4wqKMAxX+XFwNFX9GK8j99jl/fpfjojizRoqrSzV
         1o0JqBIDhvJyIgAIqUDnC/79PUUSms2rL4Vi4IlVM08LReVfRHhrDDJIDroRVAn0QH/m
         zs+x3VRBg5bgFstFcEXUM5hjTk/OQe2Yt2RaeaRjE/Eqw/wRkZra9A4BvHW0AMxJwMhd
         zwOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797487008; x=1798091808;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aYZXezKQxUR0wO6xPoUGrAt78SMKqTIdPPSE1p3EJ2w=;
        b=Hk4Sempar8rAq2GWq9y6J4yTRUFlZZGDnFJlsiqNA8gM2fR6y0y/+a47pcwYiiswpw
         OgoqladV7n+KK9lVQe1K1qvU5O+XGoleiTR9ccCJLXVAai5lzlOfyrAEoMSTGmnLGj0C
         0o4ZVEP/8KZaA7R5vXyiB1Hb29Wrr8DMFFpr1l5H73J3KXixdWF5guBEDnpK+sQwEcnp
         Jp5kURl5/pmuowMHQIszJWkAVUL3dcD0VXuIcqJ0wkxO2Ep5hlBRbqZTUxiPr0BI9WYS
         j4jh3C/+xFTBfEKuGe/sI0ISD3pAp8a3hTyuVyjjz2KQDNn/Y/rKVs2djCSFf5ycN2R1
         bcUQ==
X-Forwarded-Encrypted: i=1; AL+hErFxCkizFDNE1M3PF2r9A5xXFIT9fUUQXmIWq5HeQ8qinXBIAEPLb5RSoVaY3lDfmN67SO7NOjNM7iLIQtY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJBpmy34saaKGteUurCMrRyVyBtvFL3BMfeheMqsZ+nIjMtIWb
	hnDUqsM2V8UyGVLjIchVJUd5T3JNIZ0VG0oki29MfDef/YXr/dMtmniVVm9MoZqR7cEvBLoLEK8
	1zhsbPEqJ/xqCKOV+9AuxCg==
X-Received: from qvbdw3.prod.google.com ([2002:a05:6214:a03:b0:923:d46c:fed7])
 (user=madhavadas job=prod-delivery.src-stubby-dispatcher) by
 2002:ad4:5d44:0:b0:921:d2af:b99e with SMTP id 6a1803df08f44-924535ec100mr15098476d6.34.1797487008128;
 Wed, 16 Dec 2026 21:56:48 -0800 (PST)
Date: Thu, 17 Dec 2026 05:56:44 +0000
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
Message-ID: <20261217055646.2906771-2-madhavadas@google.com>
Subject: [PATCH 1/2] usb: typec: ucsi: Handle GET_ERROR_STATUS as a bitmask
From: Madhavadas Pottekkat <madhavadas@google.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Benson Leung <bleung@chromium.org>, Jameson Thies <jthies@google.com>, 
	Dmitry Baryshkov <lumag@kernel.org>, Prashant Malani <pmalani@chromium.org>, 
	Guenter Roeck <linux@roeck-us.net>, Madhavadas Pottekkat <madhavadas@google.com>
Content-Type: text/plain; charset="UTF-8"

Per the UCSI specification, the Error Information field returned by
GET_ERROR_STATUS is a 16-bit bitmask rather than a single enum value,
and a PPM may set multiple error bits simultaneously (for example,
UCSI_ERROR_OVERCURRENT | UCSI_ERROR_CC_COMMUNICATION_ERR = 0x90).

ucsi_read_error() currently evaluates the returned value with a scalar
switch statement. When multiple error bits are set, execution falls
through to the default branch, logging "unknown error" and returning
-EIO instead of reporting each set condition and returning an
appropriate error code such as -ECOMM.

Evaluate all defined UCSI_ERROR_* bits with bitwise checks so every
active condition is logged, specific errno mappings (-EINVAL, -EPERM,
-EOPNOTSUPP, -ECOMM, -EPROTO) are preserved for both single-bit and
composite error masks, and zero or unknown error bits are logged at the
end before returning.

Fixes: c1b0bc2dabfa ("usb: typec: Add support for UCSI interface")
Cc: stable@vger.kernel.org
Assisted-by: Google Gemini
Signed-off-by: Madhavadas Pottekkat <madhavadas@google.com>
---
 drivers/usb/typec/ucsi/ucsi.c | 74 +++++++++++++++++++----------------
 1 file changed, 41 insertions(+), 33 deletions(-)

diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
index 9e453d216c16..dbf3a80c9561 100644
--- a/drivers/usb/typec/ucsi/ucsi.c
+++ b/drivers/usb/typec/ucsi/ucsi.c
@@ -168,6 +168,21 @@ static int ucsi_run_command(struct ucsi *ucsi, u64 command, u32 *cci,
 
 static int ucsi_read_error(struct ucsi *ucsi, u8 connector_num)
 {
+	const u16 driver_bug_errors = UCSI_ERROR_INVALID_CON_NUM |
+				      UCSI_ERROR_UNREGONIZED_CMD |
+				      UCSI_ERROR_INVALID_CMD_ARGUMENT;
+	const u16 known_errors = driver_bug_errors |
+				 UCSI_ERROR_INCOMPATIBLE_PARTNER |
+				 UCSI_ERROR_CC_COMMUNICATION_ERR |
+				 UCSI_ERROR_DEAD_BATTERY |
+				 UCSI_ERROR_CONTRACT_NEGOTIATION_FAIL |
+				 UCSI_ERROR_OVERCURRENT |
+				 UCSI_ERROR_PARTNER_REJECTED_SWAP |
+				 UCSI_ERROR_HARD_RESET |
+				 UCSI_ERROR_PPM_POLICY_CONFLICT |
+				 UCSI_ERROR_SWAP_REJECTED |
+				 UCSI_ERROR_REVERSE_CURRENT_PROTECTION |
+				 UCSI_ERROR_SET_SINK_PATH_REJECTED;
 	u64 command;
 	u16 error;
 	u32 cci;
@@ -179,49 +194,42 @@ static int ucsi_read_error(struct ucsi *ucsi, u8 connector_num)
 	if (ret < 0)
 		return ret;
 
-	switch (error) {
-	case UCSI_ERROR_INCOMPATIBLE_PARTNER:
-		return -EOPNOTSUPP;
-	case UCSI_ERROR_CC_COMMUNICATION_ERR:
-		return -ECOMM;
-	case UCSI_ERROR_CONTRACT_NEGOTIATION_FAIL:
-		return -EPROTO;
-	case UCSI_ERROR_DEAD_BATTERY:
-		dev_warn(ucsi->dev, "Dead battery condition!\n");
-		return -EPERM;
-	case UCSI_ERROR_INVALID_CON_NUM:
-	case UCSI_ERROR_UNREGONIZED_CMD:
-	case UCSI_ERROR_INVALID_CMD_ARGUMENT:
+	if (error & driver_bug_errors)
 		dev_err(ucsi->dev, "possible UCSI driver bug %u\n", error);
-		return -EINVAL;
-	case UCSI_ERROR_OVERCURRENT:
+	if (error & UCSI_ERROR_DEAD_BATTERY)
+		dev_warn(ucsi->dev, "Dead battery condition!\n");
+	if (error & UCSI_ERROR_OVERCURRENT)
 		dev_warn(ucsi->dev, "Overcurrent condition\n");
-		break;
-	case UCSI_ERROR_PARTNER_REJECTED_SWAP:
+	if (error & UCSI_ERROR_PARTNER_REJECTED_SWAP)
 		dev_warn(ucsi->dev, "Partner rejected swap\n");
-		break;
-	case UCSI_ERROR_HARD_RESET:
+	if (error & UCSI_ERROR_HARD_RESET)
 		dev_warn(ucsi->dev, "Hard reset occurred\n");
-		break;
-	case UCSI_ERROR_PPM_POLICY_CONFLICT:
+	if (error & UCSI_ERROR_PPM_POLICY_CONFLICT)
 		dev_warn(ucsi->dev, "PPM Policy conflict\n");
-		break;
-	case UCSI_ERROR_SWAP_REJECTED:
+	if (error & UCSI_ERROR_SWAP_REJECTED)
 		dev_warn(ucsi->dev, "Swap rejected\n");
-		break;
-	case UCSI_ERROR_REVERSE_CURRENT_PROTECTION:
+	if (error & UCSI_ERROR_REVERSE_CURRENT_PROTECTION)
 		dev_warn(ucsi->dev, "Reverse Current Protection detected\n");
-		break;
-	case UCSI_ERROR_SET_SINK_PATH_REJECTED:
+	if (error & UCSI_ERROR_SET_SINK_PATH_REJECTED)
 		dev_warn(ucsi->dev, "Set Sink Path rejected\n");
-		break;
-	case UCSI_ERROR_UNDEFINED:
-	default:
+
+	if (error & driver_bug_errors)
+		ret = -EINVAL;
+	else if (error & UCSI_ERROR_DEAD_BATTERY)
+		ret = -EPERM;
+	else if (error & UCSI_ERROR_INCOMPATIBLE_PARTNER)
+		ret = -EOPNOTSUPP;
+	else if (error & UCSI_ERROR_CC_COMMUNICATION_ERR)
+		ret = -ECOMM;
+	else if (error & UCSI_ERROR_CONTRACT_NEGOTIATION_FAIL)
+		ret = -EPROTO;
+	else
+		ret = -EIO;
+
+	if (!error || (error & ~known_errors))
 		dev_err(ucsi->dev, "unknown error %u\n", error);
-		break;
-	}
 
-	return -EIO;
+	return ret;
 }
 
 static int ucsi_send_command_common(struct ucsi *ucsi, u64 cmd,
-- 
2.98.0.rc1.299.g237ac43ce3-goog

