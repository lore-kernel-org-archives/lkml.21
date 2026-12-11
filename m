Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797032399;
	b=n45EdxAIkNJ1A3T3V7uldx/PqzgnudkPVx8+f9lfIE7/VXT4ivSeCJC+1Xk5VueILt4R
	 +ooCKNKLPD8jFo5XSwaNyiDiMGmbYW+ix3rTcz5c86EaTQiyvqom6ZJluAbk7UBq7q5cg
	 svQr1qCuBenv1UA2VZeDP4WBZqYlfZQ3wG6BNKKx8pqDpKViYq6JOI69ZQPzdTv0LRa36
	 7FzETs+f/QuicBOUmiMgsH+1XaKIMC+jViCSOwjfjNbuzXEW8GgdP2l+FRdLrcLGvcbdm
	 Y0ZhJI8xipaSl7P3nEWrE+GYMrRAHVbTbQkMKNPxMo8plTeL4tN/T8jzR4pAcq38xSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797032399;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=MxfWULKEruDyYcRZx7zjqbjZhJkiAWgHovWawrUM9j0=;
	b=x6FJQDm525oJR2/iTGysyzggtob5al/yeh7g+1kKeY+6UGAHbLDXHJiuuETM8xEZwRbr
	 S+qLOysQ9nNXuiufo/ufsCPjul451Id/RkOImdJPfr3jBQaAhN6c88nWyyKCX6EHMoGU8
	 XByiri77ZAlgvcXeOzNmClIbn+UOny2RpPURtcEi5cyj0Ud+2aHcceEoBkPujTs72icBN
	 +7gIbtmmLsJHDxdPkCnCBG4QHcoa1Al2sB8XAL7YWM5v0zK5nTMw3OEmSgZHckGRIHxdk
	 vY0coU2RJdzEE5eKGcMHm5RFkYKXUu5sMvno7PCft/jMzAdaO916z4UQdEfmukO7Cow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="VZC4lj1/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98432606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 23:39:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VZC4lj1/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4284B1F01562;
	Fri, 11 Dec 2026 23:39:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797032399;
	bh=MxfWULKEruDyYcRZx7zjqbjZhJkiAWgHovWawrUM9j0=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=VZC4lj1/K47rkkyqzfAjE1Tyqfvq5TdS9IxG8hECj93CFMHK3ycZYpQbE6fZFyjgr
	 PLVtPM9+cpHXQrNxSgFJWlc22PTnDoOBElPIdYXgU/NDetlzhALbHLxSP3Ra0eS4vq
	 8t/GyiLb6reV6QQLa1o5mgdyzqpf1scU8Em1NdnsJD0qoFKa215eib0yXFWPXFE3Iz
	 4gD6OnfqPAZtMRMVSmEvIDXTNHMHwo2k0MdTMSGnckhVArG2QyMPtu7zWNRydv2RW3
	 HxnynSN67u8OfFd9bVVeBfgXhFKAGq/ZsUTFSWCSK7QTBa3QEi56HmogfOaDXXczGS
	 2+6uXRjOQAjSg==
From: Thomas Gleixner <tglx@kernel.org>
To: Kris Pan <kris.pan@intel.com>
Cc: linux-kernel@vger.kernel.org, Radu Rendec <radu@rendec.net>, Kris Pan
 <kris.pan@intel.com>
Subject: Re: [PATCH] genirq/cpuhotplug: Clear IRQD_AFFINITY_SET when
 breaking affinity
In-Reply-To: <20261211110635.3338923-1-kris.pan@intel.com>
References: <20261211110635.3338923-1-kris.pan@intel.com>
Date: Sat, 12 Dec 2026 00:39:55 +0100
Message-ID: <87cxr7fktw.ffs@fw13>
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

On Fri, Dec 11 2026 at 19:06, Kris Pan wrote:
> When migrate_one_irq() breaks affinity and falls back to
> cpu_online_mask, it overwrites desc->irq_common_data.affinity without
> clearing IRQD_AFFINITY_SET. Subsequent irq_setup_affinity() calls then
> preserve that fallback mask instead of recomputing from
> irq_default_affinity.
>
> Clear IRQD_AFFINITY_SET when breaking affinity succeeds.
>
> Fixes: f1e0bb0ad473 ("genirq: Introduce generic irq migration for cpu hotunplug")
> Signed-off-by: Kris Pan <kris.pan@intel.com>
> ---
>  kernel/irq/cpuhotplug.c | 2 ++
>  1 file changed, 2 insertions(+)
>
> diff --git a/kernel/irq/cpuhotplug.c b/kernel/irq/cpuhotplug.c
> index cd5689e383b00..14f8dcd46f75f 100644
> --- a/kernel/irq/cpuhotplug.c
> +++ b/kernel/irq/cpuhotplug.c
> @@ -150,6 +150,8 @@ static bool migrate_one_irq(struct irq_desc *desc)
>  		pr_warn_ratelimited("IRQ%u: set affinity failed(%d).\n",
>  				    d->irq, err);
>  		brokeaff = false;
> +	} else if (brokeaff) {
> +		irqd_clear(d, IRQD_AFFINITY_SET);
>  	}

Don't hide it in that else if path. Make it clear as a standalone
condition and add a short and concise comment explaining why this is
required.

Thanks,

        tglx


