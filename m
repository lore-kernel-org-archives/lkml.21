Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200261;
	b=k5eU34PawTb7QbNJ/ukiy67aeI/oXd5CFcdpSdZL25P/tTu61DHu8Mbt7Q4ISR7fkjre
	 IjQ5Drlw0Cp5YWfzow/RHzs4EaRtdXYvUfCSEH79quAzzA0/feZjbhli1mCgmZiEAup26
	 1t8tezRD2zTLN75j1EDVhnjNx7q7vTrRzhTMB3taiZJk/Lly9ii9vc7HDJWNqx66xv1U4
	 hscq3atqNxsEBj8l32bv36/j85YxChhxx1WmmrNgOu7pPbNpCSbDWcnDqWruW52yDMeWB
	 WKofPBy6GrdAc63HxfhPEUHBY7H14eN7hG0v4dXn30/S31y63RvQ6ZKKbHQ+8AA8WXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200261;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5gszBpIRSUaLeVeYa9wKqzdX2FBxljm5NfcmKVf/pYc=;
	b=gOMFcgOHXEr7srPp0oZ3x7Pm7rtJhVOWheYZ8l20565bwvKVG5dWsW4h/ithqz5wjeQw
	 6+Osx5V6/J2R0fi4f/Vxfb//13u9wtpVMHQkrYuWGFVEYBFV1Y7P4Kj9aSVaXOZn+5127
	 pzIrkkcDTu/0OPgzw1/06DdnBF/fCZZZRM/7mvEJ7KpfG0TFn0138d44d3ciPTaSIfr1l
	 gQkRBidAEgKK10LLYjY00FG42YDVOXHqTzNjmjGhknSKC271l4lMgVDSrVGmXI8/BrqvJ
	 Y5FG1TcgvnF7OnWqBXaf7J/geWu57q6sxNvQyj1KhkmruqFQ+/E0q3at/EugMD+5NrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bLz95JGa;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B094606A32E
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 08:31:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B094606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bLz95JGa
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so1973899a91.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 00:31:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796200261; x=1796805061; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5gszBpIRSUaLeVeYa9wKqzdX2FBxljm5NfcmKVf/pYc=;
        b=bLz95JGaqz1lvw3bm4oKsL8mVXjn+YXb6jfqcSnpQCR5J+D1xbCn+v0o37xqo/RNel
         LGOY3/vU2Y8RTH4651jFxvlY2EaYj+yRyo+1p/wpA7PgpRo8BB+ooC6A+OWLZ95Lu7LO
         PcN2oirjhsq0YbTgGP1bnqRf2oeleMP6DU4bY22Jt5oOqUye/1QDgdPiR17PiWo65eyS
         knFV29cERhFi7iXIaAbA2IEKvu/IjBEin656mE4Bc5tBleJBV+CeUHxsAsCR+vDYXuTv
         Apw4KkEesObEoUkW+CTppWoFV8UCZ2OQmUesBQ/RViEa1INU2YQ2ihPrypVHV/Jbb8zr
         eZIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796200261; x=1796805061;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5gszBpIRSUaLeVeYa9wKqzdX2FBxljm5NfcmKVf/pYc=;
        b=yNNjTRjBETkThpjbltNzZS3es1L7sTlJmwio4+8CrK8SBTQ7qVgGznXBIN69x6IpO3
         DI6u5VHl/iLE8yBB9GFFejycFRQlbf1LKIRPKdoWRBVFifHmwcGu18oK/YwaxHDHIEuH
         WPw1T8V72XwpgkCgcSsk3DO7VjtRUQ4+Ce2SspVfa4DFFWIXdq+1aFaaIQF2m+zSlqte
         YxcKuuHrN3wCnDza2L9/qjcGKryJwPhFSQNBPRJCdk0YqOAJCitZlTo0ufQZQXRFLDAc
         9RVP0XLG7XaP+zhd4FSpPfZXxZVsu0kSlBZ8oStgcGI+Ug5FyYo2Mc0QGH1SDNNFCOKE
         l/fQ==
X-Forwarded-Encrypted: i=1; AL+hErGSrstr3H3gOU+MWqPeyh33n1Dydvrc/L2ra/VKkPV42QASWYx27XAu9JBGfmK9+YxkBOJwpaKU3OIgxy0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9WE9Gvg/Pd13MeAp7h3B2xzYOh/pCFwKzHWt4CjAawzOZ6c/Sb
	RqFqWfLsXBcd+mbWoTZYfuZw+55bzx0Ki1Jk+gK65ZzyuBjdRb7lmYR/
X-Gm-Gg: AZFdTZf0dWjmcjo2T7Zkdhd51JAs9HQkZIiwZCEYFVYpCMZMgYry05dKpe1n9GVWkKT
	TpVDGSl8kxPphUGqp1XLBiJbMhLSp8KUV1YVQDThrOo4iGJ+ukA0bMNQhOG0VMyqNykAFjH3VnB
	C8dmH/A/7Nun3jqR3Duds9Ffjq4QnU9LSidOLAlFTGFEdAziiQrQsg+04WgJzovcL/EC66rL7Qk
	v1ck77xfrBmOHuK0ZA4rtzqQvaiD/q85GJq2Ck68F9uowN3ouglt+K8cRRGetLYXwvT5HaZYglv
	HC4+8rxk2Kx1vzTiw8ub+J4N9Kyqdl9+YobBalh2EQIigHBWfcfp+uZRXSryx608BiIgRX3gBVR
	xcIxnrFXdsyyc2aiw6iUulngjFlHOS119yH4CQnz4ZeACUY0k3wrXY9/Ff01yItR5owRL9jbniD
	XitTt8mQ3sLpJn0WDPKxJq/Mly5iLF2bttfu6bt9TA/j86LaJkT171RskmmJkRZS8YjntmuRyJs
	xyj03bgidNo7owQr086VfCg97Xf6cewQDUfg804RW0vqTz61V1c6eI4IrNFwRzQuBR1TPda2xJH
	oirYauaNNSa5LSbh224dJlTRm1QzxDq+lx/lYw==
X-Received: by 2002:a17:90b:2b50:b0:3b0:9a1b:b708 with SMTP id 98e67ed59e1d1-3b41c98245cmr39743851a91.62.1796200260703;
        Wed, 02 Dec 2026 00:31:00 -0800 (PST)
Received: from m3pro ([36.110.14.169])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5b59f520bsm2296822a91.15.2026.12.02.00.30.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 00:31:00 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Harry Bit <idleassetsd@gmail.com>
Subject: [PATCH v2 2/3] dt-bindings: arm: cpus: add Phytium FTC310 and FTC664
Date: Wed,  2 Dec 2026 16:30:45 +0800
Message-ID: <20261202083046.13304-3-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261202083046.13304-1-idleassetsd@gmail.com>
References: <20261202083046.13304-1-idleassetsd@gmail.com>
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

Document the CPU and PMU compatible strings for Phytium FTC310 and
FTC664 ARMv8 cores integrated in PE220x SoCs.

Based on original work by Chen Baozi <chenbaozi@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
---
 Documentation/devicetree/bindings/arm/cpus.yaml | 2 ++
 Documentation/devicetree/bindings/arm/pmu.yaml  | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/cpus.yaml b/Documentation/devicetree/bindings/arm/cpus.yaml
index 96136b70da..658da1fdc4 100644
--- a/Documentation/devicetree/bindings/arm/cpus.yaml
+++ b/Documentation/devicetree/bindings/arm/cpus.yaml
@@ -206,6 +206,8 @@ properties:
           - nvidia,tegra132-denver
           - nvidia,tegra186-denver
           - nvidia,tegra194-carmel
+          - phytium,ftc310
+          - phytium,ftc664
           - qcom,krait
           - qcom,kryo240
           - qcom,kryo250
diff --git a/Documentation/devicetree/bindings/arm/pmu.yaml b/Documentation/devicetree/bindings/arm/pmu.yaml
index f47baaefcd..49976c889f 100644
--- a/Documentation/devicetree/bindings/arm/pmu.yaml
+++ b/Documentation/devicetree/bindings/arm/pmu.yaml
@@ -79,6 +79,8 @@ properties:
           - cavium,thunder-pmu
           - nvidia,denver-pmu
           - nvidia,carmel-pmu
+          - phytium,ftc310-pmu
+          - phytium,ftc664-pmu
           - qcom,krait-pmu
           - qcom,scorpion-pmu
           - qcom,scorpion-mp-pmu
-- 
2.54.0
