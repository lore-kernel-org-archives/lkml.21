Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526138;
	b=ZYu5UCWc5SI7NCW+Erq4aldaI+wQYT4+DC/uPORzOGVXdENG6UwRDm7vy+IXpvStRFWI
	 I3V51nSS6vc4nnDDtKjIYYtf244MaufiLzkYtMQnj2nljKMoUA8n6rJ9NJB9n76hAwM90
	 hDi45vXadaUdzuSe3Mte8/nP+PVDk7hXucHcX4gwaplaG4IyKoHKYPvqvTK8qgkQxBHGe
	 pHbiFRtbnRLYGCLcdP1I0U2dQapWoYGPv9DchDV6gUJN/7v8nOFCo9sPaZEN23EOIS/GR
	 nl+Xur0YS3PuNGJ4rTkDCqHl9byzm7vTmY5ld2P+S6tNRaNCLIIcqvq6LW4VRiw9DJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526138;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=h9WzmVPSL0P4wa9uP07RVaoTwvvuaegirnlvalOGrDQ=;
	b=BMu8ArC4FQkq5v6SSoujsXl0ZT76pCszvKIAeYq4pycgtkP72+jkW07evzQHnlVovZy0
	 dD1anBhsFuRXGyOIi114zkaYJN+oR4tqAKuiQyOv9ui/I7+NcgsJ+wC3Pk1fvP6DnsTOu
	 7caBST2uXksw62eSuSxJwc5ssPVoYACspf1ymDx4xzLjEF/PQEeNwAvGPaCzRERLtBJ6B
	 jr3ERwdk8oe675xwtEiaMMAe97XMG4LLioQhfxp/tsmLRD13YLUtjsqt7u8lGOgV+xVVo
	 XQu62UXdiX2uwnWoIZlt9GOYIOQsR/BLawrlZmytEw/M3tfvBwFDE9EpVm7b4W+CSNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--surenb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EoYqTCQ3;
	arc=none smtp.remote-ip=74.125.82.72
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7007E606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:48:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7007E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--surenb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EoYqTCQ3
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5d5e0a8cdso695791c88.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:48:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797526137; x=1798130937; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h9WzmVPSL0P4wa9uP07RVaoTwvvuaegirnlvalOGrDQ=;
        b=EoYqTCQ3uOhehA0UNRLfKdmXfhN72kFi31zqOlIBFjkzqQ/V5NkWgErRwcHJHRPUny
         4ulIpUqZjENfG3HLSpRo1YiRUeQCF9n3lp4D7KcEuDZAoQD/2KtLmmSsCptQAJR8+XcB
         +Z9nWLiGnRfhTXDQALPoF+eTgG2O/oh304E3aWPQbZkBxVzWW2rwqbRf6T6laP1JK1wE
         x12IBx99kfI+pxHA6pIecG441Gf8E3HignEHLCOczDou7JphbkdRpY0W8TqfJsZ6/1Ej
         J31Am89PWr78czEIH46II4HHBDNHpbovGwdK9fG1A9uGp4b/7Uhp3s5wNg+NLSEz2cAV
         3MYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526137; x=1798130937;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h9WzmVPSL0P4wa9uP07RVaoTwvvuaegirnlvalOGrDQ=;
        b=qvT9CDHIjWkGlvmaP9QsxuPqFdNBp/MAPoF26eYRDnSpQ7Jn4Bzgb7xNd/beoVEf6r
         Yi32F2GoAJ76BeO9Wvk+fZ2H6SmWGrzLCZk/vu7l0TmAImTUY5JAuxfpumf4W+FZeYoc
         tkEaP12F5NPhva/qUWCnXcd6IXsemTOncphJsQf68T8fuiJOComolpn4p20PoCi5oa9Q
         3df2Kd2dB8FZM11bgSpQbiTpDzSlKH6g3HraPP+OIozmyAMZrHDha/ge9//NBC8x8OiE
         0i7KH1NH381gD7yzdg/GEjkpEVikjrZsMSWnHTZys1hrG9zxgbznsHhpAr+qouY8PEQ5
         ICaw==
X-Forwarded-Encrypted: i=1; AL+hErEyIzKxfu9UAb9ioJ4FuYCSPhg8dS+92UoL3nqGOkKsPy23+92L8iXDGnenRQKZ9NF43ZS6c4yxWCLpEOs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEkbnLtqyjnirnIjabmYsFSaksEhDDiROcGRJw0ZUKtkiSqU6PS
	PX4D6qFWorDo4GhA9S8qQFIVQW+w2GB0DniiT3ZqMIUX1EilAIvgYgkEEzf8NjswGZSxCI8hWKL
	4mTmQ0A==
X-Received: from dlgz27-n1.prod.google.com ([2002:a05:7023:d21b:10b0:1bb:22a9:4f3e])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7023:c9c7:20b0:1bb:8e57:ef1c
 with SMTP id a92af1059eb24-1bc09e48d02mr2064193c88.28.1797526137029; Thu, 17
 Dec 2026 08:48:57 -0800 (PST)
Date: Thu, 17 Dec 2026 08:48:51 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217164853.3671152-1-surenb@google.com>
Subject: [PATCH 0/2] mm/percpu: avoid unnecessary obj_exts allocations
From: Suren Baghdasaryan <surenb@google.com>
To: akpm@linux-foundation.org
Cc: david@kernel.org, hao.ge@linux.dev, dennis@kernel.org, 
	abhishekbapat@google.com, souravpanda@google.com, tatashin@google.com, 
	surenb@google.com, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

When CONFIG_MEM_ALLOC_PROFILING is enabled but memory allocation profiling
can't be used (it was disabled via sysctl.vm.mem_profiling=never, not
enabled by default and not requested on the kernel command line, or shut
down due to an initialization failure), every percpu chunk still allocates
an obj_exts vector. If kmem accounting is disabled as well, this vector is
never used and its memory is wasted.

Prevent these unnecessary allocations by checking if profiling got
disabled instead of relying on the config option.

While at it, move need_pcpuobj_ext() to mm/percpu.c where it is used and
refactor NEED_PCPUOBJ_EXT-dependent percpu code into helper functions to
remove scattered #ifdef NEED_PCPUOBJ_EXT blocks. This cleanup is performed
first and does not introduce any functional changes.

Suren Baghdasaryan (2):
  mm/percpu: move need_pcpuobj_ext() and clean up obj_exts ifdefs
  mm/percpu: allocate obj_exts only if memory profiling is supported

 mm/percpu-internal.h |  9 ------
 mm/percpu.c          | 69 +++++++++++++++++++++++++++++++++-----------
 2 files changed, 52 insertions(+), 26 deletions(-)


base-commit: 0e0e2f5d12322892964a2717c1b63ab239d6ec71
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

