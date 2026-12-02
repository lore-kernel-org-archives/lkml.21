Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796171397;
	b=SK5cmOLp5UswsemP2vFp+DQ/xwE1nVMDvige2kkCJE/kjZjxNpT1kLCPhLonYxzkIg3Y
	 YuYJfH/vqri1y2jcDSHMR5CP2GvFLMhL3f51Bgfk0PxgDmQA4NwNaVt4ACZBSIo4l7Sez
	 Cdw4Xw4PlaV995NW+p211iFJnqnAHRNBPYkDzOXlAokWoYtJJAe64ZbJ9GGmC1HI4w1HH
	 xTCPbXD9kR/Gbnzp0ZbSkjQzNsP2j1G0apq7jjyyCzg1CiyVMH4yzaEyKkgzjaUTv02gG
	 pnc8HrCU2atLG+C1XtOlf6Tzu/7sJXhsQMBWlph19Ful/q8p7M+tQn53Yt24L/QY33A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796171397;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=bjrCFZxtgKaJ2DNtDu8vb3/QMlWdiPnR2opdw94TP8M=;
	b=bTT1otc7d/1fsfnxS5N+PMC6hhmWzwmKBRHxxX/rqBZ3+eKfR2sulpJ+V0xorbvlNJy6
	 64JOzKeko41/g6tupHnMfSFJLrlmDHp9cJ8CTDDrVnMy1OaLQbEStCxdbCH+HNdCIr81/
	 ih6h4f/HIDR5JK2Pa0AL3gHMeU8VdQQJYBlIXLpxc47GLafYaIaj83FPVwtKGufQaK0PN
	 kauPYu1MbuuEsJeMBLjtGipS5VM8oxbxCqxEmZ+B1AiB3uRaIJqqiAQgiVwKfDPIYAw8J
	 NJlI40OJkTMtE7pAR5fj6g6Y/pk7aivE3r2PH3beA7+7lNyDXP9rKr2zpC7i/yywPhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GOkZ3Gwv;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=iw9Xn8xh;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 095F8606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 00:29:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 095F8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GOkZ3Gwv;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=iw9Xn8xh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796171396;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=bjrCFZxtgKaJ2DNtDu8vb3/QMlWdiPnR2opdw94TP8M=;
	b=GOkZ3Gwv9cncrtLRGkMC7PLZrXkRDPREMSWMwLwnI6R1AmtoE0+64Sa4EMRZa1AVZV/EDk
	5jmfvUyecApQvpFnOBB0XOaadSTsuOtsN+gml93EJ22nHFslFzKfEOzzp8DQpqDmXXJ0XB
	euGuJYJf+rwMbxJWZdWKGsrB5nfUmdA=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-368-pcm3URfyMAqbf3DeSgWvPA-1; Wed, 2 Dec 2026 00:29:51 +0000
X-MC-Unique: pcm3URfyMAqbf3DeSgWvPA-1
X-Mimecast-MFC-AGG-ID: pcm3URfyMAqbf3DeSgWvPA_1796171391
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4b9fde3044dso91120365e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 16:29:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796171390; x=1796776190; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bjrCFZxtgKaJ2DNtDu8vb3/QMlWdiPnR2opdw94TP8M=;
        b=iw9Xn8xhHcCzCsAzR8hPXaHtmBEJ4AAZf01l0IeNFxPTS3jWnRbxGtVHD6dygX8Q2U
         BJO0Ry2y7tINDNwRAUJlfhoKlXMEyUCoIkjilyQ64KvF0omGjYbymA/oVFfe9gAqjD7i
         7xjowpichOpOR9YxL6sA/0hsJWGSMQHi8umrVnOnwbInEOrDfXauwFySdbUL9hB1ib1u
         S1I/wypfvWtEToxUG3wZpjOJSl9qTrjywiZyEqwrF41nzUbWSnQTA1zSMdtN1e90t+xj
         dM2C7zSkQWU/aCinMoZorqcnjxu103SNWvO5z7N3QR1bi3ayG02RBU9cetBzofO5Y3OV
         CWBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796171390; x=1796776190;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bjrCFZxtgKaJ2DNtDu8vb3/QMlWdiPnR2opdw94TP8M=;
        b=xC7n6GYShYBBUIGRnbG9jaZ4MSy5iZMGjDzduEvz7G8/5mw0jvDzAs6hieFCt6J3u2
         Xncpi/QCBpcUSsC/UGANjvjVXW4/zSBnsuMSWNkw6ufBHOPzcOVEiBy2MzWTKFO0EjDt
         qCx+FREPjUYr1VUN+na7OQm5ga41EeTyUQhvVDIqozYke6R90uyQSvU29F8KewfbkuVK
         rVEf/DxG7UtAh/KUcF2hgfd6HSscjlI15ZmxRd5vh4niQBGET3tfup5xwn1ztOxl6yMt
         qgWq36uoGIy8UrRz7TMBFh1TehoTfOK1zrOqJ3aWV2GJZTi5V/G4DIZz68bNV89ehvSJ
         SURQ==
X-Gm-Message-State: APuU4Z8kOwal0VKLm+BQmqZPPjbBfmGa9UgeEWbsH+EbgNmes13684Ns
	Xe0x/p8NkzXVFZGTN9Z2Wpd3HAiUE8KtcCvByPw5TfU1h7zZuMFva2imJ7VWTKUmly/sOZtQ/iU
	rkGn1/shBfGwcRQMb8rAFv01eYK/MC83dZYqC6aANRIba8gJfYK9s6ZrUvv+u8ZcbIA==
X-Gm-Gg: AZFdTZdPCLU+QTUkUDylrYn7avz+oMM2MNIP+IaAz0/Mg0bjJ7uebAdHtqo7WwWZpEY
	PqeVVMoaQtFhE7DjruflNxW/AvaZhyxLgxu8Xd7YFac3AMQJ88FPK4bjI7tmgOpi4spUNxUg5X3
	wpsEm/Jr6k6+36x3zJUnn8XMwVZL2eFrVbNhu3j0LeB50foxgCbFKoFQDDUbNqjmN1qrdtwQIDd
	ikkgcXOZJn0qS5SZxfP+vtW8boP03v8CUogjXEDZKvvHzQtgDiX94V6oTTMgARBTDl4oEtMKN1s
	AuvpzCIKz4tCvhb8aXb3jRcWUxpLFCA2tg6RqeDq8dJvU+HSDvBUhMXy8ZBZvLUZtCVJ0jzBB32
	8j3RV7QcmBNe9O1Kx/BeptYbBuFhPmWpL2n6yT0Wzig==
X-Received: by 2002:a05:600c:a117:b0:4bb:a5e1:7497 with SMTP id 5b1f17b1804b1-4bba5e18d83mr350522365e9.32.1796171390630;
        Tue, 01 Dec 2026 16:29:50 -0800 (PST)
X-Received: by 2002:a05:600c:a117:b0:4bb:a5e1:7497 with SMTP id 5b1f17b1804b1-4bba5e18d83mr350522185e9.32.1796171390284;
        Tue, 01 Dec 2026 16:29:50 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1529:2e00:86ec:bef7:c309:ba1f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6bb989b3sm73694343f8f.51.2026.12.01.16.29.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 16:29:48 -0800 (PST)
Date: Tue, 1 Dec 2026 19:29:46 -0500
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
Message-ID: <20261201192254-mutt-send-email-mst@kernel.org>
References: <5663e1035f52f0b358710721c1c77e5c73552a2e.1796135892.git.mst@redhat.com>
 <DN9T701R1EG3.2P5CO3XIJLEQ5@gmail.com>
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
In-Reply-To: <DN9T701R1EG3.2P5CO3XIJLEQ5@gmail.com>

On Wed, Dec 02, 2026 at 12:09:54AM +0000, Alexei Starovoitov wrote:
> On Tue, Dec 01, 2026 at 06:39 AM Michael S. Tsirkin <mst@redhat.com> wrote:
> > Add per-ringbuf pending count and wakeup threshold to coalesce wakeups:
> > first record after idle wakes immediately, next ones are batched. This
> > reduces context-switch churn substantially under bursty traffic while
> > keeping latency low.
> 
> Sounds like your tracing tool is simply inefficient.

Oh yes. Yet I don't have control over it.

> No need for kernel changes. The prog can do it today.
> BPF_RB_NO_WAKEUP, BPF_RB_FORCE_WAKEUP and bpf_ringbuf_query() exist for
> that.
> 
>   avail = bpf_ringbuf_query(&rb, BPF_RB_AVAIL_DATA);
>   bpf_ringbuf_submit(rec, avail >= wakeup_data_size ?
>                           BPF_RB_FORCE_WAKEUP : BPF_RB_NO_WAKEUP);


This assumes that every bpf program is tuned for every hardware box it
runs on. It's not gonnu happen.


> 
> pw-bot: cr



