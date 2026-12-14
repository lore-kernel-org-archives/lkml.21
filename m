Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269765;
	b=WssjQG9+ygShBqTGTEA62kVhxnpQEy/D//Dhlr33pGpHJpjjjCgFg7bb3XbhT8X02yZC
	 xM/q5cISiS4guKoyHrmAyoKrCUpf6iaxeIAhY7/TBQUV0S1zlfSfF1VziORLyvW+6YS2G
	 HlCmZTMP+PiVAmK5Z+FTbJUJVFv579S5YHUDq3LyJJH2nCTD6PGhN9D1qRrmaqMeImENJ
	 QxpqbzjzrRvyAMZYMyjOype7BPSzIE7gqB4q/dA6TEWkf5NSDa8xOo/7WJ39NTRInFD4n
	 5VCBTlDMaWdyfbaLivys9mLyJWtjBygb/91P6gWRCOAdHkG5vnCyEanRG5Hi0vXe6MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269765;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=jPwYB/RDi30AiFxrlydpPNuYK1wVdanT9dXg2IQdwhI=;
	b=Jl6+LpqDsqqIxbEea//5gJ1ddy4P93iLVSRnmD7w2igQla4mrKaXbAMgwn9Hqm0z1NOg
	 aP6+vtWyeLUDBGzQFmxVWLjsUzzaPj4y8tWkqGMucnaTptCnEml0G0pYmXJO2Vxgu6Iu/
	 Zbp2aZ35r+W3m0YcVqLuibEnriOa7WhYbOr+eivmDe64tXflpF1US7JIhywNZbgnVv3SU
	 iYjkK4dd+nUgNAw4sDTngRjj4NiRClP+dzi5l8iSxHxq3T87VUwJmRfrMcGxFdNh//EV8
	 5qZdl2Afi+MLH9yqnfu2U4dCi9Gr3BhBQ+ML81T2Un4v4RFvxsWx61GQMRezgEO6Fzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mbCJT4Ls;
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52E34606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:36:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52E34606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mbCJT4Ls
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b40b011aa4so5110982a91.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:36:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797269765; x=1797874565; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jPwYB/RDi30AiFxrlydpPNuYK1wVdanT9dXg2IQdwhI=;
        b=mbCJT4LsX+vuSNLxdxHI1cqv2s3hYj5qMPwj84Q4ffpKIusW5P4Zo8EechokHuENRM
         vBFwydC+Oy1vfZWxK67cmPnac8BaDMGEzNt8Rqk2MxZkh0JkILXVGxk7kccvQREllBLD
         GArHWyW5i2su63/WuPXIWpFkYf2v5hDf5kMZeofkOu0lj+Q5ccfYsW2w8ctbOwCkdIBD
         1cguIUxWXE+GRxcSigHJlp9DDcjgtnTWTAINLzJlsplbl4tBg/iPUS+e0HXWnlsgWKyd
         4P8eyvmGvPtjuoEJPAZV06t82rmkzXDfA/5cjTbFwedZgT1Wfnrs9cNLPgWwwaS+h2uN
         LPUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269765; x=1797874565;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jPwYB/RDi30AiFxrlydpPNuYK1wVdanT9dXg2IQdwhI=;
        b=USVpQ68e206JtIj5cnY+nX0weLwVkn2a7B7DQ/NTXBRAKCGgIw1IENKd8LktgMUWP1
         X5odkS4B2mWUV5Ch2Ak9AoMYbdl/i+7j5C6kSbiZQgjc2k86xLe3euK+8HIh+fv1s/vi
         xh8kEwC64/oe4d5gi0duit0sPAhWd4lB8TNumwwKhBeDRaTbQFPFVpPOrgqWVeSJiaAZ
         JPGeQrXUwybJfB2vXMx47Uloo+eXuXLiuri8OZw6uVuDTxQ1LdYe1bQz7Az0HCzlqgQB
         04jK3qAvRBG0sfanr+lf5vXuVTi0xdI5RJYtcEiUi66bq/EDbRaTJNM8pfoLlSZSpVW9
         lvCw==
X-Forwarded-Encrypted: i=1; AL+hErE3/FKyVprOUWWcVmlrSGuKiCBCmvX/AcYo+GTlv0OlgNOhMOJ5RjkMgWybc6zZtq/Ugy+eVWbTL75jG9U=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5vnhsuJcNLuZnkk+hb+KNB1s2JnG1xAN/6IHpIdAFEx7lYN9p
	/T6lT72tXkz/gW+KGUjXrrO2V/xTWwahvICBL7U2JUmyJnYfs74te4KIng62eRRfgedVzxUDFUN
	37kRFWw==
X-Received: from pjbcx12.prod.google.com ([2002:a17:90a:fd8c:b0:3b3:f7b5:a10a])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:4c4d:b0:3ad:ce24:acfa
 with SMTP id 98e67ed59e1d1-3b8e9fdd24emr5161800a91.20.1797269764483; Mon, 14
 Dec 2026 09:36:04 -0800 (PST)
Date: Mon, 14 Dec 2026 09:36:03 -0800
In-Reply-To: <20261213-kvm-xen-use-soft-hrtimer-mode-v1-1-365020da8258@yandex.ru>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261213-kvm-xen-use-soft-hrtimer-mode-v1-1-365020da8258@yandex.ru>
Message-ID: <ayApA6-nKP1-0t-u@seanjc-mac.roam.internal>
Subject: Re: [PATCH] KVM: x86/xen: Use HRTIMER_MODE_ABS for Xen timer
From: Sean Christopherson <seanjc@google.com>
To: Slava Birin <slavabirin1@yandex.ru>
Cc: David Woodhouse <dwmw2@infradead.org>, Paul Durrant <paul@xen.org>, 
	Paolo Bonzini <pbonzini@redhat.com>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-rt-devel@lists.linux.dev, 
	syzbot+e42793f1299e53beb2ee@syzkaller.appspotmail.com
Content-Type: text/plain; charset="us-ascii"

On Sun, Dec 13, 2026, Slava Birin wrote:
> xen_timer_callback() calls kvm_xen_set_evtchn_fast(), which acquires
> gpc->lock via read_lock_irqsave(). Under PREEMPT_RT, rwlock_t is a
> sleeping lock and cannot be acquired from hardirq context, triggering:
> 
>   BUG: sleeping function called from invalid context at kernel/locking/spinlock_rt.c:248
> 
> Use HRTIMER_MODE_ABS instead of HRTIMER_MODE_ABS_HARD so that the timer
> callback runs in softirq context on PREEMPT_RT (matching the Hyper-V
> stimer and PIT timers), while preserving hardirq execution on non-RT
> kernels.

Please dedup against lore.kernel.org before posting.  This is a long-known
issue, and is being addressed by switching away from rwlocks entirely.

https://lore.kernel.org/all/20261105020104.2507083-9-dwmw2@infradead.org
