Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797257531;
	b=49vzNBdeM+4I5tEBJm2Qar/UXdNIyj/spU46i/YbSPyO2yDeZTjpe0aimlg+sn0Ae+44
	 12ugjnCxr37N9hTE1E68lGtePMaUURNgagnn4phHk5vOotv6eNzsMmaZrqueOkzcIaL/V
	 pwhBVnY3AgV9Hf384ZGKqnKPVC04ajyCJvIwKFtBBZbk78C9RQXNGsPFrOcMjjhztA3oC
	 ZZMvywdrGuEWHgfdM6narWkCfUnUGeHSzqqA9VQMnbDoFcKN7VtQQxqNN4Coz4zlJ89qs
	 mmH3YGOqC3xky3y/rSkvBDM9zvuMa9CUujNDq86vRSu9QMyRy+Tli1q3AlHGGxozlhQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257531;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=v8EozZFtTMnxwINqBDneYK0jjcFiL5FD5yjOAoYwsOo=;
	b=Y0OFyFD+r+9/auwcTfFH6ugQ7FaCSWoCxK+GFmeP3Sz+LDQKyHRrXg+bCMxBCX6GDean
	 cD/kLGXKLDJ4vU7/O//axYGBefbkYQfP6doTQUUN7APj1/QQ4I0TWyTl0uyiZyeuHOc/F
	 OHip6BEuv5UkOVzCVlPasbtqZa8N/KXw4S6FR4uzt4YY3RDsw0wBha2ATsfJVMqw33hEz
	 AJMxjelgRJ79hiE7wuypSMOEOmQABqTjek03RuSUWQZmSMYHlS3YDuaNaBB2j9N1ely4y
	 HPK/4SFwbC7sc+VnX1DPCLpDSh1nQ2izpYK78VrtXQJT7KPqwOJ+wiOUpMoiC+J3uww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=SB5vfwAe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92B20606A338
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:12:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92B20606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=SB5vfwAe
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so3618022a12.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:12:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797257529; cv=none;
        d=google.com; s=arc-20260327;
        b=O8pPfGVN4f4QV7O4IH01r+LOPPTnDhAkckjx1Xry9IGUQwCU8pwDr6gQJDkuSZiFV4
         50mZR7bULGfR1kS3sjvth1xjApX0hxPn4Z7kTa6aakc1Ym2n23CquLMXKcsofOJbmoDe
         kuX6E+ac5KdrBqZFlzZVlPKOn136wysRDNGgMB+hPLG3lZRFQoze2pB2ak1lqhuFymzG
         sH7cbAaf6YRqS3YgSktyXAyhye9mbAAq2pUWocbh4EA6ZPvlB0DHteT1Nyh1NcK2cuBX
         WWrqPhP7KGqjGKRWBfcfcMzMm4RzlGb4/KwYrkNiTyQ6QevMKGBYVXz2f03z8JVmDxw+
         ePQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=v8EozZFtTMnxwINqBDneYK0jjcFiL5FD5yjOAoYwsOo=;
        fh=tAh7b4j84/3WM1UdARwt8d4u9gJlyafAzQV+21LmPww=;
        b=m+Xa9ct372Q58bkWofv1J/XZlG8lyldr3rHucOEYPwoCEifZLzxGXy4ukv8MuxgtYV
         lvV2Pw/MDdju+XqPM0OSmob5FYAB/FRonfM9FO/+ofWV1DoGHSe/8tvLtEvNCTMn7g4b
         YfJLBquJ6EPR8puY49TFKKkT/vul1bxPhBcTOMG55EAgz5jHNJPdae2IMKhG8QAwfJeK
         RjG6/UHyvn69D/E2rTpNiDVnR2TT/jQ2abVXdrDS3pUPfZ9bpZSOI5kro8P74BDJ/sv6
         mifofJzJnqGpNGmSP22+KncIulGytzQC0IF96nfVb9vbFXOI6vzAeMStwh+mz+pdmL8u
         iwLg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797257529; x=1797862329; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v8EozZFtTMnxwINqBDneYK0jjcFiL5FD5yjOAoYwsOo=;
        b=SB5vfwAeUntLSDDPwYnPaesv4I088euwyDCBfKYLdvkkMuKjEAYFztyX6Lv7O2GHcB
         DtLXM8XbaF9/6mAXyj1+1aD2ed608+t3ikPSa/mqQg2b5w/0+NoAt1cKz23whz4vOng7
         5Pm6R3sYp8DLjNKjtBbfn2s+AVRwSAu4EUsvM/gNpLFDSfJZoH7RTpN/uJ/yz+nJRyLi
         pq8GVpbJPCKjJWUb7k34Ihn/lUqO9NgUxWNWDrNiZOqQb2FwYRJdJP2t8Q9NtMOsH2ud
         vRDjuyznKiZb1b6ZXpxPKxsotQ309FqtgAVvDkfc2OQV61CW3MVLjA4TlHppp/65rbQc
         GW9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797257529; x=1797862329;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=v8EozZFtTMnxwINqBDneYK0jjcFiL5FD5yjOAoYwsOo=;
        b=X3hn0c+Va6EBPHCd6zDu07JSM+T57b5oSt7745/LkmXBHeqODZdqdL9floEEvY7LSg
         0dIzHEp1mCfQJkqrsBY4J41kn2lej85VIgGg/KY4SMMbPomAYpZfUc8aIbvvRE9koXIx
         52T/Rr+ANTpMom7rasS5Co471DFpTcd8KD/khyVSSFnDFB75jen7l2p3O1k5+u9kfYu/
         BXyC1Zaa7cleA85U+Cb4shDBhNlg783hEvbGwLKRUFELNtNDv5Wu3qdqPf+x/inRM58v
         oP8nV8EapbZt7lrlem4rUY1R7jXVbAxphk0hyQgchy7IT2IKBbrHYM83Zq/+W1052e8S
         wRvA==
X-Forwarded-Encrypted: i=1; AL+hErH22V288l+1rs3q9bFwlZgZ0MOA5AnhrEmxWXBZxWH8L1S8/f8wM5dpVWeICSrF/m0ra3T1IZIqtL9eXIA=@vger.kernel.org
X-Gm-Message-State: AB4q+uF65h8cB4cL7L1/FSHrKG5TUanVEGLYTXE5SmT/qxrOE8kenl1w
	An+qma1TUWCcRDbnuZdXVORWfqlHG0oXVQoYRf3QYukz84nuFdBHHuhRI+VgiPVrQsHSsWsnk0v
	jylUgBPn17+bguIIrA+N0B9jqwRjflzWWnSfaAJl25g==
X-Gm-Gg: AZFdTZfKLp3m3R8Ciix5c2/zB0enQLE7GHkMKUoQ5pfzvjbdWXp5oCmrwAXxrwJpuoc
	/1bB1Fl6EKk56RWBxomrjSdhjtW81yYsG0eZCUKm3hOKTuNtsQvqCxqc0Xh3I83B7ySGmuhTU3c
	IZtN9MageIqig1hJ9F/Wefcpo7yntw+unymo9hBneyTZibnx3zq24Tdg/r5hW8fY2tklXgU1BKm
	faB8mqOHxDg4xAcXTn+r+OPNYnEFdEypF5zU3wZNzCjK82i61y5zqih4B1kJbqhfvDzHwXniYzs
	lOSsLsB6OZRHYo9DOaoSE6h68Tc4bwzIbDJQPbdSrlYYWyBSDIuhECb3ocged/wd5mKJ7IVOgA0
	q8FpObqCqOFyq9g1aZi90yK2FiCqfOx/fHCcH5wlbWO/WbPszSKfnFmwoEMa/wDdU2mSnSA==
X-Received: by 2002:a05:6402:210b:b0:6bc:786e:7cfb with SMTP id
 4fb4d7f45d1cf-6c36ce33cbdmr3411751a12.33.1797257528636; Mon, 14 Dec 2026
 06:12:08 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-18-vincent.guittot@linaro.org> <e21b4201-5727-4f96-85e5-d7661ffbd78b@arm.com>
In-Reply-To: <e21b4201-5727-4f96-85e5-d7661ffbd78b@arm.com>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Mon, 14 Dec 2026 15:11:55 +0100
X-Gm-Features: Aa3M54qmxKSqJwBOIWku1nhXSpcRT7k7dahZpmOQP9_wNN65GOxRFeptnnCZ9kI
Message-ID: <CAKfTPtA9sASa8Cp2dBkcER9Vu+Ptt+jafuoSSLWKH0f9XW1NpQ@mail.gmail.com>
Subject: Re: [PATCH 17/20 v4] energy model: Add a get previous state function
To: Lukasz Luba <lukasz.luba@arm.com>
Cc: qyousef@layalina.io, christian.loehle@arm.com, peterz@infradead.org, 
	kprateek.nayak@amd.com, sched-ext@lists.linux.dev, changwoo@igalia.com, 
	bsegall@google.com, rostedt@goodmis.org, dietmar.eggemann@arm.com, 
	arighi@nvidia.com, void@manifault.com, linux-pm@vger.kernel.org, 
	vschneid@redhat.com, mgorman@suse.de, mingo@redhat.com, 
	pierre.gondois@arm.com, sshegde@linux.ibm.com, kayracizmeci@gmail.com, 
	tim.c.chen@linux.intel.com, elif.topuz@arm.com, qiliang.yuan@linux.dev, 
	tj@kernel.org, linux-kernel@vger.kernel.org, rafael@kernel.org, 
	juri.lelli@redhat.com
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 at 13:48, Lukasz Luba <lukasz.luba@arm.com> wrote:
>
> Hi Vincent,
>
> On 12/11/26 14:11, Vincent Guittot wrote:
> > Instead of parsing the entire EM table everytime, add a function to get the
> > previous state.
> >
> > Will be used in the scheduler feec() function.
> >
> > Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
> > Acked-by: Rafael J. Wysocki (Intel) <rafael@kernel.org>
> > ---
> >   include/linux/energy_model.h | 32 ++++++++++++++++++++++++++++++++
> >   1 file changed, 32 insertions(+)
> >
> > diff --git a/include/linux/energy_model.h b/include/linux/energy_model.h
> > index c909a8ba22e8..89cf109cbca6 100644
> > --- a/include/linux/energy_model.h
> > +++ b/include/linux/energy_model.h
> > @@ -224,6 +224,26 @@ em_pd_get_efficient_state(struct em_perf_state *table,
> >       return max_ps;
> >   }
> >
> > +static inline int
> > +em_pd_get_previous_state(struct em_perf_state *table,
> > +                      struct em_perf_domain *pd, int idx)
>
> Please generate the comment with description of these fields.
> We have that style for our API in the header.

Ok

>
> > +{
> > +     unsigned long pd_flags = pd->flags;
> > +     int min_ps = pd->min_perf_state;
> > +     struct em_perf_state *ps;
> > +     int i;
> > +
> > +     for (i = idx - 1; i >= min_ps; i--) {
> > +             ps = &table[i];
>
> This one is a bit dangerous, since we always use our
> internal stuff to avoid some mistakes in API.
>
> I would recommend to compare 'idx' with the 'pd->max_perf_state'
> before the loop, just to make sure...

Fair enough

>
> > +             if (pd_flags & EM_PERF_DOMAIN_SKIP_INEFFICIENCIES &&
> > +                 ps->flags & EM_PERF_STATE_INEFFICIENT)
> > +                     continue;
> > +             return i;
> > +     }
> > +
> > +     return -1;
>
> Hmm in the scheduler code we would check against 'i<0'
> error, so I would suggest to keep the style for this header
> and 'return -EINVAL;'

Ok

>
> > +}
> > +
> >   /**
> >    * em_cpu_energy() - Estimates the energy consumed by the CPUs of a
> >    *          performance domain
> > @@ -375,6 +395,18 @@ static inline struct em_perf_domain *em_pd_get(struct device *dev)
> >   {
> >       return NULL;
> >   }
> > +static inline int
> > +em_pd_get_efficient_state(struct em_perf_state *table,
> > +                       struct em_perf_domain *pd, unsigned long max_util)
> > +{
> > +     return 0;
> > +}
>
> That is odd, since 0 would the valid state for existing EM.
> Why we cannot return the -EINVAL ?

Yes probably

> Do you need this in fair.c even if there is no CONFIG_ENERGY_MODEL?

find_energy_efficient_cpu() ->
find_pd_cost()->em_pd_get_efficient_state();
em_pd_get_previous_state()
and find_energy_efficient_cpu() -> find_pd_cost() are always compiled
but behind the static key sched_energy_present

>
> > +static inline int
> > +em_pd_get_previous_state(struct em_perf_state *table,
> > +                      struct em_perf_domain *pd, int idx)
> > +{
> > +     return -1;
>
> I would prefer to align with other functions there, so:
> return -EINVAL

ok

> I can see you check 'if (i < 0)' so should be OK with this
> error code.
>
> Regards,
> Lukasz
