Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798201873;
	b=CyM0X5BykiU35u2gOjDDglRpmuseOFyIGT/V6xOl62l6J9Xex0Ot4b8w8uvq7ZQgeIAD
	 b+gdWdiuP9B5c/Oi5+nFbge6cygOjDqnGhElBv126/zMKlMQ3FaG4bvyxkU0UTVPVKsW0
	 IxshVYpeCsq0mozHetuaS1z8P19WSL2y+5qiqNvqN9WX486lSMmDY53ff2GripYc9H62h
	 3Bubb+Mtm30nmGzDR6tKNk6SUNkS2FOBJeGQIBDgrK9qfeyG+Ndw40/LMZC+7RJJVKFoj
	 kp7am6gwFnxKFIvjo9zSJfT5Z+Cr9rhEytjBZmiF3oknTOS4+ZguRm2czEfQmTS9MXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798201873;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5g/ejsok3zgc1dU/t3NS4OjlK2f6mB9+dvzCbB48ayE=;
	b=ZtYYXwNvBQ1WREzdx4gW9MMoyjcW0Knd5kTR7bSRYt1itSS/CNYn9/HkdBpT/vebw0pa
	 cah0gahI7aYDTS0pNqUsGdYV7p0w7q2j4LcB8ZfXkV8bEpLcUKDgDyFEFdTyL16VvTbl/
	 6Xyt6bUPSTpbbISZYHT4g0bdhAhT9EziO14rPk9dHYHdhF9nToMnaJKD2kXcsSpUxP76J
	 mKlwJ02WbrL48btzn2xlLextMmvbdZpK4AOJUyn1mb9UCqX8pQwbC8FFMzv7n7fOnK0i3
	 0XVkUhHDnk8nxE+AezWo/zrkw9deczPhC0PE/XcsKc/HXhptCEOWLhv3K7RklZe+nsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VKWtG0n2;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD274606A31F
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 12:31:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD274606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VKWtG0n2
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e8253e8cc1so1446474b3a.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 04:31:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798201872; x=1798806672; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5g/ejsok3zgc1dU/t3NS4OjlK2f6mB9+dvzCbB48ayE=;
        b=VKWtG0n20tnnKuR9+de9Nxwd46oYJ05J3r5wdDaojx5FpENRdD4aWru4dVgiuM7n4U
         WznaoodPZbiOSP2mjTHutOPZ6kqy+RT5S5kEYuwtd2ZvBF73PL4c3LVkaWysrLvUUCpD
         1HaPy5DioeecJZ0Ymu0nDSDjwIsYsQ02drYjKHsrrfOCfvTPcasNoT3Sg3TeNC9wA5Vh
         Zw5337MHY4odG0ZyW5feBQFzS/xFaoArfu9wt70pgSxTlZ3RGiatg2j44bLZS6fvuWDX
         WqHr3WzmLEgKPLsm0BtiihGEYCy5WFHEBEPFMVN+MIkSy0yfazz4WZy4GhakbSbkXpSi
         H6hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798201872; x=1798806672;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5g/ejsok3zgc1dU/t3NS4OjlK2f6mB9+dvzCbB48ayE=;
        b=dTtvINGu4gtjIgWSj9tayvb7RnOogi8PW5oPD4k6/OjNyX3rg+R1SUkg2P3vwUomjr
         Zk4TxyClGeB98e4ac3v1XRxiWUFC+avTHVMi4AVBnqiNJT5YRAaIjHJ6SaoCZ2Ra38Ye
         4V3NFDVBApamg+OZYnLOTxBYnN55UEO61FuwMif4I7iGu0P1uzO9SCcmWlUz2DWrFfwW
         xQS8vuoj50D6DooPzeYEg2byHva4RU+Mvmh68rVTHLn0Jg8uxmHpF7yb28KBmU4NgIkh
         SOAvnDxv5EFnpj8nCIkGTTdjVN5wgeO8dc3nnTbBDJIRmOR2d4XVcHbUxj7vm6sPAHTD
         QZMg==
X-Forwarded-Encrypted: i=1; AL+hErHQeAPvWHoBMprmuBQSIHEeUd1QnUbr3+22laoLBDdw/lR3rNbuX9Q7pVMzar/MbBmME2w6aUE/tf2yLP4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFT/ABxnEZu2rvCLQHgkv2gQipFVu11EbKGJXQEBJ37VyXljnct
	MJ3l4fD4jyg0y5IEOXbBdxD/ORbZufrIuKDSjrgHmCD7oWmBvEMPDGCE
X-Gm-Gg: AZFdTZdseM7fngstLVTLe0SFt2aQFnLVK4EukokP1Tf6xUMKtL28ZCXCnb0paj044u9
	DYZARwbbd5IZiBT0+yGNEa/rAc0WE9FgdRF4VtCZfKvTtO07iIu2gR/1gyBem9X7xjfjcljm0dT
	NwNyaGKCDSUT9GDUnHGU56eiMk3oBuH+/FKtgF39C7s7Z5leA5c187exVVi7BY6Aqfqcs2xNhbn
	ZnOicHiR47QdmTT1FlTqutNxyRmsEZezt1rf5O5BEdNwn5GttzjkN/KpMfXJJeb6rVu9E9zQjNI
	dK5+85XPL6sTbdPzc/ojQhvBfWCwl2Ui+65G/k+dwQOZVWbdjakiMoRspdMypMUDPt6JGW6Sknk
	E2+3epSrzJ22GUhsFkqfynW8RWZsoBFL2+Q5zPU8zH2I1jHy+q3EiUhhMunXka1W+85MoJywGrt
	TXNZY/7N0hdz7m9ySUWX3mjhW3B2yOXBuPgE8tLebtqLsLsJpc4lKTJ3j+4ad6Y2/A0fasEcQAL
	6h3S4PV+snAErmIY1iB5NJCQdQ/GrjslJS0e98VKLwOe3c0nfhhAmWfVSNDWdxx2nwh3uH62xAk
	8G0Ol/EHdIGtowWv9zaXMFPTDmyOMG7Q2rw/W01JKb/UVQ==
X-Received: by 2002:a05:6a00:21ca:b0:8e0:eff1:af70 with SMTP id d2e1a72fcca58-8f274e1daeemr9889081b3a.60.1798201872085;
        Fri, 25 Dec 2026 04:31:12 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cbb5sm15059477b3a.38.2026.12.25.04.31.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 04:31:11 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] usb: typec: stusb160x: free IRQ and disable vbus on teardown
Date: Fri, 25 Dec 2026 19:31:05 +0700
Message-Id: <20261225123105.933655-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

stusb160x_remove() tears down the partner, port, role switch, and
regulators before devm frees client->irq, while the IRQ handler can
still run. In stusb160x_irq_init(), error paths also leave the IRQ
registered if unmasking alerts fails and leave vdd_supply enabled.

Mask alerts and free client->irq before tearing down resources in
stusb160x_remove(), and free the IRQ and disable vdd_supply on error in
stusb160x_irq_init().

Fixes: da0cb6310094 ("usb: typec: add support for STUSB160x Type-C controller family")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/usb/typec/stusb160x.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/typec/stusb160x.c b/drivers/usb/typec/stusb160x.c
index a2ec0565bd85..de546d38cad4 100644
--- a/drivers/usb/typec/stusb160x.c
+++ b/drivers/usb/typec/stusb160x.c
@@ -459,15 +459,21 @@ static int stusb160x_irq_init(struct stusb160x *chip, int irq)
 	ret = regmap_write_bits(chip->regmap, STUSB160X_ALERT_STATUS_MASK_CTRL,
 				STUSB160X_CC_CONNECTION, 0);
 	if (ret)
-		goto partner_unregister;
+		goto free_irq;
 
 	return 0;
 
+free_irq:
+	devm_free_irq(chip->dev, irq, chip);
 partner_unregister:
 	if (chip->partner) {
 		typec_unregister_partner(chip->partner);
 		chip->partner = NULL;
 	}
+	if (chip->vbus_on) {
+		regulator_disable(chip->vdd_supply);
+		chip->vbus_on = false;
+	}
 
 	return ret;
 }
@@ -801,6 +807,13 @@ static void stusb160x_remove(struct i2c_client *client)
 {
 	struct stusb160x *chip = i2c_get_clientdata(client);
 
+	if (client->irq) {
+		regmap_update_bits(chip->regmap,
+				   STUSB160X_ALERT_STATUS_MASK_CTRL,
+				   STUSB160X_ALL_ALERTS, STUSB160X_ALL_ALERTS);
+		devm_free_irq(chip->dev, client->irq, chip);
+	}
+
 	if (chip->partner) {
 		typec_unregister_partner(chip->partner);
 		chip->partner = NULL;
-- 
2.25.1

