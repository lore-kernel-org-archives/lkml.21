Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114396;
	b=jP9q1VBVBoVrLwshJ/n5ovLOo3sZ8D+NhQj5XjZDDcEhQs2vMGwI8Bc8ivfcShxQgRx2
	 hcv3eSa5pdQblfBlePFIdLQlsgAe87Pj56QUdOc/EFrGHi/PWKaN/ydb+zPLfil4kTeKg
	 dkcjj2b1fQegr/fUBqKgQ7W1BLZq7D98OTB3ekHPr4e6hRLUXJJCz97IhSOfncjrlD6F6
	 2SNRRvOqYDuQtt8UGYkBPcrJoTg5va+Ho9gC4Wjabh5MGGx16x+hOeyDoGarrNBsT6gEN
	 cOQN4GFheouYxcVmqcCS9LyIWZxG9JXybitIC4Ipqtw7taWaCcUaD4Cfh5RsGhgkOcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pMgi277uk8dVtxGg4nAp43fVi0aLAxgVmn/U26QXK5I=;
	b=zvZ9yQkmqBnLBu4qbLSjLacoVdCppJFbDgrduJMyhV5XGy+aNJHdgAqdfsBs4CxJKI/5
	 Gsw2BTZKqvRl8Dx4EM2aSRefERh9Mkq053+VAGBQGQUjX8Ioo/goLAwXdcxwca3zpHNrz
	 N+zqTUcforj5CNYAqsMRmIFpUFxschBAtBGfcX3fzcOIsd1cg9bhRyI5SaBE1KKJYW5UU
	 t35C1BssLM3H4j/6WrFxIAK3QmXVpD/GI2dC6Vz/RjQQJgekFKCkI27PtWDQVXPUlzP6M
	 ItfOvY2WL8HqjTCyae308oxc+7x/A3DJCFnyFu3gFZ+9Kj0wunaOo8BWcjDDqy/nLyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ch+bEt9O;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02C3160A262A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 08:39:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02C3160A262A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ch+bEt9O
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a9be758734so7254603f8f.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 00:39:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796114394; x=1796719194; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pMgi277uk8dVtxGg4nAp43fVi0aLAxgVmn/U26QXK5I=;
        b=ch+bEt9OJyZpAJfnVlDPV4l1KR9hOIekVOfPZXxNnUzLfZFxONzMVI3I7qCaXBy/6I
         qSyeLG5OHsgLHR/gp8da8YqaCyVqBSOz2cOD1pHUg6BcuuRbQXpGG4/i/jmuhBZb+8wO
         wWM23kVhPIq6kPDZzn/uapQ4YhpmHZFQ+vO7vO0QuKljQYF3b04PQOAsZuU/2BSyKU1I
         Tz9QdVHSjF2tnqr1YIns+tFbRCtJgLkWGKiRElShyLhFG4JSaxj89lIh8Wct5jXseBDK
         PjStZER2dwNnqwvT2NrgJxBRnudaiJl8PBo7dPCrnorqlRjihT+sHmrUkG0QbRPCWvTy
         CiUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114394; x=1796719194;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pMgi277uk8dVtxGg4nAp43fVi0aLAxgVmn/U26QXK5I=;
        b=OcO38ki8GM/n4n8msBjfw+6xZ5iS4ERhYOmjakQcDgXffAkhETZX+a1Gs5615jKCLd
         l069YWQAzBuCZBs64vYO2NdKOS2IjHPYt7s3qIWIW1W2IepPU2bZOOKK5LgwezYIwp9d
         FAFgG0J3rAzI+/JC74n+2LH1E8UBXIzYorkSVkwdbcFMIRH4jHTD5VjK8l9v4+SJeM3j
         KaS1i3M7PSm+XAl/2uYxk6G2A9Cuq8dDPWgJQ7hnwfeB0XhPhW31jhIHkHmbkvT4+Cdi
         uCNxfjFcfAzddD3m46qBOPjIffYEY/Mffk8XdiZX8oRBdodI/X+B+ctDg6JhvEGZz5nU
         1bpw==
X-Forwarded-Encrypted: i=1; AL+hErFhEMHbDZrngYhlavS7rzGArvkUh2D7mZ/kX2DrtQklfEbST5vg1P/BUiv4eoqxjoefEdYL2Db9TDki8yE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/JhrIJ3CEZQvHKfhfe/Ad8zS8+bF4wroLtqYK1WwrXYDhQDIeK
	DBBINwx1F6Mo1o8FAKFKBrKbUx0qqk2fbw6CCLF3Qy4deQmLof+ZjKXA8Bl0RBuGuag=
X-Gm-Gg: AZFdTZclWcM3fwleZAMV3JlUeDm85A48KaUVlJmUR+v95dtf1GutBLkThdzvqzP0q6f
	Qry5RhAYHdzNeKIiwJV4qSVMtWTpI5IRnAVBVc3BTv8e0j5rYw+APTNko55SsfXa1OtC6CHnFhU
	lyKn2oGZwf+lPDA5snYPTe4Zy7olaaBnKOZtUBgnXTepNOrGTpEtJF3tm/UVj8pLvqwP9sI+QTE
	WdjbCdCfBOacCIN40ZgxKTtHy8QrVyiemsSUtLbV1EtrzJWQMPSmVsgYclk0wE3Itu8AesvZ3y9
	MryyCrmtu4R7zQMY91PG3Qsxw5ohJWSK4romI7V7mVKbA757XKON+ZBKKK7CWWo/XkNAT8VR1yZ
	AuE2EqE0m2tmbpySWRk2D5Xb2L7INTkQHbkNPSg930TeJNJBcYYxLTpVAQ6GeVKzYkQvLhj/Tm+
	I9gEeMOUt0UOY6abw9rAXgzeJZrzHUbLvOe2iAhgq298Qe13RG3Zbb/+y4Tfdo0LfAblSdHBFNG
	GaPnHcjEDHFJr0M7tcfS46vhrFHIamEYGSAbNNXX2cARq6syqIjB5FSuzZEotTmqVJhdOng9B9s
	qgCkJ/v9faQk0s+iKFkqAmTLtU89AQODeVdC4h3xYt4qFxYx0LFJXT4bdOFPkN216C3q0WMyefG
	JVQoZSI1hBzJBcVeGIuSHAkzgt/cutyl6i9TdT52KJElwOwOa6f6n+/3MwkyWvIgs9gjAAmo3js
	SCJQp+D9351rUCjwodkvX0Isa8PbhkqoHJi01WM3QC3iuxJ/v1pLAjfXKMyZLxzL9FvQ==
X-Received: by 2002:a05:6000:4b1e:b0:48c:7143:610c with SMTP id ffacd0b85a97d-4abb2910b8fmr67380398f8f.36.1796114394359;
        Tue, 01 Dec 2026 00:39:54 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-ad38-4172-429b-dcc3.ip6.access.telenet.be. [2a02:1810:b422:d400:ad38:4172:429b:dcc3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm55756220f8f.19.2026.12.01.00.39.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:39:54 -0800 (PST)
From: Arthur Heymans <arthur@aheymans.xyz>
To: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Solomon Peachy <pizza@shaftnet.org>,
	linux-kernel@vger.kernel.org,
	Arthur Heymans <arthur@aheymans.xyz>
Subject: [PATCH wireless-next v2 06/12] dt-bindings: vendor-prefixes: add XRadio
Date: Tue,  1 Dec 2026 09:39:42 +0100
Message-ID: <20261201083948.2283803-7-arthur@aheymans.xyz>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261201083948.2283803-1-arthur@aheymans.xyz>
References: <20261201083948.2283803-1-arthur@aheymans.xyz>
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

Add the vendor prefix for XRadio Wi-Fi chips.

Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93f1..8311091bdfaa 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1959,6 +1959,8 @@ patternProperties:
     description: Xilinx
   "^xnano,.*":
     description: Xnano
+  "^xradio,.*":
+    description: Guangzhou Xradio Technology Co., Ltd.
   "^xunlong,.*":
     description: Shenzhen Xunlong Software CO.,Limited
   "^xylon,.*":
-- 
2.56.0

