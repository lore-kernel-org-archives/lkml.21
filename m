Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796555051;
	b=BhoZE6SP4sY152g0ywmqV9ef8YDhBoXOsZY2AhSCoVcDlGwtq6hjZCkx+AauQEFg6VS2
	 eSiKMv0Pweny7HUtKSGQvuhENDIp4nevji8ei9CoRs+QQjvrncdt3aXMXAjzinI9yN5sY
	 AsBaegQmgWia9DDy61d9papMWxiltC0xwzE9hL7UbY0VIzEsFtRfDMicZlIgl213yWa56
	 KI/amp1woDqsa/JfpzBEPXvOwZcmSsf2ENeaCW71TRUjmMWJausToYt9sBtTMoWbVk3C3
	 u9rbaTUBjVElW1nsBFGmmMk+huVnzuJE8Xw0RJF3ndI962Ui401dUXALIyeHxK22e3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796555051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=g7kQCg7z4TETNV1pkpv2hAHId5cFTJXz7kPUVFMLEOQ=;
	b=JryVhY4n49cYfrZiIhnWG3CsOG9CP9Ut2pyUikCsZQlb13MZI/bydrKo46blxECO+S69
	 qnKeQc5w+P8QbSehs6XJVUE6PhsZUDHqrxBx1asumEdL9ipjCa+fG+kl16/ocWaxTFWmk
	 l1M6rBTaUcd3ggTasZ8NrUgQisU4zFOH88xb6m06vMWrOFU0k1Gneqr6QfAQ+kmmQxSRT
	 xoolDRtcEcoGcgAfrwUN+yLNDdFijIO2MrsEv5p4uYJPBUoEA5NIpjmj8yBzZoS8fc1gq
	 nG4UNXhW9mjmyaKbp1ZKfWVcNfdQuE9DsXcGBpwLBNkosWtU3fVjNCcWZYGqHNFg/sQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nM2m7+dZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F2E0606A332
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 11:04:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F2E0606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nM2m7+dZ
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c0a520df2eso1820097e87.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 03:04:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796555049; cv=none;
        d=google.com; s=arc-20260327;
        b=EjIemj74yQ3e2/h2RFrhO9/0eAgNVIDmMM2Aq5kngZV5lumbtWk1dXHHwv9+lnMzR/
         iWPNPX+uViM/8FHJGU0pM6jatxQ6+RWLNGEo06vDimxba87EENQbJW2t0O3JwYuo1Ow1
         DTvqNOS967TbteG11N1R0a1EqFOiRfTIYT2zqLrtUkBlTZPIU5hvgwVA9rgFPE5L64G/
         LS6uetUhtxOk42tFbqSBVNZZ7IdzhYBZL6o9lR/7EnG4tTJl/8N12CL8+I/IQhqCc00r
         cA41OXAGP01mLmMmEAUx+79sBwLVCNR6eQfpe44VAbxjkcNzdQznnhXrY11LRhoF6Vla
         zsTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=g7kQCg7z4TETNV1pkpv2hAHId5cFTJXz7kPUVFMLEOQ=;
        fh=nRl+/BYij2bz2g98wuF0eWg/MdY76HSWfGsk0YHA7d4=;
        b=GVD0V6OIPIUbbiKYaJfU4AN0LIxoJF0YtSOGW+yfT2rTkidWjrbgKWlGnQtZySBw5f
         2a1E7OYsov84ldRywBI1c7yIfKxnIEkNYOJA3kWdABCnsAdp68FetFYj+mZAhJZG35o0
         g9YZUsCCwKywzsfwXFx4QJwuCR64TtFaQ7QXkff6YL0u8Pe4uLdZgdrkzuCbikS2WegA
         CSeLVuE1zV5CEbDEwikOfaaTTVIv/70D0KdzvjlRpkII6/qClCRf0+KoQ4MwQ9E9JDxp
         Frbm8RbA2g8Aexf4Q8WASrDXsSgjpbVas8RZINEFt0UPQ/vHqXvgAi1VqG2GJRrPht7L
         vTUA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796555049; x=1797159849; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g7kQCg7z4TETNV1pkpv2hAHId5cFTJXz7kPUVFMLEOQ=;
        b=nM2m7+dZO7O2/ZUmcRmX32yVCBuR/Nmu/AttnXpJGhQGWbwuDoTHKRVE71ufvFOO0D
         aQyA7S8NyNj2tuCfH6rOSlb0qZoz6A3/3cP4J3hjX7u8lzcpjKRnM3y4myrPkoPE4KHO
         WmlP4xRGWzjFAwlbCxxn7xsr/VhKAgw4iKATRsGZPDF+YRYx6l0nvqA5mH8kFKVJF9C7
         x/sXlxw5PSL+0mwg5RCCmu1ONpS95nSP3XAJ2jWW4gpgfkD7NhrZkVvyO2LY+k4hnbgH
         D2AQ7Rs9rpFrKFTh6Yvp3NgSlwKKPEap8dAkB/U+CXdj/puQhDWlH2LmZzCafV5EUxTC
         VfkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796555049; x=1797159849;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=g7kQCg7z4TETNV1pkpv2hAHId5cFTJXz7kPUVFMLEOQ=;
        b=opLXaBYVSsD9QfZHZhsokffMCgn/WOl/hXnMSmws3qyyiyBFaHpQ5uB50Yd+f7y3n7
         bbbdCErGbyyOlHGKbax9n9DGlZoIG+AF5n381+Ns0fJvSXxILpASKVx0bQOai3cOfiGR
         mzrOpTSJOsPPBxksmvQCgCLX0Wi6eUrG/Y6UhTUQEipceVvj52e1NIqNmAhFwW/4/U6M
         nIJtNdpWrNfb/UXutD3z1mJS2nPTc9FDB7kT87D7rR7bBZgvRyklCpSK6cQCoetZsVbg
         e9y0CFWFQPxA2vIgpI6T5WfHPhuRULYbwMY12bEYFUFTkVYyP3LSSz0uSRLXhbkRHeCz
         fdWw==
X-Forwarded-Encrypted: i=1; AL+hErFOZwWzvoarGCA5X9DTxLmqaWQDCHZd42avc/I2Sg0FNfRm2RcmveAjOchBLsQkNDWQJ8equBl953cpa30=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJ4VGsZVUS22K3/hSuJUekK3edLMShtKGFoPod82+s9x0OvO7M
	QxSI6UQRVcVzM5tRzjaiurcbhx6THDfFnGM7PTrOovaVuHH10uVqMS1UImI+QzByTWBVXeOT40m
	MbJEPYC7TpGtOjIcDw0PtZ7UmcV96oYg=
X-Gm-Gg: AZFdTZeYp5n7DRDDJmun6YHBtNcG5ZBv7ILAszU3uhZslRCEwNZdl6HF7ozP8PyX3FQ
	4zPaV2NDuEE/C2Q3Tjcz0IYbbdUaF0Hg+o4BK9ZQvpH1/QB9uqloD/CRM4wgUxqGq3s/fvkOQq8
	Dl65enEVaRMHuvylLhCQ86pZrk+A/J9A/tBu+VidLL68HdMWkTv2UepbMpa/l0TRqpIeMbJgvYs
	ZyWtIdnWD2dSvX5ZbK1f/HmemPCp+iqvSSBYPTbgGqpAgzzxKlL29kgf9Ww4+YFy4UePZGeH33U
	CuF9OkwvUisgFzo7i73iVuejxn60GJCBvsY6LOaX3vVtqKtyVnW+UU5nvfebfIABEwcRfPHwIU9
	yKw/Vgt1TAd3cb21NypvSLgbzWT0eyYL8WY861JpbrgjT85oowOitZYNcP6NymR0kTfajEJv7Dv
	uNDM+DXAZRtWQ9DLG/pQRPBT2aFKH9jEIPHSnBeEkXWz1lhReuCozar2ECwumRLL/V4DBd4B/7w
	P5s469HlSCh+zN5RGCh6g==
X-Received: by 2002:a05:6512:3d27:b0:5c1:ac31:b13b with SMTP id
 2adb3069b0e04-5c386188688mr1757075e87.32.1796555049083; Sun, 06 Dec 2026
 03:04:09 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 6 Dec 2026 05:04:08 -0600
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 6 Dec 2026 05:59:45 -0500
In-Reply-To: <179655462622.3307.9541314615601036808@kernel.org>
References: <20261206105215.479-1-luob87709@gmail.com> <179655462622.3307.9541314615601036808@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bin luo <luob87709@gmail.com>
Date: Sun, 6 Dec 2026 05:04:08 -0600
X-Gm-Features: Aa3M54qv7kp-ccFgxEqgLCmWzNuo38hhQkEThhY56OSWnpCtonGYi48tE1qz5b0
Message-ID: <CALa7h7FbseMt91MpFfbreHfxiBuL96P_=-bExSWK6-JJObFZug@mail.gmail.com>
Subject: Re: [PATCH net v3 0/3] nfc: fix LLCP, nfcsim, and digital teardown
 ordering races
To: netdev-bot+sinfo@kernel.org, Bin Luo <luob87709@gmail.com>
Cc: David Heidelberg <david@ixit.cz>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>, oe-linux-nfc@lists.linux.dev, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

Here is the discovery and reproduction summary for this series:

- Patch 1/3 ("nfc: llcp: fix work and timer teardown order in
  local_cleanup()"):
  * Discovery: static analysis and AI-assisted code review.
  * Reproduction: theoretical / not triggered into a standalone crash
    without delay injection.  Regression-tested in QEMU KVM (KASAN,
    LOCKDEP, DEBUG_OBJECTS_TIMERS, DEBUG_OBJECTS_WORK) across 200
    nfcsim load/unload cycles with active LLCP links and against
    tools/testing/selftests/nci/nci_dev (8/8 passed).

- Patch 2/3 ("nfc: nfcsim: stop link and works before unregistering
  digital device"):
  * Discovery: static analysis and live QEMU KVM testing.
  * Reproduction: triggered live in QEMU KVM on an unmodified kernel
    without delay injection while unloading nfcsim during active LLCP
    traffic:

      BUG: KASAN: slab-use-after-free in digital_send_cmd_complete+0x76/0xa0
      Write of size 8 at addr ffff888007d9bb20 by task kworker/3:4/66
      Workqueue: events nfcsim_recv_wq [nfcsim]

    Verified fixed across 200 nfcsim load/unload cycles (29s total,
    zero KASAN/LOCKDEP/ODEBUG warnings, zero teardown stalls) and 30
    rapid back-to-back insmod/rmmod cycles (1s).

- Patch 3/3 ("nfc: digital: stop works and drain commands before
  nfc_remove_device()"):
  * Discovery: static analysis and AI-assisted code review after
    observing nfc_llcp_recv() callbacks running during nfcsim unload.
  * Reproduction: the nfc_llcp_local use-after-free was not triggered
    into a standalone KASAN splat without delay injection; regression-
    tested across the same 200 nfcsim load/unload cycles and
    tools/testing/selftests/nci/nci_dev (8/8 passed).

Best regards,
Bin Luo
