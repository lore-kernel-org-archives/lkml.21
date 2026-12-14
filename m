Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797256943;
	b=OiAG0xDgURIJF6hHmgAoJyHfuothO6Cx9rVDuxELLEeu9ugqAiALeX0PG6jvYsfJGenG
	 zdB44SLvEGnG+XZQYv/DTGbrE/ydtLTizBfmYYgrwAqeWTGZeBZroYivj42tsp2RM017S
	 6WWCzexUn9xfCkfmVde/lyFV6lkfMpse1CB+tDbgZfG8cDGJ/Deu8cMWk14jeqWdLyrOq
	 vB0Eeveden6T1PoDndTHnpXhx6wrINZTyCPAnQ+TncVH17vTHIygSwEOJGVcIlC/YTOjw
	 XB9VeVMCXUlAAO83jRPQKpl+0tHK17gjwf4mrar2/NL96Ed8L3mo9z/vPEZhHWkrmJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256943;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=szHQj+NS2St2WswDv7ypCgVXelu37fUu8RgpYMKsFts=;
	b=iUGxtOoP2DCujZTPi5t52iJTAM0D5qt0EVE2lb8b+zkvuz4Du5Kn4cwxfC3PBdUamdVh
	 tJjHy+U7+t9u+rZ3yoIGoWOD6n55pTJKCwQAdKlAoX5NIz4gjjhKQpHJ/WGwJ5uPqRYIp
	 KAzxbc12hUOPNhdPZhq+8P0VgLXHGeLrvPKNb39sSe3SpWbPnKjpVIpS45HI0SHFjbg0j
	 5akuYYhwmfKEVNeXXk8cFuwVkRAH7XhMosSccPF2TsX+Dr0vDe8SqxflrxWB9xdm2Nw0X
	 qT598VIyc4t0FY9m3RPo3OlZ0/7tpLO/UNpl5xVGaUZD3oYt2J+bA2zC0Ty634Dut+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=UANg5mIO;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A4D1F606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:02:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4D1F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=UANg5mIO
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 42B0C143D;
	Mon, 14 Dec 2026 06:02:19 -0800 (PST)
Received: from [10.211.55.3] (unknown [10.57.92.49])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 4DF223F632;
	Mon, 14 Dec 2026 06:02:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797256941; bh=ENLvWo/p7tkEv2HiXtWPTs1C+Pg7vuz/px5dDompWyo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=UANg5mIOcuygKd+pUelTZgxfl74OI9rHp6OLprqVJhxs7c4HOKolHdhg4P7l97xC0
	 SSzJsJ1G9as5Qr0FobV//PWoA6LOtOVK+oX3zqUg+qPHX9vdzYmk9CP51c7L8/MKep
	 SR0jVFSjZePXlT0N0lgihcWQ6Yp5YWFdthZKvV94=
Message-ID: <ff25b6b2-f11b-42ee-9ab9-ee997a8682ad@arm.com>
Date: Mon, 14 Dec 2026 14:02:17 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Thunderbird Daily
Subject: Re: [PATCH v2] arm_mpam: Fix potential per-CPU memory leak on probe
 failure
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: james.morse@arm.com, reinette.chatre@intel.com, fenghuay@nvidia.com,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261124135843.2276437-1-liguangshuo@mail.sdu.edu.cn>
 <fb3fb17f-efc5-40db-8b03-99f57f2dcd16@arm.com>
 <135c870a-813e-4d61-98b0-388988a6fa4c@arm.com>
 <20261210124927.180571-1-liguangshuo@mail.sdu.edu.cn>
Content-Language: en-US
From: Ben Horgan <ben.horgan@arm.com>
In-Reply-To: <20261210124927.180571-1-liguangshuo@mail.sdu.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Guangshuo,

On 10/12/2026 12:49, Guangshuo Li wrote:
> Hi Ben,
> 
> Thanks for catching that. I missed the case where MPAM is disabled
> but the driver stays bound. The devres cleanup in v2 won't run then.
> 
> Would it work to keep explicit per-CPU cleanup for mpam_disable()
> and use the same helper on probe failure and teardown, clearing the
> pointer after freeing it? If that matches what you had in mind,
> I'll send v3 and drop the stable Cc.

I think you could see if we can get [1] reverted and so can use devm_free_percpu() in the mpam_disable() case. This
could be a two patch series, the revert and then the MPAM patch.

[1] https://lore.kernel.org/all/20251111144104.910241-2-andriy.shevchenko@linux.intel.com/

Thanks,

Ben


> 
> Thanks,
> Guangshuo

