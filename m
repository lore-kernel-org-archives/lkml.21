Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798583057;
	b=wigMF0RvMB5w6e5vuQ0Eqcx7XcFBu3imzMcwyfP3RgqKG/Nv02Ndxheew2kYhEJSaRO+
	 N48lr1FHtf9qxywgDQ/E68yaqoDgf42v3iFRK8TpMMfJFaNpbAXTNzve675nhtpYIbp1+
	 4rfuJ2uv6vpuEIvlKzj6AG2mJONBteiuUe+MlMKlw6FsOeSm+tO4jXcQ2L+Og7XCqmyZt
	 5Yhk1p3HN8yyUW4s/PVibuxnpE5At+50OPnw8BOISOfmM9PGFbmIiOp/thBeD569BXg77
	 AKm5rXxIIXL1W6tbAosgsan+m96HWgmJ0Lois3kipM+Rg2/wXs4BmZcN4FRTX/chk5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798583057;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=KqiUY4VSBRMcPSJjwRKhEKsKYD8SNzysRrBlq5je8/k=;
	b=yWkSM4BytmFWg9zvmH2OhC8MWdmT7EzMNBtuDDucpkMGyE1kfmy/YQJl58C0RiT37zYZ
	 KfSwfoFPd7x/K+LoHc6GO5WXzXOkq7HV6fGi9/FVirBVXKPntlSQw8XyjC9GMnnznlFm8
	 euCjZkm8xfv6rTQtVg7AF7Vd+IsJ1yA3gLz0aElaUpcZV54ZQ0VYB4EjszhlPc98B+2Yp
	 ZJ+iZWeclVmwy3llzPmEF6OlcEplVgm3DrvR6nCyE+59HO2akpV3ZR12z2tAuI5h8zkj0
	 TCnjb7561Igr1Oescz3NPuHnCERQTHOxTwN28LOdedGzNEFkTdUkSgy22zpxP2enK5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="azA/Dq5G";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57199606A31F;
	Tue, 29 Dec 2026 22:24:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=azA/Dq5G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 827CD1F000D9;
	Tue, 29 Dec 2026 22:24:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798583056;
	bh=KqiUY4VSBRMcPSJjwRKhEKsKYD8SNzysRrBlq5je8/k=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=azA/Dq5G9SPT0ttHKshllsRHIz3yp196tz72I1MV8yPinFraoI5abyudQlYogxn8X
	 9unOC/pLKy5dgSLO2aqSZjpspc6yaIef8TcMxhdnmiURtb+Z22FD6Gpf0D1gtIHmU1
	 0S0Vu/KIu084aqJK2WnBy+uctL50sjrKWr0Uub9Eln8Hs4wBU5xRARYX/V/aVmjrtZ
	 07LhQuFwkYXPGwyCCwYB+czqoLtH3n1JGcGuG9WrUGWLaCKDhe4VF6EIn3e+4T+V+d
	 V+B9ZA23dKNKp1yjNDrvP4GYFzUlAbDDixJOMe9AWIYyWobQZPfStlYt/2GOqhKsNb
	 Qtib4AWhP0hTg==
Date: Tue, 29 Dec 2026 14:24:15 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Stanislav Fomichev <sdf.kernel@gmail.com>
Cc: Eva Kurchatova <eva.kurchatova@virtuozzo.com>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman
 <horms@kernel.org>, Sridhar Samudrala <sridhar.samudrala@intel.com>,
 Sabrina Dubroca <sd@queasysnail.net>, Cosmin Ratiu <cratiu@nvidia.com>,
 Stanislav Fomichev <sdf@fomichev.me>, Faicker Mo <faicker.mo@gmail.com>,
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org
Subject: Re: [PATCH net v3 0/2] net: fix self-deadlocks syncing features to
 a locked lower device
Message-ID: <20261229142415.47ce61da@kernel.org>
In-Reply-To: <azQPhj54yxrCfHyJ@devvm16445.scu0.facebook.com>
References: <20261229011252.4163902-1-eva.kurchatova@virtuozzo.com>
	<azQPhj54yxrCfHyJ@devvm16445.scu0.facebook.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 29 Dec 2026 11:57:21 -0800 Stanislav Fomichev wrote:
> On 12/29, Eva Kurchatova wrote:
> > An upper device that lacks LRO disables it on its lower device under
> > the lower's instance lock. Two notifications can get there from a task
> > that holds that lock already: NETDEV_FEAT_CHANGE of the lower, and then
> > NETDEV_REGISTER of a net_failover primary. Originally triggered by
> > enabling mlx5 LRO on a host with VM macvtaps on top of it, an identical
> > syzbot report was found. Does not reproduce with the series applied.
> > 
> > Tested in QEMU with lockdep and KASAN, netdevsim as the lower device.
> > The net_failover runs had Runyu Xiao's net_failover fixes applied [1],
> > without which lockdep turns itself off as the failover device registers.
> > 
> > [1] https://lore.kernel.org/netdev/20261220102809.4083760-1-runyu.xiao@seu.edu.cn/
> > 
> > Changes in v3:
> > - Skip the lower's lock when the notifying context holds it, instead of
> >   a trylock with the job deferred to netdev_work, which runs without
> >   RTNL since commit 5a81c72ef9ad ("net: run netdev work under the
> >   ops-compat lock"). The feature is disabled synchronously again.
> > - New patch 2: the same deadlock from NETDEV_REGISTER of a net_failover
> >   primary, which v2's trylock also covered.
> > - Rebased on net.
> > 
> > Link to v2: https://lore.kernel.org/netdev/20261027140121.1192299-1-eva.kurchatova@virtuozzo.com/
> > 
> > Changes in v2:
> > - Send no NETDEV_FEAT_CHANGE when disabling the feature fails, the upper
> >   deferred the job again and the recursion overflowed the stack.
> > - Run the deferred job on a detached device too, instead of dropping it:
> >   before the patch the caller waited for the lock and then disabled the
> >   feature regardless of the presence.
> > - Correct the kernel-doc of netdev_features_change() that it may disable
> >   features, and explain its locking.
> > 
> > Link to v1: https://lore.kernel.org/netdev/20261023000951.237641-1-eva.kurchatova@virtuozzo.com/  
> 
> Sorry for coming late to the party, but have you considered a direction
> similar to commit cd1c188db109 ("vlan: defer real device state propagation
> to netdev_work"): make the upper's FEAT_CHANGE async.
> We'll have to fix each particular upper (including your example with
> macvlan), but at least it is gonna be consistent with the direction
> in cd1c188db109?
> 
> Also, you mention the reproducer, would be nice to have it in the
> selftests tree.

Could you get or generate a repro and take over perhaps?
This is v3 and it's not converging so let's drop the human proxy 
from the LLM discussion.
