Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797193030;
	b=qsGQeREhmrpg35EfJgrWwHv1SBRcZWIM2RHhIOHfjTTGkHw7HQe/UneXlHCZE+HCQ3/8
	 w2C6KiZeidsax9OfjMvXfY324RYN9qXs8+t+JEMt/b4oAzLkSNCiH2uL8JvU6oy4/DMgb
	 beVW+I1kvsSI2GtnM+fukQEEKWbyMEmKCMT/dnGEhF4eAJoNp7RuElA5lssyrCCtYtirm
	 AHFwGOgJEcno1NuZSS8clz4dNzzqsei5b026y4G6DUfAS9ojDA8qLriH8sEX8Uvr9GapX
	 MSp6jH1A/UPdjuc/R65jMWvG4CGArqpIZ2xGoeisXulcCIOccgaE5gSFpF2KK3dboqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797193030;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=8dn/phL2VpDQP1kMusdvPItEragC0Z+MXshxupqLkWQ=;
	b=wBk0kBvTZfq6OEcmfT0x13uL6c/y6GgX3IsTdF1d+5+qEMUsZHFkpHqE8sRHOQ/PQgjb
	 uXH1mCRqIfSEvVKZSELbw9qxnW9sdpIb9B4lvTYTdi32BlNtpv45uVX6UOnIrr8A58zdJ
	 f1x6hQQrqYIb999LOuk286kE+IIF4AUSvww5eM4fRsuYraiGP+DPacqLy02eXN4rJRvMm
	 Fp0PyqjW7bG3deiLcfnekJzBbycsvNfZebvUogBB7qyU9bQpV/D/DCScejkdnQC/W+6f4
	 UvIf4rFYyn84nHQbcACx7ToyxQSdOGtbPY/jlFO2Vz+qm3WDb+WFsH4CQXdywOlqNiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bV4iYeBQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95B9E606A68C
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 20:17:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bV4iYeBQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7092C1F01569;
	Sun, 13 Dec 2026 20:17:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797193030;
	bh=8dn/phL2VpDQP1kMusdvPItEragC0Z+MXshxupqLkWQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bV4iYeBQiFuT6lFfeCbD3/kH80RLwGcRXL09yGB86nNrU2Nw+BMZ6Vs3oGnBkULDM
	 rPWxhsijZxHCB0q6c3Au/T3lMKV0oCsk41tx4b90ZqO14Na9CBSfFkwfxOAQPqd/W+
	 MXPCXmCyHaa7ycMgqMeUNa5wtyX1GbFrOHWt9W71trWC/mYljq7eUNAF34aYcqeUij
	 gViz1yYNz20FsD/QUDowsfnBXG7YPuQ+zcZUdK4wOI7tuhf54Plq4/5dBhUkgN9vw3
	 aUMTFrbg+dxFiQjL2pgtAElgC0xBLtWZ0eoN03vYplYloLQVXyw1fotpyyR0VtyRKG
	 VGW3fAFdJMzxQ==
From: Will Deacon <will@kernel.org>
To: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	Vincent Donnefort <vdonnefort@google.com>
Cc: kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	fuad.tabba@linux.dev
Subject: Re: [PATCH v2 0/5] drivers/virt: pkvm: Protected VMs with PAGE_SIZE smaller than the hypervisor granule
Date: Sun, 13 Dec 2026 20:15:51 +0000
Message-ID: <179717196380.1160185.17177420984580972967.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261124164446.2371939-1-vdonnefort@google.com>
References: <20261124164446.2371939-1-vdonnefort@google.com>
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

On Tue, 24 Nov 2026 16:44:41 +0000, Vincent Donnefort wrote:
> This series allows a protected VM to boot with a hypervisor whose
> protection granule is larger than the guest's PAGE_SIZE (e.g. a 4K guest
> on a 16K host).
> 
> This is best-effort: non-granule-aligned sharing requests are rejected.
> In practice this works because only the swiotlb is shared with the host,
> which is allocated early and large enough to be aligned with the
> granule.
> 
> [...]

Applied to arm64 (for-next/coco), thanks!

[1/5] drivers/virt: pkvm: Make pkvm_init_hyp_services() __init
      https://git.kernel.org/arm64/c/2b21a4a710d3
[2/5] drivers/virt: pkvm: Make pkvm_granule __ro_after_init
      https://git.kernel.org/arm64/c/d4c2e1fa9bb7
[3/5] drivers/virt: pkvm: Handle a granule larger than PAGE_SIZE for MEM_SHARE
      https://git.kernel.org/arm64/c/25d3a21c1a80
[4/5] drivers/virt: pkvm: Handle a granule larger than PAGE_SIZE for MMIO_GUARD
      https://git.kernel.org/arm64/c/3a2c1266704c
[5/5] drivers/virt: pkvm: Allow granule larger than PAGE_SIZE
      https://git.kernel.org/arm64/c/e89c5380e5db

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
