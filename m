Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797867744;
	b=Uuk9tPF8bkQq9y0yQF1x2uIBMu5v9V9xjdrnh69JpGysezxtQqFfcvA4hxMjGJqWfPY2
	 i34qx3TH8utZJUsnx/ZgrYCf9ZTeVd7tZTYdZYol5FR7BfyFAusV2HGdYfAzGoPxbvFUs
	 cLAjAhZlBA1wTnxH2lDRi4ok7vqV4ZZSKwPP69Gx7Io85fiIEgawe8JLAJEhy9Acmz1kV
	 qSeDxhtw3v3TWM0gNZWFqLvcrv4Zp5BAWgsTGfo5QBIEcNQ3NmRu2LNkDUAhmOmC4zFfl
	 K9fMrMdTfvS04joWrP4ybKHZnwrv/f7QVmwP6MC/HVUMm4wJ/ku1DXxKGbDjpMmsVDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797867744;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=Ny/O8zM8s9dVFXxRKMXpp/0D+wUQXeiD6Sh8zdB62bo=;
	b=2XtIR0IMXC6HgGnomNN6zVo3rUhqY5gYFPObMLUW+A3AMdFvt017Zco2qD0sWCN9hSVJ
	 rcoOUt3fbjUIhsfWwDbdufJ7rATQVCgEoxzBgfxo+r9JNjw3/6by3rdrtPUpGm7gDOmia
	 NXz9NHbPvud80Q6HiYD9b+3vGpart5WtB0e2K9ADnFbvRrgE3QuHQ8H1qFGrg8AEfAqCB
	 9RLV6yzu4dRp77A4VordbEIXW34uY1ntHbP1+qky+Z24K6jDWj7BE34tSp60Bq/TymXrm
	 L0XUv3pK4FqKFuwPHThsMbwNhVq8fEmT88D38MzB2g4bVrZelqPe88LVuZZWuW/o+Lg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gxVR+6Cv;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=CRTjqqMW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A618F606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 15:42:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A618F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gxVR+6Cv;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=CRTjqqMW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797867742;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Ny/O8zM8s9dVFXxRKMXpp/0D+wUQXeiD6Sh8zdB62bo=;
	b=gxVR+6CvlFqIphnA2k4/2b/Ebvygos6yx6aYwraQrvfUXNS9iZSlvQ5C6nQUavQrJANSFF
	P/MAlFsK17f2pQUp/mYrT3q4nmZw4NbUyYKYsQ2IL8aj24RexxxgrbFk+IVw4nOv0mY97n
	xWvk9nuCFAclAU1s9RFExw5zo5qRaAQ=
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com
 [209.85.221.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-483-3BZ_xWTsO7KUEjoeBfnDNQ-1; Mon, 21 Dec 2026 15:42:19 +0000
X-MC-Unique: 3BZ_xWTsO7KUEjoeBfnDNQ-1
X-Mimecast-MFC-AGG-ID: 3BZ_xWTsO7KUEjoeBfnDNQ_1797867738
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5e93fab204bso4892205e0c.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:42:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797867738; cv=none;
        d=google.com; s=arc-20260327;
        b=odQkQrfiIU40fOZ7sDmEsaShVaGUx64WVk0ADk8aBsl5/eX5MclU6ifvfqn4QHWsUE
         s/4AAR4TqFkFUBWfmrfVRYblZ9SARaOMcO6TAQp8uPXK1Pm7pa4Y0b4Wj10bFwJUcQVf
         kv7uYx07Piuynx+TP3YklwvSlLeqXO3U2VRvtEBvkYSLUJrsZCZzBxHxRJtpM9S+0SAA
         UZbpSsPsFHtoelUtv33VlerOM0C5yPGq2KVhlJhHm6jO4cwI8X6xTFzIA6e6HvRkCIDG
         eMNyUvKnfKVH1tOXVOXDAJBX0XJB9Z3hg0e7E/ndakBuZKRg0pPsZt5DfoS6Kjd4BH0z
         QO5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Ny/O8zM8s9dVFXxRKMXpp/0D+wUQXeiD6Sh8zdB62bo=;
        fh=BiKGuR2wS+WpJVGOeVFK89N8QG8XT99koo8dg3WJ5wQ=;
        b=R6Me6jbbvhLJ1jjfIMGZGEw8uXPSqdfO5/YnTwhdSvLC4pILowI1iOYaTaESd0JYuN
         pPAawlI/nK1v6HiG4Cjg6vyWILtKns3ryPKqMoR2ZnZ7FyV9xfHZa2VUTjWYVIwR0rvg
         svzsy81L0mhxRhydcYLa5ysjGRLm5X7u9LCLeq2AmnuqsQX+AmEvA5ltQCe8DJfsEUDB
         5f1z2RYIEEckftOBXAO8tsu77crCZizmOto3aNFZePwP6rQujifNZjnMizU4sf/is/TV
         cYPfiCX92NmhbkOFKNUu2tOVzgmIrtPs+l5BTrojEtpx5V3+pNTHY9xzjkFpRu0K6/q1
         Dcsw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797867738; x=1798472538; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ny/O8zM8s9dVFXxRKMXpp/0D+wUQXeiD6Sh8zdB62bo=;
        b=CRTjqqMW9Ju1is+wFhASC+c+l35WpTjsdO95wdz8X8zaTIxW2EkSoIcSedRAherFPZ
         vz0DLEleRoQaKdmge7VqNxksfShz73kbZmAZW88DXAOBCfKyujiG/NiUEJ2pqMyxcuj3
         z/rOD85dSaYiBpq3hS38VTvoWWaxLq01mkpxIEB7wvKrzgHZ4sGqZsbkhPBZVYkt3B0g
         EZ+7jmih2OiFDax3ZZjbk8AoTN20IbGj2gA6oMOfDxfji/ySPLZGe1JFJv2KZ+KI8fMx
         fZQFN/W0/KWft5wP3eg25Cltzo0UhNBP8VGOlxkq5D2LMT2662g+YTPhtKUzqFIyjhBn
         YAeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797867738; x=1798472538;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ny/O8zM8s9dVFXxRKMXpp/0D+wUQXeiD6Sh8zdB62bo=;
        b=nd4Nin2qRw2Db7UMnUlpOrkGwuQa5fsJqapDXlTz9vfW4LQEw141F2+zl0bm366Cgo
         4WuR75DpZ2WDjLyd9WcWVJyCWYjDXOMmdLtkuCL4JOEzF4O4OJxiVS0GcklLFAICp9t0
         ym/g4oUQ4g9RQthfn38RAKbc2rWMAg56loOxZtTCeFeeGl99yUMsBZKhqzStqQZvCU02
         vDjgWFFwA1WJSWnjU304KUkaRDKYrFWcgpbZRit4mga1feXht+ZRv9NSiB7i4IMTzFnO
         wDko6XeFv+Tc/2QLi8R0p7cA5EuAO+Cw58YRKz6TGqtHZKgMz9KQhTntv7frNHtdJkmo
         KfyQ==
X-Forwarded-Encrypted: i=1; AL+hErE92O82cveYQcyBRB8Pc9yYBHsKKwoX2s0m3hKyd29d0aO22KoT1zTrppsdjy1ucY5AK9CuqV6E8ZgITe4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHaFXRI8v4WC+nopD4EdtnBgT7X61FDsPU9gsezy8QJBTjMAl1Q
	VN8pEoUSsQU+/YCxfR04wmbqZJdoDAVkegW+2vu0dvuFcqPCAlEDVB8Cv+yl9L5a+3KYwah7iMh
	u8T8rU4EDinZZYa+Xr+TMFDL4vJgnD+OSO15Vj/AC0AexCnBirNvYeCIaGMHGvhypyjRM4h4G1n
	y4UibBLejqggH8MEuZdLFbE2HXyjpHgFbeSIDGcjwO
X-Gm-Gg: AZFdTZc4rV57VCWZbq9oxc/AUC2BsVUo7rz9zram3CfErB+STPNPl9HkrPoapvfOwvI
	aWWyR0fRPYQGWBOR7bkCOGKQrpS3024aNM75Wh4SPGh2jlQUM+hoYtJ+wDnPhDdOExN/c6p/uBt
	h5YLe2JioftSK0mcX6J+LyDgq3jaukIAARqvrP743XmA11dudIMfp537lmZf9Yo/XqeTI=
X-Received: by 2002:a05:6122:c9a:b0:5f0:4e7b:1d40 with SMTP id 71dfb90a1353d-5f1d89395d2mr2600615e0c.8.1797867738238;
        Mon, 21 Dec 2026 07:42:18 -0800 (PST)
X-Received: by 2002:a05:6122:c9a:b0:5f0:4e7b:1d40 with SMTP id
 71dfb90a1353d-5f1d89395d2mr2600595e0c.8.1797867737637; Mon, 21 Dec 2026
 07:42:17 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1775065312.git.tim.c.chen@linux.intel.com>
 <339bb2636c7306e17540268a9295a8e673b92804.1775065312.git.tim.c.chen@linux.intel.com>
 <20260409124642.GC3126523@noisy.programming.kicks-ass.net>
 <a2d7e7b2-5a4c-48bc-b567-61e3cbd17786@intel.com> <20260410092057.GG3126523@noisy.programming.kicks-ass.net>
 <CAE4VaGAZavgRWDf=ukaj_EJvOO52hTpAYKPe1JEtUE3E2q0y0w@mail.gmail.com>
 <ayHxcSaHvbidlrj8@aerith> <ayTg3TEJpdnHFrcg@chenyu-dev> <ayjIQHlB6HMrSlrT@aerith>
In-Reply-To: <ayjIQHlB6HMrSlrT@aerith>
From: Jirka Hladky <jhladky@redhat.com>
Date: Mon, 21 Dec 2026 16:42:05 +0100
X-Gm-Features: Aa3M54pecdHmPm844LsgNM0T7K1hpY1jxPysFoWjzELcqKIUz3QVHEkYGryB1qc
Message-ID: <CAE4VaGDeLEDkU7Mvc=kTCi3PaJ1p2UnRa-BeXjGu2LN2OprOTw@mail.gmail.com>
Subject: Re: [Patch v4 17/22] sched/cache: Avoid cache-aware scheduling for
 memory-heavy processes
To: Qais Yousef <qyousef@layalina.io>
Cc: Chen Yu <yu.c.chen@intel.com>, Peter Zijlstra <peterz@infradead.org>, 
	Tim Chen <tim.c.chen@linux.intel.com>, Ingo Molnar <mingo@redhat.com>, 
	Steven Rostedt <rostedt@goodmis.org>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>, Shrikanth Hegde <sshegde@linux.ibm.com>, 
	Madadi Vineeth Reddy <vineethr@linux.ibm.com>, Juri Lelli <juri.lelli@redhat.com>, 
	Dietmar Eggemann <dietmar.eggemann@arm.com>, Hillf Danton <hdanton@sina.com>, 
	Joe Mario <jmario@redhat.com>, Jianyong Wu <jianyong.wu@outlook.com>, 
	Yangyu Chen <cyy@cyyself.name>, Tingyin Duan <tingyin.duan@gmail.com>, 
	Vern Hao <vernhao@tencent.com>, Vern Hao <haoxing990@gmail.com>, 
	Adam Li <adamli@os.amperecomputing.com>, Aaron Lu <ziqianlu@bytedance.com>, 
	Josh Don <joshdon@google.com>, Gavin Guo <gavinguo@igalia.com>, 
	Libo Chen <libchen@purestorage.com>, linux-kernel@vger.kernel.org, 
	Philip Auld <pauld@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Qais, Chen Yu,

On Mon, Dec 21, 2026 at 8:17 AM Qais Yousef <qyousef@layalina.io> wrote:
> My major concern is not specific to cache-aware. But what I'm seeing is t=
hat
> scheduler have a lot of embedded policies that ping-pong and without pivo=
ting
> to creating mechanism for users to pick their trade-offs, we'll continue =
to
> make our life difficult and encourage more to pivot to weird ways to get =
things
> done.

From the testing side I see both halves of this. Good defaults are
possible: with Chen Yu's recent fixes, the POWER9 stress-ng sem
regression we reported is down to a few percent in most
configurations [1]. The trade-off underneath stays workload specific,
though: on that machine co-locating two threads gains about 5%, while
two busy threads on one SMT4 core lose about 30%. The kernel can learn
the topology, but not which tasks actually share data.

> Note that I have seen issues where keeping tasks on the same CPU to share=
 L1/L2
> is beneficial - and I'd love to see cache aware work outside of NUMA syst=
ems.

We have such a case on Intel Sierra Forest (Xeon 6780E, 2 sockets).
Each socket has 36 modules of 4 E-cores sharing a 4 MiB L2, and one
108 MiB L3 for the whole socket. For fork-heavy processes whose
children fault in memory shared with the parent, the L2 module is the
boundary that matters, but cache-aware scheduling works at the LLC,
which spans all 36 modules, so it cannot express it. stress-ng
--mmapfork reproduces this, and containerized network functions show
the same pattern:

  children in one L2 module       561 ns per page fault
  spread over the socket          757 ns (+35%), 6.12-based kernel
                                 1310 ns (+134%), 5.14-based kernel

stress-ng --mmapfork goes from 151 to 206 ops/s when the children
share a module. Orchestrators hit the same boundary: kubelet's CPU
manager is being fixed to align CPUs to L2-level cache groups [2].

A mechanism where userspace tags the tasks that share data, together
with the level at which they should stay together, covers both cases:
the sem processes simply stay untagged, and the fork children are
tagged at L2-module level. Chen Yu's point that many deployments need
something that works without any configuration still stands, so I see
the two as complementary: in-kernel heuristics as a conservative
default, and tags for the workloads that know better. Happy to test
such tagging on Sierra Forest and POWER9 once there is kernel plumbing
for it.

[1] https://lore.kernel.org/all/CAE4VaGBb_T+cFEcbYWvsZhK1j8Y=3DP8X1R4r7i1Ex=
YFh8tk19Tg@mail.gmail.com/
[2] https://github.com/kubernetes/kubernetes/pull/144253

Thanks,
Jirka

On Mon, Dec 21, 2026 at 8:17=E2=80=AFAM Qais Yousef <qyousef@layalina.io> w=
rote:
>
> On 12/18/26 15:29, Chen Yu wrote:
>
> > > (focusing on Peter's last reply here)
> > >
> > > So I really don't like the heuristic based approach and think that us=
erspace
> > > must opt-in if they care; and they can already use perf to figure out=
 what
> > > tasks they care about can benefit from tagging to let us know we shou=
ld keep
> > > them within the same LLC (or whatever cache level).
> > >
> >
> > Yes, user-provided hint is useful to make good decisions, and we are wo=
rking
> > on that[4]. That version aims to provide a generic helpers to allow dif=
ferent
> > user space tool(including schedqos) to manipulate the tagging / paramet=
ers tuning.
> >
> > > I got some LLM help to get me through the cookie management in schedq=
os [1].
> > > Paired with my proposal on generic schedqos interface [2] it should b=
e possible
> > > now to do something like below to write a simple config file to descr=
ibe what
> > > tasks within a process (or across processes) should be grouped togeth=
er to stay
> > > within the same LLC. I just didn't do the kernel part which needs a p=
atch on
> > > top of [2]; I gave some ideas in LPC talk on possible methods to desc=
ribe this
> > > [3].
> > >
> > > Tim, Chen, interested in doing the kernel plumbing to see how we can =
delegate
> > > the annotation (hopfully fully) to userspace and relief the kernel fr=
om
> > > heuristics management that will ping-pong and defer to userspace to p=
ick their
> > > trade-offs with clear mechanisms? Nothing prevents us from writing a =
daemon on
> > > top of that to auto create configs;
> >
> > Yes, we'd like to provide the choice for user space to decide whether t=
o do aggregation
> > and when to stop it, based on real-time statistics, either from the ker=
nel (utilization,
> > footprint) or from user space (perf). Meanwhile, the in-kernel strategy=
 is also needed,
> > as we gathered feedback during the past half year after cache-aware-sch=
eduling was merged
> > that end users might want to deploy cache-aware-scheduling without inte=
rfering with user
> > space. It would be ideal if everything were transparent to the tenant.
>
> My major concern is not specific to cache-aware. But what I'm seeing is t=
hat
> scheduler have a lot of embedded policies that ping-pong and without pivo=
ting
> to creating mechanism for users to pick their trade-offs, we'll continue =
to
> make our life difficult and encourage more to pivot to weird ways to get =
things
> done.
>
> What I am proposing should allow users to get the current kernel behavior=
 since
> it is all userspace policy. All it takes is adding something like this to=
 the
> config:
>
> {
>         "*": {
>                 "local_cookie": {
>                         "qos": "SCHED_QOS_DATA_DEP",
>                         "name": shared_mm"
>                 }
>                 "cookie": {
>                         "qos": "SCHED_QOS_DATA_DEP",
>                         "name": "shared_mm"
>                 }
>         }
> }
>
> which I think will mimic what you've done, that is tag all tasks for the =
same
> process by default. What they won't get is the heuristics. But this is wh=
ere
> I think things get fragile. And if someone doesn't want to be lazy, they =
need
> to profile and identify what exactly needs to be tagged and use the same =
infra
> to be more intentional. Heuristics in the kernel are embedded policy and =
end up
> tying our hands in the long run since folks who give feedback get what th=
ey
> want but that doesn't mean they represent the majority - we know the majo=
rity
> is silent.
>
> I will add support as part of group control in next steps for what it is =
worth
> - so that tasks belonging to same cgroup can be tagged with a cookie by t=
he
> userspace daemon.
>
> >
> > > I think it should be a simple run perf; run workload during activity =
of interest,
> > > and figure out which tasks are working on the same data set and can b=
enefit from
> > > cache awareness and tag them.
> > >
> >
> > Yes, as we discussed previously, I was thinking that running perf c2c w=
ould be an option
> > for finding the tasks that share data. The HITM events indicate writers=
 and readers accessing
> > the same cache line, and thus the same data set. So we can tag the writ=
ers and readers into
> > the same group.
> >
> > Besides that, although we can run perf c2c in user space, I also found =
that there is ongoing
> > work to leverage perf events directly in kernel space, without user spa=
ce involved. DAMON's
> > access-aware monitoring [5][6] seems to develop that now. Maybe Cache-A=
ware-Scheduling could
> > also leverage that (I'm trying to study that part).
>
> In my view where this fails is that it assumes every workload running on =
the
> system is important. From my experience in getting this QoS out of tree i=
n
> Android I can tell you that majority of the tasks in the system at most g=
iven
> points of time are random noise and don't contribute to what perceived as
> important operation for the user.
>
> I think the PMU data can be useful in kernel to deal with reality that ex=
ists
> on HMP system for a while where the cache is no longer the same across CP=
Us and
> task placement matter. So I see a role, but not for cache locality. Rathe=
r for
> scheduler to handle the heterogenous caching that exists on today's syste=
ms for
> making better task placement as it assumes tasks are CPU bound and ignore
> memory boundedness since it grew from UP to SMP; HMP systems were seen as=
 odd
> but with chiplets etc this reality is more common in several industries n=
ow.
>
> >
> > > The top patch in schedqos has a hacky example using my rampup multipl=
ier
> > > proposal for easy testing the cookie is passed correctly. But a reali=
stic one
> > > might be something below (note you must define the global cookie iin
> > > configs/global_cookies/$file.json)
> > >
> > >     {
> > >             "nginx": {
> > >                     "qos": "QOS_USER_INTERACTIVE",
> > >                     "local_cookies": [
> > >                             {
> > >                                     "qos": "SCHED_QOS_DATA_DEP",
> > >                                     "name": "nginx_workers"
> > >                             }
> > >                     ],
> > >                     "cookie": {
> > >                             "scope": "local",
> > >                             "qos": "SCHED_QOS_DATA_DEP",
> > >                             "name": "nginx_workers"
> > >                     },
> > >                     "thread_qos": {
> > >                             "nginx-db*": {
> > >                                     "cookie": {
> > >                                             "scope": "global",
> > >                                             "qos": "SCHED_QOS_DATA_DE=
P",
> > >                                             "name": "nginx_postgres_c=
ache"
> > >                                     }
> > >                             }
> > >                     }
> > >             },
> > >             "postgres": {
> > >                     "qos": "QOS_USER_INTERACTIVE",
> > >                     "cookie": {
> > >                             "scope": "global",
> > >                             "qos": "SCHED_QOS_DATA_DEP",
> > >                             "name": "nginx_postgres_cache"
> > >                     }
> > >             }
> > >     }
> > >
> > > Note that after `sudo make install` and `sudo schedqos restart --daem=
on` the
> > > new settings will apply. So you can iterate and test without having t=
o restart
> > > any workload. Simply update the configs and restart.
> > >
> > > Also note that the description supports doing something similar to wh=
at you do
> > > now which tag all tasks in a process with a cookie (which is what the=
 example
> > > above does by setting cookie in the "process" scope); but the smart w=
ay is to
> > > use "thread_qos" to tag specific tasks that really benefit from local=
ity and
> > > avoid over committing. But the description is flexible so that the po=
licy is
> > > left to the users reaping the benefit or the broken pieces if they di=
d it
> > > wrong.
> > >
> > > Would something like this help give the users what they need to solve=
 their
> > > problems? Once I have vetted this better (hopefully with your help to=
 confirm
> > > it works well) - I will add group support so that we can mirror cgrou=
p and
> > > allow custom policy based on groups which you mentioned in the past m=
ight be
> > > important.
> > >
> >
> > I took a look at your current schedqos version at [1] and [2]. Generall=
y, I
> > agree that we can let schedqos group related tasks together. One questi=
on
> > is about the cookie mechanism. In __setscheduler_sched_qos(), the cooki=
e is
> > provided by user space and set per task via:
> > WRITE_ONCE(p->sched_qos.rampup_multiplier,
> >           (unsigned int)attr->sched_qos_value);
> >
> > This raises a question we have discussed for a while: is it mandatory f=
or
> > user space to provide a specific cookie value? For a user-provided
> > cookie value:
> >
> > 1. It might not be universal in the system. Cache-Aware-Scheduling want=
s to
> >    make this grouping mechanism generic. For users who are OK with depl=
oying
> >    "binaries that are executed from the shell and directly managed by t=
he admin,"
> >    letting the user provide the cookie is good. However, in some produc=
tion
> >    environments, it is hard to force the user to deploy "admin-only bin=
aries."
>
> You mean some production systems will not be able to execute a daemon lik=
e
> schedqos to manage these cookies? Could you rephrase I don't think I get =
you.
>
> >
> > 2. Even if the user is OK with deploying "admin-only binaries," the ker=
nel has
> >    to figure out which group of tasks share the same cookie. This looks=
 like extra
> >    sort/search/bind logic. So the issue is about how we can group tasks=
, cookie
> >    tagging is just one method.
>
> I don't understand you here either. Cookie is generic grouping and we lea=
ve the
> reason of the grouping to the users. The mechanism is intended to help as=
 many
> QoS use cases, which cache dependency is one of them.
>
> >
> >    On the contrary, currently in the kernel we already have a "cookie" =
for every
> >    task: struct sched_cache_group. It is globally allocated dynamically=
 at runtime,
> >    and a task can join/leave a sched_cache_group freely. That is to say=
, the address
> >    of a sched_cache_group is naturally a "cookie," just like core sched=
uling. With
> >    this in hand, schedqos can group tasks directly, for example, by prc=
tl() or
> >    sched_setattr() [7]:
> >
> >    /* task with pid_src joins the group of task with pid_dst */
> >    prctl(PR_SCHED_CACHE, PR_SCHED_CACHE_SHARE_FROM, pid_dst, pid_src, P=
IDTYPE_PID);
> >    so we don't need to deal with cookie in user space.
> >
> >    Is it donable in scheqos to "tag" two tasks together via their PIDs =
without "cookie"
> >    involved?
>
> I think we differ in our goals here. You're focused on fixing cache aware
> problems only, and I am trying to come up with a methodology to address y=
our
> problem and other similar problems. Note that I have seen issues where ke=
eping
> tasks on the same CPU to share L1/L2 is beneficial - and I'd love to see =
cache
> aware work outside of NUMA systems. I fear there are many assumptions bei=
ng
> made currently on intended users and use cases. I see that it is complex =
topic
> and we need to iterate incrementally on it - but if we don't have these g=
oals
> in mind it will not grow correctly IMHO.
>
> We can create a global cookie that is system wide that anyone can join as
> I gave the example of a global cookie - which are purely managed by users=
pace
> relieving the kernel from extra complexity. The contract (based on the
> discussion so far) is that only a single QoS manager will be allowed to r=
un and
> they will own taking care of managing the cookies etc. So it is possible =
to
> create universal cookie for anyone to join (for cache awareness or any ot=
her
> QoS) and by design all tasks within a process can be made to share the co=
okie
> with the simple description I shared above. The difference is that the ke=
rnel
> only cares about being told what you want and delegates to the userspace =
to
> know what it is doing (ie: dictate the policy).
>


--=20
-Jirka
