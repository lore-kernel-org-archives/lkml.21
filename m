Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280666;
	b=ylEofmYOnVSTxnw3O7denGIgzW732uiAD0ySNOGh0Sk4r4UpEKIUAN2PCABFCGePfFHQ
	 fy5oO/VlMj989mxbjakiTRhRy0RdP9PaHOVolsXOvBXolT6e8/wO7ND76PCyHuQM3AwDK
	 60c6K8cJYVyFIvjoQr5ICHchT924VufdEh788bxnp9oX9Y8XPqrjDfwTCwEbaSOZZGgMA
	 gvt9cVRg/KuATfUegwZbuHzmWhVh6lg8y3vw3/l/pPjObKbPthSo/wCW4ZgfmCM2XlIPm
	 HRHg6Tt/OTRAVsaYeUuwFBiFBbS008LumkttQ5sjk6VFGm70J/zfFFl0EHLBiVLqbLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280666;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=A157f+DZlVa1g2LycB4dp+rXutg8iXV0dt2MVKoXQDY=;
	b=pgznjjfPyf3hHhgKBUoF9yI2lTPxvsHUGXw7w94mSiFMBT/dgxiBlicAsioPEtNvrNcL
	 7SaTRnH1DnZ8++1ZP92UlCBGgne5OHtgabUV0IngaWw38AD/qqes27KGnMmcuTw7jFYqv
	 3CHf/afvqVcW74ymX2pDlPc/FL+jMfu8rERFKBYeXFl4jhyPUVukeoRMZgamlVNOpoH7X
	 pOvTJGzcSnQtBwpBKE9/h4udY9Zw+sFmjZn0vyMUcv3HcfsDao08RWTKMuoY0dUiErDhb
	 hsIMFPHBkz15yWlg0g3QjHloZHtmJwOuUvT1pdth5ZNuET1qxxyNhVH+lRcaLTLdalQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TQUWMKIl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B844606A33A
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:37:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TQUWMKIl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4CBE41F01566;
	Mon, 14 Dec 2026 20:37:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797280666;
	bh=A157f+DZlVa1g2LycB4dp+rXutg8iXV0dt2MVKoXQDY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TQUWMKIl/TYNBqgEUSAIb8vYIJGDZ8L94fPMOp7qZkhoitnVGEi95MYQJ0vyqcq1Z
	 Yg07DhGDHSxXgwbNj5iNIPS6D7UXABg/wDj6Voo0yN8uI3CLICogUXMsYMllTRSUFc
	 az0PnZQP/d7kxi/D9/9JeZxaXpnVXikoX9JQjSMOyH1+CrN3jyJhwGD7xPmsEGVcml
	 FMOqh9jAsTDyRC5UDoYh/q8YcqkLCSfsCVazjLoKvI5E3d0R9x7azCZicg/o43a3gN
	 0O6Xtx0jfFYR8AI+VvGzHISu3ZPuG9o+zQn05Rtx5OdK/ZEq4LmtOTxL/7o1lft1a5
	 hyCpgvfwVHhRQ==
From: Will Deacon <will@kernel.org>
To: linux-arm-kernel@lists.infradead.org,
	Beata Michalska <beata.michalska@arm.com>
Cc: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	Vladimir.Murzin@arm.com,
	christian.loehle@arm.com,
	suzuki.poulose@arm.com,
	xuewen.yan94@gmail.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/3] arm64: errata: Update AMU workarounds
Date: Mon, 14 Dec 2026 20:37:24 +0000
Message-ID: <179727119956.4171064.2289305485240615024.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261112191211.3336725-1-beata.michalska@arm.com>
References: <20261112191211.3336725-1-beata.michalska@arm.com>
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

On Thu, 12 Nov 2026 20:12:06 +0100, Beata Michalska wrote:
> This short series updates errata for AMU core & const counters.
> The last patch in the series tries to optimize a bit the paired
> readings of both counters, so that the workaround checks do not
> skew the results. It is also intentionally the last one, as it
> will not apply on older stable kernels.
> 

Applied last patch to arm64 (for-next/stragglers), thanks!

[3/3] arm64: topology: Reduce the skew for AMU feedback counter sampling
      https://git.kernel.org/arm64/c/8fc24d32a371

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
