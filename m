Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585245;
	b=3UA1iHzaRQMQ2sJdoEs0KT8u+tpLygtFEwO9ykcuD6yag+u6HHqfnb9KzKzZA9iwzhVE
	 8BzMyuho9ODGm0V3epyD/4tmo0jcJvdtYgIbhurVnk+ysYd3wCtOXnKqJAiv7SDKlPZY0
	 j6IHR0URDfB3CozDaSM3hq+unBKIYmc8BIR2IKayGGO1SwWgd5lUU204iKrdugKnycwb6
	 fUZOX6U5lVSiru8UpPi/Pe7fmL5GEBuF0mXuNHxBY8I3pjQLapD5LWxmOKfBofmUFjhJq
	 4unrEJSk/3mIACpVgvxG4eXpMIhat7aVr+N3iRv66oeoyTHircdRLfrbvUIlJtYnp8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585245;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:CC:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=GvOi5fXTYJh96QQJekAqjl4aymUF2VVIOg+K3SNF6GA=;
	b=KnsrXFiZKkLkO+52buFkeyjOaPYFD3mv28bGZwPYAbA23VE6kdFi3azPTZw0clCOVSzh
	 UImJrOjMf+WOloO9FN6qB+QgOrYsV99moxzFgK35A18hrCiPKc3EHi8FZ9GbHCyua5kIC
	 ZJYyW1Kan4qTXdrfHgJAcTzrwjGOpNw4WYuUm1EpL80ubOc722CyJ171OY9piXV/xLgYB
	 eLS4a/dYHD6Gx/CMO9h1KNB8LElnCmprhlBDza4DymxT+p9Iz/8yZem4oU6drwu27aKlV
	 +aXmOG/Z2+0634CWF37lfLWPM7TqY6SravnvnnZE/3Xy7S0D8RN7gZaKe6qHzL05b6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=5zJPQu8W;
	arc=none smtp.remote-ip=113.46.200.227
Received: from canpmsgout12.his.huawei.com (canpmsgout12.his.huawei.com [113.46.200.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EFE0606A685
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:14:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EFE0606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=5zJPQu8W
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=GvOi5fXTYJh96QQJekAqjl4aymUF2VVIOg+K3SNF6GA=;
	b=5zJPQu8WnPlkp91KOOBOy1j4kAJQl1imG6BeOX/cxQZkxCjHDghCLLVRN+njJ7h/HuuWvLOUm
	KOS2/poFOfEjTHmdpkQZfUoFUVocSgyMcWbgh0QYAWwKuxLUNod+yp3Cmr38CuRUf4nLV3hPaHu
	1s0ebF2SKMJAshxp3m7QC04=
Received: from mail.maildlp.com (unknown [172.19.163.163])
	by canpmsgout12.his.huawei.com (SkyGuard) with ESMTPS id 4jrMNw1flhznTc0;
	Fri, 18 Dec 2026 17:12:16 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id C92ED40563;
	Fri, 18 Dec 2026 17:13:54 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 18 Dec
 2026 17:13:54 +0800
Message-ID: <ce83ebe7-2fcc-471b-aa64-d23f0d1c1b41@huawei.com>
Date: Fri, 18 Dec 2026 17:13:53 +0800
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
Subject: Re: [RFC PATCH v2 2/2] arm_mpam: Save and restore the MSC state
 across system sleep
To: Ping Li <leeonion.muyu@gmail.com>, Ben Horgan <ben.horgan@arm.com>
CC: James Morse <james.morse@arm.com>, Reinette Chatre
	<reinette.chatre@intel.com>, Fenghua Yu <fenghuay@nvidia.com>, Gavin Shan
	<gshan@redhat.com>, Jonathan Cameron <jic23@kernel.org>, Catalin Marinas
	<catalin.marinas@arm.com>, <linux-arm-kernel@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>
References: <20261218085534.3024647-1-leeonion.muyu@gmail.com>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <20261218085534.3024647-1-leeonion.muyu@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemk200008.china.huawei.com (7.202.194.74)

⚠
*[ThunderAI | 批量停止] *已处理 25 封邮件后停止邮件处理：超出了 AI
服务提供商的速率限制或配额。请稍后重试。
⋮
×忽略


在 2026/12/18 16:55, Ping Li 写道:
> Hi Jinjie, Hi Ben,

Hi Ping.

> 
> On 26/11/2026 20:56, Jinjie Ruan wrote:
>> Save the state from the driver's system sleep callbacks, which run
>> while the MSC is still accessible, and restore it from the matching
>> resume callbacks; hibernation runs the same pair. The cpuhp
>> callbacks leave a suspended MSC alone, so the saved monitor state is
>> not overwritten by a second save as the secondary CPUs go offline.
> 
> This covers exactly the case I described: the MSCs accessible from the
> boot CPU cannot rely on the cpuhp callbacks to save and restore their
> state across system sleep. Using the PM callbacks, together with the
> pm_suspended checks to avoid the second cpuhp save/restore, looks good
> to me.

You are right, we also consider the boot cpu cannot offline issue, this
patch is also based on our similar needs.

> 
> The handling of monitor reads and configuration writes during system
> sleep also looks appropriate. From code review, I have no objections
> and the series fits my use case, so there is no need for a separate
> series from me.
> 
> I don't have a suitable environment for board-level suspend/resume
> testing in the near term. Once I have one, I'd be happy to run
> suspend/resume stress tests and check both configuration enforcement
> and monitor continuity.

I did some validation on QEMU using cold reset and Suspend-to-Disk, and
the functionality works as expected. Really looking forward to your
testing on real hardware—I'll also be running some related tests on
actual hardware soon.

> 
> Thanks for the patches, and Ben for pointing me at them.

Thank you for the attention and review of this patch.

Thanks,
Jinjie

> 
> Thanks,
> Ping

