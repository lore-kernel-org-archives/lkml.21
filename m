Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606097;
	b=Oz0VI9J0PbXX2sw8d0+Fqsi88R7qUgA37gGezsVPRrfa6nzjBpa63k8NJlWo4rmSPiPX
	 2/yjJM/h3oNekl4wx8kktDRsQGG84FHdwIxVAv5BaiYPIxUfyNYvsUVyALEP13c3rVNLh
	 0bI7UpbLt8bxg706jNDvBOCsR9AHIRD+fUk9bxoMT4/1or2gjaLxfH8UMqXM/1dgAlfuH
	 ZWQRW5o2UJyiVgnEUJr+9j4Wi5X7DTDpKvu3BJzKJMetpQ/7ehot3uKYEehP8semRDyYv
	 oCLOxl/TwjFrdgAlEktl2y7X9k+S6AJd59EFD1Oi/usK6dIhy8yb04jcYWNWZ6tX73A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606097;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=W83v8T2lch3klR89xdTBv3WJlUayI7ut99Ya2/vFqoU=;
	b=D/nDjoq9QziNrqkgLu03FVHFcsFLvG5AFACCw03XJpE74yhhvgYzOIIpWyswKEBIO8bz
	 k7B303RiI/ubpmO9q/znfnuYPru4g/ljnSGeD6+4YQsMY70+DqbjW2DbqK+KCh5wxwNvA
	 y3LukEPUYJtIpKCriCqREXNAJgN7VdTpwqATpAihoD8xP186twq6xlJ5mGGUhArbw9NrS
	 GQcJyQcjH6SxxucSDBRv7ml57TKtek3RrIaxz0PPs6qbRCdlmjtoESBYU3nL7P7acUR+u
	 ACF93lxql/DAAUaddTZKDU96rM722sJ2zLbnpbr2xt141ZWdaIu6UFoiwWzxITymeqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cUBnVS0R;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=GTyDxxKE;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A20D2606A336
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 15:01:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A20D2606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cUBnVS0R;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=GTyDxxKE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797606095;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=W83v8T2lch3klR89xdTBv3WJlUayI7ut99Ya2/vFqoU=;
	b=cUBnVS0Rhtpvi8SNiHLIyGsHks7zFgYLwXFkcsxDtfAOFg8i0LWDd555120uj/gae8t6Ib
	4PNXdtlt2e6UkAq3ldOQmhkA5eypqlQiH9cCyStObrC67MMmooVRUlqYqMBegF8yVUtuO1
	By2v8CY6UfRTc/XjXjtmzow42FGZBx8=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-488-dyUmdDMjM8KL43yRMKEfag-1; Fri, 18 Dec 2026 15:01:32 +0000
X-MC-Unique: dyUmdDMjM8KL43yRMKEfag-1
X-Mimecast-MFC-AGG-ID: dyUmdDMjM8KL43yRMKEfag_1797606091
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4beee84c431so505295f8f.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:01:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797606091; x=1798210891; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=W83v8T2lch3klR89xdTBv3WJlUayI7ut99Ya2/vFqoU=;
        b=GTyDxxKEOZhA3zQSATj8NlReY0IUxE/+uxiISsiQrMQhclwOgqds8FUZPqnJz7mol8
         otB6Xs/hNdU9ENjmEzu2fXIjAhkCTXHcLYmv26o2rYCVXVX9k27AulzCgBbYKz6jr3r8
         LheXG/yvlMuuE/nAUvyugPImtHhrA/HLzr93vlKkmO0YxzWFEo8qNSNA1wjtmbBiwbNZ
         sbEV+8J7SH5HKASK6VrgYY9XEMOc/pM0sjK03X6ak6WHM/btozCh913CDOd9gNyEK+mC
         PJqZuwPwjKyiiNWjDlzuET3c2C8TnSuZc0r1m4GXbiPPNMh9lOfZoMwaERji3BWWBw6p
         jcvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797606091; x=1798210891;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=W83v8T2lch3klR89xdTBv3WJlUayI7ut99Ya2/vFqoU=;
        b=nL8nuYA7mKUJUqeyFzxEBgc8FRBdAw44rvzzjrx+01x+5ssxqk6fmAfz5/zQLgaVnU
         +un66Ma7JzpZ13X5S2q17Y1HvAiJ8OPrHNVJUluz6WCVVEO6ThNMX6ROUDTrvIEEnque
         MuNu2KWSK/PdlXpsoP+wZ3nKVxfCr9LNklF53KYKSz4WEk1a3ITYjptOkg9ppFUTXAyF
         Vwu0knNAe4JR3QzfF33XhggMDBJg1/MLV7fojFTI/Zzz6kCrmDZxrKYFqhAPfmg0AM39
         J7TditkLj83lPvz9uBrd4wwl9C0VRFRJ0KWkFNEwLrAlrrdYFrVua+s6JdNq9qv2Ys/h
         IuxA==
X-Forwarded-Encrypted: i=1; AL+hErHfD9MuRK818kZ9N9ayeUGRQDUgiGbcpbD+XtHJtjDfSZBU5RaIcAme4osTMMK0yrq0wiH4awuMzuYsGg0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZ45WDdGVYWrryszP7ByiSN2EF6c2vhEm+yqiwAJFvaClUs9MC
	0BU+AvVaLcib5ZaxwFopRarKBJbHPH/3V5rDMKjVuOeoT6eswpZvp6FKJqnm7fjWHndwc+Zc2v9
	zXfn+9a3tWZyaKHJDoHO7UvNNrdbYXer8lrmosQLr4Gg4pvlVukAQu8iats33d5L7WA==
X-Gm-Gg: AZFdTZd72/IWSjU6iFV81fJOAZFGWYLpBa9wP3gT0p6WZ5lg1V04FwahirNBh/1wHJt
	1WjPvaQrQ5uiSjWT2ZEORmuQzfmiJA0CqP51q1kQuVXoepS7OrPSzTFVKRcxH/PUUNyIhLVBTlZ
	ZTqQ0cC61tZv1PX1XzeCSFP5Ra7xwKnFAKe3A1POIcKy1iHPXu/Dv4odZD/m6ztZec9WhJDr48A
	rksbKhBtMmFb1I0sDGUvvmkRMyGm1Zqoo4PVoXexpAepiSFBQSd2EYnRIvYAQPPwGR28DqYLYly
	NhIYzwpzQvHCJAXLTwAveX3k9vtIu7xr+JLlu+mgCDL3K2RxbTlf92r2ZPb8wto8y0TD2wCzjB1
	nVXOvrwEnpGyoJeX9YEr1kwOKltwisCm1jfB6/ayypD5fS8W0+GPCB9PN5n/8nW5SZULCOVwEwp
	+2kJ0+FUCACDAr/Q==
X-Received: by 2002:a5d:588e:0:b0:4a4:da59:aa60 with SMTP id ffacd0b85a97d-4ee5041f076mr349127f8f.3.1797606090976;
        Fri, 18 Dec 2026 07:01:30 -0800 (PST)
X-Received: by 2002:a5d:588e:0:b0:4a4:da59:aa60 with SMTP id ffacd0b85a97d-4ee5041f076mr349001f8f.3.1797606090054;
        Fri, 18 Dec 2026 07:01:30 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c6f2sm19175130f8f.27.2026.12.18.07.01.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:01:12 -0800 (PST)
Date: Fri, 18 Dec 2026 16:01:09 +0100
From: Juri Lelli <juri.lelli@redhat.com>
To: Peter Zijlstra <peterz@infradead.org>
Cc: John Stultz <jstultz@google.com>, LKML <linux-kernel@vger.kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Andrea Righi <arighi@nvidia.com>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	kernel-team@android.com
Subject: Re: [RFC][PATCH 0/4] A few proxy/deadline offline-migration fixes
Message-ID: <ayVKtWNxjGl1bEZV@jlelli-thinkpadt14gen4.remote.csb>
References: <20261218065616.865477-1-jstultz@google.com>
 <20261218100041.GB1480904@noisy.programming.kicks-ass.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261218100041.GB1480904@noisy.programming.kicks-ass.net>

Hello,

On 18/12/26 11:00, Peter Zijlstra wrote:
> On Fri, Dec 18, 2026 at 06:55:59AM +0000, John Stultz wrote:
> > Hey all,
> >   Recently I’ve been getting a fair number of AI review issues
> > raised on my proxy-exec work, so I am hoping to put together a
> > fixes-only proxy-exec release for that.
> > 
> > But as the patchlist has gotten long, and a fair number of the
> > changes need more polish and proper changelogs, I figure I’d
> > just share just a few of the dl offline migration edge cases
> > along with a push_cpu_stop fix (based on tip/sched/core).
> > 
> > As always, let me know if you can see a better way to address
> > these, as I do feel just in reading and detangling the AI review
> > reports, they (always with such persuasive confidence!) sort of
> > bias the reader towards a certain kind of narrow solution.
> > 
> > I’m almost out for the rest of the year, and I’m sure others are
> > too, so while I wanted to send this along, I don’t expect anyone
> > to actually look at them. I’ll resend in Jan, but any feedback
> > before then is of course welcome.
> 
> Please double check against the patches from Maitheu; he's beeing
> throwing Claude at all this for a while, and has a gazillion patches in
> flight. Juri has been diligently working through them.

From a very cursory look, these seem to sit mostly next to Mathieu's
bandwidth work rather than on top of it, and don't conflict with
his v16.
One thing to keep in mind is that with 3/4 and 4/4 a task can stay
enqueued on an offline rq, which wants Keisuke's cpupri/cpudl fix [1]
(that Mathieu agreed to carry) to go first.

I'm about to close shop for the holidays, so I couldn't look at them
in detail, John; looking forward to the resend next year.

Thanks,
Juri

1 - https://lore.kernel.org/all/20261218002507.799120-1-keisuke.nishimura@inria.fr/
