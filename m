Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797538247;
	b=sMZ2rhZ6CoZQn+Fa7L2NZUkfScvDy5PA5p08SEiTjt/nxG2lcPYdLcYgKqRCOCdbwHST
	 RdDM0opOrAJiLPzFWphGNHxxO9r9UWNHZozPDEX/U+oDdUPm7ifeQrE0pU+khyU0He1S8
	 qKE4r+fTfKAdfUOy/yLIYamBzUMJ8ExSRXysyR2rFC86pGMlu8Y+iVLIXhZdY7KCUcu4d
	 jqXfm2ATkaPfEjsycOtRqsfgJdO/6L5wFLvstGHEGHoBpWmNRAo0KV8gtQxcYiRo5tHXx
	 7AteBTDDDwcW1VK/9UdbsSAQJSyiNThq6s+99Bw35DURcmcZyOUthNBjQ8HzrK5HiVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538247;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=+Mmb+rOOlvc+3HSiLjhpzT8FH4QF397jIC3plYMA1f4=;
	b=vO3klq9zf+owdfwHJWshiIuc3SzXX+yKp7+JPIilTSCLuvTuN3fZZJPe45CgygoHcn08
	 FbC0zNgIKSgROTg46FMKzk9wG0bFjQ5Cx7sqqRhmkhLOQjh6kp3PM4y7ipxtTThFfSnvh
	 vUKiIYPFX1aN4pi5YH0Usp/gZaJObYEGHE1MN0FvVi1d90SIfWS4v6tARs4dwg7lH6UtM
	 8/vFNxNluOpBHE+m9/mR2FbNgdgGis238eZ9muaqa3+MzGLNpb10qSBBD6Z8w5gpM8p/4
	 Z3CS32W7eTPxyavrbbBy5/8RPRWGLKe/uEEjcfXKNtO5tKkxr0Y8eEsMhuL9Ek2LyEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MGLcPDf+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59400606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 20:10:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59400606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MGLcPDf+
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3b4f6cc712fso11048781fa.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:10:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797538245; cv=none;
        d=google.com; s=arc-20260327;
        b=VbXHcnfYHliz8cbOw0OpdK5V+PAEIGqaVNL3jpYYyHM4OyBD36W4UuTpE51IbPien5
         TkgCZ/4NQK5CgtNpXKTdYl7FImcVS9tjc/RJiNfBqQFbxphnl9ggxB284t+6OMDeB+Jf
         IJXMmRomH/i1fg59gjKcu/L94TAxvZo0IUCZzHHsSuri6Tza7rt7EcY6EP97A5MqNNsf
         swLcapw5a6tq3CUtEmO91kARpwifYJq4ZarnmJXZeHEtnLAtqk71s/82kSxAuIPxaJve
         /bxwJCx99jdt1c5fEJcq7MP0mJoZAnONvFRHLuwYobHFt0m5Y6J1jdDGr59t38ekIMhv
         oNeA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=+Mmb+rOOlvc+3HSiLjhpzT8FH4QF397jIC3plYMA1f4=;
        fh=tS0yqLfCcV9a7HTDkNL3K87V9WACmDhO9i3smKUk+G4=;
        b=F8yxt6t+usSoL1Kcc7GrIliVBm36oOWcQxKYo4QkvjUtkm6iwwyglkGijIPo1iqlQg
         45hFSTqkUIKasZuGSzITv4NFsN9ljc+Nxwd8W4S8tXuSMHmuNvqk4AV9x9odvgG3vcyJ
         5F+t/Vf1SiG/UnDHi5rHeuqhX0V+B2oc4NYiEC5F2UJvwiobHRqD2Y+1HigLoQMdSC9j
         sLuMOVeiGHmqqIKU7RcHzS2ZMP8fouWeDYdvZb+SdRvj65PSQ7hNuQzoUJ2UQRZ3bqYk
         bgi3Kpvl1F+u8TeuE+hHJnlKJhRX+/E7zprdJy2ApsKy4hoOHU13QfUD7glmgQ1zHiWP
         9S/w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797538245; x=1798143045; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+Mmb+rOOlvc+3HSiLjhpzT8FH4QF397jIC3plYMA1f4=;
        b=MGLcPDf+mGYDg6TuvlkGXj3AgOCF2EUlzpYavm9GbwadKzYnsKWu0PEiADJZlxPrh3
         CdJV3niBg5SWc3bNZsySm31s/rclmmnd7Ce9Ztz3C2vpMhDELpXe8m9FIYvOb9qP2BL2
         +dPOeWRv+45aB1UxK7IqVgYo6b7KKDxybfuAmWUB93TAj98yrWLH0I+bsjMtltyG0++P
         RBtkrx6fmmRJ0e699ECc54RC8TfLe2QR10P5s83YCKTRPp29/MKETkH72EqoXvJYnKww
         23FTw66banQ7TQMmZDrQuWyVy5vQaM6MD0nAjkHI90V3gHBvqPO+r7mmsf0AsPXV7S1I
         te7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797538245; x=1798143045;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+Mmb+rOOlvc+3HSiLjhpzT8FH4QF397jIC3plYMA1f4=;
        b=Yv+2ZKeIKYIxOofD2q8KT1lIRKAfDoW6NrsAgBy5lTwRcBn8aNgBmuMj5WcVSyBgcO
         IBadhxq5Szd09dJ7/0g39pziIxxBpKozIN9CdxUaiWHnH4avbwW1tu0oIcHvFkE0ixDk
         nfpaPrJ6aYKQ/7P4Gz98SxOmmUti2xxRFMGCYxNoZoI7vD0pTbCZR8RI79msyZ7prULG
         Y4SELY7UcAuET8gAzi7b0XeSYlqINoDIoMzinWuzQ1gjRnHHgqJG8MTyShdhKMNiODOQ
         n6qlJlztKYwdN93f5UmkHNvJZKin3a3BDy8X/Sy9jZrcz6mgPEGa24LBHUV+BZUziB9Q
         tOfg==
X-Forwarded-Encrypted: i=1; AL+hErEBHgxSQbTS22DIvCAdZlOLjndccbaoX5Nek0KKsfEEcmtiCewABfPy5KFFvcSL5waGXD4K42Mzfe+JdGU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHsvDlRYys1Oe2o1BgpgFE8UKfBKGoZA8KGNgZAsFQ8gRkvKmd4
	P6mnpueWaURtH3xjkA9yQm+J/aPjqTPR4+l70P50VJybiVFZ4UuYvV3c+0Cs1tjtyb6Ev4PqOYT
	zwi7ILBxxPFxvww7DMWWo+3xdM4wN51c=
X-Gm-Gg: AZFdTZekQHUKIQ4gsNxaIh5oP+Vypj4EVQFj7YRQU4U+2CXujPqitrO6elNIkqedWqd
	SK7U0PnIRWd52SCXJLOWj1E5wqoB8dmc7STMiqEZz2E16ML2jjOp8GrnOvjPO4P6TQi7dvlbMtF
	I+ebeZmcp/3Qjj2jzcAYOLlmI3A0CtonZJTD+lbW6RVrC4fJsygPgopwDjBChoNfBdODB+ccF7I
	V2g6FEe9iX1RzbCcLOgOVBevVd2X6V3RhHQnykdn6b45x92MpuDSOLAWZYhaS0vmz/s/HeqLnRD
	6iuO2wR1d67QZCz+8PM+Zi4aJuiudm5viVme1ivkme4OfstlMj0+q6hulcrqzQWOVtL2mHBHm0D
	qvNJyXNGPhfhlo6NnUPFu3jIbhsqQpwgLtoVzFA5YOeYtE0nnaRyOHHGkStQwnBEXBuXwzmGGvW
	Y1guvKRWMWfpOOsRUCdZfpniQV9xYJUGltOiFCwIG/HVw2eyPpnEDzixItu4+3F4Ax4mxN1XtTi
	Q0BUNAmmEMVsv6Ps2Yb5hM1YPSVh955lM/7m2Zt2BbkDKnOsGsLti+q8DQRXjM6N3ljXg/758KK
	dQ==
X-Received: by 2002:a05:6512:6191:b0:5be:3c86:f24a with SMTP id
 2adb3069b0e04-5c55af19dbamr891421e87.53.1797538245261; Thu, 17 Dec 2026
 12:10:45 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-c1-rwx0-prefetch-v1-1-b52fdaeda8c5@gmail.com> <sashiko-outbox-276051@kernel.org>
In-Reply-To: <sashiko-outbox-276051@kernel.org>
From: Shanay Soni <shanaysoni12@gmail.com>
Date: Fri, 18 Dec 2026 01:40:26 +0530
X-Gm-Features: Aa3M54o87lZG2Cw3P22yfrqoWDqaSCXd0egMuo-_7-QXQTYtVlxSimTd_K4tW8k
Message-ID: <CAGzeZ4agYPm2uZL2EVbZxVUknb4oMn6=MWbHnqXdfxKz7HBVvQ@mail.gmail.com>
Subject: Re: [PATCH] KVM: x86/mmu: Don't prefetch gPTEs that would create
 RWX=0 shadow EPT SPTEs
To: sashiko-reviews@lists.linux.dev, seanjc@google.com, pbonzini@redhat.com
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, Dec 18, 2026 at 00:57, sashiko-bot@kernel.org wrote:
> - [Low] KVM: x86/mmu: RWX=0 prefetch check always false on CONFIG_X86_32
> - [Low] KVM: x86/mmu: ignored EPT bit 10 bypasses RWX=0 prefetch check
> without MBEC

Thanks for the review. Both points are correct, but they apply equally
to the two existing users of the same expression, FNAME(sync_spte)() and
the WARN in make_spte():

  if ((pte_access | shadow_present_mask) == SHADOW_NONPRESENT_VALUE)

This patch deliberately mirrors what sync_spte() already does.

On 32-bit hosts, SHADOW_NONPRESENT_VALUE is 0 while the EPT
shadow_present_mask is VMX_EPT_SUPPRESS_VE_BIT, so the comparison can
never be true. That holds for sync_spte() and the WARN as well.

On bit 10, FNAME(gpte_access)() sets ACC_USER_EXEC_MASK from bit 10 even
when MBEC is disabled. So an R+XU non-leaf entry over an X+XU leaf
gives pte_access == ACC_USER_EXEC_MASK: the new check is skipped and the
WARN doesn't fire, but the SPTE is still not present from the CPU's
perspective.

I can send a v2 that adds a helper testing for "no hardware permission
bits", which takes MBEC into account and doesn't depend on
SHADOW_NONPRESENT_VALUE, and uses it in prefetch_gpte(), sync_spte() and
make_spte(). Sean, Paolo, would you prefer that, or keep this patch
minimal and do the helper as a follow-up?

Thanks,
Shanay
