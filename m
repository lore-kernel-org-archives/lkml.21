Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798351530;
	b=4VBwzwDp93OLOWxA3d4hD75ePOKXDnLFGCbX8aaYPGKuhDAH7HapxafhrGIz3zBWUyQf
	 Qf2futntWHE5nFOWqFAKp6sRtcPi6q6gzYjVFhzInVkvAcXyYaUMFuAukOnLjfAvoCjFx
	 5vjCMlyQlVCOBavofiEZVaR5z7l1ikmz5DtqXRiXTpmW+qnIjq17odLrdfBJ1qfoQfVLd
	 EPwDTO4FFVvtck6MNBSPK7sYBwCEZOO7vpQ7Z+qGcOQNFwLKDsVjGIp7SHsemNiqvD9+N
	 20asYnyw/TRd/pNmnsA2svPQvUto9cR3HQPZ9dBdaoy7k+8jumrAsfLkk9GA39v+J/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798351530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WkQ6PenfrArUI+5NslvhkFC6mvK4hAM3bIq2bNeyW7Q=;
	b=pr5BQ8T+mqjAGInUU14jxlPfVPY8S94nsOz+Ztad0NQCJoCbbwmB4W3Z+Rmtn4hc0I2f
	 DH7KFdd5sJ4HOoTiCetQtx/qxJBweoB3Cnl1TxaX493/RkXqztFRg4/q+AielnDJUg0DG
	 ynTM18adFj/5/eHLth0cP2UsKwyuYs2KuiJOLsRE5hPJ9I5+kHOM47jkAJ+g3pUCh186d
	 ADFnFZH9bpOg//f4H8hmjbOZzgSxI4lhXh6/+/7gbw1xxd7+ts7G2fdzIYll6mceix5HR
	 kTTI4RFPMQis8+anH23jU1mny3byf1K8ry/b4WKwfDcrT+9NQ5GFVL2PXWpe/zJOA9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MQQCAvt2;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42F1B606A31F
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 06:05:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42F1B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MQQCAvt2
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f59c999af7so31404255ad.2
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 22:05:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798351530; x=1798956330; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WkQ6PenfrArUI+5NslvhkFC6mvK4hAM3bIq2bNeyW7Q=;
        b=MQQCAvt2dYxiGZ/WVPWFuSjmJp8tSgCIDBpHq86b4gJvRw9Z/lLM0z4TTZfP7C3+fV
         rPL4MW6zki14NyxGpzeD5GHAVHOHxyEePPcPLYWzuQUxLb+SuI/2tWU8G1GCywsarUMv
         hvPQsh7xpM8x13/G3d6Jnd83sGW1SjHtqva3WwKSPJP297g1cdDKIMHg77yWDothbLID
         XD2stYISHj+x3qE/aRY5oMXslvXmXPL/Ob5FU98+GVPYDE4YZOnLliG6ZcUeF2Oet+jV
         8WzF4SrgHCvAgeVabnURYLAHo1RRn4FMyM5X8xSiTm9EqN2F1ToxpXWpPPyCJ/53h3MO
         Q/HQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798351530; x=1798956330;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WkQ6PenfrArUI+5NslvhkFC6mvK4hAM3bIq2bNeyW7Q=;
        b=QweKcr8vcINL0jHZtJO3n4cNHYcGkU2Yy+k75uVx19pPfZUD/LbGyP1SQaolUOQtQd
         M7knd6xvFbXar4p0xBxLIyQ6UQC6v8+5j7mvhXHwI9/gF4Oa7bcshg6F8CE1sTPwr4/e
         rI71Om5Jkyss1W5V8rY0uf3LvEqTze+Z5TM179p2Rrn5yHYFQQcjyGHT4//FqRUGzwJl
         pyIyYsBJ2V2EDb7m/FHQuEycSBIyNTHTLGTPoYlOPjG5E2OzRY2evD+52xUUNsQCgfVv
         KTVJnqaWT5Ml24DejbZetE/c6gPslJog25KwTxghTPBQQA6K7yZ29XVlq43jl1MY5/4i
         LLHw==
X-Forwarded-Encrypted: i=1; AL+hErFt5iCkOgItRTpO4IAuWPOxOnzAtE6rHFQ1Uk1TkKHSC89EUGI4jxrhNWN1n7K75R1Au5rgLV+lxZPCwyk=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8Yw99ERGXNp6A07iVR80YFlJ8sJsN1XTnCEOpCdhFt5OIwNpq
	Ex9wJ+YYADQCas2WjpVZ8yQAWGhe8gHfra32tNYNbzQMXa5yJNitBK0v
X-Gm-Gg: AZFdTZdXPkyIRHUWp/pALUSWEylbtYzPOXOzMuA1ZeuQi80EWYWndAxMP90DWGRAuDF
	lZrQZinpF071uZ9y2gdHf++8U0oW+a1iGUoihA3M2wSVWydWr7DDUAJrYNQhPZFtOANhExUMnPf
	7oLQKTh6eNfvaBdX8pcrqHEKta6Oz0TF9xgexVq0rf9jUkmmTTPfKhistbHek8vTWKZlQRSKhmn
	HOAr714w3ack3aXgWp61q8NXrM+5Op+MIMDsMqwuzNYnvTiTGUpyz6p0YqVvTKOvxASFaWPyE4s
	UyPw+TGRTDVC8t+vwUmjLqMvELzcjtLWXbxcemxMyio3PnYIPdxuPAN7TtNrnpzIRdHJcApvY7j
	6JOsH5YGv+0cv7ElIHCceiH3z7QPMbei+k9lXbvQ7bE05WK3BxV18Ik6C3FoRZknuhXajSxOrzN
	OCMFV92SZVRmKhPXZwZjFWRrhZIauvis3lZ5HmPpzs2t5Qb/7T/fBTuSPeD7u1vnofR7lGn9q3J
	ZLLxxG8wgmWXnG0G0pi31f5ByvnjZ4Jdh7DF5OmM+PeE4JVkdiK7045E0dPoFY9lrKj0AReRjcV
	ZwCOybmtLOoSW1wQ9ahC33pNN9MKPIgqxiJsM3LIqJyJHg3SODKLeLmxFyUT/UhiwsBCU1dlssz
	hMA7wNUE=
X-Received: by 2002:a17:903:228e:b0:2f0:3d6d:a089 with SMTP id d9443c01a7336-2f7720fd508mr131883355ad.1.1798351529549;
        Sat, 26 Dec 2026 22:05:29 -0800 (PST)
Received: from l3g0land.localdomain ([49.47.195.249])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f746e666d6sm127211375ad.56.2026.12.26.22.05.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 22:05:28 -0800 (PST)
From: Saikishen PV <saiikishen@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>
Cc: linux-i2c@vger.kernel.org,
	Saikishen PV <saiikishen@gmail.com>,
	linux-kernel@vger.kernel.org,
	Viresh Kumar <viresh.kumar@linaro.org>,
	Wolfram Sang <wsa@kernel.org>
Subject: [PATCH 1/2] i2c: core: Propagate SCL read errors during bus recovery
Date: Sun, 27 Dec 2026 06:05:13 +0000
Message-ID: <20261227060514.2259-2-saiikishen@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261227060514.2259-1-saiikishen@gmail.com>
References: <20261227060514.2259-1-saiikishen@gmail.com>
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

The GPIO-backed get_scl() callback returns a negative errno when
gpiod_get_value_cansleep() fails. i2c_generic_scl_recovery() treats
any nonzero return as a high clock, so it continues pulsing SCL. If
SDA subsequently reads high, recovery reports success to the caller.

Check the SCL read result before issuing the next pulse. On error,
jump to the common cleanup so the adapter can unprepare recovery and
restore its pinctrl state. This also preserves -EOPNOTSUPP from an SCL
read across the fallback for adapters without bus-status readback.
Document the return values for get_scl().

OpenAI Codex helped draft the change.

Fixes: 5f9296ba21b3 ("i2c: Add bus recovery infrastructure")
Signed-off-by: Saikishen PV <saiikishen@gmail.com>
---
 drivers/i2c/i2c-core-base.c | 7 ++++++-
 include/linux/i2c.h         | 5 +++--
 2 files changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/i2c/i2c-core-base.c b/drivers/i2c/i2c-core-base.c
index 3f411a7ff592..f2dc611d71be 100644
--- a/drivers/i2c/i2c-core-base.c
+++ b/drivers/i2c/i2c-core-base.c
@@ -250,8 +250,12 @@ int i2c_generic_scl_recovery(struct i2c_adapter *adap)
 	 */
 	while (i++ < RECOVERY_CLK_CNT * 2) {
 		if (scl) {
+			ret = bri->get_scl(adap);
+			if (ret < 0)
+				goto out_unprepare;
+
 			/* SCL shouldn't be low here */
-			if (!bri->get_scl(adap)) {
+			if (!ret) {
 				dev_err(&adap->dev,
 					"SCL is stuck low, exit recovery\n");
 				ret = -EBUSY;
@@ -284,6 +288,7 @@ int i2c_generic_scl_recovery(struct i2c_adapter *adap)
 	if (ret == -EOPNOTSUPP)
 		ret = 0;
 
+out_unprepare:
 	if (bri->unprepare_recovery)
 		bri->unprepare_recovery(adap);
 	if (bri->pinctrl)
diff --git a/include/linux/i2c.h b/include/linux/i2c.h
index 6a847fc88d25..3307d129b098 100644
--- a/include/linux/i2c.h
+++ b/include/linux/i2c.h
@@ -639,8 +639,9 @@ struct i2c_timings {
  * struct i2c_bus_recovery_info - I2C bus recovery information
  * @recover_bus: Recover routine. Either pass driver's recover_bus() routine, or
  *	i2c_generic_scl_recovery().
- * @get_scl: This gets current value of SCL line. Mandatory for generic SCL
- *      recovery. Populated internally for generic GPIO recovery.
+ * @get_scl: Return a positive value if SCL is high, zero if low, or a negative
+ *	errno if the read fails. Mandatory for generic SCL recovery. Populated
+ *	internally for generic GPIO recovery.
  * @set_scl: This sets/clears the SCL line. Mandatory for generic SCL recovery.
  *      Populated internally for generic GPIO recovery.
  * @get_sda: This gets current value of SDA line. This or set_sda() is mandatory
