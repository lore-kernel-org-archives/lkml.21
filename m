Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796851023;
	b=pOFCBfOof+/cLWSgZCNsmKYUBgdG1LgOoWMMAxM0/F3/Q7HTG63W25i1SSoVrWtZ7HMv
	 ie22wB+q5E96/CYlixwk8FeowWZGTznd9jYIqs633IeZuI8ADBwZWm+p/5TxfJNLPl9TS
	 OXhEHOV65B/YxdYHxAzHAqpRP82KFB+9cObk48V6u5uaXL5T+niijdc+/7Lro2Hj2cMeX
	 ihCTu6vZLL1EBL6aUY2/fnBR7WEQpGBtAp2LxthdMdC2X9c7BznE8Pq8RXA1AzGhZ5RGa
	 aYNI/Xwd+R6K3nsWb2L+R3YJa7x489f8mPCaFn+A2r45MEMjyPLt/MoC4uuZMFcMQEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851023;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=9rIkmTAPz5sh0/GulTLB/4VBoct2P1q+z/NBSNT+Iig=;
	b=5XpwDbZeKeDodukqAZrJkIpsl/Pc1ogzlKOQsu1kp+FuQkkEgaY7u7vt4Z14NAZb5QX4
	 mzVZ4uvTelIaFPxJRdvlKGpdP+EscznNkz49Hldfz08Q2FzJtx2TtBl/OkUsTSSIrsw1l
	 XKSQ3yMzecrVvW4Q/O/7SD7+OtW4zH6qwzIuTir/7a4YyufPR3LGTZxeeh0ZkOMU6OGBy
	 Icvkv3Bl/T8RLEkjO0rFUPgW6KTVjJFPn4rBgP9p4fYn0APKMr+GxHLj8G2Eu/PxAoDhy
	 t5k8L+gEaBOeIn3VtpwI+vAE/XjFC2IOhMh5a5V1LroX80/vgGDFARffNpaTnH8eKBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B67K5qsX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79A3E606A325
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 21:17:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B67K5qsX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5274C1F00A10;
	Wed,  9 Dec 2026 21:17:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796851023;
	bh=9rIkmTAPz5sh0/GulTLB/4VBoct2P1q+z/NBSNT+Iig=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=B67K5qsXS1Q6WJUOep5ZYjKhBwq+GE7h34XytCZOgsA9P4m198m2QD07dboA9QIdF
	 2Y4haMgoNzkYlegA77Srmdep9KB1R483zLj9pQLO9hzmu05aPm8xbyGQBrygMZcEct
	 Pr46CW1RxdYEEPsxLh5E2NqjCGJrblZAz/DV2bbxlUQYW8soa2VUgG212UoE1nikSO
	 yuNcYRutk3B7dL+Dndoh2qq3jpfoB+UgqycMgw1gPr6OOoDlqFcHDGF6RSqm6W9f/R
	 dQdKj/Vp90vnOl7TjjbPgwvhxg1JVTuMOP4k0gxW27WyfHyunRbaFAOG06uJ6M9/6L
	 q6qOZE2bZq0FA==
From: Thomas Gleixner <tglx@kernel.org>
To: Sascha Bischoff <sascha.bischoff@arm.com>, Marc Zyngier
 <maz@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>, Radu Rendec
 <radu@rendec.net>, Timothy Hayes <timothy.hayes@arm.com>, Catalin Marinas
 <catalin.marinas@arm.com>, Jonathan Cameron <jic23@kernel.org>, "Rafael J.
 Wysocki" <rafael.j.wysocki@intel.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, Fuad
 Tabba <fuad.tabba@linux.dev>, Sascha Bischoff <sascha.bischoff@arm.com>
Subject: Re: [PATCH v5 08/13] irqchip/gic-v5: Clean the allocated linear
 device table size
In-Reply-To: <20261209-host_gicv5_fixes-v5-8-1adf97b363aa@arm.com>
References: <20261209-host_gicv5_fixes-v5-0-1adf97b363aa@arm.com>
 <20261209-host_gicv5_fixes-v5-8-1adf97b363aa@arm.com>
Date: Wed, 09 Dec 2026 22:17:00 +0100
Message-ID: <87h5gmi27n.ffs@fw13>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Wed, Dec 09 2026 at 16:41, Sascha Bischoff wrote:
> Recalculate the size after capping the DeviceID width.

> -	sz = BIT_ULL(device_id_bits) * sizeof(*devtab);
> -	if (sz > KMALLOC_MAX_SIZE) {
> +	if (BIT_ULL(device_id_bits) * sizeof(*devtab) > KMALLOC_MAX_SIZE) {
>  		u8 device_id_cap = ilog2(KMALLOC_MAX_SIZE/sizeof(*devtab));
>  
>  		pr_warn("Limiting device ID bits from %u to %u\n",
>  			device_id_bits, device_id_cap);
>  		device_id_bits = device_id_cap;
>  	}
> +	sz = BIT_ULL(device_id_bits) * sizeof(*devtab);

I wouldn't have noticed if that didn't conflict. But now I looked deep
and really have to ask what's wrong with people?

The obvious proper fix is:

 	u8 device_id_cap = ilog2(KMALLOC_MAX_SIZE / sizeof(*devtab));

        if (device_id_bits > device_id_cap) {
        	pr_warn();
                device_id_bits = device_id_cap;
        }
        
device_id_cap is a compile time constant and this simplifies the
condition and makes the code actually comprehensible.

Let me think about how to deal with stable tags and merge conflicts....

Thanks,

        tglx
