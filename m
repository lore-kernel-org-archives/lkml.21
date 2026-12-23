Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798021296;
	b=mjFXQzmxS41MI5aV4GJ9EwCyRkvvES6JvJY98Jq5Vw6Jo+HClECBBLf8MlYf8khF5sVR
	 xrLixmtbtQeVmrr4bWGiJauxwkmKEN2QVlQWs8m6Zh3siehihNen7H9rqXTNj9SfQkWN9
	 hl/sve3vFK+MtRE7ATmOIYooJ8CIb9xjFHcKdosFVJVG2uLBeq1gbvAu8qWLMN+ueoPaH
	 R6+CQTZaHk9jS72a8Wr0AQcKD6e3H3z5/cM8gXpadf6wsUtgLMkbOgNpGksLSsoulmJ0z
	 JrpTRTCwJgVy5aO8m+0sDb5xbDYleCQrAGrUhp9Toq4vc72MMS3CApFmtuiwNGGbYlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798021296;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=St8BvJwDGYNErfkUaXsu9O4OTnEpCSyBDCxXOVLKcp4=;
	b=j2qsGx300Nq/SrUEWZM484xJbvgeouHW1GEj4sUve8Wj+EI+pga/u1bMsB3nLK6C3tnE
	 7A/R4Q5uEvo7Vpjymj1A+NcZHZfFQLFKV4xjLZZyrSLpD1yw+AHfZ5UgvGXzve62j+o67
	 v5ms8RSaVKq3UrrLP1/tZdrm25iyvcPrGYgCcShYNv8SuRkkGyDjdkzxeuT8nTwiFLwdY
	 LoRY7lnx1W0vBaCx58PihFiozc6r4fmuqDyrfTeM3Tfok3/Hm0uJI80+pomKRTodJczin
	 Y4aQqidvIn7i83RZbCmJO3TlnMwjWiFpidyjn12/T1Hpji1uxvWeopN/eBqoALbk77w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tne12QqP;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0265D606A333
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 10:21:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0265D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tne12QqP
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso726126eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 02:21:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798021295; x=1798626095; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=St8BvJwDGYNErfkUaXsu9O4OTnEpCSyBDCxXOVLKcp4=;
        b=tne12QqPZSzc+iYnv/QuaXH8OD1aXiSuf5crKFduWoyoBmA6q5eJcEHtWNcl5JpPsG
         5WaLCPV72NCNGyVru94P3otaZwphu7f2qUqHU6zR7GYlhKP0ersNd0krsqyDq/cJfPNa
         6a8nN1ZdrGUvMzLmj5Qt6iQSSvLfCElXRKyENDgkduqRNQCHIhcbH9Ajr6ND0TlQS/Bj
         shfDkaQiBF10hkHIx+ztD5GofpNxQl+/0R9h9mQRA9Q3KVwNNJgCq+ularoHkSrl5nIS
         TzxxplXd68oDp32r3PdRCqj3QQbYjaDxooZEG32KXH0hjAvbCqG4IUz1udl4cEKV6GK7
         zmSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798021295; x=1798626095;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=St8BvJwDGYNErfkUaXsu9O4OTnEpCSyBDCxXOVLKcp4=;
        b=Z5wWMooeulRV1u2pro65ggUThUt9bhFeP7jxWCViSXxaAUR/+HyNV8qjxKdvn/33o+
         kHeH/7uDPq39cvenR3F3ogZVxRXah/5zinLGhHk1O8QFpOYofe/mEz01pMfPzzYZA9il
         +dyNZLxQHdZKYw05N3pa0MSw/chrZjAMTD8BAyMe2MxxSiYCLZNjPtHGRSheqn+P7mxR
         /uT68c6UPOTx6NfOU2MONBCfhGON1R3+C4Cmet/cWA4L/jltiBh1FWM+dr5hLBcwarIk
         Wrk6kIdznIX9ElCeOlabp9Z2OJQrAMEehLiUygBxar45OS0eCaw+3rYWOjF0hapoFunM
         zTug==
X-Forwarded-Encrypted: i=1; AL+hErHSiXG2tXnzgxEI3MIyJ35XkDWFP++McpXZ7OweTd6rhbJ8NKUZXIp9CgxaRkgtbyexrC9wS52cmiio6eU=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3Xofl36Zk071ZvHpZkByYPGvRVsj6D8DU3KqWME7uzChBFpCb
	yLQMZVrlFpyyBfnm+IsawiJDc0qQM+KemI2/TWLihmg1PETPF3DZWFSX
X-Gm-Gg: AZFdTZcTLozGjtPTl+h1CmsK3QhiGka3zmkqAlGUBfHsl1qOKd9StBXTITRAyahy+/J
	5HV3AOo/cwiQycIYoyqW3gIZ8f9Nz6QSd33gNpvKcw4U1K2moG+Mv/7iCKVl4gTl16mgcmEpZ7F
	fjOnwxuZ55JUl7+gyURu+IhVqSx2G9eDTymFKbJLAvDByza5zE1Y1xDg9qlitfDJz2DA45oFvqT
	garHnDhY2fWGhL5soZEzEnrhpSA/IYuLBL/XCiWgmXlgQSMIjbPJBbYZs6zMEQGgURid9d79u4Z
	mwavI/Lu26Aq448Kogou33Nao3E/dKxV7pe6f527t7YogEmYh9qBv0r0BtBriqNih15Yzlz9g6F
	/JsCeTwB/j9/xW8bhnwOkRqd8Bl3uN5thBM/R9xTvE64zUJ8FBC+JvIUzR8ZBRDoWIQdsvBnLfc
	Fmtc+RGV+8Pins5Us/4eaLjIuTJopks6fRZ/oNnKtJpSCaCwwWMa0itFP921wbb7TlVuEXtoLdV
	cZrvkCA4WNTOUwn+M4lykaZFRvWETPyUNXprvGpxDDbuiZl8CKyHI3E/1Cv1cytOyaD7JJAfJPt
	Tfe8VBj33i3kRjHSnBSudamyY31ORIoVB2eq8Qj99jps7Xmk23hAl8IHuVfeEtMZ2HAy6BijMfB
	H6/bXSUcQffblL0ORKVmIGairYLt2g4XWczhXkPGpqmDV7F1OegdZ1XXd49QhorsRBlb5c2djSA
	t9DDVmyPmZ+JssKqsBvZA=
X-Received: by 2002:a05:7300:3084:b0:386:b3e6:e741 with SMTP id 5a478bee46e88-38b27906c26mr6898034eec.26.1798021294864;
        Wed, 23 Dec 2026 02:21:34 -0800 (PST)
Received: from localhost ([2401:4900:c40a:f886:c5d3:fb4d:6e1d:238e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d047cd103sm10032131eec.0.2026.12.23.02.21.29
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 02:21:34 -0800 (PST)
From: Aditya Merchant <adityamerchant08@gmail.com>
To: Xiubo Li <xiubo.li@clyso.com>,
	Alex Markuze <amarkuze@redhat.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Matthew Wilcox <willy@infradead.org>,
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
Date: Wed, 23 Dec 2026 15:51:26 +0530
Message-ID: <20261223102126.39446-1-adityamerchant08@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <0d4cc3b9-6a17-49ad-ac72-de6ea769f0fb@clyso.com>
References: <0d4cc3b9-6a17-49ad-ac72-de6ea769f0fb@clyso.com>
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

Hi Xiubo, hi Alex,

Sorry for the slow reply, I was away last week.

Alex, thanks for the review and for picking up both patches.

> To be safe it's better to send a V2 to address this.

Both patches are in ceph-client/testing now (7ccf52823ddf and
52117d176e39). Would you like a v2 of patch 1 that also drops the
<linux/pagemap.h> include, or a small patch on top of testing? I'll
send whichever is easier for you.

Thanks,
Aditya
