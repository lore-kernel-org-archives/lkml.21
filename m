Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798634689;
	b=4FrF/8GQLi+EE7yD5hvlxUL2dQU2OX/8BBV3Hq25N0X23TsCPJSTwNlQebZw7q8tcuED
	 Jcq/jNZ9G70+8fTL3/GYpHBdmKu1L5dcc35PvKHugd1gETYSzK719iJZfjk62bqdIAbvA
	 zj+HdvRBZqnCdfJ9hPOzSqmQ69NzpzrIK+eTkhFQ/uSEu3OaKF95IAaDrC1XxYrYv4z+q
	 dBeZPEzlY976+TPwQb9PEyKdlp5wy+vPMyUnW/FKKhQuTskq1vvZYkV9QHAyb0anJFth8
	 SUpISJEfh9kOPFgtAvVH1QFa5dP/aUK48pt5FNNEhTF4TKYuKOTBz+1Q5CAlNd0IBxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798634689;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=K24JRuGt45fYI/vV8lYyeu8MfQUQcfOmdi8h1+ExQMI=;
	b=M9I7DT1O1X74YdRSOwiKQYl0OvBvfZekKSgfucLL4/mKl2f7I4qB7w79F4RhIdrXYBMm
	 IESIcsa9X+j7cZVx/hdN5Whc59j3fz5d86PvUMJe9UIFjjs1KcOwNri3+KVhb5AN/srLL
	 D261mvuwB7M95l58erV6E1q8g75AYFP70FtLQbh9rtb5dTZxzO+KKr2nQCONeBmBVghjQ
	 O76AN5oXXM72kDkSN2ICJxYoUm2kOEV+CvaaIppt5v3gppyHLIe7rdtZFfERusuNtHgMK
	 iEcoJsPDnWSx5XLZfrOfhMgsmXYEDLjPBd3/jfeWZ3ifhZgloHBnN2OMIhpcKJyF7GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--miguelquintero.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SrvV0zve;
	arc=none smtp.remote-ip=209.85.214.198
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35E67606A689
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 12:44:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35E67606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--miguelquintero.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SrvV0zve
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f7e7a760e0so25752805ad.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 04:44:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798634688; x=1799239488; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K24JRuGt45fYI/vV8lYyeu8MfQUQcfOmdi8h1+ExQMI=;
        b=SrvV0zve+3opZ2uHo+wm0OVXV/FvYBw+Gmb10VZkEitWE0gCN/ruQwHpQ8RuA5ZRDt
         oIctpq4t/ohkpIF4KbbVbLElV7TUPPesQrFsilOBIdsCa1MHO9fBXNmS3BmEL9pWpoG3
         5N4DCiVnAaeYhzDLAT8C21dxHpW0lS2DRpSD9L36q5ErTH2TrolwleTYHpQOtGiCy7Te
         w2gwxrRphNhpy1Y9NfTxmHj4ccsh93pDTQcOhLC+wEAaIk0u3bIVimUIgazoQrZnOP+0
         WmKJGDF9H3XD0oV3LXOkoMu2QcYIRaWRscO1i8NTMcaTZ6oqpllJGHJVLx7b4uBZyEQN
         iICw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798634688; x=1799239488;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K24JRuGt45fYI/vV8lYyeu8MfQUQcfOmdi8h1+ExQMI=;
        b=2Y+4enFdwI5slBdm5zcW32cYFkXLRKHhJiSP2up+W5nsVwwa40qyosGa8YcXcGUaMj
         L8mPTOoqXPzjBbLc5ovL8b6LD+yeVc6elb01PTWlBRbou+/L99W47LWHYeDOAGQeUzCl
         vblOIRhG8R2leLXsg5eJt3IkoBIFqIRIth5e00DZJMpaT6W0UpvW9byMwpJtHNNCs93Y
         Ow3wEyECkiUtsAtgbLDVVJXKDP7oBhPC3ELnxUy/v22DMZyBnwS/XbWkK4kezzuLxCWT
         Nv4x+bnmXgPgMrbLwYRUSzVtz5G4o4v78SRmf2PNTkFuRfu9pbuC00mScn3oi2JV/r/a
         q9IQ==
X-Forwarded-Encrypted: i=1; AL+hErG1UC2+5Nv/ga28qoGpghAcCfuMjC2tpJ9rr8UbGHlYiDRrJ1YB1ey+xBReB7lIOT2wlXZ1Bc0Zl4k9Llo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFuplnZARw5sXxAL1OAI5VeeCZlyb3csPsZh9zx15DmeEOb3ZOX
	u8MwLgkr+h0VjaAetr3vxxPm7PwepqO+ydU7GQIqyPp/YTDLmc9HSefg7ADN/NXt++zvnlrag1A
	58QCMP8Oq8Z3FZdwCw0HsHkEnLUo7vmAHJH9Xpw==
X-Received: from plhv4.prod.google.com ([2002:a17:903:2384:b0:2f8:6c18:7301])
 (user=miguelquintero job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:1b6d:b0:2ef:d46a:aa2b with SMTP id d9443c01a7336-2f772140fcdmr184970435ad.38.1798634688338;
 Wed, 30 Dec 2026 04:44:48 -0800 (PST)
Date: Wed, 30 Dec 2026 12:44:32 +0000
In-Reply-To: <20261230124433.755319-1-miguelquintero@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261230124433.755319-1-miguelquintero@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261230124433.755319-4-miguelquintero@google.com>
Subject: [PATCH v1 3/4] platform/chrome: cros_usbpd_notify: Defer until EC registered
From: Miguel Quintero <miguelquintero@google.com>
To: Benson Leung <bleung@chromium.org>, Tzung-Bi Shih <tzungbi@kernel.org>, 
	chrome-platform@lists.linux.dev
Cc: Guenter Roeck <groeck@chromium.org>, 
	"=?UTF-8?q?=C5=81ukasz=20Bartosik?=" <ukaszb@chromium.org>, Andrei Kuchynski <akuchynski@chromium.org>, 
	Jameson Thies <jthies@google.com>, Ivan Chen <yulunchen@google.com>, 
	Matt Davis <mattedavis@google.com>, linux-kernel@vger.kernel.org, 
	Miguel Quintero <miguelquintero@google.com>
Content-Type: text/plain; charset="UTF-8"

From: Ivan Chen <yulunchen@google.com>

cros_usbpd_notify_probe_acpi() currently checks only that
dev_get_drvdata(dev->parent) is non-NULL when GOOG0003 is a child of
GOOG0004. Because cros_ec_lpc sets drvdata before cros_ec_register()
completes, parallel module loading allows cros_usbpd_notify to finish
probing and install its ACPI notify handler while the parent EC is still
initializing.

If a PD host event arrives before cros_ec_register() completes,
cros_usbpd_notify_acpi() sends EC_CMD_PD_HOST_EVENT_STATUS concurrently
with EC initialization (and if cros_ec_register() subsequently fails,
cros_usbpd_notify is left holding a dangling ec_dev pointer freed by
devm).

Match cros_ec_keyb by also checking cros_ec_device_registered(ec_dev)
and returning -EPROBE_DEFER until the parent EC device has finished
registration.

Fixes: e4ee0bb077cd ("platform/chrome: cros_usbpd_notify: defer probe when parent EC driver isn't ready")
Signed-off-by: Ivan Chen <yulunchen@google.com>
Signed-off-by: Miguel Quintero <miguelquintero@google.com>
---
 drivers/platform/chrome/cros_usbpd_notify.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/platform/chrome/cros_usbpd_notify.c b/drivers/platform/chrome/cros_usbpd_notify.c
index 1d82c74583cb..80e5a27f92b4 100644
--- a/drivers/platform/chrome/cros_usbpd_notify.c
+++ b/drivers/platform/chrome/cros_usbpd_notify.c
@@ -118,15 +118,15 @@ static int cros_usbpd_notify_probe_acpi(struct platform_device *pdev)
 	 * child of GOOG0004. On older devices without that hierarchy the
 	 * parent may be bound to an unrelated driver (e.g. the ACPI EC
 	 * driver for PNP0C09), so don't touch its driver data and continue
-	 * without an EC pointer. If GOOG0003 is a child of GOOG0004 and we
-	 * can't get a pointer to the Chrome EC device yet, defer the probe.
+	 * without an EC pointer. If GOOG0003 is a child of GOOG0004 and the
+	 * Chrome EC device is not registered yet, defer the probe.
 	 */
 	ec_dev = NULL;
 	parent_fwnode = fwnode_get_parent(dev->fwnode);
 	parent_adev = to_acpi_device_node(parent_fwnode);
 	if (parent_adev && acpi_dev_hid_match(parent_adev, CREC_DRV_NAME)) {
 		ec_dev = dev_get_drvdata(dev->parent);
-		if (!ec_dev) {
+		if (!ec_dev || !cros_ec_device_registered(ec_dev)) {
 			fwnode_handle_put(parent_fwnode);
 			return -EPROBE_DEFER;
 		}
-- 
2.98.0.rc2.307.g244b56dba8-goog

