Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797488825;
	b=qOpWHs2q7NtGr/PvD7qZaXK9xGdZgTfD/EYw4egrBHARaulEVEq7bDFuLEQn1P/n66UO
	 rMVe/PAguRxzZjF+JL3J97g2b0b9EmRcNDPfZ0IhrHG1KRU1iFeWAWe8nIg4yxNLcOaqL
	 NxHltcBaNLBF9HTTNuTaH6SOwuns5E/ca5xcWN6bn02C5rr7PGB0W+QW3tfekXl9Hjx7+
	 JUFrTslcMcxm4kDLWJE7xAvIPykoPvTZaVLQRH6cpNgJgqCbCxTHY5iNrw2/2vEWi8QN/
	 Ta6KoXUerC8ah4ntashdRKNGDHk6i94FLskCvamPZqisev+O0Lh80Xm+M2U3RmIqm/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797488825;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=CDSDiRDCsMTp//G6FX7c+3Ms4SlOxylVFFUKkI5jaQ0=;
	b=Wp4uZKgGI+neUaK4ddAaBI+Kma6BxAFsCi+VfWC21hUIlMovNlMypK+/Q+p2BQbB1P+D
	 wih+trNy7zk99KplDUwjWuDa0xdcYd32cHaiX2UnCnID0QJuTpNxCv732cTf3DlqDcJ6v
	 oDC1OdNHHIlW/qA6w6dDD/4bAiNo8NoehA/HGRlC0K1O+54Qd5IOiUr5LqDbP/G4XCkT0
	 1XpboKgrNx3rUKPXjSo6NxsOzGbKHiXlmwQtOb7SKVId/G4iZV/i8m1mgythjmsa8BSKu
	 X/gkkRG8l5VLgHaHK5AslktM3TgQNXVKcgZ9YkfW/731m9h2EaPYRMoJlgVrTJHKYzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--madhavadas.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bAU9yWZz;
	arc=none smtp.remote-ip=209.85.219.71
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5E6D606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:27:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5E6D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--madhavadas.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bAU9yWZz
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-921d32919a3so8811976d6.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:27:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797488824; x=1798093624; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CDSDiRDCsMTp//G6FX7c+3Ms4SlOxylVFFUKkI5jaQ0=;
        b=bAU9yWZz8+/4rBEjjotez9gS5eLfrYmSp29vEaIqV9yPDHfG2QI6qLsIF4LgYp0vIH
         xmcS/rYGvouiEOcN3u4k38xfSX0LsS79UXQXR/aV/6aURRbIlVUI2lDq/xwdBnSAJ3CT
         azGDCjDQcfGO9N5QgnH6gEMc1qnxzbdHkzJItP7DXUdpIrmV9MtofgEwVY7B1Qs1aLwx
         43fpWXnTrKfi2VDuQXxrGXAoJVqv3ldPTpINUKIOE9iWHDjBl++HEEfjhhoVpW1fYGM3
         ixjYeG8UA5+S9qbv4QRcmBBbP8N0DybHCIQ9Cpo3NLuhPFcvsM5Enl2iSwTMdFnMQHiv
         GkRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797488824; x=1798093624;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CDSDiRDCsMTp//G6FX7c+3Ms4SlOxylVFFUKkI5jaQ0=;
        b=WONTGYbvhb/RfQG3ea6wV/uS+sf8YKcHb31fpcOfy8HtHav+tIC/cRuzMR+0HlBnWw
         UDwZslfFMxkUxr1ARHTF/aNa8AczsVwDVFMOYnfDyMIKjwl2WAUX0W4Cp65QGB3wDd9L
         XG91rWsEH4UYPbPuvsCam2/46B8jgAN3C3jFFmvKxa6J8Ya1ADqbRR5Vg6vFC3Ww0fAH
         eArQDRM/CmxD/kjk6nldASrnl8YE/9qnTUEs8yU2PdvImnJfAR4txBorqReFT4F5S07U
         N5A3fNaZ6lG7aBol3BODIb+7Y4im0gY3dg5ZHiWkfEFHHmTXTXs8t3dMPVopMX+3vLop
         tazw==
X-Forwarded-Encrypted: i=1; AL+hErFN77jUZ9JQ0TVNKEclAgS61ywbHaB0frwolfuDl9RSL1npbTXu5z5dOnB0l6OB4lcHUOlHXpuzNOnugAs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEyEoX3Z9fmtGwJkSEvugceNPo4R1SwnrQA8O5syVcWmYxUw+k
	ZtF+NfrcrgPCag3lwwwAOkkaGUSUuIApdjlnPdwcDh1wNVjA/OUuiDryUJXoklckbwP4piXmsoO
	HLNDBvvW8VybmNnzzxgHdEw==
X-Received: from qvwt6.prod.google.com ([2002:a05:6214:1546:b0:921:e08:1d9a])
 (user=madhavadas job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:e85:b0:921:4cf4:5472 with SMTP id 6a1803df08f44-9245335f551mr15341356d6.18.1797488823375;
 Wed, 16 Dec 2026 22:27:03 -0800 (PST)
Date: Thu, 17 Dec 2026 06:26:49 +0000
In-Reply-To: <20261217062650.2954177-1-madhavadas@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217062650.2954177-1-madhavadas@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217062650.2954177-2-madhavadas@google.com>
Subject: [PATCH v2 1/2] usb: typec: ucsi: Handle GET_ERROR_STATUS as a bitmask
From: Madhavadas Pottekkat <madhavadas@google.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Benson Leung <bleung@chromium.org>, Andrei Kuchynski <akuchynski@chromium.org>, 
	Madhavadas Pottekkat <madhavadas@google.com>, stable@vger.kernel.org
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
2.98.0.rc1.278.g4ba0cf19fe-goog

