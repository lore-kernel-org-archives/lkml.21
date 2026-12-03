Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796264136;
	b=cQ7sQy86VJygmQS2knMSsqcqucIhpwE4VO5zAaLL7kmDmXdGZSk7ObfzUGJ9DDolm50S
	 l8e4Me3Qwzy0kIcaJ19pI4Az5rxR3HXjtr7xe6gqmW0gvA2vm6KDXeGyjpWuL5LXRJB6q
	 u+2Du7Eou0DBjMyzOo8ifbagqypSvw/kDrDYQ5cPP5Skfw3hnxxveSRAUT4Cc3a62wE1R
	 SSfqhxHs0CSLrEwXbTGFPEk/Y0CkqwrkSiLTsvBm7NlIUN/MVtBf7D6bKsKr60OnPgu96
	 s3lHHhf1mi5HR5Q1UTdDZVHGFdG0zx3Jy7nOBqunvSpSSSX6WKZG+Qwt4NY+BJl2hmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796264136;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=8IFWenM25AvTNvma22yCVKbMzZoxI3SoEh5TyOzyJJk=;
	b=rKIQnWij9KyFXR1xO+Yyx8RflAUWMnEZ05JKwVuw8v5Hk305Em2/k07BKidwNgMIdSjq
	 cSMLl+2q3MwaBzEl5FwXndi5Kn4aKI6evA8yt6/Jtq+LwQT/VAEOFanAWPkGjo4o1ypNa
	 K7hMvnyotxbPlVt3IxloVFTu8uWMFRNmMKSTpbgsVXrQ6fbeolADSslzJSFu8js6Sk7cf
	 8zPbmnqvyM6nxil1+dVLsTjSPg9mRQcJ2SkmVE5WSeax/BGDOJneydN150MlglFfziaFk
	 HVIUSTSohYzDOLv1lKFGX2ogJTmDXMIKCvgF3rp0oON2RQmTzNl2RfbBwu6AgGtiHrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PtAeMsma;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88BF0606A32C;
	Thu,  3 Dec 2026 02:15:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PtAeMsma
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8B691F00893;
	Thu,  3 Dec 2026 02:15:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796264135;
	bh=8IFWenM25AvTNvma22yCVKbMzZoxI3SoEh5TyOzyJJk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PtAeMsmaM6fbWIY5SjsaAPtTMA64dAXiYGDIsY+S6eFDREYClHEH+rpt1QobSICMa
	 W27wn/5xtEnBoakTNX1HzKdUr3fWH12/0llN8aMrqtnLEv3cEwoe1ZoQIzUh/XCwxB
	 eigsk0q3GSJkXVZ4XdgQuleVRAjr971vxoD/QDAObTr4X7Ey+1MB7UJBBhB0psQUD9
	 5VWiziz3aeKHLsR6JyCBvjEINWxhmIQp6EJcREis7jOpWuEJosbZzCTi33px1REJyZ
	 hxZdScRRzkWzx+x+ljufFEmwpUqqAfR/UzhZcp4fBCFv5U5DvQVgnNKU7yA9vtxIUx
	 tCt0h6Zxc9KAQ==
From: Yixun Lan <dlan@kernel.org>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Guodong Xu <docular.xu@gmail.com>,
	Yangyu Chen <cyy@cyyself.name>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>
Cc: Yixun Lan <dlan@kernel.org>,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] riscv: dts: spacemit: Add K3 CoM260 TQ support
Date: Thu,  3 Dec 2026 02:15:27 +0000
Message-ID: <179626410387.1502722.4012324169489042731.b4-ty@b4>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261117-k3-tq-dts-based-on-com260-v2-0-68b337bd8938@linux.spacemit.com>
References: <20261117-k3-tq-dts-based-on-com260-v2-0-68b337bd8938@linux.spacemit.com>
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

On Tue, 17 Nov 2026 08:48:50 +0000, Troy Mitchell wrote:
> This series adds device tree support for the K3 CoM260 TQ board, a
> K3 CoM260 module on the TQ carrier board.
> 
> The board uses the CoM260 module description for the UART console,
> Ethernet, module EEPROM and PMIC, and describes the carrier's Ethernet
> PHY LEDs.
> 
> [...]

Applied to SpacemiT SoC tree at 'dt-for-next' branch, thanks!

[1/2] dt-bindings: riscv: spacemit: Add K3 CoM260 TQ
      commit 173312e66fc714576d5abb4b80c28e25addbbc3b
[2/2] riscv: dts: spacemit: Add K3 CoM260 TQ support
      commit 6c3b185d39d2fb8f59d772882e411ed0108408d5

https://git.kernel.org/pub/scm/linux/kernel/git/spacemit/linux.git

Best regards,
-- 
Yixun Lan <dlan@kernel.org>
