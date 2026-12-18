Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616878;
	b=rWM1VwkHKEHBWQn8yifXODQGhZ1pCpJ+r9ZWBrjMqVItz5dH70ANguxlXl1So8ZTQPHq
	 e9AGElclQW9eHR+n16r1IsUjjfZQgdUc3oG9SbX/7cMyN1aS+qTNxBt2uCnBcwGrVY+ne
	 vE2bWENOLcuNrQF0niukxZwyW9xJkylRpjgDGzJqfnKSZk2uCw0R9tqja1dPgmGGX5IX7
	 b0LtVi6ZMK1DPHmwr7iRMuij3N3ZQVaWnkN2jbBSSikbnykWEgOgVcioz24z6W6du9H5I
	 04vJRuuJAlMyq474NCJGC4Ht/T4cAiXRB3fWF9rgshwkq4kQG8JTfJJqF3SjyA4CWvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616878;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=yZtOH0UgSPNRaOKAKe+v2+Exru0gIeMa0yClNKk59BQ=;
	b=w0WJ+O9J4KShYuFonqNvCJEZmL71IlUr1wy49k9rZmAlvqaacWAvSJ0kM+tC10yDZypx
	 muUhy9KF2VQT8TumqclsESzW6tLeuEpbQrVvvPCBmGHg9oWHajxrJy9UbnbdlH0SM4SOE
	 tO4jj8snSqUOJMOBnC1oIdpPW09G8CqEFCxz1D6PZ/s5aLHW9mIEDT+fWb51QEgNOkkYw
	 OwqCEg41UMEkw5XoLjsBEvJSMrhp/gDRO06mTFHUuNUE5VRwx2hpDvPvPRSO9sgrRavaO
	 kcUrGImyqsTjc4bBIwtY42ykXLlhQxZ1IXK2Z7PQS0F1nGmxBD/Ab1l7XfmTqCsdvAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iEp2fSro;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="g/4Gz/yD";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98DA1606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 18:01:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98DA1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iEp2fSro;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=g/4Gz/yD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797616876;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=yZtOH0UgSPNRaOKAKe+v2+Exru0gIeMa0yClNKk59BQ=;
	b=iEp2fSrow0z8pXxdfmrtfOvOIP1sNEd9ZxywGobilhT1xUNQy416Bm2wnceRJi8crH10cj
	QrQmeDSTpfPbTtS5V8WsiI7KAj20/jz3Ql06RPGLjP8f0HUnZLC3bi4cijmTMYg5smB/Ji
	KV+5/J70r1lafsCQI6ibg4jQeGfIeLs=
Received: from mail-ej1-f72.google.com (mail-ej1-f72.google.com
 [209.85.218.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-281-a6C5ZG-zMxadzLuGQ0uyQA-1; Fri, 18 Dec 2026 18:01:14 +0000
X-MC-Unique: a6C5ZG-zMxadzLuGQ0uyQA-1
X-Mimecast-MFC-AGG-ID: a6C5ZG-zMxadzLuGQ0uyQA_1797616874
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c5101fd59e3so247402166b.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:01:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797616873; x=1798221673; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yZtOH0UgSPNRaOKAKe+v2+Exru0gIeMa0yClNKk59BQ=;
        b=g/4Gz/yDZ7V3SKSL97/B3W1IERjNaj9xsnJbUTlZlgvhjyE+DgKjMPHnnpajQ9fQw9
         QydgWf/sylrGB8+2VdJy4hfFqeeVSEpLzWev923w+LlFG/YMCBsyq+RgO7txU//43xqx
         WbujNSsciN9hlIkOiPEwj97ZWrDSUf+OVLIWFMbfFHXx1lSfCfiovpp9TWhPXUSYx/Od
         1SRR5ykuL0Ad9NsSKb6ZhBqUu6zKm0GcNIjbIYjnEJMOSz8n9iN+E69vC+3lhxs9k9D3
         Ht+JXCRNFJ4aegd2aXgYSY+FFxJiEcEeEmxYcDEZivLn3t9UVvmWlBucYZSnR3yVlMCI
         vs0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616873; x=1798221673;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yZtOH0UgSPNRaOKAKe+v2+Exru0gIeMa0yClNKk59BQ=;
        b=Y/2pddgCav1iy/BsXK/J8uxX+om0hJpUAT+bOgsAd+xsxyZm4FKDpsUGHqH4wOJqc8
         EYUQ4Il311vn0o31/0Lb0zmQcLqSp+VfvqK7bA9uTVIEtoC2G+HyYD1HUxI7/ov1NQ+d
         cp56fZQmHBUgCmhb6wCp3IVHtzYw87iPqm6Bn1t7Da2iHX4XSjWl5G9434clWwfwOpHK
         2H1FyAls5dARVzgu0S54/Fu4futROqZokcC1EeepUS2ggcE0tU6JTKxTieWhWZ72gTd6
         mCvQUf+AowJCA1aKgFLEEHLbLse3guqHjAdsWeg8pkIRXIv/05/5kewhJicNcE5ZUTa+
         AWrg==
X-Forwarded-Encrypted: i=1; AL+hErESQ5+2n6N219LYd93tO+HCyV6A2WxWDIwb7eqV+g0dcxzW0pxOt6J8VrlIrBVPwtgiRlpEfhl6Yf+G1a0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvwcQawJtwVc8mRjDWwioI6PJbrpuW+pGPAIjbzv1knmcXGR0Q
	o2UMc2K/42UFGhQXXz0Bg0/wghwsadGKz+yTPRM+FBECmjgTstzCkY85bFaf3LePrL7K+5RTGWA
	hr9G2RYJ6DAnhp6WjwzYoZqHnMils7JFo56pdqRO11GPSZHNp0gqMnPNgi07P3+nRlA==
X-Gm-Gg: AZFdTZci1of6G7vq5OP9iYAVZ2mVibWWKMuUROyJSq15rK/MxAkmySiMXO4mDPsU59t
	lZ0S3XGkwGt0RKuMDPzSeDHnes8p40VHy2NsnnAXxNRsf4Zd3he+54TXnphEj5nSEok6OBm3p0N
	40K9QZc0GQfrAU7xv4reyFBCyduJZJ1KjPdlWZvAfsFpulyoe1NThgGjAXEyMuQhOJLz78+qHfu
	MzaRM98nvyOxSqSQIq6r/WxFJ59/s1bFUpUdGsbD82YNUYpejtUD9t58DOf3zTnLFZajAm50bjX
	qbB3SY91qRn3mQlrd2p5hzUIvVb6qay0wuQ8rER/yhS+TG0wlAyU/5mahFetUWBlPgA3GLV34gO
	zk3gPGwZtqw9Uzqjal1ksKbvRJeWixg/lbl4jZwfG7qyueah7b5C+VJYmq2J+8MNfv6ceVNNNIh
	JqU00VOMVJCWPRPEe4m6sFkXT4tiHVcBaH7Lb8YFB4PmSOP/LRwP+fD6ySxTX+i3vyAF67bHZzr
	y7N0J1tlqtGfFATEj70AxUPB6c8tUqSa2cVsuSJSB3wznfW6J00Z2YSom9v26o=
X-Received: by 2002:a05:6402:4598:b0:6c2:fca6:f8f6 with SMTP id 4fb4d7f45d1cf-6cb350a6ff7mr3681374a12.37.1797616873611;
        Fri, 18 Dec 2026 10:01:13 -0800 (PST)
X-Received: by 2002:a05:6402:4598:b0:6c2:fca6:f8f6 with SMTP id 4fb4d7f45d1cf-6cb350a6ff7mr3681353a12.37.1797616873169;
        Fri, 18 Dec 2026 10:01:13 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805c1d950sm4194619a12.21.2026.12.18.10.01.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:01:11 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Daolong Zhang <dlzhangak@isoftstone.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	Jens Axboe <axboe@kernel.dk>,
	Dongsheng Yang <dongsheng.yang@linux.dev>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rbd: add "full-force" unmap option
Date: Fri, 18 Dec 2026 18:01:09 +0000
Message-Id: <20261218180109.4048710-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <1797316332.6B20DEE3.004.4jpRzY4P5PzbrV@fangwg01>
References: <1797316332.6B20DEE3.004.4jpRzY4P5PzbrV@fangwg01>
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

Hi Daolong,

On ordinary unmap, ceph_osdc_unwatch() can fail to allocate the request
or its messages before calling linger_cancel(). RBD clears the watch
handle anyway, leaving the linger registered.

Unlike the old workqueue flush, ceph_osdc_wait_notifies_ctx() can return
while a notification is queued but hasn't started. If another mapping
keeps the client alive, that work can still pass linger_begin_notify()
and call rbd_watch_cb() with a freed rbd_device.

Please make ceph_osdc_unwatch() cancel the linger locally and drop the
caller's reference on both allocation failures. Keep the existing
cancellation before waiting for a submitted unwatch so a timeout doesn't
drop the reference twice.

Thanks,
Alex
