Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797333834;
	b=BceM8H9GJY/QxehdkSxcXlRtxtdGSbplDC2HyyfPhIcNmdoVhboLvH7YZe1eEefg4guF
	 F1OwDdw1i54D34Gd7RHNduC6dohBMil4SzYc4y5+E/YYdPytBFaksrYN3OWxUzbg12uoH
	 bfIWlXHHYwPTeR5gwniKLe9j6t0tfUGOx1qNxz6OdS3EWgeaSAjoNXSJXxX3/BRYw91bl
	 kw/t2PVtf0FwIL2TRiZb8m6L0S6xwRVyABYRt8nXjwPjgME784hu35ghWVDAfHeg5xliJ
	 rCBp4SpIeesvdDa2PutWqTH1hXrnl3JcY3LQtRaOdcUfwutZTw+I/V43QySEgdZoQOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=t/UJTx6W8775mOjSB1UUw9eNsM4RR4gkjMoXlrWt++c=;
	b=TgIGu7x1E5izJskfiKg6HXmE1qwrf1gjbIh2bZTtsqSDi5ft3/cxYb12qPuvFEdUynJ8
	 c8EezxIIi2e8O6DiTHOJWJloKc07HrUqTpBF1G2yeW7SkOC3uawrm60GZm0qOlIrhQxYI
	 z62pE/3NLwvNV8EBVc14iI+7vJa7k0YtGpx3Gqgil4aIhR1GLFtXy2LWxL3L2MwSPQZfQ
	 u/qiqIRgzd5+4CvnDKrtPT9TPIzg3l/bt6CdPDXc5KiiDVyD5Praq8vgfUHGVysDlgTHS
	 kvnrj6ibQZLVeA0BDNO6Oe4vPAh3xXoY19lEoLtScMjDgkZKQI7YD3XcCskY6Sdgthg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JmIdMkTn;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DED9606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:23:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DED9606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JmIdMkTn
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso748688a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 03:23:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797333834; x=1797938634; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t/UJTx6W8775mOjSB1UUw9eNsM4RR4gkjMoXlrWt++c=;
        b=JmIdMkTn3CUtCdjDtYDzWdCugxyfiLWunvlhC6BQ55V80AfTNbAJHGXnME4jg4bPHP
         +8wwrcDmz5ENNPrJLgNnOTJMSQz2SWKlxf4KS20f0tMo8o7TivRSsZkuvzbEoHU7eQhx
         8NCngR8CvFY5bRLr2Ty225bVQM08Kfq9eQxaB/IaPTRwze19fw/Mva+lpI7ItcDKAMkY
         BbkMXkMWodEB8mE7/MV0T1EyTE85oY0d/BBIeD6IQrjHoAYshIOz9LioxQvy8iKhRdhL
         2sUwaXynYbUKiY5MABngxEdVLZF8FBgsZDiqqk2m0BuHkz/rnmfOqS7yoACsea0YYlHX
         omAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797333834; x=1797938634;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=t/UJTx6W8775mOjSB1UUw9eNsM4RR4gkjMoXlrWt++c=;
        b=gnMoWI2V5ZaZB0GdyMoKFhFy+N4jM+gElnHzopbesoG/++qa5hXOD7ySvMz+e+7+pM
         lXemVHaYDDpzXp1QL8qN+zYrwqzADc5G9ArlvmZm5kvmyKNtQwmWlJY1HzEa0mPy2ghz
         5TikruLdOHCGaxdcOMg147NBecHr4rxyf1CTeu3GuJeAhdK9EzNHbS3VALZI0cWZ8qtL
         aFquB7yoXtFdZpCHOfPgNrY2iyr+AZXRVTjNnVAQFn2Fqq3BCy2JUA/Z09UFgUGo83gp
         tD0pdoXYnOaIamMVRgfvR4LJsuxmZO+wwXeq4X9rq9DXi3BthedYdodpjeDwbwnncqnp
         GHsQ==
X-Forwarded-Encrypted: i=1; AL+hErF4GrnDnpWYa8tCDWmzYXBfuK20lkCs15I8q77ywUQn2clBefg9guRoCMDAMKNfLUuewpDRuwXB3PTXqDo=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4UiTPiCoyYgY2b0uSoDJNTjakbsu22HVYX+15hT9jTJBZeeml
	pGkMjcWKXVPUVX03sWhSfeTvMNY6TU2cckQ58wRxrsH+8ak1iGpFfzlj
X-Gm-Gg: AZFdTZct9fdESCSQGUD/IHGtCs8DvCqwz1z9VBc+ZJMQr7owukmiCyeyvVXcMLcJt9Y
	KDB2gsnEBkJ4RPb5ASIHySGV13MlaHuhvvRCtaIUCIK10Qd/wxzYE6JCx+5V/ds86cx4WqKlq1J
	pmfHHMvdtm9YNpr7QuqrRQ9kVdgYuxPAZ227geRIu1F4yAex03PJd2UhTPE2jxtTqrvo6ULIwvk
	eF3gbo7wabx75mjdwDOtSNg7ASgyG5mbVNd1pAe2/c2kCSnRarzH+TO5Mh1KsGPq9XSoBrWnDJn
	KgkOKyk6Mv0FV5N7+ZQzbwqwmsAASy6nAHt2pUKLatKFmMpO1RNWF2XWNQZDpMLmJBCzpB7Bfxt
	aD0h1jVeFdRxnN1Ox//MEZ6mnCXRfE/CmxsagyLGc8pK7wV4ysJ8HYuf0Jct5u+pZMUqnTqAv66
	G4nR3+C5vOpozQKoxtzxOJNV40UdhQSXynYr1PQnQA/QQyj3BLvJwzXcNrC/K9oT9q9npJI+NAB
	n3zvFh8JdNmPM+l8ahnTMO+D8qjhwmpOJtdB5t4r5sBGctsnyxoudrmLh8Go7VN0ACYnbAgrFyy
	qdHXmC+YH8C/EhNu24hVTX2aUxx4UqqMAWkMHTDkxcLwPQKauYmRU76dUEgiTfwkIPb95g28Sts
	8uVdJI+tUDuZxtMJ7iWscKD7HXCUrBKNvyDhecOXMhpVjsOIEJgHkOg38yoEsgJGrRfVv7a9yZ9
	uVkhi4/EKTRtatEjE+Qw6xghHTug==
X-Received: by 2002:a17:90b:2e0e:b0:3b8:ade5:7aa8 with SMTP id 98e67ed59e1d1-3b931cd9babmr1196890a91.18.1797333833711;
        Tue, 15 Dec 2026 03:23:53 -0800 (PST)
Received: from localhost ([106.222.205.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b926ca34sm14090623a91.1.2026.12.15.03.23.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 03:23:53 -0800 (PST)
From: Aditya Merchant <adityamerchant08@gmail.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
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
Date: Tue, 15 Dec 2026 16:53:46 +0530
Message-ID: <20261215112346.12098-1-adityamerchant08@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <1659c2d1-d80c-46ff-a13c-361ed547d01d@clyso.com>
References: <20261214041917.2370-1-adityamerchant08@gmail.com> <1659c2d1-d80c-46ff-a13c-361ed547d01d@clyso.com>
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

Hi Xiubo,

Thanks for testing this on CephFS and RBD. Holding the requests open
so you could see the pages in /proc/allocinfo was especially helpful.

> You could drop it in the same patch, but I am fine either way.

Agreed, <linux/pagemap.h> can go. If a v2 is needed, I'll drop it
from patch 1 and carry your Reviewed-by and Tested-by on both patches.

Thanks,
Aditya
