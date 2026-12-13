Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797168232;
	b=vO85l7hOg+L0T0Mwj7GoBY73+B3NdSTJlfFDOYTQ0QnavwiV64EbO+NXKvppA1tRNbbj
	 QJx6GTwpXdsV99i/nCVmQqIifR3keLHmvi42JjFrVZbMz3VX/tMejvfJ/o0xD5UeZ4UVw
	 UsHy5f2PMdoauLouMsJ2lmbDZ5Ynep6Rbrv+G3L7smtdcLMyY07XUR3VOzEWMCsOIhiYe
	 h05qnOxAci/DaP5AdskPf2kaDixtp4zWcV2MxiRS8JIrpZY16Ny46tjNePCv+ixgYZf/M
	 1PSbh0MBoB7LmX9CPE37i/kKYMZUlgPtUmc+J81M8yJ2drI3Ia0Q2A0PCeKUoxt/Xmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797168232;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=yzXHfiC7JFKuPcl7rbqgkwUzEWj07BP02gsvQukN/7g=;
	b=yOkx58c4ghgzugByftcHyrmJndm6QMs34C5qFcoCAnkS6N26yBS4I28mChxe8HF1ZKLM
	 rqU5ZeLunWHtKCeLgX73pnyaiGiIGq/nWaTSDz5Shmf7G3j3ycMtsQh2UPzSnzqPrUxgK
	 /WGk2VvwXlj0EuJBuNIxQ41zPLn4mXYXpA517QmDNLJGKblyYI7C6uvODFGnvI8WxRKMz
	 xFk8qCz82aZ2XZY9qgdAaRwA9Ho2MGNCSbfzCt/XOmybgiXkK0U+9Fc5vZRi4xQ8s0Vsc
	 DrmXbD7WMKni7yp5z2+DVVTA0mEvkhX35NYMJsWUnaXj93Hyk1AP4nEsEY4XDmfHKYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VgTm5Yr0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08371606A31D;
	Sun, 13 Dec 2026 13:23:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VgTm5Yr0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 207EB1F01579;
	Sun, 13 Dec 2026 13:23:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797168231;
	bh=yzXHfiC7JFKuPcl7rbqgkwUzEWj07BP02gsvQukN/7g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VgTm5Yr0SbVLSVHHCKXi5s4iz0Z2ZLW0tAZ+yejVUJZRo9GxS6nWk0D4xAc3qJi9M
	 VqbFsoDSkiNl3SHMZ3XYf23JoGxyJbgGlhu0LwaEQ8z9I6h2bUmFm1wqil5jSv3vrZ
	 jSTjIuRxu7XTFxJKNiihlVIu7Hg47S2+wLDmPHyP0VKEb6dPpQQUJNyiA7E4BmUFei
	 6oxuzqXIdSY5eDwm85IIXiklNdBSBVxxE8MPMTQpU+jbIg5CC+acJ2ym24vEkNWPQT
	 G3OVovY2iXYWyYPwjWgZXoR86vYhUj7gg8jzkvZYAf/Vm6Ttk7+j17Rblw8J3L+6gr
	 dy9Tg22Pqv8LA==
From: Will Deacon <will@kernel.org>
To: Catalin Marinas <catalin.marinas@arm.com>,
	TAKANO Mitsuhiro <takano32@gmail.com>
Cc: mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	Marc Zyngier <maz@kernel.org>,
	Zenghui Yu <zenghui.yu@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>,
	linux-arm-kernel@lists.infradead.org,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/2] arm64: errata: Fix two Kconfig column entries
Date: Sun, 13 Dec 2026 13:22:49 +0000
Message-ID: <179711426813.3218299.10036357615788026606.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261124154446.1094507-1-takano32@gmail.com>
References: <20261124154446.1094507-1-takano32@gmail.com>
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

On Tue, 24 Nov 2026 15:44:44 +0000, TAKANO Mitsuhiro wrote:
> Two rows in the arm64 silicon-errata table have a wrong Kconfig column:
> one names a symbol that does not exist at all, the other misspells an
> existing one.  Both changes are Documentation-only.
> 
> The text was written with the help of an LLM assistant (Hermes Agent);
> I reviewed it and am responsible for it.
> 
> [...]

Applied to arm64 (for-next/docs), thanks!

[1/2] arm64: errata: Set GIC-700 #2941627 Kconfig entry to N/A
      https://git.kernel.org/arm64/c/bac6b5abb969
[2/2] arm64: errata: Fix Falkor E1041 Kconfig name
      https://git.kernel.org/arm64/c/ee4f025736b1

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
