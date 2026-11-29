Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.161
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795972784;
	b=wMnYvQlXDrdiq5AzAyqk0E2ufeMUTMkPYV1YQBN7qsFfyWnykR4fkmdPNet9UqVQE3IP
	 xhttpkblyzr/js3D2EuUfljFAY6WKR8X654sfiHs7ws1RhhzbSyUguUFf9Ag+65T+IMGq
	 KLLaWxRsepbykjopnMl8AuXMv6W43RUZEAAAHkbFn74iedKFyHhlu+OzazLSNKWlOnO3X
	 oD07Mr62f+6EZVLUD4S5DimxQ1wGxLIbAFs7Md04m6A+t7G5BizYn6gSlB9ecgigNlaZh
	 44HO1IpGkBJu5MIXPzXkvO6irztDiNlXgfTZNB3sdG6rMij8R7+KKric80ghjbzh6dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795972784;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-MBO-RS-ID:X-MBO-RS-META;
	bh=v2mjNCYzCjPGZmC0CNXgtZtzPuOLo4XZ1Z8a/aiz/Rc=;
	b=aCb6D7uImm01/VKMgBoX0kTuB9K72PTfhRZAIlQBd2D702fw3y2UMUFNTTZgKVuqcMhi
	 l/gwYAx3lSWx9DKP0T+4Taci19tCOrHEVLJSXmzXEEk7l9d9sH5MB4sJkqstrYM6XOPHg
	 UrucPMKvGkJjmLWhsbLvY2miHcq6RjvrQa6Q28LjVciOTiMOhrDFtNCcPBQ1gXITFiZow
	 a0unWE3ZKc47QuKqfzr9CrJxjRQuZP9u0UcHoEdBmoDqK524SAFJ6/g2JtO6N7o0uXGJw
	 nk+6z21sAud+6WDaMm4Zu3HJat8J8wrJTGOL5a7uQtKwr6OxF564GvTSGAoKKXuergQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b="t/XARFxd";
	arc=none smtp.remote-ip=80.241.56.161
Received: from mout-p-103.mailbox.org (mout-p-103.mailbox.org [80.241.56.161])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CF14606A329;
	Sun, 29 Nov 2026 17:19:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CF14606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=t/XARFxd
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jcv634xSvzKnQn;
	Sun, 29 Nov 2026 18:19:39 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1795972779;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=v2mjNCYzCjPGZmC0CNXgtZtzPuOLo4XZ1Z8a/aiz/Rc=;
	b=t/XARFxdJUnJVKv90LydFqxsL3pjkY/Ui/hjg/Kzuc2wpu2wOWWEJPaffSAJX2I77fTmq9
	vCzNJ8ZmlvNP7foT1enywkTSBmbc7+ZP2vSXEu7o4TyIoscyNFdXeHCeP8L4IAggSKz5Y4
	77BpwXzaH98Ut+gqfrutbXUXLuY24vy/fP3qLh5kGYrOMJ87W8sVkJO70EpIyt4AUlXm+a
	ZAdLdhNtpVZdChBqE0PN6ooNmQBq4jytELGC9ICd7bZM62NePqRIjUgWT3goHW0t6Fgj8m
	em1czalcPTVMzXoGDN6vmKu8I/GLeO6uwkhdVW83ixlDaKw9LfW22D+I+5354A==
From: Marek Vasut <marek.vasut+renesas@mailbox.org>
To: linux-usb@lists.infradead.org
Cc: Marek Vasut <marek.vasut+renesas@mailbox.org>,
	Chanwoo Choi <cw00.choi@samsung.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	MyungJoo Ham <myungjoo.ham@samsung.com>,
	Rob Herring <robh@kernel.org>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] dt-bindings: extcon: ptn5150: Document CON_DET enable
Date: Sun, 29 Nov 2026 18:19:10 +0100
Message-ID: <20261129171935.280160-1-marek.vasut+renesas@mailbox.org>
X-Mailer: git-send-email 2.53.0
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
X-MBO-RS-ID: e71dbb26cdf3a963426
X-MBO-RS-META: snw6srn6wzwpg81wtmmppy1iswnn5j4k

Document boolean property "nxp,con-det-enable", which selects whether the
CON_DET signal is output on Pin 5 of the chip. Chip default is disabled,
which is also the behavior when the property is not present.

Signed-off-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
---
Cc: Chanwoo Choi <cw00.choi@samsung.com>
Cc: Conor Dooley <conor+dt@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>
Cc: MyungJoo Ham <myungjoo.ham@samsung.com>
Cc: Rob Herring <robh@kernel.org>
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
---
 Documentation/devicetree/bindings/extcon/extcon-ptn5150.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/extcon/extcon-ptn5150.yaml b/Documentation/devicetree/bindings/extcon/extcon-ptn5150.yaml
index 79f88b5f4e5cc..dc7af415e4dee 100644
--- a/Documentation/devicetree/bindings/extcon/extcon-ptn5150.yaml
+++ b/Documentation/devicetree/bindings/extcon/extcon-ptn5150.yaml
@@ -45,6 +45,11 @@ properties:
   connector:
     $ref: /schemas/connector/usb-connector.yaml#
 
+  nxp,con-det-enable:
+    type: boolean
+    description:
+      Enable CON_DET output on pin 5.
+
 required:
   - compatible
   - interrupts
-- 
2.53.0

