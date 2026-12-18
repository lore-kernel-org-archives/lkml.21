Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797579212;
	b=NaWDGp3p7/QKFaxbQ9WsfStRxaXuIkZh4M6t+SRM+KKzYCuGZ+fLMJHE9ABd7Y9J1FJo
	 J2a0slYz8AHDQHvcQjdMsyiWRAZWQFWmVjCUrNEcEwSXvkA+myHMPFYzprGmIqzismbeR
	 FTsO2EWpHrAFXm78qe7OcwVxhoaWlQQCuKGiEXs7aoENYJYhA9zmzPbYXgrAA4TL7hRnL
	 kT4KT5TCVSr+/FhqJ3cFX/haJz/mp488fqy4+Cb5pW9ea52OulkGo/+j6SQMoYrBy4Mel
	 HtiozEOWtLZUO3R3ydZiQQYRHWmz/SJLGqtrQbIQaK5Sc/3elhiaQnfHsaYLro/ierA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797579212;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=YH0rQL+tXBCCMxBkh4Hv0vUT7TOeAx3W7Gj7pPwQbG0=;
	b=ZhPSwqabgINS6+bcF0T5gjEv5L6m8sYKf6FT78emlFIyHkc2c2F00LM7AosO4n+G8TpB
	 xy2qePK0wUotj5lj6Q0uqPYCCs5pNyDHXHS4TANToeP/FhgCsrCxPwj+8ayy1C1KXQntW
	 8wKmkfi/3ZCUtJFpeTwCx/m9QNfIkEd7clnaGtaCji47CYyB5j9oEUQZVPbkmwC/4aqYW
	 R2+5L4nu3cGdh6WWVBxawJyzp3wM2RKT6QxikWSZH3f+tmkoJs03CGNB0zogho4P0i4yr
	 ky+64Jahp59ED+AsePfW6ERkWkwajuyQ8CewUK8j/hhS2NeDuMIewlgJZEbE3E5eTgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Lshv8hV8;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=tDPQXpjY;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44672606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:33:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44672606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Lshv8hV8;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=tDPQXpjY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797579211;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=YH0rQL+tXBCCMxBkh4Hv0vUT7TOeAx3W7Gj7pPwQbG0=;
	b=Lshv8hV8I36QcYJp+KFL22t11T+nqcMPV1RtZBTBpSXga17uhnxSjFc1zLmdXseahXC+lE
	OM6XIIcfTaYP3iy1HABGE/YcA42T0xCognWqJs9eux65UGOVjW0Nt6RX6P8nBTlOgpkxgq
	ZGozuZfr6+AakvEAYxPqvlm6nkJo8Zk=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-37-sN5G7i5QOdqtI5btGMHBdA-1; Fri, 18 Dec 2026 07:33:29 +0000
X-MC-Unique: sN5G7i5QOdqtI5btGMHBdA-1
X-Mimecast-MFC-AGG-ID: sN5G7i5QOdqtI5btGMHBdA_1797579208
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bd8f9a9742so10129335e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 23:33:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797579208; x=1798184008; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YH0rQL+tXBCCMxBkh4Hv0vUT7TOeAx3W7Gj7pPwQbG0=;
        b=tDPQXpjYYepJ/RWP8tC+2nmcLmBxWRgdiR+nyIf3IDLd71q73uXs+hfxYDkz/ZbFRs
         FhCQgOkk1vAeoyZt9ukB/dW8K6er+/A7cj6Wm+xhm5qS2OSlMGDzdFI35/HtUamMKZT4
         VWv+dlimKF6vSr4WTLE4FFgQtXM49SAvNjTo85NP51DGbKBfl/+OfxmD7c2T4QGEqf99
         aQa87lP21WDGvKoS6qXibZL0r1492I+LtDRqCMyGui4MFESY/sDSPuXTvnEKVBKlle94
         f/e8U9cR9YIRleQ5SAAvZ6DcZfCtnA3kECrl9IGm4/6ZNNPjNZzLIbvorIp2IgXhshE8
         Z/AA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797579208; x=1798184008;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YH0rQL+tXBCCMxBkh4Hv0vUT7TOeAx3W7Gj7pPwQbG0=;
        b=uXgqDgnw2qKSXNZ1xtgKINpkWRq18GqIbWt6vlG8elRiAqtemBVQ51FlZXqTFo7Vle
         FNBKlkmpsFZ/HJ/wmyFqba/JFnemON8YNypGXuRbGgDvar9bNLJ2bhF+RoyS4c8LDDZb
         KcOYSxoGXsImuMp3K13Vct5tBN+kupy0frlZSqPspnWl+/RWB1rvYVi65slMJLgLLKzB
         g1aSxbHwJe82YqZqMBcxpW26ZZ6IYXwWGqVuV06ygPCST1LOr1UxvmRlW4UXZ4Vzfvng
         0vykRA214FOqIY7pkRPNZmnq9b18TkepxcVLuvhXqg/2ITkYGzyJlHKDZ2MzPzw3T1Em
         qlOg==
X-Forwarded-Encrypted: i=1; AL+hErFeSnLaMmktJkPR5RSRaqCtHTsffcdSCXg+qTTY7Wml7im0xObEPYBFv2lA6s+doMu9cMzqXaFCSCo04CY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIEYd9chnhp2Z2L85Yzwfv+fBBbL/Xvyra/dN0pgfAXcOWROoK
	JhTBs0WmgDjz5dqzwMph2vNuMNCCDGeNpG8J6CRluW3a+PBUn57nD8CbH5bN6QfNd8NyVOiOlOQ
	0kYmn4GdKm03CQ5RflPgypOKdjK/sDBNS8iuqyN/RpVt1EYa69VWBAwkY4TlD0vtQMQ==
X-Gm-Gg: AZFdTZfT/2NlU46POAXaRmH055GKH1J7Ivb1ks+OdBpS0jNfWuAmokBxEky41njy+qF
	HrqCbPBqZs3h+PSsjGk4UVrKdykottkkrQz25w3nDhvVNvkQ5R/3l1zIvuYuCI+A59NSjscvByT
	a0fie1omSh8jTy3qdZazqZmdXYD+TbS7kOfZGX1Dp1K2RuSd5x6KQXwAdG9P/ThwMyukExq4jne
	LZ9hyUfynbwMy+auvz4w0GWAnwKCFcbtSC1wSyJLTU/ImNM6Wb+vMF+PGM3WJYzIKaG50Flioyi
	PBTN3qYxGoVRMDQHOt98BOVh550uzZxoEugr6T6JzykWkrR8X2uPV4s6pzDEVEQ/hqUTlmY7aNs
	vz7jEu2VeEK7JGLLMo1NfQREK5cj12v33QiqTeB82R5yze/48S8ZRutkEw9c6iN9w9EjKzkucSu
	Yi84EqMcGNMJCujg==
X-Received: by 2002:a05:600c:474a:b0:4bd:8c55:bca6 with SMTP id 5b1f17b1804b1-4bd9df4b05fmr73424825e9.3.1797579207996;
        Thu, 17 Dec 2026 23:33:27 -0800 (PST)
X-Received: by 2002:a05:600c:474a:b0:4bd:8c55:bca6 with SMTP id 5b1f17b1804b1-4bd9df4b05fmr73424335e9.3.1797579207640;
        Thu, 17 Dec 2026 23:33:27 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c7cesm17839929f8f.24.2026.12.17.23.33.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:33:27 -0800 (PST)
Date: Fri, 18 Dec 2026 08:33:25 +0100
From: Juri Lelli <juri.lelli@redhat.com>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Yafang Shao <laoar.shao@gmail.com>,
	Dengjun Su <dengjun.su@mediatek.com>, Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 4/7] sched/deadline: Start a schedstats wait only for a
 waiting task
Message-ID: <ayThxQJf5r_Hiu3B@jlelli-thinkpadt14gen4.remote.csb>
References: <20261210144311.615876-1-mathieu.desnoyers@efficios.com>
 <20261210144311.615876-5-mathieu.desnoyers@efficios.com>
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
In-Reply-To: <20261210144311.615876-5-mathieu.desnoyers@efficios.com>

Hello,

On 10/12/26 09:43, Mathieu Desnoyers wrote:

...

> +	/*
> +	 * The task picked to run (rq->donor) does not wait. A throttled task
> +	 * does not wait either: enqueue_dl_entity() leaves it off the dl_rq.
> +	 */
> +	if (on_dl_rq(dl_se) && !task_current_donor(rq, p))
> +		update_stats_wait_start_dl(dl_rq, dl_se);

On the case Sashiko reports here [1] (a migrating waiting task that
dl_check_constrained_dl() throttles on the new rq keeps its
pre-migration wait in wait_start): I'd fix it by closing the wait at
that point, rather than just clearing wait_start. When a migrating task
ends up off the dl_rq, account the time already waited as a finished
wait and set wait_start to 0. That is the wait that made the task miss
its deadline, so it is worth keeping.

Thanks,
Juri

1 - https://sashiko.dev/#/patchset/20261210144311.615876-1-mathieu.desnoyers@efficios.com
