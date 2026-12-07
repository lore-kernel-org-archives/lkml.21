Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676147;
	b=a42kv0ishDlm6VdlfnmZbvWsvK2mr6Y74IAjGq9WfWIvAsRZexb/xh0dmc9rih8WNgix
	 J6h9h504yCMGItuZ0g0RUkrQPM9HpMgsXODZ0Vctbgydo4aPjtJQtZ9vvpPGoMFK8zOmw
	 ixKjnXWSk8rd3Uvprtbx/NHOU1PnPODgz5ciWzPTqxj8cUZ8pM8jCBT2dPfnsKlRs9T7Q
	 wPh8aHNRjD7EaKheUQBbc0REr1y1pXzVJIFnxMwX2yLulCaDob7Z32/pPymzSg0GBXztf
	 FVbYsYvIqjFk2WtKBqkrTzMNu6HzlZKkjrVfJGpBlFr9bildKG2kAlQltf2qVpuY/EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676147;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9FvLgNQ5kntNolwuBIXM0bMPG2EtTV2RsXcH7Yl0Nzo=;
	b=mi5LPc5y1l7MHxVscEZN9GTfJAF672KalPHIoJD23x79cHy1MmdcFN6BFQo4oLgoSxiS
	 UQDW0HBKXnldwyhIZgLNFzcN38wOpAyPFEohp4wCzq1SRx4mc2Wl3+b8hNtGdloPJ161b
	 oZKYb9ytJ7SpRkOaoSN67mqNU+RQVOTeolJnohyUByZu4GkxrJcTEhXw8TEoaL0nbUzK8
	 BGibkQHnP7SgaVDGxkExFMdZkmiO2+6+u5apeoQWB57AjW8hK9cy2eWapMN4fE/ZYxFhi
	 bgaKV76DNEeOf7taqi6XpkI1GOwaL1+nsMDH4EE4CFZ5pdTjr2CdF1VIJixSOSmzZfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="gDFm9WJ/";
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A722D60A2608
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 20:42:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A722D60A2608
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gDFm9WJ/
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f0458cc9easo38206085ad.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 12:42:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796676138; x=1797280938; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9FvLgNQ5kntNolwuBIXM0bMPG2EtTV2RsXcH7Yl0Nzo=;
        b=gDFm9WJ//4q82TXn0MWys5Wkdr9b2sa+uYdSlfCt70a0u4k/94AKnqKU97PCFRJeYg
         cwg2DzYzSsweUDDTnz2gjttoPJVCrkPfrjBaLG6F3bloG6rDrHXwHXUXTBP4gC6qARRp
         rqhI7qsv+pSX6tv8RqXFWe1h+gk55/uokcYOwfCcXjlgpFG3O2oRTpP4bqN9VP9us2bZ
         Dlt7+J24R6STWFuLSVkhs+N2QAMhtE65Cmg2LRw/FuOj9jtqNaVJzcjsKWbiTl2+4veC
         10Xu7mBqqKMhZ5ZNiTrqqCzpIPlGGC1tM0PcKnGIOGb4Zf6ElzjtwGOwSoBwa3MWZfpU
         0UEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796676138; x=1797280938;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9FvLgNQ5kntNolwuBIXM0bMPG2EtTV2RsXcH7Yl0Nzo=;
        b=Vjx2/j7rDuboRWdBYt9zOJXd6NUUPEF8BNTdYg7vngDVC/kaTmBdmuEioWOHaBvD1m
         T7SzR/JU/AZ02jp9O8+JzqmYWXTKCUyvo0hJxcYHuN17AvfNj24Ebcoj8wpOsyK1nLgY
         DNypQmGDn83JVTpvn1Umjo2SpjeIto0K3KHA5AWENgfMOWkhs2JjjVLnHdfrzokJqQ0t
         NjgOot7jU1d2J565+1Z4PsOkpJj+X/pTs87s71Kbk3JuS5IAn1bqVj/D8hn5xSW8gtsS
         egUXmZZPXjHoyY98+MLWMegrICf98wEkPQCH+O30okOj59VoEbg2n4B/tq/zJ1E/3JJz
         +cVg==
X-Gm-Message-State: AB4q+uEmDp4t82qpQRVG2PqejrJbZe1zB8jRQ+6XDe0PWrfju1d3eMrh
	Bf1MeDK2Uk5FdGTARKDx87PDIADHUoWNxUT+5IAKrs2loeU+z7qmHqQW
X-Gm-Gg: AZFdTZcD7UQ6QKwkMcUG5+OfylFceAzkabSh1CY1boBGDAXbT6ckf6VHFD2dUgkvwBg
	LL3V6gKJo5sjrVLILji7g1lPfz99s2Ni14cYEHeYu3X7eLivqOxwKhtJhdHuObCGu+h351jVfP1
	CTS+0ObpNC2AQMHqMSPrL/xRKonlX1e3ijIuxK6Pm1uAG31JJ80oaDdHAY/f+yF/rM7HlDv7zNT
	GTXUCg7s9aeipV79Ty7o+jLhWE/UUC0TDYHzs626iNrLtMWVbmP6U1yMZz6qNBL5amhvM7RIgHg
	oNlBtirnF+DBnAtum++seC8Z3n7M72M+QUD9Xe+x9k9cS3fJBVbmqPMbcFq+UzXnJF+Woe8pQG2
	RePNHlVwjqOIGMx1cP/t76I9sP38ZKHPOiQuCy0Q5AX5Q/8vkHXCYHD4+6XVXj5Nn7SFveMS5gM
	ogtkx4YCyOpiDM+sCIMIsYnCHay0uuU8OCh3xEXOBqgNIhQM89GSrlUvXMnlu6ECe8XZKn8mnk9
	FxwdQegjbyOWxgP2uaF6JvR+djKtSJpDyEc7+lpkgPVtpHEVHQCdhiqaJ66mKqSJkB+KkUBatrb
	oTc4BgTsD86cORLW+9ciPid1AU05ObZAldK47RmcIuHuAhv7X8UBjpWTNBtedM+hZLx5UJMU30w
	mxDfLzInNVDAErUiDLPPNXMfLaE8zj6ZNHb0L6SPJM3FXTti4z1tIogF98fIE1pFjNn/wB2uNVy
	qlmQ==
X-Received: by 2002:a17:902:c403:b0:2ef:f3ce:1e91 with SMTP id d9443c01a7336-2f1ba148da4mr111749065ad.9.1796676137928;
        Mon, 07 Dec 2026 12:42:17 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791b095sm56224865ad.29.2026.12.07.12.42.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:42:17 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Alban Bedel <albeu@free.fr>,
	Antony Pavlov <antonynpavlov@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-mips@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH v5 4/7] dt-bindings: clock: ath79: drop ATH79_CLK_END
Date: Mon,  7 Dec 2026 12:42:04 -0800
Message-ID: <20261207204207.55818-5-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207204207.55818-1-rosenp@gmail.com>
References: <20261207204207.55818-1-rosenp@gmail.com>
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

ATH79_CLK_END only counts the clocks for the driver. No device tree uses
it and it is not part of the ABI, and it would have to change whenever
a clock is added. Drop it.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 include/dt-bindings/clock/ath79-clk.h | 2 --
 1 file changed, 2 deletions(-)

diff --git a/include/dt-bindings/clock/ath79-clk.h b/include/dt-bindings/clock/ath79-clk.h
index eec8f399b9e6..27e31452544d 100644
--- a/include/dt-bindings/clock/ath79-clk.h
+++ b/include/dt-bindings/clock/ath79-clk.h
@@ -12,6 +12,4 @@
 #define ATH79_CLK_REF		3
 #define ATH79_CLK_MDIO		4
 
-#define ATH79_CLK_END		5
-
 #endif /* __DT_BINDINGS_ATH79_CLK_H */
-- 
2.56.1

