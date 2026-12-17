Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536567;
	b=HpDdA6yq95Z9CSom1hWdVy1QenAl+dCuCPDwT2ceXNLhSdIQBxxlKIKUKUz712owhYQ0
	 eUb1EQr8nClHh78QWuG2oypKqylzk3mp7P4mSX6MPAmdoVN3hmf4sOzI6/ZL5M1wok3GK
	 1Xa7wMPfJUR5MsFjBj+JkAs4aooRUzsIxy+X+ap8rTxlF59z4iXdOahR6YW6AnsJoJ+TM
	 PqHvjxw2ArVwW3QmrenKx1/5GlPPmD4JhAJAQjl2N52OMe3t5jK1GCVhdu1/1QYw6AxqR
	 E/OE8VQIMljvSJZoDMVGheiGUr4/6ALhim7hp2SJaMTw2BsdUqV3efDdR9ZEI03VbUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536567;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=8ujvrap1eIVCdVTvriZx7d3YtXbsLyvzOngIRTjdh4w=;
	b=qclGBoWFbBRGbwErPkuvwJneudw0QhAN2kqSYm5W02CGWp+3qERZ8XYgZfgB2oMZQYeT
	 dSjha1Eb60H586WaO8maqPYT36ATSc44qpZ8FUtwO9z6PA0j0oWb86Y8TYFwgLvF4mERd
	 LV82YmJ2wANdDXeQ0fJCbnJH0YGlXWaBGys1+sv1VVbM9kNy3jiYG7gz0RLeFI3iFK31x
	 GZufi1GBFZCNO/hbZZvOFQX9554du65emIy5HFnFB5MZc101xkzehJbmJdqdG9CK7csMB
	 QzR2KrSKP46G1O0YJly7xym3XmdKag7X/G3xvDEIaFC59DsXZXLl5UHYt8yL7zTlu+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="lG6AJ/vs";
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 059B7606A6AF
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:42:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 059B7606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lG6AJ/vs
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso10466685e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:42:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797536565; x=1798141365; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8ujvrap1eIVCdVTvriZx7d3YtXbsLyvzOngIRTjdh4w=;
        b=lG6AJ/vsi+RKe+6VMHNAtlq4W/QLE3eDt4JKGYgfzO+TxKc5KaRyWSfwtVTI3rotLw
         uYvaqwWMLdOVRT1+Eo6OnTtwssTBAppypLb7lVlGYq2UftFFrQGKEdr0KioUwVYdLZjf
         SBFhk/lQuny8QlT2FV8URdF8vcGLucqWqyhHTewwYX4IT6K1M3Sa0KGoxBAvDVUWjbP0
         ETV+n9cBn5xJ8edcz48cV1C/1ng6IcJUVh5DfheKU5ZW7bkSRDebPv+PVq26HolVEZwb
         DCtYYyXirj05Cx9e5YOXyLsOmdYqR31qsc65aP5yAOVpA633MDjrE3U+0x5cnyHOPHoV
         ivcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536565; x=1798141365;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8ujvrap1eIVCdVTvriZx7d3YtXbsLyvzOngIRTjdh4w=;
        b=IEeu2AUytuADo/07TjpmDEYYxBylqR3ElX+MM6MKECtxqK1USfpaX5dwjByZFylERy
         LDJFvYQGDgw8cNHo92Z/NltfsHDjq91VsWAwXyJ8NJm17ysO5SctqLbxwvQ1FEZqXiAu
         pif2CPtVoSmR3Cf1YWh4onNEbM3EMh3K+jVhcC/9QmhPymkwrZQSR0KAXyRTiklU5PSq
         yKrjpkMB87hTYE41gOpyeHFSoOQiQFXi2R81eh49quJR4N44fwe6GGR9WRa5rGJtWmCA
         SDumaQHgsfQVJ4uS66Z4aYkulB8rR6Wij52z7VV9HYeu45cQRkLL2l/g6NDhahOYIGaI
         nW5Q==
X-Forwarded-Encrypted: i=1; AL+hErE3NJmReLMzg59/99rcU9JpYjNzUp7Nmr8Owkgpl2/QN+7eHztu+ox5YQ40+15Wy3YML+DR8+Si+pdZy90=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2ijnaaTZh3sR9RSPtytKFoYMNkTfEO8OI05Wj7GP3GM+bqKn9
	cF5Clr0rxnyXTP6/IvAJToA4ZCSwNaHxfRa8XaKI4FqovsPmBNn9FPAR
X-Gm-Gg: AZFdTZcP8mmf2sSlxIIbX2TGDvCF/xQ8S222ngXAzXSdTzBGE/ZKsyIH3a/zPj7MjKb
	8ApYlcEbWB0BEqRMQtqYPGwUpB+L5y4IjwefmNa+qowjP2/OiCz/Ql1eWfNz3oBVpfOqHadloau
	fAvcylMG/wKzzcI0a+LvrbaOa0ERsVL1xoIvtdUjF73d+APXz3Yj+fEP7fL+l0NPjsp6L/XvzRe
	toYTfM53llp3QJpPCuU6aTxDHEstLm1y063ORxHbmH4V1v+FhVcSifBoeehds5BNJJNTV7A6RIg
	ONxVTcOo+t/FGPOzogc07AL3GDSjixwSv1FO7qJhRNVAi9dec/T1mZ3wCeOmgN0x8iQfhTjmUNT
	rAfN1KUdUPGMbwNG9NbAv98H9l1aCyOIoxRi8AlI3TwTBBC7/qSFUfaNKgzR3HIteOYgiikjXaw
	EUyZu8yww7vX+ZoUvlTuuudUuyWmN0JsNQRylByLLEAZ9rwFfkdhmVlhQnEDvv+FEo1rjyNWHFi
	XKe+zzn4npgZxD2WduXxUUvqRfvOWj3Vp0kyhj80nL94dDYk3K7RQXz9bejlS3yznQ4YqRXKt80
	Om7rOIybW6YWiNbD+A00FaWX53j1InwNm7YwSO0jwY9Sjbw9zohRvQZqXU/8WAeFqA4lnz85nC7
	sIoLhFoTA0/lgTa4I6CQeD2w4OT38A5GkOVYmrO8aQVizvc4L6Ok9qVo+mYAFfLnJW52e4NXcfX
	pcKi20Sj93V8MFI79fSFA16ADm7p14kWDuJ41LqVhWIK1reA==
X-Received: by 2002:a05:600c:4686:b0:4bd:9511:486f with SMTP id 5b1f17b1804b1-4bd9e0b406bmr56130225e9.9.1797536565403;
        Thu, 17 Dec 2026 11:42:45 -0800 (PST)
Received: from fw13.fritz.box (62-178-148-172.cable.dynamic.surfer.at. [62.178.148.172])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b559fsm220453795e9.13.2026.12.17.11.42.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:42:44 -0800 (PST)
From: =?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Ayman Bagabas <ayman.bagabas@gmail.com>,
	=?UTF-8?q?Eren=20=C3=96zen?= <erenozen@protonmail.com>,
	Cian Ruane <cian.ruane1@gmail.com>,
	Denis Yakovlev <denis@mfthesun.ru>,
	Fuwei Xie <12313607@mail.sustech.edu.cn>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
Subject: [PATCH v2 6/6] platform/x86: huawei-wmi: Ignore EC events 0x380-0x385 on MateBook 16s
Date: Thu, 17 Dec 2026 20:42:36 +0100
Message-ID: <20261217194236.15777-7-christophm30@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217194236.15777-1-christophm30@gmail.com>
References: <20261217194236.15777-1-christophm30@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The EC of the Huawei MateBook 16s (CREF-XX) sends the events 0x380 to
0x385 (EC queries _Q50 to _Q55) without any key being pressed, sometimes
several per minute. Their meaning is unknown, but each of them causes a
kernel message about an unknown key, so ignore them on this model.

Signed-off-by: Christoph Müllner <christophm30@gmail.com>
---
Changes in v2 (was 5/5):
- Bitfield for the quirk flag

 drivers/platform/x86/huawei-wmi.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/platform/x86/huawei-wmi.c b/drivers/platform/x86/huawei-wmi.c
index e25cc35c47f2..a0ea4014983c 100644
--- a/drivers/platform/x86/huawei-wmi.c
+++ b/drivers/platform/x86/huawei-wmi.c
@@ -75,6 +75,7 @@ struct quirk_entry {
 	bool kbd_backlight:1;
 	bool kbd_backlight_percent:1;
 	bool kbd_backlight_scancode:1;
+	bool ignore_ec_events:1;
 };
 
 static struct quirk_entry *quirks;
@@ -163,6 +164,7 @@ static struct quirk_entry quirk_matebook_16s = {
 	.kbd_backlight = true,
 	.kbd_backlight_percent = true,
 	.kbd_backlight_scancode = true,
+	.ignore_ec_events = true,
 };
 
 static const struct dmi_system_id huawei_quirks[] = {
@@ -1020,6 +1022,9 @@ static void huawei_wmi_process_key(struct input_dev *idev, int code)
 		kfree(response.pointer);
 	}
 
+	if (code >= 0x380 && code <= 0x385 && quirks && quirks->ignore_ec_events)
+		return;
+
 	key = sparse_keymap_entry_from_scancode(idev, code);
 	if (!key) {
 		dev_info(&idev->dev, "Unknown key pressed, code: 0x%04x\n", code);
-- 
2.56.1

