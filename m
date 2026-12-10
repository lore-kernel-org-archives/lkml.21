Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933841;
	b=FkOBzNQ2O8JCcPcePkh9//jdb+AgoDiztWFvIZIIWv/6NjaPAAQYICR25dqC3SqD/qvr
	 lht9pl/1HV/msZqvrLOjoM0i145umZ+/b0j2kM0EB2i6vOXuIWTFXqobkcOfalgv/hs3f
	 S2aQcKGhy3bSelYyjZ6czZGVzAnUyfXryvO1JAnCLRDpeGC3/V40SFJdVOMVsiZ+pDJKW
	 nmIeDHZdsPK/mzS3KNNRbxKbS9SB3Wu/aykU+6OMXW7eda/yNXxWC2LeipPSch6tVMwMk
	 ZB9OmnVs7m8FgosOPMBVqUgqOUI0hIavmmombXDSu5+ZlB0GmH3LYkdKvIz9xliMj+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933841;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sS8xPUczV4+FMDxOy+FHgx4wadDCkbOB4fdq2ZplWK4=;
	b=JdXMysjUh4a9hgzeMsD/8lHu/Yt6lZvDO/0mqTXXh5U8LzcE7+jsTNHbkSTtLyABiydi
	 hNNChNJOHbY8XLdu6Hw4Ud2B6Y7qPO5sU8QtBmZgZJHuSBu9sdwa1z6trImv3w9rXa5Yg
	 seZbi8OeRSs0jwbQv1jqJ2NQIfJ98LbNBzM6GzOy0tqdu79g4z5/klKsDEyxPN1lhNh69
	 mEWEwCzicUH79DyAHds6Y1wiW0TBzHuUGH99T3NnGwsceT11KpGkodmvmYHC9OjzSq72w
	 BMjwDgsLl5ipM+5nBLsnXCwnDUQR+n6JFC0kEEnvFL4l+/QDEFos4qI09SVwVvbQSdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s4PfCMer;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B8C0606A686
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 20:17:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B8C0606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s4PfCMer
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5d5df1f13so291955c88.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:17:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933841; x=1797538641; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sS8xPUczV4+FMDxOy+FHgx4wadDCkbOB4fdq2ZplWK4=;
        b=s4PfCMerKgRL7JnW0REndorcQx5QMAADWivophIOiUSR2Y6sP8XSXJXYVlJARbSMH/
         5xtdtW1aCAFNzTU6H9FPCeLKKUBXjTQRm8WD4BcbyVZ6GxlykfjxnSLfnqu8Yq1NFmdK
         E5exlGBvoK9n8+nIQubVIfDAH2/xPjazqu2Awo0KBfvuxK15KPOh4hjlfSOINrjpnE1m
         AJf+dNRQBLT2SF8qxbFQ0w8k4AJBLUsxhxJSHEM5ALIh1Yom6enHHc9kMilyUoxRmcKq
         +xOFYU3v3DxcBKV/hfjErtJFiUXB7wSws6VHtAf21NlQNNHZbySNtPemZlqWxyyjxXym
         C8RA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933841; x=1797538641;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sS8xPUczV4+FMDxOy+FHgx4wadDCkbOB4fdq2ZplWK4=;
        b=23LMcoUInFEcrsz/zrFJ15RoI0lKaIICKc1m2J5eT/k4fpEfdMBSFZpQVs8McQKqRJ
         8L5DGjZDK/dTlju70luy8b3RuuEhOf69STagRxS12HUkhFS8b7MXo69hKBzzFb4aushY
         B+1wNvzHXXXHw///M8aGf/nyedJQbFZnpBrWz/Fl33OuQemushDiU10rvpo3EThm2cG7
         beWlZdp0zI+EEjSfWecJAgYE3ve+Phg8ieciBv+n1iTSGKNvSj3FdYLzBEQ+vugfn5kV
         0oke6k3J2vFQeEMJ/d+FilEHvrwJjRD6dRQED3+Tqsf2ex2neScCEFG3z2IEBW5NSwU4
         8ZUQ==
X-Gm-Message-State: APuU4Z/lRteB/Ur3nF0+//ctgi2aZ6yZtlfzp+tJZA/wQIZT/XXwpJ6X
	ounkvjADbdqgJXcmbnWcyMK9CXSi6LSn5CB/yzccD0AkeYeYhaXr5Uro
X-Gm-Gg: AZFdTZfxyCHuGSTc/cAXftnhW+uSBvxNj2utY6sh+nMwJRV/PohrlrdAgVtbUkYsX70
	4ARcmySbEoapwms6APRiEgMFw/NRpGIgV+Quhf8Wb1cDmnCs3IiyF4D0PXy41oOOoxRIfnjyEyN
	G3nM8iRiXfIwWfhKg5C97haU8qRvmk03VBeZFSqt5ttRu4gmol+LgvtR9FMkFZ/TqO58PETAoFQ
	JG4qLmRlH0Fk5hImE+148GWqCIlrULE/VsZ4Zv4RlzBPrUzcKGJjPT8qZUJjj9+nlICYxGoS55A
	1iNZKbEtlIUH7SVubYpBJZkgLA86Yzg1Xe+E+y6zkkjalKC0IhhK/KWzIha9iLxs5n89Iy1uq6q
	0t5h7e9KzKc3keQyq1tA/LA1vc49tydFRAfXp7q1saYMosb2U8hcBcdBYoE8RVtPoYqDPSDPCD+
	CkUStUeP8+Pkaj/HkT8M8/A1TkwaTKFwc8b8z4VrGEuXrXDSihJN/zi07GTXBLy0hzOQwlxjoB9
	LE4/TdLIYJbrWbDst7ybje2k9Q2Pj61ZVKzBXGZPdl8Mhd8pujxk9Wjy4aHbBHlzhN0oK5DMJ5i
	F7bxQkdbFVy/hZva4IfCg25hBSaT6AqT2NslZqwCrFZpxZqw3A/gndbSMHa9wNs5Is2sYJGNlJd
	R0YbLYQa3eR4QwWTL7Tet2D0r5YJwgqyEaBJWd0/pXJD3A0PwwEvMii/9Xe3zfSE63jkX6UYf07
	4Pag==
X-Received: by 2002:a05:701b:4504:20b0:185:33ab:4d55 with SMTP id a92af1059eb24-1b614dde91bmr514064c88.29.1796933840522;
        Thu, 10 Dec 2026 12:17:20 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b61570253csm786758c88.7.2026.12.10.12.17.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:17:20 -0800 (PST)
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
	devicetree@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v7 5/7] dt-bindings: clock: ath79: add the UART1 and PCIe PLL clocks
Date: Thu, 10 Dec 2026 12:16:46 -0800
Message-ID: <20261210201648.76083-6-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210201648.76083-1-rosenp@gmail.com>
References: <20261210201648.76083-1-rosenp@gmail.com>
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

Add IDs for two more clocks:

The second, high speed UART of AR934x, which is compatible with the
qca,ar9330-uart one, can run from a 100 MHz clock instead of the
reference clock.

AR724x, AR934x, QCA953x, QCA955x and QCA956x have a PCIe PLL, which the
PCIe host controller nodes need to reference.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 include/dt-bindings/clock/ath79-clk.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/include/dt-bindings/clock/ath79-clk.h b/include/dt-bindings/clock/ath79-clk.h
index 27e31452544d..57d966ae9722 100644
--- a/include/dt-bindings/clock/ath79-clk.h
+++ b/include/dt-bindings/clock/ath79-clk.h
@@ -11,5 +11,7 @@
 #define ATH79_CLK_AHB		2
 #define ATH79_CLK_REF		3
 #define ATH79_CLK_MDIO		4
+#define ATH79_CLK_UART1		5
+#define ATH79_CLK_PCIE		6
 
 #endif /* __DT_BINDINGS_ATH79_CLK_H */
-- 
2.56.1

