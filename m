Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957976;
	b=nif05xAvtP4L0PWT+Ms2ZDSBJC9yq56JBV7s9AqBMsauUxfxfudcD/Woj8xSfO1UUMoE
	 9fc6sqSyWv/6zOgRJh30eEwJJ3SlluJVZRklMVKVunZPqUgytXRmzyT7RVBcOEQw3A2UC
	 mhmlO5uYEGF9u5ZNzM6xfTm0bJv/I9hGO0mRgiHcel8C7Qo4Hs0VKSwnAJ5fij/khKeCS
	 J1Vd/0rQzROb6+6KvzCEiYKyilOcTwVzjJ/Wjz3+WBGII8aN6ZAzEtVqPBFHpXvC09hlX
	 qkyWWCYS7kbWV74IgULIhYcFbX+YEF6qMQwHolbUFXRUnHE1BrOxkGE++1RbmSP0Qsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957976;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=lp3XDohPZzD93zIwpZiH719HuSwqjlrsqBfkDe9ciOA=;
	b=etSX5C4m6xjaaBLMKfwa2m4TPmt4AMmZ4S+jV9bYCn2GIEk6J/uk0JrrncgJD3JP2ly2
	 m+V17SvZP88ykcE9AkoJLHVT03GygV7b0qaGSecBRqik3gDElo2M062Xsv7NdmCwc94XC
	 iweeFJ2aLN3WrShfaWSihEou87kKb5eJIN8RX+wwEuwcWJHOkQNT67hEiqAsDwNxM6wwA
	 TIPZb0Cqlf7bADAzI7pHUZSNF3OzQ/5c3fTO7I8nz50/xMWQEp9jfQNzdBYgYqG1fTMYy
	 MHHCG74RTyJ/fzwnNplA/ZBOwgjTF9C4YKmLG9/zR/AkbLGeayJ1GcNPQQ8gWPA8vgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r2Lm4bcz;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2E6E606A6A5
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:59:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2E6E606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r2Lm4bcz
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b89399d92cso50291a12.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:59:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957974; x=1797562774; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lp3XDohPZzD93zIwpZiH719HuSwqjlrsqBfkDe9ciOA=;
        b=r2Lm4bczC9SFLRGl5OqZ9s2bzFz1RBlQU+jHnFazQkYCV7OlfxvXL+Wt0KK8FHiaX4
         gjLPr7WRQhsCdGKmaZijTmyzOpat/N22qaysW/K4xrAeArtc0SEG9c0meHcRN4/SaJiC
         VzTppFd8TzGk2lNO+bbrWfnuktnq8G1uVGm/iK61QO2zvmAstoYHnGnTksfmkGsCKJ0r
         MDjZz0wM94fswE0zPezLpxm8xHlbZKsI249V97uDENHNuk9pvNQ75HKVcuUqG3Y234s8
         x1cCAy/gXUjwyW0l4N1U0U1h1oJfg3+aQ9RUNkVtp3/FViuyiKG6mqvoI000xzIjIkrn
         uc5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957974; x=1797562774;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lp3XDohPZzD93zIwpZiH719HuSwqjlrsqBfkDe9ciOA=;
        b=X3WRKLPQbp+wm5mVyffKq5TE2CKQn9E13cotA9crs74l6dBfx0UE/zuCqk2ZJPdjLv
         0hbqmtOuAS3t1vqqWhwJ8fhLQJk9llveTrihhwDR34q8zqqTOQltmlHA0R10nmL5UYZq
         a94yPiIe3T6Adq9nnbgORs9M2SGSWuP9u9zHaCYKx2sCYOxQDtpq3kf1iNaHhsBkEhTA
         s5Wsq1iBpM81/NFYgIF4PbP+8xXkh9c2182kmpwkVu2IyyooxEQyyL7fkPOBb67cw2b4
         IRbVNHXHiq2VsvDfetCZ4wCKTcuxVdOE3ZnJ2xLzGV13F/pVClYMnv2BSAuw40Htywmm
         iunw==
X-Forwarded-Encrypted: i=1; AL+hErGU2BrGJCgcxw0V1BUPiyr6pogCSp0iF3ABJoRDqs7G/5jtHZUwOwIuZwyvr5Lez/IVlomnN6iVX5u+XiI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/DkCqd1vUwkAZTrYcSZPG/6SmS3ylDn+Gyfxp2orwEqtjg3+yn
	pD42/NR8BV3aoNYv/DHik4H0gIG2eXcp68cEVSlAfHl7OkosFmfV41GM
X-Gm-Gg: AZFdTZdO4VhHpLVmYIOHfLgbGaS4woiMEE+mcUNjos8k4ZC+udjG7Kvc6uWDbUqxVPI
	0EEUry4yUcCYfjS5yXh5L91eoQ5O/UsAOE79lW7FZzrsnw85zIh2Zfyt1Q55NOBL/1JNKGipIej
	RRqfZmHZDj5yxo1NROZglsCinffREGdFaBB1WiRNy0Nd7c2dlGaM+j7FlTC7h7Xlgm00UT2hKKM
	d8B1FlTbJxQ7Bbmq5SrikZ1ikRR2lksmXs4JwoRrZzzMFshvfzYhBTVgwWZVPTvpETc35RSg/LK
	6sBUdefm3oa9Y8wIRMR9BMzSB/lPpu97Gpnfn3nsIsEI7sEIheVClHxHxhceAsIvrLk49p9lXCU
	XI2i2CmYsa85brO0sd2fudVrgphRgX0tti7YVKGMTLN5KC4zVItLY+scDFET2BcgnIcpeu35wXY
	GWcpLuhdHRanzSgJsdROaal0AoY0pNc/oHXW4avJ3Pu31A270yqP3OcUQoqiaqlwj2T9jvSltDr
	oiUKdSFrHAckQCadQA6jUFBQy7tNQ46E5QTO+DNDaTUtNBHQAK12A8hcT50epHGjisQ9fyW3s8o
	0HlDQDAkCacxrt3eei923SSa5CYenzWNGJ02/n+xIcfCLcfy0KCKYfNPEmepUgUIAcbcCB/Lxce
	nFJEjqTk=
X-Received: by 2002:a17:907:a812:b0:c55:8557:5a7d with SMTP id a640c23a62f3a-c55d0da652cmr79489166b.1.1796957974103;
        Thu, 10 Dec 2026 18:59:34 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.18.59.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:59:33 -0800 (PST)
From: =?UTF-8?q?Tomasz=20Paku=C5=82a?= <tomasz.pakula.oficjalny@gmail.com>
To: jikos@kernel.org
Cc: oleg@makarenk.ooo,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	tomasz.pakula.oficjalny@gmail.com,
	yfzhang23@stu.pku.edu.cn,
	me@cherr.cc,
	info@w-valzelli.dev,
	alessandroturnaturi@libero.it,
	lemon.xah@gmail.com
Subject: [PATCH 08/44] HID: universal-pidff: Completely remove fuzz/flat
Date: Fri, 11 Dec 2026 03:58:41 +0100
Message-ID: <20261211025917.2662277-9-tomasz.pakula.oficjalny@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com>
References: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com>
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

Sim racing/flight hardware is usually accurate enough for "jitter" to be
actual, important data. Fuzz (jitter) and flat (deadzone) are better
handled by games/configuration software.

We encountered hardware where
any fuzz added by the kernel stopped axis from reporting 0 and thus
a game was not allowing certain operations that require completely
letting off throttle/brake/handbrake.

Closes: https://github.com/JacKeTUs/universal-pidff/issues/130
Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/hid-universal-pidff.c | 15 +++------------
 1 file changed, 3 insertions(+), 12 deletions(-)

diff --git a/drivers/hid/hid-universal-pidff.c b/drivers/hid/hid-universal-pidff.c
index 6ecd1c18ad8b..e77e72ca4d67 100644
--- a/drivers/hid/hid-universal-pidff.c
+++ b/drivers/hid/hid-universal-pidff.c
@@ -119,29 +119,20 @@ static int universal_pidff_probe(struct hid_device *hdev,
 static int universal_pidff_input_configured(struct hid_device *hdev,
 					    struct hid_input *hidinput)
 {
-	int axis;
 	struct input_dev *input = hidinput->input;
 
 	if (!input->absinfo)
 		return 0;
 
-	/* Decrease fuzz and deadzone on available axes */
-	for (axis = ABS_X; axis <= ABS_BRAKE; axis++) {
+	/* Remove fuzz and deadzone from available axes */
+	for (int axis = ABS_X; axis <= ABS_BRAKE; axis++) {
 		if (!test_bit(axis, input->absbit))
 			continue;
 
 		input_set_abs_params(input, axis, input->absinfo[axis].minimum,
-				     input->absinfo[axis].maximum,
-				     axis == ABS_X ? 0 : 8, 0);
+				     input->absinfo[axis].maximum, 0, 0);
 	}
 
-	/* Remove fuzz and deadzone from the second joystick axis */
-	if (hdev->vendor == USB_VENDOR_ID_FFBEAST &&
-	    hdev->product == USB_DEVICE_ID_FFBEAST_JOYSTICK)
-		input_set_abs_params(input, ABS_Y,
-				     input->absinfo[ABS_Y].minimum,
-				     input->absinfo[ABS_Y].maximum, 0, 0);
-
 	return 0;
 }
 
-- 
2.56.1

