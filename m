Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.91
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797352602;
	b=WGVNLt10rbcOg1OcvhA1955lxQK1hXSxefzDlEouY9WTQOHdNiBglCWIjhV8vLaSMESq
	 yidxT45Le3CquJa8Q9vKW1CZJW/tM6gXqs/GaDoQqwuZv73ljCYpGnooqAkXXJWpwJ8Pc
	 0wmIhd0VUZE3F0AAhz8VUWMUbwCzunrwRCpiNVreM/TATozJLbnR3m/VFv8V0/AY58CMk
	 t8UTA7ChsHlFinvP7NeoYz4iPyAIIK8QeEsbXsVtFOiodx3SGZEivkfgns576niFF2qNQ
	 unKSD6v9QTDe9wYn+fQm/rNBrgVh7rMdY8q/X0In+zTdnIkwZbiqOopwi2xj9X6c5TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352602;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=/aOMQIi90vK2/pya1nMdOwu9WIDkiEcZ8npqCIzZjxI=;
	b=YfbXYE+IkVyBf/QMySsMMNx8FzZZy99vIeuuVPLvZCVNUjh+l1jSDHrFATNemL2NpPmc
	 H7XjBUBuwZuwC8QRohdyfqkSOuphIZVVOfrI7/FbdEDXcs8zHbRWyBYoXJBE3pStq8jUF
	 XJJ1YeY4SHyiUrEbhg8loO93TVJvQTc/YTiccEY53KDaiGwL9Byyvg+uXyIAtvIUpsqo3
	 nyeo5xzzGzJrKt9IUGW8t6AX1hhp85kbMuhRTtbzxvuNOFrSMDYGmXAbr07wJTVWDwaXd
	 KoAq3n86Jp1DAjhVerIOUR7VrZ8S5015KWlQIqa9iTeanfeTB2bhZGDmZjmIFcp8OPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="bVTkvsy/";
	arc=none smtp.remote-ip=95.215.58.91
Received: from mta1.migadu.com (out-91.mta1.migadu.com [95.215.58.91])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F816606A327
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 16:36:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F816606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bVTkvsy/
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Fn6atAVR2X3SUd1C8eCfzo8EQn4/uVqzKlkuqaDPO6w=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797352599; v=1; x=1797957399;
 b=bVTkvsy/scNU83OSnm+7StspSqb8W+OHbOIABa28nqlcnV+25L3vrbS8VgsM2p3wf1REYiFQ
 EurqnwzoBGQZ96aScWVxtTU4Rwdc/jxrMNqfiqyys08D0M2OwmfzpiO8jgP0d1G4K9ur70Z/ASL
 sK9YZFraQRBAgFLyWX4Brpz8=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 0f4fb409e4f85201;
	Tue, 15 Dec 2026 16:36:38 +0000
X-Mizu-Trace-ID: 0f4fb409e4f85201
X-Migadu-Flow: FLOW_OUT
Message-ID: <35d2ea8f-0b6c-4f37-80bb-2929feec3ee8@linux.dev>
Date: Wed, 16 Dec 2026 00:36:23 +0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] irqchip/gic-v3-its: Work around GIC-700/700T/720AE VMAPP
 errata
To: Jia He <justin.he@arm.com>
Cc: Marc Zyngier <maz@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
 nd@arm.com, Radu Rendec <radu@rendec.net>,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Nianyao Tang <tangnianyao@huawei.com>,
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261215124701.3374208-1-justin.he@arm.com>
Content-Language: en-US
From: Zenghui Yu <zenghui.yu@linux.dev>
In-Reply-To: <20261215124701.3374208-1-justin.he@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/15/26 8:47 PM, Jia He wrote:
> GICv4.1 defines VMAPP {V=0} as self-synchronising, so the driver does
> not follow it with a VSYNC. On GIC-700 (erratum 4850137), GIC-700T
> (erratum 4860755) and GIC-720AE (erratum 4860751), the ITS advances
> GITS_CREADR without waiting for the Distributor to complete the unmap.
> As a result:
> 
> - the virtual pending table can still be read or written for some time
>   after a VMAPP {V=0, Alloc=1};
> 
> - a VMAPP {V=0, Alloc=0} and a VMAPP {V=0, Alloc=1} issued on different
>   ITSs can be reordered, leading to spurious VMAPP_NO_MAP errors.
> 
> The erratum requires a SYNC or VSYNC on the same ITS after the VMAPP.
> Use a VSYNC: on affected parts, keep the vPE as the sync object for
> the unmap, so that the driver follows it with a VSYNC as on GICv4.0.
> The driver waits for the VSYNC before unmapping the vPE from the next
> ITS, which also takes care of the reordering.
> 
> This VSYNC was removed by commit 80e9963fb3b5 ("irqchip/gic-v3-its:
> Fix VSYNC referencing an unmapped VPE on GIC v4.1"), since the
> architecture allows a VSYNC to a vPE that is not mapped to generate
> an SError. The affected parts do not report an error in this case.
> 
> No fixed revision is currently documented. Match by product ID and
> implementer, leaving the workaround enabled for all revisions of
> these products.
> 
> The additional VSYNC is only issued when unmapping a vPE; it does
> not add overhead to the normal interrupt delivery or vCPU load/put
> paths.
> 
> Suggested-by: Marc Zyngier <maz@kernel.org>
> Signed-off-by: Jia He <justin.he@arm.com>
> ---
>  Documentation/arch/arm64/silicon-errata.rst |  6 ++++
>  drivers/irqchip/irq-gic-v3-its.c            | 33 +++++++++++++++++++--
>  2 files changed, 37 insertions(+), 2 deletions(-)

Looks good to me, so

Reviewed-by: Zenghui Yu <zenghui.yu@linux.dev>

Thanks,
Zenghui
