Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.139
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796439723;
	b=noyLbD/uy3gL32x3PcJ3FwUvagm4l/yAw0fy7KbhOmZV4o/MVT71w6tXzdnn42OoyMoQ
	 wo580CMBtlcYI/4kIVxP1I0rw3+sax0ZtXmIPms6iHkhcTSf59T7ZJnVhm0cQD9rfnLLy
	 Nfw/SSYgBSs61yUlmZlx/QuYj61f4vwxp3jh6+1JbeG1I+sP+xXJjfIOwVsl0P0F/N4Ld
	 fzxdOKX+2k31DppXhWe3lb6nRK38VtLxSgbdid/3KkWHA022rbN94kC8FHSmMjzlgn2B9
	 SKewaLsXsaWAMhSEHeFiL/oxb5U3cIbC+AvBCJd3/iRUpPS2wHt/m1UVFqHv1FFK+WA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796439723;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=QiY04OpOLU3KEVjbIA4jrGEEianm0XvPgjHW5J4xdwo=;
	b=NUI2VeSgq+u8mXGWhUwXO3IWacst+JputIY/7XkG6NPvdE9LSvdL2A5Vt7INb5D/mHnC
	 iSW07mDVU3Md9rdF7WU5hbtYQ2XpLMAjomFLZGZznWeXx7EqLZZnPAuP+Bsm9y/mmaiKf
	 z6WPtB5MmoDD3AB2ntqiAz1NMf+tsy6+Q3NOLgWeVM1XVlo4NpvkoQ6g+jcGJe6k67cal
	 VjSrWOeFtbAklvoNXhiU5SlcUsbouKVs73bfPjUTZ9c/vlh0l8e9RInPpAUDKG6fHdo/b
	 GLUuPs7EZupZVo5KJW+stHHhkS3pEfU4NZkfcdKdF8uSh/uE2pDsY78RPpLft4jTxVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L+YKwreZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.139
Received: from mail-oo2-f11.google.com (mail-oo2-f11.google.com [74.125.231.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1304606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 03:02:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1304606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L+YKwreZ
Received: by mail-oo2-f11.google.com with SMTP id 006d021491bc7-71baaabbbb1so446385eaf.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 19:02:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796439722; cv=none;
        d=google.com; s=arc-20260327;
        b=lwYYGySy/R+wdkL+8BRVKRl4pU6WnpUibhh7g2rDmPZhP3e4Svm2XJd3fCLNKjCER/
         AHfdf3LTOWWIb1ng+UVRDm/E4mVd1DFpO0g+fDaad1gXUTRHCQhUqKeLtCwXIPJ4WQLr
         K4iIEfepXbdyQPEi813MMEQ9fI5MGRD6brv3UdPXQ+DW8fDDp7f7yx6L1PT4OokFZpCr
         aAH0rTmWj0OPOfy1NNyUkZAlzBVnfWlErtXrxZx3XHxQrErGQ8AOsZe6pK2hew0G+nhy
         kXEw8E1ODCMighDKgd8XnUSlPNeLXGce0jCHD6h24JrkYwSY0pIz0/Vxn6avSYZKbLEQ
         iu5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=QiY04OpOLU3KEVjbIA4jrGEEianm0XvPgjHW5J4xdwo=;
        fh=5hf2j0U7Eq2BRtL2fzohXr3j+g5aVfwlFChIeVtcA4I=;
        b=O3jVgNVn+ovGsOhJJH8J7/8hfh8u9M5ULFTsLcGzrZ2ffGVWxat63a5r183sO9ubuS
         HE5m2qVnW6c1rUTAmJexdWl44X4m5Q/SgpZlQlU0OmrK1T4imUWITgi9jzG0FbywSNfg
         k1o+I4TfGntYLOXh5ssLyk2H6ylzJhQc5sKscRAmQIxGniPUHjPmJJnrAWJGTavo4/6D
         Bdi0+fvvOxgZqoG1ycI7yOOKj1jPmV6x/NsnOKY64w4EAAQfyRLS4Faa6Tfk9k36ZWKt
         05JyTX5MBBQi7J6gsFYQZth82GO1nwZpZNaok773BpQ30G7WfpU79jUnu360aE/GfZnG
         Xivw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796439722; x=1797044522; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QiY04OpOLU3KEVjbIA4jrGEEianm0XvPgjHW5J4xdwo=;
        b=L+YKwreZbJoHHJJX9wAdy9NZpvXoJSOoqVW02KwSXfxCY29SupxudAibH4B8Lz9pfi
         NL+I9ZQzlBozW9iBfqhLaIF5a4i+YkEnxlukD25lvoUlGv76XSAUOZA8KyA3WYzDgFna
         LmqhuW19ysy8aKr53/5NuXz1eGRQ0T0ztKhYHOlm4xlNuSl4M54ELHu030gIGTUeTSiW
         WPi1X0Xol1Ntx28X41YxXYXYV3JhSXPGZLFpofj3rM8yJFtZX+T/El6gFZ2m5RN4wz+r
         LGjhAmwlmYL6BVEX/HL93Pai13TRoMOiOm/nrSxXWP7EuYtiGh9CwCywIxZUNDe9XHj0
         WMeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796439722; x=1797044522;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QiY04OpOLU3KEVjbIA4jrGEEianm0XvPgjHW5J4xdwo=;
        b=FatJeDHIewpHWXMdCgcPSEe2m16nRjjJOpirddUUAZINErRZrd4NKI/maH8bOIxecg
         hcYTynvDe5YY1E5sl6chTnZuJYuzru0NdqivLnPaDbbZR+dtSLd6umECYxq/0HQAyohK
         /PwlsRoP6drGgUVYQq2bo+KcAU3hEr3tYeAMN3/Pg5eYoWtYdxBl+rmFVDbbQL6PwDUN
         6qofFo3iwdUqqa2zQZHWUX//tOm/p1fFNF+eTknswtXVN30+t3qQDZRcTEQ4EMO5nrJZ
         3icS1fcAImOBjprsheySdsm3iP8JzDB4BknqmkMO1LfkaSmG34mozKO9JxuMnbhi8s8v
         VDaQ==
X-Forwarded-Encrypted: i=1; AL+hErFal3I7GRvVPvCFazpQLFCTCszztTowwPPbqlL8/R0wrt5aCql+OnFbKwoStLzz3ubwcYVM4ub+lrsLLuY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/AWHZgiJDTgL49psG4WD2Qmgt2etD5i4WG7frg/cfij9lSzKjY
	tlKap4g0cv6hACsWIWjpS1knko6RQbnAB1uMIGstLoQYEOzTPCEG9z9WmMPDeet7HDmOGwqYyJr
	1m2ubVU4xqJ5hEM915SaOOywgPSboBNI=
X-Gm-Gg: AZFdTZfa5xwTU9UQPqO75kD298kaIbmD0pt45fw0yPbBkKgi0fKf6vjcNj0jnHy3aMx
	Tlqlv82PdXNIRDo5kPgUM4oxgUxh5fjCH9+1OjROVxT+hst1Is/m8cF3Vvs4rI6P+H8v4FP1nrV
	O28i7nXg5CJIir8dra8ONO/XigA3LlF5rVsDwuo2Nm6vLsDW9r77q1DXAMVMzxNoPkRJF7yy41R
	/31FKmBodEOo7WtoKY0U8zxKG0o40tmKKJc3yBVAZFRcPJ5pDDh7GVWpoF8RYuLgz/2gfDxRjFa
	1jaDcNGPD94fBI/ak1DUNZ3+qe/ml5b6ovzx+eq8qkiHcqpgEbJDR4tTTFoOhQv74/ZJwiBjj6b
	VqtrsysJzyON4xoaS6maOxGlRJevUpWHyPdV9+AyJUfjV/UDF28RpEILKdcK/KjxT07kRpZPRRK
	1Vlc9iQp6Z+HhNaFZAHllsNNliS8YggeHUdwrHB1H4OZ0beo/K9S4njoRwZXgUmPpYjvwYFRp2
X-Received: by 2002:a05:6820:c746:b0:70e:2d38:4b86 with SMTP id
 006d021491bc7-71bf206fbf8mr2842248eaf.16.1796439721812; Fri, 04 Dec 2026
 19:02:01 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120090022.44526-1-dennylin0707@gmail.com>
 <CAGEkeHcFgMC52C6JTvFNvf764u1Ywk=4wRF8+CX4nhLwEkO5_g@mail.gmail.com> <CH8PR11MB403433CCBD723F063E78BFFC25FC4A2@CH8PR11MB403433.namprd11.prod.outlook.com>
In-Reply-To: <CH8PR11MB403433CCBD723F063E78BFFC25FC4A2@CH8PR11MB403433.namprd11.prod.outlook.com>
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Fri, 4 Dec 2026 19:01:50 -0800
X-Gm-Features: Aa3M54rK9eDUsOii1nrwqhHiUPVDewK99bPZxZ5EmknyOAIFoebAqlGP892b9rM
Message-ID: <CAGEkeHcBWzb_R_sZa9-knUn2H802WQpzhdqOJnj87hkB3o7e7A@mail.gmail.com>
Subject: Re: [PATCH v2] fs/resctrl: Use open-time credentials for task move
 permission checks
To: "Luck, Tony" <tony.luck@intel.com>
Cc: "Chatre, Reinette" <reinette.chatre@intel.com>, "x86@kernel.org" <x86@kernel.org>, 
	"Dave.Martin@arm.com" <Dave.Martin@arm.com>, "james.morse@arm.com" <james.morse@arm.com>, 
	"babu.moger@amd.com" <babu.moger@amd.com>, "ben.horgan@arm.com" <ben.horgan@arm.com>, 
	"fustini@kernel.org" <fustini@kernel.org>, "tglx@kernel.org" <tglx@kernel.org>, 
	"josef@toxicpanda.com" <josef@toxicpanda.com>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, "fenghuay@nvidia.com" <fenghuay@nvidia.com>
Content-Type: text/plain; charset="UTF-8"

> I don't understand how the "trick" happens. I looked at the cgroup fix
> this is modelled on, and see the same pattern. But without details of
> the trick. The cgroup commit has a Reported-by tag, but no Link: to
> that report.

1. Root gives alice a group's tasks file:
     chown alice /sys/fs/resctrl/g1/tasks
2. Alice runs:
     sudo -S -p "$pid" true < /dev/null 2> /sys/fs/resctrl/g1/tasks
   sudo writes the prompt, i.e. the PID, to stderr with euid 0 before
   authenticating.
3. The euid 0 test passes and the task moves into g1, even when alice
   does not own it.

I checked only the sudo part, with sudo 1.9.15p5 as uid 65534: euid 0
while prompting, and the prompt is a write of its own. Steps 1 and 3
are from reading the code; I have no RDT hardware to run them.

The cgroup selftest test_cgcore_lesser_euid_open() checks the same
thing on cgroup.procs: it opens the file with a non-root euid, goes
back to euid 0, and expects the write through that fd to fail with
EACCES:
https://lore.kernel.org/all/20211209214707.805617-6-tj@kernel.org/

Thanks,
Hungyu
