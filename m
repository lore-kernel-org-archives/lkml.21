Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796322942;
	b=yvqybXOlRnOL8mUc2teL0O7f62zYnDkvKqAd8qtiBggpeZs9I0818TYIr8o2tg7SgE1S
	 oW1WMFNT9w4bHquCfDcTghbSwwIBbYl+98jtds+R/1Vy/+tzV/EI767T8qjrlbhdan2Lc
	 59ThzHb8cFAzLCIAAtwei5huxRVQT8dGjhBnNahr2xHbCXz9tAqaO+EO3kKliJ/+V53LM
	 4+0622+v/AJgGhxlKgv6D+zaj47fNwRoGMEgKJCgj7IGMZ1owC/2VjTFLmM6wEEONRHDJ
	 EoOaaG01437VgU8GPqWm6babFq9vUqMIcclPTtu+T0IOt93J/oo/qxEAEChmbXtMAyw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796322942;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=GazE/r10Lr9gC7u7VAmMXF4QJiqVyn8nML+Q30N3VqY=;
	b=VXsZRSPsjqyVyv6DxMqaUxjtl0xKCreeERD9dkLiquWgl43tPiyyO21Zd2H4CYb4gZv/
	 qLBCmxPzB7qb5OrzmuVVRprCe6lEmStY607Sjs15Z/yDU36y+/lMjmW65wmo/ZqqJ5SUn
	 LmAGq4h9V7q+34ELXU1Duzkn1Euxgeux7hFLtm8b9wj2jkfvRLaqI9POYHEbpYJgqtpb5
	 HAgnjhKZA0ay+SJK+kmpIwUJuejNxMPXqJfnIlqSLYa7BoqXOqT2pzbQLVAYKNR3B+S1V
	 wxYTLd3kX3fnQKPf0K9X7P7gvBT74Z8lcowK6pYI1CrBXxcOZIgRhCxFzyC9LECrhHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JhYq47ze;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDE54606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 18:35:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDE54606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JhYq47ze
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4c84abcb549so134957f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 10:35:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796322940; cv=none;
        d=google.com; s=arc-20260327;
        b=n+x+/wwreFFfLPtVNCcrzkpwqcXCAvhU4JaZWSVfpw12O1Ah0VaEcBV0kJUOwyg4YL
         nHrkz5Ix5OlrvgOAU6VyGDZAHhnTIx1fh1tJUtU9zZVSKq5IKmbHVpsXIEJLCRjIs6b2
         3P0RNAcXwzGnnC00Zvly4Ft6TYJcXloZ2kHnCo9jL6e/lD5bl6DrFmWQSFaHbIIfF8z1
         AK9OGa5Xkowil98WZlQZSr2ToAoQT+2bWAYkP5DJFUQSKlOPuhcn9wAjOFh8sWd98zTi
         6lPlsR9rGFDDIUSsrmWO28lp6khkZpBscJ+CQeqfmUvAon+C1kKcH9MF+xCka1UwOEi1
         39PA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GazE/r10Lr9gC7u7VAmMXF4QJiqVyn8nML+Q30N3VqY=;
        fh=pq44QpzEcGZg18NN+TQqrGazHmpGW6FKI7pqyySIXEM=;
        b=rrZnq6rJYMTmnlsI60QV0kLf9KCaAIWiuRiLkRwQTT38B3C6gey1A8Ai5VTnvvkCP0
         ZbtRhiht+ZtN41lblR3Nh7twSwE8DU1JDY873EPmbV2LR5FwETMVqlM5ITgRNEt13Ct+
         1fU0Gmkp2/ayNZa9GRz1RJ4B1yUpHUegBR4aPVcOCm6LPG7bP+kwvSbjPq9E6AC7JfdV
         3AqfNiQA/Etd5t3f8Az+/VqpQpaP2QfLFULuPh5K8UPeWTG9Qy7uk5A3xWfWBYTs+Y2V
         SMZiQW6lYhkXXNlKS3PRcLrf8OET+XjPCuI7UGRV9XjLknzOJuIev86TsusnHwZdm5g9
         cGJg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796322940; x=1796927740; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GazE/r10Lr9gC7u7VAmMXF4QJiqVyn8nML+Q30N3VqY=;
        b=JhYq47zeLzFG5qSJvh22TUeuTr40105pP2avaJPZpN6QKrn4qp5YWd7EpT+3HyaKGi
         hnhdEjWWcqS0Ko6b97QOjNtFJSQcZ6ENZnfABr4CgyvKmqcsjrBVwU+sOsbGY5XqnkHi
         48T9Um61yc5c05LLwRRDJ97X8h+F9NwimbKJfSGb6D6YHBNR3+KnBBZcw6v3YhL2h452
         Anzm7fx5tgFvmEsm1txxISBe53aT7g2d131NkymE/oFP9B1QwKujKOaOe34H27g9Rd/6
         MF2ZwfDTDBM9+Ov0VusFAgxZFfw0BpWGPpcI1Y5vMqpqGO3ItuXzgm00orlR8/7vRLpm
         tgcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796322940; x=1796927740;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GazE/r10Lr9gC7u7VAmMXF4QJiqVyn8nML+Q30N3VqY=;
        b=SJyC2n0Pg/GOHH/uLLkE/EeDZYk8ZpgjZY5gMVSFVENSDESYUT1czAp6aHfjSqLx2+
         ZA0iM1+cz6GTb4rldolM0aGhCjcr3n99JsnB2lpwnjmNsDH7ERHfxPfh3XaleHZbnzZw
         1owqeuYrryzxXSEBZ1F9HEEVbVZUJKGw0LBJRcRvZaNNU98DEK22VHGxRng6XAajphBE
         ua+R/R+5/zFctolFBSLC9cbk3DLwUkFV1cdJu7wxZZT5aKUqF6grqqzsf7s3GP+Uj8Pl
         KNI236GUk3+qg48L+qYeE9QA4lA8x/xEXsScYgkQualT4EMj9Kv41yzmaoLmLBtPQZW7
         bhVw==
X-Forwarded-Encrypted: i=1; AL+hErGthAxS2czmKPG65OBpTKGwe9QKiy8ETswJbvjQ+PCJb3+s72BENdWWWgDBfOKQadX/YFZMPkKPnkybz2s=@vger.kernel.org
X-Gm-Message-State: APuU4Z8rXvoZbDKMYHy/JIB51rBCSC4Nks2Ux8FaUpLno/GKYUZSY/Iu
	VDcqivu94qxvPaNGQypYRbVAf9/xtl/E7lk3QpEc8SEX4mCshqfe4BmHP762IpC7nNle21J+wo+
	YrBtcIUTDBgdfjvZRyrf7SKalvX04KbyM6nLX5oSV
X-Gm-Gg: AZFdTZdDmQwfnFQ/BFVsTNtiBhUpl7wuSiqZ48rWm9FhRFozv7u82Qnv08T4GaGkibJ
	TkrvAwqZOUWO7oke3C1kZtycS7m2LeZKpjJnEvok23LqcmUhiochLvEjv5onyNuM92rCe73s6Cz
	tFJl6XStw9EH2g1Nm+/u7noTnSwGgkFD+E6+E5wbw+xhjhY9geYiuz/wUN85YG4V9nH42ibjgWn
	wyAWXfLDAMK0DtQFl1zHzWXXD2zXrT9jF3GARRZNZaFWH8l4KQs4vQ+RJivle3ejbNAIhhS6BQG
	iKRChnU/beGx8YawlZkrnObDDj5heMfmv8ZeGVTHtP/Y/3+qC8kSCFCqj9DrJgvTZvj/OMliPMQ
	qNsL1lUXxvt2nWRyOzOU+sUdWWJpeD7Mahl2n
X-Received: by 2002:a05:600c:3b88:b0:4a1:e672:5721 with SMTP id
 5b1f17b1804b1-4bb8880789dmr1003372725e9.13.1796322939830; Thu, 03 Dec 2026
 10:35:39 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202210415.517651-1-bgardon@google.com> <20261202210415.517651-13-bgardon@google.com>
 <DNAPAX5LYJWA.5SAT1FYRW4NI@gmail.com>
In-Reply-To: <DNAPAX5LYJWA.5SAT1FYRW4NI@gmail.com>
From: Ben Gardon <bgardon@google.com>
Date: Thu, 3 Dec 2026 10:35:28 -0800
X-Gm-Features: Aa3M54prl7gy-5AUuWa8vZm52pDabTViuJpRd65mQsI_1RLV6_mTlUvk1bJ3aOQ
Message-ID: <CANgfPd_NkJDvbFj-3cjcj1xSoeO8wQuVkcs6GEtxXN9yt171SQ@mail.gmail.com>
Subject: Re: [PATCH bpf-next v4 12/17] mm, bpf: introduce bpf_oom_proactive_kill()
 for proactive OOM prevention
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Tejun Heo <tj@kernel.org>, 
	JP Kobryn <jp.kobryn@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	David Rientjes <rientjes@google.com>, Suren Baghdasaryan <surenb@google.com>, Josh Don <joshdon@google.com>, 
	Sweet Tea Dorminy <sweettea-kernel@dorminy.me>, Chuyi Zhou <zhouchuyi@bytedance.com>, 
	Yafang Shao <laoar.shao@gmail.com>, benbwgardon@gmail.com, bpf@vger.kernel.org, 
	linux-mm@kvack.org, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Michal Hocko <mhocko@suse.com>, Christian Brauner <brauner@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 5:19=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Wed, Dec 02, 2026 at 01:04 PM Ben Gardon <bgardon@google.com> wrote:
> > It cannot directly terminate a specific task chosen by a proactive
> > userspace/BPF policy.
>
> It can with patches 2-4:
>
>   proactive prog            bpf_oom_ops handler
>   store pid in a map
>   bpf_out_of_memory(memcg)
>                             oc->bpf_declared is set
>                             bpf_task_from_pid(pid)
>                             bpf_oom_kill_process(oc, task, msg)
>                             return 1
> Drop this patch ?

Ah, your suggestion is to have a second bpf_oom_ops program, or second
hook point in the same program, which handles OOM selection by pulling
the first PID from a map.
Then the proactive logic populates the map and declares an OOM on the memcg=
.
Certainly that would work. It's a little less direct, but probably
more composable / BPF-y.
Good suggestion! I will drop this patch and include such an OOM
handler that is auto-loadable in the next version.

My main worry with that approach is that other BPF OOM handlers loaded
on the system might be invoked instead and terminate a different
process.
I'm not sure we have an easy mechanism to prevent that / ensure the
intended process is selected.
That would be up to the system administrator to prevent.
