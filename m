Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.107
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796982357;
	b=iHT6LLExAQM5yJ2WCi1mk8YvKZ7a8vGAPhVMA+G797EFi4dFHmynuaKDu1jt+zTl6P38
	 c2rCN80tXiihBqoWBlRNWuIh8MrDErQLXBv1a7nukPSt05FCvbZrZpSIOzYgPUB6mA0AK
	 VoJtJDkcahQ6Sc6CbqmwU3YJUwW7u6pQiD5AQLW93vtqCM92Zq9KhMU8V797DVx9hKBFR
	 QJFWugbhl7t7FfFp4jaRieFyBAxYRSV9YsMyXgxmTeHjC2YGgl+JXbJSVwpnJ/6Bdmfyn
	 AN0hKPjjFduvxKKmDkA+/0j53dnF9gz1sa9AupoJPssmmx+XcvgktbZn+K6b3WOwdZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982357;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ZX1s221r2WPqnaAyky+43XMBhhhaWPbkDddnpCseZaA=;
	b=pQ5RfmemQ8Xx5q/eIUsGhEX1xAKGFykolgKLeV1jbxrozTiGFsLQio/x3rIGP/7V1uK7
	 W+KLbFLUMW03XlUOwMuIcGMIr8uQQV3rA0zBFOsywepSMX0f3G0bj9gXY2D3N7hVnmOpz
	 DDb5X5RZaIlySwu2Ze3WCORrFdTTPQa2scR/4rzQF5X6H7MAgZLW2PY2u1CCCx3599q9k
	 IK/KKe88q/2d1DCB4W2ZyfpkTZ8Bkn2wu3TUWuHzHknzwGsTtCug9t8c2tzbPkSzyQ2VJ
	 V9tl0/lmZsfrvifiNVNba75ZUTzi+mYkPqUNz/z2GxEozXUf8sWnP/knpGrTkRzaL/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JQGON1nA;
	arc=none smtp.remote-ip=95.215.58.107
Received: from mta1.migadu.com (out-107.mta1.migadu.com [95.215.58.107])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 913E4606A6AF
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:45:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 913E4606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JQGON1nA
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=oYEbpbj4ka599qJzhMBFzbD3e6g9vd6z0gHCY7/dewU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796982351; v=1; x=1797587151;
 b=JQGON1nAkZ89FfenR2rWG2hv7U8pT9JmPS4of1W4NVTQdysyIHNh9nSoIz5QhMagMIhViTUs
 zNBgzLTNh+cnqgdHHVeMhgx3kYwQkbotToNnd1zqgrqHaowLIh4NirSWkKT/WjwPXyWWcNdQjjH
 tYennCVnRyTBo6HzwfsKIeBM=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 495f993c88b53a84;
	Fri, 11 Dec 2026 09:45:47 +0000
X-Mizu-Trace-ID: 495f993c88b53a84
X-Migadu-Flow: FLOW_OUT
Date: Fri, 11 Dec 2026 17:45:38 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Baoli Zhang <baoli.zhang@linux.intel.com>
Cc: jv@jvosburgh.net, andrew+netdev@lunn.ch, davem@davemloft.net,
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
	gregkh@linuxfoundation.org, jamie.iles@oss.qualcomm.com,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Simon Horman <horms@kernel.org>
Subject: Re: [PATCH net v2] bonding: fix use-after-free in
 slave_kobj_release()
Message-ID: <axvGQixjyP_sOWtu@fedora>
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
> +	kfree(SLAVE_AD_INFO(slave));
>  
>  	kfree(slave);
>  }
> 
> base-commit: 08d0d57c8b4e3bb880f959d2ef94c67d4cce8a40
> -- 
> 2.43.0
> 

Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
