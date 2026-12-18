Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797577326;
	b=KIwM/x0CqUmQFxf6f0/2Ieyfc62D174y6jtMJG4nYnzzJVcyXCgw8jwzwRGWCwl6XttM
	 X0KqSJyfwwJE2OmRQsyIdPcavUHwzzhRMEDOIf3wv5CcR7Pnom1/TrhyPvQKqJxbpPjh+
	 iEdb2lRPp/CnpwwKW6rltY+veQ52Wl7FOXhoO0aKTUdxxaPLfWTjHuEE77Hq0DvmEoWp0
	 SV7I9NjIPspr6pGmlTiRACP8zsI/7GOh/4hH8ZSHWya8Hsgva2NlH7IMtIpiA9/3EHxNO
	 6+TV3Q8BkWWwSirN0o2SVOXo8HWbwVIbw9Ku8lqDQ0aBbVn+xnaQK5k+v/+UMjEGYuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797577326;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=aDufJkGHltXhx0C51R5HKHKKLDOYfZLTdjBuWgTl14A=;
	b=DF4buHD+4Im4WbmeLPYiVIdaAdw1Ma8NUIOzr0jl9eU6+sxzAt5DEW7KLJ16uIY9zaKP
	 wAx9M+8cFU3G2IXBHZLpXCOtG7ljEtfo37nq3RzCvfgv969yVxrZ9bkh1HUHCo4TIbcPp
	 eIBpCyoKSYPVwJ6OXIQ/WCsUZU20rf2Tdca/PZNf5eaKE/TmSKwH9mTJnPVDMc+6tXoRC
	 ObubIfpRxn7pVrLY522lnJcBTlgDcq4D+Y8mNdCjfq6F2ROrZsNGD663BThamEkQlLQQU
	 DDdWgAiRD68TR84ZcJb8J8ZUi627PEvzGnsbxLjNumsYvxcagdNbTLCpTosQeAuyfjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--akorn.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Elz0FjYy;
	arc=none smtp.remote-ip=209.85.215.200
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5DBE606A33A
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:02:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5DBE606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--akorn.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Elz0FjYy
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce3e8479190so1756295a12.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 23:02:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797577325; x=1798182125; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aDufJkGHltXhx0C51R5HKHKKLDOYfZLTdjBuWgTl14A=;
        b=Elz0FjYy+/zzytryEe8P3RdJ+kYA/zioXQmUytLnlj9UmsGZx1MZo00CnJeAftGGbR
         3vYYsN0ZP16Dgu0qyBb1tkW5JNyr+tvqYueekwAv2HQtzqWEmAplPxOWKe1d9mEziFVq
         5lpgTEuLXB1eRFG9PkABmsDpsxwgxgo9V1JQ4Yc5rKuzsBmGZ3LDZzWTvJG9QaUV+4hG
         NtgZqJiKq4xY87EYDgjAaqpPsRfU9tJz96mySwfilMOUnLfbGU45nsfgEwZIkouXzQHt
         wINTkQVXzUVcO4YiGf5bgZAFD5RBJ4OR/EYL4iCVIhf9VqbOspjYgfOlXnOdpvvgTrDT
         uikQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797577325; x=1798182125;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aDufJkGHltXhx0C51R5HKHKKLDOYfZLTdjBuWgTl14A=;
        b=fpYRiAHPmjR2hhS4Nt3hSThtx2azmfKY6KusNqfPrMLKTttGw4uoEMCDNqZ8qe9fLF
         wPnNiP7TJeGJaJxiFoOs1TPKPFdLF3FYC+PyEV77aeSfQEZl0K8L8Kdw8CMb3CS5ctE2
         +hyIdNndlQtvTUxorwNykmsT7yeN9ySayo8yI/kq7BZGoCtG3euoansrkop6sS+DJCEo
         hK8w4emjXNmPXychcjcKTTlkkmSWs6+Gdj1a5GcggN9xAkX7tMhDKkEO3UeF6x8KijMU
         18EpZPT0FXFO/D2YVg0nekiuJY8nsA1ItN7Sa5uahINaPNkQEtjfFqI2rterKMA/VA5z
         firA==
X-Forwarded-Encrypted: i=1; AL+hErEJNc2yjIDmOMm62pksAk0kcBFDHySvIPsFX1FOKYTpd1AmeTaT7zpBBir3dL5P1kWVYCJ84ikaQ3qQAf8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCeLAJ+YRoIkpHjB9rS5AwOe9GPbFUoUXQ3tPkPXWhBOjnUbYU
	FNR0i1cn70RMzCpi0HqnwuKV8Wrd87x+vT+S+RCi5Hyqv65C2nSlfSnRjDS1WgqNpUFISqIu/T7
	3rw==
X-Received: from pfmy2.prod.google.com ([2002:aa7:8042:0:b0:8c5:614:d2c8])
 (user=akorn job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a00:4c15:b0:8e0:be00:fe5e
 with SMTP id d2e1a72fcca58-8f210634269mr3049760b3a.1.1797577324821; Thu, 17
 Dec 2026 23:02:04 -0800 (PST)
Date: Fri, 18 Dec 2026 07:01:49 +0000
In-Reply-To: <cover.1797575971.git.akorn@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1797575971.git.akorn@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <a91e0e585c3162306a1f745c61643505100b8609.1797575972.git.akorn@google.com>
Subject: [PATCH 3/3] hwmon: (pmbus/core) Select page 0 before reading
 registers on probe
From: Arthur Korn <akorn@google.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: "=?UTF-8?q?Nuno=20S=C3=A1?=" <nuno.sa@analog.com>, linux-hwmon@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Arthur Korn <akorn@google.com>
Content-Type: text/plain; charset="UTF-8"

pmbus_do_probe() initializes data->currpage to -1 and calls
pmbus_init_common(), which reads PMBUS_CAPABILITY, PMBUS_STATUS_WORD (or
PMBUS_STATUS_BYTE), PMBUS_WRITE_PROTECT, and PMBUS_REVISION directly
before pmbus_set_page() is ever invoked.

Per PMBus Part II section 11.10, each page may offer the full range of
PMBus commands, and manufacturers may also use additional pages for
vendor-specific registers. If firmware or a previous driver leaves a
device on a non-zero or vendor-specific page (for example 0x80), those
initial probe reads can fail (causing probe to return -ENODEV) or latch
PMBUS_WRITE_PROTECTED chip-wide from an unexpected page. Several chip
drivers (such as bel-pfe and pxe1610) already work around this by
writing PMBUS_PAGE = 0 before calling pmbus_do_probe().

Extract PMBUS_CAPABILITY / PEC detection into pmbus_init_pec() (also
ignoring 0xff, which is invalid per PMBus Part II Table 7 and matches
the PMBUS_REVISION check) and call pmbus_set_page(client, 0, 0xff) when
info->pages is non-zero right after it, before reading status, write
protect, or revision registers. Running after PEC detection ensures
chips that require PEC on SMBus writes do not reject PMBUS_PAGE with a
packet error (which pmbus_clear_cml_fault() does not clear). If a bogus
non-0xff byte on the prior page falsely enabled I2C_CLIENT_PEC and
pmbus_set_page() fails with -EBADMSG on readback, clear I2C_CLIENT_PEC
and retry pmbus_set_page(). Once pmbus_set_page() actually selects
page 0 (data->currpage == 0), re-run pmbus_init_pec() if I2C_CLIENT_PEC
is still clear and PMBUS_NO_CAPABILITY is unset, in case
PMBUS_CAPABILITY was unavailable or returned a bogus byte on the prior
page.

Using pmbus_set_page() ensures that:
- single-page devices without PMBUS_FORCE_PAGE_CHANGE are not issued a
  PMBUS_PAGE write (avoiding NACK or STATUS_CML invalid-command faults),
- devices with PMBUS_PAGE_VIRTUAL on page 0 are left untouched, and
- drivers that discover info->pages later in ->identify() (such as
  generic pmbus, which enters with info->pages == 0) are unaffected.

Other errors from this initial pmbus_set_page() call are ignored so that
devices with WRITE_PROTECT set to PB_WP_ALL (0x80, which disables all
writes except WRITE_PROTECT per PMBus Part II section 11.1) can still
reach pmbus_init_wp(); data->currpage remains -1 on failure, and an
unresponsive device still fails the status register check below.

This patch and commit message were drafted with assistance from Gemini.

Signed-off-by: Arthur Korn <akorn@google.com>
---
 drivers/hwmon/pmbus/pmbus_core.c | 42 ++++++++++++++++++++++++++------
 1 file changed, 35 insertions(+), 7 deletions(-)

diff --git a/drivers/hwmon/pmbus/pmbus_core.c b/drivers/hwmon/pmbus/pmbus_core.c
index b7f2f0183..4289f21cc 100644
--- a/drivers/hwmon/pmbus/pmbus_core.c
+++ b/drivers/hwmon/pmbus/pmbus_core.c
@@ -3033,6 +3033,19 @@ static void pmbus_init_wp(struct i2c_client *client, struct pmbus_data *data)
 	}
 }
 
+static void pmbus_init_pec(struct i2c_client *client)
+{
+	int ret;
+
+	pmbus_wait(client);
+	ret = i2c_smbus_read_byte_data(client, PMBUS_CAPABILITY);
+	pmbus_update_ts(client, 0);
+
+	if (ret >= 0 && ret != 0xff && (ret & PB_CAPABILITY_ERROR_CHECK) &&
+	    i2c_check_functionality(client->adapter, I2C_FUNC_SMBUS_PEC))
+		client->flags |= I2C_CLIENT_PEC;
+}
+
 static int pmbus_init_common(struct i2c_client *client, struct pmbus_data *data,
 			     struct pmbus_driver_info *info)
 {
@@ -3046,15 +3059,30 @@ static int pmbus_init_common(struct i2c_client *client, struct pmbus_data *data,
 	client->flags &= ~I2C_CLIENT_PEC;
 
 	/* Enable PEC if the controller and bus supports it */
-	if (!(data->flags & PMBUS_NO_CAPABILITY)) {
-		pmbus_wait(client);
-		ret = i2c_smbus_read_byte_data(client, PMBUS_CAPABILITY);
-		pmbus_update_ts(client, 0);
+	if (!(data->flags & PMBUS_NO_CAPABILITY))
+		pmbus_init_pec(client);
 
-		if (ret >= 0 && (ret & PB_CAPABILITY_ERROR_CHECK)) {
-			if (i2c_check_functionality(client->adapter, I2C_FUNC_SMBUS_PEC))
-				client->flags |= I2C_CLIENT_PEC;
+	/*
+	 * Select page 0 before reading status, write protect, or revision
+	 * registers, as a device may be left on a non-zero or vendor-specific
+	 * page prior to probe. Do this after PEC detection so chips that
+	 * enforce PEC on writes do not reject PMBUS_PAGE with a packet error.
+	 * If a bogus non-0xff byte on the prior page falsely enabled PEC,
+	 * clear it on -EBADMSG and retry. Ignore other errors here (for
+	 * example if PB_WP_ALL is set before pmbus_init_wp() runs);
+	 * data->currpage remains -1 and an unresponsive device will still
+	 * fail the status register check below.
+	 */
+	if (info->pages) {
+		ret = pmbus_set_page(client, 0, 0xff);
+		if (ret == -EBADMSG && (client->flags & I2C_CLIENT_PEC)) {
+			client->flags &= ~I2C_CLIENT_PEC;
+			pmbus_set_page(client, 0, 0xff);
 		}
+		if (!(data->flags & PMBUS_NO_CAPABILITY) &&
+		    !(client->flags & I2C_CLIENT_PEC) &&
+		    data->currpage == 0)
+			pmbus_init_pec(client);
 	}
 
 	/*
-- 
2.98.0.rc1.299.g237ac43ce3-goog

