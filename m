Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796988460;
	b=L85D2p8MKPq5VePYvxqlGPnsGHLJZ4WtI2cyzBLDAroGUrUdAFcJ++HS2hPTKCaXyjP2
	 R2iBY3oc5Ob/Rx41nvL50Mu1oi9WHuip98MqfT8Qf28qFzCxRDTKMtMpP4Nnj5Hk+EWHd
	 pCpIaNpP9aQRkXnneDdK0UPgUKCGdvDAnrRiTjH4KhFIamo6eMDTrkFwGrjSoMVZe/qn4
	 HiGj6KUx0LjtWWR+dQVn6EmbrRR+8uyyecYsX9r6IyBZOW1r6UrQfA65ungwvEIi/EwRr
	 8xRS1DiSx+qSNRP2eun2ZZ/FJnkzp+sLAxOh7s8iHc9tk4cFZDcPUIIlWEU837emv7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796988460;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=93Aoq5TkVHrzFWTbvDhbLr5HcPDop3pV9t6ECSy8Bww=;
	b=owzSw7Ia2p1xzP8UxnyB/6mPO1puULUxMu7N3uWxvD/A92tuFSeff8JGhL1Loz4zlEZh
	 z1SqYHd9t//fKSCH8h/H94Rn3TrTX0Jx5pF6IBeUtGGHIjTh7r50d9xEg1HSJfcI/JSfH
	 f9hl1LH52xU61s//947roT1PmjY6nZ+NNDVH0m/MZLaZgbOm7PLpdbiyxl6I7QkZCHYJY
	 jbamvbll414M8SLFHYGBDr8Vj/kX+HdYpoj082LmqJh1z99iqKYAXO2DFGrO8gQJ4ZblI
	 dZv6RnphmibbogRP5ZQqLS520K37mmXiVqrV/9s/ac6hFElZ4z316uBiXMbaxsbbhhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="h2T/3foX";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="Jg7gf/NE";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7501606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:27:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7501606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=h2T/3foX;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Jg7gf/NE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796988459;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=93Aoq5TkVHrzFWTbvDhbLr5HcPDop3pV9t6ECSy8Bww=;
	b=h2T/3foX/Mj5B5FnlYQdhhpaW/GtIBHJRvrLJz6sFjZOgmBp/5qRAjwfKhKKtqvLvzgAtx
	BAJpu3FgphCTJ803Os7CV4rxl85ElXs3nYcXHU52z3wUQp1/JLLRUqCzX+kBq/t6m1vbPs
	P/JjMEsWAqM2pQ6SnPy9zTWMv78hTtI=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-627-e4e2UTGrOsSon2LGhW1saA-1; Fri, 11 Dec 2026 11:27:37 +0000
X-MC-Unique: e4e2UTGrOsSon2LGhW1saA-1
X-Mimecast-MFC-AGG-ID: e4e2UTGrOsSon2LGhW1saA_1796988456
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4a16dc2323cso4746965e9.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 03:27:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796988456; x=1797593256; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=93Aoq5TkVHrzFWTbvDhbLr5HcPDop3pV9t6ECSy8Bww=;
        b=Jg7gf/NE4LDJWS/qAGZ8+7tQDo+obHFv4JbyLn2A3e17Fzln30Vac65/yvb6MewIMI
         xPzYpdtHSrqMGbyAJ7P+g1TlH4SuovaGOB7NdANiXZITLinUfzmfFYi6hckFjQwS323X
         Ci3YzfV/sjIue2Bw+B1cb5/2arKzASgMlH7iJ1ju4G+ytMZ8Z+z2wV1pT/0+usKnpaJj
         hVS7Q1e02tpdLMVGPQHiiQETEo12oq4LkmhHUPTxFq5kciDtxgOWALkv//d6jIHghR1t
         NZ8YNitvRnO+IKAFPSeGqSamKP+J0utpckW8hSdovvahX0uKj0c2q/ymQZMyVG4kBlHH
         gCww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796988456; x=1797593256;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=93Aoq5TkVHrzFWTbvDhbLr5HcPDop3pV9t6ECSy8Bww=;
        b=Odan11uTwaJEVIl/91Fh0vTIYqJHYxVuebIjBXpuqaOXPYyyZFNhyE7/Bbj/SnHzZI
         9djjCCUtV2FEOhWOz7bH7L5NoqHdso69gPprMTAxK2/lpVqCsjDh7002CUGI2n7L9CoR
         27L+MXzdHNOlGiw1gmvwN3aOLRAuoIlYA1WdvmJvQ3oWdj4+jWv5J1QQ247AnucXm4bS
         KCLSTdXfVA4iMr4fbLeB3qmg5eL6DF3XnsNnWISX8a7FfkoilwB2qt1eeMHd1lXlCOvX
         G+PXpo2LA66OOQNei3kAzeV7E3hycYkyZSouSC3owetGfuefVdnZzXMLDarSlXggkzef
         RPEw==
X-Forwarded-Encrypted: i=1; AL+hErE32TKz4wHnbm4fpFzFRjjNYNHpekasqux2TJBZjnyMh1EvxnhPg6oE/TGr+AtyDReDZL6QOBbQCGh30ZI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ebhiPKIiIdFGnFsxLnDUGqR60cCjG4lVLSv7JIkvST/qVuQQt
	VFhgw/P9sAHL49S51NpyHpvazwEAlwcU7P0cKIBYa2mc9b3/MjeaFfdwz/qeG30K4VJzsjg2rhJ
	+/K8fNnXn5IbPoJzWk9TiAt2vcQdXeNzIXPre9SyBwhe+YBMxIrIrEpi8jVweqVo5hw==
X-Gm-Gg: AZFdTZeXoEeUWK9Hm7JzCKUjouan3rGHvjHBq0X9wxGz8OiyPWgqFHg5rUElvTwEKaR
	42wGzGY/ZDruHiIiyvPavPF1TYolexZ6Fk0nS8+ZTt4tdmrDo6foPhDkevQAhhQZqNKYXsBrE1B
	rE05Sf9KzNPSo53jbooDZjLS5vVSs3IkbgqHE7CQC4acycxoSlua9PQPjfjuJuiWr9BQ+Q/qCON
	KE+3Pr7uew3niCuWR391IpR/Bhv6j1cyL5UtAkM5pug+1YdHsRHeVuDs8f7EVwT5NpxcPjvmTHW
	mH7OKdbn0A/NR+oiL949a0HXv4/NZkSzw3Ju95O6e9ip7HHtD9gUCx7tWRKk3LsRWFXbWkRZZtL
	aVIkBycenLl5pt0FJJktSlcwqL8wkaTV+MraGMArwG+YItc4rKboGFQ==
X-Received: by 2002:a05:600c:46c6:b0:4bb:efbd:20fb with SMTP id 5b1f17b1804b1-4bc27baadd5mr43073345e9.32.1796988455936;
        Fri, 11 Dec 2026 03:27:35 -0800 (PST)
X-Received: by 2002:a05:600c:46c6:b0:4bb:efbd:20fb with SMTP id 5b1f17b1804b1-4bc27baadd5mr43072715e9.32.1796988455422;
        Fri, 11 Dec 2026 03:27:35 -0800 (PST)
Received: from sgarzare-redhat ([80.116.143.202])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a781f4asm43091955e9.6.2026.12.11.03.27.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 03:27:33 -0800 (PST)
Date: Fri, 11 Dec 2026 12:27:27 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: Stefan Hajnoczi <stefanha@redhat.com>
Cc: Stjepan Poljak <stjepan.poljak@gmail.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, 
	Song Liu <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, 
	Jiri Olsa <jolsa@kernel.org>, Emil Tsalapatis <emil@etsalapatis.com>, 
	Ihor Solodrai <ihor.solodrai@linux.dev>, John Fastabend <john.fastabend@gmail.com>, 
	Bobby Eshleman <bobbyeshleman@meta.com>, "Michael S. Tsirkin" <mst@redhat.com>, 
	Joel Fernandes <joelagnelf@nvidia.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, bpf@vger.kernel.org, 
	netdev@vger.kernel.org, virtualization@lists.linux.dev, kvm@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 0/2] vsock: Let the host load BPF programs into the
 guest
Message-ID: <axvdNjKUA4alMj0l@sgarzare-redhat>
References: <20261210185254.555018-1-stjepan.poljak@gmail.com>
 <20261210213738.GC401640@shajnocz.csb>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <20261210213738.GC401640@shajnocz.csb>

On Thu, Dec 10, 2026 at 04:37:38PM -0500, Stefan Hajnoczi wrote:
>On Thu, Dec 10, 2026 at 07:52:52PM +0100, Stjepan Poljak wrote:
>> This series lets a VMM trace a guest kernel with BPF from the host. The
>> host sends bpf() commands over vsock, a loader built into the guest
>> kernel runs them, and the host reads the programs' ring buffers
>> straight from guest memory. Nothing runs in guest userspace, and events
>> cost the guest no exits and no copies.
>>
>> At boot, after the late initcalls, and if the command line has
>> bpf_loader.enable=1, a kernel thread connects to the host on vsock port
>> 191 and answers requests in turn: run a bpf() command through
>> kern_sys_bpf(), as the light skeletons do; give a ring buffer's pages;
>> or close an fd a command returned. The protocol is in
>> include/uapi/linux/vsock_bpf.h.
>>
>> For example, to load an empty fentry program, Hearth sends a le32
>> length of 164, then this request:
>>
>>    off  field                     value
>>      0  op                        1    VSOCK_BPF_OP_BPF
>>      4  arg                       5    BPF_PROG_LOAD
>>      8  attr_size                 112
>>     12  nr_bufs                   2
>>     16  bufs[0].attr_off, .len    8, 16    insns
>>     24  bufs[1].attr_off, .len    16, 4    license
>>     32  attr: prog_type           26   BPF_PROG_TYPE_TRACING
>>           insn_cnt                2
>>           insns, license          0    filled in by the guest
>>           expected_attach_type    24   BPF_TRACE_FENTRY
>>           attach_btf_id           the BTF ID of the traced function
>>    144  buffer 0                  r0 = 0; exit
>>    160  buffer 1                  "GPL"
>>
>> The loader copies the attr into a zeroed union bpf_attr, points insns
>> and license at the buffers, and calls kern_sys_bpf(). A shorter attr
>> reads as zeroes, and a longer one is taken if its tail is zero, as with
>> bpf().
>>
>> A whole session, for one tp_btf program that writes each exec's comm
>> to a ring buffer:
>>
>>   host (VMM)                              guest
>>                                           kthread: connect(2, 191)
>>             <---- vsock REQUEST ---------
>>             ----- vsock RESPONSE ------->
>>   BPF_MAP_CREATE, RINGBUF 64 KiB  ------>  kern_sys_bpf()
>>             <---- map_fd ----------------
>>   OP_RINGBUF map_fd  ------------------->  bpf_map_get_pages(),
>>                                            keeps a map reference
>>             <---- 18 page addresses -----
>>   BPF_PROG_LOAD, insns + "GPL"  -------->  kern_sys_bpf()
>>             <---- prog_fd ---------------
>>   BPF_RAW_TRACEPOINT_OPEN prog_fd  ----->  kern_sys_bpf()
>>             <---- link_fd ---------------
>>
>>                     events: no messages, no exits
>>                                           exec -> program runs,
>>                                           record in the ring buffer
>>   reads the producer position,
>>   the record, and writes the
>>   consumer position, all in
>>   guest memory
>>
>>   OP_CLOSE link_fd  -------------------->  close_fd(): detached
>>             <---- 0 ---------------------
>>   OP_CLOSE prog_fd  -------------------->  close_fd(): freed
>>             <---- 0 ---------------------
>>
>> Each request and reply is a le32 length and the struct, one at a time.
>> The ring buffer's pages stay allocated, for later programs too, until
>> the host closes map_fd.
>>
>> Patch 1 adds map_get_pages, a map operation that gives the struct pages
>> mmap() would map, in the same order; ring buffers implement it. Patch 2
>> is the loader.
>>
>> Tested on x86-64 under KVM with Hearth [1], a small Rust VMM whose
>> vsock device is the host end:
>>
>>  - tp_btf, fentry and fexit programs, several at once, sharing a ring
>>    buffer;
>>  - ring buffers of 64 KiB, 4 MiB and 64 MiB;
>>  - loading, attaching, detaching and unloading programs while the
>>    guest runs, from Hearth's QMP monitor; a reload is the new programs
>>    loaded and attached, then the old ones unloaded, and a load the
>>    verifier rejects leaves the running ones as they were;
>>  - cost per event in the guest, against a 671 ns getppid(): an empty
>>    fentry program adds 27 ns, fexit 45 ns, tp_btf/sys_enter 57 ns.
>>
>> Prior work: Leonardi et al. [3] inject BPF programs from the host
>> through a guest agent on virtio-serial, which forwards their events;
>> virtio-trace [4] spliced ftrace pages to the host through a guest
>> agent too; and Joel Fernandes suggested the VMM pass BPF programs to
>> the guest for paravirtualised scheduling [5]. I found no loader in the
>> guest kernel.
>>
>> Why not an agent, then? It needs no kernel change, but needs a working
>> guest userspace, starts only after init, can be killed, and copies
>> every event out. Nor is the guest's userspace always the host's to
>> change, as Joel Fernandes noted for Android guests [6]. Here the guest
>> kernel cooperates once, by building the loader in.
>
>Someone who can use this feature has a great deal of knowledge and
>control over the guest. I think this should be done in guest userspace.
>Production kernels probably won't build in this feature for security
>reasons either way.

I agree on this. If you really want to avoid a guest agent, then maybe 
it's better to have a dedicated virtio device where the guest owner has 
more control to load it or not...

>
>> Questions:
>>
>>  1. vsock, or a dedicated virtio device? I wrote that first [2]; it
>>     works the same, but needs a device ID and VMMs that implement it.
>
>A protocol that runs over vsock makes sense to me since it is much
>simpler than adding a new virtio device type and there is no need to
>interface with a kernel driver subsystem here (e.g. net, audio, block,
>etc).

... but yes, this is the price to be payed. So, I agree the vsock + 
userspace agent sounds the best approach also to me.

Thanks,
Stefano
