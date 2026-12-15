Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377031;
	b=aXf2ge4UFvGi2wwk+xhbCY5pRgw4nVK1t6elA1bgOhNC5c367m4iJj8kelI4uLX36bQL
	 /vWt4E079uUkEiXFdLCiXtyHyO9bdC4jtC4Az1mxpJGr4+LCT9/HfBcMzSY6VkMhONLt3
	 vuJvsY/vXirc0IDXJzRZ8fTpTqSqne3Kdh6uNpISwIhMQ8W8U+JkW3vUYC/cfgko+Rqi/
	 ooTYZDjExx0H9ENN67gvzeR63YJTLwAZj2VNgSFAgjaiie/dKGdNT+njV/ap+xjdYyVXv
	 1X9Fn1JLcVajUFzHAI6oY6YhWmX0qWbIzxEpnQfBRrD2E1DIyfUlPc5ejve3fg4PReQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377031;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=N4uR/jhvAlPC/i/SSJTgTKKrum8a9EFMHd+OXSKLWQo=;
	b=U4QzX9efRbQ+PxJBg6WZdEYtrU62JKu1vlT5+E1Dj91249IZFO/Kk8lLvNNE/FrAko+C
	 3rgtDbl675hY6CPLMQCFcZYUUgzR/naqLMD+5weH38V4u4AE9i1LGHNxcCo1sue8aZh3B
	 mhh64t+ROy1gSCE5cjRc4yRb2MEVam2F9wtD8485AqfztNuOWFsmr7EwLBYnGx1Sr61Ul
	 Hny5Sp88ebuV4OwKnprxqmzIKvFWex5Fq3se/qAfq5nkMuC8dRpcfpUeuFBrBGFd7OV3F
	 THpylG8bP3TeW6bffCHF4BTYT3v+ywRhC3O2Far/WdsUertT+J+qGpoyQR1YBBrFEzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pgl8DbNQ;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0334606A6A1
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:23:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0334606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pgl8DbNQ
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd84544573so9893745e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:23:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797377029; x=1797981829; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=N4uR/jhvAlPC/i/SSJTgTKKrum8a9EFMHd+OXSKLWQo=;
        b=Pgl8DbNQQ881rZf3pRG8TOjbwzCcy8Zqqgh5OoeD51AYKwLpX3LLYSZG0TREPFXLYh
         UbSLhAEb/yoEPxKUibpxmeZZt6YkSQgomL06H0VnzZpdeFXJbWLJM/soX7Nb5DOBCHib
         DB5db9tvxsuWj5ta0yvgXJ/86arNA15fVipeuBUgrc3L45pxm/MM3WgSgHL+bTzMuzpH
         B7X5XZvmTjtXT6HAet2skin8avX4tO9oMgE1X8ettssjkvqQMLqEb1kExqQrN3Se59HA
         jHIG+puhnzSK4lUeS+//uBgN8eJw75FFniajzl6F5MyQ/5TscnmdbgfkBaz862wjrW+Y
         h2fA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377029; x=1797981829;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N4uR/jhvAlPC/i/SSJTgTKKrum8a9EFMHd+OXSKLWQo=;
        b=K6v8v9Uk4c8sWofbe2REhsrNTgFtCEZdFLMu2iSbQjVjo678NsbvDD2/Sq5A0ASLDw
         RshQA7XT7HgSkLxL5ycRTfIptzHHm7KF+Ob7l+L8sto8NoNw/qUjq8czqLSGZ71dAYuQ
         OazQG3rPLOPTEQ8GJxfAlYbFVvE7GzKRqeQ46IQO0JZ7qU1YajP8EzF6lmAibAA8LWE2
         +MbuuYnNDcte1HrfwnU3NDyQXvuSR/f7AoBmlZhGRqMjLghtVpfgHm2YEsSHKPOYURQ2
         HAiFIdKY+Qy4xNpLkCut3B98IQYyEqndL0wIIu3e/LxE2tywTKvyZHgD62dEFlsr4zGY
         PWhQ==
X-Forwarded-Encrypted: i=1; AL+hErGQKph0qH4Cxi5ox7NuKtGMxd3+quRHq7mh1z6uA/yrkMR/39SyTwMSj6C6m02ZqfU8ExSKWQy95aTwL1g=@vger.kernel.org
X-Gm-Message-State: AB4q+uGb0+RUKG01C+tM+tCbYmU05mhhEqUSSO9Bo2eEru+wX0s9/By7
	02s7C/UKdBDuSkyoR+pzX/KJ91c7qwcD9ULsaNLsZB2XQCF9b17UZqx2
X-Gm-Gg: AZFdTZcgrAUL43cR8sS3NjqhMId6TQDniAqBvomKEV8+JAB794BeuUIoqsZMRDpLD1i
	b8iwS6czgDw2w9FX/WFrbVyM47UlKvVkBVFwiYbYIVzmXCTU5sLmf9wLZxtv/QecbSE0WEf6f0q
	QWFiv+ybaKXEPDV/UgEXmYasXhibrp+Px85XG4t5sks/GSuuiibZ9TEE3mpbPVsrQndbONWIT1D
	06FaQRHbZqChGnFJjtihemF/1OOR1jmOBVNdCW0SHOOadEZoYTzt+eiFNpB4bWliOUQhuoswoFd
	9eEjsVJwK3J4BzaatQAYlFroJkdFwiskAN4ZVQUoXos51SYiOpioYJmWVqM8tdmeqZ8f4heGUHs
	WZLh32wt6DramoF6XyM+WSGIhZaAelTeVrHGIElpW/sVxqAbXpV8TGn/MLnEeydFxhXVWkhZomB
	VE1EX9jfiCpjUnklHW7PrAW1No8xnm1L0bnn44n+nqt4mhY2nbT/w3h10e8yfFt7WOYKO1PWT7D
	w3hWCST8nM2nTOCgvqpFFXp9l/mrqPww9HZ7d2bkIv1KlzEHPrSNWTlf6i62GLgWU4i5mjs6Afc
	2qGFdr0j6oMs/C566iVPxl9GE33zWNjUwF9moSfRwjiLz1qJy26w/0JIE/iqGef4pRm0SNOmdnv
	0gnq6//WjfUdfhyo5N07Ey57YnTBESZI+xhteMAKz4se/Ah7gWyJQFCHL6l0PhEwm7FAFylwM3T
	J8KfGwxw88EhDgQRAqrpQWGyQU69+A2smOr6NgNiy5BcfuSg==
X-Received: by 2002:a05:600c:4685:b0:4bc:2528:e971 with SMTP id 5b1f17b1804b1-4bd92d0cdecmr13901145e9.11.1797377029193;
        Tue, 15 Dec 2026 15:23:49 -0800 (PST)
Received: from fw13.fritz.box (62-178-148-172.cable.dynamic.surfer.at. [62.178.148.172])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm119698655e9.10.2026.12.15.15.23.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:23:48 -0800 (PST)
From: =?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Ayman Bagabas <ayman.bagabas@gmail.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Guenter Roeck <linux@roeck-us.net>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
Subject: [PATCH 5/5] platform/x86: huawei-wmi: Ignore EC events 0x380-0x385 on MateBook 16s
Date: Wed, 16 Dec 2026 00:23:41 +0100
Message-ID: <20261215232341.2420890-6-christophm30@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215232341.2420890-1-christophm30@gmail.com>
References: <20261215232341.2420890-1-christophm30@gmail.com>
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
 drivers/platform/x86/huawei-wmi.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/platform/x86/huawei-wmi.c b/drivers/platform/x86/huawei-wmi.c
index 6aac80e38cb7..3629d308acaa 100644
--- a/drivers/platform/x86/huawei-wmi.c
+++ b/drivers/platform/x86/huawei-wmi.c
@@ -66,6 +66,7 @@ struct quirk_entry {
 	bool kbd_backlight;
 	bool fans;
 	bool platform_profile;
+	bool ignore_ec_events;
 };
 
 static struct quirk_entry *quirks;
@@ -150,6 +151,7 @@ static struct quirk_entry quirk_matebook_16s = {
 	.kbd_backlight = true,
 	.fans = true,
 	.platform_profile = true,
+	.ignore_ec_events = true,
 };
 
 static const struct dmi_system_id huawei_quirks[] = {
@@ -1162,6 +1164,9 @@ static void huawei_wmi_process_key(struct input_dev *idev, int code)
 		}
 	}
 
+	if (code >= 0x380 && code <= 0x385 && quirks && quirks->ignore_ec_events)
+		return;
+
 	if (code == TURBO_EVENT_REFUSED && quirks && quirks->platform_profile)
 		return;
 
-- 
2.56.1

