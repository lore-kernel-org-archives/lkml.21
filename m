Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796173243;
	b=WHSrJNw4RHXJWXwFq8X7y8dsT5dKiIT1GMdkVE4EyMc2zkaY3AnDMN7A4R84qzQBxFVl
	 yFgj8UBT7t1llumasrg5xgQUYLr0JkMXNKpIUELPQcQz5s3SVUI6eOItdLxe06H896ZV4
	 KUQ0zBIcs6Ix9DRARRJElgcRnsclWqrZFALWmCwaqxM409BFmUBT9xczFh7Fo8uK3OAMq
	 8th5ZBrmHpUQ2o2AmhkZrS8eJpUkB9tnmbbQqzA4FDC/bgxYZ1h236cd8ulcl+s241aSO
	 KRAro/Z3BiKTvM0VP0+2RdFLzVz1AT5ccATxD7aU9JVnbWatYNatYMnhJc7NYvwDSsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796173243;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=keGV3JDHymjCHl8w84EHTisD+KMGzTNiJXfVOah7mIU=;
	b=CIjhliZj2Z7i6cXX6uQttrbPqmzeoHM0+gvytVdOiyHmVnzKG95Ud397YwH0fBHlCCiY
	 7QRGJfdKB/I1eXFom/F96dLBYAy5ilDFRs0+8Z3TceSy9lUT0/CPqcooOQXgtXfXISEpZ
	 CoB/oLH2t0fTAvIhzgfgyklch4lWEZ5YBiI6f5oHJATY+6DXxL/VeRm/OMJ7KPfl+AeOS
	 qHtGSuGUzlFpwYqWmgI1M3SS+XeEX8EPp8BZwOADwECyX4P0KE7Bvz1tJZ+FxgML4ql5i
	 OuX+EFMLUh+Qzf5jSlgI8744vJYAUgrZ9isURqAkMWGfNVRONAmwVuHRur5QvjJmzCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JVVLGGPu;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=LbaLYA40;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCFD4606A323
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 01:00:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCFD4606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JVVLGGPu;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=LbaLYA40
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796173241;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=keGV3JDHymjCHl8w84EHTisD+KMGzTNiJXfVOah7mIU=;
	b=JVVLGGPusdo+QHXVKljAA6jxchA6nUUo6G1SShXfHcb5gb2uHOFEQymx7kefeX6BaFQCqi
	kuK7rIXtNiPAZlyrPT/aBMYIPZ/YFBzEt5CGWfQBqRAAp20B1MHERrMQxCFGxi/P92JaME
	iLL8AlDuT/lQJPd5wWEr1GtjGm3jEQA=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-323-qP3CjctQP2aR8uB6qzQzfQ-1; Wed, 2 Dec 2026 01:00:38 +0000
X-MC-Unique: qP3CjctQP2aR8uB6qzQzfQ-1
X-Mimecast-MFC-AGG-ID: qP3CjctQP2aR8uB6qzQzfQ_1796173237
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-48df02b91f9so7396801f8f.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 17:00:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796173237; x=1796778037; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=keGV3JDHymjCHl8w84EHTisD+KMGzTNiJXfVOah7mIU=;
        b=LbaLYA401wbgpXwJ7lxkOyJenp/5ZwixuxmS7XLN0HHb9IGeWkBamMqq60nphy04x3
         HJBjgyR5fbUnZGrP4xtJEUBtCaSKkHBLWPBuaWyn9AE4GZR5ViuSIBPIKs/m7RkBgnPV
         qr2urOBmmMRdra/Gi0xVUydJybdpsIg5ChWKGkKh9qGi+vhRlrd6Asa3/XBJem/1q2Un
         7dQL2QYjeJBTG2uQUV0ymhb9lznCHjq3klugDtCVyD3oVTH6Lwj58Fk1gbC6OqnQfe48
         QBlcJNrVJYQ/IIyQWn4qOlkmvU6mBYcpuXCJOnDicN5LQLmov6nFCYOuIXgdSGzZbjtq
         oceQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796173237; x=1796778037;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=keGV3JDHymjCHl8w84EHTisD+KMGzTNiJXfVOah7mIU=;
        b=QQ1cJehRxddV0AfPSAM56ayG13/UKy5hE+ctKd8tDXgL7wo7dF1jEZ6V3h3M63ZxkF
         0tFKvqj5wDQZIPYrC5kpMHT80G5wjwWTJeuaWFLq6BJ2buBgmix8pThdzlb6gqXcSlmI
         HEQh6A46BzeHTE7B0c74jW5TCcaD2qZAGfAns06LdCHL5S1Q5k4RHxFJofWiZr+Svcrr
         nHopfBEV6UWw9eLGLYIa8Cgw3RzTKq1KWQn0dtjOUZsN6VlYX2PJhhplmg5KJ9QAV1JN
         zMO3uamaQR5VYmuOCw0cpraIgxNkeLQZ5IkInlOGAXuq59zmfDK30Q1uhrQOLMgAglfv
         q8+Q==
X-Gm-Message-State: APuU4Z8SzwMJbNqPByTs1/AidN0arhf1T6Ppf2yGdNVqNIqlrN/EvbxR
	5scmeAKdXyNh5H7/V72JJ/okEX5YJ86F6BxfZV3ZEFNsRyWiPFeHy8wbRdt3BepqASP3ir4JACJ
	BVMRTl4G0pvlDFyKAG/ywitpu/5WhnfHPC/gZ+AcmuewUq3+Nwfc+Xb40v8zd1VwEEA==
X-Gm-Gg: AZFdTZeoOvPiHzGYjKzfxsCWRBaTryqb3YdZggNmzskWiM7CWJjY4SN88LwyvacM6Rw
	6MTcN263rTrRc5+j+JX150gqqsx3ZMD6Sta443UNc/Ht3ltKwxw4Gz7z8xmy57AtSaKeMDNpDwE
	MBa06RGQw8MGDd7eLSv16E9fUPlGL9YB4krwYzR5cpojF6wgU/TtPP+v4QrHrEvP4ZMm6+Olgtt
	EFBib+kS8CJkJH6Z8H3ODSfbHt+wXfhSZQJyVHRpIocfN236NWv7gmijNMeoZSPcjjJyALut3LZ
	1s60DpRkV2NxlwDpqher1cWcrIBEY7f5dMEj6Z3Ac1tRhUH10+JegWLNZkgg0pxM7DZoG723YTp
	xMDGnz7zV67UUdQj3Rtt+EZyyspzHMtm3guOOIfWQ+w==
X-Received: by 2002:a05:6000:2383:b0:492:aff5:da4d with SMTP id ffacd0b85a97d-4aa545e244fmr102676208f8f.7.1796173237144;
        Tue, 01 Dec 2026 17:00:37 -0800 (PST)
X-Received: by 2002:a05:6000:2383:b0:492:aff5:da4d with SMTP id ffacd0b85a97d-4aa545e244fmr102676153f8f.7.1796173236630;
        Tue, 01 Dec 2026 17:00:36 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1529:2e00:86ec:bef7:c309:ba1f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a680483sm74264031f8f.28.2026.12.01.17.00.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 17:00:35 -0800 (PST)
Date: Tue, 1 Dec 2026 20:00:32 -0500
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
Message-ID: <20261201195613-mutt-send-email-mst@kernel.org>
References: <5663e1035f52f0b358710721c1c77e5c73552a2e.1796135892.git.mst@redhat.com>
 <DN9T701R1EG3.2P5CO3XIJLEQ5@gmail.com>
 <20261201192254-mutt-send-email-mst@kernel.org>
 <DN9U4ZGYM9RU.1E1JG2E31R76O@gmail.com>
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
In-Reply-To: <DN9U4ZGYM9RU.1E1JG2E31R76O@gmail.com>

On Wed, Dec 02, 2026 at 12:54:17AM +0000, Alexei Starovoitov wrote:
> On Tue, Dec 01, 2026 at 04:29 PM Michael S. Tsirkin <mst@redhat.com> wrote:
> >> Sounds like your tracing tool is simply inefficient.
> >
> > Oh yes. Yet I don't have control over it.
> 
> Then pls report it to the people who do. It's two lines in their prog.
> The kernel shouldn't work around an inefficient tool.

Shrug. Most software in the world is inefficient.
If I can improve my laptop's battery life, I'm be happier.

> >>   avail = bpf_ringbuf_query(&rb, BPF_RB_AVAIL_DATA);
> >>   bpf_ringbuf_submit(rec, avail >= wakeup_data_size ?
> >>                           BPF_RB_FORCE_WAKEUP : BPF_RB_NO_WAKEUP);
> >
> >
> > This assumes that every bpf program is tuned for every hardware box it
> > runs on. It's not gonnu happen.
> 
> The sysctl assumes the same. Its default is 1, which is what we have today.

If you feel changing that to 8 is okay, lemme know.

> Somebody has to find that 8 for every box and every workload.
> Then that one number applies to every ringbuf on the box.


I mean, I can do it on my box. That's the point. Currently
bpf can only have the universal threshold, I want to add a
per-box one, if some box is different than others.


-- 
MST
