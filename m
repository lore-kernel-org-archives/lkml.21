Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263967;
	b=aKeuB+bwtjqP+u1zdrnFbZS3rLv7gziusBOKT800Q3ioiheBmHqE9bD35nt/cqx/hNnp
	 QRnzzEMJ2Dn/8F4abiPZnODAXszjpubg9A5rgwpBm3bMpP0GCRGi3sbwlg2KovKpvS67d
	 DldDJPq/6NSsq2izcqw5BdDWcjBiPQP99fktAwmT84FaRqsHH6Od9GHTysf/A9ENhDVqE
	 XFrWoigK6B89br/ANulNHpzyN75nGWd3kHZZZrhYYHJWPGsqF5AwtrGnsmt2uVCpDAyss
	 +Ypjy9HminwbKcBn3O40874PuQTGcQiy9fEp1F+yOdLaK4/6dbIjfTW0YwtulhiB2kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263967;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=5q/k/KKQzB/j6TnuLNcckkJe3eXdTdlIUhGiwVyrOZc=;
	b=Fx4CEgWDylnXuSzlYY2CejyShUa7MtaAgN5clKyWVI2y/wyMgfP3qRBSavDm5x+Y4v9d
	 nABW9UJ9B7t2JY8Bbcz7a473+vcgaekh8a8J37LmE9WN+EoB9HZbVUa0z+jbrSiOKZVw6
	 bR12ifLtqC9pzqAGjBnP8bREI0TO2zKLilOk0vSR6Y+uPRSmyKl9Cu0lrGDE20nOtZzem
	 dnn9fL2FKMA5TKRuYxfj0FyKD0V1KHVHJ2/DwznXXwlQfhn1+qyEzbYEg68kMnyf57l/+
	 6eX8iEB8nbWg3wtJLDU16LJNHR9vPoe/UHma9INJdyWbDwV4z2J4hcEBHro9L7HJFXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oMtHh4kr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EDA1606A322;
	Thu,  3 Dec 2026 02:12:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oMtHh4kr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59BDF1F00893;
	Thu,  3 Dec 2026 02:12:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796263966;
	bh=5q/k/KKQzB/j6TnuLNcckkJe3eXdTdlIUhGiwVyrOZc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oMtHh4krQfW9WGF90p5TXTMlcLwU2UX5GxnM3UkW3oGKu73vizG2c/S5Jb6pBf8Fn
	 4PN11Mydk6X2W1dctg9ZrSmgsK1jjJMx3Q7s/yChjFjX6s7LyeiEYCtF+pEhRAK2pC
	 9cxJYyBO5kMLTKr6HI7b8CxGgd+7GMruzdMplR66cMhkMGwGfz2+1a6gJDWDxr7W9g
	 6uE7cnL6amhfFGaNa2Haxfuve+zOVsSw5HWHpc7Pbucwyqh0qzHLizoasmXR/MlIrR
	 IDkkGUKdlFBn3D2T9+X48a/GFeWr/icW7+trCxrzvTSyh43/Q1zKjE9q/S5Q+Yx+Ja
	 v+QDSpx/rueiQ==
From: Yixun Lan <dlan@kernel.org>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>
Cc: Yixun Lan <dlan@kernel.org>,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: (subset) [PATCH 0/5] riscv: dts: spacemit: k3-com260: Describe SD card, SPI NOR and MAC
Date: Thu,  3 Dec 2026 02:12:39 +0000
Message-ID: <179626379345.1499685.12049951132211865093.b4-ty@b4>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261105-k3-com260-module-sd-nor-mac-v1-0-138b39d74602@linux.spacemit.com>
References: <20261105-k3-com260-module-sd-nor-mac-v1-0-138b39d74602@linux.spacemit.com>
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

On Thu, 05 Nov 2026 08:23:45 +0000, Troy Mitchell wrote:
> The SD card slot and the SPI NOR flash of the K3 CoM260 module, and the
> MAC address stored in its EEPROM, are part of the module, but they are
> either described only in the IFX carrier device tree or not described
> at all.
> 
> Fix the SD card power description, move the SD card slot into the
> shared CoM260 device tree and describe the SPI NOR flash there. Enable
> the AT24 EEPROM driver and the ONIE TLV layout in the RISC-V defconfig,
> then let the module's Ethernet controller take its MAC address from the
> module EEPROM. Every carrier using the module inherits these
> descriptions.
> 
> [...]

Applied to SpacemiT SoC tree at 'dt-for-next' branch, thanks!

[1/5] riscv: dts: spacemit: k3-com260-ifx: Drop wrong SD card vmmc-supply
      commit: 24b91bbc03531421ac0db4eb5f07e7ccffca6f6a
[2/5] riscv: dts: spacemit: k3-com260: Move SD card to the module
      commit: 5b7b0614ab0550c704c411e4213d9a3405399a60
[5/5] riscv: dts: spacemit: k3-com260: Set Ethernet MAC from EEPROM
      commit: da3f64e708a342ab2804754fa26fb4a132dc1809

https://git.kernel.org/pub/scm/linux/kernel/git/spacemit/linux.git

Best regards,
-- 
Yixun Lan <dlan@kernel.org>
