Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797677427;
	b=C0jGQqxmyhB0tL/LHqlQjpuzi+nGVjHFq5AVD3e5HoAXTlw+IfiIVXkP777kV0Ey6adb
	 ctfARfU2UYuXwfCctIULZ/G53ZDuuSX16Ia1S8RhjLiAL3KDuKvqLjMzSxF/748TajOen
	 lurbs5Dqc1rfIeI7gChWvp7RxDIyx0rdaPhQYO3i+RAvBIRrA10tIvp9KGH6S0p9joVOF
	 YzzaA6HBXH7OPEmlPLjqWMyfzUT+HlOL+qRnOBwnD++QZoOf+FRvyO6L6wV3UjMX6dZAx
	 uUh1a7/YVMlUy34NobthHj3oKI6jYs/OVNgvrK8jOBZa5+heRxfscWVDAfPMLT7CGng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797677427;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=k9xMiUye6fzKU4uHsQ0GQihYKM217ue5O7NpKsF+Vl0=;
	b=s5AweKpX/jDahYHi9FmjU6JZImlR7UlhPV5/wdW+VtWjyEo6wSJ3w2s5+vQ77BFgheqT
	 POjItt4CtMSc485Z+KrjopcjAn5anJ/c/q83rjbh2V1b4Bu4QJGq8rB8bv4MWSKsYHQbh
	 7JUIkYLuU4MDWyj9N5lkk2S0mGav+phYlgTAdeErTAD5k9IyrCM78htztaDPK6SjieM9P
	 7iqSW8e1b7E+0QkcMHZ+4F1ST4MtTDn9j0pVC6oa9sfg87GtWoN+LrKJHgwmVhtY7Zql0
	 +WTaoXgC0JD7iYb+/LwvU5Is7ZsDtuBtpuZm+EITYoh916M2gTFMm2Wxk8EncY/gi3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DCWO4vA4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5833E606A333;
	Sat, 19 Dec 2026 10:50:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DCWO4vA4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797677426;
	b=alrheDZUFxfw02YiAlhVmp1LYtcu7xcirG098VJPH9VeLfRBSWzvjVA8uthrkmlavVMQ
	 vH8XgcuOSZ2I8M6rF012bcY3cF6hfzNKwFq6I8zQ6EY7CDDJ2nTj5dJGMh6Wb/94Zg5CQ
	 SUFa1ji/pwmb/BMFnf/m8EOcqSex3su4ZQ01/AxmoU8K9vPWR7LeCs2qbe5cT2jsL5PpP
	 B0I+ZFRcAlC1ChE9HSqPgwT2M6aeuNZ9KPsYsvHv3v5gNtv4hjdkvNX7lZz1KVrcoyLz+
	 /AzthB0LatJwcP0zdWkuIPwl2CrZ6ZSIGwlkFOANpsAi9g8mQIkS8QF28rE6l7eT/dA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797677426;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=k9xMiUye6fzKU4uHsQ0GQihYKM217ue5O7NpKsF+Vl0=;
	b=A5NctVN/IINJGw1OhJxbyvXsonJ6rRxShE+tQhrLgKKL60tecvvh8lubaH+fRsjERAVR
	 gFFDJgSepOIIzxOKjhdrqAY2U/Y6oZjS5xki0nZc9k7ft4f8jpPfHWtkI6KBxOXknetL4
	 a19GJ2RVxMTHp3gBkri6PpM0QxW+cQuUquLZNS1kYWBOoZtg5voa8+tXk6B/1FHnLK1wb
	 kkBuyg2sOw7MEZ+CjZc1z9qwfA53goscCMWr4kVBYqIc9qSqCp/qaaKmTK/lyeqo67IOi
	 tj7KNdSWhORZfJ5lXXTnICRP5+dSs7y17lKCjx7FLfCNgo4kdEs/0Wl78B8NMHf0ICA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4EC271F000DA;
	Sat, 19 Dec 2026 10:50:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797677426;
	bh=k9xMiUye6fzKU4uHsQ0GQihYKM217ue5O7NpKsF+Vl0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=DCWO4vA4KRFn+PZf44UT/UTjXT67GQ7std7yghPu36SxcHcMMEPIOcT2eRMERqGWt
	 zHa0ZRJzKvQQx0gpuf2R0PsprOoZq98/VQSVl/pZc2Z92k7gRFhb1KtJ5XPFD269+k
	 +Z6lfHkUm5qCaF/CQZFAmgkAj8Ajb8zO3F5oyO6tafkQHwG4Vwvy1wSXDd2bEPadya
	 WwJ359o4yik7rTqAraXudvyMyTlmLJk0LJEPQe9JoS6XMgcs86PNeoF71SYvbjqAPu
	 2Aa3nRxWP4L8MwxyrZAMb3DaF5oIU6GRg16Z8lK2jvDGVQmc8R3stc7Ndyx3yeRqPv
	 4Rrf1Wmb6o1WA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CB7705581D;
	Sat, 19 Dec 2026 10:50:25 +0000 (UTC)
From: Mayank Raut via B4 Relay <devnull+msingh2127.gmail.com@kernel.org>
Date: Sat, 19 Dec 2026 10:50:07 +0000
Subject: [PATCH 1/2] dt-bindings: interrupt-controller:
 amlogic,meson-gpio-intc: Add SC2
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
Message-Id: <20261219-sc2-irqchip-v1-1-597cbd5e5f05@gmail.com>
References: <20261219-sc2-irqchip-v1-0-597cbd5e5f05@gmail.com>
In-Reply-To: <20261219-sc2-irqchip-v1-0-597cbd5e5f05@gmail.com>
To: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Heiner Kallweit <hkallweit1@gmail.com>, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797677426; l=1049;
 i=msingh2127@gmail.com; s=20261216; h=from:subject:message-id;
 bh=EvdLo5vcDF87uKgWz7NhNXsyu7nZDiPXbOLeQhhKqgY=;
 b=0shOAHEiYXw8GgDzZIA0h/AJu2K47HE7XpwXyj7a5xVckW/Uu8HeLy4G+Lr+aKxCwTE2DUOZC
 tKRT5OICi5vADYsNts2KUBJVR4MRonuwHN643wExyXH0qnOKE98TDSB
X-Developer-Key: i=msingh2127@gmail.com; a=ed25519;
 pk=ovdfAebwOSneWpC4XMCc7d3WfD6+yQ/WxX4HXjHzoWc=
X-Endpoint-Received: by B4 Relay for msingh2127@gmail.com/20261216 with
 auth_id=1898
X-Original-From: Mayank Raut <msingh2127@gmail.com>
Reply-To: msingh2127@gmail.com
Content-Transfer-Encoding: 7bit

From: Mayank Raut <msingh2127@gmail.com>

Add a compatible for the GPIO interrupt controller of the Amlogic SC2
(S905X4) SoC. It is S4-like with 87 GPIO lines.

Signed-off-by: Mayank Raut <msingh2127@gmail.com>
---
 .../bindings/interrupt-controller/amlogic,meson-gpio-intc.yaml           | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/interrupt-controller/amlogic,meson-gpio-intc.yaml b/Documentation/devicetree/bindings/interrupt-controller/amlogic,meson-gpio-intc.yaml
index d26671913e89..744fed16ba92 100644
--- a/Documentation/devicetree/bindings/interrupt-controller/amlogic,meson-gpio-intc.yaml
+++ b/Documentation/devicetree/bindings/interrupt-controller/amlogic,meson-gpio-intc.yaml
@@ -35,6 +35,7 @@ properties:
               - amlogic,meson-sm1-gpio-intc
               - amlogic,meson-a1-gpio-intc
               - amlogic,meson-s4-gpio-intc
+              - amlogic,meson-sc2-gpio-intc
               - amlogic,a4-gpio-intc
               - amlogic,a4-gpio-ao-intc
               - amlogic,a5-gpio-intc

-- 
2.43.0


