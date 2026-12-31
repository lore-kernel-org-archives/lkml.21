Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798746067;
	b=lYKgDO9z2v7XYwzEnG5SLmBzLitbfV7Z0F9tFnvIvGI7neppzOsL1SBz3mJqwGMzhR0L
	 DoDJj+l8swRRhOQIrLStcm7mT2n9YJehkxYaOnrEud6QAcQJnImzfqI8ng9RNP25hT1sw
	 toDa03yqSEIMZuFexRRf50dMRRixSoVIYAYKlZ0AwxZzjKkuUJM7jleFwG1sY+Fz4YcUS
	 oXyzXE2spWromh/HotdlThw45Uug43x+msxXlYwVvgDjahEh0DJiYcj6jan1aGfk1HLib
	 fyf9gBvxnjfDSJM3EGZM+Cq6WgibPeq21J5vEgoXmhlh9aNXmQaMoXZvsJGdiy+8zxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798746067;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:Received:Message-ID:From:To:Cc:Subject:
	 Date:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=L2IDq2enqHGmxWmyWahn5hkRjoBBmt267IAL4SqVvIQ=;
	b=Cmz3YKHnMSAuaoVikk1Qww/AYOpVGvq3IOONk+6/IfqRt3B+KgecMmlWSD3wGqL+Ggtv
	 T4iFPR4+nguMt4jBUJSKC1pNnv/cAxiuXBE7jMkLqCl3//SxN+PuwP/JgGfgI5ivKvMDk
	 qNpYUwARRZ7UVResPrmezd5SzpwZHnw+R358ylJ05BBTSdH6X4W8zdqRw6TfPG4H15oK2
	 mn8N8jAaRkmZxr2xKGs2BJJ3AAh/6VgHIalDY1EIc5iHcCSXY9IZIO7WiN+N3ovaLcG1w
	 aTbBNyBUaKU8wiRafC98vF0u5YrDoNaSfm1NzmoSbDzPaqj7niOL5picmo6YngE5+mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=robsoncassiano.software;
	spf=pass smtp.mailfrom=cf-bounce.robsoncassiano.software;
	dkim=pass header.d=robsoncassiano.software header.i=@robsoncassiano.software header.a=rsa-sha256 header.s=cf-bounce header.b=CCg1KEqz;
	dkim=pass header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=KJh+oASy;
	arc=none smtp.remote-ip=104.30.16.69
Received: from bg-gj.cloudflare-smtp.net (bg-gj.cloudflare-smtp.net [104.30.16.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35DB9606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 19:41:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35DB9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=robsoncassiano.software
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.robsoncassiano.software
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=robsoncassiano.software header.i=@robsoncassiano.software header.a=rsa-sha256 header.s=cf-bounce header.b=CCg1KEqz;
	dkim=pass (2048-bit key) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=KJh+oASy
DKIM2-Signature: i=1; m=1; t=1798746066; d=robsoncassiano.software; mf=PGIx
	YXVrczVtbXQ2NmNzaWt2bW1hcXpheXdwM2JqcDZhY3U0b20zZ2ZxbDR3emhxaXhwaXFAY2Yt
	Ym91bmNlLnJvYnNvbmNhc3NpYW5vLnNvZnR3YXJlPg==; rt=PGxpbnV4LWtlcm5lbEB2Z2Vy
	Lmtlcm5lbC5vcmc+; s=cf-bounce:rsa-sha256:hxjdLKPruLigPg/FAKfhej/8BnK1YNUk
	TIhuNTxR8fKSBnVxPdfVdZYWRz5VP5ENK+r56nNvSVOk6BxxGUnWrdMwBioaeP4ZtdwN8ySk
	stUGoohIoIhWdaheK6eqfsikvZoN2SeKtpiNm2+WlzX2mDKFH/3AFNgYQc+LYpzVEjyZVvAI
	RZd4TYVgoOvt9bp2IpY39iRLSdgf8vkw5LYnnJVlviLd7/jmyuwDrdNrs1rZhq2W9SfwdYzJ
	VGQMzlbC+aRWv0TEZ3dEIx+sisePsg0NP6vTg8yZK/bCV88kLpQaRcrnY3EYECZgzwBD8pph
	zRvGONzbdNEqeOyvKj9iCw==;
Message-Instance: m=1; h=sha256:SEK6r9Tz34LdNYctPibylyH61WFLXc7T0Lspa/9A
	emU=:KpEyuZMnsm0NZTRdxIVbTRm6Vg9VybR4qCrnGfWGX7U=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=robsoncassiano.software; c=relaxed/relaxed;
	h=Date:Subject:Cc:To:From:Feedback-ID:from:reply-to:resent-date
	:resent-from:resent-to:resent-cc:in-reply-to:references:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1798746066; x=1799350866; bh=
	L2IDq2enqHGmxWmyWahn5hkRjoBBmt267IAL4SqVvIQ=; b=CCg1KEqz7ewVqZHYpT6hIs6yFyo
	uTd77U29Tu+LfcEtC3/pgg7JnqZNZBT2FiL16UDWjbnozs2tXuM1TJhhODD6A5q78UssTBggcfg
	U1QJUyIFCSqx3HNV0ux86wC8bJGrNxMwbc/wnQ9xKuLiRlOiFg3HTXWl931L7ePAwaUPCIkEVUl
	P+bHkc4xR2rGwXT4fi0cN+He7HsVqwCSr2jAhO9v/rvbEtSr3oiN46OwEyQOcB+MDYUzzZElHxO
	NaRAbtY9sgC1FtQpWMo1v4sKHJrXMBSqjy8WYw+rPLNsR3NBkV6Qkyhbwzk4n7HSbe8JjXGEQ5D
	oic8yAbmTERvGDw==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=Date:Subject:Cc:To:From:Feedback-ID:from:reply-to:resent-date
	:resent-from:resent-to:resent-cc:in-reply-to:references:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1798746066; x=1799350866; bh=
	L2IDq2enqHGmxWmyWahn5hkRjoBBmt267IAL4SqVvIQ=; b=KJh+oASyzSHZJAniHSvxzlrz8p3
	GIJRVIOv9n1PadGP+AW0zfvH+kQnvMBmcJ5nkAoXJ3uM6+8U7ESSb2cp8dokSOk9chf5G8ucUqQ
	or0wBficBYUncNMU7abTmF4IBpIPPNzQ53d8wXrqcowqDxQqpeNVUNr09H/JgDJ8BiNBecM/D3R
	GIdUoFDtSgmAgzlsapUHzmip/jFpcQw98c6i88E+DW8HDjBjY0v2iEmytKtj7KpAb7fVoHYvOZ/
	EMiwAzibDLvRdKslf/E2eMN6xtLGxL4ub5PX03wD9pPSHe5xbzGQH6y9G4Wz213xCHw/MQZOEho
	FCn7G+VI1EW+J6w==;
Feedback-ID: robsoncassiano.software:5:5:Cloudflare
Received: from authenticated-submission.invalid
        by mx.cloudflare.net (Cloudflare Email Submission) with ESMTPSA id LiWv4IxA7zKN; Thu, 31 Dec 2026 19:40:50 +0000
Message-ID: <8483YivCRk0gvdubbt9SM0WR4p8wdMS872l2@robsoncassiano.software>
From: Robson Cassiano <linux@robsoncassiano.software>
To: josh@joshuagrisham.com,
	hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Robson Cassiano <linux@robsoncassiano.software>
Subject: [PATCH] platform/x86: samsung-galaxybook: Fix use of input device in ACPI notify handler
Date: Thu, 31 Dec 2026 16:40:26 -0300
X-Mailer: git-send-email 2.98.0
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

The ACPI notify handler is installed at the start of probe, before the
input device is allocated and before the hotkey work items are
initialized. Since it started to handle the hotkey notifications, a mic
mute (0x6e) or camera (0x6f) notification that arrives during probe
dereferences a NULL input device:

  BUG: kernel NULL pointer dereference, address: 0000000000000028
  Workqueue: kacpi_notify acpi_os_execute_deferred
  RIP: 0010:input_event+0x5d/0x140
   galaxybook_acpi_notify+0x86/0x180 [samsung_galaxybook]

The devres order makes removal wrong as well: the handler is removed only
after the input device has been freed and the work items have been
cancelled, so a notification in that window uses the freed input device
or queues work again.

Install the handler as the last step of probe. Everything it uses then
exists before it can run, and devres removes it first.
acpi_remove_notify_handler() waits for running handlers, so nothing can
queue work after it has been cancelled.

Notifications that arrive before the end of probe are now ignored.

Both cases were reproduced in QEMU with a mock SAM0429 device whose CSFI
method raises notification 0x6e, once while the keyboard backlight is
being enabled and once while it is turned off during removal. Without
this change the first one oopses and the second one hangs with slab
poisoning enabled; with it, both complete.

Also tested on a Galaxy Book3 360 (NP750QFG, SAM0429) with Linux 7.4:
repeated load and unload, the camera hotkey and the performance mode
hotkey work. The mic mute hotkey produced no event from this driver on
that model, so the crash itself was only reproduced in QEMU.

The bug was found, and this patch, its changelog and the reproducer were
written, with Claude Code (claude-opus-5-6), by asking it to review the
drivers used by a Galaxy Book3 360 (NP750QFG).

Fixes: 90dc96c61be3 ("platform/x86: samsung-galaxybook: Handle ACPI hotkey notifications")
Signed-off-by: Robson Cassiano <linux@robsoncassiano.software>
---
 drivers/platform/x86/samsung-galaxybook.c | 32 ++++++++++++++++-------
 1 file changed, 23 insertions(+), 9 deletions(-)

diff --git a/drivers/platform/x86/samsung-galaxybook.c b/drivers/platform/x86/samsung-galaxybook.c
index 9e4f5de..6f3d073 100644
--- a/drivers/platform/x86/samsung-galaxybook.c
+++ b/drivers/platform/x86/samsung-galaxybook.c
@@ -1321,6 +1321,19 @@ static void galaxybook_acpi_remove_notify_handler(void *data)
 				   galaxybook_acpi_notify);
 }
 
+static int galaxybook_acpi_install_notify_handler(struct samsung_galaxybook *galaxybook)
+{
+	acpi_status status;
+
+	status = acpi_install_notify_handler(galaxybook->acpi->handle, ACPI_ALL_NOTIFY,
+					     galaxybook_acpi_notify, galaxybook);
+	if (ACPI_FAILURE(status))
+		return -EIO;
+
+	return devm_add_action_or_reset(&galaxybook->platform->dev,
+					galaxybook_acpi_remove_notify_handler, galaxybook);
+}
+
 static void galaxybook_acpi_disable(void *data)
 {
 	struct samsung_galaxybook *galaxybook = data;
@@ -1343,15 +1356,6 @@ static int galaxybook_acpi_init(struct samsung_galaxybook *galaxybook)
 	if (err)
 		return err;
 
-	status = acpi_install_notify_handler(galaxybook->acpi->handle, ACPI_ALL_NOTIFY,
-					     galaxybook_acpi_notify, galaxybook);
-	if (ACPI_FAILURE(status))
-		return -EIO;
-	err = devm_add_action_or_reset(&galaxybook->platform->dev,
-				       galaxybook_acpi_remove_notify_handler, galaxybook);
-	if (err)
-		return err;
-
 	err = galaxybook_enable_acpi_notify(galaxybook);
 	if (err)
 		dev_dbg(&galaxybook->platform->dev, "failed to enable ACPI notifications; "
@@ -1434,6 +1438,16 @@ static int galaxybook_probe(struct platform_device *pdev)
 		return dev_err_probe(&galaxybook->platform->dev, err,
 				     "failed to initialize i8042_filter\n");
 
+	/*
+	 * The notify handler uses the input device and the hotkey work items, so
+	 * it must be installed after they are set up and removed before they go
+	 * away.
+	 */
+	err = galaxybook_acpi_install_notify_handler(galaxybook);
+	if (err)
+		return dev_err_probe(&galaxybook->platform->dev, err,
+				     "failed to install ACPI notify handler\n");
+
 	return 0;
 }
 

base-commit: 47c288728a64eb14e1a8f739bcb6309dcb0173e7
-- 
2.98.0


