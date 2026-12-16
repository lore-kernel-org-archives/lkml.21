Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385772;
	b=zB+0mI+YStbVl7gQNuVCs/AECmhs2hGrLoOKTzvavkqadazu1FPtU7kypduGEexZJEMH
	 cHcCF/KCTuKjAxQ8Ipq/DEdfZrFnAo2NLAu6F1+lwB93EwqZkEpYs9ek9nrmcx6s481yX
	 Tifv5ypaWkxoH32BLHIJSvlvCDpOMoz+oCO+jMfF6FFWG3gVtWuejAc8bM0ZhJ3mRxwdq
	 EJHCFbQXPcWIulSHKmZ0ltSw6SYbXvMsjioQnGBC3jDgvkfOmI4jIA6uWccwmf53I28JK
	 daf2vObKK7B+KvQDF4gdbFzZIHw//LZOelMBGtW4jTCpi5yPNmkBf3/tKX+e/UAoYyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385772;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=0GnTjfyrlqqNWkSuOh6kkhS88+fIThMOGabsRUD9ULM=;
	b=Pby9u6+ZJPWS4sWt/Wnz0sfII/wJkteNKzjWZvoi6pmUsNJwXHXTWG03KmVNETz+SoNo
	 1JWjoPl2+cEYCCref3X4OC9kaXN4Vyfamotai41PD0X7OBW6rtbKRa+bJCOX9OTf+GU5f
	 Nx6gyebEhu2djOdskBQxleRhBjaoOZ+WnVjJo6frXfSjyJ/0+ygd66DNuAuU91OsB5NS4
	 3OFffNjaWaE6dLEBhD9Wi2pCm3cYGrwKBy6vQ7+Gq4gAUBPegx91hOziGYMPmjU6XLNcb
	 tFdnxFNhkXTxgMDwg9rPMj3cbDzwSHxfgNtbs4LgYOMLvLl5IIt9MLTviKs0+7ynviw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j7UpICoK;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1CF1606A33C;
	Wed, 16 Dec 2026 01:49:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1CF1606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j7UpICoK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797385772; x=1828921772;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=0GnTjfyrlqqNWkSuOh6kkhS88+fIThMOGabsRUD9ULM=;
  b=j7UpICoKfI0opIwaxVftHqse6if0aY22XuYVTqrrRiaogM/64OgvMfxu
   uje1D550M8Pa4nZjOypvH2Rslbpn+thm/ePS6znghRcBL3bg3QhJxTjCy
   6eWPImln/AoRa6y5K5Ukmo3M/h1k2Ng3ZlkcoRFmvbljIF8g+xoK9Qanb
   hY5mQPPXllxa7GkDHKQcqYQS+/fqwTront8KRPJQOiKBi14FB54fUj3ws
   1ma+s9JLbsuE6Kl+F7Xxgf33XVLcwZokNtXvy1A/4EJ/0Vc5IsXePQek6
   GHmBEd/HbbQIu58o1it70QfnjU/Cr5SzW+cZUiSEryRln9tIQPq7wZujS
   w==;
X-CSE-ConnectionGUID: qus7IuuCTduaSXyDxEgwiA==
X-CSE-MsgGUID: ranz587CSByQ+zwh+2F6Vg==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6350934"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6350934"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 17:49:31 -0800
X-CSE-ConnectionGUID: +CbTPZQoRl6URa02xL4plA==
X-CSE-MsgGUID: E71R1ddsQGKkC2jHj1d6Ww==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="17398442"
Received: from linux.intel.com ([10.54.29.200])
  by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 17:49:31 -0800
Received: from [10.238.144.109] (unknown [10.238.144.109])
	by linux.intel.com (Postfix) with ESMTP id 4B71620B8CD1;
	Tue, 15 Dec 2026 17:49:28 -0800 (PST)
Message-ID: <0089c4a1-225d-4c03-98c2-4075074e0d02@linux.intel.com>
Date: Wed, 16 Dec 2026 09:49:27 +0800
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
Subject: Re: [PATCH net v2] bonding: fix use-after-free in
 slave_kobj_release()
To: Greg KH <gregkh@linuxfoundation.org>
Cc: jv@jvosburgh.net, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 jamie.iles@oss.qualcomm.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, Jiayuan Chen <jiayuan.chen@linux.dev>,
 Simon Horman <horms@kernel.org>
References: <20261211003302.3934147-1-baoli.zhang@linux.intel.com>
 <2026121146-daredevil-snowboard-ce22@gregkh>
Content-Language: en-US
From: "Zhang, Baoli" <baoli.zhang@linux.intel.com>
In-Reply-To: <2026121146-daredevil-snowboard-ce22@gregkh>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


On 12/11/2026 6:04 PM, Greg KH wrote:
> On Fri, Dec 11, 2026 at 08:33:02AM +0800, Baoli Zhang wrote:
>> slave_kobj_release() dereferences slave->bond to check for 802.3ad mode
>> before freeing ad_info. The slave kobject's parent is the slave device,
>> not the bond, so the bond may already be gone when the release runs.
>>
>> Normally the last reference is put while the bond is still alive, but
>> with CONFIG_DEBUG_KOBJECT_RELEASE the release is deferred and the bond
>> can be freed first:
>>
>>    BUG: KASAN: slab-use-after-free in slave_kobj_release+0xe8/0x100 [bonding]
>>    Read of size 4 at addr ffff888112c99118 by task kworker/9:1/60681
>>    Workqueue: events kobject_delayed_cleanup
>>    ...
>>    Freed by task 60681:
>>     kvfree+0x31/0x40
>>     netdev_release+0x8b/0xc0
>>     device_release+0xdf/0x2a0
>>     kobject_delayed_cleanup+0x148/0x520
>>
>> ad_info is only allocated in 802.3ad mode and is NULL otherwise, since
>> the slave is allocated with kzalloc(), and the mode cannot be changed
>> while the bond has slaves. Drop the mode check and free ad_info
>> unconditionally.
>>
>> Fixes: b9ad3e9f5a7a ("bonding: wait for sysfs kobject destruction before freeing struct slave")
>> Signed-off-by: Baoli Zhang <baoli.zhang@linux.intel.com>
>> Reviewed-by: Jiayuan Chen <jiayuan.chen@linux.dev>
>> Reviewed-by: Simon Horman <horms@kernel.org>
>> ---
>> v2:
>>    - Collect Reviewed-by tags from Jiayuan Chen and Simon Horman
>>    - Cc Greg Kroah-Hartman, who reviewed the commit named in Fixes
>>    - No code change
>> v1: https://lore.kernel.org/netdev/20261120130814.2131659-1-baoli.zhang@linux.intel.com/
>>
>>   drivers/net/bonding/bond_main.c | 5 ++---
>>   1 file changed, 2 insertions(+), 3 deletions(-)
>>
>> diff --git a/drivers/net/bonding/bond_main.c b/drivers/net/bonding/bond_main.c
>> index 042d7c75548fa..ef4b024fa8611 100644
>> --- a/drivers/net/bonding/bond_main.c
>> +++ b/drivers/net/bonding/bond_main.c
>> @@ -1732,11 +1732,10 @@ static void bond_upper_dev_unlink(struct bonding *bond, struct slave *slave)
>>   static void slave_kobj_release(struct kobject *kobj)
>>   {
>>   	struct slave *slave = to_slave(kobj);
>> -	struct bonding *bond = bond_get_bond_by_slave(slave);
>>   
>>   	cancel_delayed_work_sync(&slave->notify_work);
>> -	if (BOND_MODE(bond) == BOND_MODE_8023AD)
>> -		kfree(SLAVE_AD_INFO(slave));
>> +	/* ad_info is only allocated in 802.3ad mode, NULL otherwise */
> I don't understand this comment, why is it needed, and what does it
> mean?  Who is that going to help in the future?

It was meat to say why the mode check is no longer needed before the 
kfree().  I will drop it in v3.  Thanks Greg.

> thanks,
>
> greg k-h
