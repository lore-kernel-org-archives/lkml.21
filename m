Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798644074;
	b=fZ7elnTIStCbHkeQEN7H5fKfWocuFDkTOcjAZ5v8Z1ThW5EKky9+5vYWldGtLHAw0n8A
	 eUZJry36vLNLa+5z2GZO5yY3gyL756/MFDCOe3Jj2l5twF83aqo2m9ZXQptfaTbDzbZLs
	 jACyL0PX8PfUc0mBr7v21SDNMKIlalWn+vh5OsXHmZgetwKLjyYkroeZXQ/gm//FodWwr
	 pbmJjAT5isxPbgj8MgYRn7Fq92Z/dBqySHU5+vKxyxVmTD9ZwAnH4RVdEPlXFdtIChynh
	 XXmfvag1TcFwr9C4URLHRs4VK8ZVnncd3hmefuxD/CQ/qNUAzrz0/f5R3aQ1vdg0tiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798644074;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=6WGD9ZENnEz6a4nh2YZj9hTCFxlAeFWXghywff5fpN8=;
	b=WiSULNQ5OjbLER3S915Aso52bTvppZa/OWQ2ozn8A2O0aGKeXUDtYcZPS7rc0Qj4QPg2
	 YOLWTofQZ4ory/dpuE+YNjbB7Qh/Zz4OzSUN0xOmhR+X/LmwvbXiCrgf/o1rB0SoNQHM7
	 Fm/5Y+lS5un693fHryMcNH/5vQ8+3QHYRZVWbucF8L1giYhJscKTi9CB4kFVryeBWaWvL
	 t3A0b1JUO65MQhSe7EWjQSy6kGt9X9l6DQONtolPOucwJC1oZRwT0FHxuUQQx2usvFShB
	 1e42ASoeYF/nt+o/YfjLyh8ukjdk/Sl3ZN8eo+7kXP1COGWWfuEa5G7btKiD/ljXwhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ZSPpbiFL;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 04486606A6A9
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 15:21:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04486606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ZSPpbiFL
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 34610497;
	Wed, 30 Dec 2026 07:21:09 -0800 (PST)
Received: from [10.211.55.3] (unknown [10.57.82.127])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 199B23F673;
	Wed, 30 Dec 2026 07:21:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798644071; bh=ihsE/oy69GqqYqysXk0qmCswy5LGN72OJ+AxGbHZbh0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=ZSPpbiFLdn5oNa6399MT0F261g8ZaceykD2TvcObwEgiG3kCTbeNa0i5D8mutP9jY
	 O+an+yKCV0BjW6h7t2g7dOodChV865JtsC0n+3d1FZnUTzFM05EMcPxmJMfOtgx3cE
	 xKeK6U8ztA6VQmY0VEgQvW2KzRyXZf9u1Gch6964=
Message-ID: <7a7ff76a-00f9-4818-ba99-3f249698b6ab@arm.com>
Date: Wed, 30 Dec 2026 15:20:58 +0000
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
Subject: Re: [RFC v3] arm,x86,fs/resctrl: Generic schema description Proof of
 Concept
To: Reinette Chatre <reinette.chatre@intel.com>,
 Tony Luck <tony.luck@intel.com>, James Morse <james.morse@arm.com>,
 Dave Martin <Dave.Martin@arm.com>, Babu Moger <babu.moger@amd.com>,
 Drew Fustini <fustini@kernel.org>, Fenghua Yu <fenghuay@nvidia.com>,
 Chen Yu <yu.c.chen@intel.com>, Jinjie Ruan <ruanjinjie@huawei.com>
Cc: Borislav Petkov <bp@alien8.de>, Thomas Gleixner <tglx@linutronix.de>,
 Dave Hansen <dave.hansen@linux.intel.com>,
 Peter Newman <peternewman@google.com>, "x86@kernel.org" <x86@kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
References: <b06e1fc2-87f1-4004-8102-c8cc8928345c@intel.com>
Content-Language: en-US
From: Ben Horgan <ben.horgan@arm.com>
In-Reply-To: <b06e1fc2-87f1-4004-8102-c8cc8928345c@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Reinette,

On 20/11/2026 05:04, Reinette Chatre wrote:
> Hi Everybody,
> 
> I believe that discussions around resctrl's upcoming support for multiple
> controls are starting to settle. This RFC aims to capture all the remaining
> items in implementation as well as documentation. Please point out to me if
> there is anything I missed.
> 
> RFC v3 of this PoC can be found at:
> git://git.kernel.org/pub/scm/linux/kernel/git/reinette/linux.git branch resctrl/controls_rfc_v3
> 
> Please refer to the documentation patch for an overview of the planned interface
> changes as well as user space contracts/expectations:
> 
> https://git.kernel.org/pub/scm/linux/kernel/git/reinette/linux.git/commit/?h=resctrl/controls_rfc_v3&id=95ff9ff7430095cb7264946c944c750315db73d9
> 
Regarding the display of properties in info/<resource>/schemata/<ctrl>.
For MB on MPAM we could have:

# pwd
/sys/fs/resctrl/info/MB/schemata/MB
# for f in *; do echo -n "$f "; cat $f; done
max 33751042=100
min 0
resolution 100
scale 1
scope L3
tolerance 1
type scalar linear
unit all

It seems odd that 'max' takes into account domain whilst none of the other properties do.

If support for controls with different properties across domains is required then I think domain should be taken into
account for min, resolution, scale and tolerance as well as max. The others (scope, type and unit) can stay as per
control. For a native MPAM MB_L3_MAX the min, max and resolution change between MSC with different MPAMF_MBW_IDR.BWA_WD.
Although, for MPAM I haven't seen any systems that are asymmetrical in this way.

Would it be better to have the property files show the information for all the domains rather just the currently online
domains? I don't think there is anything else in the info directory that changes in this way although it is consistent
with how domains are displayed elsewhere.

In order to set the new scalar properties (resolution, tolerance, unit and scale) for the MPAM MB resource I have the
patch below. Without this the defaults are displayed.

Thanks,

Ben

Author: Ben Horgan <ben.horgan@arm.com>
Date:   Wed Jul 22 16:38:28 2026 +0100

    arm_mpam: resctrl: Add new properties for MB

    resctrl has new properties for scalar resources: resolution, scale, unit
    and tolerance. Add these for the MB control.

    Signed-off-by: Ben Horgan <ben.horgan@arm.com>

diff --git a/drivers/resctrl/mpam_resctrl.c b/drivers/resctrl/mpam_resctrl.c
index 6da8eed215c7..056d90727362 100644
--- a/drivers/resctrl/mpam_resctrl.c
+++ b/drivers/resctrl/mpam_resctrl.c
@@ -1285,6 +1285,12 @@ static int mpam_resctrl_control_init(struct mpam_resctrl_res *res)
                mpam_ctrl->r_ctrl.scalar.max = MAX_MBA_BW;
                mpam_ctrl->r_ctrl.scalar.reset_val = MAX_MBA_BW;
                mpam_ctrl->r_ctrl.scalar.gran = get_mba_granularity(cprops);
+
+               mpam_ctrl->r_ctrl.scalar.resolution = MAX_MBA_BW;
+               mpam_ctrl->r_ctrl.scalar.scale = 1;
+               mpam_ctrl->r_ctrl.scalar.unit = RESCTRL_CTRL_UNIT_ALL;
+               mpam_ctrl->r_ctrl.scalar.tolerance = get_mba_granularity(cprops);
+
                list_add(&mpam_ctrl->r_ctrl.entry, &r->controls);

                r->name = "MB";
