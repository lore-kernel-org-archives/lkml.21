Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796748764;
	b=pPvjHNjapZGburSLwVDuOwURUDR9SNSEKhDss2igrOdph/3dy0aJokXV0OZgUr65q+Z9
	 hry2ZlTvmkE3By3weSv3yekN+dCUVSO6RT+PnkxOhoNIJF9x+dVLnDPTm+EdkoF5UQWkp
	 CwUXL9+c+avlv/exUh55DAVcQpqwJHnqh1i0O3BJWmeDG/uKDUoiaFpET1wZ1Uokx9eEj
	 MLANeholVRBPylInUVv9/9VgQ4aEOtYlcqwgw1taUQIzhjaKwOVqNqjf7Ivtmy5UcJTgn
	 ADjbh4x2TNC0Xhi9a8d9dqnWl9MrG19jK/uJuehC5py9WHLlYT+sE4RYxxLn4Ket0Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748764;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=TAZ0mX4pPL6Orr2Dx58zhd08HHT+WdsmA6fxxFnZf7I=;
	b=IUYAKlxypGpQ4T2r1NRO/z33HMja1rD24e5QqDnGJpI+3zyVrrPO/jABEWX7jAxJw519
	 KtbR3FcbH9vMfRfafdhkDXR2K5Kt8y0YEtoZvepDAnoOlv5kQ5rcZngRpFvgXfjBMiHV0
	 nwyPKC/bo0vzc/mw05LJt5rgrsvbMQL5E5OpAc+5OCMmfUcs5IjLwmL7PuIe7WHsN8tZb
	 xldKBA/bvab38fquC9+s5jElmfSKbmZeSVQ2MxzSIcpgXtwzpFoSQJfmwUQgy/56wjaSa
	 aA/M9igBMJXBj5NJbQdO2QN/OXnmh+mQpLxh9KSaD2+HrRsWq743DOADxxBVyPsiUww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=COjHxkz9;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 97667606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 16:52:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97667606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=COjHxkz9
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 43BDD1575;
	Tue,  8 Dec 2026 08:52:40 -0800 (PST)
Received: from [10.2.212.8] (e134344.arm.com [10.2.212.8])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id AF3B13F86F;
	Tue,  8 Dec 2026 08:52:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796748763; bh=qIyaXF53Y7LzLF2jA5rX82Tkuf537Rz7Knf6tFHTF9E=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=COjHxkz94ZtBiq5+hpYMwCkk/qLa4HnFjrWZvi/LevR/UaV4t08UlvPv/5PkCOZCa
	 1vdKHNV0GJG2Mfo0IA4IDsf9GsWbLOykbNQz0ojRPnrWG5MWlhpZEOrpdRbo3Y7+pj
	 2fkz7hmpj8cCptDlmijeQEejzCPdmT6qinDE2PB4=
Message-ID: <2f70c83c-b009-4c55-a021-c0a31ef02057@arm.com>
Date: Tue, 8 Dec 2026 16:52:40 +0000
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
Subject: Re: [PATCH] arm_mpam: make the mon_sel_lock guard return -EIO
To: Ping Li <leeonion.muyu@gmail.com>, james.morse@arm.com
Cc: sashal@kernel.org, andre.przywara@arm.com, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, reinette.chatre@intel.com,
 fenghuay@nvidia.com
References: <20261022062335.758832-1-leeonion.muyu@gmail.com>
Content-Language: en-US
From: Ben Horgan <ben.horgan@arm.com>
In-Reply-To: <20261022062335.758832-1-leeonion.muyu@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Ping,

On 22/10/2026 07:23, Ping Li wrote:
> The mon_sel_lock guard class reports -EBUSY when the lock cannot be
> taken, but every other failure path of mpam_mon_sel_lock() returns
> -EIO.
> 
> Encode the error with ERR_PTR(-EIO) in the guard class, so that
> ACQUIRE_ERR() reports -EIO as well.
> 
> Suggested-by: Ben Horgan <ben.horgan@arm.com>
> Signed-off-by: Ping Li <leeonion.muyu@gmail.com>

I've passed this patch on to the arm64 maintainers and asked them to pick it up. [1] I've reworded
the commit message to include a possible user visible effect where resctrl treats unknown errors as
success on monitor read.

[1] https://lore.kernel.org/linux-arm-kernel/20261208163130.1840164-1-ben.horgan@arm.com/

Thanks,

Ben
