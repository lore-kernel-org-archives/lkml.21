Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226175;
	b=uG9T67JAzGRY5WacvJ+4r3IBRpJBUe4K2EDEOkyqA/0fnzPS0Hl58D+ni7MJACSUPgvW
	 kGSSTNIThhTYwdBpmwfc11ILBNl9DYHikvBo61sytrpSLOmNri5phLBl+1NQD/uWrz+DQ
	 NFAYZ84KxlAUBmjAcjyjqwhi4JguWyPcEizVj/9zQ++8175lHNg/zSAOV7miWfggSjg5l
	 oJZOM60gtFwrQkY6lapE/anooqdjVXmF40QFyBsPnACC03kYJ2oRR99r83Vnx1J7Ey0kB
	 C0bHxJuq3Zb0NBAY81OChhGyLoHqwc6QrC1qFvUXSmol04n6Xz3E/XUhc3gcTx4YD+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226175;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=cbGtKJgMYGH63bn7wv5BTQigI6bfJ+SlSHLNGso0jHY=;
	b=QSrewrIA+fVs1wCJ9+L1IihX4b8JVeeG+2Pgj7iEaGgESvc8YFk9Wa+lIbZpxLjTvSl9
	 Oo/hopExGfW0M1msci82sioU/eiWXxNEowJka1yrId4WSW1nLXNHJO2oeVlzvlKxJb9d/
	 b8krn3iOx9edcqtjrqYPJuUilqQSCsTc15GK2rNmJtwYoxBPeiCEk5PU+1GUFgnZFCRrM
	 MR6wLsafn2HKGmM1BsjgS06T7Ka1aUt3qd4hePFXevw5686B/F65YrEg5MWqzKmb03KiD
	 2rRxS53LNBCDCkQ/hQA9u9+WUGUm7Jo/Ed5Dey9I3bzLjb13YkRixqgzk/uRHvMRaMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=matheusmbar.com;
	spf=pass smtp.mailfrom=matheusmbar.com;
	dkim=pass header.d=matheusmbar.com header.i=@matheusmbar.com header.a=rsa-sha256 header.s=fm3 header.b="i//eX968";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=C8Vg2S3M;
	arc=none smtp.remote-ip=103.168.172.144
Received: from fout-a1-smtp.messagingengine.com (fout-a1-smtp.messagingengine.com [103.168.172.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9292B606A680
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 15:42:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9292B606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=matheusmbar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=matheusmbar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=matheusmbar.com header.i=@matheusmbar.com header.a=rsa-sha256 header.s=fm3 header.b=i//eX968;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=C8Vg2S3M
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfout.phl.internal (Postfix) with ESMTP id 92790EC0101
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:42:53 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-10.internal (MEProxy); Wed, 02 Dec 2026 10:42:53 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=matheusmbar.com;
	 h=cc:cc:content-transfer-encoding:content-type:content-type
	:date:date:from:from:in-reply-to:in-reply-to:message-id
	:mime-version:references:reply-to:subject:subject:to:to; s=fm3;
	 t=1796226173; x=1796312573; bh=cbGtKJgMYGH63bn7wv5BTQigI6bfJ+Sl
	SHLNGso0jHY=; b=i//eX968k8yKb9RD82PypXEQwl2yXjI0+Y8gQBAlykrCmTaU
	zhvcbe0EEDsjZEf+FtSSiSDOH5CCgYDGYOwY42fRlI6Aqy0H13w1A8pTh+TqvbvH
	zBs9tTw/J6yldJ1PUIb+QJQz412W8w9ef/+nbwr4hTYQ85/LIrO8iIIH3uY0t0J9
	nvK4mjWaalpKi+DUZW04PTAXnQN+ggPqB9zC3sEVoVkGdGaQTrifApNeJRuVMxBj
	m1/kw/iMY+3qJjQp5FC5SRbqtrQrq4aP2EA183yJXUrcqXOdFp7ChThOY0xq8/ro
	wWVgZ6iXpA7+GEs5iXExqj9Bpgp7Do/hMmDU3Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796226173; x=
	1796312573; bh=cbGtKJgMYGH63bn7wv5BTQigI6bfJ+SlSHLNGso0jHY=; b=C
	8Vg2S3MmPiNz/D5jDhTEFrZ6YIvF7dv8zuRRhHl8dLgJ0TMuz9/L8FLMv2EBKXNQ
	zeO+KWMeC+TtjcnGuoXKyr8GUBjIFuaOO9d0ELCs+0TJFRPS1cAJ5ubeb2Y2owCc
	Yo6H6WRkPBmYl49UHmfWqhdiXbjaE7snAKmm4vOIGENkPtNSKpUEB+zumPTnZbGH
	Z+uCaxwOGo/HgkukuDQajHh3rQvPYbg5UP/O/2+X6gQO0tDAWLsKxDmyeR5Ig1qf
	CL+4TwPMzBSv89wrvrXGqwxGwHzdAB1eJrju2+WaNQk5SUfo839/6GMIYcLEIIM9
	5q14HP+JAI5uySVRmTlkA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=matheusmbar.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796226173; d=matheusmbar.com;
	mf=PGNvZGVAbWF0aGV1c21iYXIuY29tPg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:0apoMZo55HSzFS/67IRkr8UiPEAa3APwGI25MGd+ZdNWpZz
	UohNAXoevcApZntGUuLBRVLkMCsA1VUAxVhjbJJfaLkjYvL48S12tzyeC2D7vF0M
	uONFvCih0Ps1evSVsFtb31gFPvvKoYL34B2d5UzAFTJJ52L+g4mHXYPSYmS0YHOw
	O8GSGVc6TuLukmGCl9l3Nto6iKmNWZCLe/+/8oulB7OfWZR2mhVAiK2uEEVsEplR
	D03GUlwOLAaInS4V0+JEgPLEDOVb+G1Hcb3q6qMPRQLUvEOSIa8lGhcbNgcWSWjS
	Zt6PoyAGsWSAxSpi761VCdWJUi0fztRXyKGWyNA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:WM5/W955KHE0UD33PLm6ZeEaUT3B9t3fYVKrmQAA/PI=:cxl6trKqP4ri9aKRWZZqKuTt0ZH2a8ZRWEddlOMUqHY=;
X-ME-Sender: <xms:fTwQa5CGcwqHrVtyhfT7AQdg22UQa61senKEsETyxDRTErZzSPVyjQ>
    <xme:fTwQa9gi2AM45G3u1hmbDjlUetZBScuFmoK9UaWdCUqzzgP9jLNWPqSbEkzdJjF7f
    mmTKRyP3KedcO4wQ9bXnK-rLgfCwZN5k-CYb1O79nkRvM7CJktMe9KC>
X-ME-Received: <xmr:fTwQa_ZONdWVHdjR1JMrXmWZV79MPtCw0Yp1mL1jclDI1KxJrDwm6Zwpb3KZO5M>
X-ME-Proxy-Cause: dmFkZTEk69G+5XqkYXqSPLeUqksi14Zsx8RXYlA/uR3Hd0cOtq76ZCP3KCFjl3jPtHbDhk
    iq1qyRrNAR38UR05N2uvaA3tt3IcArNuaZT1J1us1cPtv5XfY7AbQjwgeTWF6igEt7Sgp8
    Uk8SWUGBjvRNx34bZd+DRo9Mnu4xZ5MUNEb1bJRh3HqRcKBJwB99AOvQRauMk3j6pLk+bf
    RSgQJl7RSJ48KVSyBBG5xf+Q2NfvYO0L5g4tu7V3AuASoxC9Sy0C2xkocWpqGU3cCGSJ7H
    gvKNFBZPFeHomitq/ZSNUzvsK/caIctIULn/8zZEMyZlMj+/VX0VvWxuLQTFgu3nbm/mKx
    M8JyunNF/TAd3aOjmGFqK2Ca1BG5fDmx2BtjfuOCg7hZBWMNtt3ucBLOK4issie24YQVb+
    RyGMXPfQtdvLv2H68PzOZDthQaKG9B9A5XpNubinkNVYSvauwUhvtqqCM2uxsAwPsVVLuc
    NT3K/GkFBxyB4VM30MqQnVh4E9rnEEvUL7gjdP0zxI0sSSHenn4LqyW6GPlH4aO2Lquu2l
    SEUxadTQxp4SWmaS9S9OApBWNe7yVmgbINyCalq3g0SEMQ/ImUzfju8jyReX3LbHyS1qpf
    IMNMkl3YTxD0qOokV+L3Obph7agveh8ckk2ZuwOJoxg7qX3Vn6samLQYrP9Q
X-ME-Proxy: <xmx:fTwQa2mz3Y0QigmeIiItuXmYna8jp7_ZRQ0k6eLMloOS7tlbCBgvUw>
    <xmx:fTwQa9h73JLNmI7-1WB4HEbhNb4UjCyfV4OVPn95-PifTokA1TGYKA>
    <xmx:fTwQawRRvXzt9rO2rzCmDS1TyMleEKKfmtL1AYUXLJk-ZmG1KuCaxQ>
    <xmx:fTwQa2ZaY1IOzOKXmflLksLkRDK6ig_WuGQlj_bfz0HAoxF1qEDmUA>
    <xmx:fTwQazluP7qXBSlLTLNLu_aIlDY1kyb8BL2qO57DxqpcazTlZQl5ItZG>
Feedback-ID: i91de4862:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 10:42:45 -0500 (EST)
From: Matheus Barbosa <code@matheusmbar.com>
Date: Wed, 02 Dec 2026 12:42:18 -0300
Subject: [PATCH 1/4] dt-bindings: arm: ti: Add Aquila AM69 with Lotus board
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
Message-Id: <20261202-am69-aquila-v1-1-b0cc598db8e1@toradex.com>
References: <20261202-am69-aquila-v1-0-b0cc598db8e1@toradex.com>
In-Reply-To: <20261202-am69-aquila-v1-0-b0cc598db8e1@toradex.com>
To: Nishanth Menon <nm@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Matheus Barbosa <matheus.barbosa@toradex.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796226155; l=1063;
 i=matheus.barbosa@toradex.com; s=20261126; h=from:subject:message-id;
 bh=hy+BZki5g2SIvz+PQ8K5MHj0Nzdo2Dk9SCHy5rdpksg=;
 b=VBR0UPenPa70cPGPIsR9nCceFg2+iQnsjivvul+iOIWzv0uxoMLNLQ2+D0AhuKp10jfHlmsro
 SxsY/4aaLwGDxLu8gUcmFhIiw91aB58SrrmCYp6Y1cydHepMKyFOnG7
X-Developer-Key: i=matheus.barbosa@toradex.com; a=ed25519;
 pk=nbRbrhyVEeV4PdOEJwdbmmXZlxYfdmLcWcWWHCJsIbQ=

From: Matheus Barbosa <matheus.barbosa@toradex.com>

Add the Lotus Carrier Board mated with the Toradex Aquila AM69.

Link: https://www.toradex.com/computer-on-modules/aquila-arm-family/ti-am69
Link: https://www.toradex.com/products/carrier-board/lotus
Signed-off-by: Matheus Barbosa <matheus.barbosa@toradex.com>
---
 Documentation/devicetree/bindings/arm/ti/k3.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/ti/k3.yaml b/Documentation/devicetree/bindings/arm/ti/k3.yaml
index 9a0d62234058..99894be6e9f8 100644
--- a/Documentation/devicetree/bindings/arm/ti/k3.yaml
+++ b/Documentation/devicetree/bindings/arm/ti/k3.yaml
@@ -187,6 +187,7 @@ properties:
           - enum:
               - toradex,aquila-am69-clover   # Aquila AM69 Module on Clover Board
               - toradex,aquila-am69-dev      # Aquila AM69 Module on Aquila Development Board
+              - toradex,aquila-am69-lotus    # Aquila AM69 Module on Lotus Board
           - const: toradex,aquila-am69       # Aquila AM69 Module
           - const: ti,j784s4
 

-- 
2.53.0

