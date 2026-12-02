Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796170196;
	b=RzEKVBXXnlfYja3PSOYWJALa8lu+161s/KBYBMVmzc7BbSvhnUbg/0tjhdHoF7vX8L36
	 /a5Rzc8fRSOyES9VvqZ1n7roDD4EuxXy/lT82elzuG2VPkFs6JqJx9XbWhMbrXB10FfmQ
	 Q0MU/ntjbqAPy4sAJBjs8a/P3CqHkdYN1YD/F0x+m93IkxxhbZJEMwsb+4N1h3fYeDXBw
	 oJwc+e9+xTnANjiHOysonE4I2bBQbYixvRWDi7umKucXfz+OqqMcAtcLUppdOaz9phzEo
	 ovRSlu9U65K5K6B29hqOxzKN0Jyau59CJvEu2zekjpry6xc3Ds6HxyinKja1L4Ju45A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170196;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=4TLMDLYeFSC/8b4DU40xDPuEu1RvPJniC1nl46AAD3Y=;
	b=NPOz5IClzJ6V5Z1OEzoT1bWqyeosbezcgA5MzPT1+JK+O3qr/1hqVGtfz7HBKV6lpqSN
	 agbjMhRJXJycpfbvM7Vr7/KKSFN/xzSAabGgAP45AYheTSHCAN7T3/OGLObdxDBYOTK1C
	 X0PE0VnA9cr9n7hIopY6S0EE03lw1i1nrUKNyG9flQhGGDANG2hC8H3q3/KGeizTaPV0v
	 JySVm44K9YTy3oZSKYYqwQXYd6+m/5B7QkiuS/0UxAg6H4tYC//WQfScf3k96kj9Cwewa
	 CZR4lgI5rL88eALLXHHA07k652w8+zgmPDZy/JbrgecLDTqSGpQLpVLVS3mXf2dvfUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L1z4hXQa;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78833606A325
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 00:09:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78833606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L1z4hXQa
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8b904d10882so5145570b3a.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 16:09:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796170196; x=1796774996; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4TLMDLYeFSC/8b4DU40xDPuEu1RvPJniC1nl46AAD3Y=;
        b=L1z4hXQa2ZZF7MkQ9MDOOE8BQAfakcZFLGHjMvD3+k8g9Dj7bBQjrbzuL1MMd/OnXE
         j/XMC69+HvsX6yYzUaexyeh8f5Z8dOZEtXQMoTgDwNmFclpUrVopElZA+jyANmOs/JI6
         coUGOt44MLrsFGq/C/C+twMDZUcsl+EEsey/Ls86bcIqMcawGKB00iznYHKcwmPAeQTy
         OAzwOrwV/s3kHtdBJTc1yl1FEsYsEzyusqAm4fXdotVOiUo3pSJe2FQlZVnApIBG31F8
         rE3a2Cw7E9n26iw1R0SaWPESEOmStsWjh+6eSfHTMcJ3dnRvF3Yb2up4EOkSPwwWIR45
         tjKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170196; x=1796774996;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4TLMDLYeFSC/8b4DU40xDPuEu1RvPJniC1nl46AAD3Y=;
        b=a4uIBEHjy3Ll5rUq78VC2B9Mw7VHsEqOebe4X3efWCWobqUgmzYXEZ4GmsPSZMxZWY
         89VW2VHsg3Xe4Woc0MJYD4b07wvR/RiduJaB+P0FdlyFToxckEWmT/jJC31ORsgnm21p
         xPMPu1oFiDNzw0aV2XCNX9VRY2juwY347aQU+Zop1N82qLuesZjEegMWXci0pSuUCtwQ
         alZwcnAUA7+2bQG4/zi7BG/ceWdsp/+OMRo0GLOQc/kaH2wlnywfhERNAefRmKLz+35F
         IWuPf9LYC4Vq0f1rDbnD1CmGGgABnzWfu9MabBy43TCTxxXKea7kmsmp3HxOdo43WFIv
         5zDg==
X-Forwarded-Encrypted: i=1; AL+hErG8PwBUqAvGweuaQlbvJu78Mx22C+DHdSxO3qrNgivjk47nOgrECfsnuslqgWZwisyJTXmO57N5UGWNaAc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ugGPMwuX3LIaLTIP2cFDMb4iLKrpW9TlcAfkqZeXGB/vfHrVz
	UP4M2Z66YUskCvYuYFlquj3QA7yAtD7htQB8GILScnoz1ZPjk3046u1j
X-Gm-Gg: AZFdTZdVTDCC/WPnmbyT6m/GQM04cKHBU9qwsKOUS5YC2odZq34jVNYpk+UQKpIKDWP
	svbrNKNtRRArgYr/Hr+eMxayEUkyvwtI+mtGzJ8ugPSsq7aTjZ0knq0hkr8KsiCX8BGcilNgPdL
	diHNfX//0JAJEz+bUrl3JY5qYk1UUdfelBloAs6ZygNgP32oMKsanlSyIDfoDapJbWQEJxxgR0J
	XRFVPRCUNnS/0jzM4bM4FYi3Zq28vL+SE3yZgmszL+LCkFOERzvkfG2ucviVUGpJ4j6QbOtEw7R
	GP9t+Z7yJMRzTtm2yRniqUqjd0e3q/RWlVfs5XdskXBxp1zpS1RtxZZu4OD+I/anQctCEKZJwOo
	kguC2D5eAa0VWMYlTGXRIqI/FdoYazhg7mfvMIn6lI1kEkQ6LdMpeg8FsioZYMrWauq9d3t80hQ
	A/3ov2jPaBlnAp3qnJCgwSMB1bFaqrI9Gq9yj+vMivgMTs+DIJ/gxYFdXZDIcndKRK2qqqICVIc
	EdvobcOD6Qn/XPgRNac9ZUtSW62DSnu13TEA3aTCa3DN9p/vSfC5XE9abW+R5IF21Hp157LyV1Y
	+NXTAoFU3J1UXWi3ekN10P36TCVHBMt40Cut/2nrTMNhNFmp10NUEFUYaEgx4p5LnkOPbEBUhju
	UKSus5PgwcJAVH3jD0Wpqp8dbbIzT1dRgaCw=
X-Received: by 2002:a05:6a00:6c9a:b0:881:1c64:6723 with SMTP id d2e1a72fcca58-8c87ce31d44mr34537352b3a.37.1796170195460;
        Tue, 01 Dec 2026 16:09:55 -0800 (PST)
Received: from localhost ([153.61.198.255])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8cc4eb26293sm17157066b3a.16.2026.12.01.16.09.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 16:09:55 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Wed, 02 Dec 2026 00:09:54 +0000
Message-Id: <DN9T701R1EG3.2P5CO3XIJLEQ5@gmail.com>
Cc: "Andrii Nakryiko" <andrii@kernel.org>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Eduard
 Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "John Fastabend"
 <john.fastabend@gmail.com>, <bpf@vger.kernel.org>
Subject: Re: [PATCH] bpf: ringbuf: add wakeup coalescing
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Michael S. Tsirkin" <mst@redhat.com>, <linux-kernel@vger.kernel.org>
In-Reply-To: <5663e1035f52f0b358710721c1c77e5c73552a2e.1796135892.git.mst@redhat.com>
References: <5663e1035f52f0b358710721c1c77e5c73552a2e.1796135892.git.mst@redhat.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Tue, Dec 01, 2026 at 06:39 AM Michael S. Tsirkin <mst@redhat.com> wrote:
> Add per-ringbuf pending count and wakeup threshold to coalesce wakeups:
> first record after idle wakes immediately, next ones are batched. This
> reduces context-switch churn substantially under bursty traffic while
> keeping latency low.

Sounds like your tracing tool is simply inefficient.
No need for kernel changes. The prog can do it today.
BPF_RB_NO_WAKEUP, BPF_RB_FORCE_WAKEUP and bpf_ringbuf_query() exist for
that.

  avail = bpf_ringbuf_query(&rb, BPF_RB_AVAIL_DATA);
  bpf_ringbuf_submit(rec, avail >= wakeup_data_size ?
                          BPF_RB_FORCE_WAKEUP : BPF_RB_NO_WAKEUP);

pw-bot: cr
