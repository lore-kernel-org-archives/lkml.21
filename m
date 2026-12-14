Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797229907;
	b=Kr4mVNQ14m+0iTFZqkiLH/JZZuvoRdA6shIC9EsyJFtjRE7FNAtabGb0A26gogFmB55o
	 OHAhO2AAZFkXnVleIVJCGK95Ugs+vLaxnIbof1R5pqb5uvu1TxrRnMaJgliOPAsihpX0r
	 edgnnavcrcOla3uiPvYkXykoEH9O6pFdh47PWqPKBNRgQqrad8CyqR+ZMO84X3H7UMthG
	 zyIt7W7+NWBqwZkGPoash6iiv6a67nHE/Ya6bmHS46qMA8To3lbl0woqNeM5hi9pd9EOQ
	 tdAnERWLHOlExQSL7T9DzVDiey3yAn3YrS7qg9xVVjFSQEqI4kTqszMunuvYa4IXRvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797229907;
	h=DMARC-Filter:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:
	 X-CM-SenderInfo;
	bh=8yZFkryl2mGhII3Sdw3PCPKexIHsYv3ipsfKzEy4Lek=;
	b=A1RYtOcJLhfLkStbGOiNx+bsi8m55N4HwE8T1bwXVVfesRg0DQPHKuyJEPWWH87mZLgx
	 xT15brxBl68hLJPzaBIIErKaB8FuVV1nofz8N8OSFMkWVymnAj5OOctWXKvLZ8/76g6Si
	 00pQVtR8J3zKKADW0jgyddWin/sA5NYKbW+aSnV5359PFu+TPwBBdviPDCuO173aLjhju
	 0p+p6u2GR/J32+Yarp/krfXDZoVWLmpfPruEw9pMwnQiO+IqqPtr4UDBB7ylJrwFLou/b
	 iasNvmaXaq/8OjecvMQKwgEnlgWcNHiy2WX8r4SX6BqLcpEmGikuceQEiOqo5Ha4MJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iscas.ac.cn;
	spf=pass smtp.mailfrom=iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AD83606A329;
	Mon, 14 Dec 2026 06:31:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AD83606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iscas.ac.cn
Received: from edelgard.fodlan.icenowy.me (unknown [112.94.100.186])
	by APP-05 (Coremail) with SMTP id zQCowAAXsrc3jR9rv409Aw--.1685S2;
	Mon, 14 Dec 2026 14:31:20 +0800 (CST)
From: Icenowy Zheng <zhengxingda@iscas.ac.cn>
Subject: [PATCH 00/12] mailbox: th1520: add support for Zhihe A210
Date: Mon, 14 Dec 2026 14:31:12 +0800
Message-Id: <20261214-mailbox-th1520-add-a210-v1-0-248d1d2eb083@iscas.ac.cn>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBBA0auQWTtJZ6QGvIpx0dJBhiiYFg0J4
 e4UWL7F/wskiSoJ7sUCUf6adBwy6FJA07nhJaghG9jwjZhK/Dh9+3HGqSPLBl0I6JgMXuuK27K
 27K2HXH+jtDof58fzdPr5Xppp38G6bi4htwl7AAAA
X-Change-ID: 20261214-mailbox-th1520-add-a210-3982f4952b5b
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
X-CM-TRANSID:zQCowAAXsrc3jR9rv409Aw--.1685S2
X-Coremail-Antispam: 1UD129KBjvJXoW7uF1rZw43AF1xZF4UGF45KFg_yoW8Zw48pa
	9xKrWfXFZ5JFy3WrnFvr10yrykWF95X3s8Xw43KwnFy3s0qF15JryfKa1F9r97GF1Sqr17
	A3ZYyr98Gw12yaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9F14x267AKxVW5JVWrJwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4U
	JVWxJr1l84ACjcxK6I8E87Iv67AKxVWxJr0_GcWl84ACjcxK6I8E87Iv6xkF7I0E14v26r
	xl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj
	6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr
	0_Gr1lF7xvr2IYc2Ij64vIr41lF7I21c0EjII2zVCS5cI20VAGYxC7M4IIrI8v6xkF7I0E
	8cxan2IY04v7MxkF7I0En4kS14v26r4a6rW5MxAIw28IcxkI7VAKI48JMxC20s026xCaFV
	Cjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWl
	x4CE17CEb7AF67AKxVW8ZVWrXwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r
	1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_
	JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcS
	sGvfC2KfnxnUUI43ZEXa7sRidbbtUUUUU==
X-CM-SenderInfo: x2kh0wp0lqwv3d6l2u1dvotugofq/

Zhihe A210 uses the same mailbox IP with T-Head TH1520, but with
a different mailbox number and different arrangement.

Add support for it to the mailbox-th1520 driver. Many things are
de-hardcoded from this driver in this process, and support for protocols
bypassing ACK interrupts is added for ARM SCMI support.

I have communicated with Han Gao, and we agreed that this patchset would
deprecate his driver at [1].

The first binding patch is previously sent at [2]. Its commit message is
changed to add a TH1520 user manual link.

[1] https://patch.msgid.link/20261121-a210-scmi-v4-3-4a795a0a9fc9@iscas.ac.cn
[2] https://patch.msgid.link/20261204-th1520-mbox-binding-other-mboxes-v1-1-4781f2658f52@iscas.ac.cn

Signed-off-by: Icenowy Zheng <zhengxingda@iscas.ac.cn>
---
Icenowy Zheng (12):
      dt-bindings: mailbox: th1520: add compatibles for other mboxes
      dt-bindings: mailbox: th1520: add a cell for channel flags
      dt-bindings: mailbox: th1520: add definitions for channel ACK poll flags
      dt-bindings: mailbox: th1520: add compatibles for Zhihe A210 mailboxes
      mailbox: th1520: remove the hardcoded 0x4000 offset
      mailbox: th1520: de-hardcode the current mailbox ID
      mailbox: th1520: acquiring remote ACK polling info from flags
      mailbox: th1520: add support for client-side ACK
      mailbox: th1520: properly handle sending NULL message
      mailbox: th1520: drop th1520_mbox_icu_cpu_id enum
      mailbox: th1520: add support for Zhihe A210 AP mailbox
      riscv: dts: thead: th1520: adapt new mailbox binding

 .../bindings/mailbox/thead,th1520-mbox.yaml        |  19 ++-
 arch/riscv/boot/dts/thead/th1520.dtsi              |   5 +-
 drivers/mailbox/mailbox-th1520.c                   | 170 +++++++++++++--------
 include/dt-bindings/mailbox/thead,th1520-mbox.h    |  17 +++
 4 files changed, 144 insertions(+), 67 deletions(-)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261214-mailbox-th1520-add-a210-3982f4952b5b

Best regards,
--  
Icenowy Zheng <zhengxingda@iscas.ac.cn>

