Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420143;
	b=ZTYtWmnaQUPN/ViviFEYVURot32curDSXwTOE+WR5jv3Wgctb2dwxG6/DTlekWnfjpa1
	 qYiEn2soH2Yq9fnLRe20xwAekbLuPpMrKpaUiVmVhDqlo2rbSDz6JecYh/2/LgvcsW/Np
	 v//2yf5odhr5ji3N37S19IILOeiJwqT0FS1nAit+dwkqb2Zy+QePNzeZy5uz6x0TID+1f
	 MVZd8BikDsfyNLTRCbzyDbyYR+99ojYUxhFyNu4hinIyPO37D1on9yiQz/RtehMt1BBBC
	 lA6jRyM3OZhx2NBkkYpZVuHO7sB9hKBnIDXEJnY6TMlq9GO5V1HB+E8ZPvPFoqOkNqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420143;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=mFfqPv2RWqRw/e2lwkL+Q+lwcELYeJ74EXUERQhersc=;
	b=btEUC5yOZw87c4b0/uZ2YppTRuSsRcZOy5r9bYscctbv/TZFp+cnD9+nrdIn8H+eUOl7
	 /KCZk/AKg4j/mCakILW3HJhYoF7jtbGgXBnUFmC0VuDXMt03ddut2Ask0v7/wr+MObB+D
	 ALzgpNlSfd9N+Ut6ZTgjVNYhGOEYw8hSZmiwxJ7QNykOKfp/pqh4Tm5YRXWiPFfAo+Bd1
	 RdwJHd9HwEU+XF7Zjxos34YUy6a1VpKU6djplaoWqSOVnc89bs8AGNoAgfcFq9UgKQdfp
	 2FEa+dm41jZsAe5AXYYG8OBsPEN9zdijKDxXGiQcxaCl+T3FmQYnUk+p2VZKs7I0e1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Z03XrjwO;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="PRY/BI+C";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2EF6606A332
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:22:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2EF6606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Z03XrjwO;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=PRY/BI+C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797420141;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=mFfqPv2RWqRw/e2lwkL+Q+lwcELYeJ74EXUERQhersc=;
	b=Z03XrjwOiualaj0v9Vm+JiWnu9E5/MNhhJ/H9m3XmOFE+ceHNPUB6Ol/Ym67w7c9cFLRg/
	m+h+bG5cWIzHAqVxneWaxGdjygGSJEyfRxPiA8z103vCHM873liq+VusVc85pN1kHPRVQe
	wrIpwZfyDQjAm/hEW7zrEqcJvcWswWA=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-408-OJlrIW0KMP2T3mxti1WALg-1; Wed, 16 Dec 2026 11:22:20 +0000
X-MC-Unique: OJlrIW0KMP2T3mxti1WALg-1
X-Mimecast-MFC-AGG-ID: OJlrIW0KMP2T3mxti1WALg_1797420139
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4a68703d177so1130906f8f.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:22:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797420139; x=1798024939; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mFfqPv2RWqRw/e2lwkL+Q+lwcELYeJ74EXUERQhersc=;
        b=PRY/BI+CY5bkV9Ht4eZ12jSliIuDq8vT4WLm7BWh91yoMMRfz0qQd7Hj04yBpQVpJD
         w/taK60BK+V0hGrWICxuEqbsNBlVUTzCJlkoeEDxYO9qAWlyJP4XNQl/Dyg7xdADkpTI
         XlUqqJmVNlj/Lk9Ve6K5Q6e682aVcLBCKNmub+XQZhgaiOSp6JTgxhqnhP6r4App6tuT
         AlBI1SKfiSxd5caELrZWr6Z4Uf2Kjqx0uPLbU4VreKA15Q+kSeoXI3HmTS/dGNbuByBv
         ZNYUSLT+tnWZjmamLbOmQA8RMur19KqEHeFwEB3tEi3Gq8IY7WXYCndy/VfmtA94YIea
         HczA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420139; x=1798024939;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mFfqPv2RWqRw/e2lwkL+Q+lwcELYeJ74EXUERQhersc=;
        b=uJfMKIrkNJeJE5VBZQQlrJl9CBfDZ8JjSdEGeZOl0wD4AS5ij2/bWhc78f5K8vYk0v
         gSj60gj16OAD120/Fzn1GUihjzPlIKspck7FLCf0rv1jEqGOsR88RA72N2e0Qmk+VRkU
         Z+9adJs4m0nmQrtxzgzgkRCfgmAjCORADTPoqrmeyX9ioF4u1u+l9OQ3RoxYhvQDRDeo
         dcXSlMAniWxDxSYagwSMIz84F3UPrqJD4hdXB4KegGJqhqxuV/AJxAGWZRvdL1lyLOyM
         3lKaPGjaAKfieLvo2IZ6o12RldWdtJBWkQ3eyh4ppoT0esy4JNYqVyfnzdWE9KEDjkxf
         dmbQ==
X-Forwarded-Encrypted: i=1; AL+hErEfUqnxx4Dr23Szn7n2DhTuEyhwkqTguM4BfKRygJRSaXNGpwiDvZHc5SQyjrqssOGRMjd3z17y5CnRNHA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFliMnVka67xCdDGQtb77EVyu/UKXrY6LMMXuvhIRh/qsOAthJa
	dNGJo8zgXb0jou7BlN5CfVTc69nePYwGN8I7f2zzVtetmTF1WIVNfyDWYzzmFSjamiAcckEqcoS
	J9lot/lsyp+EPjleli9T5MhaIiAOErJ7/3uv88NNwMz5LXtDqpoIcLSaQDdQt/bDyuA==
X-Gm-Gg: AZFdTZcHdVAj+uIKL+mUiAIX/UVBX8lFxjMWakPzE4hE3noeARLxh6S+s5r9sVBkD5j
	NgluOItjBmgVY+lI4JE95S0ETsWqM3etAcx+S4HS/BLph1r5ANCtZ4ie6JDE06B4ZY881cT/uOm
	0s/1rCYUnN/BEqYT2IZ/mUUCLe1aj6o7oSWqXFNBR/u5Of7aEcp4u8q4YfIytd4ZS5CqWR4KF9X
	6FcdkcYKCY2h69AuEtkzOhTZGtL5qvieUBhlyShJ7kTbr87GWUeZgZQY4qIMs6WA37ZmOmfjoVs
	kWm1q/SPs4U8qmTvrxOzFqEn6Z2YRQYDamF3S6M8LCjULas6opS1Q0YFRzj5cANVPgr6WirHJvQ
	mI6U3uQts8voWOSbFpHplotM799IIyK+gFEeD/3BZjDjhNraqmeiI0OEhvb/HO7Q0/s78750lv5
	Sepva65MzTo50GVQ==
X-Received: by 2002:a05:6000:45c1:b0:4e9:c152:4234 with SMTP id ffacd0b85a97d-4ea5cad33d0mr3332520f8f.50.1797420138569;
        Wed, 16 Dec 2026 03:22:18 -0800 (PST)
X-Received: by 2002:a05:6000:45c1:b0:4e9:c152:4234 with SMTP id ffacd0b85a97d-4ea5cad33d0mr3332465f8f.50.1797420138232;
        Wed, 16 Dec 2026 03:22:18 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm4932364f8f.58.2026.12.16.03.22.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:22:17 -0800 (PST)
Date: Wed, 16 Dec 2026 12:22:14 +0100
From: Juri Lelli <juri.lelli@redhat.com>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: peterz@infradead.org, mingo@redhat.com, vincent.guittot@linaro.org,
	tglx@kernel.org, anna-maria@linutronix.de, frederic@kernel.org,
	will@kernel.org, boqun@kernel.org, dietmar.eggemann@arm.com,
	rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de,
	vschneid@redhat.com, kprateek.nayak@amd.com,
	luca.abeni@santannapisa.it, tommaso.cucinotta@gmail.com,
	mathieu.poirier@linaro.org, longman@redhat.com,
	ridong.chen@linux.dev, tj@kernel.org, hannes@cmpxchg.org,
	mkoutny@suse.com, shuah@kernel.org, bigeasy@linutronix.de,
	clrkwllms@kernel.org, parri.andrea@gmail.com,
	m.szyprowski@samsung.com, kayracizmeci@gmail.com,
	weihengqiuu@gmail.com, linux-kernel@vger.kernel.org,
	cgroups@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-rt-devel@lists.linux.dev, oleg@redhat.com, brauner@kernel.org
Subject: Re: [PATCH v16 08/58] sched/deadline: Leave an active task alone in
 the inactive timer
Message-ID: <ayJ0Zr04tSOTpa4J@jlelli-thinkpadt14gen4.remote.csb>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <bd04d1f3cd84ae3cf40d49944e1edfbdeac1eb87.1797258820.git.mathieu.desnoyers@efficios.com>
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
In-Reply-To: <bd04d1f3cd84ae3cf40d49944e1edfbdeac1eb87.1797258820.git.mathieu.desnoyers@efficios.com>

Hello,

On 14/12/26 09:44, Mathieu Desnoyers wrote:

...

> +	/*
> +	 * The task woke up, or came back into the class, while this handler
> +	 * waited for the rq lock. Leave it alone, even if it is dying: its
> +	 * last dequeue needs its parameters to remove its bandwidth.
> +	 */
> +	if (dl_task(p) && !dl_se->dl_non_contending)
> +		goto unlock;
> +

Thanks for splitting this out.

Minor nit, probably not worth acting on: after this, a task only gets
to no_task with dl_non_contending set, so the check there is only
needed for the server. Fine to leave it as is.

Reviewed-by: Juri Lelli <juri.lelli@redhat.com>

Thanks,
Juri
