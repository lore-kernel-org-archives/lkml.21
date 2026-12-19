Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797674192;
	b=dVes8pNvCNEvTNIbi+4YkXknfXFbZoa4eCoYQPPuI23OBN2fUK6tlaeHfTs0Gn0vhtmt
	 UCSxpNayAfk8GS2DkbWUq3apN8zpOQPZSqiZVbQGxfhFIC0vtTnOkZaqnJoF2pbitb4y8
	 a7OtT2SpeHL/kbUIBX07YZwz7RZCOViQ9sk1R1ClQtP7hbPlf8OCtQMU2cUQ5hGNIKftX
	 elfEq7XhltyyaaRu6gJvHg4dFaXLBwpzVc++axDmVao8cm5BxHgfWws0OTfTjGES1q/Zm
	 MzOgeDUKyBE/GgFcnVMtKBo6rotMcXQqO0Hw38We8V09Je2Je+ZnlnunZBbLTcRnkmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797674192;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/jfP6EdGiWsWoprq/pDx+bJu61x2NOwAB8Qhu4l5SnQ=;
	b=PaCTEAuXhl0EHrMbLkSlJOfCLg3WzJh8yTMBW9hvchMavUJTk6BecNzaOQ9zjFMUvZSj
	 /RfVPDNYtoAyhGnVMe255zdGTHdYRbX+4j/BktHr8usOFSTQ9vTzbESb0SOR2/DMN62sQ
	 6PEW+visqxtFt+8AQGMNnbeLJkaZXu6wtWkEiNOSjoKEaoHC1C/os7DbpTFgkRhJOROzD
	 61f3QsQENOVPej/bu0HdDZvs3wO45AQ6xZ1oEJKK+1xK11K9WTJCv1EwfvIS+qtrUeMUd
	 9YAZG+04iNdFRUBEm6IuALpcnTZ7PavW82oDVQqa8meUgqpDkKFrKo+Z6aD4jMrM4dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mkBjHcEC;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 437B4606A331
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 09:56:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 437B4606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mkBjHcEC
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f0213202fdso14669875ad.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 01:56:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797674191; x=1798278991; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/jfP6EdGiWsWoprq/pDx+bJu61x2NOwAB8Qhu4l5SnQ=;
        b=mkBjHcECqMKfZUvRIWfUujuorX9F0qGnx60jzpZm6oyFwajtKHB9l3j3vwybO0yxSh
         9/5b8ADm5YP+/6fgzSWO0RyQr1Lma1Cl5/zCgmtsXmz6PNi43KV9KXp/uUKoEZoHyKI6
         crYMqW/ffuIplFePTdjoaSgLgL9HsnylXCBHpH8zbELxxlqnY2rAzQSVUrpl6tjb9233
         9sNR8ZkarmgJbXwZOpF+rRXA0frdBaefXtFA84ml17Yeb66RL2UOlYb3QeG1GqUSboHY
         sMAF4s55gIv+s9PRUSf29II3qj9zY/PCUXknJzTVdSqIccW+/Le+JJhCe1aIz03jsO5z
         oNhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797674191; x=1798278991;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/jfP6EdGiWsWoprq/pDx+bJu61x2NOwAB8Qhu4l5SnQ=;
        b=0/Zx4qfg282sz5VsCwjJ7sUJ6f5WLXURzi+ogwktTCskj56jm6f3yQzMhTVd6p5tom
         IpBq3CIHDCbaxLmYtWCMjAUTKksTafL2uZKj9cB5yZ+5G2uN11KI5uYIfzW1WTx/w2UC
         aJ+oXih0JXOiD2ODj3Ug7zRJmYyPWEwli7ZMZV9R3X177kY+wjjUlfzjwxXIEMAFW5by
         yivSyBU3FOZy1q9xJxHSIVYYOXPctEIOPIdshiB7vE6abvlgRYNTMYGFfVy7uTaK8tOn
         AlumJeUe9dV4gbyaa4lR1PY4dsmqgSM42qdBR5Lq00Rx9cxG6YO8T3HR84KaxykxbgTz
         yqEg==
X-Forwarded-Encrypted: i=1; AL+hErFWFTZ998wWDAFEHcgxpDasEwW/6dX4tfMp/s4ogtL3YlzKYLM/BtQEGS5no2bzwceVbgutd6lGx6/x1WM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxnyJSXxvogalX1PCMB4hrgY0nf7mAbmF1BrrNPLkWHoqG6p7c
	DhvzWKsYW6V8EmNfnC86WRS+s5sq6f8anqllNlxZ637UyC8LIxdMTkaJVbOwOK5+KCNcbw==
X-Gm-Gg: AZFdTZf9fgAkymXEqHF0LlNpsEQcEDUZZJYkQWssV/oWM1C1Ok51oNZsQ84P2vSwzsg
	TUV/4e/Rki+LP/9/cx5sfC1chmQN3OVHFRN4Ci66Ed3qS7XQdAKm8lYKWsgXlp6KybE1E0Lyndc
	YXosHw2AfqNzZoTtL0vTkcpeQp6Skl+QccFhllj7QCRjtb//OLR3L00qbv/T4bfUHRQ+Eb9FLUM
	mTK1QOKHH4oV4pqDp5LqyuR7F9109D+QdL/2A7u3fIFii5BFDQvBOrYnN/4yjqq1ssl20pra3mw
	ML3w8HcM4MwG91CtN/NVlv17lhsPaItU3JPHXM2X7EdAH7Ju0DQkLvXDJxkaJAa5KSvem55HEDr
	btI3cU4iLwhUzSXIlGntwyePx6LiBgUO4gMN0CWTBKSeudA0558YREcHWHy1xxcMdoRM3kcO/wG
	PSdPpJC9ZGGxFmbJC62iJZ25dWJ/km5MN01BO40bg6HRGTFwskl+YLuqCXVQYA143fcOBw80nLI
	/SzWy3Hw8/0I+lOuajvXkMe49B2gsUSYhT66IqFQKABEKVXdLQAIBfvkCRGMaxIsmD+DAggSwbS
	LcKqPygap5VSvfIQETPWo3phGATJ3RUJ+tS8N6eJiSEMZ5I1AOyOABZroj5KyUjPzso66+Zn31f
	wSKqYbaHB1itU30zYq31YW1btp0fpJfTdEj9F0dCmxZtOebvClqT5SLUIJD8ZZ7uUjYqP4CRszb
	m6KKEOgoWkXgbeSmY1Etns
X-Received: by 2002:a17:902:f686:b0:2f4:9a77:25e7 with SMTP id d9443c01a7336-2f590eea744mr8904855ad.31.1797674191330;
        Sat, 19 Dec 2026 01:56:31 -0800 (PST)
Received: from arch.localdomain (ec2-44-229-123-55.us-west-2.compute.amazonaws.com. [44.229.123.55])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21245fsm8357745ad.26.2026.12.19.01.56.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 01:56:30 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH 0/2] dt-bindings: leds: issi,is31fl32xx: Convert to DT schema and document missing features
Date: Sat, 19 Dec 2026 17:56:20 +0800
Message-ID: <20261219095622.112833-1-jerrysteve1101@gmail.com>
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

This series updates the IS31FL32xx/SN32xx LED controller binding:

- Convert the text binding to DT schema, use the common LED schema, add
  per-chip LED channel limits, update the product datasheet links, and
  update the example.
- Add the missing IS31FL3236A compatible and datasheet link, and document
  the optional issi,22khz-pwm property supported only by the
  IS31FL3236A; the driver already supports the chip and the property
  (commit 758e743362cd).

This series is a reorganization of the earlier series [1], split out to
include only the DT binding changes for easier review and merging.

[1] https://lore.kernel.org/linux-leds/20260607152002.446617-1-jerrysteve1101@gmail.com/

No driver changes are included.

Jun Yan (2):
  dt-bindings: leds: issi,is31fl32xx: convert the binding to yaml
  dt-bindings: leds: issi,is31fl32xx: add support for is31fl3236a

 .../bindings/leds/issi,is31fl32xx.yaml        | 186 ++++++++++++++++++
 .../bindings/leds/leds-is31fl32xx.txt         |  54 -----
 2 files changed, 186 insertions(+), 54 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/leds/issi,is31fl32xx.yaml
 delete mode 100644 Documentation/devicetree/bindings/leds/leds-is31fl32xx.txt

-- 
2.56.1

