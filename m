Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616790;
	b=pIy9OQSJMvnYP5EEX76UkBAr4ahp2KxBuRSrJYuQyo/yqZ6XNfUR2+/+6ByVo4NdWs8J
	 Zsi8ckArmwTZLqSApAsgAjrqAVVhl/tbGCFWjmGOkAf9EOd7hHQE1cvnkC4Hu53xhh5ZG
	 qMDNFaYBLXAhgXYi3wOYO1P6ks2ltMc/B96Ja01x3MFq9s36TeD7hgKuZYfQ4swIcNBnZ
	 6GQw4ea59FfSvQ9kGrj2hw4tZmmOzUUBiqLCGXaTFxYVgFimPK35RZvR2zW+6EqCtD4lw
	 +oJi8cH1jqyATN24EYLm+hmpl2FYndcYiJKCL/QetvBKg0+SrUoJ+Gqq1wTfsqWS6tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616790;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=3dtJR4IQrXHDAZVzvHp9APKuPoJtKCYZyWqz3WZE8Uw=;
	b=OCvqIcyC+LbNhqWm79kbK6RsalC4B/f37wOtkfK7EgP3QWI45XWQ4jFQO8720/ImttHV
	 XfwHDBr63d/djnIkU94gO8OzphF9b/R8OHRWGuH2S9sBR7RLAOc3Om9Osf17vnYY/ntqm
	 AV3Rbi1ZSWrE9ySqVCH0KqvZ0DiCzy7ZdT0Fm5YkKIRgIuXwIErksoKKBy9gUZMgOZKPH
	 u5kYdVG/Z0w4jE0GxErYmgQTellm3twqO1E2tKT1R2dSj53S97g8ca0bRnU14w7csmSpY
	 eCZgh1gAOaOeU3wnx9nOrMBkGTUf7D5VOssye7t+LIdmX7faEmGYsK7AB4MAMX+VVkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SRCPDpUG;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ZInWkkxq;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6E52606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:59:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6E52606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SRCPDpUG;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ZInWkkxq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797616788;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3dtJR4IQrXHDAZVzvHp9APKuPoJtKCYZyWqz3WZE8Uw=;
	b=SRCPDpUGVYEIeWEM3/+NEBh2yERTIef7oKHZrBwUo2m5G9uFQNiuYbOfrpiBrCK0VUjX2L
	9D9+sRYOmynqtkWuVsPpLuRIQ+vYTGYZJZkL+RPwW7IHd/V3u+gsqq0RHdjonEtm8XQ8Ka
	XuDXrTPCYLPHaF0mgFsTxIFALpPMk64=
Received: from mail-ed1-f69.google.com (mail-ed1-f69.google.com
 [209.85.208.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-295-z6pKC0EYNCi01pQNs-SoEQ-1; Fri, 18 Dec 2026 17:59:47 +0000
X-MC-Unique: z6pKC0EYNCi01pQNs-SoEQ-1
X-Mimecast-MFC-AGG-ID: z6pKC0EYNCi01pQNs-SoEQ_1797616786
Received: by mail-ed1-f69.google.com with SMTP id 4fb4d7f45d1cf-6ba63cc6d3aso2177116a12.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:59:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797616786; x=1798221586; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3dtJR4IQrXHDAZVzvHp9APKuPoJtKCYZyWqz3WZE8Uw=;
        b=ZInWkkxq2I+6iwv0B/LRU3z2mQRRGmYWb3U+UbMVsD3o9/DBClcjwyvmd0WBhVE7cx
         r+0HVON17MyZzT29gzSJ4JLQNPG6H+LAzH3UToGXqRm1ML+ZeDIzEqUdJPlm7YajAE/K
         ugWJ3vfDzSBfSPXjXs2yrfT1rbE1Lz1W42OEB22wkX+iM8LNBPXbI6EpVGbrN7MVWAxo
         6pEBh5LovvQCHmeaa7uQxJJrP0/MgsM4AfGsu+kE2w+UkzE9D31jYPXKkXJFqFIrbv91
         /QtJSdr71ph9rsSnIdvGyBwLu0eOODrU4a9j3ua5oGo3UsPQjEtKB4nONipUPr4zwpSB
         IDnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616786; x=1798221586;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3dtJR4IQrXHDAZVzvHp9APKuPoJtKCYZyWqz3WZE8Uw=;
        b=LYkJI/ei4Guhm0JRuI/I++6H2uwrQ1dUnfa6YRcowwRV46VFDeHibN8785+CCq58Ny
         MOm9UhKNKRigPEVPjXjDNGQY7mOXu7I0IwouPRmZCLe3YqRlC+rvdiIZYsdYqFdW/1aG
         fskz6lHYMl9Lnwi1MTzQOP/Pla5ooMcmn9PHQKitWmTL0co7yZmNeeAgOpusYeiyMEF0
         ib/fBRmacrHRUAESNt45qJ2AnRgyQ4TLph6cPt/IGIW9fqtgmJ+Dt5SHrIMovRmfRgXh
         +rvyOQG+ZfkvN/yUX7EO4cIcD2zESjFbKXwjZZuDwUMv6aATQ6BPpez3Q/YavQWHxZTr
         2bgA==
X-Forwarded-Encrypted: i=1; AL+hErGfgCGeCKuTt89ZkDjUEjyR6NVqt8x4GaEMrdTI1vjut9sl9NnEv8pOQ32qQ+0rLjXf4uJrms3fssvCBW8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFcfDAHGLXbKrtMvtHNw8zl2UwT4jowaGRHtcKdIst82bmuSs7B
	Tx1y3sLf+kjpv+R37t7DsV+eN7nu3ROIgtcIgwXjknVNkBNXw+Qf8MKEAUo4QV6znnTu5qNZU2/
	orWmUhHeeH2iKxkecLzg1QSeCi78j3Z3Ai9MPM8kjb9TfOJ/VpSHEUCE/aXp2pq+IaaWUQlPEQA
	==
X-Gm-Gg: AZFdTZd5ALALPinkmmMOJigjNxeogyUX3LY9wjgEAKv5iQIHwy5JkgwT8nvJwr86hGJ
	nmhWefjtKZNFpxFHqwzLECK/SX1Fyrvlrx3Tlg85on/vw7vQPVn/WkFAbO4SA/oScOtesaENqi7
	4Cyw/WSV5PGnM/VPGqBNVb4NusXsCung2bFYDLCOqZc8UlKngNfYWVHdUYV/qW05hLBRTxgcc8D
	EDlDzEz+Hwkh/aKT9oRzzf8kuQ2HQ4kCvta0qVL2NMQ1dgZADzVtbq4VFn+OqLZEhOh4vzjyyRn
	pVgGcqPNgRWzQ21va+ZZP/jMOw+g/oK8ErccS/2MyKCfCaBJ3QTubbrw6qot8lMA0zWpj6zf74k
	1Grc17HecGsLbKasOBUFmg86HRAqg8bHGtC33A6X0YKal4dcodtDHRlYe2tyK1K/jKskZkZq6kJ
	ix9H66XCCWdK8PRCv0lLOecPfjKoLaFkNgEgcYlaHWKH216kM9ORr7FF+NnQPxU/+apcEDX2eq7
	otxgCYhdezlNS8jUM8JfLWvQJam2y/ue+1ve+Rs/QAlfbcEASAMUQCuXihgC5Y=
X-Received: by 2002:a05:6402:c70a:10b0:6ba:9c67:8669 with SMTP id 4fb4d7f45d1cf-6cb349b7aebmr2846939a12.9.1797616785970;
        Fri, 18 Dec 2026 09:59:45 -0800 (PST)
X-Received: by 2002:a05:6402:c70a:10b0:6ba:9c67:8669 with SMTP id 4fb4d7f45d1cf-6cb349b7aebmr2846931a12.9.1797616785649;
        Fri, 18 Dec 2026 09:59:45 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8fa90f3d4sm3426805a12.1.2026.12.18.09.59.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 09:59:44 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 0/2] ceph: remove a closed session's caps before unregistering it
Date: Fri, 18 Dec 2026 17:59:42 +0000
Message-Id: <20261218175942.4048160-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215-b4-ceph-capfix-session-close-v2-0-b87824aad2be@clyso.com>
References: <20261215-b4-ceph-capfix-session-close-v2-0-b87824aad2be@clyso.com>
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

Thanks, Xiubo. For both patches:

Reviewed-by: Alex Markuze <amarkuze@redhat.com>
