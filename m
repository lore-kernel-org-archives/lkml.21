Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796772200;
	b=pcFNu4sCG+Yjzac7b7Dhkt0Pt390f1CbepROXi/rVNZlYsl3fbea7T91WPi5DohJV6n9
	 HEtbYXpYHVK1g6QagU7OmU3o5eXsIwCBiIt7haXo8kkStUm5w+mWq9twAdKneLQ4NMwXc
	 IDv6gpkXNAXymSpRfdMtepVVmrRzHUHCp6LZjJRaJkjNsKlhqQ9qrIIVVrnC0mOQsFwlP
	 /xYPxKfvBCrGlJdSedKVxw3Xf8WmNuvcVJr8e1yj4SouTAzDP4iWvgYHnjc6w8nKW/tTo
	 zI+59d5fKU6roE1nCOloD8bjpeDBJARV5XTuQDXjD4jbJjFCKbem1xH/U+w1d80kKzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796772200;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9FvLgNQ5kntNolwuBIXM0bMPG2EtTV2RsXcH7Yl0Nzo=;
	b=K94PveTUC9uciuMMTmQptAseORbDrvlYu8JZTAJAylEN76G+M/2wc0Gmj6Y1wDLAANKc
	 7Lt9pog7mbAXn9TXb72UyJK3eytl5LxSzJH4FM5kK9JkbjkRvo1rXpV7ZlOpiLVjrFx0O
	 9rortoP84aKB1Puax0J8e7bE2mJEjzQz6EFb2NdUNGKkrHscL5QN1myNoPiJWg//qPoy1
	 d8xE0sEiZMFWZdA7dxfR8iEW6NY8ggJDZ4B1GxvbHpuS6LqcBN3b6uyRVe5m9mAylotKk
	 umoWHh/stQ1gebA06OCnOnn0DZaAcx8JvFRE03prWQ41GP22rRNDbLsP2InbC/At2jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nFFEsNEx;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C47C606A6AD
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 23:23:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C47C606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nFFEsNEx
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8e1cd45e26dso155675b3a.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 15:23:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796772199; x=1797376999; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9FvLgNQ5kntNolwuBIXM0bMPG2EtTV2RsXcH7Yl0Nzo=;
        b=nFFEsNEx+fZlzy5WJuRqZUJQNfO9yWdelhLLjS3MYrZdszJ/HfZQgkF5J78zfCp3yy
         DAlXAP8PxP96dYVPu5ctAUnLHYbWlyZvulcnRqxysDBj3zy/pYdU+L/mv794JYPz2OBE
         5L/4YKBKw2LbE7U23eJVHa9wBhJs+aPI3VZPB3pMei8cwqx9Bp9hjWIGw3GhoD2uKq3B
         d5yYkJ35LvUZt+AE7eaUxZQaQ/S7mimSGbous7nAJr0TM42R4tJml5H6YqcKRJybuzlY
         UdTlGFyWxT9R2Z3knOkbPe0KJgH0pstYHl87O5togFVLnujOoA+lVciPlvaZO21zPWJ5
         wsVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796772199; x=1797376999;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9FvLgNQ5kntNolwuBIXM0bMPG2EtTV2RsXcH7Yl0Nzo=;
        b=shWm1rzbObpLe0U4ygg3T7ML3vFMP7Diw4P61jhLbH0rB9EJDFAj6y71vNbfytma+Y
         mq0or06d/tf9cZPFtmNMwwij2aLJrfYrTCoohBFPpaP7Y0v+8cn07wH0IFNNm4blwOid
         CcB96tLRpg70OtYTv/xfqMplgD/ByGjW831MyGHhzwizbi84S++RMxTYWwXCQwwK6xDQ
         lAZ5l160QF2G/P+8JQP6cXp/UUzCHmFMOELq+fagsraW0u0QPXiiap9NaYP8jFjRJXHF
         tAoxhPh61wREW4wdq1LQte++eIS5AfwAfFEe590497W0TFMwnnIDckYZ2R1IdracdlpW
         J9Tg==
X-Gm-Message-State: AB4q+uHbw8/1CVGEbW0l7A1pYSFe603Hlgp/DusCMD5mWklE6a1US9oY
	zW1g24TSpXZ9dRrtMkADwFLpHLm/QmuubLc6zwTcUNDAJnb33Fr/MCw2
X-Gm-Gg: AZFdTZeoTFaVwpOeHjQzvaNNQyKJ30N2tEd1G3wNLxhLN3oeAugKyrvW/5ie6xhrBLN
	QtKuBOybYOpGzjRbYdGy+HzoPId4C4OdtTUMnvGp6eQ0ZI1A08JE4NQK376W49KvGlm6lC4kGGM
	cIA4KeD/IhK9LDH/N5FqRHx6bSB4mFBrVKUd1R358ENDyifzuojvTzKc5IOt+HCzQi+dMU/BJen
	Aui0r3uD1/DEpFKTLYECxhjRuIoiV7KwohJ/4g4f0DMAZ2x6nxjXLDMPWEY24mipMrdKq1MVuwO
	JjwMUl31yeJ1FY2gg2FVtzeNdEncOjq5XNbsDxbpbAZCX4Plxqs6kOYszaKZKrzCeE53TiroMVS
	DPj0rNtCAaelzorz0XmL8T2R5eX4ETisboM3FJorO0Jc0fWT24jX2+N+dxtmJ9s17DM22PEO27Q
	6r1zh1Y09K0xfK1i7EyXAwyWm5kmEDs1f9QhPbi8ty7iLCgPQ2yQ5PdsIw7HYKZq+mvZpgFJhP8
	Hsm52P9Im/AQTZF9r4tTuaw6VtYWaoqu3gZla8k66uv/zx3L+57/ZBDs7Ibd/T1KB+tTo0Fuejy
	tXVhmmQGYoGm+Rut4lZdlW6+BCwrc5Dkby65WXxkjTvT+X+jG619F5atJb5uYZpjH+QCUqU4mEQ
	qRpTD67/rjJWj16dlIy8ToDupyInYjCakhdcAY9ZM4aoKrNqGW/gc4wygcVya7RlY9WzCHl7NiV
	h7uA==
X-Received: by 2002:a05:6a00:b91:b0:8e3:c5fc:8de6 with SMTP id d2e1a72fcca58-8e4ff6de794mr1233225b3a.25.1796772199448;
        Tue, 08 Dec 2026 15:23:19 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e52b0325fcsm218265b3a.5.2026.12.08.15.23.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 15:23:18 -0800 (PST)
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
Subject: [PATCH v6 4/7] dt-bindings: clock: ath79: drop ATH79_CLK_END
Date: Tue,  8 Dec 2026 15:23:06 -0800
Message-ID: <20261208232309.156415-5-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208232309.156415-1-rosenp@gmail.com>
References: <20261208232309.156415-1-rosenp@gmail.com>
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

