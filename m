Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796264050;
	b=NvLhfB0AOhW2clYs/o/dMOgKNJOutckXJ2dh37O99TWQqQhrRv8Hj22yEYlR7vqEHixd
	 IfVzhLFMsv6SvmtlZp8Vfviyd6gYQfTIbcfnz5GPiz4DciE3V/ApDVsKatBKwGvkVaC0o
	 YQxY47R3KE6sr4bwoIA6wHv6N3aIfAi8WxuSLRBDcxAnQe4R8dMlaFQ9wSwmhNbpPpEUV
	 al9seocN0gf7cqLJjj7ZFARBLhqCZjAvCanLubvqh63C0dxD/hY8Jdz40bPY1ttRao2ef
	 6/yX5aglCu9aR04ObX1NwMdGQGGkO+DPRhBdx5EsgTYixskgBDnUkx7EyoEXm5cC7/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796264050;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=8YjokoRel06DnOA8MkzsNJGgNqabKmARInfR5ZvwXPw=;
	b=pptb79wazAlM8RcCOmy+xh62yqCL7n3savCBfFgYqWlXa2Oyykl29l52xYoBOVRbAHO0
	 WMPijZwX+YaA/AoIe4Ul/0GY53iRlbM7RKNTeC3FvLDWnLy1/WLkq7W/SjK/9t0rkK8ug
	 +JJ/IahnNE9M7g7hN0RnyESAffHG+KXmQj3etcPKHM4VZAG3LL8mu7whBTH2tSc2GnK3O
	 4OjbQTbUbGnf6VRAfffa5HXEQYjK+5B870nfHE4Fr1pEXeob9tYqwP+4KVo8xp/Tn4axm
	 OTRIZQffoBVMZJIGGfyQ/Cbcv5cSK6HwRB/Bkq3CBXRkBsAx0EZd3YTabCpusuPN6lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hTWjlz7W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D630606A322;
	Thu,  3 Dec 2026 02:14:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hTWjlz7W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4D2F1F000C1;
	Thu,  3 Dec 2026 02:14:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796264050;
	bh=8YjokoRel06DnOA8MkzsNJGgNqabKmARInfR5ZvwXPw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hTWjlz7WeTyi1vZtgSWmufyW1Zy6oWIS5bMerVx/3WYboc+fxqS5RB2p4LPQHh4Pu
	 dkejzcLxiEQ0c0orBfraCo+xH4s4nkRnSZYl+Xi63amDEmoZ0CeRBM+HeszImKOet9
	 cRYNcmgHJUXBVQ/Q+pUfucQrTsXfMh0GkgbuvPyfOmeVLBgoGzFXBlw4TsLKhsR1Vz
	 ax9bsSIT50z6+RZ7hr9mg1cR40ldJDNmG6Sj1eLSCCFxagP8wX9na8O/Hh7TrYGV5S
	 DCaj4+z73bgFVAS7a1742CZL5EunUwq0NBIB5biKPInT0fQQMVUz7HgfBQFAG4p5b1
	 Eku3TTkhnkOKw==
From: Yixun Lan <dlan@kernel.org>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>,
	Yixun Lan <dlan@kernel.org>
Cc: devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/4] riscv: dts: spacemit: Some minor improvements to K3
Date: Thu,  3 Dec 2026 02:14:01 +0000
Message-ID: <179626398284.1501460.692683073389952154.b4-ty@b4>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261125-09-k3-dt-minor-misc-v1-0-dd887a8eb326@kernel.org>
References: <20261125-09-k3-dt-minor-misc-v1-0-dd887a8eb326@kernel.org>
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

On Wed, 25 Nov 2026 07:46:13 +0000, Yixun Lan wrote:
> Some misc changes combined in this series, the first three
> patches are quite minor and obvious, the CD pin patch fix
> an issue in U-Boot side which request explicit bias settings.

Applied to SpacemiT SoC tree at 'dt-for-next' branch, thanks!

[1/4] riscv: dts: spacemit: k3: Rename PMIC node
      commit 7014d2653ac9309118a71fa8002acc9f8c04d0da
[2/4] riscv: dts: spacemit: k3: Use Pin Macro
      commit c3e12d0df93a3b5750b2d99b10b4100ec3fd4485
[3/4] riscv: dts: spacemit: k3: Add alias for MicroSD Card
      commit e1b2bedbc5143380458e1945b50ce5adc1996047
[4/4] riscv: dts: spacemit: k3: Set CD pin bias
      commit aecfbc28a7012c0995e8d384ba17966b08fc81d4

https://git.kernel.org/pub/scm/linux/kernel/git/spacemit/linux.git

Best regards,
-- 
Yixun Lan <dlan@kernel.org>
