Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796772203;
	b=DSRwyjcndBpzKsxWiXVzNaOwq/AQ6lARH/UUSZ7irXFFc6UrwbUGac+fIiCki/rj3aFB
	 3IDuNx89G5Ult382AGBcJDmBvRAFHK7t3SapvvBxB8wIk1uCiHJjh3ZiowVAxVABzpau1
	 oxwCxsDfFfLM8HnACN0byTBQ8OyG37AfM1+R4fcsBzC85K+COhkUSl8FJt3XUCz/ZmitQ
	 Mc6fbN+zX89/u0M437QtHWd3DUoA8kyNkFYWPBgfxYHpRuppUBN3WMxRgSfYpZr1aXQoR
	 8zREMzQFIhL9PQaRuVQl4DCYYuj93uNH4qDPz9L1SmBXL6hUd2JaLPtbFei+UJr8iFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796772203;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LnbbGN6Rzsvq72Abuvfq2ahyRlP6ggz0K+TE+MxVe3o=;
	b=MxGsi1hO4eG3vxX1IlT9ce6i1DJbl+MZzliuf7zQUPGGV0WptpXjNOarjnYuHYMU6MFX
	 iLwfATRRD2jpcdayUDm4dWXTPpRZZq1uG+QxYYF/WTlOsYBabbEHyhL7YU0cXlxh4jCqS
	 rMTPasRkSWMuvOCQ0omI11HKeDPaV+w4tR7pESfAeNzqguinowF2x50zrxlzejp2x2Dq5
	 7t68j3qzWpRoKB41scZVnYUTKPO++P2XShOv1qOmr7iC09ZTWtNN2JdX6pXzW8+WSZhZN
	 DFCwPVQRXNg/9NN+B4lFQWLrxZXzm+SjMmwU68SHYn/hmT2bG9JBhxEI8n2oqPgHTVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wb+7FNOt;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6B3B606A33A
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 23:23:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6B3B606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wb+7FNOt
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so119217b3a.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 15:23:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796772202; x=1797377002; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LnbbGN6Rzsvq72Abuvfq2ahyRlP6ggz0K+TE+MxVe3o=;
        b=wb+7FNOt6uewMAPCeuTIFQVoVuVZor4MzzA3gzyXRNwokcx06pRAF8c2FJmtUVDmq3
         KqgDGJpr8ejkZvMbUvY/W+XobJB8w1r77VpwnV3Q4lJp2thy+VmfsJRsBBZx7CpcFLWP
         e0Gjw8ZmExm9gQwEIiJqTPUyBOFz7Z20BvknLvXYctjzhgiKiS3SQFQSXaC3HqJg1LoO
         js3jnCdH8In0Kr3iDpktrhWXBQAz2xGdFPrnedLQFZErkPm12zdk+tEX2Aw1h61sjysK
         RqsClZvUaLigvLkGxH6RrYZ71e+jcirayYbNptkPbr1aGNlfToO0gVf+HfWvlXCbsl07
         9IXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796772202; x=1797377002;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LnbbGN6Rzsvq72Abuvfq2ahyRlP6ggz0K+TE+MxVe3o=;
        b=r5TLVMgTA08Wt34mdU+ICa+gFAIhZNFcaf03W/EQQ/bi5GSxY1t4VROI1BpA638h6e
         ynSn4oLAqS0v3TcqC7/pGcZBFd4icSXmKiS64tTteIAxWMtfICWB0ynaemumRWJrm+hU
         K7AtQiPCrQm+5JHi6qoRZ2KZnjpMz75ujL/iauctPQukQ+wX6htFv3UcrgD+gQblwVLm
         r2oG9NBYx5ZtCbCifJ5Nnd/byPlhW+QZKSQhxnkG935k0Cf6tNgHKyD+yLHZKw+Hau+h
         MGwal/ixliO7L8AXO5Xqx/X7Gn9jl88fGbqCQ2wuaivPCJPwGia+J25x2etvDdIGiW4p
         xDuQ==
X-Gm-Message-State: AB4q+uFw5ad4u+pUNpr2AP29aMHXgosjVygU+y/wsXmSClB0YjAAS/hY
	m8ZkOXkFttPkCXW/HNnJ8GUZsYAPosndBy5Cq/b68ZY4x8Oo5YNNDFs5
X-Gm-Gg: AZFdTZf8HRIyXR5EiTzDhymKSzuKDgb4Tfo5NjeTb2yIRdCxHKTchxlmLaCOlLvLptA
	u6YOMNDsJVSyvhAFgSz+/vRBzRnolCbR52a1d3AOcSyYxUo8QN7a2xoqTCiC2dmciPM0IGp/Cpe
	PyKdUyoz/1Um7yhD5uOQrnoVI5l5I2Ve+8ds32++UQeCgYvuUoGtRxA/+atImTaVKLaUS1ilw54
	wphpOBUCSkcuoLsc6AG4GWRCE6Nj1kQEgPv1bQFFJmeT3mjxV1OjT02gRzRPq1Lb58RfjyT1Myb
	ANOBk6B3NMKrrTz8vRQrC+I0ghWJQ8A2iYLHCSkolByEHEPSHIVX7i1fTY/7nfvQ8pP0yxbfrPD
	LqfPXNuV/zLnufAeGRLT7mOdolNjE3KBiAP/ZajVphVDAQXx25+J0MTdxrl683UTT5dZRySiNqB
	pC8lH6HSAeGQEtbwCgaeYGadCVB1s8rqtLflDO7C+1joBp5TX8+1lOpp2TBJ+UhXw9mbujuGHKw
	5XpcY45OihTm15A9tq1Ze4HaXGIf8rSO9jN+aqvoCNKQuA6VkurM1GE1s2vABBwkcoUuQy0Z74x
	5doEzUJAWP4lpenObOQIhD3X/6vWVvMYftBDelRMPtj0EuPSVc6Aggs6CDogDS4wdIWA/XlUjb1
	PG9gDO6saSsh/Axg65agGazqap9hoIVQzp0qPVVKpdfP6F+tqCWXUalI4lqHq+rX1GpHFhUqpw0
	y8oA==
X-Received: by 2002:a17:90b:5868:b0:3ac:83c1:2c0 with SMTP id 98e67ed59e1d1-3b86f8612b7mr1098872a91.64.1796772201988;
        Tue, 08 Dec 2026 15:23:21 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e52b0325fcsm218265b3a.5.2026.12.08.15.23.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 15:23:21 -0800 (PST)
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
Subject: [PATCH v6 5/7] dt-bindings: clock: ath79: add the UART1 and PCIe PLL clocks
Date: Tue,  8 Dec 2026 15:23:07 -0800
Message-ID: <20261208232309.156415-6-rosenp@gmail.com>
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

Add IDs for two more clocks:

The second, high speed UART of AR934x, which is compatible with the
qca,ar9330-uart one, can run from a 100 MHz clock instead of the
reference clock.

AR724x, AR934x, QCA953x, QCA955x and QCA956x have a PCIe PLL, which the
PCIe host controller nodes need to reference.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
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

