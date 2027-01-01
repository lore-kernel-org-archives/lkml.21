Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798818108;
	b=Xs2/40yf+gjChDnuNxIA0c7b/3s4GiRTXm1mxirAZXvr9PVK/uiapV2I+a5V/9qnHxzT
	 KGIkmtCXXbxvm6lafWRV1INrHkrJ7KqMEpAR29/oTv2bgvd3GsX48BKrBANTZDRPU+o8H
	 Md4O5of6Q5U+fFFyjaH/9DGHuh/N+5nR5x0YJojpSGt1RXzgQQakIt6rG7sh6SQTtRZyr
	 A58XNbPri4eVM0ZlZcVeQ0nQ7nZ3afDHxMbLofaLUoRbZLIMg9oaw34xscb6aBDquHOYo
	 Tz030lzY3JqxCnXJDTD4WYsfQbbw5SDKS/b+HDwLodywoDQBDPqGKlSR3XCBlsNW3uA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798818108;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=EJs8K1uG6NWSZCRL412sFEQPlKsohRMSUhfaXp2FIwY=;
	b=cI0fr3XYcaVn1mP/CTVrgx2Im9JsYHsUmI0XmbiNuIAiZ8jeWvtEKBXepSqCHhzJJxEK
	 q8e3MaxL6AQmj0OLK+t35s13X6ebieBfcsAlAaCeepPQTLmlHWgM1cKmwplPWaMz1avxx
	 +9vmMHKvnOH8c/4YdCorOK6JLCIR2opM7RNaoaRs17hpO8xyM+XvsT23S88jo7KwHE/dd
	 fRpjlhG7J1JqlmGEJQvNPIvy8U6J3uG8v2pZPpt+hoOOvM8BcuXEBiFIxRmGOPeISGXPy
	 Q+mziXY906HYg7Jx0gkYYSeKzYLg0grJtH2cyKQgi7qXx5DMCcF0mP/xr8PxK+L908Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d3qVaLXI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D24AF606A31F;
	Fri,  1 Jan 2027 15:41:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d3qVaLXI
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798818108;
	b=MzuPWUOX9AfiO9Zwek3Lp/WW8pj87UJDuWL0iun7nQ+sRZDpSJR1VueEj+mkWL8RgUMh
	 NIxYKfATer5zCkVCnUyaHYiDKKYSqipqEzMHmWZJKRH37ekO+lRuk0zL1JdSylcDLatfP
	 uJ3KlDtRauKrL04o7l0XEo6BLert3l3UdB3oAVONyVqbtTCoxK9LJBQ5WaEks6dkE/kZU
	 AAms90WsTpOMJ2q5v4+AAhSY3ODmJPNekRr4R4Fxy3MMYnbZnTFeNnErDaWh+HPT1TGHs
	 DwhYMSrNuoa7omA3/lZTOkO9tSCiFk5gpxIJcXeTKznASxqrD5IkKRojlMsRCMM1aqw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798818108;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=EJs8K1uG6NWSZCRL412sFEQPlKsohRMSUhfaXp2FIwY=;
	b=r/KleBMVUuG8yroEbMgfcPKnbFBiHYWGwwHpABxivIPyx1jtMmUQNNMTQhFyH0gb7Xe7
	 riWNDyN29MqUDbT3L+Ol+BVf+iKyGeaZdJXmaR7OB33lDDGZ/RcK1r2/jbWop5xT9Reot
	 Fb/7TYLB+4S36Z/atCGalam1gaZ+9egAPalcp34n0w8LZ7GiLlJtjJDhUwZyjMys9g5MO
	 m2WIXwJVYRIlHLycOB055ZOh17frXE4out57byXUqXs/OMmCJ24bFJ7O9QqXxOun/L7+i
	 5ENEhZrnivAOrNR/j1nR45xrUhJIOTYR9lGo0Zu5NlEZ+bw71EfRIKj/PERONaM8MnA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C92BE1F000C4;
	Fri,  1 Jan 2027 15:41:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798818108;
	bh=EJs8K1uG6NWSZCRL412sFEQPlKsohRMSUhfaXp2FIwY=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=d3qVaLXI6h7kJ2Pn7xCWx9SDzgdnS2ll5Y027aKPwj4sf8G+HljqgArUKZy9nkV2r
	 YNgd0nMody3u7GBwvoYh5WuNQF8nJj6kuzBXQyJQ6KERPfwz9MCtythuEl1agH623Y
	 MUKRIceoK/rdruoS8oH6ga3ZsERLsLN1zVvnk1xZeIddQYBPByZ/cTGTGJAL1Ol12x
	 6gH9EAi7xCsKnXOd8ih72n9289ypOXg3lmSdYlFPKdOAPC/jK6EdU1dqy6SHrcDSwk
	 PEc2hvyapVPzHcLOvWF0rG1eI1d1plnuF91zvQXGVkR38opDC6PrVWQLEmheLFwhSG
	 /3gwP1BbjR4ig==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 26749550CB;
	Fri,  1 Jan 2027 15:41:47 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Fri, 01 Jan 2027 23:41:45 +0800
Subject: [PATCH] riscv: dts: spacemit: k3: Fix the GPIO register range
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
Message-Id: <20270101-spacemit-k3-gpio-reg-v1-1-cf20c53e24c0@iscas.ac.cn>
X-B4-Tracking: v=1; b=H4sIADjJN2sC/x3MTQqAIBBA4avErBtQ+6OuEi3EJhsiE40IxLsnL
 b/FewkiBaYIU5Ug0MORL1cg6wrMrp0l5LUYlFCDkEJi9NrQyTceDVrPFway2HZakhHdqsYeSuo
 Dbfz+23nJ+QOFvkU5ZgAAAA==
X-Change-ID: 20270101-spacemit-k3-gpio-reg-45a1ec05d296
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Yixun Lan <dlan@kernel.org>, 
 Troy Mitchell <troy.mitchell@linux.spacemit.com>
Cc: Han Gao <rabenda.cn@gmail.com>, devicetree@vger.kernel.org, 
 linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, 
 linux-kernel@vger.kernel.org, Han Gao <gaohan@iscas.ac.cn>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798818105; l=1382;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=tEcHp7HFr1KXC2iClM46kalJvfeWBP1ElyJ+HHNv09Q=;
 b=2nsJAriAGmuXub3DrPHmiDgf/6LsQuhuqXWp26mje3EhdB6KZkeu3kIxbCeMT/71WBkhcuzrz
 1C6/s6h8vc0AhntxsackdclzhBWwOwQYGU5+RhS2+edZEt7Mm3MQeky
X-Developer-Key: i=gaohan@iscas.ac.cn; a=ed25519;
 pk=J8WHEK3filS86QaCaIHDGafqhxKyQ4K7+vFgRirTIiY=
X-Endpoint-Received: by B4 Relay for gaohan@iscas.ac.cn/20261021 with
 auth_id=1262
X-Original-From: Han Gao <gaohan@iscas.ac.cn>
Reply-To: gaohan@iscas.ac.cn
Content-Transfer-Encoding: 7bit

From: Han Gao <gaohan@iscas.ac.cn>

The GPIO controller occupies 0x800 bytes, but reg covers only 0x100 and
leaves out bank 3 at offset 0x100.

Fixes: 20b779268642 ("riscv: dts: spacemit: k3: add GPIO support")
Link: https://github.com/spacemit-com/docs-chip/blob/ac1d1b2c32f9aa82131684c261f76d834a5ca408/en/key_stone/k3/k3_docs/k3_usermanual/06_address_map.md#L96-L97
Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
Boot-tested on K3 CoM260 IFX and Pico-ITX.

K1 fix: https://lore.kernel.org/r/20261219-fix-k1-gpio-reg-9addt5p1-v1-1-26595e1fa49a@gmail.com
---
 arch/riscv/boot/dts/spacemit/k3.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/riscv/boot/dts/spacemit/k3.dtsi b/arch/riscv/boot/dts/spacemit/k3.dtsi
index e89d2cc5ca8cc28a77e0024ea24bcc536e6a3188..596530ade346a78a68c861a5c37e235f6a16fb68 100644
--- a/arch/riscv/boot/dts/spacemit/k3.dtsi
+++ b/arch/riscv/boot/dts/spacemit/k3.dtsi
@@ -910,7 +910,7 @@ i2c6: i2c@d4018800 {
 
 		gpio: gpio@d4019000 {
 			compatible = "spacemit,k3-gpio";
-			reg = <0x0 0xd4019000 0x0 0x100>;
+			reg = <0x0 0xd4019000 0x0 0x800>;
 			clocks = <&syscon_apbc CLK_APBC_GPIO>,
 				 <&syscon_apbc CLK_APBC_GPIO_BUS>;
 			clock-names = "core", "bus";

---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20270101-spacemit-k3-gpio-reg-45a1ec05d296

Best regards,
-- 
Han Gao <gaohan@iscas.ac.cn>


