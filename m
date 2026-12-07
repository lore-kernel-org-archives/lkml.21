Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681587;
	b=r3jNs0p86zvseY8sC7BiKF/8eNlTBf70ozLrBcWymqPKCZHokrkK+zJhYLMMEwix0O2j
	 98hCCbiHzDBpTxiHkm0DhNiifFgB1Nf6grkK69dpgRgMeKbM2PCKAd2dK/+OXKebMNM4Y
	 1Fhs66kVeDFJ/tFYKTJ14bcrFyyJPphiYnkyCHcdddnLUYo/BoWeoXl3HWSKchiDWb2pH
	 im7h8FepdnE6Yy+kY4b6f9gzQr2UTokqVjD9SNB5iiOop8MyTSChjSLjkM3BcFUMFb8US
	 2P4weYvQ6ZXnqUsYMUic+oFFWWYMuavsR6b930V6OkOvHxs2okJzmVQCF7qLnpXfZ4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681587;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=TUg0DtVTR/7lfW1W9C6MSXsIWaSw4FTdYA1VZVQmeQQ=;
	b=tbAxKa224Jire7KlDkMzwZjZj8cuoI2WX1uasDQILv1OXsvG7VKwnkbOZJFP2uepG3hv
	 otsEd3Y03arTbAIbIZDNvWnMxMqKsRDP/0lRqagzfJyp302mE5Mc6on6z//l5jy49Y9EY
	 whXtIta2o86inGOww0o7xJMg8Jlq+S+cO6Ufw1dO2EgzAVauoqn6aFSHdpmNPvXBGDwiM
	 bAmO0Cov47lI/zYckhrgLcoMKXszFfkS9gj0B7Uz+I7yH/FPdzAHTtL1G8XQg1BUR86QJ
	 TFboAbcm8cBqO/1F69cxzfAaEM91w4Fkr0jp6QilByXR1NrQXTYkbZhSywFfTYx0qAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=J7tve3Yu;
	arc=none smtp.remote-ip=209.85.214.199
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 499D0606A691
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 22:13:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 499D0606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=J7tve3Yu
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f05b674e3eso1730915ad.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 14:13:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796681587; x=1797286387; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TUg0DtVTR/7lfW1W9C6MSXsIWaSw4FTdYA1VZVQmeQQ=;
        b=J7tve3YuW1B60rGzsx423iYBeU/KlnPbnIaXTOhW6s9TUTZ88NglgX+6n+gt1NTsSI
         d/k9yppoapWzcByAm2+9jp94pdlBsLFUXigk4kAWTyGgYjaDc77XY/leRbEFdMdv73Ns
         lvQ5zGeWj17G5Fe5ETAUazmvT50P5dit0YJBLgr+ATT2YMCH/dt0q2EoIG2laJJ6G1Z8
         hIS1X78pLEhzT/ixC/ESeetRRRYTiVCglDQhcHEYlvN9InKG4Hd0ZIpjvU1cmjE4apOC
         9qinP4oCWLsQJ4E3Km8nRgW9K/5aukIyWh+bCM/LypdjOMg3yqQ4PehIaWYB0er6PTPh
         bgGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681587; x=1797286387;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TUg0DtVTR/7lfW1W9C6MSXsIWaSw4FTdYA1VZVQmeQQ=;
        b=jSHk4swf55sLFMwY3X0CMCBcmBVeJm6U9RvclfM9wSd20Nx30jksVKUbkBK52trQFg
         TvehvXsT5lmhx/9TyU4rPmaVptFtcdY0m2gxmboSj5Q+SPu8uV5hYvFcp5uiCQ79uVV2
         seiTDi4aQ5pj+VJxui6jwXGrseVk/ftlJQLWZWFbmTWk2fjB98f51ylAN4hjgrIK7QoL
         r8d5FoKNW09rSgZlux7h384frw0pALVB1KP0H8Tp0bBoMnp5X9ZOwMzr/BR8OLT/ov8+
         QGzPdZVkWKG/K0r/hY3NW/asIgkbFj4IfL1UIUgdrXHVYsN0FzXmILlQi0EK5LJ71oiO
         uxAA==
X-Forwarded-Encrypted: i=1; AL+hErHYJZ4v+W3XZPsOjV994UxzIGWA0RZFzwOV9YHTLf/Qc6ToBb8DN/2MlQ2dD7XMNaeBzm3g389iJbC95sI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPP0BpP0u00UDRJbbf91DokHU+qYzQoow2dAmqk60nGXloOLNX
	9D1wqEZKERR+FwtQa7kkeTwvvth1n3sU3/UEXhSDGGVBfriKpTzR+JmYuveSnsIwO490M8jImsb
	t/B4oGA==
X-Received: from plfn18.prod.google.com ([2002:a17:902:e552:b0:2f0:6ed0:f7e3])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:903:1a2d:b0:2e8:1929:c8e4
 with SMTP id d9443c01a7336-2f1ba24f434mr107686005ad.60.1796681586474; Mon, 07
 Dec 2026 14:13:06 -0800 (PST)
Date: Mon,  7 Dec 2026 14:11:07 -0800
In-Reply-To: <20261117011513.39419-1-seanjc@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261117011513.39419-1-seanjc@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <179668123094.58987.922518853086439624.b4-ty@b4>
Subject: Re: [PATCH v4 0/2] KVM: Skip mmu_notifier invalidations for gmem-only slots
From: Sean Christopherson <seanjc@google.com>
To: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Sashiko Bot <sashiko-bot@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	Naveen N Rao <naveen@kernel.org>, Alexandru Elisei <alexandru.elisei@arm.com>
Content-Type: text/plain; charset="utf-8"

On Mon, 16 Nov 2026 17:15:11 -0800, Sean Christopherson wrote:
> Fix a lurking bug where KVM incorrectly prefetches SPTEs for gmem-only memslots
> using fast GUP, i.e. VMAs, and then skip mmu_notifier invalidations for
> gmem-only memslots (because as the name suggests, KVM MMUs are supposed to
> only get PFNs for gmem-only memslots straight from guest_memfd).
> 
> v4:
>  - Tack on a patch to disallow prefetching gmem-only memslots using a VMA.
>    [Sashiko, Lorenzo]
> 
> [...]

Applied to kvm-x86 generic, thanks!

[1/2] KVM: Disallow prefetching PFNs (for SPTEs) via VMAs for gmem-only memslots
      https://github.com/kvm-x86/linux/commit/0ef259b7e9eb
[2/2] KVM: Skip gfn-based MMU notifier invalidations for guest_memfd-only memslots
      https://github.com/kvm-x86/linux/commit/4ba92b68ed11

--
https://github.com/kvm-x86/linux/tree/next
