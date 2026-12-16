Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797446414;
	b=gJnEYQAQtgq/mOPygZSyjEQcxdUVlMIoc5AtJrj7ZoQ+otCuXfTBjQIrQF4XxY/3S04o
	 6Dz3L89mtENTv1e4zlI9NikWeaHxLPlkSxI4Ubdowaz3SJLzaD2cm7GzoiyIZNblNix5i
	 6EV8b+9VenKtWgPVqej8m1vVdgHVJbLcEtkpYFRwif5s7s1GC7CtnHh4WZskFinPmoNJX
	 Fdw/CIdjel+gHcS7Kp7330fu+RJYFm9JvZIN+7zrRwQnzTiYkmr8OOyevik2BQIj1jevz
	 lhD2CmKHNdSTso64Ch2+8eU4pz8jcLL7w2gloUZMwQeLTP86cA2boBfEkSrhK5hf3UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797446414;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=s9jAcIGlkZSFXMUeQLKu8dQz/wmkLX9UfGnu+KQzuuw=;
	b=sS3uUsKbGkmLM5Cfnzp3jJ1V3smul9dOxtpceE1uuthQZ0Ugb1G6/oqboApiAZO0w618
	 7GAt5XfYcgwBWrn0F4a+Vfxq9lWU/SJW1Vhd+Zd2wNexYm4vZ0oW3PqGlN5up+fCay5Vq
	 DlvR2Hh4N9EweKNwhvJc74KKrIV2THk+BBFtGmq9B9lajVycvclTPAl2udAapumeDSc6e
	 WltjCtdzKelX5aGxQuMaAkrQcCZZyRAN33DudlH97VyS4RREMxFdFVQy2EbDqsn8VWKes
	 54yMns81Uy5q2tXht35DiG1Efc7fjlKga70hStaLROieAjqCk1qTYOwvoTLthWSDHdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ego05td1;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD8F7606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 18:40:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD8F7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ego05td1
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso20600175e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:40:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797446412; x=1798051212; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=s9jAcIGlkZSFXMUeQLKu8dQz/wmkLX9UfGnu+KQzuuw=;
        b=Ego05td1IkfWD3clDXwKhU1hc0ouA51z8pglyz4i0MDsBGNqRgif76uwvtYGJCIIEw
         Zkhk44E1Pl/Jwg45YUCiKkUFyDzIJe5M2ANxQjD87FNnKD0tVNScCK3UnN+824Cj5ccW
         ZRD8w1b2cTMzZxNZPHvN8aLwKFpGzLhvwVB7rNe9jGVJgT5M34u9yK7n6Ki3NNlkrdrc
         gUYnM+sAkq539FEnYOzfCMQQDvKW1ZVIDWS1nKfNViM3VETFyh+UMqldhV3ZGNutGds/
         VD2mMG9pdAPoc5Vm4nTMwnZ9BCVWxcXqS9z4NaMten7rOn0H5UkJmheB5qTWzccpys0N
         Fc+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797446412; x=1798051212;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s9jAcIGlkZSFXMUeQLKu8dQz/wmkLX9UfGnu+KQzuuw=;
        b=vZhBNvSkdHvqd0OyOvG/hZPaNvW9SQNo51naIu7QncvfciImDq6Wbye0SIgGDhR9QB
         EcuCl7KgPA7cKSK5/fjcu3XGpXLbsdTZR6UKb83uuF9Gz/HGTDHsnSL+tP0WgQ0jpDkH
         M4T4QY2ymZgdQDzMqA36PB+t7rKZLn7Kah+4jYOlJ4C5l5l6244vbR4m5YucO5vBYVGc
         3Htz4aZaHtMzgurFJC0G1FeiRKIEY2ZiEGIYa/rBAUExTvB0C9ymz2VDRf96X+qM9yl4
         KzBW9AT2quw1R649ASN9wk7muUCYDZIHg/xpvolgVSse/eIOJ8dNkDbFyYkiqbMfoEOB
         Vaog==
X-Forwarded-Encrypted: i=1; AL+hErHjz1FfvZytPLcZ803+/+q6fUF1OAPb8a7IiDuthRoTiH+Ft/MWBR2hbPBzOqxwtIk8n8/OOLnHbXvoQWg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHoZviuf0XQSw+Y7KephezjPS3hEDxXhs24FH5HH25ikplxyyvp
	xJgvsAevKCKqxkp7GD7aMecl2+SE4fIT5s/j4nOTW+v5thmX8VKkDfAi
X-Gm-Gg: AZFdTZdEKG1mUsAoJ0xPleUqK2IJsDvgD/TP89eH5RcpTXBg784Npo7oyaWToFY6SBz
	wEzEaQpC2qIK4j/ll89PVlarNKdhnVoTzvT0brRsrepS7luLlQnLWbpi9EPxf5SpYL9jLOLxXVi
	Wu+PnCgIrgyO65rc7+vMhoGhx9Ob8YfBMg+9BjMP918uoIKGEVhJ7K5hC/mupBj99BXsJ2Vr5oP
	TNdPn6V1hHJQJ0XhHjeANhP5hAYXIfUl1165Hyip9CFCBM2gyNDwpmJ1jEKJ7IY4QDqCI6BxQYZ
	CXPWInR19vpplvwr+GfpraRanrTzg66WytlUZqn4/nWLj3l6pI9MyK3B1MMFBTQDchw/QWrdXSL
	r6bf6OF+/2O+clh1/HHbtNl+/VaEMrTetYAS9mFaxOC8WHXkyqQwXNtLmw3BQV0QqWcSrXH6yl+
	O9HvtC0z3Bj0D4jtc2Lf1YC26hS0D76j4g/CB4W1E3jCKpjKaY62bTC08cbGkHs26/fN5QKqxOg
	5lXBpTbfh8R5EwIDhLdYNmoiK0YXaNYjFSIFz0NwGPqoWeCvaCm0kX7Ck9/PYibmGthw8+nIYNY
	0FWo9xmKZVaonkQ33CJHggWVwxAptLbwpuCHMM2jXEYYyhCP5gRtcvynX9PFW6XMQLGyAg==
X-Received: by 2002:a05:600c:8b08:b0:4bd:945e:e134 with SMTP id 5b1f17b1804b1-4bd945ee330mr58216365e9.25.1797446411996;
        Wed, 16 Dec 2026 10:40:11 -0800 (PST)
Received: from fedora ([2a0e:424:1894:0:1f95:4ca9:4558:4644])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327e5fsm8100461f8f.38.2026.12.16.10.40.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:40:11 -0800 (PST)
From: Alessio Maroni <alessiomaroni0@gmail.com>
To: yury.norov@gmail.com,
	akpm@linux-foundation.org,
	david@kernel.org,
	mst@redhat.com,
	jasowangio@gmail.com,
	eperezma@redhat.com
Cc: linux@rasmusvillemoes.dk,
	xuanzhuo@linux.alibaba.com,
	linux-kernel@vger.kernel.org,
	virtualization@lists.linux.dev,
	Alessio Maroni <alessiomaroni0@gmail.com>
Subject: [PATCH v5 0/2] bitmap: add bitmap_empty_from() and bitmap_full_from()
Date: Wed, 16 Dec 2026 19:40:06 +0100
Message-ID: <20261216184008.10246-1-alessiomaroni0@gmail.com>
X-Mailer: git-send-email 2.56.1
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

This series adds bitmap_empty_from() and bitmap_full_from(), helpers to check whether all bits in a specified bitmap region are clear or set, respectively.

The helpers are then used in virtio-mem to replace the existing bit-search logic.

Changes in v5:
- Address review feedback from Yury Norov.
- Handle empty intervals in the small constant-size path.
- Extend bitmap tests to 300 bits and test every non-empty interval.
- Add Suggested-by attribution and a proper commit description.

Testing:
- make W=1 lib/test_bitmap.o
- make W=1 drivers/virtio/virtio_mem.o
- QEMU x86_64: CONFIG_TEST_BITMAP=y; all 481887 bitmap tests passed.
- git diff --check

Alessio Maroni (2):
  bitmap: add bitmap_empty_from() and bitmap_full_from()
  virtio-mem: use bitmap_empty_from() and bitmap_full_from()

 drivers/virtio/virtio_mem.c | 11 +----
 include/linux/bitmap.h      | 47 ++++++++++++++++++
 lib/test_bitmap.c           | 97 +++++++++++++++++++++++++++++++++++++
 3 files changed, 146 insertions(+), 9 deletions(-)

-- 
2.56.1

