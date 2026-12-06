Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796581495;
	b=3e7M2lrWh/FvtSz4Phsk5xY7zejKq+Zyz/1vcT3dAC2PJOMmwqw1PHEzbo5AQU6460vw
	 vyfcFZNmglfmLGa7921vUyKOkFaSzMzWv0K+mvyai9GWgXJxAiUU5Tpg+QmoQ1dBqHej4
	 lIFrC0gpvzc9u6VKlHu31TkKX8xFhjG5RUD1RxeGrQoT0BlvCXxbBzffC0yCXwaFShT24
	 FjHmmvYQni1Zxu+gkz/8MrIOgR+25h+B7Rzg3/+EAOnIVjFGKcDEd7ciJoJ9zpRSIGDTS
	 siXyIbxzis8POJSKQYIKIplR/cIiKP37mC4CBDqMTQTW7OuvjUgYoMvZkueLMZOUjkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796581495;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=b1qCBNpPrF96AVUvtYxlcpCaDnSRQF9zaJvf4DR4msg=;
	b=gQu1kIInR8QWMdE6EHpzraaR42BdWepkJO+bFjMJeHJjduKOHVEEYnWcogUTqnQx4hbm
	 vtzNPcukunXVwgi3CR0PoygB5xCcAIZRWiBxOwMmnuVzKTxE6PgvWzYzSvLzK3vkJ02ZD
	 VNDWkiRQjT6rjGc4yG3WLPhdHJof2XWFr36AWttQfrNwrqstrnSB+wuUNP1SfIHmIXq18
	 19NQ8NB/q5sgQDfrBqY0TC5Iq8qmROGueEIQWj1OfCWDWf4I4kxi25IK+Uo9yTJVHPned
	 XydgfAkD6fA/E3AK3J46XcFUURuaLkbHZ9hxtLrjevi7agcturkyFY6En8bdwDnzDvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SNK5Y7hx;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71C9C606A324
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 18:24:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71C9C606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SNK5Y7hx
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso5789059eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 10:24:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796581495; x=1797186295; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b1qCBNpPrF96AVUvtYxlcpCaDnSRQF9zaJvf4DR4msg=;
        b=SNK5Y7hxpzg6dBAOgD3C/NU6LVZpbS34Rwr7fbnjs/f7OIOipBEKTS/8tal3Egit79
         TTiDTcifCQhiJYT7nUspKEzJBCWY7WNXrN6yID0Fy0eyp9Nif1iAADp0oNFpCX1cDLBN
         82CSd2TcUWb6Stc1p5TwwPVVQIMhoxOkFwve9fzqPxsh4g6azlVa+eRVJga6fflXC6Qj
         DBhGTpKEZTpXuIvfJD/gnofPtxwpvrYG/x0bclZStHPejR6BkyifovK/euZD7vPmKuVf
         5xJb3cpfd4Uj8y3ZoqS10zpZY5Ao7nzkwCWfI0kSGbJjLOW2sqyIDgrljT/JPcFPoVk7
         YoSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796581495; x=1797186295;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=b1qCBNpPrF96AVUvtYxlcpCaDnSRQF9zaJvf4DR4msg=;
        b=WMP3hrQRp5ay1E5WAFb2ywF3OTcfoZs0VRLPq8dVKrOySbf5aHtRJFeCX8lrDOHa19
         FyNgw5kOeztvsys8PkE4KOq5+w+SFzBAzcld9Xmm89BXRJMsqFQ7Q4AFsQPpV15G/Hlu
         UQrSwde7rqM0A/7Py9fPLl1uo8bWcqwUQ+Fey+T6EjfSfJinlthapdyiUuJvXqvB5KEy
         OaABe0FFB9CY0eS2N6J9z2vZjOueb1NbNXyfj9I/UmTWlyjobqv9jHSHuaA+X/N9LOTm
         hRnntDB4DRCUEz41eg4SXeE+JtkAN3G3lwsu04Ircw9aeQ5ygJL37esQ2z0x3SFoUj49
         Lmdg==
X-Forwarded-Encrypted: i=1; AL+hErGikLSMy6bLw/zzmFKSkmIrher8O/0RzjmOt+aLLsrvUe1EDtauWpWY5sHsMcYEDRSaXag+VDFch5lbNOA=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7UqQu12FtB5MEuPV9y5Jr/tjfkVDkNha2PNVvPFO3W2aHSwe5
	EySJ9vyBUaJTz8yVIsAwG9l0FVLzc3mn/1j2yhvGsdXLVHRksZ0pBj7n
X-Gm-Gg: AZFdTZdhx4QZuGnm7tAHeCwzcbV83dkNz1XX0TPHxwSHxjVUirHotenOHiGRKbklulq
	8gUcuolT90ZFbgtRPbGxKADi0/lJsac42k88eV36mlCosT9/FuRnTKF3cLi+76kEzx9J5pJR2s2
	ZwTiT8mBtyrU6lmUHeIok4cxUQNTx6GMRhQSxchqHnE2sLH4rq2X83K/Un6KEEnqYNWdnnW6OQj
	8LtKUeJO9HqRrb7O1XmvOVEl4JG4KbECq7mKpLC1roreFlL7uIdmTYS1jvgKctT3y+Uf+Uv9RTT
	EFHcd+oiwXktqUKsjYQrdVMzHa+s+SIArdG+q8qD7Cn/JN3uUSks02qiXsB90MKPJNBwcKmf5ii
	eIoeBOnnq/LYSX5N1rvy6C5tI+1ds0clYpdPMdTWLzfzovIxzlJfMT7wewVEywZ1E2+t3W/WCDt
	zk9J08liu+TIAnVj3TOwVXQkFOcKqm8tnr1hFWgLy7JtLq18jmM0EnC/Om6vwckRCKSc2Aksce2
	IIdQKwRCxVTT1w/ZbXJiIvfQPaqIq8U3HeOY/iFS1irPRCBLSuKQk+K0PSC/LuSph9R5W5N+1ah
	oDx/HvHsSO40gMHHJ6toO6mLR39lwSrC5+GaOpD17GxLh4o=
X-Received: by 2002:a05:693c:8843:b0:381:c532:3d88 with SMTP id 5a478bee46e88-3875212ff71mr9425800eec.23.1796581494501;
        Sun, 06 Dec 2026 10:24:54 -0800 (PST)
Received: from debian.prasanth ([103.175.135.204])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm33301315eec.12.2026.12.06.10.24.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 10:24:54 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: linux-remoteproc@vger.kernel.org
Cc: Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Shuah Khan <shuah@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [RFC PATCH v1 6/6] ARM: dts: aspeed: Add opt-in B650D4U SSP lab DTB
Date: Sun,  6 Dec 2026 23:53:04 +0530
Message-ID: <20261206182304.105150-7-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206182304.105150-1-prasanth.padarthi10@gmail.com>
References: <20261206182304.105150-1-prasanth.padarthi10@gmail.com>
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

Add an explicitly built lab DTB with a dynamic, no-map SSP DDR
reservation. Keep the search window below the CMA ranges observed on
the B650D4U and let memblock select an available base.

Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
---
 .../aspeed-bmc-asrock-b650d4u-ssp-lab.dts     | 26 +++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 arch/arm/boot/dts/aspeed/aspeed-bmc-asrock-b650d4u-ssp-lab.dts

diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-asrock-b650d4u-ssp-lab.dts b/arch/arm/boot/dts/aspeed/aspeed-bmc-asrock-b650d4u-ssp-lab.dts
new file mode 100644
index 000000000000..c4f96953fa3f
--- /dev/null
+++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-asrock-b650d4u-ssp-lab.dts
@@ -0,0 +1,26 @@
+// SPDX-License-Identifier: GPL-2.0
+
+#include "aspeed-bmc-asrock-b650d4u.dts"
+
+/ {
+	model = "ASRock Rack B650D4U BMC (SSP lab)";
+
+	reserved-memory {
+		ssp_memory: ssp-memory {
+			/*
+			 * SDK window size and alignment. Keep the allocation
+			 * below the live board's video and graphics CMA pools.
+			 */
+			size = <0x02000000>;
+			alignment = <0x01000000>;
+			alloc-ranges = <0x80000000 0x1c000000>;
+			no-map;
+		};
+	};
+
+	secondary-service-processor {
+		compatible = "aspeed,ast2600-ssp";
+		aspeed,scu = <&syscon>;
+		memory-region = <&ssp_memory>;
+	};
+};
-- 
2.47.3

