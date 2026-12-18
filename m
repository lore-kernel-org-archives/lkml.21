Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597786;
	b=rCugyf4yD6bq8lRnd7wWs2Y37BtYsICrZ/w3jTC7lQDtTRowQyj0JK+qok6pfyNQ5n6K
	 +EXd+/QAJZH4j796lLdg/K+6u0tMtG57VZKjfBCWhNNfg04L0ueReYlVC4OMyX1Byu+7n
	 6Z/RqDRJmgaQzFik1eeBGtjlFMreBozTfSDoB+KFxuHBz58T01G+v6XOvhg4PA/fIlsnq
	 UTzQkXcvEAN0RdHxbH9o/wpEP8S2jyVYW5PZxleyxylWPgnNhn6K9VmQgDOiHaFQSUP4A
	 DYULMLwEAgKiBS3QW3SrPjtqfQT606REljWlvW20G6nenknDjY1O78LC0VDo1tmmNvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597786;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=a2fz+Dj4q2Jt2ZRAzt7Q3H09zWrL8om1GEDYDF4zFbs=;
	b=BXEgL7ezWi106qzSuWIiseYMAlH6/NeY/KJuhLYM8019ltlMrEInJQ8GQIRbd+KzF0Rn
	 Hx1uhZKmzzqW2baPNIYdEwDwGCHqaJZ9HZk4HG/S1b/Ozq819cOkOUSeCSHsdpqBmbG0Q
	 PNURMakS6t7kgRzjQXr3aolgWhSbgjB3iM3nLneqqHMfEvMCrGjYSOFWgAufICHU8zo5Q
	 5V4tdV4V/hAlXddvzNBUT4YXPRws0uu3FoxcPWimn5hU3BLJDcacTCyUULdkXAM2hKXfm
	 NoS8rLpo2DDy7TxznpuqNCCHDVHxxpk25+dYo7wb1/j7ohIt4MghGUel0jYsrvchLlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VIiLbR5W;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="e7hzBh//";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B205606A338
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:43:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B205606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VIiLbR5W;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=e7hzBh//
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797597785;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=a2fz+Dj4q2Jt2ZRAzt7Q3H09zWrL8om1GEDYDF4zFbs=;
	b=VIiLbR5WtHGNbxxHxQ5pkK+9jZn6LritO0q4tYf4PjvvRIy166siH6nWEh84zYFFHL+sWw
	zWaqojziV+0KkTDP0VK7HHLcy6nm+2d+c6dxGoZtzzYcTny3x12Rf4/ggo3I8PIUQQhNdn
	DWudcwVvXyUO6LwUSMuFA28IlgGFgU8=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-356-Bw02HPyrMUqDW6WeBrrc1A-1; Fri, 18 Dec 2026 12:43:03 +0000
X-MC-Unique: Bw02HPyrMUqDW6WeBrrc1A-1
X-Mimecast-MFC-AGG-ID: Bw02HPyrMUqDW6WeBrrc1A_1797597782
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4ec95d04eb6so914441f8f.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:43:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797597782; x=1798202582; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=a2fz+Dj4q2Jt2ZRAzt7Q3H09zWrL8om1GEDYDF4zFbs=;
        b=e7hzBh//YFzfFeYUMYSVZlFeiDUBPXIq7hcEKIWn9NJdXrk00b6GinZXG/LMbtnxGo
         6vwJvudoBDN3BVUxk38rRvRuLj+ToqTdP9+YwvBzN441ls8yF71lWM62YEkqEcqDOqIx
         5iaOnD1heOQvHlLDlNhkJ7ltG41Hr1c4WkB83Zgd5QWb2IuLia7xyROYcX8ITQFH0QsG
         fJPHV2iOvZnDd5zjzMG0hJnRkGGO52fbl5tM9lPfAtdYsrlC1YHG0ZulWpps2oot3QQ0
         DqZVSoHFVhL76e5dxk6XLXR8tr6vTjqDOkyBLYGb5pCBY2Ka52380M3AbLeSuB4UlMp1
         HqzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797597782; x=1798202582;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a2fz+Dj4q2Jt2ZRAzt7Q3H09zWrL8om1GEDYDF4zFbs=;
        b=iRfSoYhwNi6ylWnFw0CrG+QYb3HMEVTcrRW5DzzOp+hvMUGfDU3t/ssOcPs9iHuby0
         T776coF6MDk32aVesrmRHf1zOjiZepdIcYndga305BdxeMgTpeadaUwMhQs6/XnWWxFO
         9zLkswTaHZy9lqrippnHu/9UYTttyVsEYW/rNpynQo2WmulIiOFLkweTSr6yyKcsV7rZ
         GxmUD5iwntMbwDUeHg2hM/h2sQRvVnmp5P1DGVfp4IKNn5KVgIHVuE+g289YhHnVTUB2
         Xtb6m3/CXtByVKPxA1+Nig8RHf0xx32c1U5w2t80s2pTzsLd1tJmMeSBofE3Nf6daYRQ
         8RUg==
X-Gm-Message-State: AB4q+uF04/zhcb1cqOmqii/sRnwou0oW6IWhFSIU1Pvv6EKQ+qYPJMek
	Y1z/QPQM2CF4DXXBzEWviNzFmSMRaEvtygHzs+Cv7v+gxOEHMaqX/P/xdBHwv0RL96PT2Xawwna
	b+F58PD3ZB8wnws5DAviKt+FD3EiXs7f4jUtNkxo4DnkzPMW/2l4U2MM48yQ6Bp6RyQ==
X-Gm-Gg: AZFdTZeDD5lL0zSbRsqEuGLfj1RVP5ZViJSNceH2AianN7Ry5WJEWbPjZT3iAjl0Sbq
	e32LZyZUVh60EQ6YirmX9W5tef0WlPwuhpKOGuF9i/Z6jIOIPgn9l2w9sgzWadE0CD/XHE0i6TX
	ySm+a9hloepCqMT2DlWkKhrrkwgdC8j/6ovuPeg/QmOCtdUlWT48tu/VSfivR8QjbAPmo1NQYdv
	DT7gwoOhjKro95Dd7ewcDuJL+KXbCZ1DejhGqIamSOrIZsf5WwLWqSRyoFI23yKux+9UArPwwS3
	IWb3vmRO853TGaiIrkIpVUlidRRuwoEZuPKCUptuvxUh5QRsUuci/OVRTpN96RYkTqnzu19S0lD
	smQ/7bNZTCvVe+8hBXKDpl6C+dqAKczR3pvkLDpcM/AB0j4FWw1knuSIymGXdSLvodT96SV3dc0
	ORQ5rXjY06xdS6GQ==
X-Received: by 2002:a05:6000:2992:20b0:4eb:c1f5:7737 with SMTP id ffacd0b85a97d-4ec1dc6d801mr6929227f8f.55.1797597781721;
        Fri, 18 Dec 2026 04:43:01 -0800 (PST)
X-Received: by 2002:a05:6000:2992:20b0:4eb:c1f5:7737 with SMTP id ffacd0b85a97d-4ec1dc6d801mr6929129f8f.55.1797597781018;
        Fri, 18 Dec 2026 04:43:01 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecc2063730sm7488335f8f.46.2026.12.18.04.42.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:43:00 -0800 (PST)
Date: Fri, 18 Dec 2026 13:42:57 +0100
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
Subject: Re: [PATCH v8 4/6] Documentation/sched: Update SCHED_DL admission
 control
Message-ID: <ayUqUTPEKuzznEXq@jlelli-thinkpadt14gen4.remote.csb>
References: <20261218-sched_dl-v8-0-f0eef46f2941@linutronix.de>
 <20261218-sched_dl-v8-4-f0eef46f2941@linutronix.de>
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
In-Reply-To: <20261218-sched_dl-v8-4-f0eef46f2941@linutronix.de>

Hello,

On 18/12/26 11:13, Sebastian Andrzej Siewior wrote:

...

> + fair-class tasks (see :ref:`fair_server_settings`).

Nit: the label is only added in 5/6, so htmldocs warns at this commit.
Swapping 4/6 and 5/6 would fix it.

Thanks,
Juri
