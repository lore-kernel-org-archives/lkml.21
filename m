Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796377154;
	b=edq8hERgFbqvLBrH6sBkU+0iolDm/QNLo6Ham2My8T9RkYzHNsgB//8B1hPjXJuHT5hp
	 QF4XZwLHMsv+0C11BtqBoGHH31OXp5ORHYSQtMRz65PGyP3KaqKlZOFesJFBWcN8uotDH
	 XeMepwq3Wfz8Mn2LY5wjIPUN0hkNJWv/A45MiG6foPH0HgnzZ+Y0HHVBZv8Q0+maJfKev
	 sx5jqHZoLoSv34IlHmeuTQCc5XEGyoGsAak/1i1HAGwof5atvQv+oTbVJ7auYh9f6Mqh5
	 lBwJE/sMgzL4EfxLk0mYu3zfY+gXxbdgGwNgfKXaEMX7W7qbqq+20LFkXGcaV6IqXXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796377154;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=E1U6mz3J1sMul7ia9yCH2Wduo99c+Z/nbXG+T8SWzZI=;
	b=jerWNWvh7OZQpkg0eNvgGJs0u6x/2+ML49l9qhfzT3jaiDALbi9fTPjO3EYvu+Y03KIH
	 UplKyHYeFFEAV/JchtVA45mPobHRcdOtm9qoxDt4rOraFJt1tOD+ozyKziqGGPleNEFXN
	 x9BzlukhBQc8CgNitS1Dcm9+8GCqmkrvSCg2w+yt5PH9/4hvolHbkngKe+hZeJ8zyzB0u
	 UL628TlVMbnfhqBNCIFGRJgZns8txhJV9ielpIAlpNNbIm3vnfHHECT/3quhl/17T+hzw
	 m6mKw7U7ACIyDTTXNEqzdVP1Kx27PzgS1uIcJ3Mz/PQFckxZpcSIzXtgbleX6RlOsdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=XYNIuxf+;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA7E8606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 09:39:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA7E8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=XYNIuxf+
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so538498a91.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 01:39:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796377153; x=1796981953; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=E1U6mz3J1sMul7ia9yCH2Wduo99c+Z/nbXG+T8SWzZI=;
        b=XYNIuxf+/reShwvZ6vzYBDjOre1oX64yqDJxs+gOPVlkGkSH06NXnsay8mW/tTEyqp
         z8+15coHhViwFJq3JfvW8brhjoUaEAgsf6P7D/Y5CdlwlJmI/Xw2c3L9BDdI5BsLL8dY
         70m8PPin+xc8KDiSoKlh6weuTbhSZN4wU8SMo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796377153; x=1796981953;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E1U6mz3J1sMul7ia9yCH2Wduo99c+Z/nbXG+T8SWzZI=;
        b=qShtVutF4FQRyzoKKmcgkq52+2MYJREsNgZWTFBVodH/RAYCg4Or0FqNEWKrVCW4tA
         lYHHshTFtqCbJGQeGlEaNLyWcf0+Md+EU+h+9XnzIUvLf2ju34pN1GrelejRFBrgg65/
         BbjOhEiIZusRnPx+i0QMGI6KxQtHeEdr+03Jk9vw4jRwTTs3GXDLAyuYD7TANqHX9tWw
         JOtohekl6Wa5u2UqvIzXo1SxrTnOFdR26T139MrFdlCUHytbvk6NlHo6ThnI29y+CTjX
         rQl0sFA04XEsAiEwByM1qkXcRl8YQEiGK9qqXomLfOE31lBQI6l1Re4tBM7WVZS+/gvQ
         eJiA==
X-Forwarded-Encrypted: i=1; AL+hErGYPk+PhJcC+84dzwCWSFDZt2RLf/tKkeWU2dwdzxXNf4yzhtUD1DrVML0kw5UaZFQZRPEnMuRUwDSnHpA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/DTrrm7fS10e9b3PaWH4yfO1XiDAO1Sel7TzBRhvkTsfySOFR+
	RdAYO2Asw6BDo3Fnld2bQp4ltO4Ch7e3tQ48AoI61VhAaAa4RKi/ScHjDRGMUXmHew==
X-Gm-Gg: AZFdTZcHc8oPT9mH6dLcPiqLwIGQFD/qfSXhaVvM3YsO05pkY8JLnYZHfNGeQTLB1My
	IxfNy6OSVo6ztFN9LCDZ+KBdGFYo57UBPvvO8Be7pDV7NSotTCdDr3pbJTkwCoauXuf+NzqfBAP
	2AOFLas1/97F4yUQjJdSFrGMq/VzfQDnsrjqVkwzYCcJ40wfGmz8BxpeTwTVy/We6gLSe3jqhcf
	lqzstqXQeFxIfefldRhA54o6AFv9mv0pXqVyrqCLNHACiTLDRw3128WwgbD2fT570YpgiSRLlWO
	BZ5ccpgZVv7pmsHNhLY+wFyPHsaWtM9fC01iD0vox6VvSJSP3mPexghOvUa+sH7fN58iW+a6C1V
	G4ttR8zpuiooTozBwoZgfbBztDVTz4DYA+3d3ETF6c9mgfsoeLYOGhZX4YJ3po64ds/jpjufo95
	iHANn1YQ1og04wDqvyl5tJAPfo4dmuamWjqHPjZHwBVCVoGxms+UUzdI3FLno0hGhrdD7hVsWlI
	M7TjPdZWLoxP1fw8mfTqERqVQPruH+1zYTJDPmeM2PhJ6BuTVI+MpS1MNaQSQK4l/vNS21j9DYW
	XJyECp0mgrPmUMF5ab708y5m9JVs5hbVvbt6rDyF2VEtk/sdDJRnWi3GF7aFGTAssoYD2RgVb0P
	e01ZS
X-Received: by 2002:a17:90b:3b83:b0:3b3:b8dc:5dff with SMTP id 98e67ed59e1d1-3b5cba6f5c0mr3524651a91.9.1796377152993;
        Fri, 04 Dec 2026 01:39:12 -0800 (PST)
Received: from localhost (158.137.197.35.bc.googleusercontent.com. [35.197.137.158])
        by smtp.gmail.com with UTF8SMTPSA id d2e1a72fcca58-8de0f0101a7sm1195264b3a.2.2026.12.04.01.39.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 01:39:12 -0800 (PST)
From: Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>
To: Benson Leung <bleung@chromium.org>,
	Jameson Thies <jthies@google.com>,
	Guenter Roeck <groeck@chromium.org>
Cc: chrome-platform@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	shivakumarmar@google.com,
	shivakumarmar@chromium.org
Subject: [PATCH v1 1/1] platform/chrome: cros_ec_typec: Re-register cable on late SOP' discovery
Date: Fri,  4 Dec 2026 09:38:48 +0000
Message-ID: <20261204093848.3212079-1-shivakumarmar@chromium.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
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

Signed-off-by: Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>
---
 drivers/platform/chrome/cros_ec_typec.c | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/chrome/cros_ec_typec.c b/drivers/platform/chrome/cros_ec_typec.c
index c7781aea0b88b..8cfce61965674 100644
--- a/drivers/platform/chrome/cros_ec_typec.c
+++ b/drivers/platform/chrome/cros_ec_typec.c
@@ -859,6 +859,22 @@ static int cros_typec_handle_sop_prime_disc(struct cros_typec_data *typec, int p
 		goto sop_prime_disc_exit;
 	}
 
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
+	}
+
 	/* Parse the PD identity data, even if only 0s were returned. */
 	cros_typec_parse_pd_identity(&port->c_identity, disc);
 
@@ -1064,7 +1080,9 @@ static void cros_typec_handle_status(struct cros_typec_data *typec, int port_num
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

