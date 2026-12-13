Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797192996;
	b=RyUkqjj4Zlz2CDqYy2Posy0gVhXO8rKEFecPcO1XDorjd4vtLPKnZPTYLDS2smqQOlGo
	 XV5LyXVqs0BCECIVbeBVEXW74HcLiF1oVGUxHvpfp9GdyN9UTFulgEtgseDgLOZlwWt9V
	 i/25/3hUJUBttfZ/IGSfLHdzMJwGgtBUEP0TGOeon1zpSHUrTC2djtviWjM5hkY2iG+7f
	 Rn0Bw/JKMqXx1K8u1Sb94wqtKaLQav+zjmYgFlbB8Qo35SffZAX1Qbnngvg1P8zm4hlsO
	 kGLbI4QRngEQbkA0EhK+dLGTjz1H+MX86TAxVqswypf25exG/MipbVsJlrEtWP6EIKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797192996;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=OVjbZzM4F6HhYUJpZ1M2LSVReGucU9TrpVNewP2F93g=;
	b=oIPsgmISszDTgVz2YQnokSth35NtB3HUsWBrefdArsk3K6ssipXQniIZwmnjwI5J76kr
	 7tknHwPOgchJOEf/HlDN9nkm+3pP1qjqArR/FWCP5hw3XB6ODnvQnany25kA9Y93Oiqqu
	 xfmz5oeNflny4zIGuaetPaDATutxTRHWdoC9bbenBdmTEhdmQsSuqE5ZKlCCVPZuuAOxL
	 6OEzlcGsJe5tjSm7qH0HvulmlChLghf7AoWWOI5GlCnFx1Hhm0UFAnRXt/CN1tFwUSJ3y
	 3XWtGLaQlkz20LYAP3JXlTbi+9wNWRIcQrTxDeEZJStJv4eSE/ceUwNeZQKoEEDEOmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ir4sfY9K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0BD5606A32F
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 20:16:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ir4sfY9K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1B671F01566;
	Sun, 13 Dec 2026 20:16:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797192995;
	bh=OVjbZzM4F6HhYUJpZ1M2LSVReGucU9TrpVNewP2F93g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ir4sfY9KpQ4dLs9beurZ+kRfvONuUxaDcNxPvlfT7Xqh6v7tvoV6Jhhgwo/HpNyKt
	 +E2CDSnRU7jcR3du3z9xabuTiyyVbb2dawTEJwe0o1ZzfO275jYAkBYtEMY8I4jfr+
	 MXOiNH/yR+TBAF55xld9of8+0HOZpBys/CwGQ2QTYNkvnrgKMiZ8qPI5zbmD5JwzFK
	 i2LiNmNlv1wqMvYP7RYUwrG3zv9m67CJRKNb/Ho3tZiGdKr6jeOv2PqGiDD9U8jLaV
	 lC22Nvy0/zCXpT9E0UIKzRM+bat0gGxqp6+2rj9WZKaQ9YehtAWYEoNNKLrYGSRMa+
	 KZOjngUOhopNA==
From: Will Deacon <will@kernel.org>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Mark Rutland <mark.rutland@arm.com>,
	James Morse <james.morse@arm.com>,
	"Kiryl Shutsemau (Meta)" <kas@kernel.org>
Cc: kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	Jinjie Ruan <ruanjinjie@huawei.com>,
	Vladimir Murzin <vladimir.murzin@arm.com>,
	Ada Couprie Diaz <ada.coupriediaz@arm.com>,
	Marc Zyngier <maz@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Liao Chang <liaochang1@huawei.com>,
	Ashok Raj <ashok.raj@oss.qualcomm.com>,
	Doug Anderson <dianders@chromium.org>,
	Yin Fengwei <fengwei_yin@linux.alibaba.com>,
	Pengjie Zhang <zhangpengjie2@huawei.com>,
	Cong Wang <cwang@multikernel.io>,
	kernel-team@meta.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] firmware: arm_sdei: Fix NMI backtrace lockups on idle CPUs
Date: Sun, 13 Dec 2026 20:15:37 +0000
Message-ID: <179717256420.1213599.7828754536228041342.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261124194707.1030653-1-kas@kernel.org>
References: <20261124194707.1030653-1-kas@kernel.org>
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

On Tue, 24 Nov 2026 19:47:03 +0000, Kiryl Shutsemau (Meta) wrote:
> The SDEI NMI backtrace signals event 0 to every other CPU, including the
> ones in a power-down idle state, where the kernel has SDEI masked. TF-A
> acknowledges the SGI behind event 0 on a masked PE and never ends it,
> and the PE takes no Non-secure interrupt again. Jinjie hit it on a
> 384-CPU HIP12, where one sysrq-l locked up the machine.
> 
> Patch 1 keeps event 0 away from masked PEs. Patch 2 sends the regular
> backtrace IPI to the CPUs that SDEI refused, which wakes them.
> 
> [...]

Applied to arm64 (for-next/sdei), thanks!

[1/2] firmware: arm_sdei: Do not signal event 0 to a masked PE
      https://git.kernel.org/arm64/c/5d5d43296078
[2/2] firmware: arm_sdei_nmi: Send the backtrace IPI to CPUs with SDEI masked
      https://git.kernel.org/arm64/c/f9b4bfee3114

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
