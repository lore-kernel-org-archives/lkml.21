Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865980;
	b=Fyic3VwYLEDgjB9baTUgwn9myw7ax2VljATjaPJQLnNmQvk6b9Mfi6pRmlIB6bp3ruuW
	 mcFhdEpwfWm7QKzligrqStGCZcv7UDlPR8TbZ6eK60NDHmDwz633Gotxp508TOVkNga1Z
	 ZVBZPSZXpwcUQRvrUtL/8ShDsEpW7lO3J+XYQ+hnaApnidGsVB2UmfIStcHFSOclVYEwN
	 xpFIjivvWHstrvkkyg4XR6/1FiOpq9j9gIhq1BGWieBt/uZfJcmnDp0YOnm2IZgB/Y7PJ
	 A0Eln6Npue5H7Dy3Dv6gjPzFki6w/VBImzzdZqu5VbvD4tgrscvgCOfeeqm8FlibLRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865980;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=J0y4tYNs6qSmb54hIVwq3Vyo/fDFqx5WoKlNzxrSGg4=;
	b=0RnxhABtUUyW4OrnVg544Sjk5ezx7YLIkfNi4/pJIwUSDKrugbfc6XiT7pS7/VFCNOMQ
	 MRyAvKHevCVYohFbKVS6sz14YE4TNzXQfaY8SRDGZbPDyd31fy95TIM7wVz7mNCBbFiqt
	 6JR0uHel2YfKLZcKn2/v8shWJhs4/6Dpin5C8WHzSyiwDJlqkSfneMd0lROjwrwQTjw23
	 u0NmMKHq6owWxzaSwnINqqra9Zht8xEAzktAKOdzFE3nEMvaPDy2Jt5+MXPJdHyvFrYAX
	 JNK84a5KA6iVS0iRPnF2uAQ3oTPRzY/ho2YK+1bU3XpW+b6/cOc6vnUbxofnWdB6otA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fyaTOQqd;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25A0E606A333
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 15:12:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25A0E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fyaTOQqd
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b59bcb3301so132753a91.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:12:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797865979; x=1798470779; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J0y4tYNs6qSmb54hIVwq3Vyo/fDFqx5WoKlNzxrSGg4=;
        b=fyaTOQqdgOxxYYEk4r+WbHw9M4i5JrO/xDKi2Dy0EIa1pzyPriueHw8WqfdG+mamhB
         wXsI16ipa75m/FY4LM3hntvmv5jztdZOagwmcrYfyx6lBZtX6ufbeGvScbt3mtLbtnsC
         mTB0Su5rEQ7muRtvZGINmXAkvyfwX0uvv6BEJVOFtpQKKopRqVSDHuyTyxCvwWp07TTq
         ut8nnIz/LPlATArQh5lIoEmBkn4lTR3teX+pLFdmpw+ia3CLZu+ohMCADp/SpdfQgGp2
         mx3v7NByX68j04qk95WBlnGTB0BJE6UTv6WEi1z0krlEAxFMVolFjV8DnD+/wlmO5bm+
         8Frw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797865979; x=1798470779;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J0y4tYNs6qSmb54hIVwq3Vyo/fDFqx5WoKlNzxrSGg4=;
        b=y2BQZLFziveav4SLFg0cggZuCk2lacXa3bCtlexRtV0c+fFXqfwRXAvJOakT33bOD/
         yRuM518DUzUUVti3vjRqfGiagBMuBX7jPcKuU1ZeupTIopkqF5j2t1WmYFi4HMq7I9Jt
         ZHrt1/JdKyK0bpC2tR7G5zlnjVhQwzt/nMYW8eQxiKwafJM6pSkP5i3LqBDS3H8M76N2
         MYXY1VCDZQKnvoKfXtA9BKNCyArBdFa9RuOL0M2ca9E9S85ZutHxf4NudtJAa34b95qw
         0m81Ty8xoTvMYLC6IJXmLtJzqhVe55rcQw6S5jMancQGDwsZ+E332R3LiEix42Ct4SQ5
         Xmxg==
X-Forwarded-Encrypted: i=1; AL+hErGnuPKKFbupUurzFra6gDxs9plh9wSgG20/odkkdCJGLXz7knZZeLAEeHy0SZWfMRhvLvBajJQbxm1i9zo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEoTeWl0eY8/vdyHsmkSQ6nWBT4ZFHcHZ0xaRRmcmrIDoScmYfc
	0Y6ruHaK5aO4R+RYJ236c3cFOtTxvo5rTCXkF/Mmg6DTTpk9jvUTOeot
X-Gm-Gg: AZFdTZe6EZJu1MrgNHyFBiAybgW2tASwnCG3uG4Zh3Xa9WdyhIGqIYHm2/0w/ae32UZ
	Ca9Hm+AN8XT5iwnXiDzm3C/hDBny71um/fjWHN4gV5IB8FGldh9kER0jtGrFCCBJgn8aAfUf41P
	2ucoASc2qjz4O1zYYZIW4Wg3KF1c2lckRnboqqur4iRekzWFFaQgfISpYPezDKKrEPtHlgPR8vO
	Y74eba3hVkNztaj+AUg27mwkCA4djH9+K86WhUzaoaDjepEbl5AV1PIqEiBt/1iy46j4iLimpin
	K8Bh4QmogZo0qCqu2YxhDiyO4CnUU0pUHZyEtbCqaWAAGRRKDpH+dUk7cS8+ZhWwUEnR7obPRGX
	abG90ixHfQus7PaU03FeeLMVo3J7OQvCHLLtAECDmXtEmWgFFMfVG3FDUCPZPTSSky2Y/IT9VxW
	k2Nz8Oq1XOSvRr7Jvp37I11rnj/6KfmLCH4Kk4f8cgzyJnQcE43l4Ow6YNq7vHUDw8s4xHp5dew
	q0Zzhgp9y2oDWvX2/nEExHzM4xrRVWiVo9nv0GfxEw41Ci28I+fD0sd8myXT1WIGIJn0rwhUKAg
	0rN6EKngmYlom/Oj8a1FuNlt1BF1ATnA1hP5dCigjL4DeWaN/a6zGZWmoRJCGp31ZEnCDhGvsdC
	BdG+Yf5ReTMQOHegR8born0GZ49XNzl37zMu73qbJgWBWH7WR6d+YbzJ8szE6v5mn2XMz8NGccv
	ZxFJo=
X-Received: by 2002:a17:90a:1057:b0:3b8:70b2:456f with SMTP id 98e67ed59e1d1-3bbada0457emr122532a91.29.1797865979399;
        Mon, 21 Dec 2026 07:12:59 -0800 (PST)
Received: from arch.localdomain (ec2-43-198-225-241.ap-east-1.compute.amazonaws.com. [43.198.225.241])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6f38fab0sm7749447a91.1.2026.12.21.07.12.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:12:58 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v6 1/3] dt-bindings: vendor-prefixes: Add Meibeike
Date: Mon, 21 Dec 2026 23:12:45 +0800
Message-ID: <20261221151247.245950-2-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221151247.245950-1-jerrysteve1101@gmail.com>
References: <20261221151247.245950-1-jerrysteve1101@gmail.com>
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
Acked-by: Conor Dooley <conor.dooley@microchip.com>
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
