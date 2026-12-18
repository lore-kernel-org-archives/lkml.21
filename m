Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578261;
	b=U/gHEbN3MJrWT001IDLgLOjrBc9Nk8uWQHf0ZQv4DKpLxm5wqjAgskRo7drQFKiWcqLJ
	 FolTP43gAoL7Jb5UG7TG8Dqpi6bXmNrYF6a/MD0PZABos4FFb26gpLP5saRO3dDwSb5uC
	 Moj+foDGrXhkc3I+pj8irv17koprOQHyPit0ZeTgxiNALLgepBxbbIq3nlk7qFoNuarmM
	 ACqyZDhldu9NSHs3OFZn8bF33mgepcBxik7Wqmw6LHEV7jJ+Ss33f3u2BCv0pdl3sdS7z
	 VOg2+RUUseN6r4RhGwQ3zsh+a7BpavpJ+2ESi1dvV58s0LMEfUjRKejQouWcMxltIow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578261;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=gVLCSuPgHFXwlOxtSWXkyObazWn0bA3G12LrK5w+PTI=;
	b=P3SFXc9uY5fMsJIMZUwLGkGSwK8LCkWN4lUxzIkIEHAkt3+O6SkpfEgcuxRp/8iDVqmc
	 c6udjccxQIqdxkq9k2VSIXmhtvbZQqDIvlWWzqRc+fQCQZrYBDkj6E2y88NG0URn2cJQu
	 HLl119HxRf8hvcfIVKIOyYNuNflv+i2ZKllO/0l3nUo1D4sy9MqKO+qsllQb/5NDNw7VW
	 l9RrOu4UjMTAgrX8np20ZVLc5vlDj+Ye0Nl+3H402H2Tn7TxIp+aCN3OoAmJqKLaya+Yg
	 CBflEhtFLolE2nYX8lFIW4HA+Y+0hZpFLZG2TeNzWl3i+QvhiArC2VK6dyrwdiiRkog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XRn0rOQV;
	arc=none smtp.remote-ip=91.218.175.33
Received: from mta0.migadu.com (out-33.mta0.migadu.com [91.218.175.33])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B06BE606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:17:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B06BE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XRn0rOQV
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Kn1dsDBQ4XljIPmoCwnKog0D3BbrPGnmAY2zWAj2vGo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797578258; v=1; x=1798183058;
 b=XRn0rOQVJ19evHbJicLsEKbVopaBiHeP6n0ktjIIqz3OSIX9SIBC0yc3mSTJ1F4OB9oaPS4i
 6GlnMnoM01hSFp82KiQ1SeM2F1wOfrbHtX/6dz+Z8dKrq0uPAubS6c8mKT+e8uC930nfVXSPB+p
 YE6S9xm+HihtsnZGeLkkoJNQ=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 85d94dc9597c0700;
	Fri, 18 Dec 2026 07:17:38 +0000
X-Mizu-Trace-ID: 85d94dc9597c0700
X-Migadu-Flow: FLOW_OUT
Date: Fri, 18 Dec 2026 15:17:26 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Baoli Zhang <baoli.zhang@linux.intel.com>
Cc: Jay Vosburgh <jv@jvosburgh.net>, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jamie Iles <jamie.iles@oss.qualcomm.com>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Simon Horman <horms@kernel.org>,
	Hangbin Liu <liuhangbin@kylinos.cn>
Subject: Re: [PATCH net v4 2/2] bonding: cancel the slave notify work before
 putting the slave
Message-ID: <ayTeBgM2CFKaeW-7@fedora>
References: <20261218015817.2859365-1-baoli.zhang@linux.intel.com>
 <20261218015817.2859365-3-baoli.zhang@linux.intel.com>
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
In-Reply-To: <20261218015817.2859365-3-baoli.zhang@linux.intel.com>

Hi Baoli,
On Fri, Dec 18, 2026 at 09:58:17AM +0800, Baoli Zhang wrote:
> Commit b9ad3e9f5a7a ("bonding: wait for sysfs kobject destruction before
> freeing struct slave") moved the cancel of slave->notify_work into
> slave_kobj_release(). With CONFIG_DEBUG_KOBJECT_RELEASE that release is

CONFIG_DEBUG_KOBJECT_RELEASE is a very corner case. I think this series
should be target to net-next.

> delayed, and by the time it runs the bond may have destroyed bond->wq.


After kobject_put(&slave->kobj), the slave_kobj_release() will still
be called even bond->wq is destroyed, right?

> 
> __bond_release_one() queues the notify work while holding RTNL, so the

Do you mean the slave->notify_work, can you explain where it is called in
__bond_release_one?

> work fails rtnl_trylock() and re-arms itself with a one jiffy delay.
> destroy_workqueue() in bond_destructor() does not wait for a delayed
> work whose timer is still pending, so the timer can fire later and try
> to queue the work on the destroyed workqueue, which triggers the
> "cannot queue" warning in __queue_work().

Honestly, I don't think this warning needs fixing. It only appears
when CONFIG_DEBUG_KOBJECT_RELEASE is enabled. And the notify_work will
eventually be canceled in slave_kobj_release().

Thanks
Hangbin
> 
> bond_enslave() has the same problem on its error path.
> 
> Cancel the work before putting the slave in both places. The work only
> trylocks RTNL, so cancelling it synchronously under RTNL is fine.
> 
> Fixes: b9ad3e9f5a7a ("bonding: wait for sysfs kobject destruction before freeing struct slave")
> Signed-off-by: Baoli Zhang <baoli.zhang@linux.intel.com>
> ---
>  drivers/net/bonding/bond_main.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/net/bonding/bond_main.c b/drivers/net/bonding/bond_main.c
> index a02d9c8218c22..f3a2a5d1a12dc 100644
> --- a/drivers/net/bonding/bond_main.c
> +++ b/drivers/net/bonding/bond_main.c
> @@ -2398,6 +2398,7 @@ int bond_enslave(struct net_device *bond_dev, struct net_device *slave_dev,
>  	dev_set_mtu(slave_dev, new_slave->original_mtu);
>  
>  err_free:
> +	cancel_delayed_work_sync(&new_slave->notify_work);
>  	kobject_put(&new_slave->kobj);
>  
>  err_undo_flags:
> @@ -2599,6 +2600,7 @@ static int __bond_release_one(struct net_device *bond_dev,
>  		slave_dev->priv_flags &= ~IFF_BONDING;
>  
>  	bond_xdp_set_features(bond_dev);
> +	cancel_delayed_work_sync(&slave->notify_work);
>  	kobject_put(&slave->kobj);
>  
>  	return 0;
> -- 
> 2.43.0
> 
