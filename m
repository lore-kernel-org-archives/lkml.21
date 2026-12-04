Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407993;
	b=jZgfLzSt6eTTc7BkDy1IFJz97BeypXO606V+BjP1wa0LjF8e7Abf9KHOneIhtrh5xNR1
	 j0bV2GD+Tt5KTzSzY6qzkIjmjbfh5z3siqNWpY7SigfUAl11f24o3LohYMozTb67EzQc+
	 LBUxK/ufbHpfaZCWjYP1WrX7GSJCjxu8j5aD7C3cDPLdE5zbjXHRmWFHWsPIcsZXynBuC
	 Fvs1Wxqoc8HZUo0GYGxLfF/wn0M7su1TMyVuWr1m1P++zibVoOvYVcyXuaDAWkCT+FzBq
	 ydXYfXpX9qEK42fZ+9EgrIgXkekmOAZVjWFClZ1fw5A3clkuNWs0uEXJSXl3A0iUOPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407993;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=2KE7zYtICsj5Y/Si26qErggD/f51UPYvTn0GJ3Z8wqw=;
	b=ZMpsVGqq8fIPbbuKcddrw3C4eq4FrtIJoAL01nIlhomKpTgVANtfl2CJpAlcJEi23itY
	 gO3kT9XFKkiEb3LJaFt/5I6sN+oGTXDmoHg7nFsSjQd6hVhAXJ6sIA9rzjefIt6yu/3HG
	 /rlKhVYJRkJj4RSaTf/CK900ZDYa8mlvmQsmQMSCZR6o4+RTB8rpXI1/Ov5CQtKAqWv87
	 564OyiVeUhhYeIhOj2KPFfWjAxJQP2MOf/PU/4QCZtrX0Fdicp+OapOkhSxcKeLbSuqJ8
	 2cc0dhQ9GEjhPczr7GrrnGz8MwDWKcS2JplEbXdtQpvv8JCUBhd5FZn6ty6qIlQ+LLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=MMNGmMkQ;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 350D6606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 18:13:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 350D6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=MMNGmMkQ
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 8382D14BF;
	Fri,  4 Dec 2026 10:13:09 -0800 (PST)
Received: from [192.168.178.24] (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 2B70C3F632;
	Fri,  4 Dec 2026 10:13:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796407992; bh=5ntRiQsFazFw0t70GOEpAquIdovRpUv8DKVVhBRxhcE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=MMNGmMkQa01cpkI7HyI6+yMjLg+f5Q0DHDTnmpBcmqvGPlUziEm0NaB5RUw/lMXJr
	 wmC8XiPmOZperTjDRuUej87PfS6Ys8OLhz2POBnCRvdo41vIw6ghMSS2ybNU2GRX3L
	 qjvvEfqfAbYe+8nPhaN3GLgPJxYLOBT7I6D18tWA=
Message-ID: <8bc04b31-e100-4d0b-8913-6ca6c4da88a1@arm.com>
Date: Fri, 4 Dec 2026 19:13:08 +0100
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
Subject: Re: [PATCH 0/4] firmware: smccc: lfa: Fix deterministic v5 issues
To: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Cc: mark.rutland@arm.com, lpieralisi@kernel.org, sudeep.holla@kernel.org,
 salman.nabi@arm.com, vvidwans@nvidia.com, nirmoyd@nvidia.com,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261102165421.3651202-1-andre.przywara@arm.com>
 <20261203013817.1215179-1-jiangtianfeng@linux.alibaba.com>
Content-Language: en-GB
From: Andre Przywara <andre.przywara@arm.com>
In-Reply-To: <20261203013817.1215179-1-jiangtianfeng@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi,

many thanks for taking care and sending this out!

I was waiting for a Sashiko review, which oddly enough took a few days, 
and was now working my way through the comments, reworking some parts on 
the way.

On 12/3/26 02:38, Jiangtian Feng wrote:
> Hi Andre,
> 
> This small series addresses four deterministic issues in the public v5
> LFA series. The first three correspond to review comments from
> Vedashree and Nirmoy; the DT IRQ lifetime issue was found during a
> follow-up review of the rollback path.
> 
> Please consider folding these into the next LFA revision if useful.

Thanks, I will have a more thorough look next week, but on the first 
glance this looks good. Some parts I have addressed myself here already. 
I also reworked the component update path, I think this should address 
some race conditions.

I will try to send out a new version next week, with hopefully all the 
problems solved - famous last words ;-)

Cheers,
Andre

> The changes are limited to PRIME completion handling, nested CPU
> hotplug locking, probe/notification rollback, and DT IRQ mapping
> lifetime. Larger inventory transaction, lifetime and BUSY handling
> questions are intentionally left out.
> 
> Only build and static validation have been completed. Real EL3
> firmware, notification and activation testing has not been run.
> 
> Thanks,
> Jiangtian
> 
> Jiangtian Feng (4):
>    firmware: smccc: lfa: Stop PRIME retry after completion
>    firmware: smccc: lfa: Drop nested CPU hotplug read lock
>    firmware: smccc: lfa: Fix probe and notification rollback
>    firmware: smccc: lfa: Close DT IRQ mapping lifetime
> 
>   drivers/firmware/smccc/lfa_fw.c | 64 ++++++++++++++++++++++-----------
>   1 file changed, 43 insertions(+), 21 deletions(-)
> 

