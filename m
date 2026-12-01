Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796136321;
	b=Vj2Vp6CqTAb7myef6WcvLyMEtXs+lLJGaKI3cMZtWC+fxav5P9N6wqpFmy1RRwqqnjsu
	 tpuMpg1lDDsxzXjlvCJyQpaSgtM6EROdoyhD5wjeCQ1+ru8x9aTMrwW5tqazkkiLAbkri
	 zMslAFu8xqD44BJ350qZic+XjlZgfjoVacdWh46URJiRrWMY6Z36PIqYzxUIOgLi7iHN9
	 bY4Sa/WyvJRHbzlym/qT209YwC9SXa0puK9bRJO95BKNgTEpYipVpHndUoMpZ5+b6FYWu
	 U1EJ+bzzO2ujHBRRkUDvRqddFIV2vKqDMUmUz1oHutZSs4BsKIlfkE69nuBk5EkWQCg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136321;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=+opvdnLLhSgebABam9CU9sskz1+VN+Kw1rAZ0tTmOHg=;
	b=RNkOdLXecUFT/8t1n+vb9a6pt1RDGIkOLewWM2I9xcfI0zF/p4GCNO7RqjEPWhoTQc2s
	 /ZFUQdEYPKxQsgM2681AzxI1ZFl2Qd4w87s6b/oL7Kn92b65k4xnqPIAKc/+li1kuxVZ/
	 nxzJiGrs4QpKlFEOG0a7msUb3CwkmnGYC6YK8U8+mJ33EXFigSG81kZJVOGIaQBr++kdW
	 LnH3ods9HvpYrfLE568+3wed6TdHuyPxFCa8uPo5sOFbaSWFW+lxgh5ry3uuFeFv+UrvR
	 0p12/TEtjt8/UGBSWcq/OV+3Xu6P+h1NLdC2lhsQTxFf8tRordQ8LVjOx/2LRkeW59Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=eR6Zo82W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70CA3606A339;
	Tue,  1 Dec 2026 14:45:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70CA3606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=eR6Zo82W
Received: from dude05.red.stw.pengutronix.de (dude05.red.stw.4.pengutronix.de [10.17.1.19])
	(Authenticated sender: relay-from-dude05.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 869FA20285B;
	Tue, 01 Dec 2026 15:45:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796136318;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=+opvdnLLhSgebABam9CU9sskz1+VN+Kw1rAZ0tTmOHg=;
	b=eR6Zo82W/G7RrEtReDycqIVJU4aNLLCE8tXzBJ1MgGtQ55LWLuA3qJtFaRSdnf6WFhFP7H
	olMmAQEnR/8M5YPNoYHv05FWZXPjEr2n1BQZ99CsYF9t92apWOF0sMPzWRVneidH7jCTBd
	fLBbzCt6AwQy/lBRL8ivabdGU217/C7j/JHCLb2VDFzCTBunr61xvI4EVYpBgojawqg/Ov
	k9p2bQGSpZbvet6cT4uWSflkqUno38lHvExGZuFb9nNuOxWn7Mj48JaoqHNyy80ajsGRWL
	oA+Z2Iq7VBHDH3lxZUlsmYikqGMNpFcm4AlBBMRZijNBeDKbjC65C9+WodAKbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796136318;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=+opvdnLLhSgebABam9CU9sskz1+VN+Kw1rAZ0tTmOHg=;
	b=Lob6r5WNJMdK7X3E/mxFZx29Y3MKwgrkpc/6xYu5mF3wo1oGlbhQxfc/kETSs/VCeOUbXP
	OOUFaakntX8Y3gE7mIT7dtRyisIm2tXN8oJ6DEK3GfVQyjldg9vZVWmcNSW/580sakZ9Xk
	kuKDpeZDxyRKPK9HQT8xdyOha4JvykPRkSQoOz/DJY4isziBffQ0oDSQa0QD25w5+N3CRf
	DUzqYiHledvivLWuWNq9wo1+L6AzzNtosY61PrlY+FiZpvpuGR9i/eIOEaep6yD0BVJRMN
	OIYYlC1sNAzT9YtVCZfVmQKD0hMauTOGTosKYI55Kcs7gyzd+oiWWh5DHEYlHw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude05.red.stw.pengutronix.de smtp.mailfrom=a.fatoum@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796136318; a=rsa-sha256;
	cv=none;
	b=GgSMfyrHLtLOafIgmzGV+aBhNT83v7/Ji0cxgIZXmiEk6l6WW9xBoK/1adK5DVwHe9CyYg
	D2TwdylV+KQuVzftzHuO4Yt6Tdw8dOoXUZUFmyMS+VS5h1mAV/ir1iEpaForJkYpm6QhxT
	r/MDXnPkPPCoR0JLxiwX3WXYRWICO/lKNXNSYGJSqEUpxSYkgQydMlnoZjqxQMrSIb6I7l
	6w3qYpMSrHdX4GNLX7XL70NAL9i5Bw4dDvqEcscJ1d3wpVH2BwhJce87mjm1udkNd7NKPx
	IEyCA5y+yF9jqbD+f36rznsG/4T5XfWBvbp9jeRBjC1XRcoLwE+X5PPLiIJALw==
Received: from dude05.red.stw.pengutronix.de (localhost [IPv6:::1])
	by dude05.red.stw.pengutronix.de (Postfix) with ESMTP id 731417405A7;
	Tue, 01 Dec 2026 15:45:18 +0100 (CET)
From: Ahmad Fatoum <a.fatoum@pengutronix.de>
Subject: [PATCH 0/3] arm64: dts: ti: k3-am62x: describe DEVSTAT as syscon
Date: Tue, 01 Dec 2026 15:45:17 +0100
Message-Id: <20261201-am62x-devstat-v1-0-f4ad99454fa2@pengutronix.de>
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
X-B4-Tracking: v=1; b=H4sIAH3dDmsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwND3cRcM6MK3ZTUsuKSxBLdNFNzk1SjVANjM0NjJaCegqLUtMwKsHn
 RsRB+cWlSVmpyCcgQpdpaALbQhtxxAAAA
X-Change-ID: 20261201-am62x-devstat-f574e2e03613
To: Nishanth Menon <nm@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Ahmad Fatoum <a.fatoum@pengutronix.de>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 kernel@pengutronix.de, f.diener@pengutronix.de, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2

The AM62x and AM62L SoC's DEVSTAT register holds the boot mode
configuration that the mask ROM evaluates to select the boot medium.

Software can rewrite it prior to a warm reset to boot from a different
medium next time, e.g. SD or USB DFU.

Add a syscon-compatible binding for it and define it in the SoC device
trees, so it can be extended by a syscon-reboot-mode child, for which
there's already a binding.

---
Ahmad Fatoum (3):
      dt-bindings: soc: ti: add AM62 DEVSTAT syscon
      arm64: dts: ti: k3-am62-wakeup: describe DEVSTAT as syscon
      arm64: dts: ti: k3-am62l-wakeup: describe DEVSTAT as syscon

 .../bindings/soc/ti/ti,am62-devstat.yaml           | 54 ++++++++++++++++++++++
 arch/arm64/boot/dts/ti/k3-am62-wakeup.dtsi         |  5 ++
 arch/arm64/boot/dts/ti/k3-am62l-wakeup.dtsi        |  5 ++
 3 files changed, 64 insertions(+)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261201-am62x-devstat-f574e2e03613

Best regards,
--  
Ahmad Fatoum <a.fatoum@pengutronix.de>

