Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.63
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797561479;
	b=KT1qgbAR7INVKqz7xp3TgJhfAjJBjow5Z9uz0d1VqR+3ezyiwko/ibrQZflCIjm3vjtg
	 qXn39BU1kqFap771JXHcR5r2TAtV0YmkiWgPDuNLX0S6PohcWSsA/E4yaBFRdYFQjrjWq
	 QMIzY+fQkG4G6c9wuyrMeKnhIYCDQUagW3QEoW/fYM1FNMdxnfvvzi/iKLGVV+a9j2iKS
	 QaCOtZIyyKJgT8MkJp6joUTC3DwgbroHTaCOuSdqx39gMC/qN/a/LGLAkfsVTR7zIavl8
	 ngUNvAhNFjYQzswlsMJ/EKQKQiU2H2J9Ln8Bi4RryIBWX3hEE23twLUfJADKCs0NwSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797561479;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=gIrEh3oMzcPREoZFkv5+UqCdUA5sxheF0QYK4q83nu0=;
	b=2dsdffqAoXKJlGiBOlBFZlNCzxtOlL2MPkLIlYcwC5CVyAxuBF2zV86MmPHdq8zWT6ga
	 iVnUEzdEH9D6mbXLoclChV9JZCKalxnZ8VSxf3ZCUY94D6gvu67UQdk2odlag60kT6OAK
	 /y2GraAN6g7C0lyWO8trJ7DR7n+jwEaEQIUg7LqQuK1UTtPTleEBnudO5XK39yBjKcR44
	 paw5W2NVYRQoI1+aOkx4dimeMmX6ajFO39kXHTrzDiXUG75X5g1BWi8aVabsooNxfceHS
	 U3uVeiXQDzhQwvnV4X192kU1y5KHM9e5lhhxkEa7q2/W4AjxwyV0a9UTtMXXb7OqPGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=W17E2tj8;
	arc=none smtp.remote-ip=91.218.175.63
Received: from mta0.migadu.com (out-63.mta0.migadu.com [91.218.175.63])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37B5B606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:37:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37B5B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=W17E2tj8
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=3HB7EIZQuqkwtMyIzWnHJTajMxSeoFTXEzUlzeko/jM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797561477; v=1; x=1798166277;
 b=W17E2tj8n2gS30U1y+iyO/QlJIv8Myzqi39VtZnz0hczRpwitUdonv8habjMZ4IxvR58ZpbS
 V8hREZeIcIQML6Oyt6tYV8L0IGdw5jc/AL4ZrzfdnUOCh+TFjFcT7oJ64ieaL7zbRWcYjIAW8gH
 SIpi8a9k6P68gmW9V61AFhq4=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 0d9647795c6c3a85;
	Fri, 18 Dec 2026 02:37:56 +0000
X-Mizu-Trace-ID: 0d9647795c6c3a85
X-Migadu-Flow: FLOW_OUT
Date: Fri, 18 Dec 2026 10:37:49 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: netdev-bot+sashiko@kernel.org
Cc: jv@jvosburgh.net, andrew+netdev@lunn.ch, davem@davemloft.net,
	edumazet@kernel.org, kuba@kernel.org, willemb@google.com,
	pabeni@redhat.com, jon.toppins+linux@gmail.com, shuah@kernel.org,
	jay.vosburgh@canonical.com, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net-next 1/3] bonding: use curr_active_slave for ignore
 updelay if available
Message-ID: <ayScfeDywYQ-qSfl@fedora>
References: <20261215-bond_balance_rr-v1-1-9a19f8aedac3@kylinos.cn>
 <179749844599.3147.1342882143312184521@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179749844599.3147.1342882143312184521@kernel.org>

On Thu, Dec 17, 2026 at 09:07:25AM +0000, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] The fix leaves balance-tlb (mode 5) and balance-alb (mode 6)
>   with tlb_dynamic_lb=1 (the default) on the usable_slaves branch of…
> 
> --
> 
> bonding: use curr_active_slave for ignore updelay if available
> 
> This commit changes bond_miimon_inspect() so that balance-rr and broadcast
> use curr_active_slave, as active-backup already does, to decide whether
> updelay should be ignored. Previously those modes checked usable_slaves,
> which they never build. All other modes keep using the usable_slaves
> count.
> 
> > diff --git a/drivers/net/bonding/bond_main.c b/drivers/net/bonding/bond_main.c
> > index e6e7a58179d7e..d313126c96afb 100644
> > --- a/drivers/net/bonding/bond_main.c
> > +++ b/drivers/net/bonding/bond_main.c
> > @@ -2707,7 +2707,9 @@ static int bond_miimon_inspect(struct bonding *bond)
> >  	struct list_head *iter;
> >  	struct slave *slave;
> >  
> > -	if (BOND_MODE(bond) == BOND_MODE_ACTIVEBACKUP) {
> > +	if (BOND_MODE(bond) == BOND_MODE_ACTIVEBACKUP ||
> > +	    BOND_MODE(bond) == BOND_MODE_ROUNDROBIN ||
> > +	    BOND_MODE(bond) == BOND_MODE_BROADCAST) {
> >  		ignore_updelay = !rcu_dereference(bond->curr_active_slave);
> >  	} else {
> >  		struct bond_up_slave *usable_slaves;
> 
> [Severity: Medium]
> Should balance-tlb and balance-alb with tlb_dynamic_lb=1 (the default)
> also be in this list?
> 
> Commit f8a65ab2f3ff, which is in the Fixes tag, moved TLB and ALB off
> curr_active_slave along with RR and broadcast. In dynamic TLB/ALB,
> miimon does not seem to keep bond->usable_slaves up to date.

In my cover letter I added a note.

1. In default modes 5 and 6, enslaving links that are still waiting for
   updelay can build an empty usable_slaves array. This is not related
   to this patch and should be fixed separately.

> 
> When bond_miimon_commit() promotes a slave to BOND_LINK_UP, the path is
> bond_miimon_link_change()->bond_alb_handle_link_change(). That function
> only rebuilds the array for nondyn TLB:
> 
> drivers/net/bonding/bond_alb.c:bond_alb_handle_link_change() {
>     ...
> 	if (bond_is_nondyn_tlb(bond)) {
> 		if (bond_update_slave_arr(bond, NULL))
> 			pr_err("Failed to build slave-array for TLB mode.\n");
> 	}
> }
> 
> bond_slave_netdev_event() does rebuild the array on NETDEV_CHANGE.
> However, with updelay > 0 the slave is still BOND_LINK_DOWN or
> BOND_LINK_BACK when carrier returns. bond_slave_can_tx() requires
> BOND_LINK_UP, so the recovering slave is not added and the count can
> stay at 0.
> 
> Here is an example. All ALB slaves are down, and slaves A and B get
> carrier back within the updelay window:
> 
>   carrier events for A and B
>     bond_update_slave_arr() -> usable_slaves->count == 0
> 
>   inspect pass 1
>     ignore_updelay = true
>     A -> BOND_LINK_UP, ignore_updelay = false
>     B keeps its updelay
> 
>   commit
>     A becomes UP and curr_active_slave is set
>     usable_slaves is not rebuilt (dynamic ALB)
> 
>   inspect pass 2
>     usable_slaves->count is still 0 -> ignore_updelay = true
>     B's delay is forced to 0 and B goes UP at once
> 
> Can B skip updelay this way even though the bond already has an active
> link? bonding.rst section 13.1 only allows this for the first link that
> comes up when there are no active links.
> 
> The commit message says:
> 
>   The modes that relay on usable_slaves keep the same.
> 
> Dynamic TLB/ALB do not use usable_slaves to transmit, though.
> bond_mode_uses_xmit_hash() excludes them, and the bond_update_slave_arr()
> kernel-doc lists only the nondyn TLB/ALB case:
> 
>   * (c) (BOND_MODE_TLB || BOND_MODE_ALB) && tlb_dynamic_lb == 0
> 
> bond_change_active_slave()->bond_alb_handle_active_change() keeps their
> curr_active_slave correct. Would a condition like
> bond_uses_primary(bond) || ROUNDROBIN || BROADCAST cover these modes as
> well?

Maybe we can just use condition like !bond_mode_uses_xmit_hash(). I will
update the patch and test case.

Thanks
Hangbin
