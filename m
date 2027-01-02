Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798884641;
	b=RUmDsUHxjtU/24Omzh5pYOxIo2uiYR7JcdoMQcV3+PNYp9sF3HFkv9KGNaPsN7ZGUFmc
	 rh7l1qAdI3HGU/wdMBOoCJVTxYfMfTUJhY6Gzq+opRCKAe047vjfAcIEOr9/p3z/LPmJh
	 vmXXBEbM9ogrW0VhMGvJhbmGPQ94DVkuSfwMVYcR7Hq6i6MPjdL3ag9O6yWChhDL00vRJ
	 dqVA7Kt5Jbg9MGp/uCP2ETZp369NASJuMP/j4PyJ7AWE/5vXWf4rChu4Tppkdy4D7jqiC
	 MkC0ToL0rnJ99jNHGBgEoYKk/OSdvqqf3d/EMlIcKn8tct4E9/sbqBykirqTz1KbiVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798884641;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iwpp/aU8eV4qctTrUr8y2re+zkz5X17pMLqUO50ZgWA=;
	b=rgRj4pw/gyQphh8qZ8zhKJWGQHWVH1U8pA7YDqoAnGf/1t5q3GyPcCqDupDp2NPgWksr
	 YmfZVLxE8ycK4HTzTh4/yMfe5Y4Ls5YkqOzqQe7Z+ayT4+5Hy02RDkwkLBPPBDRJpxmHb
	 M/GdDTSOwjPHr3U47HpJkX9272gvYBnUNfV0rKzjX4dvHF9VYk5K2KstF8ZTU200Mahj1
	 iakrkFOPdaTiz+AjQDrbi+3w9oRz6SskxbKirU0Rpr9nkpFseQ3p8fm6PRbk6OBIRYIRQ
	 fILcUnORed4yiqm7Sg0Cvd4Vl6glp/bb+DW/miCAmGkLpIhmyjPu+YmLajcikfub3AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=HmIZQv1E;
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E401606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 10:10:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E401606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=HmIZQv1E
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id 5C974240101
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 11:10:38 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1798884638;
	bh=iwpp/aU8eV4qctTrUr8y2re+zkz5X17pMLqUO50ZgWA=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:From;
	b=HmIZQv1ECM+1i78Q5RYYu2hTFOIketK2VFxBygq7y78akRU4yIU+nu80qc62N+Ap9
	 wxz8yJ5Mw2N+RDLEkS/yqZT0bUboVFET4eV9ga8oe0aVssrozXurNXYfeUyLYKTFcA
	 C3s/QS9BcWU9QUb/LecL1cRPBWs6/9Tgkp1EzXiZzYvFG5zlwhIwwSPMvMLJWNLbq+
	 hYDvA4+fPJOzrej0p6V5LCnuvzBVBQ0g1fuIoNIcSjBLHyMwW1rCSZiqjG2vzzNyKf
	 qCIdrN+aTQK/HyMieBEZ7WzW8irptJHlWPmUyHfLPuy/QbdjP1qZOkG8sGc4914hbh
	 eWQZrxNYhFjBw==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4k1bzG0Ndyz9rxB;
	Sat,  2 Jan 2027 11:10:34 +0100 (CET)
From: Nick Hainke <nick.hainke@posteo.de>
To: Jakub Kicinski <kuba@kernel.org>
Cc: Xin Yi Hsu <xy@heapracer.io>,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net/sched: taprio: start newly created qdisc deactivated
Date: Sat, 02 Jan 2027 10:10:35 +0000
Message-ID: <20270102101020.3118865-1-nick.hainke@posteo.de>
In-Reply-To: <20261229153343.6ebf6f51@kernel.org>
References: <20261219191618.163132-1-xy@heapracer.io> <20261229153343.6ebf6f51@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Tue, 29 Dec 2026 15:33:43 -0800 Jakub Kicinski wrote:
> The fix looks odd, the code seems like it wants to stop and start
> the timer when necessary. Looks like change unintentionally starts
> it which is what we should be addressing rather than adding
> unidiomatic workarounds.

The restart side is missing as well. taprio_reset() cancels
advance_timer since 44d4775ca518 ("net/sched: sch_taprio: reset child
qdiscs before freeing them") and only taprio_change() arms it. After
a link flap a software schedule stays on the entry it had, and once
the gate_close_time of that entry has passed, every class whose gate
closes in the cycle is held until the schedule is installed again.
On net-next 5bfc6aa65567, in a VM:

  ip netns add tp
  ip link add v0 numtxqueues 2 type veth peer name v1 netns tp
  ip addr add 192.0.2.1/24 dev v0
  ip -n tp addr add 192.0.2.2/24 dev v1
  ip link set v0 up
  ip -n tp link set v1 up
  tc qdisc replace dev v0 root taprio num_tc 2 \
    map 0 1 0 0 0 0 0 0 0 0 0 0 0 0 0 0 queues 1@0 1@1 base-time 0 \
    sched-entry S 01 20000000 sched-entry S 02 20000000 clockid CLOCK_TAI
  sleep 1
  ping -q -c 5 -i 0.2 -W 1 192.0.2.2    # 0% packet loss
  ip link set v0 down; ip link set v0 up
  sleep 1
  ping -q -c 5 -i 0.2 -W 1 192.0.2.2    # 100% packet loss

A carrier loss does the same, and so does a change to fewer TX queues
(netdevsim, ethtool -L), where the qdisc of an active device is reset
and no event follows.

I tried two fixes, both pass these three cases:

- cancel in taprio_reset() only for a deactivated qdisc and start the
  timer again from the netdev notifier that taprio already has,
- drop the hrtimer_cancel() from taprio_reset(); the timer then runs
  without a link.

Neither keeps taprio_change() from arming the timer on an inactive
device, so Xin Yi's case stays. Which way would you take the timer?
I can send an RFC for the restart and fit it to what Xin Yi does.

Found with AI help (Claude).

Nick
