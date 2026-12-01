Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129523;
	b=si2J5Mu1iAEjYNQBBf8/dUYSIk9O+GDq/lKAi+HXMbiD4aqg3UtPjebZaZPc758K4/Xd
	 zt4Iudc2YsztksI2L/WWDmmFwUdAUPcULfChko5MUptkAJi5L93XjuV7WUvZsbsXKSXnx
	 f9Shrbw0KSJyNx1bAQ5nUBrrSKlDrnT1d0ziPv8ummtWTr06/fPimSMKuWyEWKdad1JOu
	 V28pM3Lsz5qOrgZmDywv3p4OB54fYSuqQiFO37sFeRqC/oOXLHTxhRfwqhTFGYOt6T6+n
	 t+72AY76RH/z8w2ZduAMf2BLsNhI7ltupWcY/o8Yq9SkSCqpOfRB0K+m56TWwMKoOfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129523;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Scanned-By;
	bh=vQor1PQhA37TZI4Q0D7JZBhP1eATeAIyKYG/6jgpGRc=;
	b=GC42+Kr1t8YGMfmC/a46n8k4KOntPkGlGpD0dcvnw4olqiLWKmk9t6BY1NcZ2gPpk3zK
	 uF40wWTMgs71ZKOXd5jz06hwlo1ana4UqgdonJjHZ2mNwpvUB2jmWB6tCG6SpKScu5mHH
	 m7JmIS17frXsb3f9oiVtUA1fMMP8MCHLh6TMDbEBTWg6ntrk/AmhLmK0qDnyJyKZin/dw
	 OE2H7lIVVfK4g3pjWe89JPLwwBI2iPcB60CV92FUJ8fEXkMsMQyKyDoTaDAvafPwuo5RP
	 j/Ym1KOQC1KUzvvCieHFJyKE+9uu3gKx5GRBMiCSDsBCCg017c05gqcrtmcwSyza2xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YUm7VL6W;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD6A5606A336
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 12:52:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD6A5606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YUm7VL6W
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796129522;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=vQor1PQhA37TZI4Q0D7JZBhP1eATeAIyKYG/6jgpGRc=;
	b=YUm7VL6W3fyS3TiE2q9IMVIpYwYimJ5lFfitQ4p5bGzBYZ+N67ZkS2eK322dCuKbnHIX3K
	PZ4iuafxcnmLxL+6ChdyPhqq37PW9tqXLWzpYke30otq78V8pTPkJOVRT5StCR2691UbNi
	uc3fqFYkxKQpHsl7fw4ZlQulpASClPA=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-272-bSafmIiPMj-q-UuNGLfwbw-1; Tue,
 1 Dec 2026 12:51:57 +0000
X-MC-Unique: bSafmIiPMj-q-UuNGLfwbw-1
X-Mimecast-MFC-AGG-ID: bSafmIiPMj-q-UuNGLfwbw_1796129515
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id DB6941953941;
	Tue,  1 Dec 2026 12:51:54 +0000 (UTC)
Received: from localhost (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id DFBBB1955F75;
	Tue,  1 Dec 2026 12:51:53 +0000 (UTC)
Date: Tue, 1 Dec 2026 07:51:52 -0500
From: Stefan Hajnoczi <stefanha@redhat.com>
To: Bobby Eshleman <bobbyeshleman@meta.com>
Cc: Stefano Garzarella <sgarzare@redhat.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Eric Dumazet <edumazet@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, virtualization@lists.linux.dev,
	netdev@vger.kernel.org, kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next] MAINTAINERS: add Bobby Eshleman as vsock
 co-maintainer
Message-ID: <20261201125152.GA1044438@shajnocz.csb>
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
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17

On Mon, Nov 30, 2026 at 05:22:30PM -0800, Bobby Eshleman wrote:
> Add myself as a co-maintainer of VM SOCKETS (AF_VSOCK) and VIRTIO AND
> VHOST VSOCK DRIVER to further help with patch review and ongoing
> maintenance.
> 
> For context, discussed offlist with Stefano and Stefan beforehand.
> 
> Signed-off-by: Bobby Eshleman <bobbyeshleman@meta.com>
> ---
>  MAINTAINERS | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)

Thanks for stepping up!

Reviewed-by: Stefan Hajnoczi <stefanha@redhat.com>

