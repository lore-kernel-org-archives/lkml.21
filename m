Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419009;
	b=2srlGtHonBYiu9UFovc/5togizeoUVFf4wnPiHOs7/GOkW6+7KjYfZ/JCLvH4AkmB82s
	 4vEH8s/J6W23wcECx7GpujqHTXdHrQfmIWWmfsH2h5wGjRvPDx0Vnb2XOgmDOzTSx2esQ
	 e81YQ/JXyyaFq1xBRTfLFmJggY1o2wkrlULo4qBcoF0VUKmOwjObcbQa+quS65gmKi6Uw
	 lrnDU0Tf77x8imCeyV165RsXgonbnF4+yEOxnH3Rq0zYKCTWQgmnoGoIEzbmKOOLQCLgZ
	 3mkVbL93wQ9nhN+AvtG+ayc5ixO3Od3OFblARC294nzuj7VlXi8+Af3aEJ269YZZcJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419009;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=i4Zg8WvOwTFh3Wvn26JIAob08J7FYhIyjE6UKCYRP1o=;
	b=sEnxY0I5JHMiItonn2MScPmKkYCN6HVVtnK2U/bQc6GVq+ZlHafPqX7bIhmRHpv8JKbY
	 ASSQvhndhbl6/7Ys2XsgnI2hkI8yX6nN4po5FbCJz5h82X0kRY7XpcpwD8VYOwIFrckDw
	 9i5dXpC1EsLdYiY/pUJEeVZnucrBR6lMu4iA/k6nINm/Hpzl2UYgA7PDgxshN8pZ0KQbp
	 l+1Y9+8dtrgVo8utaw+JEJJ4eAZNfCxdlGHyqAr0a4KYz0OAe0JrRlIQw+Qtur+k5Au2E
	 B3DadGNBrva2T+B7zOTUNRpcQU6918WDxMeg4H1KrojHfBFX6WA0GJ9zYECoDUsrIIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QZJB+NtT;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=MbUYWl5x;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E74EA606A322
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:03:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E74EA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QZJB+NtT;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=MbUYWl5x
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797419008;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=i4Zg8WvOwTFh3Wvn26JIAob08J7FYhIyjE6UKCYRP1o=;
	b=QZJB+NtTdo0vaDq68QfhSOoAc0R0caOQ+wNwiPaead2k7AMXIsevs5BtYlV9geetngKF5W
	FflSxzLF1sqeReYgjEwFoZRI0B2C3al5MBIEBA5w0dGToNwcwCXrosTk+ThvG/EG8bXR6w
	DgxOVjWlgjjp/fuMlyQRaOkJiO1Mu5c=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-549-G_89aVF3OSy4cuXybhmwGQ-1; Wed, 16 Dec 2026 11:03:26 +0000
X-MC-Unique: G_89aVF3OSy4cuXybhmwGQ-1
X-Mimecast-MFC-AGG-ID: G_89aVF3OSy4cuXybhmwGQ_1797419005
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4eb08a80586so236810f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:03:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797419005; x=1798023805; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=i4Zg8WvOwTFh3Wvn26JIAob08J7FYhIyjE6UKCYRP1o=;
        b=MbUYWl5xYIF90jroJxdwY9ywFkiEY3SdLCmFZFeBF1ISCfg/A2VH3u1h3rANGhGyjA
         0cXJJ//GnT5+JNB6fFFkhhA6if9NROpo4guAgz96lIYXe9EDZmADGJOh5QKYGvFJoikN
         dco0ZKc/7ojar949IaCj8FEwqXXcqJRDYkH8uN55CfsYCarJyIW+8B2efB8Ky6uCfANS
         YBnuB6TOAoT/YgvESmTw7QjwSKaBbxhwz0SERX5KMDwEOtYugXfYo/zhoiUAap8bi2Go
         7GhcDItqMsL5UPX9IVRqbIqlbgmQrmU8OTrn/wQv5mwhWN7n+GHiMLpUuqs9o+2qyWVU
         qmYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419005; x=1798023805;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i4Zg8WvOwTFh3Wvn26JIAob08J7FYhIyjE6UKCYRP1o=;
        b=afdVB96PJwPIO7dU8vDewjHKeXo8TWnQ/WnIbfStVIWCVPnr1YzyeEo2V/4VPsAaFm
         qPaLufoWoZYzChtJKclttzjcOw/qsMKfA20ZVNlQQGOUOQ4VxGV76LuR+OoWqo4V/FQm
         l+aXr5TxF3CuJZE4h+0rClfVyMwHLii4zSud8G/pHgWvSLFX+5rhBSdq9fzGkEWJPjID
         IGBL3H7rKG/5uOJC6BZjxDr/b07o58lqkMRkLpZBWu/EROrYPczw5SlKpS+viF4EseKg
         sjIuMPNGj90w2LS42/TcdKUIxlEVCfCUtIHAdxl9Z07Jn37K0CVYc3uLwaBNIBYyBUJL
         6wFQ==
X-Forwarded-Encrypted: i=1; AL+hErHMhlNWmhfe/6zEI4g/6ijM33Muj6EKTD4yGECSIC1sj8LlfHKOmAucdAta2XV6J0Ac3+Ig2afFkpezE1I=@vger.kernel.org
X-Gm-Message-State: AB4q+uEtSLHAvE02u/LSXh3H4aU6hJdYtxUwBm/KSeZPm2TZXmITl58Z
	BFqqpCKgxyFceAd06GaWRDoCQTBek/Nm3XVjGtYVuZVC9dID/8Y0qZh7/nndyE6NyNftfbmXNT7
	rQoz2tECOHMBY5qjIb51FdV7tiUQref4PDcO3OwiQE+q5CaLsbsPMWPoURGYRkfQb5g==
X-Gm-Gg: AZFdTZfowWIHeQMFMWe4+NqipcUg3uUfXJNODNIQgQWKpB0G0fpPaVNtiNT7fso9ipS
	OpKLtzEstIGn/muXrevuBeZZDf8itV4sO0xFn5nuAGib6JjqigNlc0LLm5Gir3aytUeWxy0HyKt
	22w+EIzE7zU2OyAsdmOzl1+2gK07DAtaewLHjq4S8IcE4/UsczFsVmZfVjZi77dU4t/PojR/mUu
	VBY2Xs7iYOvVXI1GA/kfjUwGDCs4Qy7Q7cZnVdGrSuoSvir8yevxTWoPKq1RmBQ4KxkIRrAqZM0
	9lNezaFCMPJzuqkpCJS21zKqAjrRH7TiopqfeuggJK6OVZ4cAmUOD9mPzDHIkQA22dNpvVprdxC
	beyBmSPEVAQiZaYeR78Indeb9DLzhgyzdq+712vwI4BdfuNVCtYJP+oOSXu7/spEA+63xlIwnt6
	9rfGlcvrXKLYPVTA==
X-Received: by 2002:a05:600c:1d07:b0:4a2:a9:ed87 with SMTP id 5b1f17b1804b1-4bd936bdbeamr36509465e9.19.1797419004825;
        Wed, 16 Dec 2026 03:03:24 -0800 (PST)
X-Received: by 2002:a05:600c:1d07:b0:4a2:a9:ed87 with SMTP id 5b1f17b1804b1-4bd936bdbeamr36509185e9.19.1797419004455;
        Wed, 16 Dec 2026 03:03:24 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd89790912sm151969655e9.7.2026.12.16.03.03.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:03:23 -0800 (PST)
Date: Wed, 16 Dec 2026 12:03:20 +0100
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
Subject: Re: [PATCH v16 07/58] sched/deadline: Admit a returning task without
 the bandwidth it holds
Message-ID: <ayJv-DH807B4uIqU@jlelli-thinkpadt14gen4.remote.csb>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <3cb41dd95aaf0ff738c39689e3182dd94132c400.1797258820.git.mathieu.desnoyers@efficios.com>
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
In-Reply-To: <3cb41dd95aaf0ff738c39689e3182dd94132c400.1797258820.git.mathieu.desnoyers@efficios.com>

Hello,

On 14/12/26 09:44, Mathieu Desnoyers wrote:

...

> +	/*
> +	 * A task that comes back before its 0-lag time still holds the
> +	 * bandwidth it left with. The new bandwidth replaces it, so leave
> +	 * the old one out of the check, as for a task that stays in the
> +	 * class.
> +	 */
> +	old_bw = hrtimer_active(&p->dl.inactive_timer) ? p->dl.dl_bw : 0;
> +
>  	if (dl_policy(policy) && !task_has_dl_policy(p) &&
> -	    !__dl_overflow(dl_b, cap, 0, new_bw)) {
> -		if (hrtimer_active(&p->dl.inactive_timer))
> -			__dl_sub(dl_b, p->dl.dl_bw, cpus);
> +	    !__dl_overflow(dl_b, cap, old_bw, new_bw)) {
> +		if (old_bw)
> +			__dl_sub(dl_b, old_bw, cpus);

Thanks, this is what I had in mind. The check and the removal now use
the same condition, so they can't disagree.

Reviewed-by: Juri Lelli <juri.lelli@redhat.com>

Thanks,
Juri
