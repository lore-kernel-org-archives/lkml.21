Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798669859;
	b=z+WE7ldDAXtT16LXJg/ACM5hDHxGJB3XpE7A6BrZMCQKirfuHGdrJvAnPDCSYagm99DW
	 yKq8BxNr5pSw8RDJWH3nds8cA2qXiXWqu8B7O+FJSU3qFb7YwAn+FEm3yXh7NWB5Uiqza
	 cAV7bIAh6H7SHk4GDojHi4ewMB+MHILCotoxM+7tQmudR/7LWnYegc/rZxsv1eAbpK2FO
	 +NsRY//NpXWcEj7c9c+WRU1/yKokBIYPpTU28ZuKv5zlM16s11ojTD983H4fBu8mSD08/
	 vuvoHyksVWROIDFgMETTUgD2E93F+LSBmR8E84CWQyVzhjvNB5AE0OzPtfrLHCozcyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798669859;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=UeCq96FkxmDGBzjB48C/hHmWaXCMYPw8LAaZF51ethw=;
	b=FNhWEQ//9tBT1f/3i/s5zF96U5x/JwyekQaHPZQxqdMO9MeCi1knrJgLvqtdV8vsQuSr
	 rAKC3Tq5jnQPQHX7noIa302BafKrxT0ITp9sFa/OTd9GvB4sxEf7O3sQ1QEQU/F49zEuV
	 8HC+du+y9SC4legh2hFSa4ZKjZ1Id+AiNh0P0mIS7mf3ht2hR9Y/7cfDj0vcRGEMUN0Qa
	 QYGYgEQmEP/JGppfHqynLyYgn046MoIVdoqzPRCQmcsKLXj1epm7nrV3Hrf/7N53JL74n
	 EGfMLwJ27WadXz5kEWcej7v6tSoRDivHVLLMTfgENfuyCBLr4vHTXM5FA2PphLLxX/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=FJCjaLio;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2353606A6A4
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 22:30:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2353606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=FJCjaLio
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4efce145bdbso4486222f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 14:30:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798669857; x=1799274657; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UeCq96FkxmDGBzjB48C/hHmWaXCMYPw8LAaZF51ethw=;
        b=FJCjaLio0wEKFEcr3EV2rPvpSYzC9I/q0vo5Z6Y2jH+IHSLScSWoppAbAANDRA8wpo
         barrVOKyilw5rlT/7PM6gVcrjrsfkXdg9VSLIb5hqll9VxTgKU6D6OjaSO/FOZMNcEZZ
         PuC3lBYvb/MZKtXENRfTustECyDzsCTFo80LFzuxr0KeRmlwfSgIZ9i56PGe56A/mLUv
         lHrP3l85yctVy7jZJ6wEEFR+wIInFdCl69Bt3ZqkmSbogXBIh6fFkeUqNe9r1oiUVKq3
         g101r7NaztSjNQzz0X9XJNxwX/gfhwkfoptahB5yj/rDFCv0jnNvljtwiEfi2/keBJv9
         fyrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798669857; x=1799274657;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UeCq96FkxmDGBzjB48C/hHmWaXCMYPw8LAaZF51ethw=;
        b=ra9RZgU1slPknLNz8XrOiESqg3xQjC6zeM3tfrA8gDDq62AKoflcjCzal0D0vRSReO
         3pRUYMrHzkD2yM3C+zV9SnWn/LGFd34jsyUgNk3alg00NwkPnfjgjrYIqi5uIwAJgCKp
         B+hGr8jYUygoczBAghrpq4PzqUbdnoh+rbQZZQkBxIOsN/BKsImlI3OUWcZruUZ2Y9ic
         rdfvdSP19fj9A5Gh9+aSvQun5tWYH3ZfwDusNYYQhco43Kk2GOjIjlvRIQC/faduAPDU
         3yJOYMHPnWJtFvrTrUFKER5Pi2b84gMuvCJuBev8qIR8BF7o3N263LQiyprH8u6Z/R2N
         j1eg==
X-Forwarded-Encrypted: i=1; AL+hErEeMjbKyw3idb0PVQVK2PBFos40IChsMQ7EvGs1gNCdcLMscTyj6dT8ezx//07ctMEvT3dWtoW6Z5gie8c=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqXMil+KIrLY7nvuVheV3yHNAsnuGOpZs2CBD7ncfIVZXEtg5q
	vBs470i+9C76g45+nmhRkcownSYSyiZ2KtQssRCvipj+UmtzAISm7F/dBme/VF7XSxg=
X-Gm-Gg: AZFdTZesxepihUMBVCpXOhLx5QXZzhXeL1vIkzcSM8bCJRi2d0bfz/wR/WKL9Ioq7nZ
	sBofcFuthiD/TXV//CEzVkQcAaUiTs1hIdqT6wskl+Vl+o1CAHqaRHkoceKoh2HI7JiFEtwmPyd
	jQMDEqGOxB/u0FTqGO5+YgJIrkU4060m0ZE3VIKmWIKmsUvM1x/cZrIkTP2zB+ai0DNLjgz74np
	8VRJNZglkbBngvq8tnosYN61qN6jW6ha61RiH9ado1ZsCLLwLlgfADsDKkMajsd2/wH5GGs8A0V
	Bp7oRkCGMQ9HT83nnVojHd3QNo3amKFve1Zae8FbfFLAZNEhBvXjscc79rlIbXOAuz5MVC4cqSn
	mZArtSS5XKV/19WP2v6Kw77q16LnMRX9I13zesAUviIhDXfo0hPU86v2Z25gbuIPZDS7GNg/JUJ
	DPDR3Pcm42XP+sU4WFnXIkfGWlYOgJFUdGEyJq5D97WDphwOTOcqhz7mtDB/Y5872FMv0Ssg6TL
	FtHx702A5nxt/S6PTQl+hzDx7dqUj7SuBQSPjPXi8GEZ1InQ/4vX4IQk74HAPc9QiIwWO5zlXVV
	kD5+qY/0JgGrxSK5bdiERe4eHRk9uIHFuBC5nQcG9/2NIWGPk4sZiYBZDCkDNsQjfzKneg==
X-Received: by 2002:a05:6000:240f:b0:4f1:5c53:aceb with SMTP id ffacd0b85a97d-4f15c53af0cmr26845237f8f.44.1798669857521;
        Wed, 30 Dec 2026 14:30:57 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a620sm44643140f8f.2.2026.12.30.14.30.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:30:57 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Wed, 30 Dec 2026 23:30:38 +0100
Subject: [PATCH v2 03/15] clk: return the rounding error from
 clk_set_rate()
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-clk-ccf-range-fixups-v2-3-bfa55375deb0@baylibre.com>
References: <20261230-clk-ccf-range-fixups-v2-0-bfa55375deb0@baylibre.com>
In-Reply-To: <20261230-clk-ccf-range-fixups-v2-0-bfa55375deb0@baylibre.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 James Hogan <jhogan@kernel.org>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, Ulf Hansson <ulfh@kernel.org>, 
 Sergio Paracuellos <sergio.paracuellos@gmail.com>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Kishon Vijay Abraham I <kishon@kernel.org>, 
 Linus Walleij <linusw@kernel.org>, Tomeu Vizoso <tomeu@tomeuvizoso.net>, 
 Tero Kristo <t-kristo@ti.com>, Russell King <linux@armlinux.org.uk>, 
 Chanwoo Choi <cw00.choi@samsung.com>, Jian Hu <jian.hu@amlogic.com>, 
 Yu Tu <yu.tu@amlogic.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-doc@vger.kernel.org, Jerome Brunet <jbrunet@baylibre.com>, 
 stable+noautosel@kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2151; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=aDxduL0HEUndMr1bfwQKlLHjWg6R3uNe/j5nyfaIDmc=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmmbZKrYp2lFS8wPOkTNJ5Sqj75wbXV/twnn6gW9ppNe
 zzFrFm3o5SFQYyLQVZMkaWGu1r8naTWl1nTdW7DzGFlAhnCwMUpABOZup3hf8Wn+XY7Vkbaf8j4
 q6VUlfnvVt8ST4k5cwtaNZKyuKSlGBkZ7mSVOk/U3MxW+yxIumDpFVHh+q0GMayMX2JXFko7X17
 DBwA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

clk_set_rate() first rounds the requested rate, and has nothing to do if
the clock already runs at the rounded rate. If the rounding fails, the
error is replaced by a rate of 0. For a clock at 0 Hz, this looks like the
current rate: clk_set_rate() returns 0 and does nothing.

Return the error. clk_set_rate_range() now also fails for such a clock, and
does not keep the range.

Fixes: ca5e089a32c5 ("clk: use round rate to bail out early in set_rate")
Cc: <stable+noautosel@kernel.org> # clk_set_rate() behaviour change
Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 drivers/clk/clk.c | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 6f6ef93a6339..bb6b3aa6807b 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -2548,17 +2548,15 @@ static void clk_change_rate(struct clk_core *core)
 	clk_pm_runtime_put(core);
 }
 
-static unsigned long clk_core_req_round_rate_nolock(struct clk_core *core,
-						     unsigned long req_rate)
+static int clk_core_req_round_rate_nolock(struct clk_core *core,
+					  unsigned long req_rate,
+					  unsigned long *rate)
 {
 	int ret, cnt;
 	struct clk_rate_request req;
 
 	lockdep_assert_held(&prepare_lock);
 
-	if (!core)
-		return 0;
-
 	/* simulate what the rate would be if it could be freely set */
 	cnt = clk_core_rate_nuke_protect(core);
 	if (cnt < 0)
@@ -2575,7 +2573,12 @@ static unsigned long clk_core_req_round_rate_nolock(struct clk_core *core,
 	/* restore the protection */
 	clk_core_rate_restore_protect(core, cnt);
 
-	return ret ? 0 : req.rate;
+	if (ret)
+		return ret;
+
+	*rate = req.rate;
+
+	return 0;
 }
 
 static int clk_core_set_rate_nolock(struct clk_core *core,
@@ -2588,7 +2591,9 @@ static int clk_core_set_rate_nolock(struct clk_core *core,
 	if (!core)
 		return 0;
 
-	rate = clk_core_req_round_rate_nolock(core, req_rate);
+	ret = clk_core_req_round_rate_nolock(core, req_rate, &rate);
+	if (ret)
+		return ret;
 
 	/* bail early if nothing to do */
 	if (rate == clk_core_get_rate_nolock(core))

-- 
2.53.0

