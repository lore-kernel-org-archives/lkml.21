Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796227544;
	b=oBb/AZeyzW2TChrWZlVJ/CVM9j5nAohIqt3DIwqH3aIFh2JrLC5GoRGnbLf8eaAClvXk
	 NmY/jJgfJfUldwNKi0t7WzqweZsXMedye0mzFDhx6Nj1U6VSZGjNdntzaG/7iAdNXSCaU
	 yEfksUfsVAh4thEI47iEkYz0mKTl4XGLSGxt/X/jqGitbuq3iExyHVUNTVxV5AS7dBgH5
	 Ef3VvzzrejvvZ5ie7PO07hmrVqiYrFmpUNF8lc4Y5ywvMkTXVSHxUmbJJ3KlZEQNpKUbF
	 lqisT7bmc7dgmOWruKlk/iHKScDAxR2zwZLeGiJraWwtF/YXbYHNKFK6WFoJ9jvX5bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796227544;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding;
	bh=KeXnqDPG5xJr3oM3GuaLkQ5AYgWr9+qydXklOZHCwrY=;
	b=Xz9UIb4fpJ7fYGcXOI2z0yp2lnWHjTef66Mx5f4cZZiUTrpPolknbavhsr3ShLdfMsSv
	 0m12klkMnY38aZHtc/bWL1GRCw5DPtbE4Vx128+bidfU5wvYCbfIK99N5fK6WoFXrQ6bR
	 XVE2MnZYXrclT1vSDHdqFgbO+kt+a6WYModKV6yoZ9mGZfUPNGK3zNQCMEm+XAKQXWfoD
	 4WVaDSuR3YM/ZVhMEP/IKhFh1MKe0iIDDzLFxnynKB2NAkyqX8bMV0mvI0/gTqRivgrX8
	 JcaCKmogZkrxZ2aeNztKNxUWWLH0L3YhliJhkCC326HYBrUQJuIDqTqhcLu9TNlJ1vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="Q/Mxk+tc";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6B941606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 16:05:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B941606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Q/Mxk+tc
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 82BCA1570;
	Wed,  2 Dec 2026 08:05:39 -0800 (PST)
Received: from LeoBrasDK.cambridge.arm.com (LeoBrasDK.cambridge.arm.com [10.2.212.21])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 5FF283F86F;
	Wed,  2 Dec 2026 08:05:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796227542; bh=V+NDSZOnE3dGfJ6LM7Rosb2C2Eer9zHkas3WtNIkHT0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Q/Mxk+tcGW3lLHSD7zIuoIqkZEysBRoU6BJ46DD+7vzRn0O4fl/sW00oKzmMK+9DP
	 sh/7+eyZ2wvHeBI74QVE1qzdIilr7I2iz0rFuYruLmVlh2avQXwVlgljCP2ayp3UTB
	 YG1iNm6IKCDF7tweEuXupQkMJHtetLScSTdF8C0U=
From: Leonardo Bras <leo.bras@arm.com>
To: Usama Arif <usama.arif@linux.dev>
Cc: Leonardo Bras <leo.bras@arm.com>,
	ljs@kernel.org,
	maz@kernel.org,
	oupton@kernel.org,
	fuad.tabba@linux.dev,
	joey.gouly@arm.com,
	seiden@linux.ibm.com,
	suzuki.poulose@arm.com,
	yuzenghui@huawei.com,
	catalin.marinas@arm.com,
	will@kernel.org,
	mark.rutland@arm.com,
	kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	riel@surriel.com,
	shakeel.butt@linux.dev,
	kernel-team@meta.com,
	rkeilty@meta.com,
	atish.patra@linux.dev,
	dgreid@meta.com
Subject: Re: [PATCH v2] KVM: arm64: Size the stage-2 memcache from kvm_mmu_cache_min_pages()
Date: Wed,  2 Dec 2026 16:05:33 +0000
Message-ID: <axBBzcEmztdE5ZHD@LeoBrasDK>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202155915.2539852-1-usama.arif@linux.dev>
References: <aw8PvUkTjrYv5dlq@LeoBrasDK> <20261202155915.2539852-1-usama.arif@linux.dev>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

On Wed, Dec 02, 2026 at 07:59:06AM -0800, Usama Arif wrote:
> On Tue,  1 Dec 2026 18:19:42 +0000 Leonardo Bras <leo.bras@arm.com> wrote:
> 
> > On Tue, Dec 01, 2026 at 12:46:22PM +0000, Leonardo Bras wrote:
> > > On Mon, Nov 30, 2026 at 08:05:32PM +0000, Usama Arif wrote:
> > [...]
> > > > >> I tried your MULTIPLIER * min_pages version under QEMU with
> > > > >> kvm-arm.mode=nested: 4K pages, an IPA limit of 52 bits, and a 40-bit
> > > > >> IPA VM whose L1 runs an L2. In all six runs, across two tests, L2's
> > > > >> first fault that needs a refill hits that WARN_ON_ONCE() and KVM_RUN
> > > > >> fails with EIO.
> > > > > 
> > > > > Out of curiosity, is it fully KVM, or are you using QEMU to emulate a 
> > > > > 4k-pagesize host?
> > > > 
> > > > 
> > > > QEMU emulates the host. I don't have hardware with FEAT_NV2, so L0 is a
> > > > 4K kernel booted with kvm-arm.mode=nested in qemu-system-aarch64 with
> > > > TCG (-cpu max, virtualization=on). Only the NV tests ran that way,
> > > > the numbers above are from the Grace host.
> > > > 
> > > 
> > > Ah, I see your point.
> > > The issue is that QEMU TCG is not really great for gathering performance 
> > > numbers :(
> > > 
> > > I can try running the tests for you in a NV2-enabled machine, if that's ok 
> > > :)
> > > 
> > 
> > Humm, but again, why do you need NV2? That path is tested on both 
> > user_mem_abort and gmem_abort, it could easily be tested by replacing the 
> > host kernel.
> > 
> > Do you have any limitation replacing the host kernel?
> > 
> 
> (Replying here instead of the previous email for this part of the thread.)
> 
> Ah no limitation, and all the numbers are from a patched host kernel on
> the Grace host. Only the NV tests ran under TCG, and they only check
> for warnings. None of the performance numbers are from TCG.
> 
> It's the same code, but only with NV does the vCPU's memcache also
> feed shadow stage-2s, which can be deeper than the VM's own stage-2.
> That's why a multiple of the VM's kvm_mmu_cache_min_pages() hits the
> WARN_ON_ONCE() with NV. IMO performance numbers are needed
> from NV for this, but if they are, could you help as I dont have
> hardware for it.
> 

Ah, I get it now.
I think as long as your non-NV perf numbers are from real HW, it should 
be fine. But sure, I can test it if it's relevant to anyone.

Thanks!
Leo
