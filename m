Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798025087;
	b=yBbgwZ6BMNRXcZXmXXNVd8K+cCP68JPlFIHy6563j6go+gYdk3m1LLVD4n0lbtCXqup7
	 PsxvcLqCplXuK/Kqx2MYeKjq8po9P/lYBEgD9ayQyjd/E/yFobzCY/5m6N7c0XzMJhklf
	 eM/71BxbGBqcHvp3fD+4d3gve4qG/47s7FqVU6FKERpFTRvoixi+ro6nvu5V8XDTs0zo/
	 pDJpFJ95+9XJq3Hzv0b/qajF0sqJHxecpa+/3Xc0tYbgVJofLKfoneKARbKSw+by66p1t
	 rlMG1Mt+QBcoZHxtgK2Ah7teK4ocXwCmQPA/SBFjad+wYkzUZvP4KZEun3JVZnHnzog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798025087;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XkkxzbuC1GHJlIov2M/o6f7wA0yZFVBpjFW6OAYgkPE=;
	b=EUl4NgD725gkZI/W2Jq7FlTqFPNwd6e8DQaog37K522wZqDJtdoFUQdg7iTR/spfQBEK
	 pxl9GOMV2YAgeruuPfHaJH+TZ5uk/V34xsS36+I1oB7jsncSoA1pV57RN4I6rMU/X8S9d
	 coIDLPGD5xpl8AHltViZVA6od6UogMHrPZdkagZnn8Xhqsr7u1VY+3St1AKpNTPGN1Qq/
	 HA4Qv/rj7NajDTC7eCdwPCEzs5ve2bTrx2e8IAvlYqC4oZMhqZM/rk9PuLvedZu99BpM7
	 05P6t7E9dteKe07NrsUZ1JMj+ibC/BwRZIxQjMi2utmth0XRxX+nUuY3Yo+TGKYyeyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uzzzv4yn;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 304BC606A333
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 11:24:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 304BC606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uzzzv4yn
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c599178442fso268142166b.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:24:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798025086; x=1798629886; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XkkxzbuC1GHJlIov2M/o6f7wA0yZFVBpjFW6OAYgkPE=;
        b=uzzzv4ynAHRmmy1IYrcggdnvBozccHFQ9QXiHDbL8qOLiPAHnOVc1Xau70M2yRGyO6
         /Nn8WKEQDFNqoZiRKIr/J4oZeSIxEQECCOW0T4oOvdD+wQmo3/B3r3lxFAqMMRN2Je6o
         MhOqkIn4srWHDrKTv42jgaRvQmkXCvo1gjAFGHL1BaaZIbd0WQ/qTlL1YrdwmcDfDKMN
         ufF7ufx/3z512jI2f5p+7dRNCvr6m4Asj5+pxAs6PlLx1f997y3gGuSiI9OOeg9q74qn
         kEuw3Y1AiePgIbkilbNjL+thf6EdE1BeIyFLRjyaSoqhEPkI0fmBHr7L3G77dRNrIRAG
         z39A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798025086; x=1798629886;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XkkxzbuC1GHJlIov2M/o6f7wA0yZFVBpjFW6OAYgkPE=;
        b=ti/LZgX/RVxC+d6fI7/vrfYwkTQOEBwNC+TPk/62SLHeCqGw/5QYZUY9ZEP33yN9Ep
         zNeaa+k5j3PxvBrQPUwBt+C5oKGRN2znjm3SrLGolIAnZhbAahYU1Yhuh3KtvDhiq3vi
         wUYSUmPhNe89jQNNrcMDg1GWFwh9DvGBlGlhyCuM+74Qab37NvgU4qqgeqt6x/4hrA94
         OK5vSZRqa9V/R4LBVtFzGQlY9rm8h2geXxpv/O5lMwUg1wJ/4f6s4eTc8HDRnNgOghUi
         1j7hqAXIK1r0W4M6Iwq9xhad3r2tJWeQe7/y5C3GxPl89pM/+f0KzSWbBN0298jQetTx
         yB5Q==
X-Forwarded-Encrypted: i=1; AL+hErH564bdRI6E1vEnyXvXaLObmc0rWO105+LVkBObAmgV2PGUoDUyBRlS6XtXohlILIcZyeOAnHqOY6x2x7o=@vger.kernel.org
X-Gm-Message-State: AB4q+uGeRs09YRXF0QqodzbgnyjuD9Yh/QdE3LU9Gpqmn94J02vRHStV
	6+ApYDNDDCSL/6Y+6v8JtDbYIr1YjAW4dB5BPfa4/q9T0HLm4UHKhql/
X-Gm-Gg: AZFdTZe2JJdUWF+StGlklNTh7RbvS6QcZEVWP3D4JCSfy2mct6R7L176ZHvIZfZLEbm
	3oGIaUjzJAomEN068LIeUWrzVB0tL9qI1F+ZnO6n6P1XBpAjzp9a/YiPsh+2ZbNQ07FcOtPtVIz
	9hI7IFbHGS8Gu+acN6Mh08tZ6JCQIpA/DItoWJt0Ek8zNY+pZgSYGp1lo74XQpsiHSEZ4FXG0As
	XBI+OF7nHNDrTWFqrJrkmoUisVETcul0nX4gYA1Z4LrpvNi9GRayPs7QqbxPq63aEWSxwWvmQRf
	Rn9B/JMFcNWCEV5D2whv6vUltXeBzEhnV2P28DqmRbkTQcAmIZFYDjeqlVs67SeEwHYtsNSbGXX
	5p6cJIETefKtOI/0Q+UgNFNK28f1Kl1GSwjeoO2twSkL9twtkmDlGwSqTtl1GISvY2O3SQVPV7k
	ne3jiRd/ys7D1D1eNHNuGbY17/aP1S+WOJ454MCbSHZ2XTv7cQWjJnYSP5OqvYFa44OkjTyPgwZ
	pe70rOBZ/Ybe6Bb29iKhXR9iFNAKdilWS//MZYxSv6QQa0BzWBP9cXR4EbeFgkLgUsvy+QlPqG0
	4d29mWjOEMJOSFEZIYH4c1zOp7M3PZivOguvCrYB4mYsivTAz5hsSoipUwkKhGa5JEIf/FnTJLt
	QeXfcBp7B3wdiKKupBwo+ZmycLgUPafcE30cGOd8I3+4=
X-Received: by 2002:a17:907:3e23:b0:c59:91cc:a651 with SMTP id a640c23a62f3a-c59ea948a99mr349524466b.40.1798025085386;
        Wed, 23 Dec 2026 03:24:45 -0800 (PST)
Received: from MacBookPro ([193.69.138.50])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a7739e0sm323733666b.86.2026.12.23.03.24.44
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 03:24:44 -0800 (PST)
From: Vegard Hagen <veghag@gmail.com>
To: linux@roeck-us.net,
	jdelvare@suse.com
Cc: linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	yahoo@perenite.com,
	jerome.tollet@gmail.com,
	brian@bmak.me,
	Vegard Hagen <vegard@stonegarden.dev>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/2] hwmon: (it87) Lock the device while checking the sensor type
Date: Wed, 23 Dec 2026 12:24:09 +0100
Message-ID: <20261223112410.48011-1-veghag@gmail.com>
X-Mailer: git-send-email 2.54.0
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

From: Vegard Hagen <vegard@stonegarden.dev>

it87_temp_is_visible() calls get_temp_type(), which reads registers from
the chip since commit 6593eac89920 ("hwmon: (it87) Add support to detect
sensor type AMDTSI"). It does so without holding the lock and without
disabling SMBus accesses. Other attributes can already be read from user
space at that time, and the driver accesses registers through an index and
a data port. Concurrent accesses can therefore end up at the wrong
register.

Take the lock while reading the sensor type.

The fix was written and tested with the help of Claude Code, an AI coding
assistant.

Fixes: 6593eac89920 ("hwmon: (it87) Add support to detect sensor type AMDTSI")
Cc: stable@vger.kernel.org
Signed-off-by: Vegard Hagen <vegard@stonegarden.dev>
---

v2: New patch. Sashiko pointed out that it87_temp_is_visible() reads from
    the wrong bank without it.

"[PATCH v2 2/9] hwmon: (it87) Read temperature sensor types in probe" by
Brian Mak fixes the same problem in a different way. If that goes in first,
this patch can be dropped. This one is included so that the series works on
its own and can be backported.

My ODROID-H5 does not show any tempX_type attributes, with or without this
patch, because all sensor types are disabled there (register 0x51 is 0x00).
I could therefore only test that nothing else breaks.

 drivers/hwmon/it87.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/hwmon/it87.c b/drivers/hwmon/it87.c
index d0bfc8e..822d59a 100644
--- a/drivers/hwmon/it87.c
+++ b/drivers/hwmon/it87.c
@@ -2544,6 +2544,7 @@ static umode_t it87_temp_is_visible(struct kobject *kobj,
 	struct it87_data *data = dev_get_drvdata(dev);
 	int i = index / 7;	/* temperature index */
 	int a = index % 7;	/* attribute index */
+	int type;
 
 	if (index >= 21) {
 		i = index - 21 + 3;
@@ -2554,9 +2555,12 @@ static umode_t it87_temp_is_visible(struct kobject *kobj,
 		return 0;
 
 	if (a == 3) {
-		if (get_temp_type(data, i) == 0)
+		if (it87_lock(data))
 			return 0;
-		return attr->mode;
+		type = get_temp_type(data, i);
+		it87_unlock(data);
+
+		return type ? attr->mode : 0;
 	}
 
 	if (a == 5 && !has_temp_offset(data))
base-commit: 19a5241d15ae20c422520e241d77c6bf4ce1f675
-- 
2.54.0 (Apple Git-157)

