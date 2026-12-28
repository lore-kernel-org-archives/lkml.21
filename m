Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798496481;
	b=qgcPS+2ZvqY2Ho3M4VyYriPtXAm32JOkAjYZiAhvpd+9zT+NQSPJ5jzwrJWDn4e3BBuH
	 IDFEeGIO9/xqKeVs+U0m4G1IPBZO9sN0kynOsXlbI79/wkm3Yd07/2Q80V2srA6hY3VKh
	 QHo5E1dQYGg5XgB2JB0hzU8M6NtUl/Aq8c4RcU69hPgRNTlbeBDEqcbK86gXVCkDZe2PO
	 vVyctGVomalLC64MnqUKKx05w+2d5wHljPa8aCoe5teqygvqfIGlGLAii/XsGGCudfNdJ
	 O4HKx+d6mJFuf3Nf2EHzFIEib2uKOON1JRtAD/4goonwFS8OeSaKalGjizwxjC+MCPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798496481;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=iX6qmcLt+NHv0nD9R/ANMWkywkTGJ8ckwqgXE2wOv3I=;
	b=bUBqGbfiKTFniFzMU9KXJJh1gg17J2/cKoB1nbUx1HbHy0lKLeEexSzcgxk4oBtNktw4
	 92dRKi2LCPzdY9KbCUT1SNpp0EmuuvXpADHVjav/Xe6bbm6Z4IUqaljUnYDlXCYw8igwi
	 f1eh3lryz4nBUxVY98/9KTLGpInKg53EcMFvW9sQ8m14byqB/drjLdMTySOfHaqpXrkin
	 I7E8S/rLOhKsrr6C0cgris1EwxoVeN3XXqn3miXJ88yk4oOxbLMeeNM/WXQCDRDZ6kjeC
	 Oxf5NBKqTWQYGwGH5EBHZ48Je9d1oGuTMh0owNEOTe9A7VEaSHSduRdQpAgs+MvQ8mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qEgI35sm;
	arc=none smtp.remote-ip=209.85.219.72
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9990606A335
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 22:21:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9990606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qEgI35sm
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-926500e3e64so110634336d6.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 14:21:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798496480; x=1799101280; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iX6qmcLt+NHv0nD9R/ANMWkywkTGJ8ckwqgXE2wOv3I=;
        b=qEgI35smBJ47hFBHKRzHRErBUkmKBal6e9PgMTWeNMlSfLx8KeKj81OVhJ2BcS8eXW
         PMmlPA40VJLc0WulNWqpVTY4PtMerFHgR0FpNc04OHeKxDugd3IxkAJpx5I8SPMdpvIR
         s/0GxwzmESza59QnwrgpuTKyXXmNZSuLIM8qmrPFbPBVxMSiLz4bEM99Jw+gz00gbzCG
         9HITl+4TzWprlQ3FfFSiXoH1OumvRfWss1KJvM21xl2x2m+Tro8vy1enRL/ZaStL+Mp1
         RbtRdtNLeFhBDvVm2XRaxB0LABRgIpMvucgoGR4fykseqZW/ArMaj/Z6qlZ7x+T6alqI
         D8wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798496480; x=1799101280;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iX6qmcLt+NHv0nD9R/ANMWkywkTGJ8ckwqgXE2wOv3I=;
        b=T6g4DCaP/TX4CHumNnVIMxc4EOuL2yplOlQDpap0WRvnzbCMZ1KpuW/Zo5kMPT2M/Y
         cnA6A6whE0Nx9BRzPzFHKMrCPn6DLpWMPawH9JWZCS4PydnGt8YSmIcAjE7rqHgL115o
         xWkbgUFtSlJTNB+02B8tVJnRyOfCBqGgA2BDEobemAg1ID88w4A3hvQgmj31qwHVh8Zn
         do3JK0AD43o531z7y+ogd1u9kXo2xxcwxI2Amzw00Mg1JMevazvEsCRe6r/yVGujeu02
         lH92yhNA+g47DRQFyi1+y3fpFu/ebF9iQ/dA7vgCNdHFIkQd4hi7cm6jJ48ONQMzPW+J
         yOEA==
X-Gm-Message-State: AB4q+uGsX7ot4nADlyF9B8h+sbIbNhmOBc+TxDdFUM7WlO27d22xD+eq
	CAxGaIOVUTJQV0tnUqfRUDj/kkMHdHq2vGCiJ4MK+E3dr3rv9v1eTurK5aCNszIYuSRbvKYZg/H
	oXujWf07n6g==
X-Received: from qtqk24.prod.google.com ([2002:ac8:4798:0:b0:560:6faa:7e0e])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:9010:b0:560:52f3:4892
 with SMTP id d75a77b69052e-5608f4c3dedmr292159421cf.26.1798496479395; Mon, 28
 Dec 2026 14:21:19 -0800 (PST)
Date: Mon, 28 Dec 2026 17:21:18 -0500
In-Reply-To: <20261225-auxclock_v3_netnext-v1-1-c90526c21bd4@intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261225-auxclock_v3_netnext-v1-0-c90526c21bd4@intel.com> <20261225-auxclock_v3_netnext-v1-1-c90526c21bd4@intel.com>
Message-ID: <willemb.270d08d528564@google.com>
Subject: Re: [PATCH RFC net-next 01/10] net: skbuff: Check skb_clone() result
 in __skb_tstamp_tx()
From: Willem de Bruijn <willemb@google.com>
To: Christopher S M Hall <christopher.s.hall@intel.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Kuniyuki Iwashima <kuniyu@google.com>, John Stultz <jstultz@google.com>, 
	Thomas Gleixner <tglx@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Miroslav Lichvar <mlichvar@redhat.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Jason Xing <kerneljasonxing@gmail.com>, Andrew Lunn <andrew@lunn.ch>, 
	Matthieu Baerts <matttbe@kernel.org>, Mat Martineau <martineau@kernel.org>, 
	Geliang Tang <geliang@kernel.org>, Neal Cardwell <ncardwell@google.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Shuah Khan <shuah@kernel.org>, netdev@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, mptcp@lists.linux.dev, 
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	Christopher S M Hall <christopher.s.hall@intel.com>
Content-Type: text/plain; charset="utf-8"

Christopher S M Hall wrote:
> In __skb_tstamp_tx(), skb_clone(orig_skb, GFP_ATOMIC) can return NULL
> under memory pressure. Commit 50749f2dd685 ("tcp/udp: Fix memleaks of
> sk and zerocopy skbs with TX timestamp.") added a call to
> skb_orphan_frags_rx() immediately after skb_clone(), ahead of the
> existing NULL check. Because skb_orphan_frags_rx() dereferences skb via
> skb_zcopy(), a failed clone triggers a NULL pointer dereference.
> 
> Check that skb is non-NULL before calling skb_orphan_frags_rx().

Are you sure? skb_zcopy handles a NULL pointer correctly, after which
skb_orphan_frags_rx returns 0;

> Fixes: 50749f2dd685 ("tcp/udp: Fix memleaks of sk and zerocopy skbs with TX timestamp.")
> Signed-off-by: Christopher S M Hall <christopher.s.hall@intel.com>
> ---
>  net/core/skbuff.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/net/core/skbuff.c b/net/core/skbuff.c
> index 5562950060c8..d1fb82f80bc1 100644
> --- a/net/core/skbuff.c
> +++ b/net/core/skbuff.c
> @@ -6200,7 +6200,7 @@ void __skb_tstamp_tx(struct sk_buff *orig_skb,
>  	} else {
>  		skb = skb_clone(orig_skb, GFP_ATOMIC);
>  
> -		if (skb_orphan_frags_rx(skb, GFP_ATOMIC)) {
> +		if (skb && skb_orphan_frags_rx(skb, GFP_ATOMIC)) {
>  			kfree_skb(skb);
>  			return;
>  		}
> 
> -- 
> 2.34.1
> 


