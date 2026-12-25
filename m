Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.140
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798166261;
	b=0msHzjb4tVX9NRQ1hc4SGbPHny4JDpjRxx6h7XfaSseXaxwjzPxyvNwuy7U0hLQME6i+
	 TMc5FbSkVZ28+V8qYI5WRc8w7Y02gZGHjhnRL8KuY/4HZt+HMUaPJ4mZL3m6AxI5X0lKi
	 +JEMCWfNfYNpxrGBbTcn2E2ngyOdFoNtq3x7uceQOqSLE3iO6dwQPEdqI7/3T0Nr5/tPE
	 6y4sefYei5YO6oSV+3fkNRQWZzGS/6ZqyyHCDlYMOP/b2ftGPLWdW5U5C0L7gHds4HFC9
	 WSFV10b3xoWxMI98ZlNe7eoCw0mdXhLWUb035HbslAfkR/O+QgqfXOskBtbOgPyLagA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798166261;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=OT49tKDoi5rI32RCjYqE4lpXrngeZn9xCbDH4aK69qU=;
	b=0vVujnRvKRAbSRvxEbr0vH5fA7aX+PPiFuHhClHk76tPTFyi/xD4syAyusCWRkp4LRlU
	 RNRU3fXH6rhAu/LA1AWkSQ62ZKfePfPALu8tWCH1YDdY1xJIQX4gfnVCJmGJbtU2JRYGf
	 upCfor++4E86Mzix7Ozo/+bxqVbRObn63hCXOayKmdRZ4jEzJbIx4Yy34eC/NuEWMf57Y
	 v7j/y9cXHESzZ+Br5HQ+lKqptHaz9zDfeSZimvtb9DiTG/EG81jWw65F7xDGj/hdzt35E
	 3Mr03irBxSehmSEckxe+lC0hv71miKdFEq69qFTFnwhuzYVFHaVchPWNELb3/TmkcHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=iP7fzQHW;
	arc=none smtp.remote-ip=95.215.58.140
Received: from out-140.mta1.migadu.com (out-140.mta1.migadu.com [95.215.58.140])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EB57606A31F
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 02:37:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EB57606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=iP7fzQHW
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=kjDn/u6teURBUESVPjhnh+zOK+3WooKHyfWPAIbSpxM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798166259; v=1; x=1798771059;
 b=iP7fzQHW5lUkrcSBc2DvXPo/wfSItvxKbz2IBcAIUKxxpQBwciawFDwemGdQknk3wSN7NlU5
 VM4OLTGYI4oJj0dgMOKuCdWAvReXCOClJIFxuvWXjpnC0cwy6T0oOg9a7zO3GzO/FSf2v6im8EM
 qKmViRjK+p62l7Z1DDWuVrBQ=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 274e1a2202eea0c2;
	Fri, 25 Dec 2026 02:37:38 +0000
X-Mizu-Trace-ID: 274e1a2202eea0c2
X-Migadu-Flow: FLOW_OUT
Message-ID: <e696ea63-db74-4f03-8276-6fb0bacb4e09@linux.dev>
Date: Fri, 25 Dec 2026 10:37:32 +0800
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
Subject: Re: [PATCH v10 11/14] cpuset: track subpartitions_cpus clearing in
 hotplug
To: Guopeng Zhang <guopeng.zhang@linux.dev>, Waiman Long
 <longman@redhat.com>, Tejun Heo <tj@kernel.org>,
 Johannes Weiner <hannes@cmpxchg.org>, =?UTF-8?Q?Michal_Koutn=C3=BD?=
 <mkoutny@suse.com>
Cc: cgroups@vger.kernel.org, linux-kernel@vger.kernel.org,
 Guopeng Zhang <zhangguopeng@kylinos.cn>, Ridong Chen <chenridong@xiaomi.com>
References: <20261212102341.44275-1-ridong.chen@linux.dev>
 <20261212102341.44275-12-ridong.chen@linux.dev>
 <e75a93b6-9c83-4473-8aff-d2d8794443a6@linux.dev>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <e75a93b6-9c83-4473-8aff-d2d8794443a6@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/24/2026 6:12 PM, Guopeng Zhang wrote:
> Hi Ridong,
> 
> I saw your discussion with Longman in [1] about preallocating the
> scratch masks.
> 
> There is a regression here if alloc_tmpmasks() fails. When tmp is
> NULL, we skip partition invalidation but still clear
> subpartitions_cleared. On the next hotplug event, subpartitions_cpus
> is already empty, so the guard around cpumask_clear() in
> cpuset_handle_hotplug() prevents the flag from being set again.
> 
> I simulated this in a 6-vCPU QEMU guest with cgroup v2. A was a
> member and A/B a remote root. Both had cpuset.cpus and
> cpuset.cpus.exclusive set to 0,2-5 and no tasks. CPU 1 was the last
> CPU left in the top cpuset.
> 
> I forced ptmp to be NULL when offlining CPU 1 and let the allocation
> succeed when bringing it back. After offlining CPU 1, both the top
> cpuset and B had effective CPUs 0,2-5 on both kernels. After bringing
> CPU 1 back:
> 
>      Kernel             top effective  B effective  B state
>      base kernel        0-5            0,2-5        root invalid
>      with v10           0-5            0,2-5        root
> 
> The old empty-mask check invalidates B on the second hotplug event.
> With this series, B remains a valid partition even though its
> effective CPUs overlap with those of the top cpuset.
> 
> [1]https://lore.kernel.org/all/0b05e3e2-475a-46d1-84c9-75cbe4938d54@redhat.com/
> 
> Thanks,
> Guopeng

Thanks Guopeng for the careful check and the reproduction.

You are right. When alloc_tmpmasks() fails in cpuset_handle_hotplug(),
ptmp is NULL, so cpuset_hotplug_update_tasks() skips the partitions
while subpartitions_cleared is still cleared after the walk. Since
subpartitions_cpus is already empty, the next hotplug cannot set the
flag again, and the partition is left valid with effective CPUs
overlapping those of the top cpuset. Base kernel did not have this
problem because it checked the empty subpartitions_cpus on every event.

Instead of checking an empty subpartitions_cpus again, I will fix the
allocation side. Based on Gregory's patch ("cgroup/cpuset: Avoid
allocating masks during partition teardown"), which allocates the
scratch masks once at cpuset_init() for update_prstate(), I will make
all the scratch masks global and preallocated too, i.e. for
update_cpumask(), update_exclusive_cpumask() and the hotplug path, so
that no allocation is needed at runtime. They are all used under
cpuset_mutex and cleared before each use. Then the hotplug walk always
updates all the descendants and subpartitions_cleared can simply be
cleared after the walk, as in the current series.

-- 
Best regards
Ridong

