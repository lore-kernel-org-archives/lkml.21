Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797563762;
	b=UxZx0D9W7xlGUamkUmQBe2y/irPH7FbbMTnkDXxtLN73H40y6rsO9tKOECnIoCswcKRL
	 IEs50u/LOygg485LA/JxUBXoYyhybAGAT4gba344G0HjnCgIDbOZwNR73xlBY56BghMDI
	 0S9gOlwm0jkHlqIaGOfrTkpEK+D86JUQDenbiTWzC1DDePB8gXJWeHSiNSmwMiW0homif
	 LGKioEOqkbuCwnV78/jw3KwcLYwmIaYRHZMESOtTEK7orKqcDvorP2utaJfgAzm1ra5C7
	 Jo2sEhG3rXTYugtSK/jP9hul2KxfGosLQiUXc8OtF8jtdwPwGQvJi4DaaeVXqT4YKgg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797563762;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=lfKXi24SZ45oJnEa6pccdLHr/lH8rWaj4xHsIkDK6eQ=;
	b=PTo9i1Ml7R3moTkGwoS5HG7YBrmkehVLufmRf8lCTsImGq4YaTbC/g/1hRMFr/PFdjOt
	 cs9DadYYP5nQbUFHW49TqUhq4xAI87c0HnwvgVXIOi6vcgC1/5NhM19jNrvplUvcaw4x1
	 9f5SR9ibNimq21avn/WWpWbDTIc0BPjpSdE5XvBLz2kpawve2IebOxWVvZx2hTUbYSApc
	 zu5mwy1IOBKyWoGp2K2nVlHM1xeQX/d69fZfBidAFh5rBaLyHUfJYi9ChkD4obn6O5G7k
	 2BUqidktpLEl2cmVNwbeYu4OdJ76wAvizRpS3l+B4GYNdQrUfDYWf77rdcECPEKuDFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Tbal+QqH;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=kS+ZMUSq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EA20606A32C
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:16:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EA20606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Tbal+QqH;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=kS+ZMUSq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797563760;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=lfKXi24SZ45oJnEa6pccdLHr/lH8rWaj4xHsIkDK6eQ=;
	b=Tbal+QqHaOnOPZvf0RMLE1rNVgZYc0lpVHH/R+yIDTzAa8apENRaskyUynFHXQElIzZN3I
	ucGHG9AfX3e/IVDGjt50ZcBbtcmbcS6Isv+hR2js6PpmexiKt8f3B2Wyd2YUsorb5tBGDD
	57a+v8HqLIVp5/P0o8HA786GGFgoRKU=
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com
 [209.85.221.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-3-QDY2TaukNribJtQ3BHRcIg-1; Fri, 18 Dec 2026 03:15:58 +0000
X-MC-Unique: QDY2TaukNribJtQ3BHRcIg-1
X-Mimecast-MFC-AGG-ID: QDY2TaukNribJtQ3BHRcIg_1797563757
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f17d4b7486so430221e0c.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:15:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797563757; cv=none;
        d=google.com; s=arc-20260327;
        b=qSZaid3Dq3a+CTF29jkDBzn5aI+95SNrRawCAB31h2spTWOP/nR+GGonxJlQ0/cdDL
         H8EhO/vcFjq25QbQs0fXv+Ov/FAYJjzXZ9KdnmcBoVpIoR9761IwAK+KbscpA+IFxDJp
         YFl8oCiRiF+Ve1bYZ1COkYqMntF73DBjeIjYeQoQchEDxurbz6qA01q7DyRltDUcDB+k
         5LLIMQScL4Dl8ePK7/t7RcVyFL1RKWIAaB6n3Y8EGPoUHZq8fc7CR2kC8mGn1pYqPjbv
         cX/LCV2wIN4eAf9W7Uv3N4unC+TVdUmAxNvvwpa+ljKq8MaSHtdxc0Qgx+/koOBmUK6k
         beOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=lfKXi24SZ45oJnEa6pccdLHr/lH8rWaj4xHsIkDK6eQ=;
        fh=B4gEpC5HsbhfD2ENlFltM6GQ4Ah2XrYxE2HNd9liXh8=;
        b=ox1PDQaYNquzbApMFNZJVzhtvUBEX3ODEkQi1zklKxVVF0dqYI/oiRSqBapZi6p7N8
         yiGCH95sEYLCPif9j+2x2Xy1+QAzRqvfMr1PyOF5lQln/hrv2fKlRkOURmcdKW0hIAWf
         R1kKsZ/rsrgz0QbpNLPQjuWfsefUT270W0Ub0QLJ1FltxISA1W33z5KICyClYHdpzTPT
         mHIIwJI9SDJ3ApkQJ5TCkVdMxB6ZDIxql5gt2uEb0akTrbfi4oF/uIpsjEgrclG1W1i2
         c+Ckt1hIRVD6BeA0FBcTqrV/ecGQ3PnNOIXYbEv9I2i9GZ38hGEX1hQH1SNFgoGWpIUP
         kCXA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797563757; x=1798168557; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lfKXi24SZ45oJnEa6pccdLHr/lH8rWaj4xHsIkDK6eQ=;
        b=kS+ZMUSqz+NbrSV7vIocMOmipwdXMoLGjGjQvQcwiuvuyaoivMRaVQbkbbYPZiji7H
         rYDUpwg1AFWc65gU89HBBvbH5nVMmfLvbA1j1RbXqZ8SIgLBNYLkjqDIN/dYbmwaGOvs
         eEdbv+uY4AS2Evcnol/FV9h6f+mB+V4gwi4Wk2voDsEe41+g0sM44ArV8FwM6KkQSuiC
         a7pJZsOGdwMYuWtbIodYBJp+qfBuoNwLphoHL+uVxiwauyQM45pbsYnXpyfueuAzcBxc
         ml+vuxFp2RIDF40vUdWS5QWdH1J9fEomjy+xy5P4X0hP/KTFRGT1GZmI0LnEuaftuVEh
         1R+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797563757; x=1798168557;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lfKXi24SZ45oJnEa6pccdLHr/lH8rWaj4xHsIkDK6eQ=;
        b=Bjm2XcWZIReQgAAKGzX+1uczhYIA5VzvptoozGL8Q9enm+k2+cEn+5r6riTVqWsCQn
         6GMdnpl8tCcFavmW22VuLwjN06hUfaiKmGARYtR45JV8bJA+U43SVRyqyLDmMqP2+bGp
         WnQbYIjb0T6OYtroECYK5/qBTcgYb8kZ4GvXuOUguiXpCKsAT0U79ZlB37PTWHgdF9Cl
         5sSI5EL0+RQD3iIWgWswwhctkG/l9bxJJt+bicQGCPiX+VIURn6fo5LOAlKBEORDBFce
         CPX58Z+d1x3E/WvpY4r+Hm5E8uuEEPu2zp2Qf1h5WCwTfKVYYsmJe4Jni0Tt2nU6zImu
         UgUw==
X-Forwarded-Encrypted: i=1; AL+hErEqx8j9AsTzHvpFvEG3XNQK9tZUYnfQPnSzrzxlQclJODinHGN4QMOmc5hM9OLnSBMAPU3IOg/co8DvE3E=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+2MAYI+kKFW0I+PfNkI97LmEAaSnWzdqLoIbMG0SECdsci2Ki
	E7ajO0JHGEwFfPRPwM3fyqSjqVf0w7OM2nXMkOTpWrAiGlvBZa9jyqesvNPVX5H5ROl+6ETpE7I
	FL0zxtjKLEUX14J4RteB7wz9GhNPc8abh5FjUuzOPHkXffLQj1i2gdoX4Wjnz6iF9mIgt01ulAf
	IUyQP/no+ANsYnWhrMeQzbAmXN332D8bMCsI5I26h9
X-Gm-Gg: AZFdTZcJLSHDb/DUAmPjMaiFS395sM4rPollyQMc9Yoi2foSTAnEX84kENSV79feBF3
	1I5JSBHa5pZfpFL+MmX0p15VmB0aU7SfBFUe4CGx6vnY/gJ4DWy6+CKOEKcN4FRVbiRWdLGZeH2
	HUFCZX17IXMkbV9XI5HnHOy7jqdxee+ZLL9GSjRi+maEuhBxVuJ2gf6tdg+gYd7dGRV04=
X-Received: by 2002:a05:6122:616b:b0:5f0:4596:8a1e with SMTP id 71dfb90a1353d-5f1bfb641cbmr2017585e0c.8.1797563757381;
        Thu, 17 Dec 2026 19:15:57 -0800 (PST)
X-Received: by 2002:a05:6122:616b:b0:5f0:4596:8a1e with SMTP id
 71dfb90a1353d-5f1bfb641cbmr2017567e0c.8.1797563756838; Thu, 17 Dec 2026
 19:15:56 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214104354.200832-1-sshegde@linux.ibm.com>
In-Reply-To: <20261214104354.200832-1-sshegde@linux.ibm.com>
From: Jirka Hladky <jhladky@redhat.com>
Date: Fri, 18 Dec 2026 04:15:44 +0100
X-Gm-Features: Aa3M54oc_sduykoHz8oklvo1rYrETs3A85O-M_5mRZaXiF5hEu3tE-sYl39WLYE
Message-ID: <CAE4VaGD_J1Dqkg-Z4B7mko1yB9GsPmSN+GemKxvOHPwmNBqfmA@mail.gmail.com>
Subject: Re: [PATCH v4 0/9] cacheinfo, powerpc, sched: Move powerpc to generic cacheinfo
To: Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: maddy@linux.ibm.com, linuxppc-dev@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org, gregkh@linuxfoundation.org, rafael@kernel.org, 
	dakr@kernel.org, johan@kernel.org, driver-core@lists.linux.dev, 
	mingo@kernel.org, peterz@infradead.org, tglx@kernel.org, 
	sudeep.holla@kernel.org, christophe.leroy@csgroup.eu, kprateek.nayak@amd.com, 
	srikar@linux.ibm.com, tim.c.chen@linux.intel.com, yu.c.chen@intel.com, 
	ritesh.list@gmail.com, blum@kernel.org, mattst88@gmail.com, 
	venkat88@linux.ibm.com, samir@linux.ibm.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Shrikanth,

On Mon, Dec 14, 2026 at 11:44=E2=80=AFAM Shrikanth Hegde <sshegde@linux.ibm=
.com> wrote:
>
> tl;dr
>
> llc_bytes is used by cache aware scheduling for llc aggregation
> decision. It derives that using cacheinfo framework. Since powerpc
> had custom sysfs implementation, it was filling llc_bytes as 0.
> This effort is moving powerpc towards the generic cacheinfo.
>
> Sudeep, drivers/base/* maintainers,
> can the changes to drivers/base/cacheinfo.c go via powerpc tree? or
> should I split it up? (which may be confusing without context)
>
> Thomas, Peter,
> A new entry CPUHP_AP_POWERPC_OF_NODE_ONLINE is added to hotplug state to
> setup the of_node referrence at the correct place. i.e part of PATCH 7
> It is for powerpc only. can it go via powerpc tree?
>
> Peter, Ingo,
> There is removal of powerpc comment in sched/topology.c.
> i.e PATCH 9. Can that change go via powerpc tree? or should I send it
> out later separately?
>
>
> I have identified three independent patches around during review or
> while going through sashiko's finding. I will send out those patches
> separately.
> 1. sched_ext's deriving llc mask is wrong. It should use llc_mask
>    instead as it is more accurate information.
> 2. __store_smt_control file doesn't check cpu_hotplug_disabled. Based on
>    what is expected from cpu_hotplug_disabled, it ideally should.
> 3. powerpc method of finding present CPUs for DLPAR Add/Remove is ineffic=
ient.
>    It has cost of O(num_present_cpus * nr_smt_threads), instead it could
>    be O(num_present_cpus + nr_smt_threads) by finding the first cpu.
>    After finding the first cpu, it is always going to range of
>    [first_cpu, first_cpu+nr_smt_threads-1]
>
>
> Detailed cover-letter:
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> Context:
> =3D=3D=3D=3D=3D=3D=3D=3D
>
> This is another attempt to move PowerPC to the generic cacheinfo
> framework and is a spiritual successor to the earlier work from Sudeep
> Holla [1].
>
> The current motivation comes from enabling Cache Aware Scheduling on
> PowerPC with the llc_override kernel parameter [2]. The scheduler obtains
> the effective LLC capacity through get_effective_llc_bytes(), which uses
> generic cacheinfo. Since PowerPC maintains a separate cacheinfo
> implementation and does not populate struct cpu_cacheinfo, llc_bytes is
> zero and the byte-capacity check effectively disables cache-aware
> placement once a process has a visible memory footprint.
>
> Rather than adding an architecture-specific fallback for the physical
> LLC size and sharing information, this series moves PowerPC to generic
> cacheinfo. This also removes the separate PowerPC implementation of the
> cache sysfs interface.
>
> The series has been tested on dedicated and shared Power11 LPARs and
> PowerNV (Power9). The existing cache sysfs hierarchy and values are
> preserved on the tested systems.
>
> Challenges:
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> 1. A PowerPC firmware cache node does not always identify one physical
>    cache instance. On Power11, one firmware CPU node can represent eight
>    threads, while ibm,thread-groups divides those threads into two SMT4
>    cache-sharing groups.
>
> 2. PowerPC device trees commonly describe unified caches using d-cache-*
>    properties instead of the generic cache-* properties. Some older
>    PowerPC device trees also describe unified caches using cache-size
>    without an explicit cache-unified property.
>
> 3. Generic OF cacheinfo currently has limitations with split caches at
>    L2 or higher levels.
>
> 4. Generic cacheinfo normally retains per-CPU cache leaves across CPU
>    offline and online operations. This is suitable for ordinary hotplug,
>    but not when pSeries LPM replaces the firmware cache topology or DLPAR
>    detaches CPU and cache nodes.
>
> 5. Generic cacheinfo runs at CPUHP_AP_BASE_CACHEINFO_ONLINE, before the
>    existing PowerPC dynamic CPUHP callback associates cpu_dev->of_node.
>    For DLPAR-added CPUs, this causes generic cache discovery to fail
>    because the CPU device's of_node is not yet populated.
>
> Solutions:
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> 1. Allow architectures to provide cache IDs derived from physical
>    cache-sharing topology. PowerPC uses the thread-group masks to
>    distinguish hardware cache instances represented by the same
>    firmware cache node.
>
> 2. Extend generic cacheinfo to read d-cache-* properties for unified
>    caches while retaining CACHE_TYPE_UNIFIED. Also recognize the older
>    cache-size convention when identifying unified cache leaves.
>
> 3. Add helpers to invalidate retained per-CPU cacheinfo and to tear
>    down and rebuild the complete cacheinfo hierarchy when firmware
>    topology changes.
>
>    During LPM, the existing CPU hotplug read lock is retained across
>    cacheinfo teardown, device-tree update and rebuild. This prevents
>    CPU online/offline operations which accesses the cacheinfo leaves.
>
>    During DLPAR removal, retained cacheinfo is invalidated after CPU
>    hotplug teardown and before the corresponding firmware nodes are
>    detached.
>
> 4. Add an explicit PowerPC CPUHP state immediately before
>    CPUHP_AP_BASE_CACHEINFO_ONLINE. The resulting ordering is:
>
>        PowerPC associates cpu_dev->of_node
>        Generic cacheinfo initializes the cache hierarchy
>        PowerPC creates the remaining CPU sysfs attributes
>
>    CPU offline runs these callbacks in reverse order, ensuring that
>    generic cacheinfo is removed before PowerPC releases the OF-node
>    reference.
>
>
> Testing:
> =3D=3D=3D=3D=3D=3D=3D=3D
>
> The series was tested on dedicated and shared Power11 LPARs and
> PowerNV (Power9). The existing cache sysfs hierarchy and values are
> preserved. Generic cacheinfo additionally exposes id and uevent.
>
>   - Normal boot on dedicated LPARs                 - Success
>   - Normal boot on shared LPARs                    - Success
>   - Normal boot with lockdep on dedicated LPAR     - Success
>   - CPU hotplug (dedicated and shared LPARs)       - Success
>   - CPU hotplug with lockdep                       - Success
>   - LPM cacheinfo teardown and rebuild             - Success *
>   - DLPAR CPU remove and add                       - Success
>   - DLPAR CPU remove and add with lockdep          - Success
>   - DLPAR add of CPUs not present at boot          - Success
>   - DLPAR reuse of CPU IDs from another NUMA node  - Success **
>   - Normal boot on PowerNV                         - Success **
>   - CPU hotplug on PowerNV                         - Success **
>
> ** verified in v2.
> *  verified in v3.
> (Given the code changes, I expect v4 to hold good in above cases)
>
> Validation script:
> https://lore.kernel.org/all/d76a72b5-e489-47fe-81bd-a3bf5935c209@linux.ib=
m.com/
>
> The script compares:
>   - Cache hierarchy and attribute values
>   - Online, offline, possible and present CPU masks
>   - lscpu topology, excluding the newly exposed cache ID
>
>
> Limitations:
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> 1. sched_ext enablement is the only user which could access info_list of
>    cacheleaves outside of hotplug handlers. It is unlikely that any
>    admin will do that during LPM window, but it is very rare race.
>    sched_ext should instead use existing llc_mask. patch will be sent
>    out separately for it.
>
> 2. Generic cacheinfo can fail CPU online when cache hierarchy discovery
>    fails. The previous PowerPC implementation did not propagate such
>    failures, so this is a change in behavior.
>
> 3. Full cacheinfo teardown and rebuild reuse the per-CPU hotplug callback=
s,
>    which repeatedly update PCP state and scheduler LLC capacity.
>    These intermediate updates are redundant and may increase LPM time
>    on large systems. Batching them can be considered if needed.
>
> 4. PowerPC releases CPU device OF-node references during CPU
>    hotplug without synchronizing against lockless dev->of_node readers.
>    This is a pre-existing issue. The DLPAR cleanup added here follows
>    the existing lifecycle. The broader reference-lifetime issue is
>    left for a separate fix.
>
> Future scope:
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> 1. Moving PowerPC to generic cacheinfo provides the physical LLC size
>    and sharing information required by get_effective_llc_bytes().
>
>    The llc_override series [2] will use this information to scale the
>    physical cache capacity to MC or package scope. The information is
>    also used by the page allocator.
>
> 2. Investigate remaining cacheinfo failure-recovery cases if they are
>    observed in practice.
>
>
> If the generic cacheinfo conversion is considered too intrusive due to
> the required extensions, an architecture-specific LLC information hook
> remains an alternative.
>
> Please test this series on other PowerPC platforms, particularly those
> with different device-tree cache descriptions.
>
> Patches and changelogs were initially written by LLM under my guidance
> and I have gone through all the changes and ensured it is correct as
> per my understanding. I take the ownership for the patches.
> I have kept the tag still. I know it isn't mandated anymore.
>
> References:
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> [1] https://lore.kernel.org/all/1424715500-21725-1-git-send-email-sudeep.=
holla@arm.com/#t
> [2] https://lore.kernel.org/all/20261123124730.1466978-1-sshegde@linux.ib=
m.com/#t
>
>
> v3->v4:
> - fallback to using cpus_read_lock across LPM. This simplifies
>   the locking order and race cases there.
> - Query the index once to avoid repeating device tree qeury (PATCH 3)
>   (new)
> - Add support for higher level split cache. (PATCH 4) (new) (Given the
>   severity of the report, I added it before any users of powermac could
>   report and also change seemed straighforward)
> - Keep rebuild best effort instead of any rollback.
> - Remove any stale of_node reference of an offline CPU (PATCH 6) (new)
> - Simplify register_cpu_of_node logic now that stale reference concern
>   is addressed already.
>
> v2->v3:
> - Don't take the write lock across device tree update since it
>   can run potentially for a long time.
> - Also use cache-size for calculating unified leaves (sashiko)
> - stale dev->of_node for CPU never onlined and potentially DLPAR
>   removed/added with different FW node.
>   Check and update the of_node reference on before online (sashiko)
> - Use of_cpu_device_node_get instead of of_get_cpu_node since the
>   new hotplug state always sets it before cache_info hotplug handler.
>
> v2: https://lore.kernel.org/all/20261127152242.306333-1-sshegde@linux.ibm=
.com/
> v3: https://lore.kernel.org/all/20261209141544.388107-1-sshegde@linux.ibm=
.com/
>
>
> Shrikanth Hegde (9):
>   cacheinfo: Allow architectures to provide custom cache IDs
>   cacheinfo: Support unified caches described by d-cache properties
>   cacheinfo: Get index once while setting the cache properties
>   cacheinfo: Support higher level split caches
>   cacheinfo: Add firmware topology replacement helpers
>   powerpc/dlpar: Clear any firmware node info of an offline CPU
>   powerpc: Set CPU device OF node before generic cacheinfo setup
>   powerpc/cacheinfo: Move to generic cacheinfo
>   sched/topology: Remove stale comment around llc_bytes on powerpc
>
>  arch/powerpc/kernel/cacheinfo.c              | 993 ++-----------------
>  arch/powerpc/kernel/cacheinfo.h              |  13 -
>  arch/powerpc/kernel/sysfs.c                  |  46 +-
>  arch/powerpc/platforms/pseries/hotplug-cpu.c |  50 +
>  arch/powerpc/platforms/pseries/mobility.c    |  10 +-
>  drivers/base/cacheinfo.c                     | 189 +++-
>  include/linux/cacheinfo.h                    |   4 +
>  include/linux/cpuhotplug.h                   |   1 +
>  kernel/sched/topology.c                      |  11 +-
>  9 files changed, 353 insertions(+), 964 deletions(-)
>  delete mode 100644 arch/powerpc/kernel/cacheinfo.h
>
> --
> 2.52.0
>

Tested on an IC922 (2x POWER9, PowerNV, SMT4, 160 CPUs), backported
onto a RHEL 9 kernel together with Chen Yu's footprint series.
Patch 1 needed adapting there because that kernel has no
cache_of_set_id(), so the id path was not exercised.

Cache sizes and sharing in sysfs match the stock kernel (L1 32K per
core, L2 512K and L3 10 MiB per core pair), there are no cacheinfo
warnings in dmesg, and llc_bytes is now 10 MiB. Cache-aware
scheduling then behaves as designed: memory-heavy NAS MG is kept out
of aggregation, and small multi-threaded processes are aggregated.
The stress-ng sem side effect is discussed in the footprint thread
and predates this series.

On your patch 4 question: L2 and L3 are both unified here, so no
split caches on POWER9 PowerNV either.

One small sysfs difference: besides the new uevent files, L2 and L3
now show ways_of_associativity =3D 0, where the old code did not create
the file. The generic code treats 0 as fully associative, which these
caches are not.

Tested-by: Jirka Hladky <jhladky@redhat.com>

Thanks,
Jirka Hladky
Red Hat
