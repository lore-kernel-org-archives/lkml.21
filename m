Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797560757;
	b=odcaIcp/1V1lbtfnju/4Ak+2jVmOHEeWwegu0y/WL1Y9lptjJjZyP15P/riDdNNUVLJu
	 lE6U7xn2uKCaQjAx/d6b/Nv7l3sdAVXqBd16OkuuuM25abniCctHSGOvFPgIu1Tkvje3I
	 haJuUsRhWrR4QnuCK3BCkQngpDAydZit2froERzfFyPcIkOKL3PJpePR56EQ62xL9ZKWL
	 +ljsVhUluqP4fohkH+9QywE8pw6GCEkYBRhKl+WCvfet3MQ9xoAmQwE2I0p1VIavtK5zg
	 Qb0v8xLP8OXybj9ewcT+EcEFWDN+v4uj3qSaJFe6HEEXYXO4Hu7JJ71yU41UiYvxaZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797560757;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vKVUlaJNrXs77qFWocUygNhIzI1zqdpW8pNt43UHDug=;
	b=EQ4/LhyNINt0nMo72E4kndlsuuWGzB15ogcSwyOXfzMPQ8JKFhWVQzLlyhVOawoaEI7w
	 rj8t86j7PfelRGG+dcTRPSidjGvmPCxYDQaDS9AzGP0CxGOziASMcVZjwaykFm5H8FImw
	 g+hFQyLvs1oLcOP2q7kLA1J++D2N45Tuk+qiDjYvp7/kol7EshHPAoj4/kgqUjtEBls4R
	 YBQdEG11qtJ3CJobVKn+mXnTy4s1/HgAD5pMfy9xNEAy2o4z810PlJNTCUukIWfR91HJx
	 +kfoN7rTR05KkJSC7D0goh61cfwZO+VJmVFg0sO01f64MVUd8aA5vqJ1LUD/IY8yecw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=bBdCpHbf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A610606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:25:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A610606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=bBdCpHbf
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-8451a619da7so1072012a34.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:25:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797560755; cv=none;
        d=google.com; s=arc-20260327;
        b=ep7tcHBd6DiadfL/Dfzp2muQplf1uMq8hFwaUPHRgF8TlHTKRFr1mfkQONzxDMk4WU
         Bj5aQTCjtCF0la1jpvNUJbmFFx7UouJY8YN1a5tTXbdaQgVmDBFDHAeLTR6uuPtIXQYe
         W81VKuUtNt2pn4s0ljxqV5uD1sJLVOxnKNi3VvRW4JaZBAGPiCbsEhNyuCsTq4GdAYYK
         UYtzT5UPz0CRXnpKfNPAE/LnYVb3PvhMgwVqrUC/Qzn5zM+hnYVNtQ6gmyGfKwPFzEe1
         5oQsXNWAiJIrq4S5CvyqUVzRVZdpXjVyT/ScTuxiZlDL5tGJf5p4W/1hlfUyxyAjigqK
         QmHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vKVUlaJNrXs77qFWocUygNhIzI1zqdpW8pNt43UHDug=;
        fh=xEO43pxyDXgo8ZYKqVmZHz/dSEYk2hhKyddSn7E/9N4=;
        b=UmLiecLUYDHZi6IsoL275SYRFrBqoBiVUehjpIMBt8RfdeeK+AgOMbJmiTZkh2JRjl
         QOugi95ZUvg/RYR5xoksH/hxiZAzchOEq/xMifbEdJKWTZaNq44PnpKZRmjFcgCtvSsP
         fixYI9q/SZer5PZNaYFIDzEMC6qAG6M9TnQgdgUUccCYxVjAcaHg9F9lB/F0lh4ofGg3
         +uoLCmkxbAoKCoT0o0qTnBoZfhKU6sJ4JKEPx82tYKcxaaPojWlIwe54+DBDMlYAqR4J
         9wlz5ANcvtkYgXqqy4oycU/RYJGXerXhF6J6ZZXGEh+aoafipgID1s80w6UOZtxb63/+
         s1Gw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797560755; x=1798165555; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vKVUlaJNrXs77qFWocUygNhIzI1zqdpW8pNt43UHDug=;
        b=bBdCpHbfVxZ3e8c7lSc9+8d5R/psOfhIHU9dpNC/MsJPpWi47NqV0n/iLnOltlHkUq
         z9RNIV7Er5VG0y0mp423avErx34CWTXIlpCKX08sVZEhHmP1VwmO+7uO9/lsqMqn6a1m
         TQ8PMhdBFOUUllFY8f22GfOKVDg76bOoAR7/4BJSY+agHtpi2JNGQVVyHNWmv4LGyW5G
         1I3YWQp5I0sx9003Dg2W7eSwc5aGmsYs5WGi9xUBIgJztf9scHgPfgViiDmlsMTZfYmc
         wKO0LnuZgqCe0/1t3Wplvi8vIBdy0/eSozmsD5WD9HbAw5gMqFj5ypkVg8pxZi5cHCfi
         c6SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797560755; x=1798165555;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vKVUlaJNrXs77qFWocUygNhIzI1zqdpW8pNt43UHDug=;
        b=qWpY9vD7eiKFumihxkGoXmxwAhTq7v0BcASvPj9dT0eZh9ACyouqVypOuB8e22MUA1
         j5RhBeSApt6e8BKinsWXWmVHC2jjoECI0KIC/V9jsTjaneRPLxObT//yk+glhIQebw7t
         wmDz0kgk7UgXyNm0f3eI0AasWmbwa8zTRqpXsWoPvJwe87VUD7et7UrUM7N+0s3/Kjrr
         hfeNndZ6tM9gAFXu748oEC9R6Wu7vxuOdMwMEiHHWbqlb27WBISF6pnri7HHd9d1RIHu
         5CdyvWwrax39eIoIEhgzn4pWPigqPfR2Dmgd2yww/+mzbtMOd7eVpkmLyth0vSuGqe2g
         W5kQ==
X-Forwarded-Encrypted: i=1; AL+hErGDQntQPmRudUN764GG55vLvV9/QsdMuWGOvgY+4nu26pgP0itWxJKJTLTjoDrfOhJYv3wZKAL1vGxekVU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGH+ErxSQRYX5JUOr5ww5NdYh8q5TBjlJPuVsTaZYtDXFw/P6U+
	bOc2eUAl7Ga9MUiiBpL+oybSXYAPtxfp0Tg0lKuVsahaerEgKtVCX2JNeF62HBt9YkzTH4idld5
	/oDQ1q7z3DJYSQJw+80O6PMUcr4OIoyYUNlDuVz9p2Q==
X-Gm-Gg: AZFdTZfrgcHOm2iNcDdjUnRTDOrzDLvXvDgkmkKB9KrALTrt0RtWPRyLit0FztM3xQS
	0tx0iCLq+/sRrpb5YBiQv+YOWNkZ2oMHATvb6wUl0B+Vo0Zj+fKvYus4+Vgh+a3MzQayHzawhQH
	4UQ+mIS2BF4uEE9CJit+fPrhBfH6/prhtqdLorY01Ppo8vsaEKHywljwg+VYLWg965/xzRA6Y1m
	JWOayDB/1petkBltBv4v+Wh8HE8eaBKJ7DLUT/cBouzMQL+aJutLC59ppgD60v/T6RMwRcGC+mV
	VQVyxI7gSM8C5w2jQDZWrEvSENZEL9HlnSmMIzj/8GDFttLn1oMXjpcUUxFfI48nkUX/iBS+eeI
	SAT2DitTFzYQT2nvLKjTfiPVJbR+17poWnhpaZGZl2hcwN/7knUFC28x4SkbDWv++
X-Received: by 2002:a05:6830:2648:b0:866:1217:168c with SMTP id
 46e09a7af769-86630408d93mr3656506a34.11.1797560754511; Thu, 17 Dec 2026
 18:25:54 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1797449633.git.babu.moger@amd.com>
In-Reply-To: <cover.1797449633.git.babu.moger@amd.com>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Fri, 18 Dec 2026 10:25:43 +0800
X-Gm-Features: Aa3M54pwpAKtxq7C2o7H1vVfVGXddxJFJa5VvmbcY1Lpjb93oC7Lnf4gL8hoEYU
Message-ID: <CAEEQ3wkUHoo6XKvyGG=aE9sumOD5AB_8jH7=PvuuJG+q2JGQ6Q@mail.gmail.com>
Subject: Re: [External] [PATCH v8 00/20] x86,fs/resctrl: Add kernel-mode
 (e.g., PLZA) support to the resctrl subsystem
To: Babu Moger <babu.moger@amd.com>
Cc: tony.luck@intel.com, reinette.chatre@intel.com, ben.horgan@arm.com, 
	bp@alien8.de, corbet@lwn.net, skhan@linuxfoundation.org, 
	rdunlap@infradead.org, x86@kernel.org, Dave.Martin@arm.com, 
	james.morse@arm.com, fustini@kernel.org, tglx@kernel.org, mingo@redhat.com, 
	dave.hansen@linux.intel.com, hpa@zytor.com, fenghuay@nvidia.com, 
	kmehltretter@gmail.com, arnd@arndb.de, rppt@kernel.org, 
	dapeng1.mi@linux.intel.com, elver@google.com, enelsonmoore@gmail.com, 
	luiz.capitulino@linux.dev, seanjc@google.com, binbin.wu@linux.intel.com, 
	ewanhai-oc@zhaoxin.com, nikunj@amd.com, ricardo.neri-calderon@linux.intel.com, 
	ashish.kalra@amd.com, peterz@infradead.org, thomas.lendacky@amd.com, 
	superm1@kernel.org, kim.phillips@amd.com, prsampat@amd.com, 
	prathyushi.nangia@amd.com, darwi@linutronix.de, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	eranian@google.com, peternewman@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Babu,

On Thu, Dec 17, 2026 at 3:34=E2=80=AFAM Babu Moger <babu.moger@amd.com> wro=
te:
>
>
> Hi All,
>
> This series adds support for AMD's Privilege-Level Zero Association (PLZA=
),
> which allows the CPU to use a different CLOSID and/or RMID than the ones =
it
> uses in user mode while executing in kernel mode.
>
> The implementation is integrated through a generic kernel mode ("kmode")
> framework in fs/resctrl, enabling future architectures to support similar
> functionality without requiring changes to the core resctrl code. The
> intent is to provide a common infrastructure that architecture-specific
> implementations can hook into, minimizing future resctrl core
> modifications.
>
> The features are documented in:
>
>    AMD64 Zen6 Platform Quality of Service (PQOS) Extensions,
>    Publication # 69193 Revision 1.00, Issue Date March 2026
>
> available at https://bugzilla.kernel.org/show_bug.cgi?id=3D206537
>
> The patches are based on top of commit (tip/master):
>
>   7e22d14989b0 Merge branch into tip/master: 'x86/tdx'
>
> Any feedback is appreciated.
>
> Background
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> When memory bandwidth associated with a CLOSID is aggressively throttled,
> and a task with that CLOSID moves into kernel mode, the kernel operations
> are also aggressively throttled. This can stall forward progress and
> eventually degrade overall system performance.
>
> Privilege-Level Zero Association (PLZA) allows the user to specify a CLOS=
ID
> and/or RMID for execution at Privilege Level Zero. When PLZA is enabled o=
n
> a CPU, kernel work at PL0 uses the CLOSID and/or RMID from MSR
> PQR_PLZA_ASSOC; otherwise, the CPU uses the CLOSID and RMID from PQR_ASSO=
C.
>
> Here is the generic scenario:
>
> While ago, a customer reported significant increase in softirq CPU
> utilization was observed on AMD  systems when memory bandwidth limits
> were applied using PQoS. A network-intensive online workload was running
> alongside a bandwidth-limited offline workload. Softirq utilization
> increased from approximately 10% to 30%.
>

Could the increase in softirq CPU utilization you mentioned be due to
RX softirqs running on the same CPUs as the bandwidth-limited offline
workload? If they run in the
context of an offline task, packet processing can inherit that task=E2=80=
=99s
bandwidth limit and take longer. In practice, deployments that pin
online and offline workloads to
separate CPUs typically keep RX processing for the online workload on
the online CPUs. With that setup, I=E2=80=99d expect this kind of throttlin=
g
to go away and the benefit of PLZA
in this case to be limited. What do you think?

Apart from this softirq case, have you seen any other workloads that
benefit substantially from PLZA?

Thanks,
Yunhui


> We identified this as a priority inversion issue, where the
> bandwidth-limited offline workload negatively impacted the performance
> of the higher-priority online workload. The issue was resolved by
> applying the same maximum memory bandwidth limit to both workloads.
>
> Design
> =3D=3D=3D=3D=3D=3D
>
> A new sysfs file, info/kernel_mode, selects the kernel mode for resource
> allocation and monitoring of kernel work and, when the mode needs one, th=
e
> resource group that backs it. Reads list the supported modes, with the
> active mode in square brackets. Writes use the same line without the
> brackets. Look at the thread below for design discussion.
> https://lore.kernel.org/lkml/14a8ad0a-e842-4268-871a-0762f1169e03@intel.c=
om/
> https://lore.kernel.org/lkml/e4c95002-ae8a-48d0-bedd-772db58b937e@intel.c=
om/
>
> Two kernel modes are exposed:
>
> - inherit_user: kernel work uses the allocation and monitoring
>   associations of the user task on whose behalf it runs. It takes no
>   parameters.
>
> - global_enable_per_cpu: kernel work uses the allocation and/or
>   monitoring association of a backing CTRL_MON or MON group. ctrl=3D and
>   mon=3D select assign or inherit for each. group=3D names the group and
>   must be the last parameter, because a group name may contain ';'.
>
>   When mon=3Dassign, a CTRL_MON group is shown as <CTRL_MON>// and a MON
>   group as <CTRL_MON>/<MON>/. When mon=3Dinherit, or monitoring is
>   unsupported, a CTRL_MON group is shown as <CTRL_MON>/.
>
>   An omitted ctrl=3D, mon=3D, or group=3D keeps the value shown in
>   info/kernel_mode while global_enable_per_cpu is active. While it is
>   not active, an omitted parameter takes the default: assign where the
>   platform supports it, and the default CTRL_MON group. The resulting
>   configuration is validated before it replaces the active one, so a
>   rejected write, such as one leaving both ctrl and mon as inherit or
>   one selecting a MON group with mon=3Dinherit, leaves the current
>   association in place. The CTRL_MON group, or the parent of a MON group,
>   must be in shareable mode only when ctrl=3Dassign, as only then is the
>   CLOSID shared between kernel work and the tasks of the group.
>
> Per-rdtgroup files kmode_cpus and kmode_cpus_list scope the association
> to a subset of online CPUs. They are visible only on the group that
> backs the active association. A write enables the association on CPUs
> added to the mask and disables it on CPUs removed from the mask. An
> empty mask disables the association on every currently online CPU. A
> new global_enable_per_cpu association sets the mask to every online
> CPU. A CPU that comes online later joins the association, including
> after a narrowed or empty mask. A CPU that goes offline is removed from
> the mask and returned to the default configuration.
>
> A group that backs the association, or a control group whose monitor
> group does, cannot change mode, including entering pseudo-lock setup.
> Reparenting a backing monitor group is rejected. The backing group
> cannot be renamed until the association is cleared. Removing the backing
> group, or unmounting resctrl, deactivates the mode and restores
> inherit_user.
>
> The arch hook, resctrl_arch_configure_kmode_global(), keeps the
> fs/resctrl layer arch-neutral. enable=3Dfalse disables the mode on the
> given CPUs and still writes the same CLOSID, RMID, and per-ID enables,
> which is what the PLZA domain rule requires. It does not by itself
> switch the active mode back to inherit_user.
>
> resctrl_set_kmode_support() lets architecture code register each extra
> mode during resctrl initialization. inherit_user is registered by
> default. On AMD, PLZA registers global_enable_per_cpu when the feature
> is available and the platform can allocate or monitor.
>
> Only AMD PLZA is wired up here; Intel and ARM can add their own support
> later by implementing the hooks.
>
> Examples
> =3D=3D=3D=3D=3D=3D=3D=3D
>
> (See Documentation/filesystems/resctrl.rst, "kernel_mode", "kmode_cpus",
> and "Examples on working with kernel_mode", for the full UAPI.)
>
>   # Mount resctrl
>   # mount -t resctrl resctrl /sys/fs/resctrl
>   # cd /sys/fs/resctrl
>
>   # Read the supported modes.  The active mode is bracketed for display
>   # only; do not include brackets when writing. While inherit_user is
>   # active, the global_enable_per_cpu line lists the default values.
>   # cat info/kernel_mode
>   [inherit_user]
>   global_enable_per_cpu:ctrl=3Dassign;mon=3Dassign;group=3D//
>
>   # Create a CTRL_MON group and back kernel-mode allocation with it.
>   # mon=3Dinherit, so the group is shown as <CTRL_MON>/.
>   # mkdir ctrl1
>   # echo "global_enable_per_cpu:ctrl=3Dassign;mon=3Dinherit;group=3Dctrl1=
/" \
>           > info/kernel_mode
>   # cat info/kernel_mode
>   inherit_user
>   [global_enable_per_cpu:ctrl=3Dassign;mon=3Dinherit;group=3Dctrl1/]
>
>   # kmode_cpus and kmode_cpus_list are visible only on the backing group.
>   # ls ctrl1/kmode_cpus*
>   ctrl1/kmode_cpus  ctrl1/kmode_cpus_list
>
>   # Restrict the association to a CPU subset. The association is enabled
>   # on CPUs added to the mask and disabled on CPUs removed from it.
>   # echo 0-3 > ctrl1/kmode_cpus_list
>   # cat ctrl1/kmode_cpus
>   f
>   # cat ctrl1/kmode_cpus_list
>   0-3
>
>   # Move the mode to a monitor group. ctrl=3D is omitted, so it keeps the
>   # active ctrl=3Dassign. A monitor group requires mon=3Dassign.
>   # mkdir ctrl1/mon_groups/mon1
>   # echo "global_enable_per_cpu:mon=3Dassign;group=3Dctrl1/mon1/" \
>           > info/kernel_mode
>   # cat info/kernel_mode
>   inherit_user
>   [global_enable_per_cpu:ctrl=3Dassign;mon=3Dassign;group=3Dctrl1/mon1/]
>
>   # A configuration that is not valid for the active group is rejected
>   # and the active configuration is unchanged.
>   # echo "global_enable_per_cpu:mon=3Dinherit" > info/kernel_mode
>   bash: echo: write error: Invalid argument
>   # cat info/last_cmd_status
>   A monitor group requires mon=3Dassign parameter
>
>   # Return to inherit_user. The inactive global_enable_per_cpu line
>   # shows the defaults again.
>   # echo "inherit_user" > info/kernel_mode
>   # cat info/kernel_mode
>   [inherit_user]
>   global_enable_per_cpu:ctrl=3Dassign;mon=3Dassign;group=3D//
>
> Tested on AMD with PLZA; builds on x86 without PLZA and does not expose
> global_enable_per_cpu unless the feature is available.
>
> Layout
> =3D=3D=3D=3D=3D=3D
>
>   01-03  x86: PLZA CPU feature, command-line option, and MSR definitions.
>   04-07  fs/resctrl: kernel mode enum, arch hook, kmode state, and
>          resctrl_set_kmode_support().
>   08     x86/resctrl: register global_enable_per_cpu when PLZA is
>          available.
>   09     fs/resctrl: document last_cmd_status under a top-level info
>          section.
>   10     fs/resctrl: info/kernel_mode read interface.
>   11     fs/resctrl: hidden rdtgroup files.
>   12     fs/resctrl: per-rdtgroup kmode_cpus/kmode_cpus_list.
>   13     fs/resctrl: CPU hotplug for the active association.
>   14     x86/resctrl: reset the PLZA association when a CPU comes online,
>          which also clears it across kexec.
>   15     fs/resctrl: deactivate the association when a group is removed.
>   16     fs/resctrl: info/kernel_mode write interface.
>   17     fs/resctrl: reject mode changes and reparenting while a group
>          backs the association.
>   18     fs/resctrl: show or hide kmode_cpus on the backing group.
>   19     fs/resctrl: kmode_cpus/kmode_cpus_list writes.
>   20     fs/resctrl: documentation and examples.
>
> Changelog
> =3D=3D=3D=3D=3D=3D=3D=3D=3D
> v8:
>   - Rebase onto tip/master 7e22d14989b0 ("Merge branch into tip/master:
>     'x86/tdx'").
>   - Updated the changelogs and code comments in most of the patches based
>     on the feedback from Reinette. Use "kernel mode" and
>     "global_enable_per_cpu" consistently instead of "global per-CPU" and
>     drop the "association and transition" wording.
>   - Patch 1: Dropped the Reviewed-by and Acked-by tags because the commit
>     message has changed. Please confirm if it is ok to restore them.
>   - Patch 3: Rename MSR_IA32_PQR_PLZA_ASSOC to MSR_AMD64_PQR_PLZA_ASSOC
>     and update all of its references.
>   - Patch 4: Address the sashiko feedback and document
>     @RESCTRL_KMODE_LAST.
>     https://sashiko.dev/#/patchset/cover.1794437052.git.babu.moger%40amd.=
com?part=3D4
>   - Patch 6: Add cpu_mask to struct resctrl_kmode_cfg and update the
>     kmode_state comments.
>   - Patch 10: Simplify the kernel_mode show handler now that rdtgrp is
>     never NULL.
>   - Patch 12: Move the CPU mask to struct resctrl_kmode_cfg and add the
>     rdtgroup_backs_kmode_global() helper. Document the hidden file
>     synchronization and report an error in last_cmd_status when the group
>     does not back the mode.
>   - Patch 13: Reset the kernel mode configuration of a CPU going offline
>     with the new resctrl_reset_kmode_global(), and use
>     resctrl_kmode::cpu_mask instead of rdtgroup::kmode_cpu_mask.
>   - Patch 14: New patch. Split the kexec reset of
>     MSR_AMD64_PQR_PLZA_ASSOC out of the hotplug patch as requested in
>     review.
>   - Patch 15: Deactivate the mode through rdtgroup_backs_kmode_global()
>     and reset all online CPUs. Restore the default inherit_user state and
>     document the removal behavior.
>   - Patch 16: Significant rework, may need at least one more revision.
>     Omitted parameters keep their active values. Represent an unsupported
>     feature with a NULL pointer. Parse group=3D with str_has_prefix() and
>     the other parameters with strsep() and strim(). Apply the shareable
>     mode requirement only when ctrl=3Dassign. Report a configuration with
>     neither ctrl=3D nor mon=3D assigned with a message that names the
>     requirement. Reactivate without deactivating first when the backing
>     group is unchanged, and return early when the configuration is
>     unchanged. Return -EOPNOTSUPP when the requested kernel mode is not
>     available.
>   - Patch 17: Reword the reason for rejecting mode changes so it does not
>     depend on the shareable mode requirement, and apply the checks only
>     when global_enable_per_cpu is active.
>   - Patch 18: Rename the helper to rdtgroup_kmode_global_files_show() and
>     explain in the changelog why the files are specific to
>     global_enable_per_cpu and why they are created hidden.
>   - Patch 19: Use resctrl_kmode.cpu_mask and
>     rdtgroup_backs_kmode_global(), and fix the kernel-doc.
>   - Patch 20: Add an example that moves the mode to a monitor group with
>     ctrl=3D omitted, an example of a rejected configuration, and describe
>     the default values listed while inherit_user is active.
>
> v7:
>   - Used "CLOSID and/or RMID association" throughout the series because
>     feature operates on the MSR_IA32_PQR_PLZA_ASSOC association register.
>     The association concept is already known in the resctrl subsystem.
>     Please let me know if you see a better alternative.
>   - Rebase onto tip/master c6279551a44c ("Merge branch into tip/master:
>     'x86/sev'").
>   - Document last_cmd_status in a new "Top level files" section of the
>     info directory, before kernel_mode.
>   - info/kernel_mode includes the monitor component of group=3D only when
>     mon=3Dassign. A CTRL_MON group then reads as <CTRL_MON>//. When
>     mon=3Dinherit, or monitoring is unsupported, it reads as <CTRL_MON>/.
>   - An omitted ctrl=3D, mon=3D, or group=3D selects the defaults (assign
>     where the platform supports it, and the default CTRL_MON group).
>     A partial write restores the omitted fields and programs every
>     online CPU.
>   - Reject ctrl=3Dinherit together with mon=3Dinherit. With both enables
>     clear, CPL0 keeps the user task's IDs, which is inherit_user.
>   - group=3D is the last parameter, so a group name may contain ';'.
>   - Drop resctrl_kmode_switch(). Deactivation restores inherit_user
>     and the default ctrl and mon values.
>   - Move kmode_cpus visibility to after activation and deactivation,
>     and move the mode-change and reparent checks to after the
>     kernel_mode write interface.
>   - Clear MSR_IA32_PQR_PLZA_ASSOC from clear_closid_rmid() so a kexec
>     boot does not keep a previous kernel's PLZA state.
>
> v6:
>   - Addressed all the comments as discussed in v5. Anything missing
>     is not intentional. Please feel free to comment on any mistake.
>   - Rename assign_global_enable_per_cpu to global_enable_per_cpu and
>     describe the interface as a kernel mode rather than a policy.
>   - Flatten kernel mode state into resctrl_kmode. The arch hook is
>     resctrl_arch_configure_kmode_global().
>   - An omitted ctrl=3D, mon=3D, or group=3D keeps the value shown by read=
ing
>     info/kernel_mode. inherit_user takes no parameters.
>     ctrl=3Dinherit;mon=3Dinherit remains global_enable_per_cpu.
>   - Selecting a new global_enable_per_cpu association sets that group's
>     kmode_cpus to every online CPU. A CPU that comes online later joins
>     the association even if user space had removed it from the mask.
>   - kmode_cpus files are created hidden and shown only while the group
>     backs the active association.
>   - A monitor group requires mon=3Dassign. Removing a control group
>     detaches a child that backs the association before the parent's
>     CLOSID is freed.
>   - Reject a mode change when the group or one of its monitor groups
>     backs the association.
>   - Split kmode_cpus visibility and the mode-change rejection into
>     their own patches.
>   - Use the parsing similar to ctrlmondata.c:parse_line(),
>     ctrlmondata.c:resctrl_io_alloc_parse_line(),
>     monitor.c:resctrl_parse_mbm_assignment().
>   - Re-wrote the changelog as a feature and not as a bug-fix.
>   - Remove implementation details in function headers.
>
> v5:
>   - Collapse the two v4 global-assign modes into a single
>     assign_global_enable_per_cpu policy with ctrl=3D and mon=3D options.
>   - Use "association" terminology consistently in code, errors, and
>     documentation.
>   - Register assign_global_enable_per_cpu once during x86 resource
>     discovery when PLZA is available.
>   - Reject mon=3Dinherit when group=3D selects a monitor group.
>   - Split hidden-file support, deactivation-on-teardown, and PLZA mode
>     registration into separate patches for easier review.
>   - Fix msr_pqr_plza_assoc truncation on 32-bit systems by using u64.
>   - Refresh documentation and add a readable end-to-end example walkthrou=
gh.
>   - Block pseudo-lock setup on kernel-mode-associated groups.
>   - Reject mode changes and rename while a group backs the active
>     association.
>
> v4:
>   - Reorder and split the series into 15 patches: separate read-only
>     info/kernel_mode display from the write path; add hotplug support
>     when a CPU comes online; add an end-to-end documentation/examples
>     patch.
>   - Introduced resctrl_set_kmode_support() so architecture code can
>     register supported kernel-mode policies during resctrl initialization=
.
>   - info/kernel_mode write: validate group type; run fail paths before
>     tearing down the active association so errors retain the old state.
>   - kmode_cpus / kmode_cpus_list: writable with incremental enable/disabl=
e
>     deltas; empty masks allowed; offline CPUs rejected.
>   - Hotplug: newly online CPUs are added to the associated group's
>     kmode_cpu_mask and programmed when assign_global_enable_per_cpu is
>     active.
>
> v3:
>   - Generalise the layer beyond AMD: rename "PLZA mode" to "kernel mode"
>     (kmode) in code, sysfs, and Documentation.
>   - Reset the association when the associated rdtgroup is removed,
>     instead of leaving stale state.
>
> v2:
>   - Similar to RFC with a new proposal; interface names were not final.
>   - Separated Global Bandwidth Enforcement (GLBE) from PLZA; this series
>     only adds PLZA support.
>   - Used "kmode" instead of "PLZA" in the generic layer.
>
> Previous versions:
> v7: https://lore.kernel.org/lkml/cover.1794437052.git.babu.moger@amd.com/
> v6: https://lore.kernel.org/lkml/cover.1790867441.git.babu.moger@amd.com/
> v5: https://lore.kernel.org/lkml/cover.1787772750.git.babu.moger@amd.com/
> v4: https://lore.kernel.org/lkml/cover.1783461016.git.babu.moger@amd.com/
> v3: https://lore.kernel.org/lkml/cover.1777591496.git.babu.moger@amd.com/
> v2: https://lore.kernel.org/lkml/cover.1773347820.git.babu.moger@amd.com/
> v1: https://lore.kernel.org/lkml/cover.1769029977.git.babu.moger@amd.com/
>
>
> Babu Moger (20):
>   x86/cpufeatures: Support Privilege Level Zero Association (PLZA)
>   x86/resctrl: Add PLZA support to command-line options
>   x86/resctrl: Add PLZA MSR definition and field layout
>   fs/resctrl: Introduce kernel mode enum
>   arm,x86,fs/resctrl: Introduce arch hook to program global per-CPU
>     kernel mode
>   fs/resctrl: Introduce data structures for kernel mode configuration
>   fs/resctrl: Introduce resctrl_set_kmode_support() to register
>     supported modes
>   x86/resctrl: Register RESCTRL_GLOBAL_ENABLE_PER_CPU when PLZA is
>     available
>   fs/resctrl: Rearrange top-level files in info directory
>   fs/resctrl: Add interface to display kernel mode status
>   fs/resctrl: Add support for hidden resource group files
>   fs/resctrl: Introduce kmode_cpus/kmode_cpus_list per rdtgroup
>   fs/resctrl: Add CPU hotplug support for kernel mode
>   x86/resctrl: Reset kernel mode configuration when a CPU comes online
>   fs/resctrl: Deactivate kernel mode when the backing group is removed
>   fs/resctrl: Extend info/kernel_mode to configure the kernel mode
>   fs/resctrl: Reject mode changes for groups backing kernel mode
>   fs/resctrl: Control visibility of global_enable_per_cpu group files
>   fs/resctrl: Allow userspace to write kmode_cpus/kmode_cpus_list
>   fs/resctrl: Add kernel mode documentation and examples
>
>  .../admin-guide/kernel-parameters.txt         |   2 +-
>  Documentation/filesystems/resctrl.rst         | 281 ++++++-
>  arch/x86/include/asm/cpufeatures.h            |   1 +
>  arch/x86/include/asm/msr-index.h              |   1 +
>  arch/x86/kernel/cpu/resctrl/core.c            |   9 +
>  arch/x86/kernel/cpu/resctrl/ctrlmondata.c     |  38 +
>  arch/x86/kernel/cpu/resctrl/internal.h        |  49 ++
>  arch/x86/kernel/cpu/scattered.c               |   1 +
>  drivers/resctrl/mpam_resctrl.c                |   7 +
>  fs/resctrl/internal.h                         |  34 +
>  fs/resctrl/rdtgroup.c                         | 736 ++++++++++++++++++
>  include/linux/resctrl.h                       |  64 ++
>  12 files changed, 1211 insertions(+), 12 deletions(-)
>
> --
> 2.43.0
>
>
