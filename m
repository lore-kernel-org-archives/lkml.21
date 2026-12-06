Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796525124;
	b=EQUByOlsK6hy3gAPkRp8PUkE0UqNMcFodJ1r2xn19tLKsClsFFAvELBIfYjgGH7Y3fJD
	 mMQ2axL0mntS3/oB+7RxozGyZA0Q3KlTKW1BBwj9vT3N+tkDcB6NDeZa9xnPZD8RBo/fQ
	 HBp+b1S9sxc0d5//HQA6hPh60xbQ9X4HFPXE3+JeG8sPNIa43HNEBNcc3+saukq2ABgNF
	 XE1/yFXmhcAwcoOSUUwtCg45xXc7xilDxpx0wMj1sIbJp7UcO6A77OtOT5Fxke0IdLxG3
	 ZnEkYaxtlcvHqngF1A7e6RDiB0bl5bO2NIjTDjM2RtckK6Zp3sS9sx8WyErIeo8XBSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796525124;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LC3XPHmyLXW7cFu3O2tUmVn86NtTi6PmVoDCMaDsqMQ=;
	b=St/qym3MV1ZYnazQrzNyZ9Dzyyj1q5JzHVls0TlCQ3LT+hN7lmgVxLTermppniFOSkmV
	 OnjZUIEH9qbt8kJtlz1tyK5f7e1Wi5mjpNUmQTuOxJkZ7LFVWPhoKeTFCEnhJCbhgss1D
	 Y8qINQ8LW4vHgHaj13I0ge8mPIbmpY6fmCC86vJlkkewqoEzc6symghD5fIl8uWpt7w24
	 N4siLSkWFtoa9/aoTM/ZbqGH3fIwpU0qVva6fzkYukcjvlpQwS8D6rHXerT0NIGlRnkpR
	 SYSU73+SOHCwElkYvq23M06dB68l9W6NzX+hWebvLBA6pPcooSzD4HY4NoIDqtZD6Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=httkcnOb;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64182606A6B6
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 02:45:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64182606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=httkcnOb
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-3874cf36e63so3270522eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 18:45:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796525123; x=1797129923; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LC3XPHmyLXW7cFu3O2tUmVn86NtTi6PmVoDCMaDsqMQ=;
        b=httkcnObD79H1EluvTDkw0JxqW2XAaN6AnXl1ToQuIRMMSgShbWmqDFppBRnlPbmwn
         VCPtoZvB+WsPVoAomTpKf53kOfMRX7otJTivAYcAPWD6KBTTItovQne7wzKgFLUZjAAb
         0at+sazXTlW4YKGhVBXZNppLTNE2WNW1W0g51O3IlBz212G7g94cycpFiAGVunYAD5Zm
         KBH3TgiNkl+wCDFb+Xl1GfB3u6EWXa3Yyhb1pEubOWYgM/spKwWcWg5HoCLdFAvobPiq
         pxszzIO2oVVDH1y90qbOdisHTW82M6OZw4GkdxgIH2xhbPdG82q3BuHq5t+/dkfR17aB
         baAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796525123; x=1797129923;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LC3XPHmyLXW7cFu3O2tUmVn86NtTi6PmVoDCMaDsqMQ=;
        b=Znbuty6YFer+pVyK2EH1Xiu9dQ/0L8gsetTF0ITW7kraFflqX82Y42FjzXblI0QMWe
         v02jhROmLA8TLJCsLfT0VYx4VK9IQQZpMtVinavd9dcCE0mz1A1ugneNQiD7AOuZMLbV
         vVawgAZkF73MyxmhmmrPT5JYOVXJdGta8tGOmJNxWUxifZmkBYo8Z+9c5PD4GxfN/mpr
         Qe/VtQ2puWRd61T1p/24xcPzm5akahGb5wCnfSiTtLAqJX4R1KIyR0OtCi4yrYSbGi+T
         /D4bNBCRJhsiq1wJ5+Dzvh0IIrMh6p9I1tSj0JBmWT0k1D+3OGx0jscofUVQuaA9tPsT
         xuLA==
X-Forwarded-Encrypted: i=1; AL+hErFq5/wvHssTKUWIp37pPkZvw4tAdJGka/a+ZCL9pYaZbeOAEhIjs4XRhmnFNSxGyfBWyK6IeJTUYDrwi7k=@vger.kernel.org
X-Gm-Message-State: AB4q+uHXijLVzwEgOpazw2wPOC13OFNDSEIQHGwiUNqdhYr1Akwsr9Df
	kXWYSOAv2Zi6yQiN6bq9pA04dQv0ZARAYDpvDhd027A1lH6NBb5rQkh4
X-Gm-Gg: AZFdTZc548rWsUIbSwFwe66jmXQbgoMcjFmPvYhQPD5whF+CtzzDXt/p1fgKGsjTC1Q
	gGcqH7VSvXyU6DSfKmhE7Ib0DP8DSG2Cl/dUJzKMf4Ba7harWFKHVM+967CKTc8DOr7s6HC3cpj
	+jfxGNTAyicpZPRDZbbDsnEGG4CRJWgXz5MeM1aTS+TGjVN1Zz6p7d6UV7Um2RFjoOV2IFdiZ1K
	ErYyGL66296GEyza7ifIalWwE0ACinNBTjoWrGkjRMYcHCbbdGiNiwOOP/3nSePekmEmMtFQNr3
	tnet4vE1EvJy1Y0AifvhT7v/UAt9DFOX/txJysGLS6EHS6NxYmImE1vIzO4fsSY/9KaN2jSvibl
	UaEfHu6IJMzw40zZlyGs2WC8iZPgZRj7IDXLZfeG1AIV6ULdhNz7IZrgsNobFfO6pnKqmaCwzNT
	tbweQTCnQjrWIPSpPPFHsQIRfdr7qHc6iYuHjQ3ZWu0+3II6Vr022NA/0TvHzPhGrn+pot+8eZZ
	fIgXwKaYNUrgqI23jaztKnYhzNoY+Pw3yzke2q7Oxurxwlc1NLSNrzQRHfkZ4cVoNN8tAbVunJp
	+TiiIx+9ewIdybeP/wHUtBwkMb5uM/p8Hj5VdUL6jCAk7bCFCDgAmLWA3n5dMQcqhmZzCkpQsZu
	RhINc5TgcOhKkKaXlmzwj/N7+rCghWNgNSzYgeSPXTBQZiceElNFLsLdyTbpxjXzGZcCjteqE0k
	5Qhl0=
X-Received: by 2002:a05:693c:63ce:b0:386:1920:ea0c with SMTP id 5a478bee46e88-387521b3e38mr5426117eec.37.1796525123428;
        Sat, 05 Dec 2026 18:45:23 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm25637026eec.8.2026.12.05.18.45.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 18:45:22 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Bastien Nocera <hadess@hadess.net>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 12/12] usb: apple-mfi-fastcharge: Simplify match and property_is_writeable
Date: Sat,  5 Dec 2026 18:44:56 -0800
Message-ID: <7be74b3b899167a181d41b1c32da6099602c02b4.1796524906.git.rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796524906.git.rosenp@gmail.com>
References: <cover.1796524906.git.rosenp@gmail.com>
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

Check the 0x12nn product ID range with a mask on a u16, matching the
type of the descriptor field, and reduce property_is_writeable() to a
single comparison.

No functional change.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/usb/misc/apple-mfi-fastcharge.c | 12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

diff --git a/drivers/usb/misc/apple-mfi-fastcharge.c b/drivers/usb/misc/apple-mfi-fastcharge.c
index f6355db6ec99..41eb0d56f9e0 100644
--- a/drivers/usb/misc/apple-mfi-fastcharge.c
+++ b/drivers/usb/misc/apple-mfi-fastcharge.c
@@ -154,12 +154,7 @@ static int apple_mfi_fc_set_property(struct power_supply *psy,
 static int apple_mfi_fc_property_is_writeable(struct power_supply *psy,
 					      enum power_supply_property psp)
 {
-	switch (psp) {
-	case POWER_SUPPLY_PROP_CHARGE_TYPE:
-		return 1;
-	default:
-		return 0;
-	}
+	return psp == POWER_SUPPLY_PROP_CHARGE_TYPE;
 }
 
 static const enum power_supply_property apple_mfi_fc_properties[] = {
@@ -169,11 +164,10 @@ static const enum power_supply_property apple_mfi_fc_properties[] = {
 
 static bool mfi_fc_match(struct usb_device *udev)
 {
-	int idProduct;
+	u16 idProduct = le16_to_cpu(udev->descriptor.idProduct);
 
-	idProduct = le16_to_cpu(udev->descriptor.idProduct);
 	/* See comment above mfi_fc_id_table[] */
-	return (idProduct >= 0x1200 && idProduct <= 0x12ff);
+	return (idProduct & 0xff00) == 0x1200;
 }
 
 static int mfi_fc_probe(struct usb_device *udev)
-- 
2.56.1

