Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797012896;
	b=cvdYuJslAu1qOhZ5oJZf89oQSdHVEnAIKeZgQ289QqkuWu4uhn3F2FT7arWn98Aoa5Xb
	 D3ne3tf/3k6M2HJIEjPgYQNvDk3qcsgP98uDAmDiKnNVvuHct/OTvSTqFJjk/f7zVT0O9
	 9rGs+6SZOuTlfuSJhsonRuxSRimk/MyX8X7A9hGS1AZc03yB2tLcjbOeKY9k+uTQsYyLn
	 qd463kIdTSQNxAbrnN/r6IWCpaClgDjmoeECXUycB3wNnN8BfuDh60LBo8nagebZaykJH
	 55h1S/KuAppngQ6At/6NB2fDMMWrT/zjWGyoo/WSVcNg42LNZVvExevacS9daYA4dGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012896;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1c4oXmTascYUjQo5iUiBi3YWbz52GP6CAFdaxWf0KnM=;
	b=5W5+pH1rbxWIzVW69LU5x++UouAIxk2nb7snrZBasxYZPwDjh/+WlJuVnOGABXhpj5NB
	 RkndKKdeteZEiY910g6DbgHB+mZmZdiHg0inDEuJhU7/34xM1cEvoGL+aGvmK5ujJxA+q
	 Rd+jZNeAqu04li6fJXHzMBr+jkmqN1/PGqe8IKNEliGiutVABr4IqQ6aKimr8e4N+oJsH
	 WgYNfuzOW7fh7KfwQLtHFJ/bU1EQGjRUwI3RerUfwGzlm5fk2ABn8XzjPaPyg9CIbWaYS
	 tJt8Ewpy6A+DQJV04Vcb9LuIjXyZGn/cW26ob88TfUEg8CUgAmiHjklnz0Qg2HjigQQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z39fiESd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACF23606A327;
	Fri, 11 Dec 2026 18:14:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z39fiESd
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797012896;
	b=UFspzYAsD3WI25uOkVjZRkJLKKzZ0FI5GwC8QDiDhjeaZClKSYIdD+Jb02GtRo3E6lW/
	 Jq/e5gndU4wXA5nbDaLKp4TB3I3DH61s1XBlnXuquB0TXMgLfuRcGudUZkd1dVDrv1snL
	 okcfQSPiLeQbElsscvOGtHIPuhI0+6kbpVXY/ELc9hO2kgjbMjxoeRjSO5Heb6degza8N
	 wH8a/v+39WoAFq3dQCZFCpYm40zMtB2bUZED3JfTifW/Ck5vf0ujCk2l5PHEesyK/Z+gj
	 MLXtFZ4doUV0Sy47kGLltKS52Zinh/qm9+FyeBJQF6sgjJNsPaQwqurSx5KiLNC/0dw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797012896;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1c4oXmTascYUjQo5iUiBi3YWbz52GP6CAFdaxWf0KnM=;
	b=20iGkCizSD6SCOD5iIbaWeDu+X30QSLMzqlXwroLNSi3GEZTH1+ktRqb83Ue6nA2aMgD
	 jIE9t4JHM2XAgkJqNFQtwea/fwNlOiq27tpksOYfy3tmcqfFn10aGb0355FsDsSOjljp7
	 H8yR/qGqwww5JqXFJYmAUirvbn3a0B4F+fFg8CzzomRvSH9KfSTtUbT8B5MfgYVi38cXL
	 BwqmwBTv+xIoQQ4PaFVfHoCMZ7j115BKEmlFyVJf18NEnfKyvI+wMpVQqxmgaCvUO+qGP
	 wZTs5DyqlSpa3fTbltwmX8lOZhSrNqcGvIsk5tm7MvHjKOd2N0oCWZ6Qgk7mQzbe0TA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EF3E31F01563;
	Fri, 11 Dec 2026 18:14:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797012896;
	bh=1c4oXmTascYUjQo5iUiBi3YWbz52GP6CAFdaxWf0KnM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Z39fiESdl4wxCkA/kF0In3tgTPzsEGSXMGnbFHr8cJOgozmvvqq61pRiSSkK5nGb9
	 A1bkCk0rH+n1sziZZ2sO37oGNcfv/w54ZCqRPE7YxhpnwhRPWblYEVR/qTyAfJbNUq
	 DwNx/JlR0EtBXQvXv8H18J33kGsEsoxjkClBTRYHEeh5SPJ+VtQ4S29RKSndF9dej8
	 3RDBuq51t6jmTCtfcAK2KKLSuAn6Aradi+PN+Uw+YbyXRPp4rEUtPfuKMIBIgP+ORU
	 QAFgq11BjLvtDi6cIr28Fk4rM+kB6buRqghvtepj17F6hq2bsuCNfeOp5dPkopPTDq
	 2urrqmiB7LCxg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7654052993;
	Fri, 11 Dec 2026 18:14:55 +0000 (UTC)
From: Will Martindale via B4 Relay <devnull+wmartindale.gmail.com@kernel.org>
Date: Fri, 11 Dec 2026 10:14:49 -0800
Subject: [PATCH 1/2] arm64: dts: broadcom: bcm2712: rpi-5: Add wifi0 alias
 and local-mac-address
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
Message-Id: <20261211-rpi5-wifi-bt-address-v1-1-63c92e781bb8@gmail.com>
References: <20261211-rpi5-wifi-bt-address-v1-0-63c92e781bb8@gmail.com>
In-Reply-To: <20261211-rpi5-wifi-bt-address-v1-0-63c92e781bb8@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
Cc: devicetree@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, Stefan Wahren <wahrenst@gmx.net>, 
 "Ivan T. Ivanov" <iivanov@suse.de>, 
 Andrea della Porta <andrea.porta@suse.com>, 
 Stanimir Varbanov <svarbanov@suse.de>, 
 Peter Robinson <pbrobinson@gmail.com>, Phil Elwell <phil@raspberrypi.com>, 
 Dave Stevenson <dave.stevenson@raspberrypi.com>, 
 linux-kernel@vger.kernel.org, Will Martindale <wmartindale@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797012894; l=2128;
 i=wmartindale@gmail.com; s=20261211; h=from:subject:message-id;
 bh=W1FMSVD5iP1ekM7NSr+dYMwUOXPfqkIu//uimgUc5wM=;
 b=PDgscJK9qZeiRQNx5jqa05V4BgVMEqVgy9wpXr28fzGXi+D6xRiiDp9d9OVjXe4IPma55tHxx
 7oeerSujZYiCzl3KktlRdgeTnV/9aLgFqyZFzGCnjencfvM6ikHXwjp
X-Developer-Key: i=wmartindale@gmail.com; a=ed25519;
 pk=9AYVTFwIAYubaIQFzHClG/JF10FmJwR8KY7CJ9qkaFs=
X-Endpoint-Received: by B4 Relay for wmartindale@gmail.com/20261211 with
 auth_id=1846
X-Original-From: Will Martindale <wmartindale@gmail.com>
Reply-To: wmartindale@gmail.com
Content-Transfer-Encoding: 7bit

From: Will Martindale <wmartindale@gmail.com>

The Raspberry Pi bootloader passes the board's Wi-Fi address to the
kernel in the local-mac-address property of the node that the wifi0
alias points to, as it does for ethernet0. It fills in a property that
is already there and does not create one. The Raspberry Pi 5 device
tree has neither the alias nor the property, so no address is passed.

brcmfmac then falls back to the macaddr= line of the NVRAM file that
linux-firmware provides for this board
(brcmfmac43455-sdio.raspberrypi,4-model-b.txt), and every Raspberry
Pi 5 comes up with the same Wi-Fi address, b8:27:eb:74:f2:6c.

Add the alias, and an all-zero local-mac-address for the bootloader to
fill in, as rp1-common.dtsi already has for the Ethernet controller.
The interface then comes up with the board's own address. An all-zero
address is ignored, so nothing changes when the property is left as it
is.

The all-zero property was part of the first posting of this node [1]
and was dropped when a review comment asked to. It turns out to be
needed: with the alias alone, the bootloader (2025-05-08) adds no
address and the interface keeps b8:27:eb:74:f2:6c. The Raspberry Pi
kernel tree (rpi-6.12.y) has both the alias and the property.

Link: https://lore.kernel.org/all/20240731062814.215833-7-iivanov@suse.de/ [1]
Fixes: 55ec7b1b9726 ("arm64: dts: broadcom: bcm2712: Add second SDHCI controller node")
Signed-off-by: Will Martindale <wmartindale@gmail.com>
---
 arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi b/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi
index d81498fd5..14cbdaa89 100644
--- a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi
+++ b/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi
@@ -12,6 +12,7 @@ / {
 
 	aliases {
 		serial10 = &uart10;
+		wifi0 = &wifi;
 	};
 
 	chosen: chosen {
@@ -225,6 +226,7 @@ &sdio2 {
 	wifi: wifi@1 {
 		reg = <1>;
 		compatible = "brcm,bcm4329-fmac";
+		local-mac-address = [00 00 00 00 00 00];
 	};
 };
 

-- 
2.56.1


