Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429422;
	b=pXbq+eCogAAqAoNYcKjDZol31cwXtbP1lxuMHScu5dYOgblPP19rN9+2cXet16GMZWqO
	 5Eqelr6igylagQo+TPSjhXSoLbooUmt4KNk+4gL/jqg5aN7ymyNyIOg6dxAn3MNQAtSDl
	 6aaXyfuYipm/uwUUObzhm14KEfknRsv9dccbT/CpHYROjrhwpOlEZj+xAS9Tohuled/7N
	 6T31Fn3liLD2wXPvEpDAQuGJ92fjE+3A2b0KrFEeBqMcIwIZM0nvJWZr5boQ7CRTr/uty
	 23WodMvyQimxQuutJZc/yfR8Xqic+p3v9TE8sSCXsMKGgU+WrRL61EX/19rlTUPJAfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429422;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ZmNjBmicw2Z0BI8qr1sD5uFMuI0kXKMSmUisHjSRKMs=;
	b=Mwzf3BL23fS4CWPqGkMpP9Rdq2MAJY5gLQMdD74C10kNbbwHaVV0rGQFfsi0WXhRXCu7
	 MeYRRHtBcOBhBTbYne9gVPPSBbxKVXPaH/5X9OUzLWq8mnEXx0rkYG1D/IYNybbVG0KXg
	 I63DFPtUxLJmCNqEnNhY1uI6NF7KNfzBjXHhU8BEbQJ9p5J0pLssXMYaWNPw5wERzr1/r
	 T5bc2M8fn9+fhLTNDvBK2v/yeIqGoL3Ot34QlnhH51MhI35r++u5TL8IExhkQifa2lDrL
	 eYUvym+s5zi40s5FdJpHWmlxpfjgqRZi8OE4ElGj8R4Gm3O+UY8+wIT2gi+ProOO4Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Tg8UvC1F;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=amCl0UDS;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48CFE606A331
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:57:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48CFE606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Tg8UvC1F;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=amCl0UDS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797429420;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ZmNjBmicw2Z0BI8qr1sD5uFMuI0kXKMSmUisHjSRKMs=;
	b=Tg8UvC1F0TvpWrWTb3Pn/vYazZkOgiVVCSsU6JbTGoVRdQcm+eK09ef2kUzoytLohq3kCW
	4SkLIBm9OI5+sB/BKcD4JxFLO0nWD7BGgZ9oyiIyHj7KNJM5BBDukCacQ9MpSRP+65pVeD
	uFnZrTVW0f7jsTirh6k1G/GMWulK5/M=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-130-YMxbpHoCOvONjrlTH-Hx0g-1; Wed, 16 Dec 2026 13:56:58 +0000
X-MC-Unique: YMxbpHoCOvONjrlTH-Hx0g-1
X-Mimecast-MFC-AGG-ID: YMxbpHoCOvONjrlTH-Hx0g_1797429417
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-49337a224a8so1326199f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:56:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797429417; x=1798034217; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZmNjBmicw2Z0BI8qr1sD5uFMuI0kXKMSmUisHjSRKMs=;
        b=amCl0UDSQ4dVJisaFX2YG1EmTEeQyW0YDJcExKGuyybclucGJa6Yd49EejJWr/6O1c
         bRGh6oy0Dvg6kXtl2w+Ts+jYDdk3H1gIwg5Ffz4sIOyP988KJVsJWVJyVRG8cFM7BQ1X
         bYPpmcyrmf7NVzx5b60VdBNNSZOafq4Jdyh5y5Lq6kxXmzoheNBCkOBC1l8k/LRQEukM
         gKHFMIRQ3qBheCi0o5xH13GqUsQwCMK9Kj8yM7pLRReFRjsdsoIUY4u7NrXZyDgZMHqp
         sti/B2c+r+81wqSJZf3GixvPwr0AeRbASdWgkLEqljuRydrg2N5pFgR0MoNRP3KvEtwd
         m5Pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429417; x=1798034217;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZmNjBmicw2Z0BI8qr1sD5uFMuI0kXKMSmUisHjSRKMs=;
        b=NVavFDOP2aFluFW3N0H5ljShcsTw1L6eOKQx5d9+quFpMVL+Vw29+8XRf54HQ2r/W7
         BFjeAITt5Y/X5G99qE1by9UerVuuU8djTI+odLOiDpDjRLH1jLQMI7XkxwmhJt4EAUnp
         sT/pe+oUA5EsXfG6FEA5qEvbbuWie4evfNFIK+0nHlGbahesT9TG9bQ6Ib1yr9NC3s8h
         f0sWeMuO9p18XkX2dYgDPD1gk5rOP9V9SgMH9aTNGaAff8w1ON4+z4c46lVct74z0iKe
         86NW/ux3aP5wXSmDokHvbwNIPzqqYWN5cfA6ERaCbr+Z3vJFfXQEMbvWaZTmTcZuiSzm
         Uxkg==
X-Forwarded-Encrypted: i=1; AL+hErGu9QoJwbAnGl5ErTddjaNUR8cZp5jdra71c91H8uZnfysr59cSansWO3FbdErSIQU1oMJn7mYjEqLOIQE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJP81BNSCXJWhA+SHEW8hwwOe2yhMobXIy8QnAMxa+PaiDztRg
	QZ39AVgBQTNY7Hks5dJ5GpvUPoJzcG9vpavPn787lMpjKGzzWWoy47nGH6qfG0aTbWFJ9IYSxXy
	hhDuleh10kRTGiUbTTS2Ab+3f9+DtH5nKUSn4VV9lZcnr7dhwNabwmLmkVux9T6R+5w==
X-Gm-Gg: AZFdTZeLmqQXsQzqMs6GnghTkWPSMSVG3/7JtwupYarpshnSEZjCqY5wzCTlZC+09c0
	E05Wtn2n4iEfB7fGL8bLoKGorU2Zb24BoMAh7207VAl8vltcD5Mm89nHaDfmciwfz6qBuzIrb4O
	wSxFQlf08qwjOWejOD+duAYHUJuUlVAMWMbGg+lqFMJ5dUuXsA5RMNmTrIe+M5jpcXVMCvUZ+ak
	O72Egw/njxTLpedA48GTy/gMh92hwd4B0NHuAiFAPX659fH/9f7dhVWNcMN0wn9Om9TvT1F1Zad
	7/KnXDXTjVSBYD1JTyGUXU79hJ6WUkbplSf+61nt8gFERLotQznLtgrN3ztAkFYFwntH3KfEDbb
	vzCw0bltoBryujpBwQ20q4rjxi+Gy67hYZ66OtYe8crwOVy0nqPU8VbpG3gTtUFkn9Et8FhAw5k
	yX/XNtTUU04tGQ5w==
X-Received: by 2002:a5d:5f90:0:b0:4c9:845e:7722 with SMTP id ffacd0b85a97d-4ea596e8d83mr5254870f8f.3.1797429416903;
        Wed, 16 Dec 2026 05:56:56 -0800 (PST)
X-Received: by 2002:a5d:5f90:0:b0:4c9:845e:7722 with SMTP id ffacd0b85a97d-4ea596e8d83mr5254840f8f.3.1797429416558;
        Wed, 16 Dec 2026 05:56:56 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f27bbsm5628899f8f.48.2026.12.16.05.56.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:56:55 -0800 (PST)
Date: Wed, 16 Dec 2026 14:56:53 +0100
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
Subject: Re: [PATCH v16 02/58] sched/deadline: Hold a reference on the
 deadline donor of a boosted task
Message-ID: <ayKYpSuAYeAFbvHf@jlelli-thinkpadt14gen4.remote.csb>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <bc7a9cfb2d6661aac7873435e2377f0f8096603c.1797258820.git.mathieu.desnoyers@efficios.com>
 <ayFRhPKS_LTS0dRm@jlelli-thinkpadt14gen4.remote.csb>
 <98dc3d7f-9dd3-4c31-8ce3-a83a971f833e@efficios.com>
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
In-Reply-To: <98dc3d7f-9dd3-4c31-8ce3-a83a971f833e@efficios.com>

On 16/12/26 08:48, Mathieu Desnoyers wrote:
> Hi Juri,
> 
> > Reviewed-by: Juri Lelli <juri.lelli@redhat.com>
> 
> Thanks! Besides your comment above dl_set_donor(), the message of this
> patch will change in two places in v17. Could you tell me if your tag
> still holds?

Tag holds.

Thanks!
Juri
