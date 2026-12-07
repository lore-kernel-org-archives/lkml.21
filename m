Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681645;
	b=xmrvjZEuk7QhVCVqa6p8tqjrEQtpVqP3fTDuKLn0UL3snJU5CyVy58pCy8eBccuKu0YE
	 FZHwCY5ysRL97ClMhFV9Q2BVmXWSKbZA7VB2w+OnbJGM4OGdA+ACISOKkmpM3h1b2pHor
	 ZKmARvJR9rARgM1PmBHNlx6FiSjxvz4XNyEJW0aJ7fL7Ep+SR7C2L/o/rrR6gD4BAhBOz
	 WyfdG4bXsoxK6KyRhi4HzAod3TuyesuvvRv1QBBab/7uim7cJIEtbbJInNFR1Yxiueiq/
	 GDH52akeera1ub1ei0nJ4QpzgSFF9nJoAtFQqgbfnwU0wxF2QT7B4HnytQR1xUqstCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681645;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cDjPb91iCjm9BiVFeKH46lGjgKCwc/jzQZblhl+9u64=;
	b=ypHKtWPdZmdh4zNDcA1+HYsstVGUAC7qJpefyT+41INvIIp/04wYJThgI8vTMijlIM8d
	 v10wBh5S2gVDxv8qDKm7Y0Hz37rJ1PgOUSQIhmYjx9/1n6MCKp3yEeCkAQHhbWnMPl4ym
	 ojT2VDq10zcGBLN81FIGnVLj3r6zXuxzgJTlnEoJtLEA/DQVcFXV+tPnVMrTNjl1lfQ7O
	 yRN2SUJF5C4WNXnYsrbFJsPl04tSSWRCav7l5PXaHaPYWM03o+pz+apCBRM/kWmPN6GSQ
	 +FTl+d98Z5QUemBTWQIhFvHBqzxprT0MlfIiaauxW5D8e8OwY9e9UIev4VJybNuSJbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sRFFerfM;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1095E606A68B
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 22:14:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1095E606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sRFFerfM
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso1749611f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 14:14:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796681643; x=1797286443; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cDjPb91iCjm9BiVFeKH46lGjgKCwc/jzQZblhl+9u64=;
        b=sRFFerfMbeUEs3LgBdORw5M/y0GF2aChCl0jSKnLzZxF+WxTyChdqkakVBqE1sASHB
         T9wHFJhRYvLW68yPLd5wtpZ+RYt7aSO/2I8F4G5/m0dpLDs9N7Kc6olve7zP7uCOEBgW
         n4aF2l2r9UqYMBTLb65/Q4lfihXK87R1Xv0/KKyhLsc4H99LjAUyyzfhczXtMyFAWZQk
         IIZ7kWAZZH/LLhwTbe5uCA2/Z7iZIAqrGsI0Hoz1nds+a47DVuerY6S4771chizysTH7
         ONTS+IB8ehv3KmIuGVbMlbVUSx2JUGmyMVtrxDX3haiG4bujPix/tm4j/izk9OpErm9N
         /FqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681643; x=1797286443;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cDjPb91iCjm9BiVFeKH46lGjgKCwc/jzQZblhl+9u64=;
        b=ABphzzjQbBUGPDUklm53NnE84PP8rmzTuGYL1nBLJVI929BHYJItsREKReB+o8+QPY
         HqCufKRTUBkeiZLdPRUX9HlwLOP/ZLeXAtw7eO0gxVD9qZQboLL2YtLS720iv8J/6emj
         Zegg4yq6a8RbGHdUHNVvNue/myT7q8D35VGnJGSa0cA8fFIUV9rcpfUt+MqHG6PFRrlW
         fE5igNWs5NRrPEjm569b8/lwtSwApog21qW/PoknM0R2ApkDHGD2MmdTmu4StgJo1uka
         kdHvGKslzXol16aJnAmawYh/hrLUawgueN0JLvBYAFdTdLxR0RNRsNAX5fuUkQflHnF0
         9g3A==
X-Forwarded-Encrypted: i=1; AL+hErFhkLrBcp3YTTe8oyygU9js2TN/Y8Tevlt9sEKxJ2bXlec24u8Y0R4txeuqr614dYiBfrtva9En0uWoU2w=@vger.kernel.org
X-Gm-Message-State: AB4q+uFsOh/Ny13eV+sg2HRJvsm5wUG/k5tGacfNshuaLtB2LaE8kucq
	2o5utNtcPFFlC6+YLYxtPtbHhMnGVXLcLXUiCSnflQ4gxrGelD11vV6W
X-Gm-Gg: AZFdTZeVXfhbwHvwkIYHyvrFeBqHMXevoTcC8x2E5ugFayFxRBn5O2yAALCPb84xF9E
	q02u+wSjlWXVookTUp9Jqf/1ylLYm/ifj4bu+wR06W7qg0cuSVX3XPaZjehA9KtzDPuHwm77ypu
	g0i0AYSQWLNSCk9YBTEJaQQjYSMwxWJeOrxfuKvLerblqLewBC4zVZ4YQiSMhUCJYbsxe4TlIe8
	QG9cIhkph1bw4utBpDqCTpJ/xyCamxGFs37tjeVAAQafy7SERC74u3OC4mbvaiIBBzIUq3zhid3
	3hS1JJK5l461/cY8BBByfkxPyrdKCS7h1J5muwBapwtIBXa9Cup39YJS4v2KMo4cNADvQWL5JQU
	ACCvT8lXrXj7m0QxgYE/2K3AzCtuKcIfBfMTuo+VC/zUFUszMPuCNkBZEQ/LbktYtCxdRs/hugK
	Ql1Dll7nAtFzKwXnunHAjcqoIFBhYn9xbjmYt5C5lf1EA/J7Ov0CqhUPUA32ClqAcM1NfmlfaEc
	zz6JUyBINc/3NRPXAMgKaopqDJekVoF8BGwporzPYRZKkmpDPEKv2sVtr1qXnOvUpm/aXJzOUql
	nPlEp7bek7RQRYaSjj7HiXwOVnql3ukZdldpi1GhDA/bC5Ts
X-Received: by 2002:adf:e19a:0:b0:4bc:9b4e:62a0 with SMTP id ffacd0b85a97d-4d1ea4b2cbemr23263056f8f.32.1796681643235;
        Mon, 07 Dec 2026 14:14:03 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:969:aa02:c198:7d11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173e9514csm27191356f8f.43.2026.12.07.14.14.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:14:02 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: netdev@vger.kernel.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Jonas Gorski <jonas.gorski@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH net-next 1/4] dt-bindings: net: dsa: brcm,b53: Add reset-gpios
Date: Mon,  7 Dec 2026 23:13:49 +0100
Message-ID: <20261207221352.64396-2-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207221352.64396-1-wafgo01@gmail.com>
References: <20261207221352.64396-1-wafgo01@gmail.com>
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

Some boards wire the switch reset to a SoC GPIO, for example the
BCM53134 on ASUS RT-AX56U. Allow to describe it.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 Documentation/devicetree/bindings/net/dsa/brcm,b53.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/dsa/brcm,b53.yaml b/Documentation/devicetree/bindings/net/dsa/brcm,b53.yaml
index fbab3a1a8d3e..4526c7e5bdca 100644
--- a/Documentation/devicetree/bindings/net/dsa/brcm,b53.yaml
+++ b/Documentation/devicetree/bindings/net/dsa/brcm,b53.yaml
@@ -72,6 +72,10 @@ properties:
       which contains phy control registers
     $ref: /schemas/types.yaml#/definitions/phandle
 
+  reset-gpios:
+    description: GPIO to reset the switch
+    maxItems: 1
+
 required:
   - compatible
   - reg
-- 
2.56.1

