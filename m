Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798220865;
	b=ktoqb+hwf6wVe32u7/UISkBCvCLnrrNm0ENWo6Q31fv2dXGNuDbknt+PsnlzrUCwqwXd
	 sP+JY/YgxYwQ8tu4D88rnZhr26tRCGzUyDzNbnZbl7WG+Arnj7+E3EQ9m4l/E5NYOrVk9
	 R5Mq7LpPGGOGh7Uah+4PIbjqLMB5Qb1lwX2mRaZGb5ZSN9Cja+MLVE1ZuCwbpbsbspR1a
	 y5tT+JvBOmVbRIQy/KJrWJSMPXvVlOuZpsqW3AUh2cHmV5BBGAXZCflQoId9fACCuAz24
	 sP7SA2Wp8Vcm2YaF9lK7ZbQnBU7+AYQW/tdMSYuLSLDj2LXnYuSlOD4kUxSxNNBeS1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798220865;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=UFoZlu2WK1tB+dAmzEGneaDgeZXSLjd+jvUNJB2A1mQ=;
	b=2x6eyvlgoWw8/bgjG08DMUc3poK/8qnEHZzL+FFjBM/kmmwPHCQEdkHiURR70c/v3D7s
	 czZBoRMqGzUph2HSXBf6+JDj+3MgA8lHxTygkuwC3OgSThHfdBw587yYaVw8QS689H/Y+
	 dmV9SMhS4VH/Pnjb8LAKJ9i4rNwc0XaYKrRXKjzGhgMnkxEF8WdOxfxR9L03U5Iv9WYnP
	 ZFqLN2XyimXDWYce67vMjBaNYDb4tHQ7+VJNCLAgqPidJQv5pmrm6cWSME97LcoFqbdRG
	 CMdt86SRoTYWacDWmQZZ4gFDJxCctWjG4mIartQTc+rRMomSq+JvIuyzw9c6SQWCIYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TWCkvm5u;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=CkzQw2ri;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2287E606A336
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 17:47:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2287E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TWCkvm5u;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=CkzQw2ri
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798220863;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=UFoZlu2WK1tB+dAmzEGneaDgeZXSLjd+jvUNJB2A1mQ=;
	b=TWCkvm5u80Fw3A7DlU1n3tLfhV6oCl0DeHZBo0XsjgTRayLaBPQ5mVGIN8awIz3eFBX5cw
	Omg0QhRXl8Iasg+RerCZgvp7EojEP4hj0TsPoXl/UimiReFA24flqKlkXmMRgQqze/FeJo
	p+X59A3jpruEFZVnwyw1VGeZn9t52Xk=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-115-jzlt1fh7M8aqSbDo63jhag-1; Fri, 25 Dec 2026 17:47:41 +0000
X-MC-Unique: jzlt1fh7M8aqSbDo63jhag-1
X-Mimecast-MFC-AGG-ID: jzlt1fh7M8aqSbDo63jhag_1798220860
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4eff229ccb0so2714469f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 09:47:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798220860; x=1798825660; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UFoZlu2WK1tB+dAmzEGneaDgeZXSLjd+jvUNJB2A1mQ=;
        b=CkzQw2riydqXhnedi1geVUzyFQmN3Nq/9dJ6ldwOx3QCATp25uxDyWLHhddYLpBLnh
         6fDcSgA+UPR7LfiLFWJsf7sfVLoABX4+tomWOa9zWSrSHoIXp1hyPGeg1KS20A7pS79I
         f3XW8gNXpyn1LMtrgdzFKEgCLvUsN0p6mYkUol5HV/HC0gMk55RrM5lGC7cOoifTKRod
         xaqgVtLGL0LDuJThupvfTz5WHGsCQ+P2ckUNIpbjRRluKi7921FBvB7gVWn/WipwlXyu
         kZxHnrAXtCO5CE95SesOZPbE8VTz3KjNkTGvU9qT/HxBBg+eP0UdAhj82oVrQ0bOLnH2
         ZDDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798220860; x=1798825660;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UFoZlu2WK1tB+dAmzEGneaDgeZXSLjd+jvUNJB2A1mQ=;
        b=zMqdZ/7hIqWvOdogeka1ntbkTtEw4320UyFTsbRRxQ/DhxNovWXOBlMpFkd0Kn+v0S
         jN7zej2hL1V/1KAl5PgwLF4VpYfzXyYIvVxSGnPqSJUO96+gsaP9cS29U7gSE9duEO3B
         2sjfnkH6Xgc1L4kpN+0ktWB7JB/M07OF2QDRNSwZFxbrxghuDEBbdZKbR73ZWJX28Xo4
         920368QGl/JEa4qrtFaf+RIzczxqyuFaTK3RgOrwHXahIvZgCMA5Sma9y4WSzFkw8Mcz
         2axD9fF8rzhVPWKypbT991luEx1s3Nk8CCEvUPc+EZEBokr1EXf3SoT/CsXEcb2pruR4
         2pYg==
X-Forwarded-Encrypted: i=1; AL+hErG2whgtpHJTI9OjJtWiFxRIlxx0/ou4HrbOGJiz3AQw0CiFL6Koo+mlQvs+jkqovpVzEXzzh51x5y4Btkc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMZwabgUSNC5avSe+u4atDy2eazcfLO+/ZhVV5jjTM+6XdhJrJ
	X7gR0e6AGMuVoYMK0M9AQBYDzb5BsMhni9IpbX5lBOXK5ERr3lW00i8pTz87+CTvXXiBJjUw1gI
	SpzcP2FwFLPxiiv5IZ/4uI09KGxGdpDcmbI+k62S4ExmFh+Fgn42ZgNn8xs72utpo6A==
X-Gm-Gg: AZFdTZe8UuYn2SQNhBlXENpCHTrQ3KwLAwp2x8NhyPqrHV3LJp2CEICM41Y3eF7VAS/
	ylooCUTtAsXCElQ7kwdKunt/78uxWIxBAqKlcf6z5kFjrMGlW7iHOuP6MCoy7ehAkha0p0KQ8hC
	Np5mBir8xKhEQ7HBeaek4ld36OyL4XlkEzxR//2uMkD+rvXuGg3gxN+vs4nNz2Zz7j/2VMV8TVf
	10WWgVvvNG5KOfppksVqe25BgKpMO/E5dGsFrW+TZLZk8zgZaU4kv9ScQbHYV7saX+bXFODHNsg
	cWqgFapwd+xoqt+koCI9/3MvwcQa6r00DTAfcUCETcXOa8kt7Pkm38h6dSpCXZMdzCXtau2tByF
	/7zfRPsqucgzIFuHfmLHlkR1iBhfnCWeFI4sFxn1ZQokjik/SR3rP
X-Received: by 2002:a05:600c:c83:b0:4bd:b4af:d1ff with SMTP id 5b1f17b1804b1-4bdcf80d0d7mr210802365e9.0.1798220859727;
        Fri, 25 Dec 2026 09:47:39 -0800 (PST)
X-Received: by 2002:a05:600c:c83:b0:4bd:b4af:d1ff with SMTP id 5b1f17b1804b1-4bdcf80d0d7mr210802065e9.0.1798220859136;
        Fri, 25 Dec 2026 09:47:39 -0800 (PST)
Received: from redhat.com ([2a06:c701:73c6:e00:1dd0:965:e0bb:2f43])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm483104985e9.14.2026.12.25.09.47.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 09:47:38 -0800 (PST)
Date: Fri, 25 Dec 2026 12:47:34 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Andrew Stellman <bugs@stellman-greene.com>
Cc: Jason Wang <jasowangio@gmail.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	Stjepan Poljak <stjepan.poljak@gmail.com>, kvm@vger.kernel.org,
	virtualization@lists.linux.dev, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] vhost: reject NEXT on indirect descriptors
Message-ID: <20261225124441-mutt-send-email-mst@kernel.org>
References: <20261225170133.6282-1-bugs@stellman-greene.com>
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
In-Reply-To: <20261225170133.6282-1-bugs@stellman-greene.com>

On Fri, Dec 25, 2026 at 12:01:33PM -0500, Andrew Stellman wrote:
> From: Andrew Stellman <astellman@stellman-greene.com>
> 
> vhost_get_vq_desc_n() follows NEXT on an indirect descriptor, so a guest
> can chain up to vq->num indirect tables with a large len, and
> get_indirect() translates each whole table.


and then what?

>  Fail the chain if a
> descriptor has both INDIRECT and NEXT.  vhost used to accept such chains.

so what?

> The issue

what is the issue?

> was found by Claude Opus 5.5 and Claude Sonnet 5.5 running
> Quality Playbook, an LLM-driven code review tool:
> https://github.com/andrewstellman/quality-playbook
> The fix was drafted with OpenAI GPT-6 (Codex), and this changelog with
> OpenAI GPT-6 (Codex) and Claude Sonnet 5.6; I reviewed both of them.


given you reviewed it presumably you know what is the issue? pls describe it.

> Fixes: 3a4d5c94e959 ("vhost_net: a kernel-level virtio server")
> Suggested-by: Stjepan Poljak <stjepan.poljak@gmail.com>
> Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
> ---
> v2: reject INDIRECT|NEXT, as Stjepan Poljak and the Sashiko review
> suggested, since v1's entry count could be bypassed.
> 
> Tested on mainline a3e4404bbb72 (arm64 QEMU, KASAN, preempt=none): a
> 32768-descriptor INDIRECT|NEXT chain completed before and failed after.

why is that a gain?

> A reproducer is available on request.

reproducer of what?

> v1: https://lore.kernel.org/r/20261211142516.94046-1-bugs@stellman-greene.com
> 
>  drivers/vhost/vhost.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/drivers/vhost/vhost.c b/drivers/vhost/vhost.c
> index a00151932e4e..bf2f0e8e155f 100644
> --- a/drivers/vhost/vhost.c
> +++ b/drivers/vhost/vhost.c
> @@ -3012,6 +3012,10 @@ int vhost_get_vq_desc_n(struct vhost_virtqueue *vq,
>  			return -EFAULT;
>  		}
>  		if (desc.flags & cpu_to_vhost16(vq, VRING_DESC_F_INDIRECT)) {
> +			if (unlikely(desc.flags & cpu_to_vhost16(vq, VRING_DESC_F_NEXT))) {
> +				vq_err(vq, "Indirect descriptor has NEXT flag: idx %d\n", i);
> +				return -EINVAL;
> +			}
>  			ret = get_indirect(vq, iov, iov_size,
>  					   out_num, in_num,
>  					   log, log_num, &desc);
> -- 
> 2.53.0
> 
