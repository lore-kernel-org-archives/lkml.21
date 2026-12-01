Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128730;
	b=ZZswKqtGFK6bGR51vifUk+IpTsKGYMJW8N5WBQhd3+4Aba/fCZBc7coxKhaMrc36AotS
	 f2oy+HfLWk84ZOtDDVmLJi5dPXiucYmLlA0OAfa0v1AB1H3hG0ydY6DHdLDz0I63Js8Qd
	 dIU6F5NAs0ZLjJbVlqrHUjpkGQMWmMc4VSFiYv+09wA3c8gdRYYBq158W2t6U7e7ns3Ek
	 BQOBbKt1Tkse51tIvV+2enAW9eirsAwcR+DPW/aQ7TZc/60p/wKFGHiWBEk89tUjEYGq2
	 CZtDLTNK/dVwR6mzq6awBjGwlqlJtaU3b3ppxTpvfAtMvr9OtrrN8hKiKj6LO82/KpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128730;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Ka5U5Y5GS+mdXKRUnmCSL2sv4jXwi2ypAtkTvx4QAlY=;
	b=VjZwZlpb5VKdKSjytdpUniiRv/ar7rTvfXBK5jAoH6czIk4rWufkq/5WcVN6nx626YjT
	 ZoioPuCfJx1T6SEV18JEgNHyjVwRjhQy3xzxNsprOvlwKCzOxxMXvmF6DtiyhkEArVHWg
	 AQvYmqYIGKNLapB1DwopYoKP+hn4xSbCYHz5HJ1dNseES7PRaZ0zXQNZlubgEVQcGf9v/
	 SLXWNn4nW49ghxDlgGqpdMpVb2r5GHGFDsuBfr7Vi3kRSFuajb2sTHsdaT8PdE7NA917f
	 fLoldfJlKes2aG+LEyfLwKrcs/uLoyfsfT10bPF89m2SWl6rYPc9S1GxMfgvEfltz7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dhzsOXO7;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Djy9FLUP;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A61A3606A33E
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 12:38:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A61A3606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dhzsOXO7;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Djy9FLUP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796128728;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Ka5U5Y5GS+mdXKRUnmCSL2sv4jXwi2ypAtkTvx4QAlY=;
	b=dhzsOXO7jXnaikQUo5m9KNBdNvwvrZb8bA9yp3iOVmLJX4bsdqKBi8nPRg2OzR7UaM/B6i
	iH0yxMgy3+EkI45deFzb6TJQLSpj24LsyViubzIkSZzqoDAFx0HHOl9ngvlVTmZbrKTVQB
	kLd2w8hOt5Ug5H3eoqhFe/x9BToJK+k=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-361-qz4BO_QCNb-YCuPUadWdJQ-1; Tue, 1 Dec 2026 12:38:47 +0000
X-MC-Unique: qz4BO_QCNb-YCuPUadWdJQ-1
X-Mimecast-MFC-AGG-ID: qz4BO_QCNb-YCuPUadWdJQ_1796128726
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bb9379a835so65518495e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 04:38:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796128726; x=1796733526; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ka5U5Y5GS+mdXKRUnmCSL2sv4jXwi2ypAtkTvx4QAlY=;
        b=Djy9FLUPkl5BXVTofRNvyiNI/GK+x2Qk/vl9LFCd19X+cjav7jgESZoblsX+BG+pZB
         bW/oDfs3K5d/AgBkODwDNBBCK/PNN8bAsCvGcau+GdXOyQ+HrwPDxZJI2AU5B+2sO/au
         kNmlUpTOE9efCA1qGocBbkf4tsDvYIkSW2VC4FJqVwhWP3m7M3IFX20VbkbxVT5mRZ1G
         /1xsqd0nMeQknnzf9hB8baWuv+cNtBaGY+vYdEFkWVtjbG329mZx+EnjS40+oFEITy1/
         sfpB1uIPd/5n1Q5lO2WgBHQtZN5MUJsZvae6R0hkH867N7voLJHKO6HNGEFnpyYk4j12
         bsbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796128726; x=1796733526;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ka5U5Y5GS+mdXKRUnmCSL2sv4jXwi2ypAtkTvx4QAlY=;
        b=Po+ycy6wf2DNBkRGLsQWS3kxcjk4rcUevXGiGAQVDI8Eh+5onCDVZsKxoTS7mCpG4z
         GMzzAjSj3gq0AnN+2ysMt3MrkisCvunqPbjlo0b4ii4JEWlWRQGfTwM7AjtvUjJY51Gf
         9pesr+Xx62WEbbg7Eoo+SsWMBAEFUfYRE0H1pBvWKt2mpT2ULu030rjSDgds84ZFO96Y
         aqkenx9CNARuW8Brbg34AKY22K5F8b1ZI/r8ZKBta2yPvc5MKVWae+2LqVtpy9E0YhZD
         70zBj7sFjGyyK0egnVtfu6ByTvv2YFjQ6jMQCR1Ju5jgUUSslHKrTnMbgWM60QR8jlSm
         nHLw==
X-Forwarded-Encrypted: i=1; AL+hErHZwl3fpna3aPQCR4EdEmgQxVA7GqRTeFG25bDDMjUQN0GiZD3ivZnr+3i0VEPEcuMGeAd6SqeNHafPKAs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9JXlDOm1wzh5jLbnIzFMOR/9xB4n5nTdKX2hkGC5I0SPhP+Syl
	c5GoQgCedJgZl6hYGDqltmNPICk0IfkMET4enF94gWnMU0/ehypnarP8QiVP0S2ywfXkMkgyEQM
	ks6VleEbdi9wmiba+J/0Qhg0RGuneseJOBPNCs7JiCvPlhH83AAGCdfXVs1qSyBvFew==
X-Gm-Gg: AZFdTZf7xInawsXoN8lKN+CnAn1PSyhesXoaSSv7sohy296B5wc1bg4yCS+tLVcyj6D
	7RzRNMqaU8MwxleZm8V7CEGI9ciIg2ggNyJtr8NEfsuI/cEOWIYxc0ggSZu5ZBl3aVpXjhXbBYN
	XxGK9PshI0c88gAhCrN0oyx2d8yeXfAWtUqf0Daxd4aFuccEOlwyt4WsavVy7QPG6E5IMZQbNE0
	47B+Fd8j0QOZyqU3ivp3c04nVnyKC+OgwRhTGeSniegngLg+WldxJ+CEJSDGjJc+l85dQejFQjJ
	uF+gHmkgdxRAGv1UELno46E2Tl+BGK4NOXMF/DIZRrCWoEa1gsr7lDf6w6G13q9b1lasGMS66BS
	HVeHZ0Sw+6JE3v/8d/txE3cCQVfEVRTTF/Ze+xCLaTw==
X-Received: by 2002:a05:600c:530e:b0:4b2:2ec5:8a2b with SMTP id 5b1f17b1804b1-4bb887fe8f1mr712682735e9.10.1796128725719;
        Tue, 01 Dec 2026 04:38:45 -0800 (PST)
X-Received: by 2002:a05:600c:530e:b0:4b2:2ec5:8a2b with SMTP id 5b1f17b1804b1-4bb887fe8f1mr712681795e9.10.1796128725098;
        Tue, 01 Dec 2026 04:38:45 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1529:2e00:86ec:bef7:c309:ba1f])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1245966345e9.6.2026.12.01.04.38.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:38:44 -0800 (PST)
Date: Tue, 1 Dec 2026 07:38:41 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Bobby Eshleman <bobbyeshleman@meta.com>
Cc: Stefano Garzarella <sgarzare@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Eric Dumazet <edumazet@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, virtualization@lists.linux.dev,
	netdev@vger.kernel.org, kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next] MAINTAINERS: add Bobby Eshleman as vsock
 co-maintainer
Message-ID: <20261201073815-mutt-send-email-mst@kernel.org>
References: <20261130-maintainers-v1-1-5ad9e83d2d34@meta.com>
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
In-Reply-To: <20261130-maintainers-v1-1-5ad9e83d2d34@meta.com>

On Mon, Nov 30, 2026 at 05:22:30PM -0800, Bobby Eshleman wrote:
> Add myself as a co-maintainer of VM SOCKETS (AF_VSOCK) and VIRTIO AND
> VHOST VSOCK DRIVER to further help with patch review and ongoing
> maintenance.
> 
> For context, discussed offlist with Stefano and Stefan beforehand.
> 
> Signed-off-by: Bobby Eshleman <bobbyeshleman@meta.com>


Acked-by: Michael S. Tsirkin <mst@redhat.com>

Thanks Bobby for volunteering to help with this effort!

> ---
>  MAINTAINERS | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 9336fa93ce38..5d7e26b383e2 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -29628,7 +29628,7 @@ F:	virt/lib/
>  VIRTIO AND VHOST VSOCK DRIVER
>  M:	Stefan Hajnoczi <stefanha@redhat.com>
>  M:	Stefano Garzarella <sgarzare@redhat.com>
> -R:	Bobby Eshleman <bobbyeshleman@meta.com>
> +M:	Bobby Eshleman <bobbyeshleman@meta.com>
>  L:	kvm@vger.kernel.org
>  L:	virtualization@lists.linux.dev
>  L:	netdev@vger.kernel.org
> @@ -29945,7 +29945,7 @@ F:	drivers/media/test-drivers/vivid/*
>  
>  VM SOCKETS (AF_VSOCK)
>  M:	Stefano Garzarella <sgarzare@redhat.com>
> -R:	Bobby Eshleman <bobbyeshleman@meta.com>
> +M:	Bobby Eshleman <bobbyeshleman@meta.com>
>  L:	virtualization@lists.linux.dev
>  L:	netdev@vger.kernel.org
>  S:	Maintained
> 
> ---
> base-commit: ac4607255f45f64654ba7dbacc26ffcdef21576f
> change-id: 20261130-maintainers-9e211de44e69
> 
> Best regards,
> -- 
> Bobby Eshleman <bobbyeshleman@meta.com>
