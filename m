Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796059693;
	b=zGuUHkAG8Jt32gFHuiaKHiNsWU0WSEW29n+J6Replbd+9AGp0KevrGDxbs/bUIk0wZoT
	 9a9otfyrD4/NW++YeQmc0kv4KRZ8qGZai5NuhHAaCRMI9ucryWMd/2KaHybetYXlFzc4k
	 8tNqLSpuKa0hcGfxxc/gQknjOMFsxND92IBhTGjqx2IbS4dpn1IMcoLmDoyPZtJjh07OG
	 Ks/IiGeJ32SXkNPTb2YNqn7sl0qR5Qf5P6IY1P95KaKlefkYblKwh8krFIIyBpnmm8PMM
	 otwrrFbrgm9WFweHRWdbSNGJAIclUzPX5be7FRNAACNrZvOO0CbMQAvVIjO7ATcxVww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796059693;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=xsoiRur7zv5OrUVJlTqA2s+Vfph4ZnuuLJgoPdAYGdw=;
	b=nDGiCuXI9lS7FhfqgyPZBFrBC4uSgHQS7Wv4JorPSnhzkQY4i/63N88LmEwoKofAeFaE
	 +vmo6VCVX+Ookui4RIjiSN2W9erkZtWscUs9Oda9/bLHs0oi+Q/ERw6g0GepQ4/TzPqux
	 DIG41chJZLw5VewGUxwR2OESDJ5fzWSHmG2jPmE5Qs6+Zi7TxJ7XQ3oJdXIx/28AQePWP
	 tPrBSiTTAouueRoQYYreyuZeH3HCb/KQHkmrbY+1iqgkCpclBiVe+NZ/CMq1XkzbagG9/
	 PgC+1SJILiQVJfFcHffxF2Ws6juCzhDaaSl9715s+yQNFiWsrx82SeB/PDLXeIR4oXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EzTgCqPI;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rJ3kDVeD;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C722606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 17:28:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C722606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EzTgCqPI;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rJ3kDVeD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796059693;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xsoiRur7zv5OrUVJlTqA2s+Vfph4ZnuuLJgoPdAYGdw=;
	b=EzTgCqPIN6dATujrJg+sDoR6Yzbj9w3IH7tWRNecVQfh6ia8abR9NdgLHqfdrN2Wqkqgf6
	gguFwvWIIRbYRzF2y4LgL4SERnXzDYbmxx5JuiaZCTlfp9gAqMiBn15i5dSjjq2wcgIy4/
	C/k4lPXLaG3VKjkNmJSQstHFVkiOTnA=
Received: from mail-ej1-f72.google.com (mail-ej1-f72.google.com
 [209.85.218.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-599-VLwT77E0OAileAKDIUg2vQ-1; Mon, 30 Nov 2026 17:28:09 +0000
X-MC-Unique: VLwT77E0OAileAKDIUg2vQ-1
X-Mimecast-MFC-AGG-ID: VLwT77E0OAileAKDIUg2vQ_1796059688
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c50547b4992so750069166b.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:28:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796059688; x=1796664488; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xsoiRur7zv5OrUVJlTqA2s+Vfph4ZnuuLJgoPdAYGdw=;
        b=rJ3kDVeD4c77M17Vku2oWEMfN6fYcrOncrpnWfOX0nnjKYb9+5/oXPHXxeKszb/FPd
         GuTm8Ix3wVcDE1THEWv6EMixgjchXSovG12w5PrAFpwG7WcwICuHxMdmiu/woxLL7ZxP
         2niyDKCqDX2BOMT3m9QjBRwN7LiGMmL71IMIMBxxu0EkRuMkpQJ8xz6pSwRXW6uEEQ5g
         P5M+HN121fSZEPE9LUKvu52HX5PBQdhEL2IveAzwAftHugk1CmJrMSR2gJcVZg+5k8jJ
         2azhTkWyNuIyevF/a6g94TXRsH6LxN+FMUXPMJfr6tGOLpweCOwJyyYLhc/7xB1zWfBS
         Td8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796059688; x=1796664488;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xsoiRur7zv5OrUVJlTqA2s+Vfph4ZnuuLJgoPdAYGdw=;
        b=GPdRKau/JS5GUlDLSSqRH37RhspuEA5sB58rTLHdXyoJl0Jf3GeFR1GxW4MnD7qPQz
         Pe5abiWfLX1lCFTYU4kJ0+BjyQK0MSjkUUiw+/DnppUqeakfu9MpQm5hR1uLDju7HTeF
         SQ3lO2UKR4qpjSnlhcCI3iPr/hQ3lLV9D3jSkC9AZKTPSov9lvlcvkoGCNrp9ObG4tnr
         G5PcYOgWIAVatJMscPyR5vL4vxNcRiVpcR6ycYcs3dvwAZxN/XEOciVngJ/vLJ18NsXR
         j2qhBfKFR2AIrM5WHXOwMAjUM3+EJ+Mi6+O9OAjdhYul8g4/96HWLDqkU2/YFnN06cE5
         TQwQ==
X-Forwarded-Encrypted: i=1; AL+hErHoXDR6dfA6SBSqOr5lubyH1Up3roApXdE4xHeJQgFjIQouFakLwUQzbuQVo2S2vYJwElM4V4Jl24KI8D8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8wqIbR+cZB3nrh8lxNGLNQYZq+Pf5dLaKYydJ9jjQejYSS6Mv+
	xTfulRW8vkM3xAuHMmsOqYWJS0BPRE76v+Y85elJ94DtYFGfDodG4fYhk5CsAOPQLdk8fKKhoEf
	rY/17/fQBDOSB6WAlxGaMG33aGEbVW/jmAUIchPFHaoUi3izkClEV+tma0b38I1C5xw==
X-Gm-Gg: AZFdTZfzIDSdMYxZVZQB45COnnI8OdxMWdnplCprtUxy6i4G1M3o2UlFmvVFRscd+++
	K6YOI0DOr2ogfDVrycvBA4pbaN2ftD4/nG+hH8ZaS6ucmWqPahTlwr8G9DbLLvY40lwKhs9shPv
	1/0k7m6OowZkUZZCuFwI3PUaDivn9/jeYMwMSS5vxiXUvuqjP2Z2pmOvF8CyHIpJiBYB3YSsYQT
	ZUsjLm/3AUUqng1MpHYlEnTWUM2ea0lHvGN2FnMcE/xOCdtYDSFtlt7RbGW3auk/6iBqf09j5s0
	mf/NBd5qmFVCx/fTbS75tb/J45J38SLvFppcfWT4lStmrBFiDST1CCWsO+dXVgyyrbV8LSDFyOi
	33BALo9V9QSbaj4gCnIuNFZjLlJMVh6MgiaBYB+YoveWXPJoXe305ChjIyRmILOdJwNmnZL+1S7
	Ki8ccTN0ocADwN9L4S/X5Z/HoDYg3GA3cyGTxPDdSM9pidsLBy029RBUXPjgFXl1epSpKsxvxqm
	hDTS9Ix8kcwX2k7dXgPRHPMTBZ9f6PrP2icAOkmP9K+ZP2s+Inx
X-Received: by 2002:a17:906:f885:b0:c4c:fd37:bb0c with SMTP id a640c23a62f3a-c513aaea94amr1905190266b.29.1796059688017;
        Mon, 30 Nov 2026 09:28:08 -0800 (PST)
X-Received: by 2002:a17:906:f885:b0:c4c:fd37:bb0c with SMTP id a640c23a62f3a-c513aaea94amr1905188866b.29.1796059687564;
        Mon, 30 Nov 2026 09:28:07 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8f70fsm1173941066b.40.2026.11.30.09.28.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:28:07 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v8 0/5] ceph: reduce mdsc->mutex contention in the cephfs kclient
Date: Mon, 30 Nov 2026 17:28:05 +0000
Message-Id: <20261130172806.129767-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261126-ceph-mdsc-mutex-optimization-v8-0-5bb2299ef4ee@clyso.com>
References: <20261126-ceph-mdsc-mutex-optimization-v8-0-5bb2299ef4ee@clyso.com>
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

Thanks for fixing the replay wakeup and the async-create submitter
self-wait from v7. There are still three issues to address:

Patch 4 drops mdsc->mutex before create_request_message() reads
mdsc->mdsmap->m_epoch. A map update can free that map during the read.
The ceph_monc_got_map() call also reads the epoch after unlocking.
Please capture the epoch under the mutex for both paths.

In patch 5, a delayed forward handler can redispatch after the original
sender has handled RESEND, even after a safe reply has unregistered the
request but before GOT_RESULT is set. A delayed kick can also send a
request that has since been put back on a session wait list, leaving its
wait node linked. Please give each resend one dispatch owner, reject
stale work at handoff, and unlink the wait node before sending.

Once request encoding runs outside the mutex, it can pick up the zero
that __unregister_request() stores in oldest_tid before publishing the
next TID. An MDS that interprets zero as trim-all can then discard
completion records the client still needs for retries. Please compute
the replacement before publishing oldest_tid, so removal doesn't
expose zero when another tracked request remains.

Thanks,
Alex
