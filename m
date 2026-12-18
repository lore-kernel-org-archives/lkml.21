Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588035;
	b=i4ItX/plZxvuh4SBKA/YkYeNLjSvA2Lg1Fv5xtsQqc6NWBhODrnuDZNuB2/PN3MWKR7C
	 K4yO6XOOH9xDX8JG4t+pRaQ4Y3fOL/vSZ2x2kp1XeSMb1U9in3toK3HahDLtMAEQw/xQj
	 08szCV1Q4f3MsNaQZRoLqRTRq74GaAs8XHka4jsrf3Jmwg6h9Fwelrgpmk1WEZmCXyfI2
	 HeW6IfM4WR9uVnFTpIO+vjHIVK7GbFoXM4SLeYEHGkrZGD7eYPavLrWD2RBrjwkpeQrfX
	 14fSzKx9B+w2SRTgHzakbagsCksikbeWIESHnx34wsOeEG/lD1cp5snhDmR6cltDrvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588035;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=AvM7ctIvtmdCvPGi3Z8kcNUOR6zCHjeowheR2gNCptE=;
	b=jazY+7P8jtDH++tFa+HAz7sgPQNYOCg59VOBjUSiUQWfOGTeb1ZwpzIV2VBNxDN4lfs6
	 z6jJUmIW4Zmp/x9qbFmA8CTig8LkWFn+WBwollyqNbxJLMzNXiIWlO7tVwIQj1Zi5pbg4
	 0gMxMqvmrgYBCEJe3aX+H1p8Jnb0p4jp6nwgrWiFFlBUyReWogMuY4M/8X/wLFxNCMZ6h
	 HNX/UNLvoZJhNp3LH9OD1If2eNhWmCFX2Ww4lOo30t7mA9uhfjKGjhLy3zI1hvF858tv9
	 yIW8NjTT7jTU/LeCKtFRYalcX9qDo8RB6CMs+tpKZM/N2/zU1gqvexSi8lmgXbd1Ijg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=B2kWecQO;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 66B58606A32E;
	Fri, 18 Dec 2026 10:00:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66B58606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=B2kWecQO
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id DB3CC143D;
	Fri, 18 Dec 2026 02:00:31 -0800 (PST)
Received: from [10.211.55.3] (unknown [10.57.81.85])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id DF4F43F632;
	Fri, 18 Dec 2026 02:00:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797588034; bh=HjE/44KH1zbo3TMFNaHY9HEQHCWahl0xA22j5+ckLok=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=B2kWecQObQPEE6UF+bzCT/SC1USpx7rNDUOS5hv+oZ7vEUDBNSCEDiUfeuGdHdOZ0
	 D+r79lrEcw9rCSCGQSMxgxFesGlNZ8Bvw49lgOjHiMB3xMMl/N6Sl6GLdov8rYACRr
	 4YtEwPh/lkq1u1B0ZVWSzR3/neRIJ4GYMXOQ96Xc=
Message-ID: <47f7aa38-b828-4771-8fbd-1d6dc01b7ce9@arm.com>
Date: Fri, 18 Dec 2026 10:00:30 +0000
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
Subject: Re: [PATCH] fs/resctrl: Return unhandled monitor read errors
To: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>,
 Tony Luck <tony.luck@intel.com>, Reinette Chatre <reinette.chatre@intel.com>
Cc: x86@kernel.org, James Morse <james.morse@arm.com>,
 Jonathan Corbet <corbet@lwn.net>, linux-kernel@vger.kernel.org,
 linux-doc@vger.kernel.org
References: <20261218034833.71617-1-jiangtianfeng@linux.alibaba.com>
Content-Language: en-US
From: Ben Horgan <ben.horgan@arm.com>
In-Reply-To: <20261218034833.71617-1-jiangtianfeng@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Jiangian,

On 18/12/2026 03:48, Jiangtian Feng wrote:
> rdtgroup_mondata_show() handles EIO, EINVAL and ENOENT with special text,
> but other negative errors fall through to printing rr.val as a numeric
> value. For example, MPAM can return -EBUSY when a CSU counter remains
> NRDY after its final read attempt, which would otherwise look like a
> successful zero occupancy reading.

Yes, there is some discussion around this in this thread [1].

[1] https://lore.kernel.org/linux-arm-kernel/1e8be796-6648-4e57-aab3-79f8bb680ad3@arm.com/

> 
> Return unhandled negative errors to userspace instead of printing rr.val.
> The existing special errors and successful zero or nonzero values remain
> unchanged.

Reporting an unsanitized and unconsidered error code to the user from the architecture code is likely to inadvertently
expose the internal workings of the architecture code to the user.

It seems reasonable to me that instead an unknown error code could report "Error" and that -EBUSY, where the monitor
should just be temporarily unavailable can report "Unavailable". The catch all for "Error" should just be thought of as
a safety net and if there are other error codes that the architecture reports we should be deliberate in how we handle them.

Thanks,

Ben

> 
> Qoder, an AI coding assistant, identified the error-propagation gap and
> helped prepare and validate this fix.
> 
> Fixes: 4d044c521a63b2cd394ea6e3547012032145e47e ("x86/resctrl: Abstract __rmid_read()")
> Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
> ---
>  Documentation/filesystems/resctrl.rst | 6 ++++++
>  fs/resctrl/ctrlmondata.c              | 2 ++
>  2 files changed, 8 insertions(+)
> 
> diff --git a/Documentation/filesystems/resctrl.rst b/Documentation/filesystems/resctrl.rst
> index 2750f2eabf70..b98bbddfe13f 100644
> --- a/Documentation/filesystems/resctrl.rst
> +++ b/Documentation/filesystems/resctrl.rst
> @@ -644,6 +644,12 @@ When monitoring is enabled all MON groups will also contain:
>  	each instance of an L3 cache. Each directory contains files for the enabled
>  	L3 events (e.g. "llc_occupancy", "mbm_total_bytes", and "mbm_local_bytes").
>  
> +	A read can fail when the underlying counter cannot be read. The existing
> +	"Error", "Unavailable", and "Unassigned" strings
> +	retain their special meanings. Other negative errors are returned to the
> +	caller instead of being formatted as numeric values, so a read failure can
> +	be distinguished from a valid zero reading.
> +
>  	If telemetry monitoring is enabled, there will be a "mon_PERF_PKG_YY"
>  	directory for each physical processor package. Each directory contains
>  	files for the enabled telemetry events (e.g. "core_energy". "activity",
> diff --git a/fs/resctrl/ctrlmondata.c b/fs/resctrl/ctrlmondata.c
> index cafebdff70dc..80119e8c0cdf 100644
> --- a/fs/resctrl/ctrlmondata.c
> +++ b/fs/resctrl/ctrlmondata.c
> @@ -765,6 +765,8 @@ int rdtgroup_mondata_show(struct seq_file *m, void *arg)
>  		seq_puts(m, "Unavailable\n");
>  	else if (rr.err == -ENOENT)
>  		seq_puts(m, "Unassigned\n");
> +	else if (rr.err)
> +		ret = rr.err;
>  	else if (evt->is_floating_point)>  		print_event_value(m, evt->binary_bits, rr.val);
>  	else

