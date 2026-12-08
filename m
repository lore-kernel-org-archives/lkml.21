Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756919;
	b=K7i5TzOJoFp8Kj8rP8n7G2kS2UxG3Xb+SzKFHs6mQow/HJvmP7kqNXxQG9uAsAeNFNTr
	 uNmfLSri8e6fG6Wjz1w3igXGULj6LgZqeOWPBEP8M4ObH1cF3AmBRqXo+pNVYlVrX72bK
	 YDws9G0D1+Ps4z2ltqNUKJsf8dfoXxYohah4vz1vpomBFNZjK9sKI2kxgl5Lj4T/WeGoW
	 xuzG8Jlg643esbSCGyTm0C+cPEk8CySe6QjVCLiLyvIKCvKmfq/pp8gNWkM9xPd2FafgI
	 hRw9I/0A7e89r/vKc1R3KUAi/C8H3grvFutL4hmCcvC4Jv0aHeVjxLmfx1SjL25+Aig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756919;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=PTlivMxowdjnLbw+/wpKil5wnMGatzONiubA/b+TMpo=;
	b=Yf/ScyVwwLOcIlZzvQlq++kirvpnfT2UvuqH6WCqGQfAnKDhf5FjTEzWxXWPEUoxWcru
	 y2MP6ZW+bHYyWsewfxRrUxHX+cL2ten0Uhf2p2bP25amVwq0pz8nUsAsgNNng3nYBA/Ta
	 4Aa+L0QPk8+ihMKZbz6zc2tpVThtjTxKkOagi9UGPodFOHltMv/csFAI3LBb41djNPu2L
	 RWt9g1h8VgvxBS2H1hCSiHPTtLZHdpptpDpOjr66p0uJMKHS7lGDq5WI1EIQnYmZ6cj5o
	 NpMxGKqqjMwqeHwhLIQl8Rv7x34caBrYzAW5rL/mlc0Xo/mwLdnk5AVhP3iDlMfEpuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HnLE7zkw;
	arc=none smtp.remote-ip=95.215.58.30
Received: from mta1.migadu.com (out-30.mta1.migadu.com [95.215.58.30])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CF73606A6A2
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 19:08:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CF73606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HnLE7zkw
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=7F6m0wqSUfeATbCUzzPaNLbcKO/VCHY5Ia+ayb1IeHo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796756916; v=1; x=1797361716;
 b=HnLE7zkwjxE6BS3E14snJHIiKzVpfMjAPYEawZlNnSQav2hXxn+2DrwlkWCmJi+gOZWwfU0n
 boLU+PaT/tgBNMNqriU4RqiKkDSDIxTXyf1203xKIs3WjTCrlBr8I7rQHW22KvoZH/qz3Ad2dl7
 upgIA8sBYyPM3mO0r0TmZuU8=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 62373a41448d70ff;
	Tue, 08 Dec 2026 19:08:36 +0000
X-Mizu-Trace-ID: 62373a41448d70ff
X-Migadu-Flow: FLOW_OUT
From: Ze Huang <huang.ze@linux.dev>
Date: Wed, 09 Dec 2026 03:07:40 +0800
Subject: [PATCH 3/3] riscv: dts: canaan: Enable gpio for CanMV-K230 board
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
Message-Id: <20261209-zehuang-k230-b4-gpio-v1-3-f9689c56d2f2@linux.dev>
References: <20261209-zehuang-k230-b4-gpio-v1-0-f9689c56d2f2@linux.dev>
In-Reply-To: <20261209-zehuang-k230-b4-gpio-v1-0-f9689c56d2f2@linux.dev>
To: Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, Conor Dooley <conor@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>
Cc: linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-riscv@lists.infradead.org, devicetree@vger.kernel.org, 
 Ze Huang <huang.ze@linux.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796756879; l=633;
 i=huang.ze@linux.dev; s=20260704; h=from:subject:message-id;
 bh=7F6m0wqSUfeATbCUzzPaNLbcKO/VCHY5Ia+ayb1IeHo=;
 b=IDK+8aFkvTWAIX+6ksjokv/sbM+k+SXPDfOW0qz7Fz1Mdlk/u1mz+YCN39XvWBy9VyRysuay+
 T8KXV46TzwLAIJek6WiWLrOseAH6uAujj50a6FCnW7U2rawHOkPEdzJ
X-Developer-Key: i=huang.ze@linux.dev; a=ed25519;
 pk=pSsISLZF2ubEjJRmslsa6Ps4W3yAuPY7yaircQTlQQU=

Enable both GPIO controllers on CanMV K230 board.

Signed-off-by: Ze Huang <huang.ze@linux.dev>
---
 arch/riscv/boot/dts/canaan/k230-canmv.dts | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/riscv/boot/dts/canaan/k230-canmv.dts b/arch/riscv/boot/dts/canaan/k230-canmv.dts
index 2ba555f6de13..8b9c30ca2846 100644
--- a/arch/riscv/boot/dts/canaan/k230-canmv.dts
+++ b/arch/riscv/boot/dts/canaan/k230-canmv.dts
@@ -29,6 +29,14 @@ timerx_pulse_in: clock-50000000 {
 	};
 };
 
+&gpio0 {
+	status = "okay";
+};
+
+&gpio1 {
+	status = "okay";
+};
+
 &uart0 {
 	status = "okay";
 };

-- 
2.56.1

