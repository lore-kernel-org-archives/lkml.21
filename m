Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796264403;
	b=adxaSzJI2Unpp06IRh6lI6Q8mFlLpbAIC8wFpv6GeGYTusHdkdjxxafVEZJEfFjgNQBt
	 EAjz+fewI8m2ywIK1TnbvYexw8PQD4TMz2puncbq+oltEKn7zvXfTw1FGlv4U/R5+bNmd
	 6lKUyixP6kMKfnMliFQOv55hJ8kBVzmoMldZEuyY8Cj3mUv4fkPFsps3d7jE9QQTgyZLS
	 RnaItIvmuOGkCLjmY2F1Y8BjqMWp1zrRvnWLpRbvjHm7A6bAf+7YUb0iDxrV+zD3mbgls
	 94x3L+WyQU1rUZrvPzPbaap4rrpi2xQND+sXqIZkVesdA7A3lac3qsSXyKndBxTvWog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796264403;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=nTSQDaCRc9t97HCMjsKHwpqW1khuTOJ7o6WfK3jh1uw=;
	b=BTTdqZcf0gaXxrDzInJF/KVdcMfoTfCJzAYdaJUoGH5iFm2TkP0g8miHZvFf85O0itL9
	 22hHO8S0THBzvpa0nQ2C0CZbgV4fSEJJhICHMEt7SNnidkKzP8Wpd06DMzms+36be+16S
	 Z29cks4YmcdvvBifHiIBiGHPdVX4ROUqk1aaQEEptnhfSvmeXzYTJgDh9PKTUjySkf6tC
	 fuqnwz9V/Y3YVj1paUmXjaxRVKb4VJIezHCU3E0bqwGXTMVdZ4246ipuWgQcFhQGxuHPT
	 VTaL+CjO3M3QpL2tm8svWtwlrOAl6O79lute6D1x9IZF3URQQQwBDGK78sbnrRe1g8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L7jtTZlq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 826F5606A695;
	Thu,  3 Dec 2026 02:20:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L7jtTZlq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 855F71F00899;
	Thu,  3 Dec 2026 02:19:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796264403;
	bh=nTSQDaCRc9t97HCMjsKHwpqW1khuTOJ7o6WfK3jh1uw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=L7jtTZlqwP6MmhjgnlEr2It67Z4c4o6gkMnLgxi72PxDQ0+NkLxq/t1/WTMyc79s1
	 bvaf05GYnnpt0jAcap6MHSzRe+9bLEZhJgyo9OdeNclOYpt4kv+4vpyQqnz+ine4iv
	 TiuWImMN92zzZHoD5+cMyRIKxoBt1VpuYSYJ78L2HOqaeC2gz9qjWIiP/QU/Lpw0HI
	 tohnC9mQhhIIC40ZK0Co+pPFAovajPUUlxjxNOmbmJFU7yJdLsx5c9cfxEf15P9tmb
	 pmTzSY/dyBybKOOnAjLkx73x9O5Pn1UBOjEpxCUBXTkBQHdLyy3Mmdc0y8oFz7Rpfu
	 oGTsyiuZxa71A==
From: Yixun Lan <dlan@kernel.org>
To: Troy Mitchell <troy.mitchell@linux.spacemit.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Sandie Cao <sandie.cao@deepcomputing.io>
Cc: Yixun Lan <dlan@kernel.org>,
	Alexandre Ghiti <alex@ghiti.fr>,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: (subset) [PATCH 0/5] riscv: dts: spacemit: enable WLAN and Bluetooth on DeepComputing FML13V05
Date: Thu,  3 Dec 2026 02:19:55 +0000
Message-ID: <179626436077.1505705.7636630993921466447.b4-ty@b4>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261116085725.951253-1-sandie.cao@deepcomputing.io>
References: <20261116085725.951253-1-sandie.cao@deepcomputing.io>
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

On Mon, 16 Nov 2026 16:57:25 +0800, Sandie Cao wrote:
> This series updates the DeepComputing FML13V05 device tree to describes
> the console UART as 115200n8, add rfkill nodes for WLAN and Bluetooth,
> model the 3.3V supply of the WLAN module, and enable PCIe node.
> 
> The series is based on next-20261113. The DeepComputing FML13V05
> device tree depends on [1]. The PCIe driver depends on[2], which
> in turn depends on [3] and [4]. The PCIe node depends on [5].
> 
> [...]

Applied to SpacemiT SoC tree at 'dt-for-next' branch, thanks!

[1/5] riscv: dts: spacemit: k3-deepcomputing-fml13v05: add 115200n8 to stdout-path
      commit 715a21ec2884bb1c832d1bc0c6b7f86e1d70471d
[2/5] riscv: dts: spacemit: k3-deepcomputing-fml13v05: add rfkill node for WLAN
      commit 557d6cda1ec5e39c72be24b7dc9828b18e3e1ad2
[3/5] riscv: dts: spacemit: k3-deepcomputing-fml13v05: add rfkill node for Bluetooth
      commit 442a9b7b365cf1c1f6384afa917afabc6f8a783e
[4/5] riscv: dts: spacemit: k3-deepcomputing-fml13v05: add WLAN power regulator
      commit e2d2c3b689275f270b4e122d9095c057e3573cc5

https://git.kernel.org/pub/scm/linux/kernel/git/spacemit/linux.git

Best regards,
-- 
Yixun Lan <dlan@kernel.org>
