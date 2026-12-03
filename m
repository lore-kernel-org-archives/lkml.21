Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796291352;
	b=Hh0b33owd8Rx9G7wOl3TvOwz9aPlQSDzN8LYODQ9mq496dEl8rPuqCM7Mk2dXyYPpJBd
	 haftw0Md4+7N2fRoqyW8cUM6T5xn/FYLXDuPa6982oLPAh3qeg2z4E+04LIsuAeLLtqzd
	 cgdS0Dk+D/ib65Eh1ot2BPh6S/rlIC7OHS8mgjGZ7x1dnm+JWq3cYynKqQEZBmBx0BTr5
	 AEFpbqSfx2hLa+NabCjFzn5bMSe3oJEsPrdDWHCjnyLkm6/9OvA1dWgky6zD8D/Pcbq5N
	 CrB2dSZdPKC0TtwwnVz3VijAQZtE9lXZK1VNi3LK5Ip1CPJyU3t6WDTYxhMch5iFdYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291352;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=u490cTr5Id65plRkz5xZWMe78dJ5ZXYDrJsQXdTDzAU=;
	b=Ou/B7ZHUlu56fnjFJyxlWGldOe1Qi6GmyEpLLTM4VChg9vfHVmEcI3SX+6qvqSXRR/KT
	 3mzmMdzxoS1NDuEreOQgVPuaXxTCnTH8DI66QbcI8P7Sn/l2SIw57cISv26maHWgc+BDm
	 lZGbO6W+NPBQB10YEveV2358eP2ivVxWlsgaIu/Paxryz0Vu+MOUjHz0x6QbUf3uD0Sa2
	 d86xhjU/VkxaMry+IKiQz6qn7cP/FFPFY7iVQMMIPRTjDM7UjQb16wURYWf+eTUGFciHQ
	 2+ABbjshvlDFxDh0iShcBlkfcfXL5lNM5xJoHgylUEYVhJU2XZKYS8YVBE2AmB1e+6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=v7XhRmLB;
	arc=none smtp.remote-ip=91.218.175.44
Received: from mta0.migadu.com (out-44.mta0.migadu.com [91.218.175.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04BC3606A337
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 09:49:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04BC3606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=v7XhRmLB
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=uf/POZZBhIX3YAvmRCVmfYQXq98lDHaBD+H96Kcgcnc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796291350; v=1; x=1796896150;
 b=v7XhRmLBywEB++PAy2i45kmQftf8olFU0n8QNFf+UAone4ajaVts4I14vfuKQjZhbD7CLg6R
 K2iUh7mQK4gR6yjJv4/IdczVh+mXJhkCDa2c/ken3FQCj/7MoaV8RioW0HYlCkik55cluX4myvX
 dUgfBns8gCeEczIFLPtS1NSY=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b50b207df6d13058;
	Thu, 03 Dec 2026 09:49:09 +0000
X-Mizu-Trace-ID: b50b207df6d13058
X-Migadu-Flow: FLOW_OUT
From: Fuad Tabba <fuad.tabba@linux.dev>
To: Vincent Donnefort <vdonnefort@google.com>
Cc: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Quentin Perret <qperret@google.com>,
	Martijn Bogaard <martijnbogaard@google.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Fuad Tabba <tabba@google.com>,
	kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 3/3] KVM: arm64: Honour the requested IPA size under pKVM
Date: Thu,  3 Dec 2026 09:49:07 +0000
Message-ID: <20261203094907.3727339-3-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <axCCwQqUs0TEN7MS@google.com>
References: <20261105075606.367005-1-fuad.tabba@linux.dev> <20261105075606.367005-4-fuad.tabba@linux.dev> <axCCwQqUs0TEN7MS@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Vincent,

On Wed, 02 Dec 2026 20:42:41 +0000, Vincent Donnefort <vdonnefort@google.com> wrote:
[...]
> > diff --git a/arch/arm64/kvm/hyp/nvhe/pkvm.c b/arch/arm64/kvm/hyp/nvhe/pkvm.c
[...]
> > @@ -30,6 +30,8 @@ unsigned long __icache_flags;
> >  /* Used by kvm_get_vttbr(). */
> >  unsigned int kvm_arm_vmid_bits;
> >
> > +u32 kvm_ipa_limit;
>
> Nit: I think we have __ro_after_init in the hypervisor.

Will do.

[...]
> Reviewed-by: Vincent Donnefort <vdonnefort@google.com>

Thanks!

Cheers,
/fuad
