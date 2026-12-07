Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796686916;
	b=JEsAU8K5lcOVY8pxgypg/Qq6B4kfjoL7fCZFoU33UE/KSwVUQFryAfn8MQb24ZrTLlcB
	 ALgaAM9YQDuPyxv3jUoMmyihagp6BdWW9cEMfVbw2Lj5P/w4y8xe4PM64a1rsbxdFDQgS
	 jnk7sazvG1PlPQZlyDhZxwBmeG3SkoNo50H3C66vyz7IfcwM839Py+32WHWIDnJNMqyfL
	 9rLetviUHz39qKvodmVbdht3LEqbB4daWG545KR9zFqH6kOXfFRAhchqsZZEI8NNbWjVh
	 aNThk0bHp8m0vhxz3YE2S8O9jQNKNTsJC3lD361Twxbo/bd4355T9YaR0R8E/RhsQTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796686916;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=NVO0ndbCPi793kJWzYy/DlInPO+7hbf0ip4vKwdt8L0=;
	b=25tNQTTzXmeT6ekABML5c+n8XtYo/Ov5k5eN8yKFL3o0CS+mwRL3VRUDlnylGNsDQztf
	 Nvp15qVZaFcu96W+BSk0zsSCdXiXhB9EbDdE2HIpLlx9bJp5s0XeH0irk4HRt9tAgJ3Cg
	 IZ5/L076dc39oFQfpbyJX0AioVzd8+8OZSS38NotftoCEClmslZN4RZ66Sfhibdzpse94
	 gZgd9q82N1JbDrOPhErFDEhPj6/OPxFyG4OwAbE+Clm+BcQvLgYVF/4o98KQ2EWHow1UE
	 YTEjZkB7hMJVi2ICmNdRzxRVsZtDE0knogZ6JnSRdpFQ7Sh5z2rfMDQKn6ijrBzqlFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=C+ctl3uF;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41B4A606A334;
	Mon,  7 Dec 2026 23:41:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41B4A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=C+ctl3uF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Transfer-Encoding:Content-Type:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=NVO0ndbCPi793kJWzYy/DlInPO+7hbf0ip4vKwdt8L0=; b=C+ctl3uFDm22ZDwnbdMXJs2sVB
	gxfuwzNfaoz+VVT+SoJKXXsDfObuzqeRHe/WCYW5BZc4LDpkvkCfTQQMwOdT8cNOC4XGfWYAz5MCN
	JLAiJQljIBtqjqTO6OLjcm3ni8wxOcKOzynPrs+o69v7QF21Niy9VZjZc3TIZLqOe1UqT0Z+Yt9WC
	BFxDSsm8VISjBNQq5le7KYj5topddMlecWKXTHH0l8HOVZtrfiaw5Z8qyX7kmku7R64/eRLxfV9pr
	3rGI8gslVrBIMkEr9SWkGzhwYnVzYDwrCybcHTPGfV7qKh/keW7gF6g+AkpsVLrTttZmd9dAQW60m
	8QJ8nL7A==;
From: Heiko Stuebner <heiko@sntech.de>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Daniele Briguglio <hello@superkali.me>
Cc: Heiko Stuebner <heiko@sntech.de>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/3] arm64: dts: rockchip: yy3588: LED colors, power domain supplies, codec MCLK
Date: Tue,  8 Dec 2026 00:41:25 +0100
Message-ID: <179668688570.2247511.5740228128156782513.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202-yy3588-dts-fixes-v1-0-3a6316af5df3@superkali.me>
References: <20261202-yy3588-dts-fixes-v1-0-3a6316af5df3@superkali.me>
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
Content-Transfer-Encoding: 8bit


On Wed, 02 Dec 2026 10:21:08 +0100, Daniele Briguglio wrote:
> Three changes for the Youyeetoo YY3588 that came up while checking its
> DTS against the schematic and the other RK3588 boards.
> 
> Patches 1 and 2 fix the board as added in v7.3. Patch 3 does not depend
> on them and can wait for the next merge window.
> 
> Tested on the board with Linux 7.3.6. The LEDs show up as green:status
> and red:heartbeat and light in those colors. Forcing the GPU and NPU
> domains on and off switches their regulators with them, and panthor
> comes back after an unbind/bind. Headphone playback works with the
> codec holding the MCLK output gate.
> 
> [...]

Applied, thanks!

[1/3] arm64: dts: rockchip: fix LED colors on yy3588
      commit: 8b0816baa618652729f6ece18fc3653f74789f9f
[2/3] arm64: dts: rockchip: add GPU and NPU power domain supplies on yy3588
      commit: 399e46ea9364bbc1dd5974063f7736926031b02a
[3/3] arm64: dts: rockchip: use the I2S0 MCLK output gate for the yy3588 codec
      commit: 4a8e87eca56c366a7bf1554256d60bfa64e83a95

Best regards,
-- 
Heiko Stuebner <heiko@sntech.de>
