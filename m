Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797480409;
	b=ZopD3L+G0x3tZgJVb27S9/3nDEpOJaHcrqvSML2oYN23fMIXOOhGzM9xMOC6+vKSxrfy
	 if9+umdeji6f/bf4EHqVv/ms10CGBZLLnrdLFKqRCD3H+VFusMCjeCuOiZjAhTkLlok8K
	 xSFFnNgYBkVwssFNgX0t4prUW8heEVdgJ3W085+TUQ2fIGM5ZeXiQ0YuLavtTopYDqicT
	 u1OJgzZS5ZmSqBirLx0CkZlJpBPIJgpw7R/HUGdPENZRpn+9uv71nRWdNYwjZHbcmsd7U
	 NwXYP7HZWncSYRvwnTaP5W6DaTCz9aftEK7zw9SRjUKBfe7x4/ChIvg9Ok6ZOaX8OOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797480409;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=MFZ5g6ePWck4RnftCAKBYaj5N3MJY/Pg8EMG4OP6CPw=;
	b=lERrTt4ZA8wLzSILK21mAE1/eQCK6AZcw6c0PjJHh7cfsa62NuRaVHLsr5BQRvW9sJJl
	 RO7ZcOUcbwBI94L/Oiu3SNkSNWQmOTh5J9KPfMV6MCVMasn8quSR8gc5mc+OK7cs2C7MY
	 HKRWMHRU/GsNv57AbSQaT/bcz5YEBW88HgaY6aSPj2EADf+CW2v4teUy2uyBs8S8Lc6B1
	 7PrFAvDIgqwDl1tyhMWMrd9MxIxFunZK80UlMwFAU9cIbsCC194ErtM78XXoeKWqkSe5M
	 LLzud36+0lPO/Xal5W/7jO3aa+5L2669D8jKQS/y7I+LXOaGPX6REGfGJFji+OJa1yA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudlinux.com;
	spf=pass smtp.mailfrom=cloudlinux.com;
	dkim=pass header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=UpNbMJNk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55197606A321
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:06:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55197606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=UpNbMJNk
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c560b2eaa55so52198566b.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 20:06:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797480403; cv=none;
        d=google.com; s=arc-20260327;
        b=aQpaExUecF9rasvz6bJfzI53LAzHNgpGHTndL8vq/1Bl96vjt2vTWbsqwOwwx/4WSd
         qwSIqmzOE+82lO18jA9BNpdRxUkHldE5I0fwVtTTfT+VQDK64UgPN/JZPLC/MKLGJIG1
         8DjYy2dJ6n11dz0ytq6S08jJy0HtTpqNs3q3rM5GqTLNh8lxjK83j8IOQBMEh9sOzJ4I
         HLQiwzsotVL1fXahS8HxXJg6erfrLBeHNreiNkWYYgH4GzvUKL/VsLR8RGkg13pvBaim
         V04Wo68Roym2eSD2IekApNGCBSqCaJ/vZ9bVjA2S+cuWmg2EwEoeL492rXzTCnI7lvwC
         deWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=MFZ5g6ePWck4RnftCAKBYaj5N3MJY/Pg8EMG4OP6CPw=;
        fh=y/t0MYSWkk4kar8vTR+ekdK52R5hQ5Yz2xIn09ir99s=;
        b=UzJM/aLm/9t0kqQS2Zphvkv+ksVYjQjTIhC1u7Z6fio9yOnvbk1irRK9we2HdB1r2U
         9pkLloSIvt9lIga7KsRHewZX3hBqpbW9XTWIWNDV3LGusmXznMnTkBW2SSOLdWH8SRvj
         oxveNfuv2wy8BBJqXStLxyBkg+iK3Y6oRz4YtYZwXDsCurJbZ0+x30qx2khlktfFbCfM
         KYvR0Ci9Wji/leiRO+ocURLE+HeMkr4uNQ4qWcoccR45+hfxKzhyA1wXkrj2aChezqrA
         3CJkgNDBVksD/gN183GR0LSGiUJhKbK7gurL+P4Jq72vm/sojft9MBeKjMsLTnpr2SW2
         /Bxw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudlinux.com; s=google; t=1797480403; x=1798085203; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MFZ5g6ePWck4RnftCAKBYaj5N3MJY/Pg8EMG4OP6CPw=;
        b=UpNbMJNkyRTRZZuBjQCKKJf6rAmYKwS0fzY3/HB/U9DOeTYr/CllHQBjIZLmKOKqX4
         GBe6/15j4vqJFB3v4rOz8RCAX0HMb2UEGTGOcvRxYgevODD4UgPoCn1J5vUf/fcEdrxO
         xKaYrN25bHIY7SP8pXe663guyPPN7cQ+EMU2xBPdYy9FjsBIfZo1RoNNq8wzuL5oN2fN
         XoYYZ6ry6S/qWQroWtKCAoI+ayMDw1/jNn/fTTzBIXIt3dVmEnggu4DnuEdqXWqBNVP/
         SRsIiw6j5VVCxvPeWHczJ9b52Lxxdyhui5r9FsM8scIkZ1e4UvruCgjPKneRNsTbqpkx
         4j9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797480403; x=1798085203;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MFZ5g6ePWck4RnftCAKBYaj5N3MJY/Pg8EMG4OP6CPw=;
        b=gintodDSjzEJDUEvg9Dg8J+zY7xbiNqsYdcyAh5JgfdShyfxXTg0hdiFmjc+Bz3tqd
         Pah9dPTLfORPhPglJnUPLFt6HvkO3+3O/I7X8qH7gj2MQD4FBeALsfp8zDdCpd2EODGX
         lBUJF/gRAg4XYB+jpmLsr7q0aIgCF47hg0DHFUVRCPJLD2ZAqJx+bZteiN+fPwE5XmMR
         H8QJhzZxx37a1LpO7xT6y9VV5lHBUCg1lV54WyKpNVzVnVUuKuI4C4fhTFCGrMJ/iC5N
         rozPj+AJcu9ghLO3O0pZrxuCGSBLJY/S7fdPbOSFZfDP+sPkvLMAkf8fKaAmOnadUoEK
         TWlA==
X-Forwarded-Encrypted: i=1; AL+hErFYllz0hvbYOXj0WX9H6WEb/IAfw1S9Ueeqvj/OdZcktQUaMxJ7OggU67V/QWvUCNg/4GWJL5ccORVaI5g=@vger.kernel.org
X-Gm-Message-State: AB4q+uEAKQu299vrHJgcQJzHXI+XE4wJKM7/avt3daO16x/VUBgLysMf
	LOkS/yxgSxFtAxl6n91oCMx4jIMhElj9RnHd1iMAcNnukrsRnH1RfyfKha2jqNHHZ3EFRd6LVO8
	w6ecxlafo1NH+8OpqPoZOKAxBKO9sNW3kDDv/R1q2rQ==
X-Gm-Gg: AZFdTZcAd6RO2ttb/yGJHJsOj9WEZZd6lUAWK1QaXLuyhl4QZS0o3v/vo5nm/NYObNX
	wglxgzGaFbX73GTP7myMsf9Oz77nraDaFKtT4pnnRDVrugwfpoHgU3eVeVTI48A+sQ9Pvpja9Cw
	68UYS/A0Qa2DbLQLuAruifFUWsARC5vjjgw3tLCgM6NnVSYErYXTAqkf9sLKHGpei5YQ5VUdf6o
	IjslcHPGctRU5m1Od6KSjLv0Dt2tbCvsU10oOOFNyB+Nh70Qdz851fVrs0ElYNr+Gze9AsCTLTh
	0Wh9XRiKFIlqJsujD6wI0X4+RDB9L3g8XrG9xcKS/gSsnKoUK5vPo3CWc/4yzt90AkeZcGpQXi+
	Ke5FQcM090T1YefTWrSnELEK7QyXD8tiUq0AObmdWisNzyMO1HkMj9fB+abMXZ2Wxzp5ULHhcvX
	QYT16l6SAkt9Lnx9k=
X-Received: by 2002:a17:907:c17:b0:c51:3b09:f7f8 with SMTP id
 a640c23a62f3a-c56a35bcdcemr33209966b.25.1797480402761; Wed, 16 Dec 2026
 20:06:42 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215134256.1953484-2-rmustafin@cloudlinux.com> <179743181455.3136.16247710532776431380@kernel.org>
In-Reply-To: <179743181455.3136.16247710532776431380@kernel.org>
From: Rustam Mustafin <rmustafin@cloudlinux.com>
Date: Thu, 17 Dec 2026 11:06:31 +0700
X-Gm-Features: Aa3M54qsGsiRDEBhrW40Co3jtFWmxNWXjVrAtGp1G5AmaB1gWawUY8IRNn2hFrc
Message-ID: <CAG6=z5v6XYZaDaTEY9OdeDfYLycEk1DWn8w74YN=-6X_hxA+bQ@mail.gmail.com>
Subject: Re: [PATCH ipsec v4 2/2] selftests: net: add vxlan over xfrm tunnel
 MTU exceeded test
To: netdev-bot+sashiko@kernel.org
Cc: steffen.klassert@secunet.com, herbert@gondor.apana.org.au, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	willemb@google.com, horms@kernel.org, shuah@kernel.org, 
	netdev@vger.kernel.org, ipsec@lists.linux.dev, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 16, 2026 at 9:36 PM <netdev-bot+sashiko@kernel.org> wrote:
> > +     echo -e "$out" | grep -q -E "From fc00:2::2 icmp_seq=.* Packet too big: mtu=1360" || rc=1
>
> Does this grep see the Packet Too Big from the __xfrm6_output() branch
> that the companion fix changes?
> [ ... ]
> The test does reproduce the oops on an unfixed kernel. Could the commit
> message say what the test actually verifies? Alternatively, could the
> test check the PTB produced by the fixed path?

The test sends three oversized packets. Without the fix, the first one
triggers the oops. With the fix, it is dropped in ip6_fragment(), and the
Packet Too Big goes to s1 itself, the source of the vxlan packet. vxlan
does not notify host a on a routed interface, it only updates the MTU of
the route. The second packet exceeds that MTU, so s1 sends a Packet Too
Big to host a. This is the one the grep sees.

So the test verifies that s1 survives the first oversized packet and that
host a then gets the correct MTU.

The IPV6_DONTFRAG half of the fix is not covered, because vxlan does not
set this option on its socket.

Br,
Rustam
