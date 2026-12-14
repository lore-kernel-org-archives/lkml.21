Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797229907;
	b=r2IMF3qfTOsY5ZibNj64gm3CAYcxvzI1KFk5yasZ3XQWSa/kOP4coObfX3TsJq4rO5ld
	 /wfic3RIY6lw28+DoKnUy3w/B1Lio4IbIFu6OrAKSZ5ZMItnJ9UAg4PwCqO3O1NIcj38q
	 TWb/OoGXl4xjJq1M7AtSDU8bef5M9/m9Put7D75cxC086MRFB8QQ4Dys9CTH8xJHSRXC2
	 oaZ4raSrJxPfSNc4g9/MKAAINWTqW629U747cGWMKx10qtDlAFdWN8oOO686rWFd5GOaF
	 LDUsdgpxXSvwBnytPy8DODoUVHhF0eOtyDavmpWTgynjEilfzVE9kZnnnGEGCXGHXnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797229907;
	h=DMARC-Filter:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:
	 X-CM-SenderInfo;
	bh=2VzJSI+PRrabpZYycRpFTkbfLGYuvC9ItrX/0OTdHfs=;
	b=iH1H+/DE5cdZo6Hkjv/zrPNiRGECY1wsefwylqtQIXv/MpEsruTx+vNfME6P/TQkPq5o
	 9G4JskcV/c21zhdad1XyfCimSKEfua//5mHF4T1zksRwX9GURBqIJPXAqTW781GsHOEKf
	 +DFl3ifJn+nBQdoqpa+Br8sVz0skPEZ/TfQf87WgZVsRSKPJMtRTygV3BDEKD/fnkq1ai
	 UtodjOYSAYyfx9KBDLGTM19Z43MWt8ictuoOipecK7KLAGogkMTotVAjz5ink9fSrvtEJ
	 YTBIbE0FaTqHK39Y2JE7wDz9YcWowU/RTVCHIujBiC7h42Syjmn6NaBx1LcD7nuCTPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iscas.ac.cn;
	spf=pass smtp.mailfrom=iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AD48606A31D;
	Mon, 14 Dec 2026 06:31:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AD48606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iscas.ac.cn
Received: from edelgard.fodlan.icenowy.me (unknown [112.94.100.186])
	by APP-05 (Coremail) with SMTP id zQCowAAXsrc3jR9rv409Aw--.1685S14;
	Mon, 14 Dec 2026 14:31:30 +0800 (CST)
From: Icenowy Zheng <zhengxingda@iscas.ac.cn>
Date: Mon, 14 Dec 2026 14:31:24 +0800
Subject: [PATCH 12/12] riscv: dts: thead: th1520: adapt new mailbox binding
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
Message-Id: <20261214-mailbox-th1520-add-a210-v1-12-248d1d2eb083@iscas.ac.cn>
References: <20261214-mailbox-th1520-add-a210-v1-0-248d1d2eb083@iscas.ac.cn>
In-Reply-To: <20261214-mailbox-th1520-add-a210-v1-0-248d1d2eb083@iscas.ac.cn>
To: Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>, 
 Fu Wei <wefu@redhat.com>, Jassi Brar <jassisinghbrar@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Michal Wilczynski <m.wilczynski@samsung.com>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Han Gao <gaohan@iscas.ac.cn>
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, Icenowy Zheng <uwu@icenowy.me>, 
 Icenowy Zheng <zhengxingda@iscas.ac.cn>
X-Mailer: b4 0.15.0
X-CM-TRANSID:zQCowAAXsrc3jR9rv409Aw--.1685S14
X-Coremail-Antispam: 1UD129KBjvJXoW7Zryktw43XF48Kw1kJFW8WFg_yoW8Gr4kpa
	nxCrWkXFnakF13ua17JFyj9r47ZFs8XFnFk345ta4xJwsIgrW5J393Aa1vgFn5JFWSvry7
	uayfuw1fCw1avw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUma14x267AKxVWrJVCq3wAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2048vs2IY020E87I2jVAFwI0_JF0E3s1l82xGYI
	kIc2x26xkF7I0E14v26ryj6s0DM28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8wA2
	z4x0Y4vE2Ix0cI8IcVAFwI0_tr0E3s1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI0_Cr1j6r
	xdM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E87Iv6xkF7I0E14v26rxl6s0D
	M2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjx
	v20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1l
	F7xvr2IYc2Ij64vIr41lF7I21c0EjII2zVCS5cI20VAGYxC7M4IIrI8v6xkF7I0E8cxan2
	IY04v7MxkF7I0En4kS14v26r4a6rW5MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY
	6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17
	CEb7AF67AKxVW8ZVWrXwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r4j6ryUMIIF
	0xvE2Ix0cI8IcVCY1x0267AKxVW8Jr0_Cr1UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCw
	CI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6xkF7I0E14v26r4UJVWxJrUvcSsG
	vfC2KfnxnUUI43ZEXa7sRiHUDtUUUUU==
X-CM-SenderInfo: x2kh0wp0lqwv3d6l2u1dvotugofq/

TH1520 mailbox channels can now have flags.

Add the REMOTE_POLL_ACK flag for the TH1520 AON mbox channel.

Signed-off-by: Icenowy Zheng <zhengxingda@iscas.ac.cn>
---
 arch/riscv/boot/dts/thead/th1520.dtsi | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/arch/riscv/boot/dts/thead/th1520.dtsi b/arch/riscv/boot/dts/thead/th1520.dtsi
index b01a94785d870..1b93bb7e89bfc 100644
--- a/arch/riscv/boot/dts/thead/th1520.dtsi
+++ b/arch/riscv/boot/dts/thead/th1520.dtsi
@@ -6,6 +6,7 @@
 
 #include <dt-bindings/interrupt-controller/irq.h>
 #include <dt-bindings/clock/thead,th1520-clk-ap.h>
+#include <dt-bindings/mailbox/thead,th1520-mbox.h>
 #include <dt-bindings/power/thead,th1520-power.h>
 #include <dt-bindings/reset/thead,th1520-reset.h>
 
@@ -252,7 +253,7 @@ stmmac_axi_config: stmmac-axi-config {
 
 	aon: aon {
 		compatible = "thead,th1520-aon";
-		mboxes = <&mbox_910t 1>;
+		mboxes = <&mbox_910t 1 TH1520_MBOX_REMOTE_POLL_ACK>;
 		mbox-names = "aon";
 		resets = <&rst TH1520_RESET_ID_GPU_CLKGEN>;
 		reset-names = "gpu-clkgen";
@@ -834,7 +835,7 @@ mbox_910t: mailbox@ffffc38000 {
 				      "clk-remote-icu2";
 			interrupt-parent = <&plic>;
 			interrupts = <28 IRQ_TYPE_LEVEL_HIGH>;
-			#mbox-cells = <1>;
+			#mbox-cells = <2>;
 		};
 
 		gpio@fffff41000 {

-- 
2.56.1

