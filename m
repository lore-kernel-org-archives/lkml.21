Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796578154;
	b=Ik430Ep6EbaHeKTg3+UPUENFcxS+RVFcGxbpTr6XvFyl8g87OQ3PSTSvCWXkmkQoGcKi
	 vWqGLY8v6VLMXYatE6mqVwIRd84prD6IjWlsW34Ji3Dl1isxSLlTGCO2BI5mMB0ueVs69
	 CzT5B3ii3tt+3VD3jWijalj++X3fO3CFP7HprIY8Nmno20or19zJllKfL2o3WKwc6I51R
	 E1a4w+nZjFXCJcxJh4rk+RNp5rvmXTimDDjFuPJ70gr6MbN02ZoSScIRYzWv0StgWkctu
	 aUOvupgIADAI8NnhS0OkdSovyceWgnP5VbnOQgQq0xEbDEhlUx1Ql0seerTeLUArPvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796578154;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=GTvOXDVwS0SIMhOpbNV+0HSpQFVctNPYzzX7CeB6csQ=;
	b=OBeibJAM38RNaKDs0UAMjlBuT/o/B8eQGL55cX+RoU5jez/epGToUluECvwkEHINpvyY
	 sfP4uWnkBHctNqZFw/uCt3bh+95/rFGP4gM5TsVCR14D/ikUlG72NsGM0S2JFEHmEm0SK
	 Ax51uuFcazoz6x5MxeRqN6U/daz163t7Kmg+oyu5BfsrNib4mzAFtuOKo9IJsrGJtlnt1
	 chFYubiiO4sNpNlNW2LwjFsQRFFgelut/4SfV/YTDWgK21B2U6ZYyivbi4W4zzZf+mvcJ
	 vlIGbTvzyewRw80wsPpqZaSoRqXk79wBw3kyHPSFBgSyfvSXCJf0bfq1hirGsa6i/PQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=XDCbMFwN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65166606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 17:29:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65166606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=XDCbMFwN
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c5552e47aaaso43605666b.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 09:29:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796578152; cv=none;
        d=google.com; s=arc-20260327;
        b=qaWzBfmNeVpp+utEaoPFuBDIO1WF7lwiaVY1b5KHv1eJlLee76Gj+1Tqz8BPp3IB9X
         vr3VhNvs464DyrW8huLGnDe09bQK5DD6FTaKGUwIpTiTXfYHIsllQsbG5lc1j4rmzVHR
         h12jU3XA+sWfYwaQF4uaH0TJBdm4l8TjCw8NwPDWkSeI2GsuwG5ncsCl5v1ZhNqvjnSc
         mtmRoR5LrnWPWWie+c5lj7oAGZqozMdiZJZZBTjNy/kktY7cFRR81S7T1V8V/7EwU+0M
         pVlBMHSWUWDtUp8aNeAi/NgRv1yYnUrqamo+OhIHO0nJ/wqDbB0o3nLxZS0MizHiMPkO
         k+ZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GTvOXDVwS0SIMhOpbNV+0HSpQFVctNPYzzX7CeB6csQ=;
        fh=wqpym5wdywHKX1k4LfSuYEIgziUVveNNjJlYs87qQ4Q=;
        b=kxtMHXgVM8rdHYvQ2C4hRH6rKhbMyrJDQTBfGdDHCAak/HLuKHkxxQ7BxuHETcocP1
         mg0YUMenUBJLEBrwHt3g6mue1gbovhuxsCJDonSix8gycJH0l0/H7qcWmF599l3ynoeT
         jK1xLZqTdM7BBXVqkjR4dYaNVHH6J3SvhOoLbTmzUZyrtQb0MIfRj+0hc7wDV8w+sba5
         K2IcPmq337LrbQ8Rsb1CHRdQRr8n4vKdv+wwObhvhRrjt4rWtNGA+8H3j+L1avyKsRw9
         LmreeURwjySxgsIjU8Bbb/cC/r/SqZ3gDhlF+XPwB4ldPsz7Q4Qk0m90CduT+ZUNTDfN
         PI3w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796578152; x=1797182952; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GTvOXDVwS0SIMhOpbNV+0HSpQFVctNPYzzX7CeB6csQ=;
        b=XDCbMFwNGGDBC4WNiEhKb0k/FDHkgu+OcuNXH4zP3qF2uiwLH9Yx1AAJTK4pB0P05j
         eWobbSRdsaooAVsAwzJE2tfe8/hkkYemL+J7kswK3FnHvkhfdpIT1aQRI6ixg9ZwzmMK
         w3vLM99bCYQSkYIrn6IdZaLYueVk3b2gihR+Ybfro8GwGp/IWFYqN+kfd+jUumudV2gn
         tAjKzEJ8jIpN1QFHUP6tIkEIW/TqRQobLY2FfYa0QpP1EbMrfJ3IH5RrAL492twSY0kR
         /iWrkQMnCIyUL6Q8XXYoVD7fDDuUjPOa8k+p01z0sHgZoZVqBtRRrhyVpA9CMrSeg6XP
         gyjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796578152; x=1797182952;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GTvOXDVwS0SIMhOpbNV+0HSpQFVctNPYzzX7CeB6csQ=;
        b=LjOuLfQedl+oUeOY/5COZGvSS7nfsxX7JS9SO8B9jIQJYgpOK4CPro7v+HC745/S4U
         Nu6c0sMhwrQnVAER/vAinuTrF250tZ45bxpGELyhXB39NI5Sb5wcIL1kUFdZjbiuQcYc
         q+J+fLBnScIqptUNcA3jn16N0YoADSUl8pVg2l2h92z/nBjAeVh03sNJEqfMxjobSTpr
         FTdHKFe9qJwc42I8Luh2v9HHixNrGeMc6hY8ze5TOah+yxPxJKTVUaiUZKX7dJl3e5Dj
         z3XaWA4ENEe1vrX/8OVhdeNKqSUS2u/8aa0aSo0jIaYWHhRcpDrvVPR+NdAgPrZ+Jha3
         6qiQ==
X-Gm-Message-State: AB4q+uGIkwHOHBf8mXtdTuPpeYvQTshz/lKBqJW1MRZ4obuPd4J5/TQ8
	H11KNCcGrHMiaikzaUxsOhOmJuJINin9VUYJxgTxDo9IDEvz30xYEpH1xx+lmvRyO50hwplB4Oi
	S2wiNEEjbRFq1i8qY2lBWBu89OAKjnVEFgZeS6jdRrA==
X-Gm-Gg: AZFdTZeIet8QIWZHNLgTbWUjYXX3sl2pISB4Fr7X/jahVHWyJq78dI0D4/nn3Rkf93D
	SgKtSEQXI3SUxrVPp2Kngp+WhlwCKGhm1ziP6/GTWsbLz33yXyPBxYDRffAFrFQLyNwqkcOy3bp
	8bjMJqtFXjc3ukZeFtr3Z+BAp2rrTO52UF3ANF84ld3DPICDekHq/pykzmhW92apugk+CsAYg7U
	z0K3DH3lfGjWqFUIoGamt605aVQvwWt4SCiRbcZkounXMcW38I6wod0fhLBdl3P8keS/QKFWAuI
	ZkK4QwyRHFyGtL3haT6tmR8gRAFdHwN5UjebG9rbyR58uSXZzTB3lW1FpUj8jn5E9qXyPEswipc
	UoHZSNjrenKuUbuSdhbMeJ3tAiCH++mjL3YpscZgqLg1HB/T1+FyLP2BXkXf/cbLbT+2WCA==
X-Received: by 2002:a17:907:5c2:b0:c4c:d6a3:f4bb with SMTP id
 a640c23a62f3a-c52621cb988mr501256066b.10.1796578151757; Sun, 06 Dec 2026
 09:29:11 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126152458.742942-1-marco.crivellari@suse.com>
 <20261126152458.742942-3-marco.crivellari@suse.com> <61d55bd46d48bcf8ca03aa7ce517d000@kernel.org>
 <CAAofZF5X2rq0ZOE2vqo+hiCB_7b90QGVp3wwB_ZJnTHoX29HdQ@mail.gmail.com> <8e5de3f34b131c469ca307486b9c9969@kernel.org>
In-Reply-To: <8e5de3f34b131c469ca307486b9c9969@kernel.org>
From: Marco Crivellari <marco.crivellari@suse.com>
Date: Sun, 6 Dec 2026 18:28:59 +0100
X-Gm-Features: Aa3M54rCJ3kKfQfg8_237vrlKgydFWVrvrSg1x3q7DQHTSs8dM-IBcKZ9WjBWgI
Message-ID: <CAAofZF4LuPr2q9jn5-_AXsg279qiOzc0gMNkrkHxFD0S5qhKfg@mail.gmail.com>
Subject: Re: [PATCH RFC 2/3] workqueue: Offload WQ_PREFER_PERCPU work from
 isolated CPUs
To: Tejun Heo <tj@kernel.org>
Cc: linux-kernel@vger.kernel.org, Lai Jiangshan <jiangshanlai@gmail.com>, 
	Frederic Weisbecker <frederic@kernel.org>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Michal Hocko <mhocko@suse.com>, Breno Leitao <leitao@debian.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello Tejun,

On Tue, Dec 1, 2026 at 3:28=E2=80=AFPM Tejun Heo <tj@kernel.org> wrote:
>
> Hello, Marco.
>
> On Tue, Dec 01, 2026 at 11:28:31AM +0100, Marco Crivellari wrote:
> > Yes, that makes sense. So maybe we can use WQ_AFFN_CPU with strict affi=
nity.
> > Even without CM, users may prefer better locality when the CPU isn't is=
olated.
>
> I wasn't suggesting WQ_AFFN_CPU. My point was that the description and
> comments give locality as the only reason, and WQ_AFFN_CPU already covers
> that. PREFER_PERCPU is for users which benefit from concurrency managemen=
t
> but don't depend on percpu for correctness. Can you update the descriptio=
n
> and comments to say that?

Oh ok, fine.

> That's also why I'm not sure about switching the pwqs of isolated CPUs to
> unbound pools. Work items queued there lose concurrency management. How
> about staying on the percpu pools and picking a different CPU when
> queueing? When a work item is queued with WORK_CPU_UNBOUND on a CPU which
> isn't in wq_unbound_cpumask, __queue_work() can pick a CPU in the mask an=
d
> use its percpu pwq, similar to what wq_select_unbound_cpu() does for
> unbound workqueues. All work items stay concurrency managed and no pwq ha=
s
> to be switched when the isolation changes.

Yes, this is another good option.
The important thing, speaking of CPU Isolation, is that the CPU is not
isolated / nohz_full.

It also seems easier and cleaner compared to what I proposed. I like it.
I will think about it and experiment next Wed, when I'm back from time
off and holiday.

> For picking the CPU, maybe round-robin among the CPUs of the same NUMA
> node which are in wq_unbound_cpumask, and fall back to the whole mask whe=
n
> the node has none? queue_work_on() with a specific CPU should stay on tha=
t
> CPU.

Thanks for the suggestion, I think it would work for us. About
queue_work_on() I agree,
I assume the caller is responsible for the CPU, so it should check if
the CPU is isolated (mm already does this).
Maybe we can add a comment on queue_work_on() to mention explicitly this.

> > The Workqueue marked with WQ_PREFER_PERCPU is also WQ_PERCPU. If the CP=
U
> > is isolated, this workqueue is backed by an unbound pool, and
> > node_nr_active[] isn't
> > allocated there. So the "if" above wouldn't have been taken, which woul=
d call:
> ...
> > With your suggested approach, this is no longer an issue anyhow.
> > I will drop Patch 2 for the next version.
>
> With the pwqs staying on percpu pools, is_percpu_pool() keeps working
> there.
>
> This is also where the discussion with Breno was heading:
>
>   https://lore.kernel.org/r/ec6c22eddc8ce0b1ef2434ed62acd560@kernel.org
>
> PERCPU becomes its own scope and a WQ_PERCPU workqueue can't leave it. A
> WQ_PREFER_PERCPU workqueue starts in the scope, follows the unbound
> cpumask when selecting the queueing CPU, and can be switched to other
> scopes. So this patch would be the queueing CPU selection part, and movin=
g
> a workqueue to an unbound scope can go through the scope change path.

Thanks for the reference and the explanation.

> I haven't tried any of this and these are suggestions. If you find a
> better way while implementing, please go with that.

Yes, thanks for your suggestions and for your detailed review!

--=20

Marco Crivellari

SUSE Labs
