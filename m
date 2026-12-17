Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797505695;
	b=JYxupOQ4YAyPFq2M5i25nuGulz3FpYudCD3l+NqDPX9O1BUCUKk+nIMP/1GBTP6AXKLu
	 2H3dSrDSVhu/iZQPTEIWuF5vukymz6hDafWbJ20TCEyQrp6H2FL1rYGrSCG9TqLYkNFQC
	 1bNJXt/uyZG6dYa2znjT8UB363CyL2J+1TnedGAEWB2k32k1hDdlUM8P/FG1Z0vLKCOtK
	 Q8Qet1F4c0+fm/hxZiOIt3Yf8hWPt8iHlKtlC2NRkMOxVwyPVt2eq/+g9b48gnHEGJdwS
	 7aUu6u+/nOKyQ5eO+/OtT1g04mL6RrocVy5BFmnaaXmG/m5kswwXb220oQnb9EORjEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505695;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=/Rx+bNSzzNuA8yaXaCrB6lUqaMRPqzdRsLF/z3FvEJM=;
	b=bylIUCSIM7dvAO0944J44XEtuSOX2EesI2dBJZOrmeu7kA3f0OH4XekjJ1T7d7qxokSg
	 maytdRTODDpLiHukRaAsrzbzKoU70iu/3H9OcxJCE/RRvuYXdJltK0Ghodh4KR/C3IuDj
	 DvjsYfjdVM3gVkmbpLmaL/a9DpXycaABnMoUNDgDSDUcgFx16xJdSKxUXi1BSVOQ8TbR+
	 gcRnXpZszb93hXMV3TlpX+0UgCSJGvEktTLl3HoOxLipP/z7KofLkL2zHG09iloympCWd
	 QcSkHtcycaDb1A+KrQSf6HM7VdTLbJfiF96cqbTJjDnzsCNoN1st/oGZcNuXR2YNGGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=B8zjHaTE;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 33256606A31D;
	Thu, 17 Dec 2026 11:08:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33256606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=B8zjHaTE
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id ECD6E1476;
	Thu, 17 Dec 2026 03:08:05 -0800 (PST)
Received: from [10.41.1.20] (unknown [10.41.1.20])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 9945E3F86F;
	Thu, 17 Dec 2026 03:08:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797505688; bh=hVk2PS+RpS97OVH2y/1EuWUj2L2Ai58G1KFKUbeXmrU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=B8zjHaTEpm8vwTfmtIWRiDr9J0fjWWgQdIuVNiRQypgpsQvvwhxhS/B7EJG56DFA9
	 ZyZYZgeSSfTPWDr9Sa667ipijuxKJaf7Pv5LiaeesyiP4Mqovwc/aVBo5W3KT7r98s
	 hYDxdRpoFKARhskeM+OPzBPx5WfKgMYTS5n7wd3k=
Message-ID: <0ceebb21-9321-4e54-84ce-2c11dbc0cc01@arm.com>
Date: Thu, 17 Dec 2026 12:08:03 +0100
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
Subject: Re: [PATCH v6 2/6] firmware: smccc: Add support for Live Firmware
 Activation (LFA)
To: Greg KH <gregkh@linuxfoundation.org>
Cc: Salman Nabi <salman.nabi@arm.com>, Vedashree Vidwans
 <vvidwans@nvidia.com>, Trilok Soni <trilokkumar.soni@oss.qualcomm.com>,
 Nirmoy Das <nirmoyd@nvidia.com>, vsethi@nvidia.com,
 Varun Wadekar <vwadekar@nvidia.com>,
 Jiangtian Feng <jiangtianfeng@linux.alibaba.com>,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
 Mark Rutland <mark.rutland@arm.com>,
 Lorenzo Pieralisi <lpieralisi@kernel.org>,
 Sudeep Holla <sudeep.holla@kernel.org>
References: <20261214150734.984329-1-andre.przywara@arm.com>
 <20261214150734.984329-3-andre.przywara@arm.com>
 <dc3ee02d-b6ba-47dd-975d-bbabd0ff690f@arm.com>
 <2026121506-state-pelvis-bf9d@gregkh>
Content-Language: en-GB
From: Andre Przywara <andre.przywara@arm.com>
In-Reply-To: <2026121506-state-pelvis-bf9d@gregkh>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Greg,

On 12/15/26 13:29, Greg KH wrote:
> On Tue, Dec 15, 2026 at 01:16:07PM +0100, Andre Przywara wrote:
>> Hi Greg,
>>
>> can I pique your interest in this new sysfs interface I am proposing, under
>> /sys/firmware? That's about an interface to trigger firmware updates without
>> a reboot, described in an Arm spec called "Live Firmware Activation" [1].
>> All we bascially need is a way for userland to trigger SMC calls to the
>> platform firmware, which handles the magic.
>>
>> I am mostly interested in a high level view whether this interface makes
>> sense, or if there is a better way to address this.
>> Some overview is in the commit message below here, also in the top comment
>> in the actual code, just a bit more below.
>>
>> Link for the whole series:
>> https://lore.kernel.org/linux-arm-kernel/20261214150734.984329-1-andre.przywara@arm.com/
>> [1] Spec: https://support.arm.com/documentation/den0147/latest/
> 
> Top posting?  Ick.

Yeah, sorry, didn't know where to put it else, really, because it's a 
top level question ;-)

> ANyway, no, I'm not looking at any new features until the new year, just
> resend it then please.

Fair enough, I will need to send something after -rc1 anyway.

> 
> And userspace shouldn't be triggering firmware loading, that way lies
> deadlocks and other nightmares, you need to prove our existing api and
> interface doesn't work properly for you today, in great detail why.

It's not about loading, that is done independently, with any of the 
existing mechanisms.
It's about triggering the "activation", so that the updated firmware 
actually restarts, and the changes become available immediately, without 
waiting for a reboot.
Yes, that sounds whacky, but would be really restricted to fixes, like 
CPU errata workaround or the like. And "firmware" is really wide here, 
so might include board controller firmware and such.

Anyway, happy to wait for January to rekindle this discussion then.

Thanks,
Andre

