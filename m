Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796818973;
	b=K6ozmoh/xwkW8AWPs4/UZ6GqIsDrqslpYgVakE5DXRDmi6SbQnXVE6jpdk1rmXw+ZQai
	 q0JRPrAOY8sflFHVK0IT4S1uJARK0g2EL87IdF9c1I73ZuXm8DOqQpWgC3IzTj0u51xV/
	 c13e14G0fQxwPgggLBi0nNDH0yR5e7QcPS7YrLGgPJbZy41VlVVs4L9OQs+ooJI+Itg4L
	 FVEeo4+KA+Yj1xFnllFwY1pTf4UHaJNJT58RW5wfrHdCl4+LiqkXodaIqSlcTcjfWHww2
	 kv6a5BM9kT1g+J6IeK7y9IoZGIDh8uY2WoSix7762CfaEARxNcIyCE+LetB8YJtPI7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818973;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=xbYmujUUSc5Aol4TuNZbdaa1PssCnWyBjAFp0k6Eo6g=;
	b=GLOu6tE9FDCsJr8/PkdKuiKP4b2G78/k+vuQL95xhTGjGLNO8qnZAYOwcOOlXl5M7Ftv
	 w+Rn3q3pxuEKEYRJu+pejdTKR9TG/PVjB5wNsHwXzsnNAH+r0qWMj+XDg2j9NaOXrITYw
	 H8IQMbu4NkjnVil6v26yQJ9UPrr/E2JGqZhzhlQYMBlr1W/KMrSb2efoMw3Du8RWBcXgH
	 tegLg61ILvRsGiqKoa01pCUYxaRkziowEg5mY2Se4t/SUbN4ZHL7q3v1+f4bj+UrD8/tu
	 jLLulq8wnS/dvsE3i4iqaI81b+nPSYrHCpJqaFkSAfNdUik1zBoj0dFySPvTV7hF3iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=FNrGeg06;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7CD2A606A33A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 12:22:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CD2A606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=FNrGeg06
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 277C51476;
	Wed,  9 Dec 2026 04:22:50 -0800 (PST)
Received: from [10.211.55.3] (unknown [10.57.80.61])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id C4F043F7B4;
	Wed,  9 Dec 2026 04:22:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796818972; bh=3YFnG5RyACXOevfwv5ULiXJs6BvXBeaCCpktjxoZYhs=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=FNrGeg06TYgFRRbREzJiKj9J5yLqqoPRmTdmYsJPc3P0Mp87ShlchI0ufqG2gKHnV
	 hGR48OxehxC5s+VSfW60glHeNAMCvGVTG0vRZF6UNkk5yVvAJVlYnlBQ/x14DqBFpA
	 l/36gZ3PO3yju8ssOWbO5cBFmDVWagMVv8r5TqyI=
Message-ID: <a49da777-2fa1-4b3b-b7fb-1526022d143f@arm.com>
Date: Wed, 9 Dec 2026 12:22:49 +0000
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
Subject: Re: [PATCH] arm_mpam: make the mon_sel_lock guard return -EIO
To: Ping Li <leeonion.muyu@gmail.com>
Cc: James Morse <james.morse@arm.com>,
 Reinette Chatre <reinette.chatre@intel.com>, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org
References: <20261209114211.2449142-1-leeonion.muyu@gmail.com>
Content-Language: en-US
From: Ben Horgan <ben.horgan@arm.com>
In-Reply-To: <20261209114211.2449142-1-leeonion.muyu@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Ping,

On 09/12/2026 11:42, Ping Li wrote:
> Hi Ben, Hi Reinette,
> 
> Thanks for sorting this out. Reinette, thanks for the detailed look -
> and good point on IS_ERR_OR_NULL().
> 
> I'm happy to prepare a v2: switch the guard's cleanup condition to
> !IS_ERR_OR_NULL(), drop the Fixes tag, and update the commit message
> back to the internal-consistency description (without the resctrl
> justification). Would you like a v2 from me, or would you rather pick
> it up again from your side with these changes? Either works for me.

A v2 would be good if you don't mind.

Thanks,

Ben

> 
> Thanks,
> Ping

