Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598577;
	b=l0/FFOkVqeINS0eLmJPaSRLaBJ7fytrxpQ5pf5ivOHKak2oNpIl0Bdla28if+Ngfj7CB
	 0hjKGPbW76fwmgsA+PtRp8gCueV7BpL+qK7N850lyrRVhzHEeO5O17HSLsPigYPR7THMi
	 LKrdpn+QRV7DfjdDokimvlWpE5LUIEjIMjzwI1kI6J5343xquAso7JmJS/3VLPP5Ik6EJ
	 kZY0cr6LvysWQp1i8wDl0j5u902WXv3+P/ziBJZWXGYI85vdajJc8W0TWvYgC1kN3/h8c
	 p0r3GDknwJf4wVnJJ6ejK+jL0BHhh1sAprwYsPNhSaxZzL4tV3059cttMn/UkBWLWqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598577;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=mNFNGywM+yjcJvXb6IPUzksigtTem1TzmN6TY5scaug=;
	b=NaaxgJwfWoEng3ZkwZT1DiJtQQH87Cjlab5GVrWG9sFJGFZDu9h+X1H129SXel+qYCS7
	 PYX0iU+L2+i8TMa6t/ZMETNxSYLbqDqEbf4o3xpqFdlvO1ShMGZbYV/NNlmdfdS+tU61H
	 6iJYbN9evizDFpb8nWpDUpzQPcwZsNOge5hgcU8CB+Lyr1qLhAQuXetdQgfyIcCw8dXSD
	 ERHax/z8EZ6Esc45q0WDT10kyLKnwJ+zlS5xwsTIqntvICCvgDpK+WxmVOIkZyIwmia7R
	 /I/fESaU/nizWSTzeQRymuMPiPp0CNIpIoURZiDCwoEtKzy71MtZFd7IxDV/zDQGkcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="iw/4A3/I";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=XbErnccy;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD39A606A699
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:56:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD39A606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iw/4A3/I;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=XbErnccy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797598571;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=mNFNGywM+yjcJvXb6IPUzksigtTem1TzmN6TY5scaug=;
	b=iw/4A3/I4y/XsnOzAJHG8OS79IVMwsZuNXSlxO3ceGZD+MUPN+XIZyKZ7prCMQT0Vh5Q27
	M6gb8dnAL5qvWpPZ9CZcV6PNgQNVkqEqy8Ynz2SUEGfb2gb2Mub/VMaF5DwC64odrdqbNy
	sZV/Z/uXH+a7z/RBVxrttCyKGN0FDQs=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-595-62Hj8whkMSyW5-208Ph6ng-1; Fri, 18 Dec 2026 12:56:10 +0000
X-MC-Unique: 62Hj8whkMSyW5-208Ph6ng-1
X-Mimecast-MFC-AGG-ID: 62Hj8whkMSyW5-208Ph6ng_1797598569
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4e4e1376c6fso1319207f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:56:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797598569; x=1798203369; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mNFNGywM+yjcJvXb6IPUzksigtTem1TzmN6TY5scaug=;
        b=XbErnccycPy0ty56GAMWfMjjHFWGdvbrqSUJqxBX7zNdkz9BpxER+daa+iW2kM0mz5
         c0YE7f/+rv8cD6RudFZhdS/iPTYV2ZsMPt5cfZv6A+FAHukYDOeT6KAK25lLrdpgQ9b0
         jJASSTwb+YxTe16xYnPI60uE06/xp4mEw8a8MYxzJZj725Z6IdHEG1sduPNPqsIPSh3c
         lvhprFPuo1zYqvhxiJ/oJN4qeApz5Vbm4FxaDGgsm3imKbiQkIuQJixOnF0WS2KEcqGf
         Qww6mHXKoGtO9eXZ4q8kO+4FaBWXIK8ZBcobUn7avINjq6uSjUqoGzgIF9pdZQLqs4z/
         5+RQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797598569; x=1798203369;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mNFNGywM+yjcJvXb6IPUzksigtTem1TzmN6TY5scaug=;
        b=CnegtpVcGidYL3ZVP/T/5pycLmvpMYQHkrloQebMgxVfRD2Ys3EnxhGIXRKAdnk8xh
         8CMh+pNlqih4OLhgAsukUKffHzaQPURJC2FwUFM3qUEsXIp3gs6sg4A5xN7owYtQDGrz
         ry8kGtpKWeEet6AV7jfHWZ4ucfu5EILtCTxstRRrXoFNFwD79VnEpC7vvdWow5LoSJdd
         t71A2W5fLQkkTtUgX03oHDGGxe1e1r+6TEC8gok8O5ZptX4JcCfLinVsXdkLd0Jw//t1
         Y21ehaGlEEdwFA1wwzI8/vNNjugyS0uzXS811e9ykDR89M6Ilma1iZ/w0WgH4ueMbYrm
         qG0A==
X-Gm-Message-State: AB4q+uFh9h1QU27hEFhLGyQKIDIDW3IBGCIFXN26lgJ5fTow3KIywoYl
	pCMw3w3hJWLxdtSZQCMULxat6Wgx+YyFNolt8gxVzbOmkBDRUoP2r5jQmWOcyPsSXLX+rrvRMD9
	eLJ5anSBbsP2oEa2Y+dK/Bp9jHTlM+20CfIei+95UJgynX7JxX4ZSBgOs38DdTWwYbg==
X-Gm-Gg: AZFdTZcVFg0B88SaRFYGO2Yfi0dxu2+7eLehKq2dxIfGWAxbCQqMlOiyWZXUGV6wVRb
	x3/miJbQTN4a83HNP3kmX17rQ5KyMaRceyvOOnlDT8zn14UPZ/8RjWnsQxVQC2qwZzQ6fkyaZuy
	E9wu+7Y5B8fAfjHaCefvSJ7uy5fp74uDjJkWDHJImcv4WuaIUxI5xMgD+aG+sulu7yaN+ElSP6Z
	BMF6bKq04jjRUs/niYukI8Aja8+TshNk5V82m3OMw30G62CkUKWNT7eRppyDVDvud/7Jn3bb3lc
	IjL0mgYM4eOMsEMN2Nk9enGVQA2UVUKksrJskX41sDT5F18HSLZwb00K7dmYzTYD/mNxdu3s7hM
	GVXg4/qEmtjvxsMdmjfTudVH+/HbAwGG+RdI7g6lCyMbUKmV0f+E7EXvg9Gv/d6S/H4KytgH0aK
	+gi5WXLiAdRTsE4A==
X-Received: by 2002:a5d:6f0f:0:b0:4ee:5c3:98e6 with SMTP id ffacd0b85a97d-4ee05c39907mr1836645f8f.33.1797598569047;
        Fri, 18 Dec 2026 04:56:09 -0800 (PST)
X-Received: by 2002:a5d:6f0f:0:b0:4ee:5c3:98e6 with SMTP id ffacd0b85a97d-4ee05c39907mr1836596f8f.33.1797598568715;
        Fri, 18 Dec 2026 04:56:08 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e616sm20946479f8f.14.2026.12.18.04.56.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:56:08 -0800 (PST)
Date: Fri, 18 Dec 2026 13:56:05 +0100
From: Juri Lelli <juri.lelli@redhat.com>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: linux-kernel@vger.kernel.org, cgroups@vger.kernel.org,
	rcu@vger.kernel.org, linux-doc@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	luca abeni <luca.abeni@santannapisa.it>,
	Yuri Andriaccio <yurand2000@gmail.com>,
	Yuri Andriaccio <yuri.andriaccio@santannapisa.it>,
	"Paul E. McKenney" <paulmck@kernel.org>,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Josh Triplett <josh@joshtriplett.org>,
	Boqun Feng <boqun@kernel.org>, Uladzislau Rezki <urezki@gmail.com>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>, Davidlohr Bueso <dave@stgolabs.net>,
	Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
	Michal =?iso-8859-1?Q?Koutn=FD?= <mkoutny@suse.com>,
	Qais Yousef <qyousef@layalina.io>,
	John Ogness <john.ogness@linutronix.de>,
	Matteo Martelli <matteo.martelli@codethink.co.uk>
Subject: Re: [PATCH v8 3/6] Documentation/sched: Drop the section enumeration
 in sched-deadline
Message-ID: <ayUtZdrLf0W0UlPn@jlelli-thinkpadt14gen4.remote.csb>
References: <20261218-sched_dl-v8-0-f0eef46f2941@linutronix.de>
 <20261218-sched_dl-v8-3-f0eef46f2941@linutronix.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218-sched_dl-v8-3-f0eef46f2941@linutronix.de>

Hello,

On 18/12/26 11:13, Sebastian Andrzej Siewior wrote:
> Each headline within the document has a manual numbering. If a new
> section is added in the middle of the document then one has to renumber
> the sections that follow plus update the maunal TOC at the top of the
> document.
> 
> Remove the manual created TOC and the numbers before the section. The
> rendered HTML has a TOC.
> 
> Signed-off-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>

Reviewed-by: Juri Lelli <juri.lelli@redhat.com>

Thanks,
Juri
