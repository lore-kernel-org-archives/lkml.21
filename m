Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433078;
	b=nThYJ2IEKicIvLptqkeKO15JAp+mjyn8ZEtgFCwk7SO1jF+2EKqPVtvC/w4pvkxYD6QZ
	 8T5aSl2qogkf/un5czY6Ou7/ktPtMm+61uFZ9UTtoD9G9nE5ykbxJi4K2R9f1Xakbwya5
	 ljx/3pC2t1J5WjHur+NNSjCAD5OYZj8CLwQeubVlubBqSoMWR74DakwFdLF/1mA6Pd/FM
	 dDCw9CoJ0tH20NGBQBSRaaLszzQXsR0YTIo5P2RZkY2CAYxGmHWoeBDn8a+0KX5c7kppQ
	 kZRj4WOujWWvKxDTpzo1wkZ/GfimPL8zwZEOGcOhFU4HEtZiwKHExtXn8c+hpObbGkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433078;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=N0JyH7ujFfzX1fbSb7NPaNEg0cs8YyvWme3OtPxv33w=;
	b=cyLNV/mKk2ZjqQaLPea44aUfOB730Xje6QXrvrXqSO/qFSJtApIeqD2Ps5OqMJeyAcxQ
	 3CHX+zUJXXKaBovBzrOOYMhgeMwQclGQ8kScIOnzVOdmY3WGUmGcOkZRACG+mtXazvG45
	 uetBcMgUR9q4lMkxhdMX1j0/WUlQcZIIWRj7DEjihYFcflvQ0L7UF2iNU04oaULVSiMqq
	 VWP2MAJPaYfgG0Um6uLmpxQv+Y53WklMCmE/xFA0AwkaaDVR6pOs+x8kRBC89lElP1Pox
	 7vE+B4w8SYQ9YOrIj/gwSppfcoPMf8UKco/HJaLTHEgj/P2ft/iD4EJzREdNacG5u1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SD7Ge6BN;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=BnsnATRy;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75C2C606A331
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:57:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75C2C606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SD7Ge6BN;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=BnsnATRy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797433076;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=N0JyH7ujFfzX1fbSb7NPaNEg0cs8YyvWme3OtPxv33w=;
	b=SD7Ge6BNYAb+Idwnj0duoCZdvmXsgPEcz3Y3r92LpAmBImLZiQS9h9bB6tm35KOC6JmF+F
	ROi5c6HH78k2VTyZ3uAJbtVC9RE63nlDFJ0qEHbesNy2RozrmLBTlJeGIjJprpg0ls4FVO
	C6hIi9iJD/GSfcEnF9e7LRJ/zNgGffY=
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com
 [209.85.218.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-569-h_Wh5tPlMuCAnG17N-vjNQ-1; Wed, 16 Dec 2026 14:57:54 +0000
X-MC-Unique: h_Wh5tPlMuCAnG17N-vjNQ-1
X-Mimecast-MFC-AGG-ID: h_Wh5tPlMuCAnG17N-vjNQ_1797433074
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c55f02be983so219748466b.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 06:57:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797433073; x=1798037873; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=N0JyH7ujFfzX1fbSb7NPaNEg0cs8YyvWme3OtPxv33w=;
        b=BnsnATRyNjuRgZufeLMcCqK9+2bYDFviNmka/9ordPvEaBzk2VA4keAJif7eSEGtUb
         vkCoZMRmGtrsk6C5u3yogQBzlk2sHAaH2XowBGVGQdyLJFWAwRBrsnhSFFO23hDaXxw/
         ONkS9GipWju9/B/1Vn4eA98eFqqajQSmLULkuopyBpmrBbzNx7kb70VQ1KH1/4Ad5mVE
         VJwYkQ0EFbEu9F+GOdoe6oe54rtEtUIfNEpA5CHXMSeGLkILGjcWKNBbcd63CqhtIquR
         qqDmrIUYc/X/FMeFIWanPRy5R3RWtfeFnRKoeTbB6LTjyhUfHwSazKiwTFmD6wi4arcr
         zP9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797433073; x=1798037873;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N0JyH7ujFfzX1fbSb7NPaNEg0cs8YyvWme3OtPxv33w=;
        b=E1quDnNM+L6cd7Vx9RqKkyz3QZBiQWAlNXrG7TYsFKQ6U0DJW/aI7YxiDDFxb0X5mw
         4NL1JzWKJ9YAc9QYGWRyAJYOwnol2gzz55OqTLvKL6dd3Sd6+tXi8mL/tK+uw5CMgv22
         V86VX8a+xwE+TpPZQjlvt7BT1KRv52Ve2tX+rwETF023T3QbVEGw1X7AHSXE43Qd/auU
         Qk1fR73KWYytqa+dDE8BJjdAa2fCCok0rSFCGJX4IiWG/7fvY4/fJaOReT8PlQSIOQUa
         0z7Q1y99O/Es5XAcLZjmCs1uA/aEoqI0rm19D6o3BUBjPmIi2tAXAcf0Ou1rLaiosBuX
         6PYg==
X-Forwarded-Encrypted: i=1; AL+hErFK5XLb7WLK7wGwgxMYUSFJgWUy3dxRL/sWc4yRCJeY9q3k0gHRB2TLGNBUj4untWxadNZ9RGpj6P6yIBQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGCxi0T10y77vNo70bdDXiAgs3wpqcgn8UEu7Y1+W481b9LuMMq
	FlrJUP3kX6FBaR2P3BrPHsrgq2fUheaa8AXQcc91yp7N3j1piAomfPrkRxib3JrPI07I8dVXqsz
	DkVCNhpkllknq46d1S6bI49GXaJ3VGN8RsKeJ0RPNJpoTE2bDsGOLTIfDbEDrIMLlBw==
X-Gm-Gg: AZFdTZeulkXYyMbB2RRjZCVoLe1DOBSn3QxLssoNcKbRqonlXIgj4ypd7jm4spUn9lf
	TbuQMGqMf4YTCE373/XD2jC5Nb0DTDLPyGJq62rK/sXO6gzge8OinwPL0ImsWx7WABdrT4alJIu
	dTlztGAS1Ftm9e+gSA5sr0dAh2s/SdnCEptnRY3DjRTcKrPlEVcXjeFcgJYcB1G2nWf1ou10foO
	z/Y1x/eQjy3ZWMtHDk+3qvzDARkBRpBOx+t83TuWhCqpkEk0iMWMvQ2xuo/zEFVRmhNKiXIC+ME
	6z8ZESSXq1xsiACVOrx6iHPmAON71WjV4zRXamseo62SoYtJ/N58shvPcK12PebAHmWaEANpZkv
	lvEH67DHSkw0XZLKvqTFHjqwslKlnavbVgBsvuo1jR03j0Mm8sfOAF5+Xx9C9FUI+uwqoNHF7SZ
	CmMIAKwwc1s/hPqw==
X-Received: by 2002:a17:907:cf88:b0:c52:7560:ba91 with SMTP id a640c23a62f3a-c567520547bmr192264866b.44.1797433073603;
        Wed, 16 Dec 2026 06:57:53 -0800 (PST)
X-Received: by 2002:a17:907:cf88:b0:c52:7560:ba91 with SMTP id a640c23a62f3a-c567520547bmr192259666b.44.1797433073127;
        Wed, 16 Dec 2026 06:57:53 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecf0absm86529766b.57.2026.12.16.06.57.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:57:52 -0800 (PST)
Date: Wed, 16 Dec 2026 15:57:49 +0100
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
Subject: Re: [PATCH v16 43/58] sched/deadline: Check the runtime of a task
 that comes back runnable
Message-ID: <ayKm7QFJvKbvULDz@jlelli-thinkpadt14gen4.remote.csb>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <1d8949e5d063ea594c3826440b222ea73fe1ceff.1797258820.git.mathieu.desnoyers@efficios.com>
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
In-Reply-To: <1d8949e5d063ea594c3826440b222ea73fe1ceff.1797258820.git.mathieu.desnoyers@efficios.com>

Hello,

On 14/12/26 09:44, Mathieu Desnoyers wrote:

...

> +	} else if ((flags & ENQUEUE_CLASS) && !is_dl_boosted(dl_se)) {
> +		/*
> +		 * The task enters the class runnable. It may come back before
> +		 * its deadline, with the runtime left from older parameters.
> +		 * Check that runtime against the new parameters, as a wakeup
> +		 * does.
> +		 */
> +		update_dl_entity(dl_se);

Thanks for fixing this one. Treating the return like a wakeup makes
sense to me.

ENQUEUE_CLASS only exists since v6.19 (commit 637b0682821b ("sched:
Fold sched_class::switch{ing,ed}_{to,from}() into the change
pattern")), while the Fixes: tag goes back much further. Could you
add a note for older stable trees, as you did in other patches? They
would need the check elsewhere, e.g. in switched_to_dl().

Reviewed-by: Juri Lelli <juri.lelli@redhat.com>

Thanks,
Juri
