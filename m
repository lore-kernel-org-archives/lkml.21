Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341913;
	b=rRAbRsxqwyrR31EGia+LeKorWvwousP6wYobFGLonnSS3XHKEe5PwwAP0TDas8za7ATb
	 BqmfqQ13LTdTuAoHT67kNz6akju+dlbCHtuE9xvAtV/Zqs8Pr8eSuZBjK4u3gWqLYHNne
	 3bH08WchMqz8mITVzCS6xUKejpQbYcQHjFPagFl/vUNzlt8Xb4GkzWQZDgL9TFKR+1E9P
	 X7CGY+I/eRr6Wn/EcbTGps483ksjjYDnPR1ucYgasdEXNjUfpIiMEsIUFE/upjSCOGZ6w
	 rO5HU0KSKkCUSpNXswIRoVafnBMbxNmFXrlOtPObRsqVLlgZD5bWSxII0jDm+3FBFoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341913;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=HAkSY02S4oxXRffTqbyZJluRa8AzTWYAYjGxGCNzn64=;
	b=DUDrk9UkSrgPbqSQwGFL1e4hw6QwvndEoxbfN117HN5bNLFGN6rNxSG6eTN/EBLwjry2
	 EcMwMXByEGfAb7SFseb/wcPPeC4rf7nqOc9QhhecTXwXiNhJQ252yGCUFQvyUFIJItjhL
	 iwNqtHI+rz2+Kc2KG63c0kjaSJJNDw4eWR3X7JZEs+3Y0W7+REfVM1iQeXc+SlI/cLtg0
	 eK7dWfX1YnNLB9e1wzcBiFChSyysQLIZGot+1yV/7j3uyfD8rP9EaUsxSFi41osd6TwLo
	 QN/WcwkN3j9DmDoqCfQd+jwY0Hb39pF5rih0pOPAhZKN/bVS7mx9Sz8bApFWUI2TmwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HjE3p27Z;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Q30AFxa8;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9188606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:38:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9188606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HjE3p27Z;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Q30AFxa8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797341911;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HAkSY02S4oxXRffTqbyZJluRa8AzTWYAYjGxGCNzn64=;
	b=HjE3p27ZJyG1Du/C5Jpx7YX/N5lpX6hIIauGwUnYz1tp78RDg+LNErSEPF5+/YT20ydDZy
	ZI4iKYuy9WtJEy18Yf/X86QG7NHuBUjrzcrOUGRLTODh0Ct+Z7exRhyDthGOuzuzJG/nSc
	SbmNlSqgP5Cp0zYps6Rmk5/hIUPsc/k=
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-163-PsdGTMTgNN6gccSP-ayuoA-1; Tue, 15 Dec 2026 13:38:29 +0000
X-MC-Unique: PsdGTMTgNN6gccSP-ayuoA-1
X-Mimecast-MFC-AGG-ID: PsdGTMTgNN6gccSP-ayuoA_1797341909
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-9242a5e4479so6398976d6.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:38:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797341909; x=1797946709; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HAkSY02S4oxXRffTqbyZJluRa8AzTWYAYjGxGCNzn64=;
        b=Q30AFxa8TFWkEFq+VAMP2qkb+86g7rQH9ije6TMBHiHbkA2LTPZxTpPwxwzM2vFy93
         oXr00cp95lEXEvj0T+IBNwjcXY+deCdf2mzTtDrwrl9gPIvdgfM79KOCkj8Q2UG/VHfY
         QxAOYwKu4+4eLlwFm8U3F3udCGu6FaeE89QdFgCel+qUOr4ZD3o1fh87uRWmuXEynecy
         te3sbKruL0j5mwNxe5P3hpNoh6cvyIxxXU9X48LdrDalUQMlMhMjXEUer49qBrVEvruQ
         HKAW8/ptP/43CFDWRvtooVCUUaffSHtBJuXyQKsQhIDRfxlLEDk1KlmRmFS+HtY5oQEp
         6Cdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341909; x=1797946709;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HAkSY02S4oxXRffTqbyZJluRa8AzTWYAYjGxGCNzn64=;
        b=Xn/+j9/UYpT7j/erwSG0iyWnAGpc66TcA0EBSf9jFpq5UVSrbsAMSM9X+/cCfrK58a
         bdRc6w8fqDBxEx6fWknPLJtk3p84Rzf0VEEGPjfShBydOb8+MBLguIEUYnWHDXhWO05P
         JZmZtFWNvkneCDkQ8a7I2f/NS2fgKi1CL7rAm32kpco3zj50jx3uAoJRL0DK7ATcL7De
         jC8QfoVTKMU7Rfzym+oeWRitVN+mn2cJa86AJh2Mt5lIu3rxDk4Tno7OcLVziKJQVBTR
         jv3xHIgyK+wAwONQzlKYtJQngFMz2ob9sM2bHCvfKKtMdtfTx6RVo0uLhD21BSCAYk5l
         FmUw==
X-Forwarded-Encrypted: i=1; AL+hErHrldSd2t4CHcXf0GZxkZUoutTNvTwYPj7MFIOKq++wQBFcquP17CQXVhyTw5BET9m+v9asR81Zduf7h8U=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkl9gLT37D7GF9HZgbasGH9zdPoXzlqWpTSVyXzLZKQU/v3uVk
	lQP84oJlXqHuy+KPbrIFnoklqHLkZ2YEKstc27a2jNRSXbQAVhHAF/7sXQflNJBs6SsDUGKy1Hn
	XfLYt8Mk3ym2Rk4wvI45uBvWj1nClWvOJMXSIR8OTZd/aTAk8pHM2fYDFQDXuZ9ZolA==
X-Gm-Gg: AZFdTZcdvs6+WjdXU6paVQq9qnOq6Y/9RRouXNv8SI0kKrShWdeg2CZyIBXqWca8a9+
	2mINetIxPdXsWnU+CfS49IkVo0DjLBpFNQDCg7bqa+JtVqwsX//9IRDGOYIInHGiasT+RrRDPJD
	6UOVphuQNQ7qk1pQTMuiumfSskEevlMDE1dU/opI5zLejCZjQs+yLfWAb/TvqNnzdUTPMTdd1+o
	f8DLGbo2nredsnEnkSzCa0s3g9hq7S2KY12VXYxOQXBpuql6LwteHjumoymxD7cVU1fpmSFfCQa
	pPAWrgT94v64xa+1H+4R9k5DzdhND7QJ8sC5GHXAA98v+nNIcPzj5G8ewmbYLj3TGcU6gcgmcYN
	U8m0JVpVDkbOdIi0GW9ioZfXi19HEON90/EqPmAEpihKn+RzxJa+ASx6bvQUam4XvftEnRhOIgR
	PjyuON5tcgarFtHpM9qb095T/5O2MTnTV2gB/2I6NDsaT2HBQsQXFwkuO/Qbdkd1VBu9NbMf+Qo
	MnAk4ZMOGd7912LeH1VpKzaA59cHtcSE9Jw1lBaDZ7uVd3Qmdys
X-Received: by 2002:ac8:5a4c:0:b0:55c:6934:bfd0 with SMTP id d75a77b69052e-55eab59c507mr144377531cf.43.1797341908913;
        Tue, 15 Dec 2026 05:38:28 -0800 (PST)
X-Received: by 2002:ac8:5a4c:0:b0:55c:6934:bfd0 with SMTP id d75a77b69052e-55eab59c507mr144377091cf.43.1797341908355;
        Tue, 15 Dec 2026 05:38:28 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-56032f6bf1fsm12027201cf.0.2026.12.15.05.38.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:38:28 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Zijie Zhao <zzjas98@gmail.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Dongsheng Yang <dongsheng.yang@linux.dev>,
	Jens Axboe <axboe@kernel.dk>,
	Jason Dillaman <dillaman@redhat.com>,
	ceph-devel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rbd: validate striping parameters read from the image header
Date: Tue, 15 Dec 2026 13:38:25 +0000
Message-Id: <20261215133825.3656398-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210-kbug-l2494-v1-1-50785e0361ce@gmail.com>
References: <20261210-kbug-l2494-v1-1-50785e0361ce@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Zijie,

Checking the stripe unit and count before narrowing them to u32 makes
sense. This also preserves the default layout when either value is zero.

Reviewed-by: Alex Markuze <amarkuze@redhat.com>

Thanks,
Alex
