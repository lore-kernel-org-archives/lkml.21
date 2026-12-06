Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796528759;
	b=mfLACKfebyND0XYmgjBUYaFS+EUxiirQvsRwscMSSPwRm7zByp63Y+u7qMQI4cVLuK2J
	 ajt4WyICBJb9v72/k28CPh+Ad07jc4KvDhwQ0eNjXmgeA0blpbjy7BpwXZQtwXW8fwF1b
	 B/LbptXsZf+e568209GwyQ12W9phXGedwB0zHrznOHeVjB5AocKb8NMxxIOeTdJuB8Usc
	 o3V2jqrOKtCnNIQROKzjFG+DWKsgOcsXgvpvxAkf925Cj5/awsS+PZK0/uyFq1S0Scbnr
	 pijQbKNYcbrnr1Fv6a3wU/UKlFpkoIimAVt/0R9ol71uK7pqE/XP/3WVtf2itWXFvsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796528759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=saoAUUQpHLp+SCffssH7s5XmY+AeM9OWdZEDD47sKUg=;
	b=BxToSfkWjFjUPwuuqXw5P9G5w1zLFfxUZpQ5pc92Nd4UKjKNgKbZNnOT4mVJsh5va0wM
	 Ti01TLUzGO6Q7mUAh4A0PZIraXq68yacQ0guiR8/aYvlWz+bf+TGKSOmGNmP1jgZhzU5i
	 wckyzpaWGa+zSlIZj6FGTiOJHbSEdPYS2LCmn4Yrv/hdnT1l5bbzM8f2FG09C/DmkoGPf
	 pbtnFXVQuJSmunLAT0XGuPUeZKqsIZ/nD8UpGfvDmA+7ctTs2cFxRPhmaMYyIFkZdvQJn
	 wEokTcldaPlS3KrqppeUAsFwO3IYcO0sdQ35o939ivb2WUxe/oHBLAud0ltk09Ohn6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZI1TsuhA;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47DF8606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 03:45:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47DF8606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZI1TsuhA
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5e3f5d4b7so300573c88.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 19:45:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796528758; x=1797133558; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=saoAUUQpHLp+SCffssH7s5XmY+AeM9OWdZEDD47sKUg=;
        b=ZI1TsuhAcN80TNJENnDcuKKgskmVy5URHiCbj4KqM79Z1Opocfg4pZUutQVt6NWDxD
         VaNH4BSJWQbsfulYT6CZw1Kq8IDCO9Kfw996ZAr5C5B4YqNApMn1XnuJ82aAmUko8zUa
         fmwBQA984qs4FGIy4t2VUWqZIYoV3pkc38i7qF2r1gev+6czTJ+SZJTD36FQvauPURgZ
         ZeYXgfGcYXSCZENervAsYOZ0i5bIN2ecai+9NSGkLNBd2QKKZi3NGj9BiyzKRUaHUgLQ
         bIp3HDOvLSWzBQEKQwQICw4VWTKsN5ly6q0p/motsEA97kLO6QmLz+bd+7lof07TPdvB
         IG1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796528758; x=1797133558;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=saoAUUQpHLp+SCffssH7s5XmY+AeM9OWdZEDD47sKUg=;
        b=scOxI+Do2dzPal+8j1DISQ1obG2LyWelvf1cnDmmu6VCmUbIT4TjT9C4NBGFsxiupu
         0MldpDnk/ln1Jjygml9wZsl2wWiUvAS8Wmdy30NEsAKFfrFtMtHwNWTVjMkwVUSschFY
         f6/L7yIgaay/oSGD/6GktafL0lNMhbDy6wcP/Ho4Vq9N0cIZFu00Iw8XKOYQA02y+dEz
         0RDKIyohUhpnjutjvADlRGXWxBlwBkBp8uTlPK89d4Ea/FCFerJ3rwkPTKp+VA6D9eCF
         W1pZWwjxvdVKJ1pk8Ulhghws97GeNk3/DWlMLksQhXStXx8m8x06k5vNkeNI5KL/TrDo
         3z9g==
X-Forwarded-Encrypted: i=1; AL+hErEt31lr02Qfy1Opdz0XJ2m1t1yJ644ril41gFBtTbNyXz4I7YrBdulmX7apAuiaB5SAUpSKCDTDHZGNtxo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8iJ/Kt/eHe2sQLfA6reZbbJiddNyHHJ3ne/PP1oAOmwPPkJ0gk
	dpIOy5lxPL/JD672PBta2Iyask6RB4dE1t9HhQhyWgFZ2bg1eqRNPSTP
X-Gm-Gg: AZFdTZe79PK+peGbKMvCTpvxR1SjFj0wAzr7+w2QlGR++TxsGeej+GsPt9+R+iBes91
	6MesVFuBHlWFyLF2OPFKAZ243zV4PIPRrkNJHsl3h7QmtNMmzTnqZToKY0IHnuc9jEDazJpvEsT
	+kHeczmEJrMH2NCaWlBckUfvmj9YsjgnDGiai/E+Wo+eNiKa3llKQiPyBUOpvBtH8lud98PnONW
	VD/ubLyCz0rAvRHfvBwAgVMHSigvorDwdRQEHS9wTAbuDpP9vduUfWPxCT2/LX/qJpVGU44oH/F
	BAqeFYz+3Gjm5hLyNaRCnAg3XJmRENILyVzIVPNTITa0dobsk8QsIFfKCmW9a0OkZXdMT1kWOhM
	vnkHCLnbJCZ3NFbE3eQnPRrFSEFQjooGDZyzqkJcJrao3jbq5eHCE2ePh97bFoXLlNMvbnhtqaJ
	fjXTD6bYCL0uq2hHxRU2tM3ZmPMlF1Ye+3ymRO31IYsrYEz5Om0FqlH7bbzxsTgunLSt7G2jz6g
	FAHwNG5gDQ9JDHQLI7q+4rkM8TOoGcWclfapf/KH/XNtC+qLpL8fHknEDh7r+Ddf8XvRzMDvi83
	CD3j49Cvme6fX11BmKcOrcJKASLQzQOyrBZaqpw=
X-Received: by 2002:a05:701b:420b:20b0:1b2:5ecf:9bd1 with SMTP id a92af1059eb24-1b5ced721e3mr8730954c88.7.1796528757849;
        Sat, 05 Dec 2026 19:45:57 -0800 (PST)
Received: from arch.localdomain ([152.175.35.65])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d64706d3sm21586625c88.13.2026.12.05.19.45.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 19:45:57 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH v2 1/3] dt-bindings: vendor-prefixes: Add Meibeike
Date: Sun,  6 Dec 2026 11:45:43 +0800
Message-ID: <20261206034545.183825-2-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206034545.183825-1-jerrysteve1101@gmail.com>
References: <20261206034545.183825-1-jerrysteve1101@gmail.com>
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

Add the "meibeike" vendor prefix for Shenzhen Meibeike Technology
Co., Ltd., a company that develops and trades electronic, smart home
and cloud computing hardware and software.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 20a3b24319c4..c27ebf581947 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1069,6 +1069,8 @@ patternProperties:
     description: Medion AG
   "^megachips,.*":
     description: MegaChips
+  "^meibeike,.*":
+    description: Shenzhen Meibeike Technology Co., Ltd.
   "^mele,.*":
     description: Shenzhen MeLE Digital Technology Ltd.
   "^melexis,.*":
