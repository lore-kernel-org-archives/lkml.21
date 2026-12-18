Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591097;
	b=knfvMu6+bmyA3EXSLNx+eu2E6nEu1gLu0RL9fY5twGaGnIXNnhg6O9hys+LY2K5qRMch
	 lldv5IPdx1fZNuYs5tzuuo74hm1V+viYBs9VzCXI7NBtYbMyg5DcHnxlOQvUlcDqynKD1
	 +ftZXBJD9A975xOcSfY9jOviwRmHZptFevwaNOXYIv560uVM1WyXNoSY4oGXQXmHV5OmR
	 FvSlZDKKErndZfh5RuxDsZyOAPZkrzENC6QcHSYlP47SbzTypFm3nWdaEaLEICZrg6QVb
	 xqIfpCCecWuftniIZ3aS9g8FB4E3P+eX6rSnBeND1ZS4YMdMmub8fnZgP2KXc3qSCuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591097;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=2t8zFhNbMbeqSn8ZkGtrbHErCkv0HIfbx+MSwn96L0g=;
	b=el2/1GzvaYSzAYjTo+eevS8nYCHJ+vsjeo30n88u7qDEWHOJZ/1t3nD5ws6mXSMwiu9a
	 LjQNt6sUPsQyWbl62J1kissN7H2fQBWuQa7ALjGMhJuTSPZCjNsiumvOx1YxVKN4Sg8Q1
	 bE7ASIiZaPeC0uhXSZXwXwbAjmunxzkvrTNtMcHTQtAOTVKdArFI0DAkOQLYAb2UiGbgs
	 +f3SXg5jfo+u2wPhStXmXuCRtDQEM+cEboJ5CKx62FfIdU6iwkSQrxNamy/jLdXY0A1k8
	 etJnvWOrrQU9pOTeNMa2thIuX9fV7C9fsII0vqcqrm4wXgwWOvWDNgIYxQWaushvh9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=XikBZmCp;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5120D606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:51:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5120D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=XikBZmCp
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id EE0F1143D;
	Fri, 18 Dec 2026 02:51:33 -0800 (PST)
Received: from [10.211.55.3] (unknown [10.57.81.85])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 8C90D3F86F;
	Fri, 18 Dec 2026 02:51:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797591096; bh=gR39s1zVHql4WVyY2geN+GaoP44jShmJRLT9TAN19jw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=XikBZmCp8P4FuB5BZKlXlFmQWtH+WRcrfCU+CgcNLywkygPpp26MUsjcEJPr77C/H
	 QA/Uhj8GPoDdQd9rbHBnbKXihYiI7t8Ev0HmrvnyHgtGzEL4Q+N3HDuKf5/rvaw3L8
	 6R+ZAXK7X31SILKqUJbcLTi8uBxk0WhEdtr6XXOg=
Message-ID: <1b90cff4-7d70-43ea-b9dc-abc5a34a06af@arm.com>
Date: Fri, 18 Dec 2026 10:51:33 +0000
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
Subject: Re: [PATCH 1/2] arm_mpam: register native MB_L3_MAX control for the
 MB resource
To: Ping Li <leeonion.muyu@gmail.com>
Cc: James Morse <james.morse@arm.com>,
 Reinette Chatre <reinette.chatre@intel.com>, Fenghua Yu
 <fenghuay@nvidia.com>, linux-kernel@vger.kernel.org
References: <20261218062553.2576568-1-leeonion.muyu@gmail.com>
Content-Language: en-US
From: Ben Horgan <ben.horgan@arm.com>
In-Reply-To: <20261218062553.2576568-1-leeonion.muyu@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Ping,

On 18/12/2026 06:25, Ping Li wrote:
> Hi Ben,
> 
> On 16/12/2026 11:01, Ben Horgan wrote:
>> The resolution should be dependent on what the hardware on the
>> particular platform supports rather than the finest granularity that
>> the architecture permits.
> 
> Agreed. Your prototype derives it from cmax_wd; for MBW_MAX the
> equivalent would be 1 << cprops->bwa_wd. My side should drop
> MPAMCFG_MBW_MAX_MAX + 1 and follow that instead.
> 
>> The native MB_<>_MAX control can be handled much the same as the
>> cache maximum control which I have a prototype of here [1]. (Based
>> on Reinette's previous rfc) I'll have a look at rebasing but please
>> let me know if you have any comments or concerns with this approach.
>>
>> [1] https://gitlab.arm.com/linux-arm/linux-bh/-/commit/01eeb5f752e8026dcd8e6b8ecd7c9b7fcaed0de0
> 
> Thanks, I went through the prototype. The approach looks good to me.
> One small issue in the code: when registering both CMAX and CMIN,
> RESCTRL_SCALAR_FLAG_LINEAR is set on mpam_ctrl->r_ctrl.scalar.flags.
> Should these be cmax_ctrl and cmin_ctrl respectively?

Ah yes, thanks for pointing that out.

> 
> Registering the cache controls directly in r->controls also looks
> simpler than my emulated_by approach. In the RFC version my patches
> are based on, native mode is offered when a legacy control has backing
> controls in emulated_by. With MAX/MIN directly in r->controls, how is
> that relationship established so that native mode is still offered? 

Hmmm, for MPAM the only control that needs emulating is MB by a MB_L3_MAX which is what you've done. For CMIN/CMAX these
are new controls and don't have any existing to emulate and so I just added them directly. In effect new controls should
always be in native mode. Does that cause any problems? For MB_L3_MAX (native version of MB) using emulated_by seems the
way to go.

If
> your rebase handles this, the extra backing-control domain handling in
> my patch 2 can be dropped.
> 
> Finally, the prototype currently covers CMAX/CMIN, but not MBW_MAX or
> the corresponding conversion helpers based on bwa_wd. Does your rebase
> also cover MB_<>_MAX? 

No.

If so, I'm happy to drop both of my patches and
> help review and test your version instead. If not, I can provide the
> MB_MAX part following your cache approach.

If you have the MB_L3_MAX part that would be good.

Thanks,

Ben
> 
> Thanks,
> Ping

