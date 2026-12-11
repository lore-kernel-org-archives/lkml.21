Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796983455;
	b=HrdH/ZUZehFUrqrE/4xiIlsY3bq3tJacWRYKUVpw60Hez4PWCcP/fSuzpJttZRO5u4u3
	 vJxQZDgGwSgN7Vt9kWiCOgUGWgh1LYCqkffJmhyM/q0+ILFuMtG6FqUZoAokAvYPujURv
	 NBDoUKtwFHIUaPEBhEUWPexvtxHKcIPAv4lUzZsnwJ0ZuHhds5l6rU1JIfl1DKFnro96B
	 pItYYTs52iBqkvq8oPpGh9oEtxOJVeL7KS/04S0P5wrIfRoDpUhQ0M/DSCJg4auPiRtxk
	 mpppyVUp4MdUqquupTaQQoZf7dO6DGH3SR74I/e6357Slp6R6sKo1XqYjoYQO2OvRlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796983455;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=aoW2hk9SIT2ZLj0Pys4Q2tJn3xwvZZzsj7IOiH/oWZg=;
	b=hCy6wPO3bQcXeUtwi83RvK+fWbGyOh/IRgo+rqD39FZMVoUj1POUBHbn+haW/7G96y8S
	 qPzhPeuR08TOGXYAU1m0EI/2LueRG9LXtSLSwsHRd1zN2MQtbu8wYsh5sKhXV0X2SyChp
	 cs+rA0TmFGL08mVLU2sbLkwJBQN3iIehi+rdjgyb63tf+asxL5N//MTosnYuJl/1q+tA2
	 qZnZWmB5rFzvX9PnAWsqUx4alwc2/86BPQpvbU6xgv91VFaMMki5FIvEBQZ/6WqFMIdiM
	 ImM4Ej/W2Ils5wL+1NPoJ/3A9dgSLbWOsOTnuUKLaXIudhc8KCQWmJ9lH0BSsBDv/JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JQntV660;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A204F606A687;
	Fri, 11 Dec 2026 10:04:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JQntV660
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2A7D1F00A04;
	Fri, 11 Dec 2026 10:04:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796983455;
	bh=aoW2hk9SIT2ZLj0Pys4Q2tJn3xwvZZzsj7IOiH/oWZg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JQntV6600hwR0Dduf74VVdKIWL5lZmEQtTLjHk2CDBNk5QVLPEHONFtQBjbQlWbnI
	 X8BgDx8mNXLgGq4flyJlTvBMcEhPDnkOeX2sOaMCI1Qj8AK91+aSE7a7ZunUV79slB
	 eszKCtpsveFdoGnp9EoRiKfshASLB0t1iZeAXI4k=
Date: Fri, 11 Dec 2026 11:04:11 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Baoli Zhang <baoli.zhang@linux.intel.com>
Cc: jv@jvosburgh.net, andrew+netdev@lunn.ch, davem@davemloft.net,
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
	jamie.iles@oss.qualcomm.com, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, Jiayuan Chen <jiayuan.chen@linux.dev>,
	Simon Horman <horms@kernel.org>
Subject: Re: [PATCH net v2] bonding: fix use-after-free in
 slave_kobj_release()
Message-ID: <2026121146-daredevil-snowboard-ce22@gregkh>
References: <20261211003302.3934147-1-baoli.zhang@linux.intel.com>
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
In-Reply-To: <20261211003302.3934147-1-baoli.zhang@linux.intel.com>

On Fri, Dec 11, 2026 at 08:33:02AM +0800, Baoli Zhang wrote:
> slave_kobj_release() dereferences slave->bond to check for 802.3ad mode
> before freeing ad_info. The slave kobject's parent is the slave device,
> not the bond, so the bond may already be gone when the release runs.
> 
> Normally the last reference is put while the bond is still alive, but
> with CONFIG_DEBUG_KOBJECT_RELEASE the release is deferred and the bond
> can be freed first:
> 
>   BUG: KASAN: slab-use-after-free in slave_kobj_release+0xe8/0x100 [bonding]
>   Read of size 4 at addr ffff888112c99118 by task kworker/9:1/60681
>   Workqueue: events kobject_delayed_cleanup
>   ...
>   Freed by task 60681:
>    kvfree+0x31/0x40
>    netdev_release+0x8b/0xc0
>    device_release+0xdf/0x2a0
>    kobject_delayed_cleanup+0x148/0x520
> 
> ad_info is only allocated in 802.3ad mode and is NULL otherwise, since
> the slave is allocated with kzalloc(), and the mode cannot be changed
> while the bond has slaves. Drop the mode check and free ad_info
> unconditionally.
> 
> Fixes: b9ad3e9f5a7a ("bonding: wait for sysfs kobject destruction before freeing struct slave")
> Signed-off-by: Baoli Zhang <baoli.zhang@linux.intel.com>
> Reviewed-by: Jiayuan Chen <jiayuan.chen@linux.dev>
> Reviewed-by: Simon Horman <horms@kernel.org>
> ---
> v2:
>   - Collect Reviewed-by tags from Jiayuan Chen and Simon Horman
>   - Cc Greg Kroah-Hartman, who reviewed the commit named in Fixes
>   - No code change
> v1: https://lore.kernel.org/netdev/20261120130814.2131659-1-baoli.zhang@linux.intel.com/
> 
>  drivers/net/bonding/bond_main.c | 5 ++---
>  1 file changed, 2 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/net/bonding/bond_main.c b/drivers/net/bonding/bond_main.c
> index 042d7c75548fa..ef4b024fa8611 100644
> --- a/drivers/net/bonding/bond_main.c
> +++ b/drivers/net/bonding/bond_main.c
> @@ -1732,11 +1732,10 @@ static void bond_upper_dev_unlink(struct bonding *bond, struct slave *slave)
>  static void slave_kobj_release(struct kobject *kobj)
>  {
>  	struct slave *slave = to_slave(kobj);
> -	struct bonding *bond = bond_get_bond_by_slave(slave);
>  
>  	cancel_delayed_work_sync(&slave->notify_work);
> -	if (BOND_MODE(bond) == BOND_MODE_8023AD)
> -		kfree(SLAVE_AD_INFO(slave));
> +	/* ad_info is only allocated in 802.3ad mode, NULL otherwise */

I don't understand this comment, why is it needed, and what does it
mean?  Who is that going to help in the future?

thanks,

greg k-h
