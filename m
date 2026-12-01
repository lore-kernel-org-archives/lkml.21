Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796168056;
	b=rpw2MK6SXNvHCBEig/cODMWT9/tRMW3tosVZ9n1wuMSNcPcqYC6uMYb7SJsAHKVvwgdF
	 nRAw+B4ywyXpcBlMaLJDnWPFwqGJypxHhuGAnKbpwPfH5ls3gbr4n+1sNV6zcBtMxx7Ym
	 vRNqtH1YVtUQHjKVEA3/T3PegKqFLfJXkHBJAGOHzx0WCg0USyvPUjqMimhEK1JyjVdr5
	 qf0D8Ce7dNB0gwe+KDZt4u7DdiASCqPDuwYF9PISuUJNNXt0C+SxqIBRVMisA7riPDL5J
	 VIBMEvEu4fLUIPlnqOyKYtRY35lj+oN5Tq/XMiYk0WFU+HqCMxonXFKsRkMYqh62rhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796168056;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=iSeFX/GG4jR2J9HSbtZcJE7aGhpHBluT0QMRk4o3i8w=;
	b=XkPJ09PNS6huhDzMSFkhCqMitwdG7/m+sqPE4U2NhaIjCt04aS1H1/F4t5En8erYlkUI
	 YMYey3zKNPazGsiWKEnTp/j565cYzWPxzOAiGZo1lix4liB79Lp6d9cAb4N5OmPxXG2UB
	 OEVJdGRLRTG1GW+/3cnNtjFDypKCJpUf5fsQX3kyYIVkWdjT0bX5o34/vWTjT9AXnDgJJ
	 KrnieJk16lkkBDA12JOujyaYyW1grOG1Z2HNqCverJ9KsWBTRd7lrO48DiuvQKh8zDodE
	 1J35a9ycnvFjOxw+1tghVLP5tZ81uMYwut1f1Jz5pZ/imcJWlSGrM96B5MYL2F/cHOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rv0x9fOf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4401606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 23:34:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rv0x9fOf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A67851F00926;
	Tue,  1 Dec 2026 23:34:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796168056;
	bh=iSeFX/GG4jR2J9HSbtZcJE7aGhpHBluT0QMRk4o3i8w=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=Rv0x9fOfqtG4VTCzWXZO8b26pkaI6GnVcZqUs/0C260wBWusPMApwRsQ0PubWjU3/
	 cjLu6RxgrWDhL8Yo1MheqXOPu1+6Z/i0WueKbp1sA/mZOV3rAT11Db7jeFrGHzgWId
	 X1kdEfL8WoNBO+YR7q+TRJhu4GffIpchtO+stzQRBHJp1PBixFmkiWCk/zvWU61gwG
	 aveG2/VfG15uWK/Hoxy342qdABBluOJ7lOV4fBKrBF/ghsh4VBVozsVdYqXFwp2C16
	 XkAYbR1j5nTfG0BlJ7r/fgNW11ybLT6hvJhQUnU6IBryEMN7d2OlWZ/VG74pCZowkf
	 5qFV0EpbWWPBw==
Date: Tue, 1 Dec 2026 16:34:15 -0700 (MST)
From: Paul Walmsley <pjw@kernel.org>
To: Anup Patel <anup@brainfault.org>
cc: Paul Walmsley <pjw@kernel.org>, Samuel Holland <samuel.holland@sifive.com>, 
    Atish Patra <atish.patra@linux.dev>, Palmer Dabbelt <palmer@dabbelt.com>, 
    linux-kernel@vger.kernel.org, kvm-riscv@lists.infradead.org, 
    linux-riscv@lists.infradead.org, Andy Chiu <tchiu@tenstorrent.com>
Subject: Re: [PATCH 3/3] RISC-V: KVM: Decouple vector prctl state from VM
 ISA
In-Reply-To: <20261007085126.222688-4-samuel.holland@sifive.com>
Message-ID: <339ed7fc-99e0-3c1e-516a-12037dc04ffd@kernel.org>
References: <20261007085126.222688-1-samuel.holland@sifive.com> <20261007085126.222688-4-samuel.holland@sifive.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

Hi Anup,

On Wed, 7 Oct 2026, Samuel Holland wrote:

> The ability to prevent userspace from executing vector instructions was
> provided as a escape hatch for software that was broken by adding vector
> state to the signal context. This was hooked up to KVM so a process that
> could not use V in userspace also could not create a KVM VM with V in
> the ISA.
> 
> Remove this connection as it does not really help with any compatibility
> concerns. A VMM that does not understand V will not include it in the
> virtual machine's ISA.
> 
> Signed-off-by: Samuel Holland <samuel.holland@sifive.com>

I'd like to queue this one up for v7.5 along with the rest of the series.  
Please let me know if you have any objections -


- Paul
