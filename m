Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796351645;
	b=jWjyWbDUbM2uV6scqud5tleFZgA+TvoVGmSJO7gjNZBWA2XKxoyllwxFv0I31C/Z+rT+
	 wTGb2Shh6bjyR0GLIU4X9UkC8xVFFIyhuLzp1N9s6KgAFDF+HxeehMQGFCYqsUjqyN+jL
	 TXbYbWWY2dR8M/Mkwpdz0mEh261pywdeviQ7AwdOF4yPMY48vqNEPzsgkslVg43/gf35N
	 ykhg0WsP9/45ittQN/NyaRGPuqyt7zW9qN6KSbb44IyLwSuCO6d7CWlRR6H3E7l+343Kt
	 lKsyG60fHfag4sI4GvotBKGrAhJF2DMD0Ck+dbbxp7JfYplM29OIj/2k5LwkweEfjnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796351645;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=WptxTMGgN7Vi1bGqrneJ+n1OoWP1RDU8OlX8J6a4Kvc=;
	b=WDHoPzMaJKitEBM6SVaBNyb+L7UXGcaKjTerWiCQuUWSeA4qkNOFlkNuGxDpz/6k3pR3
	 baOgoy6m69E1LgP3TKwXHDMl0BQBSUyinGRH11dUHKonUeixzexeaVQB8FHt13cMyuBmd
	 WcndtNznOKNGyax3rkaZRXs6G1pGHpa8OlmmEOYNEFkiMlj8lA4T9SICkNCy+Yr2zxUmS
	 K+DSBY5N0UM74HWYiT9rArtF/uaykzREH0QFmaOrBZc/tnLKIo6zKFE3gZMXFE3XYu0IN
	 on/1Vng+bhXghsXr89r/SvmfZoXELMpGKYmCLN+ElSho/ZtC8gx/QcrMHSDXzze4f8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dama.to;
	spf=none smtp.mailfrom=dama.to;
	dkim=pass header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=S95Yu0tB;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 966E5606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 02:34:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 966E5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dama.to
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=dama.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=S95Yu0tB
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2efe591a1f6so2025645ad.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 18:34:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dama-to.20260707.gappssmtp.com; s=20260707; t=1796351644; x=1796956444; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WptxTMGgN7Vi1bGqrneJ+n1OoWP1RDU8OlX8J6a4Kvc=;
        b=S95Yu0tB33YYHuspqbeiQlx80IYnZG9zgGUU5H+zS8uuLzpbsvPA2qx+AK3law52rF
         vA/FlS49wu+uzXCJ3YOgBgHbcEN5h6RlPe01czDIa+th0j0SOdefcyMJRUhO+mZsGGPp
         qx0OokqKayYqF3SNHNRFadqUTEL61VhnmNboXXeVpUFFe/Zn+ZVf73g3q1KTk4fsdnc4
         e8Su2gOZUbcN4n1gXzXtEgNSdXG97o7+HU1tNtmbJT6k3VBWsClS7WuI9aHcwAruKOZd
         IiQU6DLC0osQztZkyh/YeikpliUjZRt1P9MXBwewj11KjZFZPJ5mcOqx3P2vy1PGqaHI
         ylsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796351644; x=1796956444;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=WptxTMGgN7Vi1bGqrneJ+n1OoWP1RDU8OlX8J6a4Kvc=;
        b=xsRqOpiv9zA2ibz1uNf+hsZJcS4R4XpE1AMGQqBrj8PzlkH/xzcb2yNCuDDc8rCT+s
         icCE973Po/gfIdO51R4mcua3eQuBp/Bj2BS+Wo/Lk/54OK4fFk5l8AKGM3NKsNi+Hz7Q
         PL8OOOEj/nTyXdt1e46Q+y9DTlhp0DMKWUeQ9ma0pfIcyt+0O05zK6w3YBhjv2Hp5Ht3
         zS4dC+huQxkQC8RCg6zniB68lbXs/HIunm6FcQFpcFvyQ8kTeGNfPPpqFPytmkxs7S6v
         NRGM8txh4sDLFZU323bEB6q8BDGRXHTdNX3xS0ibCiYwHAYgL7fplal+IbZxp703WY6A
         ZOEA==
X-Forwarded-Encrypted: i=1; AL+hErG+PmewrMtvkb/29CXvnWsZwlHl86nMQgSJULBfctr84OqPKloWmVlUcXu8i4j0GOH+UbZpTsU6etn/w8Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Jr0UAoOBt7P7otMnJgoT7uJv+6pBF6KakGnlTQtgV1PGjUmco
	rzU5Caj7FTu3xDowqs//ni8PkQf3kSkl9UdELhyoIymCK7tZuh+y6+zyM3RO95O3Z58=
X-Gm-Gg: AZFdTZcfGyRrVcE2+qUikwJ+gNTxb40/sOsybl1uKD7eSzPKMKfl04L0HkZm7RDgjda
	0S8HJQK6aIZCRNRoadFOXCHpsFyIF1PqOiPz4hGoJSEUi1DzU/kkVoMhE0OkLam5zZRgkW98iz+
	F8Rmr8NXytv8kXYIGYRNuRxnxltMFxmgm6yhFothjSY6QuKolQb/gmPV6oDDtIDFaB476vZq/f/
	t2TV04ZTO1vt7QvxnQVHvPlvu4ZwFnMOT7CxbfyO7OmogrlB/7GWKHtLdhpq1rFhoAKRMQYPmXM
	vee12GQjG3UECx7AAL78PJdYXUfGJpSfZtPEqxHMgEFVhuvHkuxzY6dTiXP1t8yaYq38NlBjmwC
	yNup6G0186iUTCxBFagZ++/AqOeFwOAtSfjwMAFtEJGM8nm/DFPOhcP4KdXTA6ZtlweXiITn56z
	ZK6ZwsA3AFhienLUfXsHNTdQ5YL39VHLmBQ2VZ2vA7AGvY8MCstNGkumDIGueKsfnkxKItnuqoL
	aMSGuj0RfoSoRp7AWO0e8dOBark9xaEuuBBjBeX9XUowIjTQr8/GHYjFzakluuLqdBH10afDXm1
	6lIf1Hl+tXe8PKXnfz8tFQybu2xeRdImB7+kxdsEBg==
X-Received: by 2002:a17:90b:4d0e:b0:3b0:bc3c:3e7 with SMTP id 98e67ed59e1d1-3b5e065796emr478714a91.10.1796351643859;
        Thu, 03 Dec 2026 18:34:03 -0800 (PST)
Received: from localhost ([2a03:2880:2ff:55::])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d486efsm6875802a91.9.2026.12.03.18.34.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 18:34:03 -0800 (PST)
Date: Thu, 3 Dec 2026 18:34:02 -0800
From: Joe Damato <joe@dama.to>
To: netdev@vger.kernel.org
Cc: michael.chan@broadcom.com, pavan.chebbi@broadcom.com,
	selvin.xavier@broadcom.com, kalesh-anakkur.purayil@broadcom.com,
	pabeni@redhat.com, kuba@kernel.org, edumazet@google.com,
	davem@davemloft.net, andrew+netdev@lunn.ch, horms@kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v7 0/4] bnxt_en: Make RING FREE more robust
Message-ID: <axImmkblZClXc2pc@devvm20253.cco0.facebook.com>
Mail-Followup-To: Joe Damato <joe@dama.to>, netdev@vger.kernel.org,
	michael.chan@broadcom.com, pavan.chebbi@broadcom.com,
	selvin.xavier@broadcom.com, kalesh-anakkur.purayil@broadcom.com,
	pabeni@redhat.com, kuba@kernel.org, edumazet@google.com,
	davem@davemloft.net, andrew+netdev@lunn.ch, horms@kernel.org,
	linux-kernel@vger.kernel.org
References: <20261202185628.847699-1-joe@dama.to>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202185628.847699-1-joe@dama.to>

On Wed, Dec 02, 2026 at 10:56:21AM -0800, Joe Damato wrote:
> Greetings:
> 
> On two production systems, I saw the following dmesg pattern:
> 
>   NETDEV WATCHDOG: transmit queue 0 timed out 6073 ms
>   Resp cmpl intr err msg: 0x51                  x20
>   hwrm_ring_free type 1 failed                  x12
>   hwrm_ring_free type 2 failed                  x8
>   AMD-Vi: IO_PAGE_FAULT  x3
> 
> Since v6, I searched our fleet logs and found the same pattern, a TX
> timeout followed by RING_FREE failures, on two more hosts.

Aright, I think I replied to everything Sashiko had to say. IMHO it
suggested some changes that are good for followups in net-next.

I suppose Broadcom can decide how to proceed here after reviewing Sashiko's
complaints?

Making the free path more robust turned out to be much trickier than I
originally thought it would be.

I think if this series is not acceptable, I will probably abandon this work
and move on to other things, so I don't expect to spin a v8 on this one.

I totally understand if this is not acceptable as-is or has bigger picture
issues (e.g. do we really wanna disable DMA if the FW misbehaves and make the
device unusable unless it is rebound ?).

In that case though I'll prob move on to other stuff and keep my fingers
crossed that the FW can be improved instead. Either way lmk.
