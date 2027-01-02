Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798864103;
	b=jnb0dD2S6kWxvKE527Bg3NGW+7sT1uSM+xJXIWilRkLwnhPrGCjVyfS1h9uZTI7BdaZZ
	 C2zQkpSNqT2yF1/P6Ks5WC8dzYffpAYez36UdGjawZE3A4+BxOXHWsr7h6Ah/wIvWRkLe
	 TrBHZHig2klSkY2Cmm0NcUbGmg6VwV5fM1we530DwNINULpdIK/ZDmONYt1zg2TDbuq/t
	 D72gmFJOcrc0cL7QTMozUNoxIholZgKgNOE6yaYu02U+T3x3a9PUlQDDOf0PFtkcgkB+N
	 hR6FKFPP1tL9+vouG1g1uemClIUAVANnHcuD8XUcc8Nx1wYDEl5mBooPA0OE6ttWmZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798864103;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/f6bAn6EuYwQ9ZuGDTmk2ZgsHCa0UWl6r1EjDDspc4M=;
	b=WVzqHFxvmdRR9mU1OV+x1l/mzNpGE9nEQ1w0xWJRUv+0Vue2IJW1/i9EKXdxFPNfBNQr
	 C69CjAZrUwFnekngFUGCMJTZXrJkN8SB/lTBPgquNs3FK7q2/GGxG5Y+fPgIxNQLHGVpE
	 fT3ycZocTxdjr9Tu1TO31Qgl77v6KOQRH64ATTYKUx6PiaS4KP4SNWTs10FbaVfkIHvpy
	 P2Tn7zw82BA9Z1urmdCJ6I0oymhDMMdRhBSgZA5qrnyoh68b6vxsVf6GbndcWyA+dp5Zh
	 A4hZuZ3k7WihPUqnYy1ntpdztgyqg+85zCGTNvBqCnPf+H35hL+9cgC3KGpoxsYNlIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=GnT0EvP7;
	arc=none smtp.remote-ip=162.62.57.210
Received: from out162-62-57-210.mail.qq.com (out162-62-57-210.mail.qq.com [162.62.57.210])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C77E606A686;
	Sat,  2 Jan 2027 04:28:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C77E606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=GnT0EvP7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798864098; bh=/f6bAn6EuYwQ9ZuGDTmk2ZgsHCa0UWl6r1EjDDspc4M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GnT0EvP7fgtoXqCagMWAopjDqC7HRzT9SmDJSeA/YxFDK4lYld1bWxLU8NgcWwljM
	 Y64zTaCHqsOBRhFc8Dv2j3luC2r+8IG2FnyBJv3qsdtFZ5ixHv0m46UJrHQiqzszA1
	 t2TBrrbu63lGyIgcnNxrnAtD1B5hTiH8qhMhZTXc=
Received: from feng-VMware-Virtual-Platform.localdomain ([171.88.96.234])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id 702A2CA2; Sat, 02 Jan 2027 12:28:02 +0800
X-QQ-mid: xmsmtpt1798864084tr9gywbqy
Message-ID: <tencent_96075C91BE972C23C01C8260AA4DEB59FC07@qq.com>
X-QQ-XMAILINFO: OYTBn1rNHH7tFI7v81hFqft9HVMoY+kZgdeBeGuUSKznG8xTgmbvkt9BmDKpX1
	 r9HHGX/4sK558Ux2bwXVBle7dUFgIFnmVcNiW8WtOs9lW2ZXdEOXEM7fldQXqGPCODlFF2pevmQy
	 v+EDWlz258MK7e5Ejx6RnyqZigH4wTHmZ/STuGikPn0Z9/SDoGGT8jW51iEJEq7S4PDEKGZ+urIs
	 JHkqcAC3ATGJ7mFYzkVTKP9joP2RTwbXkhiYDaZrh+no/6eb5I91ThItsby+xve99S1NNe/fANIE
	 8d0M/aiElM9z1m8ZlGvwoSq9XF5ksF13rD4dYt5pAJ8MKg9SKDMKxrqS8T06BFVGbUqiXRDSxOOY
	 DQSI8LMDEjfGmZ2igZTwSJ0NCkFwbRmOuONmduFZaDPuSEe+ktUBUN+TBY/FqT03Fd0hBzDeQTSR
	 Wp7uQ+GUNoByf1l3cut2bqJuXtBa/exn8aQITFianYfZH5cADS7LrK8oWykK9iLFZalcD2jBPNAp
	 YceGC5pVMrYgVj9ZNrG5HX1UWA2wOOpzFvKQ6coe1j8VA6Xr2LS9/Nbo6St9kymK0Zvivzsg3X8q
	 FCON5HyAniiZe5vPE4JtGNfPsKdJW2+6rtNQ5EzoWdnIzL1dhRtaL3smOwKTRIc9tW1zEGOQBB4a
	 HxizWyhl9AgPxZ/cQ95NAMns10svtzUnnQk0nGcxId+Z1iCII0JM11WUq1sfPN9qDFy066RCYYZO
	 ZhqD+cism6vBBtGsjOGCzv3y+tF9CcFa+iyJTw4PksszVztPAfTfJZakeThingEKR6ywPYmn9dxS
	 i9fOuI75gkERt4BsqBF7On1IS2gfRPk9nGbWeJrFkVJZ4vR0C0vOBuIXuJBpCNHrZ/kSnt6BbhcZ
	 gVyRn6djvYgWe+onQKlIu9PVjzQVnT7Sqf0jSX749PNNpqKzgjFsc+kvP12YLvztOyUYQb3BL4b4
	 kb9Byd8i1AI6MuZl569T4IG6ogPoN0BlBRncMYpG+izo4+/Rhc+XDqQ/y0kU4ek3YgiYf8HN+atS
	 HcHQH/AMinqP3q29EEKmvo5QGPz4HmFaUCLgon5IRt3PVx8kMERYHdq4PVhYIRVdXaSALheA==
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
From: HaiFeng Zhang <3168522529@qq.com>
To: Heiko Stuebner <heiko@sntech.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	HaiFeng Zhang <3168522529@qq.com>
Subject: [PATCH 2/3] dt-bindings: arm: rockchip: document Firefly AIO-3399C
Date: Sat,  2 Jan 2027 12:27:54 +0800
X-OQ-MSGID: <20270102042755.113414-2-3168522529@qq.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270102042755.113414-1-3168522529@qq.com>
References: <20270102042755.113414-1-3168522529@qq.com>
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

Add the compatible for the Firefly AIO-3399C board.

Signed-off-by: HaiFeng Zhang <3168522529@qq.com>
---
 Documentation/devicetree/bindings/arm/rockchip.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/rockchip.yaml b/Documentation/devicetree/bindings/arm/rockchip.yaml
index 687823e..889f5ce 100644
--- a/Documentation/devicetree/bindings/arm/rockchip.yaml
+++ b/Documentation/devicetree/bindings/arm/rockchip.yaml
@@ -178,6 +178,11 @@ properties:
           - const: firefly,firefly-rk3399
           - const: rockchip,rk3399
 
+      - description: Firefly AIO-3399C
+        items:
+          - const: firefly,aio-3399c
+          - const: rockchip,rk3399
+
       - description: Firefly ROC-RK3308-CC
         items:
           - const: firefly,roc-rk3308-cc
-- 
2.43.0

