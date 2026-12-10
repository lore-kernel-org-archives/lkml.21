Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933841;
	b=ZEQw6jbnPwy2Ppi8yF9PeC0vpCAvNSczVHAA/heIyG1wDqWmTo+RQ6IIGZWpoG1RjB05
	 KT9kocXnd2jJhumrUjSYYCnrlgLMDpgFFeFFSzDt8QNrBu5yYXLLq6at1Q/3TajPk4jZL
	 ZS9s+ztw6gWmQdbgi4v59ovkc8b+nInsw5w3V6z5OLXlaSPJqNbNRf5vzCiSLoacqg1KE
	 KtnEItiSmVoH89FcfHEZ1/0x2Mj+oxU5paHKPPpJhzVGtV+f0zllVXTxgSIu1JstPT84g
	 YI22mRSaNLmxG212L1ItFhAKCrRxh0vvk76G0n7ygw+l+RRxBWvwfvhF+ooTDAvdp+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933841;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XYsHkPjzQgIm8rz0/nzpRXGmbbQyC+wUFRqtQMI5oUs=;
	b=A4xdAUaI+0W55LledICorQfb9TesWGNsgFksJ0DnjtL5RwDRcCkz+wT03yqqAnrU7/cw
	 WI8UablXsgOx4Lx4177y8Kbk8Bqi9Cr+6S0Z8SN5XWlNqA5SsSX1Ynq8bi57psbtqiUFQ
	 Cg/EcJlNGze0CUN4LWKe+pIcYvx/AiKiIaKO1zbxliXiBIb2GEvH2yDUXwRbnY+DSX2pT
	 93CfiK3PSeKx/UaN/vdoA2UORdUWP/kv9URdUdp4XPyz5GjMdU2wqpPt5Dfh6xNY/D8PT
	 DgiVqk3w3RUrWssrQ/v2ene2UF7oUQokXJ39iYezEMt3dOkFtFytnnCV8d1P1NsZ2yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hC0ygIPT;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 169A2606A682
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 20:17:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 169A2606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hC0ygIPT
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5d5f9938cso326917c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:17:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933839; x=1797538639; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XYsHkPjzQgIm8rz0/nzpRXGmbbQyC+wUFRqtQMI5oUs=;
        b=hC0ygIPTQTolsQXpsceGuGbG8AVEVRcB18aUk2zu2I8UGuiNsEZVLhLXC/UHmACfVT
         n0PHRQORdlruQWpiVyFyqOLljiTmrW1pGSxgBL9Ac+bJhqFdPrgJot9TvDXAvvIT7i2V
         d34eTpnXutwP57x+L6UwRzkNm9L9HY6YPZzfzAlQuYcrPya7LLsKA6BlpO8ZMZWp91Ft
         N4KvoyE6J78o8CXC3odwfTJ5Jd107v1KG/vt38pwEoaDyszVHmh5+LoMbVXH8RMujEJx
         Rb+C4abnIjiYn1CSbRydoOeYBHNnx9XRTbQ0ZkG91hPP6javuTTBQOKN1cl88galmelZ
         B1uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933839; x=1797538639;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XYsHkPjzQgIm8rz0/nzpRXGmbbQyC+wUFRqtQMI5oUs=;
        b=s/5RTnvCsaS3xoV/7zS39Yfxl4K/9oRjIi3zuDiaK2dotJlZ5Pvg2Cbz7btEabyNFn
         W0NFsJtw9ywaAeb6SLeh+nTtd8JT+Xd/mlKX5/vIeQXYIHujF6WPeCAX424i7+LZARcV
         rV/0O+BMvchJHOwvSyRVFy7IGRPFwc4+bUaL3h8X1ssTMQNB92RCJmSUlsbOHPDe8fQs
         mHR2nNcnplZ324yqwVPkt3RUPjZHGIkyFizG4ByDl0IRQAsHAu52lmtapdlTXJlbiL6a
         JsQ0TUS9ZV7PaAAFuDz0Wr8HpGihSim+aPwhMYAqHk7UxicgH4Pgemv2tsUf5FvG5OJ3
         xT7Q==
X-Gm-Message-State: APuU4Z/6F0cEJkGT9EgECMUDCFgc2J80sSQh5OvQjZOTZ6ZnIvVtmF17
	Y+zC9z+2+RYdjvm75ycVV8V7p8U8/rw/Oqf4Y/LdBxq4VkZew+tUKYd3
X-Gm-Gg: AZFdTZc59jiZgCLOsmfYWNpm8q+so4GolVdr+RtP+A9zJ8kK6PFQZaActGpv0EKsawp
	B/QqOrgs1Qp0q34zcqEWT0vxQYy/Vo0F4tI+Oq4m5q2s5Q2BRTomlXWpU82gOdk1FGwK/hwjY3g
	i4++j+41ttYE+ftjBm9yZkrfRBLpHKMqkpbzbG0QHGYz9FLCcoMbu+svz+/5MRD9USMv3rh423B
	SzwDnkDZj7NE0gU4Cx2Y6b4rElo5wirxGrCYmnK8+SeR4KilbB4XwxZERvoWqSlEI0rBZ2L7Jrg
	mOdE7670fhYp5qrxROxb28GkYoAksYJwHNRtjCX49C0ZOizX3j1A2K8c3nBEL+oAnk4J5AjZb5E
	4dJkI99LdOi3OFpazSv23KhQEbmeRyemIXNjIoIb3D7nmHRZ57nrg+Rtf8PaGnXvvN1+KC837Di
	cQmdtPrBEJJJfyxGfqTO3HgdpRfIQOOKoZPLOhpEjxeF5SXOeQXcPgyMlbzSt3647tIh3+q/bvn
	fKr4rElSb8xJj4toYZG815PiwotY+CapKMB/jMHqnypHzp2XYtVGhoBM2wdzPYeOf4AuluE+QD9
	k7vWZdAC1zIMjTV55U/QDSWJ5MOCRJrKacYoDC14JqWoBDY5CgP8sb0SoR+SkdIewuRUFcF2riP
	cw+48kcQ/T/15wiAlgBlqmfGv7qKcM5TrUh/Bi2kAn1W7FPfMjNpTEenu8+sOEJq323hO5WN6IL
	t5aaI=
X-Received: by 2002:a05:7023:cca:10b0:1b5:c7ab:b57 with SMTP id a92af1059eb24-1b614e28aa2mr530525c88.17.1796933839100;
        Thu, 10 Dec 2026 12:17:19 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b61570253csm786758c88.7.2026.12.10.12.17.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:17:18 -0800 (PST)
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
Subject: [PATCH v7 4/7] dt-bindings: clock: ath79: drop ATH79_CLK_END
Date: Thu, 10 Dec 2026 12:16:45 -0800
Message-ID: <20261210201648.76083-5-rosenp@gmail.com>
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

ATH79_CLK_END only counts the clocks for the driver. No device tree uses
it and it is not part of the ABI, and it would have to change whenever
a clock is added. Drop it.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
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

