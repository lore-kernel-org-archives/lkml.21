Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796824289;
	b=AscKt5VbPhKQa7EtagPOXa+on78PDZe1jgwbzGZw3rF2XVoHZOlDhCDvW88L227o/o3u
	 qMEVEI5373QXvay0xv5IXcsOzMVRQ9fG2NdiFEKoQC9hbmCG2GEPcMhBIsRECy+LQmhQ+
	 RfhNHW7W9cZmz7S+c5suR1f08XTJVUlojZtZjwujKWFE611gVCdTecUws/I4rwOBUyA1X
	 CrSBe0i4cO4TZek+k/1gk4arJKRZk0bkHnn02HPgCjqPHpooARuRa0YEQF83vP6G43lBS
	 ZfWZedUlspgD/zWcJFzXvURVgxg6Tz3RfgC85mblpeGNGoWvkYVeZzniyTfuTkOaF0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824289;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=vwyrez8gIaAkXt3apLvrR1VK7TuPE7vOVOUst5pRPIc=;
	b=YrsMRKjkzzBk4Uw2ultNFEo9hEVIx+sP+CczFnNGtPke1ca8Otx96DFvJkWxerUGtbWn
	 zidyKr0+UFlwkoKb3OLU4fYfX24uKMIjleKCGiUKjdk64b97Nk6eKlMm45/3RB31H+O7L
	 Am/RpNHQaqcHN3SBvnHOJirj9nasPTxIBHviFMIRqBuAxrDtTcqcktAVCRsI1sKIMDAMQ
	 us4QyMbtesGQ7treToOm4BID2rnhC/wviZ/4TavO4EtcMyZGKQNBsn1MnbNhiDEJFCI2h
	 TuvykHgT8na9Fv6O+TFXJMGpzbgpNIePhR499WQfF5bej/UPK6i+TZfiiZK3ifwlASg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Z3IwAA7A;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=FE7W4GIs;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47FD8606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 13:51:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47FD8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Z3IwAA7A;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=FE7W4GIs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796824289;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vwyrez8gIaAkXt3apLvrR1VK7TuPE7vOVOUst5pRPIc=;
	b=Z3IwAA7AAnGXdXrFQ2eMpRb3MDA2MCG4tF3lGnywPvPJbHt9bvwN08xUeslcpxcp3+RrBr
	VQo4CdvMu4foh/rsdF744GTGMmQb0WDcuX96WS/1XG+4ys1vB/q85ZmRBQZpg/qcn/uSkT
	Ph5tij+yWXt7xKLC1x8nhW234dxkkQs=
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-628-G8YQgPJaPOqZVQfmP_bilQ-1; Wed, 9 Dec 2026 13:51:26 +0000
X-MC-Unique: G8YQgPJaPOqZVQfmP_bilQ-1
X-Mimecast-MFC-AGG-ID: G8YQgPJaPOqZVQfmP_bilQ_1796824286
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94a75bc3ba8so161056285a.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 05:51:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796824286; x=1797429086; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vwyrez8gIaAkXt3apLvrR1VK7TuPE7vOVOUst5pRPIc=;
        b=FE7W4GIsZKl9a8hNNjdFDg0RCABE28ULfCAJVzFDRI2z71vTKgmGvDdBV3pf/mcuWJ
         CWajDezBuZL4LHxBP2W5EE2dkO7+zR+fGMq4j9Qjise62Ytw5/jtENMQXeZSevgyyaUz
         lvyvd10IfYi9LQHiGVTbz73k6jf3P73XvP5vTDejLrwqWkH8lf+64EPGATw5zua8a+Jl
         64Fmp87NpDOMygDEQC2InggVi6yhwjRQzADjlFSu38aKscUHYq+V0ssS1K1V3R/uir2c
         bn+m7oixlT5K3wGo6f8ivvBGrEKjaK5uA1uivFY9HLKU4L1oCXSOBGK5YCUy4IL0lQ3R
         NGxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796824286; x=1797429086;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vwyrez8gIaAkXt3apLvrR1VK7TuPE7vOVOUst5pRPIc=;
        b=Jzr2gm+Ge7USgAA4WHGBJtoyKgIpqY925W1n+Z/vtCrnXJhfWFc0nvM94PEObRQN2r
         b/PjG4ApAAmubA93rNH5cgmyWfZmSvllVIEZgCP3GwNPqbLBK+fFbs0sfaDvc8b/ydDh
         9xgAehgAYin/Emh+DzAN4FjoH3iBVZxMU2gkWL9YKjLrsQ9BCLMbK7sjQQ4K0BP27oDS
         xj+1b3ydfYqbNnecBObX/iqvv373mciOkMPIVOlrQgxX/ZSf2oDudP/HoMQJNNrY6Fwy
         yA1vWv1vlmzLBBCfp6v2//cvjUg7hFCDLXY0NAhLVIdsvx/CQ7NbBxfLYnS785Ri8MRM
         lB0A==
X-Forwarded-Encrypted: i=1; AL+hErHPCnNtmAKJlgQg633Gd0JjB6pLnE4mc1/JcmCzgDnTAuzGxWe2XwmEZ52RobETw15f9oGVOg3frUMNz4E=@vger.kernel.org
X-Gm-Message-State: APuU4Z+4QvAHLTwnVgkeJqv9x05ugp8bYVUQMzkKB0j2scR2Jrrkxb+E
	zrh5cjb+L5Z13T1PoM95O2fFHVDKAIQuL1JSSnJq86SObUOTBWmZ7d9poKDq4JRHu9uvwk0rbRJ
	JGJIcrBCgxGrseCgfidnNLzLOHZ7d+FKhv8AMeCwV77fej4PPrgWa4B7QbELrMdKlmw==
X-Gm-Gg: AZFdTZeZAzOjCf7IKuxnAT6niA/Ac8zM70eB/U3ITgKEMB9juHi0wjNbIqbSCfcsGq3
	3LIqsd9kzilkeplCUs96Y9ERuI0LkMVmd6BpH/BnTKkJ1CzNDuYa7WhW+sXKMjhD6L/Ay+afhKI
	FMwU4Mu/Oygyqt2Vmv728uOHOzYyFzbzmqcsfVYjIsGTKhiTZLRmJh4cpVlLoOL/+ijCYuO0a2o
	06t2BAr8C14Im2ssvc4gpF+ej7e9dY8wcnz8NPWKX/95YGSeFNkU9iXCReQY+ZFIbzFyXo0Cjhq
	BSFYnAHFI8TaQ4bnrM6rWOYEt4HTAdI1DV0Vd5bGmwl3/9ew/l7fxWE1rO1AXT1iTx9JL2gL/Z1
	om7e4bUdBNwzDWb3VG7H2TM52ynaSxVVFYdm0/AkPua3YImAeY7Jjgv18OAnKUaZm3rMOcCupVH
	lLRaplB9jhP0+ndci652/pBwbeZGGtIqJ4FMZ9hZTP5krwXyKZj0SlRO8hDsKQhIZoXCOOHVin/
	+CHilueUEXTmKFwb2hPpgXX7/owtjEz+tuFPcwrfilqRtXYVPaj
X-Received: by 2002:a05:620a:199f:b0:949:569a:a3ee with SMTP id af79cd13be357-94ac2e49fcamr482957885a.20.1796824285548;
        Wed, 09 Dec 2026 05:51:25 -0800 (PST)
X-Received: by 2002:a05:620a:199f:b0:949:569a:a3ee with SMTP id af79cd13be357-94ac2e49fcamr482953185a.20.1796824284977;
        Wed, 09 Dec 2026 05:51:24 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac43ebe5dsm181182585a.7.2026.12.09.05.51.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:51:24 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Anthony D'Atri <anthony.datri@gmail.com>
Subject: Re: [PATCH v3 0/3] ceph: serialize O_APPEND writes across clients
Date: Wed,  9 Dec 2026 13:51:22 +0000
Message-Id: <20261209135122.2663178-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202-ceph-append-excl-v3-0-68fdbef33f32@clyso.com>
References: <20261202-ceph-append-excl-v3-0-68fdbef33f32@clyso.com>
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

Hi Xiubo,

The ticket in patch 2 orders __send_cap(), but not releases embedded in
MDS requests. ceph_encode_inode_release() copies the whole implemented
mask even when the request drops an unrelated cap. If __prep_cap() has
cleared Fw and the size-bearing flush hasn't been queued yet, the
embedded release can reach the MDS first. The MDS can then grant the
next writer Fx with the old EOF, and that append can overwrite the
previous one.

Please order embedded releases that acknowledge Fw behind the matching
size-bearing flush on the same MDS connection. If that ordering isn't
established, leave Fw unacknowledged in the request.

Thanks,
Alex
