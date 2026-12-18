Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587233;
	b=CvbIRfu/MWnn594XHgWjLAScPIboYMcbFHFYDStxAW+KVsWxXaMt5H8Wu88cOWXA8QuR
	 OU9xDz4L2DL8BPi0xFWlzaeOe6Jt880n5NmVe43OgSMylOJua47LgtA62K3QO0RBmSo2d
	 h645KSUXPOg0Od9B5/6yivBruWLzQgSVS5TynqG7Jlzr03wt86NPZtOb6LNBG208aBIeh
	 ogSO7TE0JgnKkcklJ2Izg0eqjSyYTjor2JKe+bqf8MQBAe22X0avvvm7RqotxMlqdIahr
	 4mVgjnYsgRY/oXKZiKprAPtOheCjw1fTdXipiHdNQq5X8BHvLm1HPXQ0x6rmPoFqYcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587233;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Scanned-By;
	bh=eYnmlXnA5kKEFeIFmVoH47ygO6zDS2Tkazizem0DxGw=;
	b=QtXufMtH2COSSjVBlAEwibVbY9wFguRKBuEGA8GUbe+vdeRChbIQYcAGVYjoOaaYP0g7
	 lolq9QkF3A2d5ngHIoDLFNRJcg0Mk22cXJJhf+MbQoSsqflQ2GvTo3lI5pK+KvtL8lU8U
	 HzvvYZTfK5HbyAZ1M9KwuAkoY6OXt7JQ6XlJbdZHuv3xXsWxiiVlVbng2Dbtk4vyiiMSc
	 MX/BGyQ9XWaSVVOyHsw+IFuEWOw2nY5mY7ttqb+PokYhLX4WpkYGV411mq+Uj8Wltc6A8
	 FBJRf+dlNl389gNifUrRVC8vjChAfhAVFiZqRnXFPvq/DeiXGxh9g2pxU9erU68ndgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FOJA5raI;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85D4F606A334
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:47:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85D4F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FOJA5raI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797587231;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=eYnmlXnA5kKEFeIFmVoH47ygO6zDS2Tkazizem0DxGw=;
	b=FOJA5raIR0mvVQO65UF9JFldWfIBh2JrZsgTU83D8jZoKMc+onRcxQdNymk93D5hs0RaA9
	rXmPCwftm5vS0pEWyjZlSvosliOgy0jlIhY8jE3LWUEWR5CMvvXh58jQLP+lMzX9iKIKsq
	eOG5tZXJnnKr5p1+Nm8jsab2RiHCk/w=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-16-DM4uv2THNEGbHXqXMXQi0w-1; Fri,
 18 Dec 2026 09:47:07 +0000
X-MC-Unique: DM4uv2THNEGbHXqXMXQi0w-1
X-Mimecast-MFC-AGG-ID: DM4uv2THNEGbHXqXMXQi0w_1797587225
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 31A3019560A6;
	Fri, 18 Dec 2026 09:47:04 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id 0C2951800286;
	Fri, 18 Dec 2026 09:47:01 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Fri, 18 Dec 2026 10:47:03 +0100 (CET)
Date: Fri, 18 Dec 2026 10:47:00 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: Wei-chung Hsu <weihsu@google.com>
Cc: Russell King <linux@armlinux.org.uk>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	kees@kernel.org, arnd@kernel.org
Subject: Re: [PATCH] ARM: ptrace: return -ENOSYS for user-issued syscall(-1)
 when traced
Message-ID: <ayUA7nQZov12PfXn@redhat.com>
References: <20261209223459.3959288-1-weihsu@google.com>
 <CAAaw+0XPrRagpm0uHx=Lo5hL9VK6kYpnyt=-3_BDeXvLe5jJDQ@mail.gmail.com>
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
In-Reply-To: <CAAaw+0XPrRagpm0uHx=Lo5hL9VK6kYpnyt=-3_BDeXvLe5jJDQ@mail.gmail.com>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111

On 12/17, Wei-chung Hsu wrote:
>
> Hi Russell, Oleg, Kees, Arnd,
>
> Gentle ping on this patch (+Cc Kees and Arnd since they were missed on
> the original send):

Hi Wei-chung,

Sorry, but I can't review this patch (although it look good to me)

This low-level change is arm-specific, and unfortunately I know absolutely
nothing about arm. I leave this to arm maintainers.

Oleg.

