Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796195980;
	b=1Nc7wCFFT5J0l4iXwBvsDHsmS8teoJc+NwLXTloBhMJUslLultjn2kZHWhAQGoVkc0Rj
	 Zw5X4kTzjKa4vE8sIG2QBMfFloIqveaSLbLkiCnleNU383jjJYQS8afM2nJKxYWJSYlqB
	 FI0isoBdfILXDYtUaUo50WQSte9v226tosh/kTXrTRfJxR3D5G2Z19j/I11Zu699+daP2
	 KBXOAjXktMwM+jRtbSHdKHaO0rBmImQDrQcRECpLnXyQ6Cf11Ng44odX5shaQfwwDAQaI
	 tsDMj8+Is6Izg1ZOehaDfPuwGYWPBqNBzFX1clpZVYFU/qxC+aNg8fUI1H3hitb+PYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796195980;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=uqepqPcS8grCDkdu5E8MeKXjDJtMHoC8ng5vcvFMN0w=;
	b=SXnUFLsQDt1Aqsf4TLA3mVvW3qMb+/BpF35npdgf3P2fTBw2MXGogWlvIDJWO+4dMGU+
	 EdhWD0A8MDHsNE+GHXip9l97h/UsjkEYub+wjd47XjWIpcD1o49P30YNUPFPYvnSK8CbT
	 6veAA7S4ugu/PnVAbcfDrw8RpFripo85eebbMMSr2FmPsHGPiiNhIJ+muoEgMvuQj2Rgz
	 KHuRqVq5WZ/HlYXgeJL790txkwLHlkFSYkr0npW73SGNEUPZoJpitU4+zpTKoCF5sE81r
	 eaftj/waDtWASqydohMCzGXsrwVw/OTiBpnw/24ESQpXgSJoyYAQxLmHQ/9jdOJipgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OKngqpvp;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Z6j+EROS;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86CA4606A32E
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 07:19:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86CA4606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OKngqpvp;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Z6j+EROS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796195978;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=uqepqPcS8grCDkdu5E8MeKXjDJtMHoC8ng5vcvFMN0w=;
	b=OKngqpvp61o2ba139FW1TMXpO2myTI0xdB8HIBCuwHSHCtaW6aF4wnJUB/YdyhBpJxQQ4H
	5+l1JefWjfUxaJKKiJnOfLK6ssW1N3Id5hD7DDaZjP0nk5L+AKQfGHDDjJ94/lHQyzhCFi
	OIz6neYE7NYJaE/K+5BDUSN5z89PB5E=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-696-NOngjqgONIqHz6jrHd4BXg-1; Wed, 2 Dec 2026 07:19:36 +0000
X-MC-Unique: NOngjqgONIqHz6jrHd4BXg-1
X-Mimecast-MFC-AGG-ID: NOngjqgONIqHz6jrHd4BXg_1796195976
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4ba078abd78so88035595e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 23:19:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796195975; x=1796800775; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uqepqPcS8grCDkdu5E8MeKXjDJtMHoC8ng5vcvFMN0w=;
        b=Z6j+EROSgyc/OCxmgyvJYeH9tntkOS4HpK9Bupf1h6Yy6l0SeDGxaeYJUscwhWxFpO
         9D6yG1bqY0qcEcELfZsmRJq3gfFf55mCTK0H1jNH74IIyoyuqNBGuON71pdYS5mkIkEs
         k4qZiQ/5FzHwBCwJNV0670N5Rq/G5hlJfdPu8xACmDBFwRqwu6GoFzUJ3RmGuonokAVG
         JbIpf23LvOcGSutM9/QRWHF0Riqyz1IKZuG4QBWqYMvwQ280/oc0OT3mKs8BWQE2o3W7
         Svm7nnAjLZKUDxkb5+AuwMIIyKoxqM3eRyiM499qh2I4+1u3i1PW0g8x2MrHXWbMS0qG
         1U0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796195975; x=1796800775;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uqepqPcS8grCDkdu5E8MeKXjDJtMHoC8ng5vcvFMN0w=;
        b=VMBvENyp71MLGVRUSoFD6H7c/vyU9efp92u6ZXmETeBs/mXtgmzuWtH+MdQTq6B3kW
         /xH5fhGCIJPe8l++7Xg4r3wN/i9u2PBT7KHiBjwLo7gxsdNsdSHYPCQk3NLZSqZT5EZ8
         3buOKssGDlm9JjezYk84Uj+Pmylm6hoP1vk/+FkWgQQZlZ3iWqY2/CfBOzFY00ui6YlR
         hVxyLtV6MVCbhdcqcPhHDocY7B9fP2e9JLEHhwwzJLe3YZm/l/kt/WcjA4lI+tDQFA0q
         flvciKXpemexlH+knw0jKDYdbz/XfAQCclmBqtY08YJEYFhOGkHC6EIWSAIbUWaJR5aB
         8zRQ==
X-Gm-Message-State: APuU4Z9aK4at/UY3s35FcoyQaaiwPPqLgP7isW7zTzPbdkqE0BydLhqj
	uT05Dna5xgqRzRjbhZsXq4whMImy8PIGjcU3ju1grmDedCLJ/tSNJPFxYrBqOEXPPsgQXReAF0z
	oc3yeaoZ7dKZbOSU2Zgeb4krAmPMj0EjSa9auUToIOlGFzuTlFC5g2zoSBOpbhCLLRQ==
X-Gm-Gg: AZFdTZce5wbeTxs9sGRL3fMsVRGng8ec3LL9azonAqVeKDIPbCo7inGB+y+7LO3xEo3
	7VdxtlD4Hdty4aZOjMtLdUlpMjFKZMHLhN4+tGuwP/xTM9W4GTFYgAuiyRAxN1Q+tR6BOb5MkhN
	7gb2Bwg49j19vvuHUbR+NHDeFilZ56nM0w2oCDfM3LHe1tSy+X5RwZ63J3CrIeuxvw3xwi2dB2A
	ZYc4RRsHcp8yZsViQKg03Rbpx9Q8KUWzizoWLve8lLjvR9lGErXd9v5KSps25zePgWMN4Tgz2sS
	33d+f3O7Bi/tk2HX9wtH8X8zzQ3e0o1UkINHcVgxqM5fuoijGoag83ECHWwv56HXpK+kchwRdT4
	fjccutYDQowh+VDq0can3jRHlkuCwtjU5c7IEXvvYaw==
X-Received: by 2002:a05:600c:c092:b0:4bb:a5e1:720a with SMTP id 5b1f17b1804b1-4bba5e187bamr395699125e9.15.1796195975428;
        Tue, 01 Dec 2026 23:19:35 -0800 (PST)
X-Received: by 2002:a05:600c:c092:b0:4bb:a5e1:720a with SMTP id 5b1f17b1804b1-4bba5e187bamr395698745e9.15.1796195974846;
        Tue, 01 Dec 2026 23:19:34 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:153a:4c00:6468:7acf:febf:a046])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853368d3sm1033697625e9.1.2026.12.01.23.19.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:19:33 -0800 (PST)
Date: Wed, 2 Dec 2026 02:19:30 -0500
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
Message-ID: <20261202020853-mutt-send-email-mst@kernel.org>
References: <5663e1035f52f0b358710721c1c77e5c73552a2e.1796135892.git.mst@redhat.com>
 <DN9T701R1EG3.2P5CO3XIJLEQ5@gmail.com>
 <20261201192254-mutt-send-email-mst@kernel.org>
 <DN9U4ZGYM9RU.1E1JG2E31R76O@gmail.com>
 <20261201195613-mutt-send-email-mst@kernel.org>
 <DN9UONU9XA39.1482A0DDDYWDR@gmail.com>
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
In-Reply-To: <DN9UONU9XA39.1482A0DDDYWDR@gmail.com>

On Wed, Dec 02, 2026 at 01:19:59AM +0000, Alexei Starovoitov wrote:
> On Tue, Dec 01, 2026 at 05:00 PM Michael S. Tsirkin <mst@redhat.com> wrote:
> >> The sysctl assumes the same. Its default is 1, which is what we have today.
> >
> > If you feel changing that to 8 is okay, lemme know.
> 
> No. Not every ringbuf is a stream of samples.

Right.  What if I limit it per type or something? Can make it
palatable?

> > I mean, I can do it on my box. That's the point. Currently
> > bpf can only have the universal threshold, I want to add a
> > per-box one, if some box is different than others.
> 
> No. It's not universal.

It's universal in the sense that the same bpf monitor is pushed
to multiple boxes all over the place.

> It was always up to bpf program
> and explicitly documented Documentation/bpf/ringbuf.rst

Shrug. I didn't write this thing.  So what can be done about misbehaving
ones, that hammer the box with wakeups on every event anywhere under /?
Any idea?

-- 
MST
