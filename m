Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226168;
	b=W15ZgrJqmB09XwQF8KUZEZJjpkGSuiuyj5y3ymV8FXrdr5YJRvWOOGj2Xh5qRjPGbTk4
	 sKyY19ERDrxvKJEfyZsVsZRFU8II6w8aJxxpkenc/ZFtzGfUft7usM70jg/LwSo0YRiKI
	 1EmFloszjsfr3ZeRuJDlDRuKRDZotml2sq4KMolBn2sAtudftDVqsgQy+TPkEQQSHs51L
	 dn+CngpeFLe2Mya4f3jVZXnlm8y5ylqFYoymPFL+LTvvymdOOZ1+2Z1KDNLtf70s/0LQi
	 G4n8IKpyUDAsVzISucVIFCatVjbZ9MOFyZE27qPTMF4Qx5GpZy1ZvoBuB9wamneY9Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226168;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=b0mt48k57WJcAc60aMEiHVJ/0nBO9A2jNegVDAfweps=;
	b=WHuvv6n8Mzh9FHKcJtDhW/0gsV7y4anm3QDtBVeyYrJPnXp22/vlRsh9u7H31jRezhs3
	 2m3LiVjlgEK36YqkCQpVhBHygT9jL9vkMhU65WBcYRxie+ZVpcnmqAyS8rPUJq/jFyzPA
	 1ZmJRc1g1NEwFKBXJ1mzKrJ2ZhrbvTG3jMG0rDWZyDryfukT0Q2TvGiwfGs3krgKBfJNk
	 vFYXM7zXg3rbDxokRAxRVnPPc/wQJS6rS2C9MrPBngHE0Jnr1w2ggRuHFm8+xUnnwokvQ
	 qglvdx4EY4yJvNi9nFGS5WmeZ7lnWKYk4KDaNwGUeuTFMJtjsHyKjcyxOMEWd2sVYeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=matheusmbar.com;
	spf=pass smtp.mailfrom=matheusmbar.com;
	dkim=pass header.d=matheusmbar.com header.i=@matheusmbar.com header.a=rsa-sha256 header.s=fm3 header.b=SjOMqopn;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=UlId1hBZ;
	arc=none smtp.remote-ip=103.168.172.155
Received: from fhigh-a4-smtp.messagingengine.com (fhigh-a4-smtp.messagingengine.com [103.168.172.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E3AE606A339
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 15:42:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E3AE606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=matheusmbar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=matheusmbar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=matheusmbar.com header.i=@matheusmbar.com header.a=rsa-sha256 header.s=fm3 header.b=SjOMqopn;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=UlId1hBZ
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 2E156140008B
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:42:45 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Wed, 02 Dec 2026 10:42:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=matheusmbar.com;
	 h=cc:cc:content-transfer-encoding:content-type:content-type
	:date:date:from:from:in-reply-to:message-id:mime-version
	:reply-to:subject:subject:to:to; s=fm3; t=1796226165; x=
	1796312565; bh=b0mt48k57WJcAc60aMEiHVJ/0nBO9A2jNegVDAfweps=; b=S
	jOMqopnsst5NsZowVkz5YtPds4sORq7EANI53gqNFPyaeuJKVsIh6Ay/FLr0yq4c
	SDeq2kLZrySW/XLIl5c/dQ+mIjZVRduK8UhNAlDOTBdzAFZOPQi0UOyIaC6PSLur
	s/nzHaQj52ZQQJq6FXQ/bfIs9FruE/tIes9aoIqmUTQkaKmUb3IWhcisl02m0lGT
	sD5f3qOGFdJooJOUn/UK7bbzBhlmrzYoVJf92/5cnnoPQPkmeglmjEcMeIdioUG+
	mDPtbfC35Wu586/qDpkFfspxIUw254jPaLTkipjauy+SZAaoUDOFTx/nvkC7s2iy
	s2dqoWWglnThnqymSCzxA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm3; t=1796226165; x=1796312565; bh=b0mt48k57WJcAc60aMEiHVJ/0nBO
	9A2jNegVDAfweps=; b=UlId1hBZlzB0mQHjIgGsOIQkw2VLKteW62aRWocT5aHe
	zuHU6/ae6nF2aYGVUpTZEAa5KbaxY29HNBKb/t5T4k5cM5fw+0PLaBpmDwmF+ZuE
	8MwJdO/P+BabQ1cj11dJbM70ZVyk7WirfMgXkKy/slPu5vEo3TIi+SLlSMhXLfxX
	eQMUwPjRV7+dhNl7Behgv3FAPMVD3KVFeS9C03XvgQp5T721xOEpJKvMPKXumDh1
	nx5y+5zrSQHSCyPPsMYY1irDgznbxaLWhgoOFjiy+3/OmRouaSlvUP+x1PmnHo2m
	i+zlW6LDPuSBCbJUt9AF2ek2L1dFrs8kJm4jIIj6uA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=matheusmbar.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796226165; d=matheusmbar.com;
	mf=PGNvZGVAbWF0aGV1c21iYXIuY29tPg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:F+AlRHTL5D1oj7Br3Yr6Oh4aqkYJPEFg+S5+M4E6AYWKMEc
	Erw5qURgu4eVxLggyUbQ49gLVjEM9mgYNuDHjtg1mb0E6kTjVRXXvF3tlN+R+Hyy
	g81Pn6583SMrk0A6M4qghdWIpHVw29SabEgveVFLERvpnvcx9BdVCHO8W7DRSON8
	Cc3A6W/8jW3KLq0p/At63wtfY2AaTdrJ0L0FO7YHHYWOBHeJqACDLBwWd1Yd2Rap
	YX6iTnU1WZVTB1CS39e0dNFF0zO0sTl+5v4rWogbAaKjjS0/XuVTfK4IfDGNqPRf
	TLNwq9iszYGD3xvmbnn2cgEa0tqPbBlXJ7gqitw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:7K4qn9xo/2zzjj6tp9uebSxexLH1KiP7X8olR5sI70s=:d49TJ4aaNnAkD0QgTuB8G1udcUGLt3T1UM9rzmJBDbk=;
X-ME-Sender: <xms:dTwQa1BeipWuuT05l5Q3i9C_UMzAjcTs9UqunUKiPP_GRXcKJrVSqw>
    <xme:dTwQa_baSkVRfletlF10EK6OwNs9Ib73eebxfYfANrkFcLymGqO2rWUosjLI55PMV
    ok0xaVd-FNuhLuRN27Hx5f0bRgGpuYOK6eyVooHk0D__zIlvK_AfBw>
X-ME-Received: <xmr:dTwQa9lZK8AQ80Vpeo2LA1lGhuzXMAp-9qgUm9EyT_PcAU3QC_FVAcGPSnJ8lKA>
X-ME-Proxy-Cause: dmFkZTEyzMmJUFUweUXbCW9XfgmHjAu3yxgdY0QRC89qjf73Rm0XVT5BEjxgyZk25dr0D6
    8bWw54Rlrn0sgehgLe6v7G2qFrd1LDT7oXqoMI1je5/IYJoXFbqk2pD8ay2rNcd9nwwbYO
    QJKPn92ZBNNUyVGwzXpBjxMfhzurMsuU+ELSMgaUNmQ2GWYnqhcMbHOScH+tZ4Z5t52Yr1
    v9gz69LI7G6Xjih4a1mVmMtVmVIJ1JT/n4UY/sBBP7OlTgE+QumqnyMqVJRbPKEaNH5qqi
    xL1KMrRWHBaeBv+bsp9SU+pIN4M08yw9zSIRGPE995aZ/LMchuzhw6zG56PTYSrWWq72Sy
    tngO9MNtBMTgW1JCFcXNz/DQRhRo2A5gV1zzi93IwH6dzT9JyLWmsZSjnh95z5uuBC6Ju5
    Q73s1wlpV0zemT1C4FY3vrNsl8DYpnoPGa/LPDdSu/Z2KyVXd5o+k/8SGmAWqSByYqLKXE
    ywFbHud0z3m+cD8ZEHOB95Yk5RhtZVNr5pF2cAKUEUhMBS6HaMLk39kM5UuvC6RnyqrBxv
    ZongIcwYFJ1DImJVneQ0qnj1x60Eg62G0GnNqJqZh2g9J1cxR6qC8qJZxiZW8G4sgG4fKp
    MEb0w8vbwIC6dKjFKsw4e65m3IG4szfIYDAb2E/nDkzWeghdBLJA9bjEcaCw
X-ME-Proxy: <xmx:dTwQa0qia4SieS6pnU8xCmln9BFk4f0FCRweJGrK1fUS-lsGmn15bg>
    <xmx:dTwQa_DOK6YDFzL8CyYVNoP52cWzAiEVjIwuq2KTPOwNSD4FHO1OHw>
    <xmx:dTwQa3H5gDSLsBEHlWLk3kX3bIZ3NZt8lNZOxTFzxgP3o_Z6nRRS1A>
    <xmx:dTwQa51RvHM4_95ODqftyaJaNwmfw0vtU9u462rn3_WM8hGBu6snNQ>
    <xmx:dTwQa08wt-1lkKv0oRi0vpCYrz_lodn0Me0WxmKW2--M0kLrAh-vuO9t>
Feedback-ID: i91de4862:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 10:42:35 -0500 (EST)
From: Matheus Barbosa <code@matheusmbar.com>
Subject: [PATCH 0/4] arm64: dts: ti: k3-am69-aquila: Add Lotus carrier
 board
Date: Wed, 02 Dec 2026 12:42:17 -0300
Message-Id: <20261202-am69-aquila-v1-0-b0cc598db8e1@toradex.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDQyMT3cRcM0vdxMLSzJxEXQsLQwsjQ/PkpFQLQyWgjoKi1LTMCrBp0bG
 1tQA/w0LCXQAAAA==
X-Change-ID: 20261124-am69-aquila-8818217cbe81
To: Nishanth Menon <nm@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Matheus Barbosa <matheus.barbosa@toradex.com>, 
 Leonardo Costa <leonardo.costa@toradex.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796226155; l=2760;
 i=matheus.barbosa@toradex.com; s=20261126; h=from:subject:message-id;
 bh=d49TJ4aaNnAkD0QgTuB8G1udcUGLt3T1UM9rzmJBDbk=;
 b=1XMDbY04F8UjG/KkDEE0IH+J1+FaFwSLP88pTlg2m5aY6m5nWb0rywRy4+QeoUCbOgGGBfYMj
 V0m/01HpJR1Cc+Nynx7CXgM+trbAne3p/4/m7DHNFEF+cJnax86hI8E
X-Developer-Key: i=matheus.barbosa@toradex.com; a=ed25519;
 pk=nbRbrhyVEeV4PdOEJwdbmmXZlxYfdmLcWcWWHCJsIbQ=

Add Lotus Carrier Board mated with Aquila AM69.

This patch series adds support for the Lotus Carrier Board with the
Toradex Aquila AM69 SoM. Lotus is a carrier board for the Aquila family
featuring a small form factor (Nano-ITX 120mm x 120mm) and built for
volume production.

The board features:

- 1x 1Gbit/s Ethernet
- 1x 10Gbit/s SFP+ cage
- 2x RS-485 (Isolated and Non-Isolated)
- 4x CAN (3x Non-Isolated, 1x Isolated)
- 3x isolated digital I/O
- 1x CSI
- 1x DSI
- 1x TPM 2.0 chip
- 1x microSD slot
- 1x USB-C DRP
- 1x USB 3 hub
- DisplayPort through a Mini DP connector
- 1x M.2 Key-B slot with USB / SIM card connector for a modem
- 1x M.2 Key-M slot for NVMe SSD

The SFP+ cage connects to the J784S4 CPSW port 2, on SERDES2 lane 3.
On the SoC side, this port is capable of 10 Gbit/s (10GBASE-R/XFI),
as documented in the AM69x Processors Datasheet (SPRSP92C), Device
Comparison table.

Driver support for 10GBASE-R in am65-cpsw-nuss and phy-gmii-sel is under
review on netdev [1].

The series does not depend on it at build time and can be merged as is.
Until the driver support lands, only the SFP+ port stays down; the rest
of the board works. Once it lands, the SFP+ port works with no DT change.

Additionally, this series adds pinctrl groups to the Aquila AM69 SoM
dtsi, muxing the I2S_1 and PWM_4_DP pins to their GPIO functions. On
Lotus, these pins carry the SFP+ low-speed control and status signals
and one of the isolated digital I/O readback signals.

Finally, it adds the aquila_adc label so the carrier board device trees
can reference it as an IIO channel provider (e.g. through io-channels in
voltage-divider nodes to measure Lotus board power rails).

Link: https://lore.kernel.org/all/20261130-v1-aquila-am69-add-xfi-support-v1-0-d2a3ca4f284f@toradex.com/ [1]
Link: https://www.toradex.com/computer-on-modules/aquila-arm-family/ti-am69
Link: https://www.toradex.com/products/carrier-board/lotus

---
Matheus Barbosa (4):
      dt-bindings: arm: ti: Add Aquila AM69 with Lotus board
      arm64: dts: ti: k3-am69-aquila: Add GPIO pingroups for the Lotus Carrier Board
      arm64: dts: ti: k3-am69-aquila: Add label to ADC node
      arm64: dts: ti: k3-am69-aquila: Add Lotus carrier board

 Documentation/devicetree/bindings/arm/ti/k3.yaml |   1 +
 arch/arm64/boot/dts/ti/Makefile                  |   1 +
 arch/arm64/boot/dts/ti/k3-am69-aquila-lotus.dts  | 566 +++++++++++++++++++++++
 arch/arm64/boot/dts/ti/k3-am69-aquila.dtsi       |  44 +-
 4 files changed, 611 insertions(+), 1 deletion(-)
---
base-commit: 451ff5cb486adb50d889e2884f811dc27aa9a43c
change-id: 20261124-am69-aquila-8818217cbe81

Best regards,
-- 
Matheus Barbosa <matheus.barbosa@toradex.com>

