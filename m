Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622755;
	b=0JWQYjLSlKwT/0VihiUDDKQo29PV4O3ey48kA+XtJp0wjexrlyiygNjhX7DWqybmjZyv
	 ADxskX8CBIAUCWHgHWZ+3ptNa6tS+ZbHC6FIC7N1cbLEyFrlRs9mnzBbfvZCwr8BFbgOU
	 pYTzA1X+9OQAAyfwKlGxitjvGm09k/6aCgJ8T5z58xJ5spYU+1YYGBPgPJEaHfeVfCmui
	 gMmunLkyLQNj/i5KavmnwmHCPf4h0DgXg6dAxDE8pEKZ77eeWDlLhN3Gawgg4slTcuUo/
	 lB7roVyl/C9d2MvWeuOFIVQiBPVULZsLL4tdY7/V21FPeZKSizGeeHv0zKiEwdHMsQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622755;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lVy7Fq4RuUBfEPNlpniQYlMZXM9V8f9/6JPWX9kWHO4=;
	b=ZhCBTDeWLnAqCQBf++1d8pvtfkUbXsgo8V/lA3U7hRgUY3gTfmsr4dRb8wDgMBJGcsRH
	 h5c5Mlpu6Y8ggtAKRpgrlEiQi61M5QzhNmDuPF4Enf0ckSazta7b9XiY7NBKLA0ph+bC8
	 vSndIdUaaVf30K3hK1quoJUFHWcK5HSIIDCfk4oKNtN8T2TBqUTZyICLxdL0ZOQaH0L9J
	 VXTc9V90G9aO23Jj9+1oir+c41VgkyR4niw1xylll93LlT7mQ0kn40z1+jQofuaOXIgSo
	 PE4sKwonPTVhGrjLO1qmBylT31jDh0JlVXLnnqQqtgbMvWMUEio6h2VUNCW1hwhzaCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P3+1CAgn;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 633A7606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:25:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 633A7606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P3+1CAgn
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38abd922fc3so11019298eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 01:25:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798622753; x=1799227553; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lVy7Fq4RuUBfEPNlpniQYlMZXM9V8f9/6JPWX9kWHO4=;
        b=P3+1CAgn+AlOqf333CQKM2sXbR34KTLYeN8oEQxIHii0aR5HfRa261+v2MXDWVAR9D
         yghgKpfUcmO43mArRZGO/13Jsa2Jw8+V/t+2onb7TXTNDINHJuPGxbDt5Pj8n0JVDV3q
         E+zCPLamzuLdMXVRycpQbDwNTxuXB9qw4cXMKV+pOFWr3OR5juXQsUuMbn4ghJSJnsW0
         EkFhCvtl5ou9clBj1lSPIs5TjUlDUGWaqFHMSebpdEEOMPOCgJdrK55dL5YbbRtRDQ67
         Hzzwb30kkWVDiLdv+ilyPQ9kb2j6IVH4/oOnXRiYvjnRYh3UHfCJRqEfovkSzHv4GFvG
         A1kA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622753; x=1799227553;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lVy7Fq4RuUBfEPNlpniQYlMZXM9V8f9/6JPWX9kWHO4=;
        b=HmTINPY4ouwnoJRqMZH2kqKKPUCxWzkkWSpl01F+yL/uaRYx3fL0TM4VcnH1QYFhHI
         XrZKNTWbME0B8R3MYLVo3JNulTRsZ7zObsWPqqO514IPlknChJCT9j/PyExnDWJ92TdI
         jLcAhoMb5BkE7xCqUXK9ByE+tMg6ehOEb8r2J7IbK3tYO9hS3exv+FxwEoJSAumjytV1
         Kaquevn8DkKzylpfHCu8A5X8wRE6Ga2XgHPtuF8eZQploDAkgklAaucDEgSlsigVFru0
         hdQE7Ri2nOJk7rnJM3ZCPCCDO22A5XIRaiy3wIdg8nn3j1AR2MDZhFAMSBLrn7KOiJ4B
         j0Vw==
X-Forwarded-Encrypted: i=1; AL+hErFupr/rrd64exYPwBJ2ogh2QpAa3Uhll+Vc5oHMjUSaPArqBwSPDNLHNafpx0k3L4G819weO/34H0PdkEE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGf4xCFhm8///5xInLS3SYGvNjU3UCKHeOcfdyegIZ3OAtm+zm5
	pFqikiz7/61WmDSJ/JIBVEvX+LL81sHXqbFna8b4XsoorPJzukkfVn8y
X-Gm-Gg: AZFdTZe3vy3ApK5WTIF693JS0SD9N3k6/ycB0Na2ZpGgLYJEzpVE3fze3icoEeVWNuF
	1C5emHU6TydCMfKMNWnM1CCZRmWGmhU+2UMDG0o9SQKmDlrqf5HHyXJyGpdmP24/Ey3jygbXQKF
	NoqnuBmQDAkE9zEqRODbqU0dPE1wXfAxgjHersHioJirY+cy8lZNoHYp0HZLN8AXeWKVssOXhgd
	CCe1kFmNhzaDZcswAnNEBqpOdcH0HF3lie4SfodaBajXfnYb0jf3rdCbxStlUhp9HMKmgYoCRdx
	yDUr1ezJaZQ7BbwRxM6W4FET7qgA4LsxfJlqt4Q4oyy/VJ3oLECb8UqpMdmvhBcCTz/4iDBCWE+
	yRNZxK7/9iAcOHZVbXlVj7V3VcuiGxW/OdWl/q832oTlh+G3N2Vo7Lb+uVkRQxjCM4Zot5d1YyK
	zbi5XchJs0M2TLx/eNCi0NydlRmu4QTyxmLcatdWjaZf74iBUdMBhJnviVyD8UV2kxIfJcSKJks
	hMCTTTgKVgCe3iK7oYZ82loBvfALcRk5okshm8cOMb5gAsr7y0UYShq+TsJ+1NklmpUeMmpDdUg
	tKjPQNOe4CMQ21f/BHIFmKGwcho3FisXgnoMSRQUBcU3rTWy0Vi9820kiYE5H5q470a9Wkl8+nz
	wHgIxNz5Fo1MQKwOm9+C3s0L4BDZXO5b/VWd5RK5CpIaJfBme4LnSDILC5AO9yFD7FG2g8VlWB9
	eSuN2/aMAUkXxGSnr4eCU=
X-Received: by 2002:a05:7300:6c20:b0:38d:19f9:e12b with SMTP id 5a478bee46e88-38d19f9e2bbmr29059775eec.21.1798622753309;
        Wed, 30 Dec 2026 01:25:53 -0800 (PST)
Received: from mini.taild15e12.ts.net ([2804:14c:55:497e:a5e1:a65:ffbb:b3fa])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24c0asm43234505eec.18.2026.12.30.01.25.48
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 01:25:52 -0800 (PST)
From: Gabriel Rondon <grondon@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Maxwell Doose <m32285159@gmail.com>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Stepan Ionichev <sozdayvek@gmail.com>,
	Yash Suthar <yashsuthar983@gmail.com>
Subject: [PATCH v5 0/3] iio: accel: bmc150: fix event-enable race, then use guard(mutex)
Date: Wed, 30 Dec 2026 06:20:45 -0300
Message-ID: <20261230092048.59286-1-grondon@gmail.com>
X-Mailer: git-send-email 2.56.1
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

v4 was based on Yash's DMA-safety series [1], so it could not go in before
it. Nothing here actually needs that series, so v5 is based on the current
tree and no longer touches bmc150_accel_trigger_handler(), whose locking
that series changes.

Patch 1 sorts the header inclusions. Patch 2 fixes the race in
write_event_config(), where ev_enable_state is checked outside the lock.
Patch 3 is the guard(mutex) conversion.

Compile-tested only, I do not have the hardware.

[1] https://lore.kernel.org/linux-iio/20260825085156.212042-1-yashsuthar983@gmail.com/

Changes in v5:
- Rebased on the current tree, dropping the dependency on [1]
- Patch 2: corrected the description of the race (it takes two writes of
  the same value, not an enable and a disable) and the Fixes: tag, as the
  user count came in with 3e825ec98d36
- Patch 3: left bmc150_accel_trigger_handler() alone, dropping the
  scoped_guard() use
- Patch 1: picked up Andy's Reviewed-by
Link to v4: https://lore.kernel.org/linux-iio/20260816234231.14168-1-grondon@gmail.com/

Gabriel Rondon (3):
  iio: accel: bmc150: sort header inclusions alphabetically
  iio: accel: bmc150: take the lock before checking ev_enable_state
  iio: accel: bmc150: use guard(mutex) for mutex handling

 drivers/iio/accel/bmc150-accel-core.c | 85 ++++++++++-----------------
 1 file changed, 30 insertions(+), 55 deletions(-)

-- 
2.56.1

