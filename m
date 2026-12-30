Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622766;
	b=3EhJ9vSoA30lbuaJfV+9NnvS44U5n0c9VFBtHj3mRdzDKCKG32SGGwQLjgGNM34HEAcR
	 fZYrGZOki7ctr+vKPPVk6Jdgu9Vj0+bvKKuylLnZv6UeFIxfiDtPISNN6h9GvLYCSe4w9
	 H8cNyNFmqMi3QuVh6YeL84S0gLOMr0CIm1bh/vPcyBQVD+CtoDqJtPcnML0xm8S+Cx4bE
	 eMH0zsyx+HRuhdeh4T39nb4PMf0oncbe7gNLTpfvpzyryL9II9VhgLY9PQ2q8igx6NVQl
	 IP4/YUUHTTdkaVpCVFEZD789tP3A6YFQ5N18YdJ2LGN+d0gqGCj151tZS0HT9GoO0iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=D1/DJbQi2XlrAFehR1q0GHK2XVmKDWZQMOPy4dNZcZY=;
	b=SOIKjfH6ildzV4eOS7s6UJ7pNEh+VCNvWtROyVlL/iCtHpk0vm0Je3bOCM0B2eMsOtUw
	 rnleMWwsOcRHFRYOl09LzEuuQxArAQMbIFjK+VgVsWMDv2U5uNVr2xqFZEY651cUYN7kw
	 IRzCsygJvfd/TVSudhQAyiJjhMRU47VFAirFO862ZvTpM44/6w1kfgiL2LNDTNfqUqks4
	 452qJnbb0waXbWFadHxJUg1029wg1kXjNSEe+V0xPVI6YzwbZ2QQ9rtgY9QXiq41uHQ2t
	 sAvxhBzgdKuOq8aj+3DVg2uEWIG+vBaHF5vkswABCdPmO/vwwoTeEP2Hm3xwIgQmoUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qRotAvUQ;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0F69606A688
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:26:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0F69606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qRotAvUQ
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38a456f1491so2402998eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 01:26:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798622765; x=1799227565; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D1/DJbQi2XlrAFehR1q0GHK2XVmKDWZQMOPy4dNZcZY=;
        b=qRotAvUQYFDpHRGWkYdsko48pRocdBq9jHILe6i+n7MTHYvBqLGuOeIaLjJshtbz1/
         g47KdjH2SYhpfp6Vrnj8ZaZ4QkGeLC7VN0XUL9UvwM30h5eiVtP7xjLNnWWGwO/GvVjA
         6rsiuP7bVhC0jhSRdJ0jKZQC594tHPTZYR3vDTn+9YCW7NUO1l1tXXs1fgQk7t9q76MY
         Yjbhj8I0wxsePqntHwI2jTwKNNh6ErgjWMUuJROlR9pf8LDGjc/fm/dkNmQLRM+gO9cD
         a2pnkcJl2RPSp3ePtPF7U1Eyv/X7KC8P1hl4t0/OJxxt2J7vR76lm3+xUFN9y1nQZNH2
         sASw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622765; x=1799227565;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D1/DJbQi2XlrAFehR1q0GHK2XVmKDWZQMOPy4dNZcZY=;
        b=wFQuRHWIzN0gKC69NOPmxTlLbMnN06WaCWMHNF2o0d0JOzHyrotamcRcQ7dHSqsLV0
         FI19M3SSnn51iNXLd8DTsr+3wHZ2YcF3zuu6ikuZ0GaS8qkdry2fUttm1nNLF5BktQoi
         zw/Is4BjNIFoUsxqHDIZsJ2Y+pLvCHvEy2LDduWl0puImgSBUpoV5sAj/vLejeBUHyi/
         vHM+OBl5kEOladqojmm6TOgpzyHVyF+4ZN2m8SM8bhXymjFdVj/vT4YQKlZata2oSlFs
         UJOiy/viK0bRy11y43hOeHcfeIZEJHavxrIdXup63w5gX/UXp0KjTuefSAwB17AWG8Zf
         AYbQ==
X-Forwarded-Encrypted: i=1; AL+hErECPYMAyX0fGFZt5/u1f+2E8o3pOuFWZx9vDkb+BkmnE7F6pIdnBjwaokzwqhRiXZzEFWnB8BdCqoE7S4o=@vger.kernel.org
X-Gm-Message-State: AB4q+uHeU5OPctrTN/YqpNpaLLofPgbn6Ib57n8rc4bfJzdKkcEP4al4
	CTzy8WOICsBPGgD1oqxnW7f//z0uzp1rZR2m1pj9GKvlcVxT92GqD09H
X-Gm-Gg: AZFdTZe83WC8saT60lXI0Z/eCu4dzOJEhVQHyibhYUXQNxxphhsnMVgpdZrCKacHjAI
	nzipwiOFy+64jdtd4XMyw8vGjQFugn8ZhaCrgZ1dOEf2aSlJtBfV3sznJo42hq8iXMwrRG8UOIS
	Pt59EA9pe0wc6K/QPqnI5u9i23sg4c0T5qRB7fVSjWWhJblJ+xHDWprmlPYjuJQYjwBtAS8Zulb
	EbMDy3iVw3H2zI75tI/MHdvxcjheflIitodjH+pLmCC8kh29QI+S7yZJ818JxD1MvUj71d/oRvq
	sNmD4eUvSRw9xMMYJYg972OhneFJiljKB7S6dZcWoF0BfENIJpgPbUgQhaizDkBzIVNX0QnjDiL
	jTWjc+FlSZp56al7FX+aT5X9tlwm7VX0Aj7wmIZrjFgaavufQQGAIa8mCdLb2AtXuBKbtgSqAQf
	BujpvFIirUVhTR8VC5a8vgC4V4x1c+MyJ/wId1NAWDGq9vWlgKSHwAGl70CQGwRemhRmN7d3IOa
	3wl84ipE0sZ4CXERzIXjUraKUqjk94CDMZSCu7mdngCaAGUXvsQ1SKWjZS693JLdzFi9cu1u4x/
	rKw3AJ1LDwTimTsuD7whypAHSmv83Tcr3i0FJMbgZC/M9W5pOAmbqs8hPpAn3cO9oc3NgFO3RBd
	qPHH4HmY2MaAgLXmmFZ9RSjrqVJ3wF6G3btULJ6Bk+BjKcgiTq5yeNiaifT5UPgArWk6B3Se10V
	zIceemOpJaaIqAnHWoZ/acxGSJMCI28YjAn+ZUDUgvgQ==
X-Received: by 2002:a05:7301:9f04:b0:386:9f4c:e07f with SMTP id 5a478bee46e88-38b1829e054mr37093072eec.14.1798622764849;
        Wed, 30 Dec 2026 01:26:04 -0800 (PST)
Received: from mini.taild15e12.ts.net ([2804:14c:55:497e:a5e1:a65:ffbb:b3fa])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24c0asm43234505eec.18.2026.12.30.01.25.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 01:26:04 -0800 (PST)
From: Gabriel Rondon <grondon@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Maxwell Doose <m32285159@gmail.com>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Stepan Ionichev <sozdayvek@gmail.com>,
	Yash Suthar <yashsuthar983@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 2/3] iio: accel: bmc150: take the lock before checking ev_enable_state
Date: Wed, 30 Dec 2026 06:20:47 -0300
Message-ID: <20261230092048.59286-3-grondon@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230092048.59286-1-grondon@gmail.com>
References: <20261230092048.59286-1-grondon@gmail.com>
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

bmc150_accel_write_event_config() compares the requested state against
data->ev_enable_state before acquiring data->mutex. Each axis has its own
event enable attribute, but all of them share ev_enable_state, so two
concurrent writes of the same value can both pass the check and then both
call bmc150_accel_set_interrupt(), which counts users.

After two such enables the count is 2 while ev_enable_state is 1. The next
disable only drops the count to 1 and clears ev_enable_state, further
disables return early, and the interrupt is left enabled.

Do the check with the lock held.

Fixes: 3e825ec98d36 ("iio: bmc150: introduce bmc150_accel_interrupt")
Cc: stable@vger.kernel.org
Signed-off-by: Gabriel Rondon <grondon@gmail.com>
---
 drivers/iio/accel/bmc150-accel-core.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/iio/accel/bmc150-accel-core.c b/drivers/iio/accel/bmc150-accel-core.c
index bd8fe1f..91642c4 100644
--- a/drivers/iio/accel/bmc150-accel-core.c
+++ b/drivers/iio/accel/bmc150-accel-core.c
@@ -807,11 +807,13 @@ static int bmc150_accel_write_event_config(struct iio_dev *indio_dev,
 	struct bmc150_accel_data *data = iio_priv(indio_dev);
 	int ret;
 
-	if (state == data->ev_enable_state)
-		return 0;
-
 	mutex_lock(&data->mutex);
 
+	if (state == data->ev_enable_state) {
+		mutex_unlock(&data->mutex);
+		return 0;
+	}
+
 	ret = bmc150_accel_set_interrupt(data, BMC150_ACCEL_INT_ANY_MOTION,
 					 state);
 	if (ret < 0) {
-- 
2.56.1

