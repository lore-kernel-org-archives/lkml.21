Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796629764;
	b=n1jxj3nMxzPY4NfJ9D/eLarp2ur/sDLZV1W5GUrTHUxafNS3ICXtGFQxmsKrzr02y8N8
	 ZTK9Cg9RbFiCQNvalHdGEtM1V+paiEIMVGMHE1JOn1j6InYv31/Ue4Kdu5QPQEsja1fyp
	 CMe7O4Ey62lUU72PoAxygVA3ajdh0cJ+JYI/QxQo4LCl/ye0+IitN6+mzKrJWDuAB0SRF
	 nTVJnlImvzun6J/3MbiMYFAQIIpU8fqVKMBaGZWNUFDDyrQnfEdOmBgX3swcFLgh/3M1D
	 miv6g1eo+lYC/FwlY1PxPLGTcT2ZZQdlUQijMaaZ32fpKE0w5f6yu4DhtptaYA7rFeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796629764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=laPwZLXNorjwAa5Oj7T3IDFWinNjN36qeCGtrh4Hu5U=;
	b=n4mLiX/mdxDaSpS2LdcK5qQLj5HAusdJp62iJj+LmgWDMA5c5IBLmmetF5oZHdRFJ6xr
	 Jk6LTDEvlIe3m6aaH8IJD/Eg82220mdsmLUk2luAgT7liET/02mktUrxmID1/yeICdAnF
	 6xcmXuIxizP2vCkOd10GOQKyw8fbXJTnzm99rvXOd+Zp9JCBbiPJAkrJsUVgwDsA4E7tj
	 /y7n9BaqdqfzbBiPEAuI3c734E1BXlimTtPJyGRrDBwYggZik/VcNRTmM6MnmRXX8QVy4
	 IpKD+E82X1LJ9hDdWuVqwl7yDr0UJ0P3sdLHt0a1gcHOpjJck7VesNn9Us2MG0dgcVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=ccdUzZ8Q;
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2A73606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 07:49:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2A73606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=ccdUzZ8Q
Received: by mail-pj2-f7.google.com with SMTP id 98e67ed59e1d1-3b4be95e0afso1416624a91.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 23:49:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796629763; x=1797234563; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=laPwZLXNorjwAa5Oj7T3IDFWinNjN36qeCGtrh4Hu5U=;
        b=ccdUzZ8QpZM0GT2EwYElBqYvoxVrnkhM8erLUMXAvswnyZv6PjK5i6OWFVfpvI4FXZ
         HUgzb7uejuNpNXW3NwyjuOO35V1En++CMWPPwD5btYdYZ1QPq1+uGawRJJ7rVbFJ8jQU
         XRzZAn45bjlQacEb2VP75SJ6DpIJ21pnx1Xr0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796629763; x=1797234563;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=laPwZLXNorjwAa5Oj7T3IDFWinNjN36qeCGtrh4Hu5U=;
        b=yqLYn/37kKq+3OzdmMZ83TwRiY7mHiFqHV6km5Xq/MORJhVintQ/RnU616ZOOZZ7HY
         m74qkeYDed1vI/O0g/JJ0sicGU7gnTRJVdi6hgwA5qzTphdQ2K7MHy7kMIpX/ff2400+
         E2/Ua+Cdwrzkv3VLEATdxEVXoTsfIgkkbMuR1nGrdaP+k8zZ3y6l/ICRYIuoIsxsZ+BI
         SsFXrec6f8LCCLUUzicG2mXJelA4NVmjyWCMQEoL5t/hFCsCVcpkhwwpoA0iLPa8vOm6
         2MwJTMf4ZRo7M+yIh1m1ciKKQVz1vnU3PnrM4p6DthMNNSYzmFHlOl0jmCLpxoSgQujF
         VDcg==
X-Forwarded-Encrypted: i=1; AL+hErGZpVywX82N3pn9qCj/fFfCF2JiE1QviYPp1hJ0ZDngNwkOXaZ8RGQY2i8FPZFypqWyDE7aGRBguWLID+U=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHDiGWE0SkAAsc7ce2GkPHD6juR7xAphL1oT+dEma8eSKtPdzj
	Pe1jXdbTcT87JRYRJppC3YfU6O4RLymTlaPrRMUbFQ7x5TkW4Xgb5FPWAZ8TG/RcKQ==
X-Gm-Gg: AZFdTZef8r7IxsVmVfkItXj6qFyKpEEcw/0L5kll6e4mbwvZfgoTSu354+Ou63bmOcJ
	LQtinmiXDHD3ZL8BwxI3/v7rYMHFCBFLfKMyLCFPGl+Vi9YVnEjznn7Vk78mThhEQ6c6q7QME8q
	+GxAnE540I51GcX/CIeG2ZVy70U/+vSNDFsP56wUk5GTUdnkibJZhwMMo4QQ5Iaefg5rQQx0rk2
	7674kmgFkhUeuSDvG1L3pneqC7rA2xEVMR7uiyMFw0DY8sZLPhHGMim5Xd3YjjmaTwTn70p0+f0
	8/Wm2345kdne5nP4Xac5Pjgxny7SqzNoHLEVoFPjBbAdkD6WkcsQy4rxldzSnpbD91tqRi/6FM7
	/lShM7A26mmDy53SXmtClMLkXLsMD/oCZgUSDhN5n+DgH6B7rZeWzzhKXkYL3Tj1g/wKKlqDT3e
	xzqwgilLCpdlOJsQbyNEUQIiXnsLCN/gnK0V6IdXvqnZVmKQsXiO4lEUnaMY74JSCYEYq4ANtPT
	dNSjhEKNBiQB7L2/FeXVaivq5cjLJV0i+rpzlS/jZZKi1SIlZsIRoUcUhpPUjXR4TZyb8jhUZ7V
	JUPnfccdmRjVGhcoT1F6uSNgBlNdj6v7LnOiG/DQxio0z4SXpTHhKYC3AsQcLuGbQwAKdQc0Pkj
	GURY=
X-Received: by 2002:a17:90b:278c:b0:3a4:ad5c:d48a with SMTP id 98e67ed59e1d1-3b5e06a6c00mr7821989a91.67.1796629763206;
        Sun, 06 Dec 2026 23:49:23 -0800 (PST)
Received: from localhost (158.137.197.35.bc.googleusercontent.com. [35.197.137.158])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b5c7d78d88sm21634068a91.13.2026.12.06.23.49.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 23:49:22 -0800 (PST)
From: Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>
To: Benson Leung <bleung@chromium.org>,
	Abhishek Pandit-Subedi <abhishekpandit@chromium.org>,
	Jameson Thies <jthies@google.com>,
	Andrei Kuchynski <akuchynski@chromium.org>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Guenter Roeck <groeck@chromium.org>
Cc: chrome-platform@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	shivakumarmar@google.com,
	shivakumarmar@chromium.org
Subject: [PATCH v2] platform/chrome: cros_ec_typec: Re-register cable on late SOP' discovery
Date: Mon,  7 Dec 2026 07:49:15 +0000
Message-ID: <20261207074915.918809-1-shivakumarmar@chromium.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261204093848.3212079-1-shivakumarmar@chromium.org>
References: <20261204093848.3212079-1-shivakumarmar@chromium.org>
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

When the EC negotiates with docks that trigger repeated VCONN swaps
(such as in DRP Try.SRC mode), SOP' cable discovery can be delayed.
Currently, cros_ec_typec registers the cable sysfs object early with
blank (0x0) identity VDOs and marks sop_prime_disc_done = true.
Subsequent SOP' discovery notifications are then ignored, leaving the
cable identity VDOs blank and core cable descriptor properties (active,
pd_revision, and plug type) stale.

On systems such as Brya/Redrix connected to a Thunderbolt 4 dock with an
e-marked cable, this blank cable identity causes userspace (typecd) to
reject USB4 mode entry and fall back to DP Alt Mode. Simply calling
typec_cable_set_identity() is insufficient because the cable's active
state, pd_revision, plug_type, and plug alternate modes are all set
during registration and must be updated cleanly as well.

Update cros_typec_handle_status() and cros_typec_handle_sop_prime_disc()
to re-evaluate SOP' discovery when a placeholder cable with zero
id_header is present:
1. Allow cros_typec_handle_status() to re-invoke SOP' discovery if the
   registered cable still has a zero id_header.
2. Keep the existing placeholder cable if valid identity VDOs are still
   unavailable on a subsequent check.
3. Once valid SOP' identity VDOs arrive, tear down the placeholder cable
   (along with its plug and altmodes) via cros_typec_remove_cable()
   before parsing the new identity and re-registering the cable cleanly.

Fixes: 8b46a212ad11 ("platform/chrome: cros_ec_typec: Register cable")
Cc: stable@vger.kernel.org
Signed-off-by: Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>
---
Changes in v2:
- Return ret directly if EC_CMD_TYPEC_DISCOVERY fails so an existing
  placeholder cable is not removed on transient errors.
- Expand commit message with hardware impact (Brya/Redrix with TB4 dock)
  and explain why full re-registration is needed over
  typec_cable_set_identity().
- Add Fixes and Cc: stable tags, and rebase onto chrome-platform/for-next.
- Link to v1: https://lore.kernel.org/chrome-platform/20261204093848.3212079-1-shivakumarmar@chromium.org/

 drivers/platform/chrome/cros_ec_typec.c | 22 ++++++++++++++++++++--
 1 file changed, 20 insertions(+), 2 deletions(-)

diff --git a/drivers/platform/chrome/cros_ec_typec.c b/drivers/platform/chrome/cros_ec_typec.c
index b13b0914a2cea..5378cc1707ec8 100644
--- a/drivers/platform/chrome/cros_ec_typec.c
+++ b/drivers/platform/chrome/cros_ec_typec.c
@@ -1078,7 +1078,23 @@ static int cros_typec_handle_sop_prime_disc(struct cros_typec_data *typec, int p
 			  disc, EC_PROTO2_MAX_RESPONSE_SIZE);
 	if (ret < 0) {
 		dev_err(typec->dev, "Failed to get SOP' discovery data for port: %d\n", port_num);
-		goto sop_prime_disc_exit;
+		return rey;
+	}
+
+	/*
+	 * If a placeholder cable was registered earlier with zero identity
+	 * (e.g. when SOP' discovery was delayed by VCONN swaps), keep it if
+	 * valid VDOs are still unavailable; otherwise tear it down before
+	 * parsing the new identity so it can be re-registered cleanly.
+	 */
+	if (port->cable) {
+		if (disc->identity_count == 0 || disc->discovery_vdo[0] == 0)
+			return 0;
+
+		dev_dbg(typec->dev,
+			"Port %d: Re-registering cable with valid identity (0x%08x)\n",
+			port_num, disc->discovery_vdo[0]);
+		cros_typec_remove_cable(typec, port_num);
 	}
 
 	/* Parse the PD identity data, even if only 0s were returned. */
@@ -1292,7 +1308,9 @@ static void cros_typec_handle_status(struct cros_typec_data *typec, int port_num
 	}
 
 	if (resp.events & PD_STATUS_EVENT_SOP_PRIME_DISC_DONE &&
-	    !typec->ports[port_num]->sop_prime_disc_done) {
+	    (!typec->ports[port_num]->sop_prime_disc_done ||
+	     (typec->ports[port_num]->cable &&
+	      typec->ports[port_num]->c_identity.id_header == 0))) {
 		u16 sop_prime_revision;
 
 		/* Convert BCD to the format preferred by the TypeC framework */
-- 
2.56.1.915.g69d5ec7298-goog

