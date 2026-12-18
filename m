Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797577317;
	b=XB7KUSbyhQUNmR6DW+kc2XqGPw8grqoqo9MmTOl+v1PHftkI0zrKZjCU6x06ANAJX5Fi
	 GTgUU6bsxx96kbtf5Yb9sf4JOf4eO4anuMlS+k9eTENXlH3ZPjSzPsv08pdZm6KGISodQ
	 jhE+JpKxhTNJklXDXj2cKnZubGi1GX7KVdHKq/R7UkdY3/9qOu3heLYvMhlqxYNz+R98Y
	 5+NH4BfqZ9nQ6jpf34NU1Q0MJcuLXvb1k2BMh8guRosiWVAO7XHVLbcY6sugX63l4+//m
	 19ZHapriAV90GC+irKJid/bE7w1+N0Mxwpblv3eC0RHWqRjGIiTsnBLOpbY+u/YBQXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797577317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=UbKvsR2COPqOtc9ODEDQCVOIR7TzajOVqzEw2A1+ewM=;
	b=AY/bhQ3Mehgn3hV8sYCwH13Vw381mQhzjSa03Byuaj5YYtxs4LBuciHK1FniT41TCJGG
	 Gl7MTfAWuqcOxq6Iba+lTtoztrMzKRZp99w4C0PmT6CsTLaCw6NHnnjLMoNFpytcVGIMV
	 FDTExI/hGuTBL82FpmXcDJkvBa4oMPka5qomlTKnNW7ivflFqEO5YDbGYZuMMguXQgZv8
	 OfGlCfbLBY/08kgXrJdS12aJ8HQOVcsbsBVaUzwz3hPiSB1Oo2m+l3P8YdGhlqIMZPtN8
	 IlzKMXLTBelY6PCKQCAJ8PhfTTiVhBb3B5KJfGlIqItlRzKprSBFYqUgiETQs0wpzxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--akorn.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=erj0ofym;
	arc=none smtp.remote-ip=209.85.210.200
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F31B0606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:01:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F31B0606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--akorn.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=erj0ofym
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8f2283d705fso313475b3a.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 23:01:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797577316; x=1798182116; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UbKvsR2COPqOtc9ODEDQCVOIR7TzajOVqzEw2A1+ewM=;
        b=erj0ofymFufyE+4+w+ssiiGuc6+IllBDWHg2cgtxuPtv+R074tmMaQlnhQVyPIbZN3
         TW9/Kkp7DKDUwePYcwgQ+fhsWtOuriN4VIaHT1fTdVsXYyR5tdoqcL5S+AqKXTbK/mW6
         9yvkTmnS0FY1yU3qZYIL2rI8f8o/hWR0cU/PUnpHEs2kM+NUWprvnINSQnqKZ9R4X3Sv
         iRLRUVbB7bUkmIaI5AmyOhTsPSDOTzRirFv6QPTc07CjATJTA4fptvRKciksJYyHajqG
         hDQ/mPT8M60OcdQsaKMUPsWxOLiffL2HC5BNrx0Qgo7C86Egy7xfnK8tdqiXxzwdC91J
         ZvzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797577316; x=1798182116;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UbKvsR2COPqOtc9ODEDQCVOIR7TzajOVqzEw2A1+ewM=;
        b=jmKWoV8k83P8rI9oDiywag5xtxm/j89DoKIgZVvu+t4oh0Dn/pXGZdSjVfJWOUeMMI
         pbj761nP1AxGjh1lIu4oYWVEHcYE/VeFk7nlKWiqD5JjtT3QmX9XuCWNqJZ929MQfFAB
         39yEAmMfa5CrBnVOScchJGRZSO96oBsXQSUiUWDP1LqDi3WlT2BGsCk83DnmZotyJsDh
         /jnb6Ic+T1+zMjbRWvYpbLmmFzhBm0F12t1OKoeeaqtJlJV50okkwFKKecGYrWYLxN/6
         vxgI5S9czGCSjLd/SGc6MYQkNieoJqNijRNcFFIE7IG5cbGbLt/RhKpKSy+R8SvYZw1C
         lRuQ==
X-Forwarded-Encrypted: i=1; AL+hErH008fK1kFJabVdaJL3DdswylqemtQwrq4+7IgAH0Y16uAm2vo1oL9RRoEu5MUfXAQcn6hFX6gdQa1XEMg=@vger.kernel.org
X-Gm-Message-State: AB4q+uF6FnD2gNo5uutPfMXMHNzLODs/9j020pU42tiW/zLjK/xmdkfY
	8leGDwp4NfLaw3tB80ZxqOF8JsrbyLaLB4pEnvSxvk4Mt7QGeTDuZmGUqXTcJEiQFcg6DX6w96O
	zxA==
X-Received: from pfei13-n1.prod.google.com ([2002:a05:6a00:c04d:10b0:8e2:9228:9d48])
 (user=akorn job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a00:4c90:b0:8f2:37f7:ddf7
 with SMTP id d2e1a72fcca58-8f237f7e08amr345328b3a.19.1797577315405; Thu, 17
 Dec 2026 23:01:55 -0800 (PST)
Date: Fri, 18 Dec 2026 07:01:46 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <cover.1797575971.git.akorn@google.com>
Subject: [PATCH 0/3] hwmon: (pmbus) Select page 0 before reading registers on probe
From: Arthur Korn <akorn@google.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: "=?UTF-8?q?Nuno=20S=C3=A1?=" <nuno.sa@analog.com>, linux-hwmon@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Arthur Korn <akorn@google.com>
Content-Type: text/plain; charset="UTF-8"

pmbus_do_probe() initializes data->currpage to -1 and calls
pmbus_init_common(), which reads PMBUS_CAPABILITY, PMBUS_STATUS_WORD
(or PMBUS_STATUS_BYTE), PMBUS_WRITE_PROTECT, and PMBUS_REVISION before
pmbus_set_page() is ever called. If firmware or a previous driver
leaves a device on a non-zero or vendor-specific page (such as 0x80),
those initial reads can fail probe with -ENODEV or latch
PMBUS_WRITE_PROTECTED chip-wide from an unexpected page.

This series ensures multi-page devices (and single-page devices with
PMBUS_FORCE_PAGE_CHANGE) select page 0 during pmbus_init_common(),
while first marking two drivers that manage paging themselves with
PMBUS_PAGE_VIRTUAL so they are not regressed:

- Patch 1 marks max20826 pages as virtual in direct addressing mode
  (where Rail B is on a separate I2C client and PMBUS_PAGE is unused).
- Patch 2 marks fsp-3y pages as virtual (it maps logical pages to
  non-contiguous hardware pages with a 20-30 ms settling delay) and
  routes all remaining pmbus_core ops through set_page().
- Patch 3 calls pmbus_set_page(client, 0, 0xff) in pmbus_init_common()
  right after initial PEC detection, retrying PEC detection once on
  page 0 if needed.

Based on groeck/linux-staging hwmon-next (cc857992480e,
hwmon-for-v7.5-rc1).

Testing: Compile-tested on x86_64 with W=1 (CONFIG_PMBUS=y,
CONFIG_SENSORS_PMBUS=y, CONFIG_SENSORS_MAX20826=y,
CONFIG_SENSORS_MAX20826_REGULATOR=y, CONFIG_SENSORS_FSP_3Y=y,
CONFIG_REGULATOR=y, CONFIG_DEBUG_FS=y). Not yet runtime-tested on
hardware.

These patches and this cover letter were drafted with assistance from
Gemini.

Arthur Korn (3):
  hwmon: (max20826) Mark pages as virtual in direct addressing mode
  hwmon: (fsp-3y) Mark pages as virtual and route all ops via set_page()
  hwmon: (pmbus/core) Select page 0 before reading registers on probe

 drivers/hwmon/pmbus/fsp-3y.c     | 68 +++++++++++++++++++++++++++++---
 drivers/hwmon/pmbus/max20826.c   |  6 +++
 drivers/hwmon/pmbus/pmbus_core.c | 42 ++++++++++++++++----
 3 files changed, 103 insertions(+), 13 deletions(-)


base-commit: cc857992480e1d4a9a945bbdcc3c63770cac488e
-- 
2.98.0.rc1.299.g237ac43ce3-goog

