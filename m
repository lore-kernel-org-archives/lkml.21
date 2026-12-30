Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798669879;
	b=DyGDUj650Uw5rizv9SuKtvMzQgTXL3TUPRHCQt2zf8x8ONOJAIcKUsO9NINp9/aYCRHM
	 IAOliLAuTD3oZ1sFrf4NVekEr9CcgKwkf1eIiG/v9dyreqZc8EuFp9NAg0RFQKUaJ6x39
	 hHdMZnn+VN6mUYqCReLxH0F5CZGeN1z5BOG5EdGVhb00fnSOim3OMidlxQOYDnYc0WVtq
	 MwkKT9+M1tzk4e8l5Pmk68cjvCZ73HUHocKE24n27PH2aBuWZS9L8w7EMxoB8zTGgQsJM
	 OO3VWpGEMz+rbjQILxGQr0FF3RrjTHwH0jeCbL+SJJLn0K6x7g1VlZsgKU9mkAKLjXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798669879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=7ZPuScy4nfZJ1R/r/S7wBXceBgQIUvKBXMTM2hRmJUg=;
	b=x+d/OBduSuPr+rZ0WtbZb0rHZR+G4AMXB4OLz/aIgslPUtNkdd1c97vVjy21mYXg1xlD
	 DOZ/qrsb5qsxFh0CeRI7P3E0ZZgCAVhNHLmzuSK1ozjRavFHSgd7HvSPPgd3pww1UuORX
	 kiqon6BbBGEmnq2tj8S43dKVSZCYXmdeN0Z/Pujg+vGgvqGrdbIfAC6G8ILnyQmHw7TG3
	 DdHzhkvAocpb7adKqEMEwyuJ+vFAFXbmeziVYcg8Hmt0zIJKcSwrNYs64LGdB1zSyjm51
	 9fxKHXlI03ghhQ2AtZaaiEAzwvmzZG766bfd5/2F7Br+k7xmGOJuc9bt1VITJXMT1ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=SYTcH2Jt;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47F2C60A383A
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 22:31:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47F2C60A383A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=SYTcH2Jt
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4f157907a7dso2767590f8f.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 14:31:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798669878; x=1799274678; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7ZPuScy4nfZJ1R/r/S7wBXceBgQIUvKBXMTM2hRmJUg=;
        b=SYTcH2Jtcc/2FwmruNYdlcUSSQZYMB2ux5fuUPdw0iMKUcLUTqX20T4ChP7K7nfTkN
         yNnw16piCCS864HHkgDVP/eQoBvBQRPMwYYNNmqq22wdxIdOZ/KhPQAPIkxLY6ge/pbp
         fDCm4xjQ0MY5IA7Q3QYrpLdRLY9NGWp/wAMqaGcunm6BwWeNcSSDnhR5Wjv4nUXjoY+C
         +49XQYGLw+sPJQx+Wj8CEsp/PCwPWR6upIWKl3Rv27n4kl3gAhgdhrMnWKoE/46UI1Xr
         tr50UrrzDe1ZQN6/ldHK9WgEkVct0uN9E+cUechN7EfZML9I//tusEcFSbEn9AmF+1+g
         yj8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798669878; x=1799274678;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7ZPuScy4nfZJ1R/r/S7wBXceBgQIUvKBXMTM2hRmJUg=;
        b=yc9iqe/+HO9R8JPd2eLB8WnDTXDUeaSCMMatTRZpEA6nYDwYQbE5gEG8RNBUtGhluT
         JqN27JrradyMxleK70AF0PDW6viLiLxm5Kfefvpzzin92zd2QFbM3szJGRSMOn32W3IP
         80nqP0SI3IwxeSze9yGnJ2er6A4Q0u9ZR6MdOoZOcOC7mzpFnEqWBdvnJOc64LqFQATC
         uTpJWTOZ5EXeinN4nnz0XYlWJQIPvfDz4AxLAoX+VCaYPimlx6vg/ftHsj3u34+fSJ9d
         DfmNRaPxYNxSuvd2SbBj7M591jezgYlDsIgY6OMb0X0IZNQBrGlvuy19KVkVW9n/D0C3
         KeyA==
X-Forwarded-Encrypted: i=1; AL+hErHrapHrIwz4F3JYZ69wYulDn/A3aGZmJWsEJkTa1ujUvSPdeTyhCMex6/vj9s9Bb2nX72jS2/Z4NMetXTA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfQcSWlal3zDNIt/kY1PRWIAc5jkDHiebLjqFpXKYKMpJIw5Xp
	rIgTQuJNy51A/gfRPG6Kw3Ov91swvoNv+95aHLfZGyae3nKJlFeggpsdCztUG3AgbV4=
X-Gm-Gg: AZFdTZfnDZBmObUAOVnrT43NOg/X7Y60lpa/V8WcrUTNm3i30x7JQaF/GAoZ3aGX8u1
	8fnHA8JV31zAyesBWWHHBE3n/hMuE6qa8PpZh14LDm2dXeL+x+0zSTHiBRKQK6ExKK7Y20WQpJM
	HMnYFlNaVIh94qUrt/8nmE8xvmJp5SsWPxXBwRsOYC9DGO4OmkWeiTZWCNS17TL1CCKTr1EjGMj
	Hf/DTIucw9N8qrjZUQrcp6tod6+Z/vxqqJ4d7/6ZYQpy/5WucgFB5BKOFQLUzau78f7NKjLUAWe
	aJ/ZMuEs/XTtE0JKoTfXkNZVTTicRPcHXIOXZfIq5pgoEsa9Q784ajrrSSTebXPjalyo1W47zwr
	McV/bf06Jf6D96UOvXPZ2KdCdxbUIC5FMZ8Sc3edPRNO71J+2TEpkIzu4O/5vXBdWYB2r8Y3Gj+
	ln1QuwJYfWe45W7cUPBZSzzhhem+h4p0iNyt2jwC8zKKS9XnFbSc4SpK8TuWcJB0M2yPDFlH+KH
	/phTMglCNmQrdfR1mAPjnpfIqxl24AZmDSxdQdWWE/TxVY7nrq/b8YubBvH2DQgAoU60VCj/Nnp
	jwog5/M3fOIOG95UyqlHyZgVgx/Rz+f3IIdEpVC5+w0wODrKEA3Elc2QnQ+FmRqDup3OCw==
X-Received: by 2002:a05:600c:3e19:b0:4bd:b783:56d8 with SMTP id 5b1f17b1804b1-4bdcf8b913bmr427026955e9.26.1798669877807;
        Wed, 30 Dec 2026 14:31:17 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a20esm765523565e9.11.2026.12.30.14.31.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:31:16 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Wed, 30 Dec 2026 23:30:49 +0100
Subject: [PATCH v2 14/15] clk: warn about pass-through clocks with
 recalc_rate()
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
Message-Id: <20261230-clk-ccf-range-fixups-v2-14-bfa55375deb0@baylibre.com>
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
 linux-doc@vger.kernel.org, Jerome Brunet <jbrunet@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3417; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=rIsx5QHF2JcJje60utge/g2fcBogSUfuUhoIyLBiHhE=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmmbVJeNX+LD0a9DL2WvvJY0BXRJ+3pDAdWsXTvT2A5s
 jCvtWhZRykLgxgXg6yYIksNd7X4O0mtL7Om69yGmcPKBDKEgYtTACZytp2R4XavyEV+Xcu/DE3X
 z5+ZtduxXskgy+vXu4ntG6tip9xR/sjIsO9KrUh1kZroB/3Iw59yuBfK734Tef9iIxubQAxbYkQ
 2GwA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

The framework handles a clock that has CLK_SET_RATE_PARENT and no
determine_rate() as a pass-through clock: it sends rate requests to the
parent without change. This is correct only if the clock runs at the
rate of its parent. A clock with recalc_rate() does not guarantee this.

Give a warning when such a clock is registered, and add the rule to the
documentation. The framework still registers the clock for now.

The description of recalc_rate() says that a clock without it is
initialized to 0. This is only true for a clock without a parent. Correct
it.

Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 Documentation/driver-api/clk.rst | 7 +++++++
 drivers/clk/clk.c                | 5 +++++
 include/linux/clk-provider.h     | 5 +++--
 3 files changed, 15 insertions(+), 2 deletions(-)

diff --git a/Documentation/driver-api/clk.rst b/Documentation/driver-api/clk.rst
index 294ead519bbf..f7d21b1296da 100644
--- a/Documentation/driver-api/clk.rst
+++ b/Documentation/driver-api/clk.rst
@@ -199,6 +199,13 @@ optional or must be evaluated on a case-by-case basis.
    |.init           |      |             |               |             |      |
    +----------------+------+-------------+---------------+-------------+------+
 
+A clock without ``.recalc_rate`` runs at the rate of its parent, and a
+rate request made to it is passed unchanged to the parent if the clock
+has ``CLK_SET_RATE_PARENT``.  A clock that implements ``.recalc_rate``
+may run at another rate, so it must also implement ``.determine_rate``
+to use ``CLK_SET_RATE_PARENT``: only that callback can tell which parent
+rate gives the rate asked for.
+
 Finally, register your clock at run-time with a hardware-specific
 registration function.  This function simply populates struct clk_foo's
 data and then passes the common struct clk parameters to the framework
diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 5751e9b6d1d2..032de2731408 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -4115,6 +4115,11 @@ static int __clk_core_init(struct clk_core *core)
 		goto out;
 	}
 
+	if (core->ops->recalc_rate && !core->ops->determine_rate &&
+	    (core->flags & CLK_SET_RATE_PARENT))
+		pr_warn("%s: %s must implement .determine_rate to use CLK_SET_RATE_PARENT with .recalc_rate\n",
+			__func__, core->name);
+
 	if (core->ops->set_parent && !core->ops->get_parent) {
 		pr_err("%s: %s must implement .get_parent & .set_parent\n",
 		       __func__, core->name);
diff --git a/include/linux/clk-provider.h b/include/linux/clk-provider.h
index f2c1456419b9..c2e77d04e72b 100644
--- a/include/linux/clk-provider.h
+++ b/include/linux/clk-provider.h
@@ -168,8 +168,9 @@ struct clk_spread_spectrum {
  *		parent rate is an input parameter.  It is up to the caller to
  *		ensure that the prepare_mutex is held across this call. If the
  *		driver cannot figure out a rate for this clock, it must return
- *		0. Returns the calculated rate. Optional, but recommended - if
- *		this op is not set then clock rate will be initialized to 0.
+ *		0. Returns the calculated rate. Optional - if this op is not
+ *		set, the clock runs at the rate of its parent, or at 0 if it
+ *		has none.
  *
  * @determine_rate: Given a target rate as input, returns the closest rate
  *		actually supported by the clock, and optionally the parent clock

-- 
2.53.0

