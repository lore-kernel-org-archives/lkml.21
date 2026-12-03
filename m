Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796281251;
	b=DctGSkBOEgPJL7uoJ9sntZ2h7vCi1FV+2InbwhlfxMVjQ7fce3gj03ORMjhYepR1dyQI
	 qBLh0bOsuRpMPmXkzoFFHI6Dzdmo1Sp2pOnnZeizczTWhmCTlLpjPL5fxMdeSFQaK6I15
	 xC72S8sT3SyPcwxl6zQHxnqwgoa2u+J5lNRMDzXbaDyZv75T2hirpWJsMJaP+fRZqgctI
	 JZfz3JJjKpaMCSzuxFmiN4Q5BHZZbXb7wQlO7X1izZ7X0YFRfEyzMBHSM5RDyrC0gouIv
	 tZAZ97+JLre1C4Nl4kbxiquH41nIdT2m4g4T/RzaL8rGyHu205A19L4cL4Oc/fNQnmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796281251;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=mBWR4e+pkbd6v3n5HccfmvKH94s26ziA4pxptFF4qg8=;
	b=grN7qDdOjJM+1E483YhZHZCTznxlYbxv8ELr5C1PWQBMjSVSccn5eMXNhNyfK6ZN0ohu
	 5kI9qrmCbBv0bg6tf7D19OdTwvOnJEWQS1IYMWPhTzcJSLSBP1h1caofATeG0cBW9Vj6W
	 H5Z/zhL7yEClnI+wkHnnXDxUrJOJ8tB6Cu1XSmTZQ5fRM7s/0S4i5A/bEYk5a9j5whIn2
	 NCi9NxQGkCXxF/MNId3Udk74bAc7+a+C58N1ZG74ZlK7BG0d9I2/fCyu38jWP9x783ZMu
	 j9/Lv/N632rfstzVE6ui/T5AW1I4UlNN6eg7JcnCdu/Hr3YRqjbbnXQGyyER7c7EbmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=aXrKYv9x;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ECi7hWKK;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51591606A336
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 07:00:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51591606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=aXrKYv9x;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ECi7hWKK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796281250;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=mBWR4e+pkbd6v3n5HccfmvKH94s26ziA4pxptFF4qg8=;
	b=aXrKYv9xiF3HOBtiDUnVtqFu2ephz7AfucsntsI6Rz7CT7Nhqq6AHfY/ji+5erQCPZTQLT
	70bCTSM5j7roWXixJqR/7VKxN6PneV3fzXn+vDUlK1oGcLdjPCB9og4Flks9Bkfg7H1YNg
	zbhsZV3xweeYYDHQYdPynu8O47QKOmA=
Received: from mail-ej1-f71.google.com (mail-ej1-f71.google.com
 [209.85.218.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-663-2671COnuMD2asWwMcoO3vA-1; Thu, 3 Dec 2026 07:00:49 +0000
X-MC-Unique: 2671COnuMD2asWwMcoO3vA-1
X-Mimecast-MFC-AGG-ID: 2671COnuMD2asWwMcoO3vA_1796281248
Received: by mail-ej1-f71.google.com with SMTP id a640c23a62f3a-c50547b4992so1014671366b.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 23:00:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796281248; x=1796886048; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mBWR4e+pkbd6v3n5HccfmvKH94s26ziA4pxptFF4qg8=;
        b=ECi7hWKKy6BA6qqJG6gt70BvwDtEm0o8NMVoeKT+zBugzBtkPk0PwDY0kPZWNxdthk
         Vw1CzVN/qbrcdt0lmMvggNxWjs091kxGpnYWxt0Nu6i6S6P7po0pByWt6l+HPR968H7t
         Ah4YeUWps6d3wDlRkttKCFI5RKYD6lR9Z787k2JvIQAJtHyhZRKPRQEY8FmNkfD91nMD
         7cwyZq3kqOg+VuYMyTgiiStMUJsD0jUGfDx2H160nE0JErqyUxu5uoUwis6Yn5cTnm8D
         lp4Qrhl81ULg/1ThnRLHL4bmWRGork67v9xroJ9db0m8VtihScbBY9uPF61xYq2SWfnH
         +GXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796281248; x=1796886048;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mBWR4e+pkbd6v3n5HccfmvKH94s26ziA4pxptFF4qg8=;
        b=si0pT1igtPZiBOWMJhmpxAFHd311AtoikEVkGjrnokyHqQlcoC0Fm3V91JxqFXSrGn
         GqJyXw6mkckCiPyOauGzccsZ8sdM5bidGP8FiG5DVHmBLNBMZc7Za1d8XzX2xYzmEanX
         hbki4PG9RYL6i4chFZ0PCxaYSY7+NsmvNs4pH3/7A94Pk5ugP8JoEc1GxFzKPa1y8kKF
         Lh9C1cFRPOS/q3N0y9eYb/ZNnX/dPZTs8VnFLDGuUXi7+uWqok3KWFc7nOj7YyWYgCBX
         rufewYYdb35pTRrKXFYSeYwzO/kUO/Or5SQVSN/VYmjie1RQ4UlRsmA+s22U34zd34VQ
         9Uhw==
X-Gm-Message-State: APuU4Z8OWel2TK6UW8IJQihSgdT2ltxpSLOBO9LHMIzxwW8JbDudzb+2
	E+rZMfY9WVppbx1mrvrFRb85lwGAoVW6TZVAyj44UpawwhowRdxj3LOyZ6KiYG9IH1AW4NG1LBp
	zUuiUVrcP30mIVkzHQkPQPeMPXbumsP6IecsU2nI1s3VknvGYn1OvPLhNCyeDwqAKOMpvmNj5vQ
	==
X-Gm-Gg: AZFdTZfr66tSdQ7l2WulumoQV2IRqeSX+bZY6t5Foc+fScmc/JJmByoMRFm30JCQNFv
	atQq4bdWnzbSG+pStF6IY3uGbpGgHka5icf/SdF9kJYTt5EadO4t981ifCLiYDBOH4JqCx+LjDq
	FdVZMyp6z6iyoqLKUv/SEShemMroYMKMUDggxcgMqdWom64oWzJOz+OQtc4P6/7HhT7e49nSGuM
	OCA9KYPEskQp9cZPc0L7ADNFaQINKmuYggeBhO/pDDiGiFg3uYoQ3uYH10wmn3jrnyA3rmY/BIT
	eP4wPKcyWxdVkIvkEVhhqAVscNSfoih1oFzq8+lmWeQ2cltN0MU7M0Sbk2MfT7qTkohzAxEvd+i
	M00iLYufencEjEYq91ke1BUgbeBJxyhusEwgo6qH0sA==
X-Received: by 2002:a17:907:a712:b0:c4d:a05:a2e4 with SMTP id a640c23a62f3a-c513a9ae26fmr3170918766b.20.1796281247453;
        Wed, 02 Dec 2026 23:00:47 -0800 (PST)
X-Received: by 2002:a17:907:a712:b0:c4d:a05:a2e4 with SMTP id a640c23a62f3a-c513a9ae26fmr3170915566b.20.1796281246860;
        Wed, 02 Dec 2026 23:00:46 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:153a:4c00:6468:7acf:febf:a046])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5248eebe17sm42536366b.74.2026.12.02.23.00.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 23:00:46 -0800 (PST)
Date: Thu, 3 Dec 2026 02:00:42 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: linux-kernel@vger.kernel.org, Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Song Liu <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>, bpf@vger.kernel.org
Subject: Re: [PATCH] bpf: ringbuf: add wakeup coalescing
Message-ID: <20261203014921-mutt-send-email-mst@kernel.org>
References: <5663e1035f52f0b358710721c1c77e5c73552a2e.1796135892.git.mst@redhat.com>
 <DN9T701R1EG3.2P5CO3XIJLEQ5@gmail.com>
 <20261201192254-mutt-send-email-mst@kernel.org>
 <DN9U4ZGYM9RU.1E1JG2E31R76O@gmail.com>
 <20261201195613-mutt-send-email-mst@kernel.org>
 <DN9UONU9XA39.1482A0DDDYWDR@gmail.com>
 <20261202020853-mutt-send-email-mst@kernel.org>
 <DNASS50ALPB1.1MW0MMZFIKO4L@gmail.com>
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
In-Reply-To: <DNASS50ALPB1.1MW0MMZFIKO4L@gmail.com>

On Thu, Dec 03, 2026 at 04:03:09AM +0000, Alexei Starovoitov wrote:
> On Tue, Dec 01, 2026 at 11:19 PM Michael S. Tsirkin <mst@redhat.com> wrote:
> >> No. Not every ringbuf is a stream of samples.
> >
> > Right.  What if I limit it per type or something? Can make it
> > palatable?
> 
> No. The type doesn't tell a stream of samples from a one-off signal.
> A ringbuf isn't tied to a prog type either.
> Progs of different types can share one.

Right. I don't have a better generic idea, to be frank.

> > Shrug. I didn't write this thing.  So what can be done about misbehaving
> > ones, that hammer the box with wakeups on every event anywhere under /?
> > Any idea?
> 
> It's a wakeup per event only while the consumer keeps up with the prog.
> bpf_ringbuf_commit() with flags == 0:
> 
> 	else if (cons_pos == rec_pos && !(flags & BPF_RB_NO_WAKEUP))
> 		irq_work_queue(&rb->work);
> 
> So slow down the consumer. Try cpu.max on the cgroup of the tool.
> Once the tool is out of quota:
> 
>   prog                               consumer
>   rec 1: cons_pos == rec_pos
>     wakeup
>                                      throttled before it reads rec 1
>   rec 2 to N: cons_pos != rec_pos
>     no wakeup
>                                      next period: reads rec 1 to N
> 
> That's per box and per tool. No need for kernel changes.
> If the quota is too low the ring fills up and records are lost.

Lost records is exactly the problem with this approach. If I wanted lost
records, I could just stop the monitor, see? What my patch does is
basically like NAPI for networking. This way, the records are not
lost.

I think I will just have to carry an out of tree patch for now.  It's a
bit of a hassle but hey.
-- 
MST
