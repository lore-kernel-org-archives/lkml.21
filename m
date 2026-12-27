Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798411629;
	b=tVw1hRyKORh1TyXiUuMQXd7cahE2atoHYkvo34frJiD6G+Ian/5YLGp/hnDfxTP+IXwE
	 jANHLr6hsj2rOPo7XZ5EQRpx810eE9GUNNtW5Etc9W0ezRcHNWY7K5oW1dXXUdmCmpfug
	 8oXpfO839iGL+wlryJX3maUO/X7NL7DmNUUKvjE0byY+BTZ5RIKnISt5g+4t9OBQP4k/n
	 Jbb6vlVMIEU36PUrJmyshIhOsDNCoQkqmiCMWnwiwMPMZWDH14jq2RQVuhXxWwAfwp4Zf
	 Z2D9KMBTfCQtOlDuSYmS5BsiHOc2UlZKyL8IxtK5NOpA3O+B1DRMgTZjv5eiuJpj63g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798411629;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/WPyJ3+ui2oSOjX8ac+BpfFxSJHK80v4PerVfpeZCKY=;
	b=27bMZYUx9OU92IGm8C+Dxm49d3DNWifI0+eVnEOhGA2F6OaAsG4mVxlc5Kb/l4Wk/yTR
	 tzWKnYu5gaDbMtdV5Wvj4MF5XB7IXAr/r549NgTktI2dlrMCvNbDQpBFZuvg9sdNn7BPX
	 oyf0ODXJsbNs9UDQH6RqyJ/YP+S+CFOQudEOHsuEId9zPo8Upvucd1SW80w9tHXUgI/Os
	 cJPH1AFHjRPqOmHMkrmvhvFvsn7CsDKAN6Zr2FBlt+3nPjc7s8De3riCMDB/9TNH/hmK+
	 KTqTSicftaMnaUL0npl7uAfQHE37ib5X16XuSP/J3i0JOTUHw1nzL5feF9HvdafaFHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y48z0Wmp;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 008C0606A696
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 22:47:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 008C0606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y48z0Wmp
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so34688725e9.2
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 14:47:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798411627; x=1799016427; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/WPyJ3+ui2oSOjX8ac+BpfFxSJHK80v4PerVfpeZCKY=;
        b=y48z0Wmp+RhhW5SC2QXKMDRj4sLSL6SZk2ltn0EGcF38kb51AFoG0JhC6J5Ec/4OsM
         L4A4/+4jMZaVhLJxGebV2Kn7DXpIwp+DKVXKxSoi9MT+TrNI68AHRdg1A0+rDwMNj/Qh
         DuedA20CIqD3GK13HDGOcdns+p6bkezvw8PIBAc4wB9h+QqdUsq88dZJYqXUWfTvmEs9
         c4AyEoyhNxdhJHVnrBTbnsaKivVjCiclV5I8vl1vWFh/su6F8aFKkmDSF9gmnUeaB1na
         b+6+P0RAIgjGbtJq4mA0yxU+Hv2hX63SlA7vguDfYTeR2W+fnoUzlN+VbLaaIAJMpq8k
         5Fnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798411627; x=1799016427;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/WPyJ3+ui2oSOjX8ac+BpfFxSJHK80v4PerVfpeZCKY=;
        b=Vq8yO/4w+le51AN6JpeJRi9eetgk4bKHHwmAwMHRILOw6RZ6yf8HKj6qIHAAcN6QwE
         gwrhuhmY2oAJKAzwnHLexxFAy8MxgfSaZxGEl6gxBzkOHg7uzCfICQpqK+RC3Sh4vu31
         ViqBer/tcgStgh0JvzynRnd5qcg9apYZAIe4aDXNFqSQAM/vv0Az3J7RLBY4UT5seDoI
         +DDZXJsb1an5gV4+x/QLjcaeRnRRXbASReqebQK3GzD3d9wd3DqnMsZuewbJRFt2owRD
         zoI/Z1vqpYXNNgWyhyxoIW/BZxLPRFIYxRqKQVzGnXaD7iWRt8eIiNLogHn2UidLQu7X
         qq6w==
X-Forwarded-Encrypted: i=1; AL+hErHPbk+mCGpfPXn7NrDuU8pX931o+prJXJ2VmGdhZfsSfBe/HOQIonO39IUV6OuZDceTGQkr93VIxUFegpg=@vger.kernel.org
X-Gm-Message-State: AB4q+uF0HB7nvHTnusNW07+kA14zwvmPhijoLYRd0UERKrV1Nb8oP4DJ
	UZmppWbfkdKgt7hK7Y7v+lVjgxKXwXpMO/emJcvwcFUatOhcdsNpGMS2
X-Gm-Gg: AZFdTZeHWUHSClC2gE6InppcjnOuxWSIm9utWKlN5lbs7Z3Ibe1v5ycDmuX6/dZXuUd
	Sra+3YqgT7fjfqijn0Srv/xeNrgioYxzLKu1+E8n+DAvlHJGo5NojGV72iWLFwz5Yrm/YQeIL7C
	MNDrBCwolthHIRZOAzskTbMpQWk3VRtDlTwe5/868fj+/CDsdXlPXOoeafJFjL0HLf0KT5xl12T
	oWXDb1S+LYhIOMnoSXfi+4ZncUzTj/2OYhJVazurbmV/GJUGvbmhdt3zOxBacw9xqaWjiSa26vF
	1s9eEc0gAbz925E/lpmMYcedSHxKrdS4IywtWBlJ3KhZoDMxocrZk1G3V7m3t4neICGj76fCn+X
	u/LPNu29yEZ8rELT9euMNJ4hchqMAJGK9wasHe66Rwttx8v4S+Xmdnzj0unOW+SiUdwVtPEcDem
	SF4lp/f+QXoWRMJKo7PVGR4QPrk2BbOLWsMRO6N9rPfcduBsc8BXH1+5G+MYlI2Ph8P2Ul/VeVF
	kww6wb3RsmkmdNHB4MIvDHEcqPivBOlibqIVx3OMMexFq5w9c4oNNfkQ1X2ttaZ9Gv11lQbgmu3
	8w1gCZHRL6QpCnl8OE/P7TxRIsjvwIuO//xRr2b5SVvyJ7drGuV4qFJ+PdyE3r9xRTejgH3iL8M
	nXl38kw7ZN6Rq9tcJcI1UzahrbhpvK/0Ig8D2xm5JJDQindp/9xD/KkelFP1xx9EHdJ3wSlAa/v
	wFxhD7wOg7uxTeEKAEhP2TZNjD2Xi4WQ==
X-Received: by 2002:a05:600c:3e0b:b0:4bd:b730:83b7 with SMTP id 5b1f17b1804b1-4bdcf891a75mr296287305e9.5.1798411627396;
        Sun, 27 Dec 2026 14:47:07 -0800 (PST)
Received: from iku.example.org ([2a00:23c8:254f:fd01:ed2f:af9e:d82c:597d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdccbcc642sm384515835e9.0.2026.12.27.14.47.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 14:47:07 -0800 (PST)
From: Prabhakar <prabhakar.csengg@gmail.com>
X-Google-Original-From: Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
To: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	linux-pci@vger.kernel.org
Cc: linux-renesas-soc@vger.kernel.org,
	Prabhakar <prabhakar.csengg+renesas@gmail.com>,
	linux-kernel@vger.kernel.org,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	stable@vger.kernel.org
Subject: [PATCH 3/7] PCI: rzg3s-host: Add RZ/G3E LEQCTL configuration
Date: Sun, 27 Dec 2026 22:46:54 +0000
Message-ID: <20261227224658.152862-4-prabhakar.mahadev-lad.rj@bp.renesas.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261227224658.152862-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261227224658.152862-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Add the RZ/G3E-specific LEQCTL configuration for PCIe x2 links and
associate it with the RZ/G3E SoC data.

Fixes: 8197ec49a206 ("PCI: rzg3s-host: Add support for RZ/G3E PCIe controller")
Cc: stable@vger.kernel.org
Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
---
 drivers/pci/controller/pcie-rzg3s-host.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/pci/controller/pcie-rzg3s-host.c b/drivers/pci/controller/pcie-rzg3s-host.c
index 313ffea6a57b..1edffe0b90fd 100644
--- a/drivers/pci/controller/pcie-rzg3s-host.c
+++ b/drivers/pci/controller/pcie-rzg3s-host.c
@@ -2118,6 +2118,10 @@ static const struct rzg3s_pcie_soc_data rzg3s_soc_data = {
 
 static const char * const rzg3e_soc_power_resets[] = { "aresetn" };
 
+static const struct rzg3s_pcie_leqctl rzg3e_leqctl_config[] = {
+	{ .offset = 0x1bc, .value = 0x08080808 },
+};
+
 static const struct rzg3s_pcie_soc_data rzg3e_soc_data = {
 	.power_resets = rzg3e_soc_power_resets,
 	.num_power_resets = ARRAY_SIZE(rzg3e_soc_power_resets),
@@ -2125,6 +2129,8 @@ static const struct rzg3s_pcie_soc_data rzg3e_soc_data = {
 	.config_pre_init = rzg3e_pcie_config_pre_init,
 	.config_post_init = rzg3e_pcie_config_post_init,
 	.config_deinit = rzg3e_pcie_config_deinit,
+	.leqctl_config = rzg3e_leqctl_config,
+	.num_leqctl_entries = ARRAY_SIZE(rzg3e_leqctl_config),
 	.autonomous_eq = true,
 	.sysc_info = {
 		[RZG3S_PCIE_CONTROLLER_ID_0] = {
-- 
2.56.1

