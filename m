Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797558842;
	b=FqwP9Zt4eJUKHDsEDvQqqYUkFm7enJMDumG2smau8QRhyRm1hayl5qfMClTNU5rNAxwq
	 Af4i6eO5pzfDKBDRWhxl9fub6kHAB0GzDZXFUyW9fhJJ7gUwhzOkjYBfyctfPy6c+3EeK
	 KTeSjdWsPOsx7MF6cJbA6nJTYD07ZqF9FDLKWTe01Arxp9W90ND/mq8HFWxuOn7llvY0k
	 zgOhgAsRwbcaGgen1srPKwKG5ixLu8DMj5saKmcn/0dxiB22P7fvIqTRIVw3023JkLZYE
	 /upxnQlxO3iw/Xn8X9PNHjwJS6CQa0UE2Y6iDT8LuXd2B7owHU/n3P1RIQpXw3A8t0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797558842;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=U8ZnIq1sLeB8F98n1+7BTulPjfDHnlZjRY+TqtDQs0k=;
	b=0cMbrZiBa+KJeisW36XK1HhYUTaJ5C5afwIUC3miQgSabBjwDmWjgTkCc/qJC77MeEVx
	 ODNzb57732xkXZy0D+p86OAjGlHo7WweTkOZAnW1VbHGUi6YU30IRuCAi/4WjMm3JL3pB
	 bRDmKaxt0tZpdrFivsJnn3yoVOGXud9jDigQhQaxt2bvq06q962b6rMswImr80VUvKOYh
	 D0K2s2PzqQfqo7B7WhJosJlq5NWmb5v0utHp9hRsHDEt9DdV5qpSE0WSIe3bzLnH9J14J
	 j9IzYhbPJHiBENWVRHpFz+vUsP8+RpqCx1oatwyjwqAUOBwCnGyjSGmW4aH0BTER7HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="U/r1Gzq5";
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89436606A31D;
	Fri, 18 Dec 2026 01:54:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89436606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=U/r1Gzq5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797558842; x=1829094842;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=U8ZnIq1sLeB8F98n1+7BTulPjfDHnlZjRY+TqtDQs0k=;
  b=U/r1Gzq5oQtyECZNNiyOul5xS73v1r5Uysni2hOQOyOO0BOu2Ct4v/4T
   OUKLUAVb8m2Bcba6tdH/4PFbiWnZqnrJO1Ey0ACeASiX5HhoMw1bInRs1
   67Fa/7NY0YIY6zUukj1MYdy/nL28HNKnhyJuEhDQNZ1gBHsj1HulU7DoG
   Bcd97Yyrh3LJVTSgzdLozYwA5J0N20L+PoJ7S0ZPdslJRIHlKtz0oTrZr
   u7pmsqHy1JzikSaC8NBp2T8BEu49RYLf0I+IJ9Hz88Nwu42IRYb/J7JPD
   45ywYtCxFAuIpsHADuTdWDVFTMqVHyNNyAnhz5KeUsa+e6V2sKHdi3VrB
   Q==;
X-CSE-ConnectionGUID: ydevY9UFSFqxfQejv8iQNQ==
X-CSE-MsgGUID: mRvPmA1NSrK1gUsioWaXAA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6699113"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6699113"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 17:54:00 -0800
X-CSE-ConnectionGUID: mHkpUNf+Sv204oVCoYv3tg==
X-CSE-MsgGUID: IX09fXc3SLamKtY12xab5w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17735364"
Received: from linux.intel.com ([10.54.29.200])
  by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 17:54:00 -0800
Received: from [10.238.144.109] (unknown [10.238.144.109])
	by linux.intel.com (Postfix) with ESMTP id 7221D20B8CEE;
	Thu, 17 Dec 2026 17:53:56 -0800 (PST)
Message-ID: <f48dce14-2ece-4af4-b361-e1795eda614d@linux.intel.com>
Date: Fri, 18 Dec 2026 09:53:55 +0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v3] bonding: fix use-after-free in
 slave_kobj_release()
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, jv@jvosburgh.net, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, gregkh@linuxfoundation.org, jamie.iles@oss.qualcomm.com,
 linux-kernel@vger.kernel.org, jiayuan.chen@linux.dev, horms@kernel.org,
 liuhangbin@kylinos.cn
References: <20261216015133.1142601-1-baoli.zhang@linux.intel.com>
 <179751564147.3147.10963747181545446483@kernel.org>
Content-Language: en-US
From: "Zhang, Baoli" <baoli.zhang@linux.intel.com>
In-Reply-To: <179751564147.3147.10963747181545446483@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


On 12/17/2026 9:54 PM, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>
> Critical: 0 · High: 1 · Medium: 0 · Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
>
> - [High] The fix is incomplete for the problem it names.
>
> --
>
> bonding: fix use-after-free in slave_kobj_release()
>
> This patch removes the slave->bond dereference from slave_kobj_release().
> With CONFIG_DEBUG_KOBJECT_RELEASE, the deferred release can run after the
> bond has already been freed. ad_info is now freed unconditionally, which
> relies on it being NULL outside of 802.3ad mode.
>
>> diff --git a/drivers/net/bonding/bond_main.c b/drivers/net/bonding/bond_main.c
>> index 042d7c75548fa..a02d9c8218c22 100644
>> --- a/drivers/net/bonding/bond_main.c
>> +++ b/drivers/net/bonding/bond_main.c
>> @@ -1732,11 +1732,9 @@ static void bond_upper_dev_unlink(struct bonding *bond, struct slave *slave)
>>   static void slave_kobj_release(struct kobject *kobj)
>>   {
>>   	struct slave *slave = to_slave(kobj);
>> -	struct bonding *bond = bond_get_bond_by_slave(slave);
>>   
>>   	cancel_delayed_work_sync(&slave->notify_work);
> [Severity: High]
> Is this fix complete for the deferred release case it describes?
>
> This cancel_delayed_work_sync() is the only cancel of slave->notify_work.
> With CONFIG_DEBUG_KOBJECT_RELEASE it is deferred along with the rest of the
> release, but the notify work still targets the bond's workqueue.
>
> __bond_release_one() queues the work while it holds RTNL:
>
> __bond_release_one()
>    bond_set_slave_inactive_flags(slave, BOND_SLAVE_NOTIFY_NOW)
>      bond_set_slave_state()
>        bond_queue_slave_event()
>          queue_delayed_work(slave->bond->wq, &slave->notify_work, 0);
>
> RTNL is held, so bond_netdev_notify_work() fails rtnl_trylock() and
> re-arms itself:
>
> 	} else {
> 		queue_delayed_work(slave->bond->wq, &slave->notify_work, 1);
> 	}
>
> After that, __bond_release_one() drops the last reference with
> kobject_put(&slave->kobj). It does not cancel the work first.
>
> When the bond is deleted, netdev_run_todo() drops RTNL and calls
> bond_destructor(), which does:
>
> 	if (bond->wq)
> 		destroy_workqueue(bond->wq);
>
> The kerneldoc for destroy_workqueue() says it does not wait for delayed
> work whose timer is still pending: "All delayed_work must, therefore, be
> canceled before calling this function." drain_workqueue() only checks
> pwq_is_empty(), so it does not see an armed 1-jiffy timer.
>
> The timer can still be armed at that point. That happens if the last retry
> failed rtnl_trylock() because another task held RTNL, or if the work
> re-armed itself during the drain. Can the timer then fire into the
> destroyed bond->wq?
>
> In that case delayed_work_timer_fn()->__queue_work() would hit this
> WARN_ONCE:
>
> 	"workqueue: cannot queue %ps on wq %s\n"
>
> If the RCU-deferred free of the workqueue has already completed, it would
> read freed wq->flags instead.
>
> Would it make sense to also call
> cancel_delayed_work_sync(&slave->notify_work) in __bond_release_one()
> before kobject_put(&slave->kobj), while the bond and its workqueue are
> still alive? bond_netdev_notify_work() only uses rtnl_trylock(), so this
> should not deadlock under RTNL.

agree, this is a real issue.  will have v4 to add a 2nd patch that 
cancels the work before the slaves i put in both places.

pw-bot: cr

>> -	if (BOND_MODE(bond) == BOND_MODE_8023AD)
>> -		kfree(SLAVE_AD_INFO(slave));
>> +	kfree(SLAVE_AD_INFO(slave));
>>   
>>   	kfree(slave);
>>   }
