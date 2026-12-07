Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796624803;
	b=E55hTuZPGPdWKQP6XCGGuCPcIbVG0ReIsgm3M4I1wWQX80++3/H08zk0b9k/Nwb6oHw1
	 h6hqE46I5/Y2Yk5h8cuDG+DkZQMxGBmChVJFN6jf9/CpL/mnWyRFGCEbKZIxsF2qarbKI
	 HzAA048U7Qdo3Ei45XBO60ufHWS2alCLsppDGAfMnXUEjIuniE3n910bllIhJV61c0adg
	 cLYBg61e02oYzTACm4bSwX55CTBc9n5sHVxiKoCosA614P29jhwxDrwWNSle6zMyW3ubf
	 +Ww+sOmuVA+xyAoHy50XHVBwbzuZvTRV8fnM1hfebSJKyF9cMEtPNlMfNnTcTGAxFPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796624803;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=fOtYtakMAtAjl3Arv4BiyuBKTzsm509/TrSqB65TFuk=;
	b=wZ3XPGyZ0aNQOPLEJzGWWDDOIXEV2jSsssiVYI8ft3ewOiFeABITfkR9l1PBmoARP2/u
	 csIwRzxSDk+5k8BTz+Ken13uLVt+Ygh64NDDVCFOMO0tYVRNHPaymqMwtKSXU6cpJgjZn
	 5LkSo1COAjzmcsR53sBj2oXutlu8QHweSdWkqw7dB3tpwsEFw28oOdioy4t0sqbn4SIdB
	 P9sHbsQHk4Z9Fccw3akFl/FzFRVXx2kHAUVoliqUboa+DHx/ZM1+/OGU75/rhBIgpk9Wv
	 RMyvngMDOu60DpQH6mvbdP4b249o43D95tI6iHLIpgbgVBnIUGQpmAYIxsVeoixAY6A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FG4rP1N3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB516606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 06:26:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB516606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FG4rP1N3
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso29679665e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 22:26:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796624801; cv=none;
        d=google.com; s=arc-20260327;
        b=R2qFzs/XIWTqUu9RgBQ2rX7rB3hEf1vlo8QESzVp4g4U7bcl+09XVZzqx8ChPnaeSr
         BsGlIPbrN7AIdOHpEN+hgr3dm7gh/aJ2UWeoNDzxTsR1NZDwpWQQEPiLujivlY+ds16d
         uN7vy+nU3FtGAjrml6YwQp5sIiMLu0l/xLi0hXpm+iWnFm5nVVoG+0IU9lbGCKdoU/h4
         aBAYbTXuuFJwu0a3Lfqb2FXAhYqBN1Auxlrp9lPRGVFq2f6XenbrMR/CqrkOVidF22GB
         /FUlSLRpg7kh6+wWMTvPTLH0n37+816e1Y7frB6bdyHAohWJh5llV+DOQSvcqgZfNdAu
         xWPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=fOtYtakMAtAjl3Arv4BiyuBKTzsm509/TrSqB65TFuk=;
        fh=1xvkERrFOCMpLWf6wZiafBWc03VItVXGqtUz5Ns79ys=;
        b=CUo5GsWDCuGeKvVro7BBzPURVILRoOeNMEkXWzmdPxgqTE/7C6oSFOGpyf3w8/pY5D
         41AqwpyiPrpfiw4eawkfhFbJmA455fKLy0tHaedlI5HKvnOxzFXwwLfzqaLZmQ0ukSQL
         MXYxgAtSpRoAgBLXHOhhmkCIjHP718QRNFn3D7vc+FpXqL6Fb3SAsMtHUtCK9ZcXkPk6
         SItvpSBu0zzwTstYeGl3H1dKT3PpxK906yscDkbUNywJie6Hu920kZqOhupsYfdSs7rA
         ENR+N0zBSnJVHjMKnTOBxKFYBJLa7E1B305pcAEoPjpGpUDM6thCq5QA/b6HWQqCMEff
         78Aw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796624801; x=1797229601; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fOtYtakMAtAjl3Arv4BiyuBKTzsm509/TrSqB65TFuk=;
        b=FG4rP1N3EZeMP8/nm0ft6vtMg+OSvQlLciQJjnmw4IpMz+94uj8eOjD83OplANpYSD
         dFCvqZxHEHwhT1lyWXAUfURHEmV66Nwt20EbsEekpJRsH+2KKMM3s61uqaLOe0H7CLww
         TzytIJXmBDoKyy+cMIclnXdAUdZIFy1vd012qvFOncIqLcuZM32yKOuqkUiITzlsIzdQ
         UqjOG3sep0vtITClkC5pc6iOV+fPKspLnApFv/IWR3t1lqHBrHWg8vwneXARTjsQtjel
         LCiJbUBTZIJGTVI9nz4ZgcDcIXNi6Khbfn1yl0yQTLdJqSM+eqiP3oxlrMqJq3gitSLQ
         EDqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796624801; x=1797229601;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fOtYtakMAtAjl3Arv4BiyuBKTzsm509/TrSqB65TFuk=;
        b=tqp851qQHDKW99zoRVj54jQhSmt4U8+HC0RF1cbQAyPtbxvOd/0OJpR4AiD8QWiNGL
         //2ZWB82xIlXHj52kU1erBY9aeHd2vNhOjrX1wCE2nlgRD/pyOV6tsnzbV7yXCUGWlK7
         Gp2jdjfkm2ix2VfZ8afJiNAogJgW3TPWJ5GytxP114WfmAhHujut5ttLc3s939iXvyVb
         RLNEAmnbWeOI7FBOG+T2IleFga271nLzyTLje+buYpa87bgBGmOqhlQCRWNyZHy6aTb+
         9vrgUmPgRg/te20qrZlJbTbikP4nr/vtadJWgkzazm1KeapABFun+QmtFD8ctuIH0JRX
         3fQQ==
X-Forwarded-Encrypted: i=1; AL+hErHaoVaiBdWmslJvLZw5W6Dp0g20mJgyPFIh0zOutSe3FD8GYpQo6JdQANjNy8olZeks/Ngb32eouu12No0=@vger.kernel.org
X-Gm-Message-State: APuU4Z95ugAHpvGXUbNkuYkskgC82voZu21GHJsOOnebLJf4/AFA9CrD
	CanFHDiJsfAJEKkp72DyBWhlZGNr0knez9erSve+jGYbq7aW0DgD0xKI7ymD/N4CrbNiSc9EAdU
	ON3n/4VLuXXUbfF7QNTH4ARxyt2Z730DBQGXz
X-Gm-Gg: AZFdTZd16i53o05NHSEsIwCTH6yCTPkQU6/j/D7AZHPrXsxVcumz3F+EDxJ94xvqWIo
	3SiZwUSg4fylcXyO8f205cvGF00mbIcmCM9VVxG4ui0E/DWsEwRBbG5uljrigbrrqg6PpDQJLZB
	Pttb32mpRcGSiZi4TMGb4q2jf9KxHpDbiUpLcaprZX/31PPWgN170VEGPKPyyZrjvv0VWD3D9A0
	cg507M+vophs2dg0uDXYBbAis17IjoW5B31rIPLwl6YwGkvzUaS2UUGwUZ35MJ41mT2R6ZBMXeV
	wFD1Hc3Y0UI72VyaWEcEcdMI2ZuSLKZbSRpHjd/9NMU6sG8AHnPDfzjPvMvvvMhxEP9HxwSDPI4
	J3K65hky5TML7dm1VyIOsky1EpZqfI+uyURcAO7e8xL1XC5pklyFuPDgsMd7Fk//s4B7L9Tb6vO
	untwpYNqVvISND
X-Received: by 2002:a05:600c:1993:b0:4a9:2a92:231f with SMTP id
 5b1f17b1804b1-4bbeb8795e6mr164742965e9.7.1796624801162; Sun, 06 Dec 2026
 22:26:41 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 6 Dec 2026 22:26:40 -0800
In-Reply-To: <20261205084813.31396-1-sebastianchlad@gmail.com>
References: <20261205084813.31396-1-sebastianchlad@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Sebastian Chlad <sebastianchlad@gmail.com>
Date: Sun, 6 Dec 2026 22:26:40 -0800
X-Gm-Features: Aa3M54ooWPyrJ9fki8-vxclxNZcysqwfj5WbOzlMUv1Vi6ROYG3VMIC2kx1MCMA
Message-ID: <CAJCsO8fEhhuboswkZrxHdvAxkSOKp+gB_N8RGR7dC6utkiW-_Q@mail.gmail.com>
Subject: [PATCH] rtmutex: Initialize waiter::ww_ctx in rt_mutex_init_waiter()
To: bigeasy@linutronix.de, peterz@infradead.org, mingo@redhat.com, 
	will@kernel.org, boqun@kernel.org
Cc: tglx@kernel.org, longman@redhat.com, clrkwllms@kernel.org, 
	rostedt@goodmis.org, jwiesner@suse.com, linux-kernel@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Ah, sorry, I just noticed that Mathieu Desnoyers has already submitted
a fix for this issue:

https://lists.openwall.net/linux-kernel/2026/11/08/741

It looks like my patch duplicates his work, so please disregard mine.

Sorry for the noise!

On Sat,  5 Dec 2026 09:48:13 +0100, Sebastian Chlad
<sebastianchlad@gmail.com> wrote:
> rt_mutex_init_waiter() does not initialize waiter::ww_ctx. Only
> __rt_mutex_slowlock_locked() sets it after initializing the waiter. The
> futex PI code uses on-stack waiters in futex_lock_pi() and
> futex_wait_requeue_pi(), which are set up by rt_mutex_init_waiter()
> alone, so their ww_ctx holds stale stack contents.
>
> On PREEMPT_RT, rt_mutex_adjust_prio_chain() relies on ww_ctx in two
> places:
>
> - [3] disables deadlock detection when the waiter the walked task is
> blocked on has a ww_ctx,
> - [6] converts a detected -EDEADLK into 0 when the original waiter has
> a ww_ctx.
>
> With a stale non-NULL ww_ctx the futex PI deadlock detection, which is
> enforced with RT_MUTEX_FULL_CHAINWALK, silently fails. The caller gets
> success instead of -EDEADLK and both tasks stay blocked forever.
>
> This was observed with the LTP ghostlock test (CVE-2026-43499) on a
> PREEMPT_RT kernel. It sets up a 2-task cycle and requeues the waiter
> with FUTEX_CMP_REQUEUE_PI onto a PI futex whose owner is blocked on a
> PI futex held by the waiter. The syscall returns 1 instead of -EDEADLK.
>
> In this case [3] clears detect_deadlock due to the stale ww_ctx and,
> as both tasks have the same priority, the walk terminates at the
> following equal priority check before it can reach the deadlock
> detection. [6] reads the same stale field and is affected in the same
> way.
>
> Initialize ww_ctx to NULL in rt_mutex_init_waiter(). The ww_mutex slow
> path keeps setting it after the initialization, so its behaviour does
> not change.
>
> Fixes: 6467822b8cc9 ("locking/rtmutex: Prevent spurious EDEADLK return caused by ww_mutexes")
> Fixes: a055fcc132d4 ("locking/rtmutex: Return success on deadlock for ww_mutex waiters")
> Signed-off-by: Sebastian Chlad <sebastianchlad@gmail.com>
> ---
> kernel/locking/rtmutex_common.h | 1 +
> 1 file changed, 1 insertion(+)
>
> diff --git a/kernel/locking/rtmutex_common.h b/kernel/locking/rtmutex_common.h
> index c38b7bdea7b3..1f56d40c3e66 100644
> --- a/kernel/locking/rtmutex_common.h
> +++ b/kernel/locking/rtmutex_common.h
> @@ -218,6 +218,7 @@ static inline void rt_mutex_init_waiter(struct rt_mutex_waiter *waiter)
> RB_CLEAR_NODE(&waiter->tree.entry);
> waiter->wake_state = TASK_NORMAL;
> waiter->task = NULL;
> + waiter->ww_ctx = NULL;
> }
>
> static inline void rt_mutex_init_rtlock_waiter(struct rt_mutex_waiter *waiter)
> --
> 2.51.0
