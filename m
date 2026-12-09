Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829851;
	b=tyq5VEqwIEAiGq05+FEv3SikNf3cqd+dP9qqPNN+qvdeiVz+BL9/b0XdbuaDrDx/4K6o
	 gOfPvncJErj25TXZ4q2SjJIqS6H7tWlaHZUXEraXtwmLUpJE2JG5ysDc19aMXU2Ej9fAn
	 P/Qj71CMruD25HNQpJzF1pw2C/rv3a3+dc795TLRVhwCnwxFwYCxJy7fS0+8G36Lq9H2A
	 gSSKlSAVXJ2ul6o1f+KOqf8cGoI7N5kfOQ3rZ+QGprxx33gIY/AsF6K+kHPV8ZAo+/Ns2
	 VMaWL5/OqOPsvXpRmbIV94HDmYv7SSictGtrTTmMv8xr+g5kiQCQnRv8og/L645DiEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829851;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1muEb9jZpNTo8dFO5JS6oCR4KfzMZPmYULWXwleLTfA=;
	b=T2HQLW4PWU1/fvOTBBuR+2Z7XWq49cs5UNWZc8KhGS/ly+/txOEKzT8VGSYKJIRutwJ9
	 mMOPKN+cb7SkFOs6gF5zvwDQiJSdEFfWF4nIiM+N04wO5Cxok4oBKOJ72TGZDfo3lcZNG
	 cNOb/Ef9bgQ856LVAucjTQvJc0q0OaYlCwkhy4Bt9q8yKLz5LmoztH0y1GjhlDzLDqRyN
	 weJ/Wx3AulgWpQT5Wzx7DInUjqsKV0iEWcLpXa/Y/is51peinaMHcXFDkZbHvLiGd6WlW
	 T1OG6AEzzyo6J/ExGArqCHjB02LDCwj2znsRckTNdicNN4vQUZhg5/OmsqZmok3i3gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gpdK9s8w;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=OqxJU31L;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76A3A606A6A6
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 15:24:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76A3A606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gpdK9s8w;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=OqxJU31L
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796829849;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=1muEb9jZpNTo8dFO5JS6oCR4KfzMZPmYULWXwleLTfA=;
	b=gpdK9s8wu1xxfLve1Y+EdORvdWBWjBd72+T7SiMroHBZn8OVQFECPL+xMK2PE0NSvEtn/z
	vsTs1YV04S8tQuREg3yNUW2h18vKBaZkNinETOWGB1fL2eHUupbBvHdCtWrWY7lvW4+pTU
	ckNUF7+AHStgpd6twbwf39dye50u5FE=
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com
 [209.85.218.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-117-M3eRIf4KMOKiHDG2dOfOCQ-1; Wed, 9 Dec 2026 15:24:06 +0000
X-MC-Unique: M3eRIf4KMOKiHDG2dOfOCQ-1
X-Mimecast-MFC-AGG-ID: M3eRIf4KMOKiHDG2dOfOCQ_1796829845
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c555b4da16dso76996266b.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 07:24:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796829845; x=1797434645; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1muEb9jZpNTo8dFO5JS6oCR4KfzMZPmYULWXwleLTfA=;
        b=OqxJU31LY4n02ohCxQz498f8Ijr4XWAsdj74+n3YDfBIjmQQKBNvu4ZHwtoeG7/4Bg
         QSOFFS2Q3oEd0A9XD3ktvWZZBKtaWzTTBS9D7jBpHtVSbpy1BZjyAMJ4HWiLJcwGlc2i
         NuO3/UKgQohtzj1mSAN4NBmsHsWChpuqL9snkkdxIkt2iUBhE58xaqPbL66Cqn/U7eNe
         znk9V1JfuAn71uD389W+g4ytyw6pU3TMQFeNhpcuqkUo4aTAztIrFlpWYzW3kIJAjPIw
         5qngQGbp0WQrWkyR38xpTAer+XBE5CudrurDqwiGOJQtYx0y5zKlDg5VQbJbDPqcFh4q
         TDqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796829845; x=1797434645;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1muEb9jZpNTo8dFO5JS6oCR4KfzMZPmYULWXwleLTfA=;
        b=ntPvQdX6m0Trwk7m1ZIIbg0QsIaoo4oq/fyo+omcxK0l1UBPM32rJG2UWLTvRxdMnK
         wzsLeMBr+ZATqrdn+AfJpx66HTk7GtHyQNCo0/Mt5589zxVv0v6FOfcoKK4tTvY37gKr
         59ZtToWB94O9+kql3bVwfi8skeu8vy54yVlfsLd9La7RMTiKYnA3hK6dGjx2jVXAc9Zk
         aKEDQSHVd0+5k6n8iLSNneMUZZb0NeRBECQhzVRIDlD0zKYKeW1EWOK6urfSzrL6/fTu
         iZJmL9z10LQM3gA0qNgOmIUJXpeuJm4txUaGVoytylfYqH0LGuiBro3yVVBezsIsTFyQ
         YoqQ==
X-Forwarded-Encrypted: i=1; AL+hErHt5Yb1vBHyumnAiqHi3wOVn8ugJGD3P+QxJnH/5UkK8dHSghsnEBghTgxXwGYD9RZSUGSGaXPMvPOcQBI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/r2Z6Fyohp/D8WpInJ5/32w848YxRPDBEcj/dqTdYqmc6JeacP
	2cP7RMmCVYOEf4nlsGHUU+3HVkX7Au5E6o4ZGJbpPYbJLvdjQ5a8a2ZybJFE1gUeaTq8vZXZWuk
	HjMdjDYLnB+YAICG+NZFdLp7pKUGjiVbE7OXqI50BQvqBNCBSWGviVd0iNaPhw6aJZA==
X-Gm-Gg: AZFdTZdGoowHxBYVB+eC6VXJqPykNKm0HpO6fXvX1C5JjbjBFABaxcC1F8KUHQqJjxp
	JJ5uUoZUNcM9OTe07KJOVCydKxgjlUdvkCNV049AiTsGl4vflCiCrNW0pF7AJi/uG3CwMPBXIr7
	8bPv1b9Cv11idLeVyvB8eT7iAkZ1SQKJMjauu8QJcQl2cbrtbsXp7pDrmea6CmH1HJ9pC8toOhD
	nGwLVjii+iDuAXZ+uXi9b/3eVLbo1rw3qouHx6lhBuB3WeFzejziepjFeD38157kwnOr200XpyZ
	Esh2EVpvwmXh8vB0b0KlP8/BsZ0qnm+qECOxyEM7Co8eKevchYp4fBwTYE4NLVUWJ7DuA23Wbod
	Vp3TPPFnk0MJpI3TK6DD0Xge66yQ9f2Gc8FeSYTUafjsdyEDuGJ0e3pyAdKtFK7mAGQYJAK8vYL
	Pe2KIALiEoa2YmME1uTwmEmXgnmsJxJTxVcyZmxP4+5gbdC6h+gcYapxzuz0jdv2NeE3nC6rsd+
	4bepkN8eln7GdaW7LDcrneZaVjSVz1I0Ihl3kGhfwDHiNSzA/ZG
X-Received: by 2002:a17:906:1695:b0:c55:5de2:9e47 with SMTP id a640c23a62f3a-c55964883a0mr177171766b.22.1796829845314;
        Wed, 09 Dec 2026 07:24:05 -0800 (PST)
X-Received: by 2002:a17:906:1695:b0:c55:5de2:9e47 with SMTP id a640c23a62f3a-c55964883a0mr177170066b.22.1796829844937;
        Wed, 09 Dec 2026 07:24:04 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c6eab0sm88135866b.64.2026.12.09.07.24.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:24:04 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Alex Ainscow <aainscow@uk.ibm.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	Jeff Layton <jlayton@kernel.org>,
	Milind Changire <mchangir@redhat.com>,
	Chris J Arges <carges@cloudflare.com>,
	Andrew DeMaria <ademaria@cloudflare.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yiming Zhu <zhuyiming@kuaishou.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 0/8] libceph: fix receiving a reply that is revoked or finished elsewhere
Date: Wed,  9 Dec 2026 15:24:02 +0000
Message-Id: <20261209152402.2751986-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209-b4-libceph-revoke-fixes-v2-0-6708829b13db@uk.ibm.com>
References: <20261209-b4-libceph-revoke-fixes-v2-0-6708829b13db@uk.ibm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Acked-by: Alex Markuze <amarkuze@redhat.com>
