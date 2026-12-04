Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796401947;
	b=fT9O8k/QA7yAbocBLVwgUXaJzOdqF6s46IurUxXF9XpnRcUfEeIdBSwjwuA8/sYaN8CT
	 6/mAIFDb8DwtchwXgmd6ro+C9sB7Av6majJ9AnvPMYnfmnUmiHwGHD9Q6TMXosyo5gryG
	 Of0Tq/uMCfmMGmuQtYiNYoHbgfTEV5sgj7nBNiSS197UapW5vijJjRgKWb/43376BZSsd
	 afsIuu9tIZPYEoKIVdbz+aS016JBGN7tBgiPsyol0fjMJLUcEH++vU1pOPRIEI8HsaEAE
	 Q7mpwx2q650Cm8jVTmGxOUlXRw3maXUCK55r31FghLH7WKaT/XDgBZHgWF/B4qcsRnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dEjOZ+PQoal45OjlxvKMlMOLwXDUpEXjpIKwDu5WzB8=;
	b=A/BOpfCNjY7lUr3HL4MefoORAnHPK678eC0D+8/akzClD41k7YQrrQUbHPpxzy9NTIii
	 gGVuB33pfklaPIivvDZF1vl5XWzjNmecP3aEqKhOP3Y6ngpAAL74YFrEf7Q5/Sjjwkbcz
	 58K97gVuLzR6dc7sgLtg4Web900iZ3o4PFGaFp2pvkjfGFb9sKQ95Xnw5bIt3DeyX7zeg
	 IB7oT+XiJccSWj+POBHW86WQtLCKOOnVE07McIDJC4hXwo/5xo0XnyV3P1cPN6x5BFVZ0
	 BIq9X/ltLRYGkvyJtkTJ57/WntJCYcPodMjsiEkWTVzL7FmePmqsGBFTcCIkqjH6yfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Na/RiRTy";
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27BD8606A32F
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 16:32:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27BD8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Na/RiRTy
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-15ea896ddc8so1504584c88.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 08:32:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796401946; x=1797006746; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dEjOZ+PQoal45OjlxvKMlMOLwXDUpEXjpIKwDu5WzB8=;
        b=Na/RiRTyQNZqUBxkKK7MTQXMwlzlj9Y0EoUTs/nLvqXgXgqxe4phAL6oH3TheZrQUg
         qsDOwouTFYPsUiXIpWmHeLPgqPZ3mBBbYN7bljdQZaE8AtYU+a91ywsWG6Kw+5eHL1K0
         99+/RzxVp38TE9FSMi8lTS6zilT1wRJziWtS8xdKn0lAESoa8Yp1419iMuu6j/QMYDDq
         Hgvcv7AASncB74Bd8qeqp4SAPpTVgljeqiLxD471RDSP9aziGz+3kJgvVNilskwcOxmC
         3qOkERy/yltKbskacmNYRASCzpbsKFj2ubAOrFgxSfwpHtMfkJQrBLJyv2tr5lx49oci
         x+hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796401946; x=1797006746;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dEjOZ+PQoal45OjlxvKMlMOLwXDUpEXjpIKwDu5WzB8=;
        b=Cs+28pX2mKvUkc9BO7IQghaQAlGmXmsSl22zHZWlLY6XS/FYN8pxi7zWi7CPWyFzca
         xE7gjsbBHA3HQSsoEXYvdLoASkCRIi4nyX99l2s4K+nAV1jdU2V7TBA5oP5ITua+nPiy
         S99IIht8CXLowoEDnsrKHkTVBMbjePDaFaPtmwtbUsu9KRQ5S9CCjqCgr4aa71XCeI9h
         7UuUiUOkOO+in2vUgjY9880NveWaWcHwUekcs4eUUxEPwaNRZ29TCP7gB+ZRAinxX7Ku
         y20A75ZXnuFQry8wnaJdtbDsf0Nt9IyfuHCk1xtF17Fbndk0M8qr5GwTD1zspCit9eOf
         5Liw==
X-Forwarded-Encrypted: i=1; AL+hErExtIDkweFuTE9VzrMAKd9CbIEmKT/xJH3hrPX4UJH5TINBQo5Seuj2OuURF0wTxlHr0lhbhmZwKG6bsTU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0PlCHcmMsxPTyf2ZjH/0l1lT8sP2eMg0szS8Rm9J88QXM9ZtV
	SRg5RWAhPDl74XRAjlWzoSoxBlkP2bp6GntAqNwez0nEeIRA1IMYpfoF
X-Gm-Gg: AZFdTZeGLL2ofV8gSI09JIdOnWjCQE6ekmHAX5V/3ODWDE3KLCbYBTDzFCC7wjr7eGk
	HBB7lt8VYlkXozTp2DeFl5PWieIvz6MA1qJ6GTmIzgbVki1T4sjvmeMcdWc/8I3w0nPN0YE3ZkY
	XidK/05D1DOZKZ9kHny5fqBsrtZWlf4PkSJ+4zbfkOWiJ4XyEPUjiJWmrcLnNQJ2dkQVy7J0cAD
	vuolrQvwwLl1xSGHkg2C0rJFJkoKHJJOjWd890VvnJXDCjvbqhWNNPc08Z863V+aVA/ZP2jDqRn
	dPuaAgf9ZI3kJEU+cyAhrVuY5BhBRApEIOUjBE64uc/stQd/f/WQB/t8PF3M9+8I5V7xvJYlzfh
	8SGJwSDACX9EO2vwtM3UQwc13TTv2wNzCcdCBKXZPfVkjg6r6/OX7QsvG4936VpMtCK7aMThMyf
	FIc//MnXp5TNpzqdZa8+23TNWE979gk6P9241CdZNiUoqKZbCuSaK89d8G83Xa7ANblxrhFDLap
	C2Xm7MceHsSDisP3kgXWhA1CughLZZilpTXmvXWMTaLIpUmAH/XTtqiEDTC8RNXcphLeS8yH7fh
	i0xtwxAbPJU2bvD2zSo6HvZL4zTaIdmPTNLH26xqe//jtEIhhi94Nm0dAY9pMl0pLB5bbsftyEx
	LSHMTM9wZ/pGrpuxoe/PRqABoxMcGuCwaZifWQy1M9CJy+ty0Nk79R9y4S4yguRqrMaheYinAwt
	CBH/iRtbR4IwTZVmsGahjeIduupB4s6c4dxaGGujbpSQ==
X-Received: by 2002:a05:693c:830d:b0:386:c4bd:7ff0 with SMTP id 5a478bee46e88-3875212957fmr2357662eec.13.1796401946191;
        Fri, 04 Dec 2026 08:32:26 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm10070507eec.19.2026.12.04.08.32.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:32:25 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Gwendal Grignou <gwendal@chromium.org>,
	Stephen Boyd <swboyd@chromium.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Arnav Kapoor <kapoorarnav43@gmail.com>
Subject: [PATCH 3/3] iio: proximity: sx9360: reject fractional event values
Date: Fri,  4 Dec 2026 22:01:58 +0530
Message-ID: <20261204163201.924347-4-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204163201.924347-1-kapoorarnav43@gmail.com>
References: <20261204163201.924347-1-kapoorarnav43@gmail.com>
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

sx9360_write_event_val() ignores val2. The threshold, period and hysteresis
are all integers and are read back as IIO_VAL_INT, but the core parses
writes as IIO_VAL_INT_PLUS_MICRO, so a write like 1.5 is silently stored
as 1 and -0.999999 is taken as 0.

Return -EINVAL when val2 is not zero.

Suggested-by: Jonathan Cameron <jic23@kernel.org>
Fixes: 1cdb4c47f7f5 ("iio:proximity:sx9360: Add sx9360 support")
Signed-off-by: Arnav Kapoor <kapoorarnav43@gmail.com>
---
 drivers/iio/proximity/sx9360.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/iio/proximity/sx9360.c b/drivers/iio/proximity/sx9360.c
index b50bdc293934..1fcf270ce5cf 100644
--- a/drivers/iio/proximity/sx9360.c
+++ b/drivers/iio/proximity/sx9360.c
@@ -599,6 +599,10 @@ static int sx9360_write_event_val(struct iio_dev *indio_dev,
 	if (chan->type != IIO_PROXIMITY)
 		return -EINVAL;
 
+	/* All event values are integers */
+	if (val2)
+		return -EINVAL;
+
 	switch (info) {
 	case IIO_EV_INFO_VALUE:
 		return sx9360_write_thresh(data, val);
-- 
2.53.0

