Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113263;
	b=sJQDaiVRUPkK+CZ+nw2qw481xRoAvoYWEjGyqKxjHn1rL6l6x/hXwol7hPi9Akgi+3sM
	 +KUSAO/OzeHyCaHrTqGwrY0HD2XNQvSd36sssk7mVlja11PGmCSO+seBJIPMPNjW16rkW
	 2RU1o82Ge4KCXDQMNiKKee/2ISPukTlKjz3ZXwFnSQ/8NGRppSKcFGntyO9bcgnmodZ36
	 X83DfI5lGGGSlWIMozrj6zbXZQfO0WWi/1ENvpbUpl5iCm2kmK6+G/pz7W97g3E3B34lb
	 RE/EYAOprBHW2LrVxPf+59YBCMjZwLlTZp213eytCYocGwof+2Qz0s5GRCm3nb6oHjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113263;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=1rF5i7MX2zJZsVlGsFKQRq/BdvhdYJAcuhGic1kbOWQ=;
	b=JBHsMAR9eHuF60pGsT6K73+ytPcDF9h5NsxITjCy095p9wl4EB160MtrAqTeMjwo85Fe
	 C0lJslw+8Q7S5D1QZySUEfY30Sj/LjpMa7saMp2dRCYmMKqUOJeElsc5e3r/GQB/bGKZ4
	 qUJmg0qd0tjhfl91LkfnzixZwGKFLq1XLpnjxGpHaTonNPbr3u9NY9cBxZ2CVb1KYg84n
	 VzThB/tEK8mMwNtBpHGqhq0+P/ZmrcISWaYE5v7zxDxslk6/eQUoEOJeKrriPfDcd2AcJ
	 /l7N2hF1cUdJQT0Iz5k8BAH8271Nyt17WEDr4F2/k35A9s4cVoIEZFAJ4rAY84J8omQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FvOXBZvF;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=HrNlQCqI;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C2D0606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 08:21:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C2D0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FvOXBZvF;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=HrNlQCqI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796113262;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=1rF5i7MX2zJZsVlGsFKQRq/BdvhdYJAcuhGic1kbOWQ=;
	b=FvOXBZvFh5e3wioBZB+UoeAaQMqr9D2Eay2PiGYFAnPLtv9RZW9IfCbW6lKU2Hy2CwuOQ2
	9bxJ5aKv9eSxhYTST4JykSZ13iOfmtSQJETqR19iikM8G1f16THiPxuempDlJZyeNdHPab
	qilUb9QQPwxPls9XQV8BKw4nGJnN6ew=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-324-CnpFnH6vMbCTy-s0qYo7nA-1; Tue, 1 Dec 2026 08:21:00 +0000
X-MC-Unique: CnpFnH6vMbCTy-s0qYo7nA-1
X-Mimecast-MFC-AGG-ID: CnpFnH6vMbCTy-s0qYo7nA_1796113259
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-48fbcf023dcso1930137f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 00:21:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796113259; x=1796718059; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1rF5i7MX2zJZsVlGsFKQRq/BdvhdYJAcuhGic1kbOWQ=;
        b=HrNlQCqIlUGw//0dA8EVwpp/jbqVNdvegvSMQuJ0m52s8ZtmOCKLzTCkgS3CN7SSwf
         u9Ewh5AeGMY4+vKpFwqmHVqyd1N5efkNc6M5QxbCi55IXcqPwdsPzjCVOyk1h1XoqkTX
         LSOLF44BjlNuLxItnsbVGoTaIN73akLm6pI8QDOo71rSgMLUpFqo7XW8SOU/14+vADqX
         WS3HiP38jJs9bnyF1/0l6NdvdG5sfVAl/FXsqfcInMPtvDyx32A9ASz5XOdhoFDd74cu
         fMNpjNKLde3e/h8WoWlMv3iGbs/uYFUGQz92xAMZrspOw1W1xjrTDIBs123qI5HTUwBU
         Zlog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796113259; x=1796718059;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1rF5i7MX2zJZsVlGsFKQRq/BdvhdYJAcuhGic1kbOWQ=;
        b=S5Tn5umpED/q45lXv/R7KHBEkOAluWZPV4qRI8aGJLsaGuZRlo5UlUuC/6kzBsgWox
         6HZqrnJ3s3yue4ZTNo89lowcJ0JRPPPSQxeSkxbu/C4L4uc4DDnwfz439N+EO1u4Ry9q
         XwF5KWI9eFtwDqDUJ3LlXu9XA7LcvVC+t2g4y7mtCBrIv2pg4OlWIgzP+u5oMcpYvZSx
         cluEVSCrd9QlFsMmTBgQx9riG1B0QjVm39vqIrxGXG+2gkZH1nvTF7Eskn7TDZ2Q86PZ
         baXKPRpJ7jwujH1DW5n5M1AYoysrbd8/Fd3QncgV3smjdqtKefdnszmKrLBfT9onKEjQ
         r6Xg==
X-Forwarded-Encrypted: i=1; AL+hErFmGXKDvPLFsvfXW8zOFrHyGgQ87h2L+RXKnQMPjuMLI6KkHWhiGF6icTT6m2zsfjBJNCod3+ohoWUV4EU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/kOuJnd5EPB1glvonzka4dodWLmGfR0eg/hzTIMdBFI52Uicmq
	GF54mps4vVUpGWpC5LLQgTm6dlaQiFOD5ZXw9zFe3CwnYmdMzj7U5VDXhfbnrFCwjxHW8M9ixyg
	cEBcO8QNBEtmXwsWFguwUSYsoqL4hq8WkeTMoMHKVr53byi9debKYEwGuDMVnNTiMTw==
X-Gm-Gg: AZFdTZeh+wx7sIylXVBu/6VowG2gtfvmGzxDF0SAKuF6onQL7dsrquBds/2oHcL8tJP
	7MBgxFWTJHZKAkjPH1UGhHMWN/rDWf0k7YVAHJKBA0FQsOGpQYKnbtm7K+9Shu71bYfkHbeIGt5
	pCv9Um9IibWAScd86+fzeiidhsZQj9Yq4Pm0/XMkB0qgdiO/Oi92iRKdZgRHF4go4lUvXeX4oED
	BdASw20br2/xP71zidOutHQqwfvdNuv9u96cYW6jeV9wUSbPVed+ooKLSiBc+k0e5RR8lxa3cY5
	RwQm4zptwnbChFQWySZEGk7gQwLHbKPcrrR8yHFDCS02kfHNbNzjjcCq80zRthDuA9V9QjVRXbU
	Uma2xd4GC+FaPC2IJYujs9PA2n/Af+0eMQklTjypRJ8QocrYqEmSVwpMuEtVXB7CqyXnvVujgT2
	IQ+qyokATchz92CQ==
X-Received: by 2002:a05:600c:4f0d:b0:4bb:5c97:f4b1 with SMTP id 5b1f17b1804b1-4bb8881941bmr778950175e9.24.1796113259202;
        Tue, 01 Dec 2026 00:20:59 -0800 (PST)
X-Received: by 2002:a05:600c:4f0d:b0:4bb:5c97:f4b1 with SMTP id 5b1f17b1804b1-4bb8881941bmr778949575e9.24.1796113258707;
        Tue, 01 Dec 2026 00:20:58 -0800 (PST)
Received: from sgarzare-redhat (ip190-139-192-82.pool-bba.aruba.it. [82.192.139.190])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a1e8bsm810153615e9.9.2026.12.01.00.20.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:20:57 -0800 (PST)
Date: Tue, 1 Dec 2026 09:20:54 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: Bobby Eshleman <bobbyeshleman@meta.com>
Cc: "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	George Zhang <georgezhang@vmware.com>, Andy King <acking@vmware.com>, Dmitry Torokhov <dtor@vmware.com>, 
	Willem de Bruijn <willemb@google.com>, virtualization@lists.linux.dev, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Kyle Zeng <kylebot@openai.com>, Michal Luczaj <mhal@rbox.co>
Subject: Re: [PATCH net v3] vsock: only undo SS_CONNECTING when connect()
 fails
Message-ID: <aw6DWvasV41sBXC_@sgarzare-redhat>
References: <20261130-vsock-connect-close-v3-1-7a9abc4e3474@meta.com>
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
In-Reply-To: <20261130-vsock-connect-close-v3-1-7a9abc4e3474@meta.com>

On Mon, Nov 30, 2026 at 04:52:53PM -0800, Bobby Eshleman wrote:
> vsock_connect() sleeps with the socket unlocked. Meanwhile the transport
> can complete the handshake, setting sock->state to SS_CONNECTED, and then
> reset the connection, e.g. in vhost_vsock_reset_orphans(),
> virtio_vsock_reset_sock() or vmci_transport_handle_detach(). When
> connect() gets the lock back, it finds sk_err set and moves the socket
> back to SS_UNCONNECTED. Userspace can then connect() the socket again,
> and a connect() to a CID on another transport makes
> vsock_assign_transport() release the transport the socket was connected
> on.
> 
> Only move the socket back to SS_UNCONNECTED if it is still
> SS_CONNECTING. A socket that got connected stays SS_CONNECTED, and
> another connect() fails with -EISCONN.
> 
> Likewise, only move sk_state to TCP_CLOSE if it is still TCP_SYN_SENT.
> Otherwise a second thread blocked in connect() on the same socket can
> time out after the first one failed and called listen(), and overwrite
> TCP_LISTEN.
> 
> Fixes: d021c344051a ("VSOCK: Introduce VM Sockets")
> Reported-by: Kyle Zeng <kylebot@openai.com>
> Link: https://lore.kernel.org/netdev/20260909-vsock-connect-reset-closing-v1-1-50298b9ccfbf@rbox.co/
> Suggested-by: Michal Luczaj <mhal@rbox.co>
> Reviewed-by: Michal Luczaj <mhal@rbox.co>
> Signed-off-by: Bobby Eshleman <bobbyeshleman@meta.com>
> ---
> Changes in v3:
> - Explain why vsock_connect_close() undoes only the state that connect()
>   set (Stefano)
> - Pick up Michal's RoB
> - Link to v2: https://lore.kernel.org/r/20261117-vsock-connect-close-v2-1-db5388323770@meta.com
> 
> Changes in v2:
> - Only reset sk_state if it is still TCP_SYN_SENT, so a concurrent
>   connect() caller that times out late doesn't overwrite TCP_LISTEN
>   (Sashiko).
> - Drop Michal's Reviewed-by since the code changed.
> - Link to v1: https://lore.kernel.org/r/20261116-vsock-connect-close-v1-1-43fb125973dd@meta.com
> ---
>  net/vmw_vsock/af_vsock.c | 24 ++++++++++++++++++------
>  1 file changed, 18 insertions(+), 6 deletions(-)

Reviewed-by: Stefano Garzarella <sgarzare@redhat.com>

