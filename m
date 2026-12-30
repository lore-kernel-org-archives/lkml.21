Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798650316;
	b=E3Ah2ffvWxJ6C7XsjT1Sl+34q/jgCAmp5vqdTBQpFQ/vsvrGU66XzZICQgquJFnSjRiy
	 sGvPhhAViBRKaGt8tzDxL87NVazJtyht8GSG4GZ9d12NnyUOvxbBPmD8bfP6yaAIwuQ9s
	 aIWkpivi9YO248lHCwCzlcQ5hlB9iDMfMO6JUpNTiywxezblDtiKEzQdBBeRJfWHhuVLY
	 4qhcTQ033/lvCr6YdvgyTA+bcXg1PA5yUIoqDCPLi38G1b2OVNLwS8qFQNRtmE6bct6iD
	 LW4ZJRCzBTnbwNkCoy5PAaQnMUuWx0QvrFZeZFoIxs+WIJJrVN8Xkdu3daKMDogBcdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798650316;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=MfFfK90DVWZUKw1VaVUlvZC8aSki+llQRLLgGi356rU=;
	b=K15EsrmtidF5Jd5QYTGt9iGphOQ+3/IttehIGpZQSn4qN1Ln0PhwBVCxMwyR5UHeK/LD
	 fd1a+NevCuhS1olsyv0gqCt3gRlEZ6i/X0YNS6UzblNAJZllo10bFqwek32wx4mFpEET9
	 uuyDdDv1xfGisac+2H3QyC8e7A4BZc9zWpwMKiXIB1UQQvoXLCD0FKUp6Pm401+5KFU/1
	 22mnTw2ysJ9bM5zujXm+va3L1+f3JHzhLZ9P8XgURQKCIxFS/2fOFx9qWhTfQLEdnw9Ga
	 VxlIKgq7pvmR00kD2z31+/Xxy1DttCM+yz7b7tkiYyDxQbejMYt+nAbkUNCfoGmWKJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EAGHeSX6;
	arc=none smtp.remote-ip=209.85.222.71
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61273606A683
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 17:05:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61273606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EAGHeSX6
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-99e09f506e8so346131241.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:05:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798650315; x=1799255115; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MfFfK90DVWZUKw1VaVUlvZC8aSki+llQRLLgGi356rU=;
        b=EAGHeSX6hDLr7flQ4ilgl42x9pAOWyEEvnMDZsPDzNA68UfmkwdCW0ILbyKCedcntO
         jnu1RvaCGF4gNG3qbvzXMCq1Whnb0qsMABsh4UEeTGi10uvUCjJyPuF+74Xyv66VUplE
         9kWTmcAXyD/xt4yn+PbnOvxv7qHBKmshbL338Q4eI+X1zZUNK0+uCa6BacDxfzjx+/78
         WM453Y6EAwLCd4pxYsNoKFbnoYQWbaQRzkdR1v6LbyJsYZpLqhL1S+runsw/k3aViqDj
         XsrWmGVaU+sQDbSGWvho/dy/w4tdbGsn2FsxuLitK8mNLlzWYWYv54f+KVN2V6RzoGyQ
         URoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798650315; x=1799255115;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MfFfK90DVWZUKw1VaVUlvZC8aSki+llQRLLgGi356rU=;
        b=fre8X5r5HU/t/7rLd88/nwKW5cPHxuF10ZTo8/iQm4DLzpS64V5dBOrroPskGZIAcS
         J93YNSFywGkbYfLfjf6sNA9cDeVwmpxOiYXxTPhjAKBo6IkgDJcPdpX9YIFzTssgjThO
         5WewuSGAejIXreN0q0GfiOc+bIvXD/ZDFXHidkzUCZ4x0QmkOJMAQZsfrquZpNKGtn7z
         jxymgXMd4QeKbrzMj/vOZMiTbRjaSjwhXJcM9/qm1cndCF2xHg1HAvSHevVF5UDyobmL
         L6hdIUAG1JzTPF2NMbub8cUW3vILrQOaI2XqEWTrnxpcQhcVA1vm2qY9oX2Mq65Az2fB
         mlOQ==
X-Forwarded-Encrypted: i=1; AL+hErFfPFtlcicrVwdBLZqsbNP6aCQrqnG5cptSYGQX/jpxYivgDOzQJl/PKJsv3Q3IrevpeA6lKdHH3b73Fa8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFsB7XbCq279+6h4Ahyro8eyTvOcVUc8tivqntEcVrRKf3o5CPj
	hXPL2N+hyedVpp4/nS7zem5c8L8ATip5XhTfZcWKe6XKRYZuElHd2Qq8W9yqrSRIS8NhKMk1Pwc
	mxxVk6UZrgQ==
X-Received: from qvt15.prod.google.com ([2002:a05:6214:dcf:b0:926:7dad:921])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6102:158a:b0:7a7:19aa:f0d8
 with SMTP id ada2fe7eead31-7ddc0122a28mr6063660137.37.1798650314801; Wed, 30
 Dec 2026 09:05:14 -0800 (PST)
Date: Wed, 30 Dec 2026 12:05:14 -0500
In-Reply-To: <179790800856.243262.15888685908242976674@whu.edu.cn>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <179790800856.243262.15888685908242976674@whu.edu.cn>
Message-ID: <willemb.9cf051a33cbe@google.com>
Subject: Re: [PATCH] net: ti: icss-iep: avoid deadlock when cancelling cap_cmp work
From: Willem de Bruijn <willemb@google.com>
To: Keqin Zhang <2024302183046@whu.edu.cn>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Richard Cochran <richardcochran@gmail.com>
Cc: MD Danish Anwar <danishanwar@ti.com>, Roger Quadros <rogerq@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

Keqin Zhang wrote:
> icss_iep_pps_enable(iep, 0) holds iep->ptp_clk_mutex while calling
> cancel_work_sync(&iep->work). Meanwhile, icss_iep_cap_cmp_work()
> acquires iep->ptp_clk_mutex, deadlocking when PPS is disabled while
> the work item is pending or running.
> 
> Add iep->enable_lock (ordered before iep->ptp_clk_mutex) to serialize
> icss_iep_pps_enable() and icss_iep_perout_enable(), drop
> iep->ptp_clk_mutex before calling synchronize_irq(iep->cap_cmp_irq) and
> cancel_work_sync(&iep->work) when disabling PPS or perout so in-flight
> IRQs cannot re-arm the work item, and skip hardware/PTP updates in
> icss_iep_cap_cmp_work() if neither PPS nor perout is enabled or
> iep->ptp_clock is NULL.
> 
> Fixes: f18ad402cd8b ("net: ti: icss-iep: Enable compare events")
> Cc: stable@vger.kernel.org
> Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>
> ---
> Hi maintainers,
> 
> I noticed this potential deadlock while reviewing the code paths on
> v7.4-rc4 and would appreciate your review on this minimal fix.  Please
> let me know if you prefer a different locking order or any adjustments
> to the commit message or Fixes tag.

Thanks for the patch.

The new mutex should not be needed. The PTP core already provides that
outer serialization via ptp->pincfg_mux. The only caller without out,
icss_iep_exit(), runs after ptp_clock_unregister().

Aside from that the patch LGTM. Can you review the above and respin.

If possible I would have asked for a lockdep_is_held annotation to
document the contract. But that is not feasible for this pincfg_mux.
It's fine to have it at least in the git commit.

pw-bot: cr
