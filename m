Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797192978;
	b=IE6MKc+jjGXhMLahJYI393Ls3eDBDK9x4RxBPfFyLNgOx33bkfWWGsDeM6rVnamuyW69
	 UXrlRbT5CK1udRJWISnxULfMWJ+XngDYBrYNmuNQAPO2HiIpHKV29PF6BLmDY7LqkcOgl
	 wCICE2CbWDYa1bvnfqf9TEZ6EEd0risA4gfhU/MmeJpVG1EAEz8qTCu/vyO84Y78DX0wS
	 iUy/0D0qUblVFzUagqP+Y2YXlqfVMKpwnc8wPmNten+NlL96kiN9SXPCHPKgszdsl87qJ
	 deex73GCQKWBkYvt3uRw02Ka/35R7bYxcsVaz2uNyi9B3YjOMXExn6PTzPCq0CnYbGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797192978;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=KYl8XK/BsPpXmqY7lr09Qle8kIP1x5dXrkgtM0PrRac=;
	b=kD8gjbWfI0RQIDqKrlVjX9L0MTlzqnsyMUBm1F5o9x6isvoqHo8DZz/soN0lcMHJfyz7
	 e6rS8JeHDd21NvEJFaFJmhJNfA8ljbnO4m49f8qc/25N4bmEIvtzeQQtAt5r92omF+D6b
	 FigxOst/m2ziLQKVaRY56XJN8XxihiuYSg3DKU8pgwO9IJFy66jz6IH57AJlw63C45Rrz
	 WEC05Z6pDuq0xcupNA2ATxIiJ+FrzQsIGwy/NvCsx2fLOJOzBrDaOp5U2m2CfmaOH1GO6
	 mKenXwNUon7MFBU6H/ulEIL7qaEm9tIIF1lqoAnd6uqLoZVfbegCgKmjP/6WEYSzb3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Pu5H/LB+";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6A7F606A68C
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 20:16:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pu5H/LB+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95B371F00936;
	Sun, 13 Dec 2026 20:16:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797192978;
	bh=KYl8XK/BsPpXmqY7lr09Qle8kIP1x5dXrkgtM0PrRac=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Pu5H/LB+bSWYmll8Nsn+8OccKJ6lhSWXKcYjROjx89r+Hg8c5j9TC0iArvTRnn9ME
	 HvHbiYWI4PMzkLxi9JqKSSK8F2kebZKZkdeh3LH1tD8RQ0WMaLPt23Kyllc+65WYBD
	 jSzkVgDpf0nVvyf+20kgB7vkipwynB3WbRj3/6TwoceJW9pOxy8VMMWlSEz1abCV53
	 SNwDwAb52fvUwOXCE3VeDWaPRgmWpKFu28tRAaT7LGyyAnXLnXsdKzdPfWAbIFclhJ
	 PX3nHOxhyoXVN2+lMTUSjBX6Iy4QviR36UV3JJTZLaay+LKM8xKgIxU7znifnR3Aua
	 KFr28tehZorEQ==
From: Will Deacon <will@kernel.org>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Fuad Tabba <fuad.tabba@linux.dev>
Cc: mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	Ard Biesheuvel <ardb@kernel.org>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	Kevin Brodsky <kevin.brodsky@arm.com>,
	Vladimir Murzin <vladimir.murzin@arm.com>,
	Carl Worth <carl@os.amperecomputing.com>,
	Linu Cherian <linu.cherian@arm.com>,
	Yeoreum Yun <yeoreum.yun@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] arm64: mm: Fix a TLBI operand and a TTBR1 write in the KPTI nG rewrite
Date: Sun, 13 Dec 2026 20:15:31 +0000
Message-ID: <179717974971.1335841.16003101612599210423.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261203132517.428942-1-fuad.tabba@linux.dev>
References: <20261203132517.428942-1-fuad.tabba@linux.dev>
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

On Thu, 03 Dec 2026 13:25:15 +0000, Fuad Tabba wrote:
> This series fixes a TLBI operand and a TTBR1_EL1 write in
> idmap_kpti_install_ng_mappings(). Both came up while I was working on
> the ISB fix to the same code [1].
> 
> The first masks the TLBI operand in kpti_map_pgtbl(). Its upper bits
> hold a wrong TTL hint on 4K and 16K kernels, which can leave kernel
> mappings global. I couldn't find a CPU with FEAT_TTL that requires
> KPTI, so hitting this takes kpti=on. The Falkor workaround in
> tramp_map_kernel has the same unmasked operand. I left it alone, as
> AFAICT the CPUs with that erratum predate FEAT_TTL.
> 
> [...]

Applied to arm64 (for-next/mm), thanks!

[1/2] arm64: mm: Mask the TLBI operand in kpti_map_pgtbl()
      https://git.kernel.org/arm64/c/2c38d0b69572
[2/2] arm64: mm: Convert the temporary KPTI pgd address for TTBR1_EL1
      https://git.kernel.org/arm64/c/e43072d656fa

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
