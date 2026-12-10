Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796885129;
	b=fiaubEqPgTK2qqEZiAElIZHYaso8pWtEHKTEbWxWVOqG0YXpRWBqD+bB022LnoRiGG6p
	 aSm6MIdhuPuDpsankAG6hROPJmmvhBaLMImcfc9PAFcl9VY7W56nke/8ncwmylLcbp0Ib
	 Tp6ZN6C1U9+K8EzuLxak8yHZEZaxmHHAXxJYlSX/hE+xlS3ZHiOJgyn6mngjmBXMQ7yvt
	 JpMy0NlCsjBhcrAOsNCzah0mS7cePeOhloDy9Oiwm3t9tu6HSaRQvahCzp4woGKUJq1Hu
	 u6qlFWl1KnBVWKx0WJeSEz/zfCr2i/hbQd5W/0R8X0b1es+hI5Ti1CletfAHaGYUwZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796885129;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dTRuc98I52LTSsMlEIR8jfSfr6tKKr6OrWzyRf7IsrQ=;
	b=j9hovUP+KP3KDBPS1+iMvcJaWzR+iQWKraO8ZZgWN3isb0oWbhx3AE9ohP5Ub8jIRbFP
	 85k5dMT+A/caAVEutJs+B0WcvhuY0DeiZeOa1NDaT8lZPwpo0xumPzxxgfjLpXhUfMeJW
	 fJOAhLZwUeJSw/tePI5KewTINnlN4poQrKIppdb6ULdxYViZoAXxaQoo5vz7llNx/onbz
	 rKv3p4LIZj8NwZ9X2rwW593nfMHFmJGGfQqkR9V/k2XL0hwuzf6a+BA+ouPMiOEkFNvtP
	 gHWdrOCJ5L1PCD/VZ8wAtO+DcEVXZv79Y22861qPyiyj7OSenLnet+kr2yjr/sK1ifQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=A+GNM9la;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E12A5606A323
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:45:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E12A5606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=A+GNM9la
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-cde84cb8803so107771a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 22:45:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796885128; x=1797489928; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dTRuc98I52LTSsMlEIR8jfSfr6tKKr6OrWzyRf7IsrQ=;
        b=A+GNM9la0WY7l2D/+RLCXj1fT5PmbJk+fGXKpgqEmp+tiuxXwfSYDZQpGZWTbZ5Rkb
         Ox3KYKsrQGIPx4kErqOlPXcgYpm6s/bqMKtJVeIa6AQDSE3+LBhJX1HzwVk0wLrgim4E
         v0FGgrvxSBdkyP5du+2/jtGoCg3++Tqem/p4o=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796885128; x=1797489928;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dTRuc98I52LTSsMlEIR8jfSfr6tKKr6OrWzyRf7IsrQ=;
        b=qNlVD23ZMwZSO1OBgqU7KmtWnEyCrVxxdhYv6D3qv0/iJSCedSm+SGpKgPpv6oLRaM
         95y0aSh+g32TsAGpactKqOHj2nknHVwQP143QTZb79CU0KMqrwtN5IykhjAOr1TGlduk
         vgfnO3BsMzGyfzSxR6xbeGJviY43JAYFPQchPc50vBFvpsAmU1Id1TwGjJaJmoU+dxpb
         YmSPGy6KnzHya4p2mIlbQ1IJYC3o+Hs5BGoNkXqmEzdXsKBX6RUoGJZv/xYMdtWQCwTM
         tCuFfUyjGaC5BtCvZl7xNQFSGgrVp/8eqqNGBKvTfSowmavjy/wAw7Sv+Wd7++X/45eZ
         rmSg==
X-Forwarded-Encrypted: i=1; AL+hErFew5du4erf8JvenAd2LDWpUwczLtf8kOY9Vjom6LvCWuFGAK5IIwPncI3fAiWhBTYfhDQ3iSygsJiNWFU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+F9AVznp1r8I3M8mxWWQsNHgeKAicY9HEneT5HfkADxaVwvjQ5
	0UjNvp9SnNMxT5Dve/IbQq5lzf6xoaxNDhZSZQNpTQOJmuCgtiBb/X5WeTWAMni1pQ==
X-Gm-Gg: AZFdTZe8DjcPtaKVaKj0Z+I2aTPWad8by38a6AnIHQedrrx82MUA+0YnJqSCnaigeZs
	AGCiXzHz2Irldt7hWyruvruRlXEKE3VMj2LtJjIfLq4DQi9k4Ggjr42XUwOTxZ9feLltr3MVIe+
	YZxW8AkMl9j49oUwvDGsWRJ7QQ+Jxhahjf/Rm1PUer61w+sJh3Xcj/svpm6neBa0WhBwc67ZW4u
	SZIIztRiOPlZW5Y/e+HxuSXqkTWwsiGaAqD2/X3lUH088Hc5M+aydPfH+n0nOnGNl6Yuxhtfglz
	CINtahpdJKxJVC8Lu7kX58voKXPslQDjWrxRCVQelLVQq4EKQ6L1EmUy+L+mCuOm7luSAZPR0cD
	5u0Ih+GGhnznznnjp24n4hs5K6LALuL+Si4sSM0JOY2nX09iV07pSsM1LSoGN4tMAAQoatGD3VO
	JYyZ/4xGPd+GFgtM+xBFv+wWRUtk7vIi0IT0YHtIrCMxQ0d4cew1NaArdpPGGAeeO9eFvSlwaZ/
	Ux1V9fUySUdhTh6j5r40p8kfLPCYIoAtjON8FEz5gVR3vk+l1LcFBKyL/3OCpBJblo8mwHF8wZj
	07u7KImoZIZRbkeXQrWiiYnjIo1U0aVfXNhOGou+2fFxxq1Mo1f9DfW1nY8O/BoowWwswKzJEZL
	K
X-Received: by 2002:a05:6a21:e01a:b0:41b:8232:60e1 with SMTP id adf61e73a8af0-41c5aff864cmr5399444637.20.1796885128178;
        Wed, 09 Dec 2026 22:45:28 -0800 (PST)
Received: from localhost (224.57.158.34.bc.googleusercontent.com. [34.158.57.224])
        by smtp.gmail.com with UTF8SMTPSA id 41be03b00d2f7-ce1746ea58bsm2980326a12.5.2026.12.09.22.45.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 22:45:27 -0800 (PST)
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
Subject: [PATCH v3] platform/chrome: cros_ec_typec: Re-register cable on late SOP' discovery
Date: Thu, 10 Dec 2026 06:45:17 +0000
Message-ID: <20261210064517.2061918-1-shivakumarmar@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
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
Changes in v3:
- Fix typo (return rey -> return ret) on EC_CMD_TYPEC_DISCOVERY error
  path and compile-test cros_ec_typec.o.
- Link to v2: https://lore.kernel.org/chrome-platform/20261207074915.918809-1-shivakumarmar@chromium.org/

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
index b13b0914a2cea..43ba67f77907b 100644
--- a/drivers/platform/chrome/cros_ec_typec.c
+++ b/drivers/platform/chrome/cros_ec_typec.c
@@ -1078,7 +1078,23 @@ static int cros_typec_handle_sop_prime_disc(struct cros_typec_data *typec, int p
 			  disc, EC_PROTO2_MAX_RESPONSE_SIZE);
 	if (ret < 0) {
 		dev_err(typec->dev, "Failed to get SOP' discovery data for port: %d\n", port_num);
-		goto sop_prime_disc_exit;
+		return ret;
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
2.56.1.987.g2ec0ab4260-goog

