Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796264337;
	b=eczGrNRMjFMUvsEWDCS9nM1bkawU11b0FqHcCM6fUDyzmM2Q1Z9n4i46YSelq+m6X6MF
	 tciT/+OW3CyQsq6oK0kPtcjwzUmMsA74gaXxqBvntJww6VtYe8hBcW3YJm67q+5Rap8pE
	 Ph3JiH1ei6FY71+/C1Eg0Lh+PisFXA2wZowTnOyb6g/pgvH4DNrAcB6U5xCm7O8Qm4JwO
	 dMKPmlzOmi1CzNUg9euoJ7F7MBQbRXL2Us8HomnNR+nGlavXkMG5Lz/ktIfE3o+0nB4eF
	 LnPAbLNWlJjAXdMgEr6BH40JW7hju9nJbD+A/zHouc7VJvEDavVTLyp71erJk97Vu2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796264337;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=GM6Q3mtt+4C+9xuxr3D1i4KT/5Xw79cR9+q4BS2QYZ8=;
	b=kkaz3kFwJzJQopNxa8VAQ5sjfnQi2UU+ioE3egyNLG0T9vd3+p1WkqY1dK1+v28uiPu4
	 fTOB7ZMbApCblOl7E2mA7Fn7lloYgEtc8sEEdvRgpv2FybReQVk3C/rxiBq3WTKkFkWaZ
	 unltJRQagznx3mWIfGDipqquyubcu3wNe8lHlioxfxO0BNQIltjcFrF80QmlkaXvnA/wt
	 cBjkGbI8IBxTWOQGJmJhDZMWnUlKyWIYTtTOHviZr0zNZeKi/qi45LYLQH0nAVFPryRIT
	 kZsiKr8195GoKZ0LMv3VlUKfksg34WL2RKV9J9J7HzcGL6OubJaIcXVpEIvjyAjD27w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MHE0i1gs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABBC5606A32C;
	Thu,  3 Dec 2026 02:18:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MHE0i1gs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54A1B1F000C1;
	Thu,  3 Dec 2026 02:18:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796264337;
	bh=GM6Q3mtt+4C+9xuxr3D1i4KT/5Xw79cR9+q4BS2QYZ8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MHE0i1gs799eSoyCbl/w7lj1PwrAEVvUdeBrhfl1tlRz4Imw/lM2/X9QNF+Hi795B
	 1BzTDU79QbGFCtsA5guXGmuesoj4ogVkNEgaIuwRIgI9WYFcShtcBaZ16b9aH4qaV6
	 X8Lwz9YW+64CpJJi8Mea7CvLAlJkBnBGGCb3c9O5085NE5hRj31+H0jPiZWTyw50vi
	 2yYxN6TLqTwdOpipkDiL2iEPmz4D/SKz1gCy48abLSLpg2BKBlW83eJQMYV9pOpY6m
	 vAByr9BKp1yURoEaNl4aRWbd2L4SkBMW8/mdBOMdIhoZ6q6lXuqLujk3hwM2HGUBch
	 VNVhu1NQ4f+9g==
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
Subject: Re: [PATCH v2 0/2] spacemit: k3: Add support for BS01DCMA RV2768
Date: Thu,  3 Dec 2026 02:18:50 +0000
Message-ID: <179626422668.1504169.1088508087404605178.b4-ty@b4>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261113-k3-bs01dcma-v2-0-3f0de4a3e1ca@linux.spacemit.com>
References: <20261113-k3-bs01dcma-v2-0-3f0de4a3e1ca@linux.spacemit.com>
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

On Fri, 13 Nov 2026 14:28:16 +0000, Troy Mitchell wrote:
> This patch series adds initial support for the SpacemiT K3 BS01DCMA
> module in the SpacemiT Cluster Server RV2768. BS01DCMA carries two
> independent K3 nodes; each has a K3 SoC, 16 GiB of LPDDR5 memory, a P1
> PMIC, an EEPROM and QSPI NOR flash. The RV2768 carrier only connects
> the modules to PCIe network cards.
> 
> Enable support for the serial console, EEPROM, PMIC and QSPI NOR flash.
> 
> [...]

Applied to SpacemiT SoC tree at 'dt-for-next' branch, thanks!

[1/2] dt-bindings: riscv: spacemit: Add K3 BS01DCMA RV2768
      commit 9dc31ccce84dac22439d22ad28e40245ddc7b0ab
[2/2] riscv: dts: spacemit: Add K3 BS01DCMA RV2768 support
      commit 09f7db7039be6e22adc02e2ca906a8ad05dbde6a

https://git.kernel.org/pub/scm/linux/kernel/git/spacemit/linux.git

Best regards,
-- 
Yixun Lan <dlan@kernel.org>
