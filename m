Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796570149;
	b=iK4n2WVNHvuo8WbEmFigMIQ9vT3Qkr+O2qtnTor2I1yASS/rlw3Nx5+sKSvahUmdzZJB
	 4MsWn6Upo29mV3/AiSvC/jkooxKxFve1ODhrp6XQsZoATdFHDtXWl7ltAp5WDIrAbRrJp
	 uUJAsdAzl4PV42usLmmNLryQHLG67hlbPb5Pt5WFmISPl3bC5RaiusCASn03e12pLf548
	 cJqN3I2XPpxuAcBP84yZYekLuYz/4NmbYjwsp5RjM7iwEnCQzr4zMJj+nQHj4aihXYZ5T
	 clwiBpy6U1GHaVVLhbflFHQy0PM8k4cLvbCTxAfCb60Mw2LYDqE6+IJf7G5AB504buw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796570149;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HrkkS+1iBV5dpRkVmrcH6dYRjPHHI/E6R6W7zKci9rg=;
	b=MwqCgC1xrm9nbgOPBO4L61ybE3LwijjEo3c86x31ygtIlhRDv86/n1STV/XGvM4eblim
	 pyJlw68LOnnwKCCCuqfzKD3RctLed613tvitrjpLk0M2KVX6N6AG023gqkxEDXh3NauyW
	 Kjw96OFFi1ONeBPPFkqGyFCJawb6buKNPgizi+2r2EGW9zi0wDrKzMMIyX0lUXQt2ilSB
	 fvxQGO8LqChs4AX5S8SbRl6x8v42vJ+Rm5K7E1sz5YkrsuxP4XoLxRTfu4GjQPxTUKi7X
	 bo56bCZ8CKcZjI8g0lJpEu03ku4jHhEILj82AVlh+SifnWkJDrc4F4vaj6KbUk1OD/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DW6AB2f4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92467606A337;
	Sun,  6 Dec 2026 15:15:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DW6AB2f4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796570149;
	b=mgpqYUHOMZRUEU2+XG0z3GLsUKVVIO1aScwQjGMg881yVyNua0CXsvj4XKHkhFtvRBqY
	 pQViD8Iy5SUx4VPIOIDuRJPMYgFRomh1qMovrpqXcYcruoaT2s9knOkkvKO2Qmc2ndB3L
	 F9rnfaL1htpgjDFcPLKbb0LQ6jD8eGT6MYTp/38kakKo5YVMBZNe72xylmbr0fsVzLCzp
	 WbG6PUSFF/D7I3uHtAjASMskavatw+tNVpoidIbEmgSqvSvBu2Y2VVFH+ylNjZN/5zJp/
	 OqsG+ik0+/bSSSVGb0GFUx/O1K3X1YCkKOCbn59mqhwrNyx9HouYyJAbSnS96l8qtUg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796570149;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HrkkS+1iBV5dpRkVmrcH6dYRjPHHI/E6R6W7zKci9rg=;
	b=kmzUZkhYLI1bgRqS6x1FdqBDGYBtHsRHHR7pf9fW28o/a8NdCMVy/3WGqYV2V2NphAaG
	 dHZ+DLTx59EzCPbPCXV0DTSwCCaWgw1ZdfspGl95uoI241zxauYN49WxdTM1CKxbSQ2J1
	 vkbZY4GDI66ekd97l0Tz4VVhZh+Y+7tWsD/AhVQWmj78R+mFDCyXAN/w3/oIL9+8onitR
	 aizu58EJPEL/rJHexw9z0g2WcqYfAPd+k4iv2T9GeQTZSpGbcTJrzn9e6jJrYmK19xOfD
	 LtmnV6TjWS4s+XnhH7IiwIqRniSSJ/gPTsQS/SIX/D9In3MAgrK+hMMuzCdC0LFpFMA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 812F71F00A11;
	Sun,  6 Dec 2026 15:15:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796570149;
	bh=HrkkS+1iBV5dpRkVmrcH6dYRjPHHI/E6R6W7zKci9rg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=DW6AB2f40LwdRhC76QrAb73d+Pn5OjwZZUvkNJ/5Rp5FXSpwRHzTNwa3igAnoUEmm
	 vBl/ne24mqPc1cHIJuu2IInPbsDlO58kRMvEc6H6vKu/CBPXbbpEDMsgRzS+glZLHd
	 9kL9edYaqswGvth+Y/0IddoGsQqj6Ckj5Cy7voflke/p9O9FOqLoyqYHmrTXyoaF7Q
	 U6Ecd/FZMxW8mUSuCD48NUc0O9hA3XYlq3K9agElxXq/kM7lHriPB5ieuRsCHE7F/D
	 2VuohkV4ielUsB+YeD7NAg9lba0Bw/1leUewJNtJdWNhWjUoSJ1OHFiZUwT4lCWH/b
	 5PdUuWricC4Kg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0B15F507D5;
	Sun,  6 Dec 2026 15:15:48 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 18:15:36 +0300
Subject: [PATCH net-next v10 3/3] MAINTAINERS: Add CS7542 network engine
 support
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
Message-Id: <20261206-b4-cs7542-ethernet-v10-3-d78a9c49c6e9@gmail.com>
References: <20261206-b4-cs7542-ethernet-v10-0-d78a9c49c6e9@gmail.com>
In-Reply-To: <20261206-b4-cs7542-ethernet-v10-0-d78a9c49c6e9@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Linus Walleij <linusw@kernel.org>
Cc: Philipp Zabel <p.zabel@pengutronix.de>, 
 Hans Ulli Kroll <ulli.kroll@googlemail.com>, 
 Russell King <linux@armlinux.org.uk>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, Willem de Bruijn <willemb@google.com>, 
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796570144; l=837;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=1KzdVs1Yll9MRoVg6D16qVSbPengZL8v7TXQaaXdssw=;
 b=BZFSZVohGVlPpdwMffpT/CX/FUksINJ8x37Q0yMCdWuzFhj3wFOK/3o6qewSFQEaQuLdxqXAc
 jyx/c+finxgAGxFdlOP492gM1orQmuGYNNi6+o1caYUpngMM+rxUwry
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Reply-To: filipp.dunsky@gmail.com
Content-Transfer-Encoding: 7bit

From: Fil Dunsky <filipp.dunsky@gmail.com>

Cover the Ethernet binding and network engine datapath. The shared
global reset provider is maintained separately under global control.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 MAINTAINERS | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 27bfe399c..7268b0796 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -7213,6 +7213,13 @@ M:	Jaya Kumar <jayakumar.alsa@gmail.com>
 S:	Maintained
 F:	sound/pci/cs5535audio/
 
+CS7542 CORTINA NETWORK ENGINE
+M:	Fil Dunsky <filipp.dunsky@gmail.com>
+L:	netdev@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/net/cortina,cs7542-ethernet.yaml
+F:	drivers/net/ethernet/cortina/cs752x_*
+
 CTU CAN FD DRIVER
 M:	Pavel Pisa <pisa@cmp.felk.cvut.cz>
 M:	Ondrej Ille <ondrej.ille@gmail.com>

-- 
2.53.0


