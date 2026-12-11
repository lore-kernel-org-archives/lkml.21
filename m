Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796960635;
	b=eFYp/7xQnGU1ehhgHfEZXW7PByiM7sE73eC/p8EVNEKyikAdRXkhbrde79BB8nSF5k6D
	 VpajMOF1F/2qOYMuy5e+z/L7clxATpVno2lk99o8s5uGcv1GAprOzRw/Ypil/Za408tms
	 sjS+68iHep5SBFcTeOtx/FAs0YoC9NObcCkcOUNqKdADQTEfFy5Ip38IwTjAkn98sMY8Z
	 WnodpQtFvT/zlCxjRaeewi/vgiNs6FYD+ppstwmDXVU2TToPTUZ1UyOe2klzna0cC6aqR
	 //XAI8Sa+x8FpUiHaBIp7x/e+89lAJFtgOoUAxnD9yZ1J6vF+uFrU/yPMDhnr2qcTsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796960635;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=qbY4sge/baPOAQZQ9pkifZ282BrN8Ipfhncwnve8/bY=;
	b=fL/cpOuIAkId4hkK/UfelV0J9FAqwS1YhxlUlJKr0/XEdVFryp+TmxIG0WYo5UFguh77
	 X0u7LqKOF5Wh+mb0Qmz+2Fi202nX6KdjxP36x3x7/3RRAhTwAd/FSz3aDHZqy3Gz1bKSR
	 OazOPrw1mmd/2IGOtUC9gNbRgOUQqo8E49NYrfLCuHy8OaWOECHwrBfRnKfHa5BGv9qp4
	 +KfZ8jgUk6VUdDrrPtWO9wh6yjYfMpR3uja7s4KnmGpydgHZSmTCRj+Tp9iYiKbSCEnYw
	 rDLzLLNxVE8kzNNFdrBUvMpRjqqHdJWfvPWlpiWAzzSQ95KddAkgitDpUYutWtQnqPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=pb9TbW2Z;
	arc=none smtp.remote-ip=115.124.30.98
Received: from out30-98.freemail.mail.aliyun.com (out30-98.freemail.mail.aliyun.com [115.124.30.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9F0C606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 03:43:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9F0C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=pb9TbW2Z
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796960632; h=From:To:Subject:Date:Message-ID:MIME-Version:Content-Type;
	bh=qbY4sge/baPOAQZQ9pkifZ282BrN8Ipfhncwnve8/bY=;
	b=pb9TbW2ZcMdG0ruacXaOMZlHMgR3BIcE1VQaDQLXK6Pjt1E7pzkIlfOW4mmj9z6AuOwyyk9CSyruJHHTJmI9ew8287OOCIgIg/FR+ZymcP69WGvaFQYmiL3bJTGSR/oLHs300iBQqlfvugwfg4p/fnuFKT8CzpeWaGoXA2k2GjA=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R591e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033071064103;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=19;SR=0;TI=SMTPD_---0XGyHaV._1796960624;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XGyHaV._1796960624 cluster:ay36)
          by smtp.aliyun-inc.com;
          Fri, 11 Dec 2026 11:43:52 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: Fenghua Yu <fenghuay@nvidia.com>
Cc: Reinette Chatre <reinette.chatre@intel.com>,
	Tony Luck <tony.luck@intel.com>,
	Ben Horgan <ben.horgan@arm.com>,
	James Morse <james.morse@arm.com>,
	Will Deacon <will@kernel.org>,
	Dave Martin <Dave.Martin@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Shaopeng Tan <tan.shaopeng@fujitsu.com>,
	Chen Yu <yu.c.chen@intel.com>,
	Babu Moger <babu.moger@amd.com>,
	Drew Fustini <fustini@kernel.org>,
	Vikram Sethi <vsethi@nvidia.com>,
	Shanker Donthineni <sdonthineni@nvidia.com>,
	Newton Liu <newtonl@nvidia.com>,
	Richard Cheng <icheng@nvidia.com>,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: Re: [PATCH RFC v3 00/15] arm,fs/resctrl: ARM MPAM memory-level MSC and CPU-less NUMA nodes
Date: Fri, 11 Dec 2026 11:43:41 +0800
Message-ID: <20261211034341.2354907-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261109212427.1409204-1-fenghuay@nvidia.com>
References: <20261109212427.1409204-1-fenghuay@nvidia.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, Nov 09, 2026 at 01:24:12PM -0800, Fenghua Yu wrote:
> On some ARM MPAM systems the MBA control and MBWU counters are backed by
> a memory-level MSC rather than the L3 cache MSC.  A memory-level MSC is
> represented as a NUMA node, and that node commonly has no CPUs of its own
> (a memory-only node that still participates in bandwidth control).

We have observed this topology on an NVIDIA Vera system. The L3 class
provides CSU occupancy, while a level=255 MEMORY class provides MBW_MAX
and nine MBWU counters. It has four components: two have local CPUs, and
two belong to memory-only NUMA nodes and have empty CPU affinities. The
combined class affinity covers all CPUs.

With current mainline, simply skipping empty affinities in
topology_matches_l3() is insufficient. traffic_matches_l3() also rejects
systems with multiple NUMA nodes, and first-match domain creation does not
represent overlapping borrowed affinities correctly. We therefore do not
plan to use a local continue-only patch.

Is cpu_less.rfc.v3 still your current version, or do you have a newer
branch or a planned respin? Is Reinette's controls_rfc_v2.4 still the
intended base?

For a fixed-boot experiment, do you recommend that base plus patches 1-8
and 10, with patches 9 and 11 additionally required once hotplug is
included?

Is MB_NODE/mon_NODE the intended ABI for all such memory-level MSCs,
rather than preserving legacy MB/mon_L3 interfaces?

We can help with fixed-boot validation of the resulting topology on this
system. We have not yet tested the RFC and are not claiming hotplug or
production coverage.

Thanks,
Jiangtian
