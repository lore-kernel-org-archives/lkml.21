Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796927314;
	b=hE1HMrz87cICcnlL3RA0y6nxLEj/1x1x/zoDV19yUJoiouiUip8e3+GRMaiy3/Uf/8eC
	 PQIqfGJ7PTtbZpJqygADWGVd9GC2w78RDfSzC8KXXtjq2m4OZ09yLh3WNKqFB9F28mmUL
	 PIur7APEh8xKsZzBEj+nyG/sYZ2aQdB9nM/qFUM/CztJR/f1J1m50h8yIRphipOkXecYU
	 Ri/XAi+6JwFEJo1nuOnRNtu3MCuAE7XaBgNvTP7U4YlvAfTKLquuKsatz0zhJiSIzpjKo
	 SCmzCJn/s+wIbC98jTX8r/UNhQ30QHEInhIVwfiDJBQKG0eIo9VlRpmJ2V7pD3za2hg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927314;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=P738f+xO11zc8N8dp059MNnsVTreOoWDl2Fcrf6Aotc=;
	b=C0wOp8nvGokSPGl4+bYyEdddxC58kDS70zNHKnsXeq8NP9g3EPzdw+W/YO4QuLKzlgHw
	 Rqc1ituztlvSzcDqp5s244nB1TAEBQedYpJDISCdo+Lgh5GjYUxq57X8c9+zniVN25J0e
	 6w6XIVIBl6Gv6fH/YLZYHFCC27hEqcw7ErdOXg292RWZuxtucEIAmqz8y2ou3Jf1Or8Ad
	 yzZZA2wC449IMb8U82m/NDyseBVTOqhsXIwG9NPI2prjOclCIN80WwSaX4jYwJaYuNFVa
	 cs/yvTBp1dCAMUL5zEUd5HsEAVNCrJf/YHr5wXrXvqES0/4e2fRsQh+FnGAZLXE+8kw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=hQTeL4BN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61231606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:28:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61231606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=hQTeL4BN
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b4e2fcc300so667977b3.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:28:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796927313; cv=none;
        d=google.com; s=arc-20260327;
        b=TVsmX+G+hy2Tr7kI/MbvG6SRy7yiGO/CRJdHlTBGeIn51r4DOAafq/vfRYJfhk61xu
         ahDkZKFmy6nyv+pek24CjFC51a6GdNgWXozVpj2gr+LwHmtg6snhNscP6h7c9iXv7UXz
         uRrVRDMWTbcylNE6gz2mr9wIxGGltE30nBuhZlHZ0R+28gFmqMyEgmVt9gQf6s3t5ig9
         BqoiBynsvtRvqR1eIJetcClETMhbOYJ5eQcBP4HIgZgmhitpN5Sy3lcP8c+pGirGW9Gz
         NJ8z8fh+6B62XNLVVwwDC7ljEgafW0DmjL/vwiQNaVWfGl6jN7yNfgt0myHLndxK9Pte
         O7sQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=P738f+xO11zc8N8dp059MNnsVTreOoWDl2Fcrf6Aotc=;
        fh=aDWBu/L4Lb9XN+qutc1ixkjYH60jstem8N5eXP9GegQ=;
        b=bHrn5VH3VK+DrjrZ0F2bS9C4tWlehE4yziYlX/iPpM+xFmPbq484hAcLO1RqGHdwvb
         huIya2alaIOjGXqE6YfxYw63vwCDlizA6IIDUD3hDpcPivhGcMBeDAEtHw4kkR1PuBdu
         84okbxjo2O7SXW3eLTaWt09PfwRmiIFzDQYK3M9qqj2bsztVrSkY1F8SAxury42iBovR
         XBzXb6HcuPetiWkh9senCwEGik1HvNyQTVfEIy9scQpVK+XJzflof1zXgJ8rOwNSk3Dh
         3n4/OLzRamx86fAt0EOEGP5fDqg3VudfxKLFzgvODgq0tTNKIsb7JHdVC/shq2JARgCm
         U31Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1796927313; x=1797532113; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P738f+xO11zc8N8dp059MNnsVTreOoWDl2Fcrf6Aotc=;
        b=hQTeL4BNWO4G0aHhy8NUOPGzG6Yulva+wYm6G/19QekBYxu0Xnh5TKa1oHYG8BxcXg
         Y6HV+Lc8sSvAcLmzRaL0OM4lULBs9+ePzwUFE6vkp69z2QJFvg01M9MGgs6OuylcXVe4
         8VPr0plJrXtheZMde/E00UPzvbO9vA6qrQhjMhs9F0p0pw1f8fF93Lx1mUkhlvSgldRo
         NyGkLjVotyoDy0N0e2gt8FRQAxyr6xhz2ct1aN+c5aX8vzFmbaVg2Au1cPrul7v19prC
         sX+qWAwPvYEMouyp/RD3cykKz7BrKQ1bC4XyypqhT7j0vGjnTWhTXKtxedMoPi5XPE3v
         awxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796927313; x=1797532113;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=P738f+xO11zc8N8dp059MNnsVTreOoWDl2Fcrf6Aotc=;
        b=bWe3hT6vZkqjIODa7GHdiqxetGxi1z+rIlO01b+cdqfxHK6OOBkhE7R0V+viOy9RFx
         z5bwtQVWcqc1Jsin9IigvpZZfI5z7otWvVm1zYsYNm2+tE8XaOfuW/3rPnglM110zmTo
         zqRfw6Z8o1lIM6us0MFNOvIkyjQjhpPLP/iuDS2KyLj89IrOnxR/3hM2OxahskoYJDUG
         X0ao4pstpA4sDoBjexIm3WSImrwQm7CYTCXBDDzoNzQRIacNEI/hrt1XhxFRf7sC+8pF
         LNOzvTDWHGxjmaoLjdBRa0Wa1jHKznckRAMoG7hvXuRE2EQ9IZrSqbWA42bLO0Tm/sGB
         tUFA==
X-Forwarded-Encrypted: i=1; AL+hErE4mKsXGG9JtFZ5Z2iUjvHaf9KNTveI6k00f9mKnVdBpTPcuHV0XfJsiC9P2oMC0WsaGF480q1mvKqo6jM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ybpit2W8kR3s6c4V8eIk5y+vpPyEvYpk+4f/pE1otUPd7HTB8
	BCySKaGimkwsDr07rfbLJp/N7MwV9eZjdNWD8ie3G7jywGx1IBNbxNsAOParg4fji0/DKbyieaP
	U/noOYOf8AC/x5Cxohzjf4HZUhyXX9fVlI2hIQPUTsQ==
X-Gm-Gg: AZFdTZcnf3xCpa17sIaxz81EZ3viJWRKohksH1yxm3riRfrGaFXlh+VpIJKagW+DlAr
	PM/RcJiKVJNkbQ50FAyFno2LgyQUrARdLSHnebC2OUeWyeAlvDnyNBk9pR6Ys2bQZkQqzyl68mg
	AD3766hzRa+9px1bW8Uq6Z0ttdci76rWmnBx1/LQmeZy64Q8G2KRTdLZizQjhLxLHvn0Mdvx16y
	cR3HrfYCxYIMonqqNE/EhB2aPyuFZvpJF2E1OP6yaAkisj4l0leBFaXQFIfVqngF8UajOMZUP08
	mNcwi1WVkkeSPfaoI1RngJ/2ZEBNy9U7jLMQNovK1F1eaHD6wrK7cz5isddyjLttnNrHuDA8a0D
	s2m7zCkHDMu7DZps3aEFi71ghfmByg1nRYXvXTf+jKTpGqPo8VaWNKdURzGt1Sep1l8kAC7hO2a
	tFgFAmZMlNetjT8SPF5PZBV4jePCxJcTbfFaKNxPprg2aYCuFQ09SJPyYRNi6fda68OBHDX5ltV
	cG50bdDzf0E9xXYwiCDxD9/PUcl+Q==
X-Received: by 2002:a05:690c:7442:b0:8b5:9561:c874 with SMTP id
 00721157ae682-8b735af1e1amr28078987b3.59.1796927313236; Thu, 10 Dec 2026
 10:28:33 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261107184437.2783174-1-omar@blockcast.net> <20261201003458.3731956-1-antonio@mandelbit.com>
In-Reply-To: <20261201003458.3731956-1-antonio@mandelbit.com>
From: Omar Ramadan <omar@blockcast.net>
Date: Thu, 10 Dec 2026 10:28:21 -0800
X-Gm-Features: Aa3M54pFwtAX26TbWqBnid-aVugqNx5dplBqrMUVqSTi3uytjptWxHKfQIgpxqk
Message-ID: <CAEx2XGz_Us1PAX61ikuw74UYXh=5rG+mQYUy8yVN5d746zJbnw@mail.gmail.com>
Subject: Re: [RFC PATCH net-next 0/9] amt: relay replication offload provider
 contract (RFC, not for merge, seeking a provider)
To: Antonio Quartulli <antonio@mandelbit.com>
Cc: Taehee Yoo <ap420073@gmail.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	michael.chan@broadcom.com, pavan.chebbi@broadcom.com, saeedm@nvidia.com, 
	leon@kernel.org, tariqt@nvidia.com, mbloch@nvidia.com, brett.creeley@amd.com, 
	sgoutham@marvell.com, anthony.l.nguyen@intel.com, 
	przemyslaw.kitszel@intel.com, intel-wired-lan@lists.osuosl.org, 
	Ido Schimmel <idosch@nvidia.com>, Satish Kharat <satishkh@cisco.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	Kees Cook <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, linux-kselftest@vger.kernel.org, 
	linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 01 Dec 2026 01:34:47 +0100, Antonio Quartulli wrote:
> I'd shrink it to "member added/removed" notifications plus an
> offloaded state, and leave retry and capacity decisions to the driver

Agreed, and thank you for building it. I checked your points against
the branch: all held, in whole or in part.

v2 will be rebased on net-next once the amt series it depends on
(limits and IPv6 respins, on the list) have applied, so that NIPA and
Sashiko can review it. It will:

- put an ops pointer in struct net_device, no registry: bind, unbind,
  member_add, member_del and xmit (consumed or fallback);
- drop epochs, generations, op_timeout_ms, the op budget, the ENOSPC
  hysteresis, replay, ingress and the punt rule;
- go netlink only: NLA_POLICY_MAX on the mode, read-only state, counters
  in IFLA_STATS_LINK_XSTATS and OFFLOAD_XSTATS, health in the driver's
  devlink, no sysfs or module parameters, with the rt-link.yaml entry
  for amt as a separate first patch;
- move the selftest to drivers/net/netdevsim with lib.sh and YNL, and
  KUnit to its own file. The AMT=y, KUNIT=m link failure is only in v1,
  not in the posted series.

One part is still more than you asked for. So that a joining gateway
is not left without traffic, amt serves a group in software while a
member change is queued, which needs a small relay-owned object per
(family, group) and a bounded per-relay event queue. Is that too much
for the core?

> Please explain in the cover letter why neither fits.

I will. v1's claim that nothing models one-to-N replication was wrong:
TC flower with N tunnel_key and mirred does it, and so does the VXLAN
MDB for VXLAN. What they do not model is membership learned in-band from
IGMPv3/MLDv2 inside authenticated Membership Updates and expiring on a
timer. Only that is fundamental, and I will say what building on flower
would cost.

Two questions, since there is no real driver yet:

- amt has no changelink, so switching a relay to offload recreates it
  and drops its tunnels. Acceptable for v1?
- For a stream_dev that is a VLAN, bond or macvlan over the capable
  port: forward the ops pointer, walk the lower devices, or no offload
  in v1?


--
Omar
