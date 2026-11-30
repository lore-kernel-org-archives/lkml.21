Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.208.142.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796033870;
	b=DK1yCTyHYYc6/8Qcw0+Bu9Ws7R+eNCjE9+8T0cGU9xLM9sMayRtyFNYuxzxhDn+wQt61
	 /QzJgLqg3qSjhnORnCaHyEWoA2eZPhzOmdS3875EBqfxZf8gOZ51N5D+gsMkHK39JKEUe
	 D766iHL2jKBEch4/54aeFbuuK8vYZ75bdDD3ZaoiuTzbzKLVB8MjIYKfeXyNpEy1gfelT
	 EMK28FMX9paiEiivUAl3uZcZEWd3n/fBRQDaElkxCjBk0SM53xcl8tdWVxYgmc4Ho/kVQ
	 u0FG6foX3+pE4UGrD3XOs+gRLLadDphQ6cMTtGtss/jZN2ZaYWbKuUwyZ0t2IdNJGVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033870;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=H7prNxydPw1xNNIbEusOfbprjO508j1MYgNnK2vAVBk=;
	b=dl/fCQPhGuY5y5f1FLsFJs7s6THmtStfcDCXg1AgQykk899Bei/jdTfz44pKEtpjNLLC
	 oKMbLO8ebQIrcU2a/8tNLO9IBqutyoDyDjPMg97N8yooq3hJkAoJaLAeP85gKzPD5AKjE
	 dEMkq6qOvqEV1yW9YxAeuXLcX5v6p+OjbFXhmAo/x+Io2Cde3+Wt8CB/jnJdkPG9igE+E
	 PfF9955VpLHg2xOVGzdFrzYuq3RRxYX6PkShVgCfW4DzohGQR6fBffsilwVcmqJ3L5kLl
	 8WII1wMVsQpr+exdz0xbXvA5SX5eWwkY1d4gp4sfWYH5SSpJFA+QfNcTQ/nYyr/IQMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelriot.com;
	spf=pass smtp.mailfrom=kernelriot.com;
	dkim=pass header.d=kernelriot.com header.i=@kernelriot.com header.a=rsa-sha256 header.s=kr2026 header.b=cvlCPaN7;
	arc=none smtp.remote-ip=74.208.142.49
Received: from mail.kernelriot.com (mail.kernelriot.com [74.208.142.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2425606A339;
	Mon, 30 Nov 2026 10:17:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2425606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=kernelriot.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelriot.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernelriot.com header.i=@kernelriot.com header.a=rsa-sha256 header.s=kr2026 header.b=cvlCPaN7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernelriot.com;
	s=kr2026; t=1796033863;
	bh=d7ain5kp4/FsfYLhATY2geFCF5JIWSERlsMk/j1GLOY=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:From;
	b=cvlCPaN7IJkuIT2nRefKCIZGjsEZVyQS+l3IBVGu7RD64xlKrQV1Bj6cHnJN4ow7Z
	 f/eg4VPPaCjNkUvzlWhPo92UIvj3L1R09NsWnTwYMp9Ase4l+YByjhGCR08BzUvFjq
	 F3jJ+22yMtxgpY7G7UBs3YjC8Af8rj1DpiDVJ4Bwhmtb6C8JwFv6jDg76qgE2R8L5d
	 g/cOpmCZzNP0dEBxzRwjyHF5BeRGepTmmB3VjAaZ9RGsvueg/AmqD+cyAhaCJwf38N
	 iz9Id5ZaD2g7V483s05+Cjyxy38pzgzES7XrzQ3Dd1C9ah+7AYD+mKI87Ls23SqUXN
	 atGNtf0BZAxhg==
Received: by mail.kernelriot.com (Postfix, from userid 995)
	id 5C2A981B0D; Mon, 30 Nov 2026 10:17:43 +0000 (UTC)
From: Magnus Leatti <magnusleatti@kernelriot.com>
To: Yao Zi <me@ziyao.cc>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Sai Krishna <saikrishnag@marvell.com>,
	Giuseppe Nespolino <g.nespolino@gmail.com>,
	netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v3 1/2] net: stmmac: dwmac-motorcomm: remove the device at shutdown
Date: Mon, 30 Nov 2026 07:16:59 -0300
Message-ID: <20261130101700.1715598-2-magnusleatti@kernelriot.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130101700.1715598-1-magnusleatti@kernelriot.com>
References: <20261130101700.1715598-1-magnusleatti@kernelriot.com>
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

No .shutdown here, so reboot, kexec and power-off leave the MAC and
DMA running. This chip keeps its registers through S5 too.

Hook .shutdown to stmmac_dvr_remove(): interface closed, DMA and MAC
stopped, PHY dropped.

Fixes: 02ff155ea281 ("net: stmmac: Add glue driver for Motorcomm YT6801 ethernet controller")
Suggested-by: Yao Zi <me@ziyao.cc>
Signed-off-by: Magnus Leatti <magnusleatti@kernelriot.com>
Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Tested-by: Giuseppe Nespolino <g.nespolino@gmail.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-motorcomm.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-motorcomm.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-motorcomm.c
index 42f0b11a7b60..63ce2301a0f6 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-motorcomm.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-motorcomm.c
@@ -374,6 +374,7 @@ static struct pci_driver dwmac_motorcomm_pci_driver = {
 	.id_table = dwmac_motorcomm_pci_id_table,
 	.probe = motorcomm_probe,
 	.remove = motorcomm_remove,
+	.shutdown = motorcomm_remove,
 	.driver = {
 		.pm = &stmmac_simple_pm_ops,
 	},
-- 
2.56.1

