Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342710;
	b=xhw2Mu6bDHsFmJS1T1rpGDqh6pouZXaF3ckSVWIdK1DcZe+nyzpiIu4DORRwIRVWuE48
	 fJH6mOY9SILMxVAf4XUUvtW3+rbADCGDjSBGdgPdXTTdBCuflt7gFNZlZR2D24PKeAW+W
	 qfZT6/IBmzUQAZXmBZKhPoYbgkndjrb8ZQ5BRQJR1YV1bLMrqTwfHsoxsnWZApkVRCub9
	 eFx4iFCbHpQYgARgXxl/V5J73atNUrEk1mOc66/ufY8hmZFRT8UtS1Z77CAcpsITxnLP2
	 hnxyUfmnNTVP5O6WT8/aB06CfVJrSrrk9TvIOoJTgabf6qLWpIvGtiMO6XR44HNSQOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342710;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=TeKB/9NR11xIAGtxnEFbR82FRZ6Gwf/uxYC3HPuNkbA=;
	b=4t7LHUIiI6wEK38SCWKvUuaJ6UtnFmuwPEUU0b0LeIllAU5ylrM98TcuggNWiVhv+TUa
	 wwbmEDgmcXdkNXC/75sGWa1MwceGuNySAtpv/ina++Rnrd4SEZJOvJNc4asvFbNQ9/rpp
	 BBa91ohFY4RE3pJ0rEa35Noe4nJ2cl6jB9jFri/EG2hOEzMpEjrSWZEj1HLTXXlu+4+AV
	 iVpKE2i6j6PoMA82E/9zcKMOmQDPU6mYTZBeeNhb7eidvbP/FjW2rMU3T9OJeHN32LhKT
	 T31AM+v0k9QOXtKtsRvvZkByurVByJ0RK/2Tx3OWHYsUd+W9ntQ9Dr9gp9KtKLrfQ7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dVBl2OLp;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="e/cYeCHo";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 649A1606A334
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:51:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 649A1606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dVBl2OLp;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=e/cYeCHo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797342709;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=TeKB/9NR11xIAGtxnEFbR82FRZ6Gwf/uxYC3HPuNkbA=;
	b=dVBl2OLp6cLLCl0LTKc2hNWaDQqe8AM6aropPNV+3GhLNhEWCmSJakFPFJfBMwc5MkdA7C
	kMM41e9dYyuGPSefh/STI31ZD6WPmu8xGlfoSWlWgUWDVWnF6Rnq4U9ChNTxkxWNnI205z
	e2DOz8GuJR0CkwpaFYvwIhCRGKa9uV8=
Received: from mail-ej1-f71.google.com (mail-ej1-f71.google.com
 [209.85.218.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-16-cfd8CWSIPiS7YDZE7VoiSQ-1; Tue, 15 Dec 2026 13:51:47 +0000
X-MC-Unique: cfd8CWSIPiS7YDZE7VoiSQ-1
X-Mimecast-MFC-AGG-ID: cfd8CWSIPiS7YDZE7VoiSQ_1797342706
Received: by mail-ej1-f71.google.com with SMTP id a640c23a62f3a-c556c467cd2so84713366b.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:51:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797342706; x=1797947506; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TeKB/9NR11xIAGtxnEFbR82FRZ6Gwf/uxYC3HPuNkbA=;
        b=e/cYeCHoblJ6QwEcoBUYKc0gClJUDaU3kTQpX3ZrOc93xxt6QuvfRCo9lMCNQlbcK7
         hDSz8zuZcnxHkIrGbW8BoNxZKjcS20xI4RRyR2wueU793zlqadXLyPMXlJjeU0BbmsEf
         YVc35msmbHCsr3nxkAZIcQMvVKvHFkzeZtz8tITw9VNVbpEaU/TWuENPHqR3Cqbq/Lpn
         GKu1ttXXX1JaFKeXPFWaploMODFi+IOsHHuW8gBw2MQOV7PrbIbDux8RLo848Il7L1tY
         ATlfDsvbvBFbYQHsD9jq9s9Xd76Hg6txLv3SFrqRbyVB2Mh/615hKYhZdfb1Uqr18Zeu
         pHOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797342706; x=1797947506;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TeKB/9NR11xIAGtxnEFbR82FRZ6Gwf/uxYC3HPuNkbA=;
        b=2miLxB6OC1NbmnGXD6UiodWTq+jNU0zNnWt/dhqxk1Ic4jOH3jDJY6s87+hkzUczWc
         i9k+O3MwrsaqAsFpQ+TDGqlQ6+M4NgdMHj3HjoyMdL1iqi4s9Jd+FQrZZuyKOrIjCqc1
         OJim3y5xa8g/T9/aycDy4Hs5Rs2BGpXHgAoCdskRyaPsDW9FjB6kFszX0gNVRdFebm/L
         9AatyT78xV/8M5Et2sNEQf93ErRYmF1f30mt/GsBWrJ6IBH/suqg380RdmpyQzJ4qHyr
         /EyMhRZAEVEgV8mZdtfZOBNEl5aNKVpD0lYB7A8sxB2ctCWZPVGqdI2et8FOGK8jpbg7
         n2ZA==
X-Forwarded-Encrypted: i=1; AL+hErEu6JiL7qNqsVZpRMNj0rbc0W7YbmGvBaITNrv3sXozhFBl9j0kr9C0sfd0In8J416U3daq+fS+XEZjUYM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Xmr6KGZJDfSrwaIKGGB6fcOBdbCvGPkbTvkY3exdMQlhlcKXv
	yXBBYFMFpF4Uk3Ax+I+M7cQOI2GeeWp6krBuYyXCV5To317HLuSIVAAcj/1oqR7HLajq8xKzCLI
	WYw1b/fARKgCzdjS6Nkdf8TPNhwtLYjxXqEjRRJiaOPV1sDZ5YGfQ/Zf4fUAnW0RMMA==
X-Gm-Gg: AZFdTZf8upbLdmeBxHx1JGIO+EdE6pHwUwt9UIc8rE4uHJcO1VrNEJZ//dbl8vtRtDs
	vo51o3SU/1xGyPqF2f2GqIYpb+8dOCxj2yvLGrpUz671htR5aalr1rPuQkALecSCpyTplpLIWAs
	EawLNLIe5zHL/1ae7rqfFDfEsv+a15/24U79Gi4zgvS2JtkgdOM84siOE0gKCcp92ETVTz1ipw6
	u6PjgmzmeelqWWmN4ph6s6O6of5tPvLBGk+/335I/hye3KPQh1jN3uDFWGTMFaLn/aCpU108qIA
	7vmneB5k5UaTU/L2ihQvZ8zXrHbzybcUrRzcH1/RNyLSd5KzalE7BbB960p8q4jCB1sEz5oLlhh
	ZV0PPTpDPYeT5oidVUanzmT7dYx7yH0k61tlMWfvNNjzNa4fnpGRFzlzCLtRZ/r+zXgNVUmNh0H
	Z2J3EXR7/0qD518Io6gDyQb6QiyL6bInc/fJ0xFXe4mAM7buAibLPjRSnTqICtA0BVV+931G/eS
	xMIO1pSKrZCuOa9GVx6ZN0eODTY1ro4eadJ/C2a9rplONOpSYUX
X-Received: by 2002:a17:907:1610:b0:c54:a70a:a718 with SMTP id a640c23a62f3a-c55f39aae8bmr689667066b.46.1797342705965;
        Tue, 15 Dec 2026 05:51:45 -0800 (PST)
X-Received: by 2002:a17:907:1610:b0:c54:a70a:a718 with SMTP id a640c23a62f3a-c55f39aae8bmr689663766b.46.1797342705484;
        Tue, 15 Dec 2026 05:51:45 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56577f89aasm64411766b.18.2026.12.15.05.51.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:51:45 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Aditya Merchant <adityamerchant08@gmail.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Jan Kara <jack@suse.cz>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Tal Zussman <tz2294@columbia.edu>,
	David Howells <dhowells@redhat.com>,
	ceph-devel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] libceph, mm: remove the last users of __page_cache_alloc()
Date: Tue, 15 Dec 2026 13:51:43 +0000
Message-Id: <20261215135143.3661608-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214041917.2370-1-adityamerchant08@gmail.com>
References: <20261214041917.2370-1-adityamerchant08@gmail.com>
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

Hi Aditya,

The pagelist pages are private message buffers, so they don't need
page-cache spreading. Converting both allocation sites leaves no
other callers of __page_cache_alloc().

For both patches:

Reviewed-by: Alex Markuze <amarkuze@redhat.com>

Thanks,
Alex
