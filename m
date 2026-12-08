Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747749;
	b=BGn4jVpGu+1dZifW3Kk58vbCBujqb11jspKz1/y212aW25OKEcUvX74J/JlDoANRzTJP
	 ksScRh4Uur49XUcmQsWh5DCrN+6cH5znSpHzb3c1bWJBMICHiuSYY167mM+Sqnb9hc9oO
	 jVaZdR2LpD0zfp8I9EKLJ0Bp4QoBrQgRpIcxxlo24yMxmob7lf4UrORUQH6Qe3TnQsI4x
	 /KcLPLhYknQJiP8NDEkuk3CouYC9GmeYNL8Kc20xGzTCWVZwAvyi9OLDUOmetFwLJvfVC
	 Lr0EqZZDAcqo/iGoKE4NQtxo1lwc7mQVEMjY1jbAG9L4jw7lEYIivHe7aEcDyXBH8AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747749;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ytt80vVFuSHPKkxQxyxPAj0x/GtTDs5wAsJGEH2UMp0=;
	b=gjWVociWnxjPdbSPkmaFZnreUZAoJma3rvYTU6dFDMWCke01Z5HvHccictCq8xaVfsaH
	 7gt0o5qG0M1/hsc5kSi6TtpU71trSDt8AD9roGVUDFERKEl+2b11hL/VlAXEMvq9BgVh+
	 rAjhpS42tEOjYqcQrjSit+16QCm7Z2pGhofl0KW/rvkLHQxCmlsYHYC6k/dgkYKjNIaDa
	 pxORT9tzVc5e54lSyNJQa0Tmto+W8QGubvbzH2nqVxMH40pO5lRJcrUN+dFaQHTCYrkEA
	 VaMtstP1oiW06/LWgZNJJoteveDJRiIlw6W9VTb5RCAAsrDIvB9i5qzyJXfLYQURyNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=sUMsD46B;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 55229606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 16:35:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55229606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=sUMsD46B
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 0C1FA1476;
	Tue,  8 Dec 2026 08:35:46 -0800 (PST)
Received: from [10.2.212.8] (e134344.arm.com [10.2.212.8])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id C8DC13F86F;
	Tue,  8 Dec 2026 08:35:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796747748; bh=Kby85dBcEf/3ncVch5+1XNeEuhiTuIr2efFho9cqyeY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=sUMsD46BhABsj1ZBSV8sHinrJNcn+vmFksMo/5hHS2qVw7MxQ+PATKs5ySMFon+nA
	 zRmFbz9RWJCIiZvp6cIBeBDPNmQTVFtoldQWqGKuPRs3wpcy6gnVQBLQpfFQ0EZuox
	 fVES69CeAVgK3uugdXN5pclMKlNrCUbVL9YMNe2M=
Message-ID: <485e1e34-1ab0-429d-9430-26c52fbce371@arm.com>
Date: Tue, 8 Dec 2026 16:35:46 +0000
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
Subject: Re: [PATCH] arm_mpam: return allocation errors as error pointers
To: Sang-Hoon Choi <csh0052@gmail.com>, James Morse <james.morse@arm.com>
Cc: Reinette Chatre <reinette.chatre@intel.com>,
 Fenghua Yu <fenghuay@nvidia.com>, linux-kernel@vger.kernel.org,
 Changyul Lee <lcy8047@gmail.com>
References: <179075213853.3.16001626385793291460.idr-bug-33@gmail.com>
Content-Language: en-US
From: Ben Horgan <ben.horgan@arm.com>
In-Reply-To: <179075213853.3.16001626385793291460.idr-bug-33@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Sang-Hoon,

On 30/09/2026 08:08, Sang-Hoon Choi wrote:
> resctrl_arch_mon_ctx_alloc() stores the result of monitor allocation in
> an allocated int. If monitor allocation fails, it still returns that pointer.
> Callers check IS_ERR(), so they treat the failed allocation as a valid
> monitor context and pass the error value on as a monitor index.
> 
> For example, if the wait for a free monitor ends because a signal is
> pending, the stored result is still -ENOSPC. Other allocation errors
> also reach the same return path.
> 
> Free the temporary allocation and return ERR_PTR(err) for negative
> results. Leave successful indices and USE_PRE_ALLOCATED unchanged.
> 
> Fixes: 2a3c79c61539 ("arm_mpam: resctrl: Allow resctrl to allocate monitors")
> Reported-by: Changyul Lee <lcy8047@gmail.com>
> Link: https://github.com/lcy8047/radix-tree-bug-temp/blob/main/bug_list/idr-ida-xarray/wrong-id-value/IDR-BUG-33-mpam-monitor-id.md
> Assisted-by: Sang-Hoon Choi <csh0052@gmail.com>
> Signed-off-by: Sang-Hoon Choi <csh0052@gmail.com>

I've adapted this to use the cleanup handler and passed it on to the arm64 maintainers for there
consideration. [1]

[1] https://lore.kernel.org/linux-arm-kernel/20261208163130.1840164-1-ben.horgan@arm.com/

Thanks,

Ben

