Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756787;
	b=s6XhCooQlNxlcXDuN47Bl9cYuY3yvDy6ywZSsNf7VF5uR/TVBwOWBf7nIfdKQwL45ufk
	 HfBpmdBcAPl2bHVQ8wNwGzwBX8iCSCtSnR1H9BoXicA/nzF2Jy9cpHY0UD1vVk2nzX21k
	 F5aGSfTWeszW1MUDN1bE4Hlg5H3kcIpz8fH7wYJTzyOXynG2iI3PEXXQlT+IW5Aaco93c
	 uyvukqj0o3dg9H93OOcHc3Vk0jwVJTlZ2k8mBYu8kmqq/DBalNRVf09H3wIiRVjaZjYhb
	 OFR2cgjZwC1A42oKGGnPoWNdykyBfW8QM8i3vVmlOp0C5fcGj7G6Qs8ZY5+91dvKPxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756787;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=EpjMqvWWkBmpGFoRRGf7q6zd4CL1e9r9KZonqwmx6YY=;
	b=ZIBYMucRthTTbuWbdwD9rSjENnxA51tEs5+19+h+APRXIarYS39IRpkjE7XUMCridEGk
	 G6zrgpo0nQ2omxY6iAS8SXd+Ds6tEbNTe7GtiBoeHV8fTK3nb8xLmdNni+w+SYWRYGFHU
	 FC3y4p6K6GN3QaQLkxtIQm024OqaPt0OtMc2tkQw9qjOltgXp0L/XhXhBngcJxqL06We/
	 0XGe20YpvejzvUxF2v+/VPiba9hSSMZLWSvvR3q25dq2EHUtk2kxp7pmVrwVmJHbnezoM
	 r8veq9OEHLQdBQTF/YJpNBaqqu4apEV1D7O3mxGtRUX4tOM7g7HUMmw87Dw8YzNxA7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="Drep/K59";
	arc=none smtp.remote-ip=91.218.175.6
Received: from mta0.migadu.com (out-6.mta0.migadu.com [91.218.175.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E9FE606A6AD
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 19:06:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E9FE606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Drep/K59
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=5cpYTLVZcVZtTvUU2NR/mm6PnurV/1MNJm8KPm8qnho=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796756785; v=1; x=1797361585;
 b=Drep/K59BmpguxNP3SRW2Xw1NqwAuKZh9sPW3kTTKeVGfPh8AwQbUSWzW0gzUTkRImK2mhAi
 wH9nwIdbuwO2uqXniZxF4cPjToKO33f/BCD5ypzIkoNLP2rzcy7yge0ZXWCJgH1Geqeq7Q1Mg8z
 xla800ZUleYvUR2EghsTk1uU=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 4a8b19674ad7e1f1;
	Tue, 08 Dec 2026 19:06:25 +0000
X-Mizu-Trace-ID: 4a8b19674ad7e1f1
X-Migadu-Flow: FLOW_OUT
From: Ze Huang <huang.ze@linux.dev>
Date: Wed, 09 Dec 2026 03:05:35 +0800
Subject: [PATCH 1/4] dt-bindings: pinctrl: canaan,k230: Describe the APB
 clock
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
Message-Id: <20261209-zehuang-k230-b4-pinctrl-iomux-clk-v1-1-1412e6c93649@linux.dev>
References: <20261209-zehuang-k230-b4-pinctrl-iomux-clk-v1-0-1412e6c93649@linux.dev>
In-Reply-To: <20261209-zehuang-k230-b4-pinctrl-iomux-clk-v1-0-1412e6c93649@linux.dev>
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Ze Huang <18771902331@163.com>, 
 Conor Dooley <conor@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
 Ze Huang <huang.ze@linux.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796756753; l=1202;
 i=huang.ze@linux.dev; s=20260704; h=from:subject:message-id;
 bh=5cpYTLVZcVZtTvUU2NR/mm6PnurV/1MNJm8KPm8qnho=;
 b=EpP3gInF0mYgs+yvckXwQD+0vQrbwR9UUbTK8ijMuJCxm/NfPkaC9kLzr7lalhG7f5PTw5pgK
 8x3fp1VbKCwD3xVckGcAGMXnFBf6+5SLSHrrPmTrUxyWXQgx2nRpvVD
X-Developer-Key: i=huang.ze@linux.dev; a=ed25519;
 pk=pSsISLZF2ubEjJRmslsa6Ps4W3yAuPY7yaircQTlQQU=

Describe the clock used to access the IOMUX registers. Leave it
optional to allow existing DTBs without a clock specifier.

Signed-off-by: Ze Huang <huang.ze@linux.dev>
---
 Documentation/devicetree/bindings/pinctrl/canaan,k230-pinctrl.yaml | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/Documentation/devicetree/bindings/pinctrl/canaan,k230-pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/canaan,k230-pinctrl.yaml
index 0b462eb6dfe1..e7b7cdd3d872 100644
--- a/Documentation/devicetree/bindings/pinctrl/canaan,k230-pinctrl.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/canaan,k230-pinctrl.yaml
@@ -21,6 +21,10 @@ properties:
   reg:
     maxItems: 1
 
+  clocks:
+    description: APB clock for the IOMUX registers.
+    maxItems: 1
+
 patternProperties:
   '-pins$':
     type: object
@@ -108,9 +112,12 @@ additionalProperties: false
 
 examples:
   - |
+    #include <dt-bindings/clock/canaan,k230-clk.h>
+
     pinctrl@91105000 {
         compatible = "canaan,k230-pinctrl";
         reg = <0x91105000 0x100>;
+        clocks = <&sysclk K230_SYSCTL_IOMUX_APB_GATE>;
 
         uart2-pins {
             uart2-pins-cfg {

-- 
2.56.1

