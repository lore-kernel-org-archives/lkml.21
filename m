Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797610599;
	b=TdV/EkYSQYlETMAYI9601J8GlrQEwGzbxyP1qtfZDPb0ZRIGsX7K0wy9vhVGzrEAEvWp
	 dkNcslGBVsE8mxenRdhpOEdseMqhxr+UY/CZs2veRopuU27ac2jC5shOd9fYDAejjduY0
	 yvJ/9gNHvGT+ZqtY4aDbqZM85C1bzD6gGtLg3mvTwFR5n09PDKE0vjmdGk41z+sHAwlu2
	 yE//9E9+crqXgglLKtrI+m8T8tv0FYOKStaxnrhyEFHnwegwGui+i+5Swzc1h6FDzK20n
	 0N6q8Xuni4+NWw3H9dMJbHK3/wkaLr6tvyOwMORytscZMRQIMMh4thBexgwU3gvGPJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610599;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=RPTCPfi5dA9yGY4cjgS695WmxOE0SPRgSWnrd60gjKs=;
	b=rtO7BvRbajfwkSrQPa6ZDUeOUpCJd2Uhb58yiH1IUcBUX9JBcWLY5TmsOUqQDACa/5jF
	 ohnuygsnh8BQ3pn1Z6HujStlFPgiRJz0GQmOD8LSXdnKnM3E2OfWQaa6i7ttwso2Fr+En
	 wbEi6NmcT5PkGyTdwsm6jhsWnJPvWanEsnLpzNSiHGyBgeRxD3MGu8mUQDp0hsm1kju/D
	 0txR9rPdm6xG4m4KoETYYLS4FW9b80D5IFyZYmxyN5hds3chC7w7zw/mm4DnOdUDqhWyk
	 7sgER+QOTKNmEZRF6Pj4bDfsFaKCBnvAvzeUS8yMtTqfd/7ckzu84QuOqc0/QdGHxpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=djl006mO;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=fbORX+4S;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1B35606A68D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:16:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1B35606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=djl006mO;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=fbORX+4S
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797610597;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=RPTCPfi5dA9yGY4cjgS695WmxOE0SPRgSWnrd60gjKs=;
	b=djl006mO3y/J13o6aLNW43yNcd5dtWXZwK+Imfy7RRoX3df2cthq4Z6mDMZNn+oUsND6kD
	Uh8FsM6eHMyNCj5iLGdVUY5u5nx0PoEhhPJnxApsSB0yfVGM7EN/RmVZHOgsewQVstoOwp
	qS5kk6zbYR5Ke5IHUMfdh6ywJ/UKRLo=
Received: from mail-ed1-f70.google.com (mail-ed1-f70.google.com
 [209.85.208.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-439-1XykWHVIOuKXpy8iai-CPQ-1; Fri, 18 Dec 2026 16:16:33 +0000
X-MC-Unique: 1XykWHVIOuKXpy8iai-CPQ-1
X-Mimecast-MFC-AGG-ID: 1XykWHVIOuKXpy8iai-CPQ_1797610593
Received: by mail-ed1-f70.google.com with SMTP id 4fb4d7f45d1cf-6c420fce723so1698590a12.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:16:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797610592; x=1798215392; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RPTCPfi5dA9yGY4cjgS695WmxOE0SPRgSWnrd60gjKs=;
        b=fbORX+4S897wkk1Fkns9lup2aFGQNX/n7rBDmKF0GvdfBcEvxtDYcrZEMWtPWEH8x9
         /dSg6Dg2Nqr6snT7UUdyAz7lYKql2y3ygzQfII9vo/beWpOIyYMqROhRzPUoH/3Hr8fs
         LS5l1V3adU9p+ACbOYk4EMeAvfgWBbr/jFYRPqJfe9WRoxFv58mGle4bR4+OsSDJ61y0
         QRyz+GTSiQWpf92TyzIGTHEKa/4IFaasWY8MoXTVlBhKlFS2NmWSkChJPw4eD5KVKkRi
         EHO0WPif8LTYAWstXjkjn7FU6fKx/rsNGWnRsPg+v4Ghkg209WbJYiYIkOYobAg/Q0OV
         BCJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797610592; x=1798215392;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RPTCPfi5dA9yGY4cjgS695WmxOE0SPRgSWnrd60gjKs=;
        b=OD/cICt06dKFD1fVY4fHoRkbXzkUCFcWwLfrrTtz9mA/P64H/Hv1X7pUUpUH6uMzlS
         88iYv08fww+glVSqZc8vDVU5WpUDBUujwPadD65STfusT+X+k7CVJjRjZgR4CPCPIla0
         LI6m1AWg6wzJdFlzgPKj0K4p4VSfMTJhATNGR6MPKlLXnLPwQd2waa3Bs7PVfXTL0+ay
         BqqTVYWk83AM3FE7eEBNGeb+NCqJQC0as/vSG3q7QfA/nWizBD7T7ETtiDGXzv0nhSst
         bDt4o3B2df9N+thalkKKTmUSG2qjVb4+Ga4fTOqVdK4P/ZT2+tg2tj4+HWZbjsJHFL17
         r5aQ==
X-Forwarded-Encrypted: i=1; AL+hErG2nFwypPrGnW1s9c9VA+WBQZmhNaGNj+6Yr9TnIXpa+26csoE0uxDUrRRuXTNi9PA/OKi30lGDG6TqUwQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFav7oVPCGt1aqFTiSVraLt2wBCt4iZWPCZBT3rOWav9/BA5C+R
	pzgX2xiho4N/pF5/jeVCKbR97nn2P+8sXOAXNMqBSsKOE+1wS/r6UEo55pLoV/AVUCuNSUCxZzw
	JlI65DW3DlHxSAgilqJQ4d8w4EwFwn/SD0hb0NyZUfwYUEleiiT9D5OpvBx4xBpvADw==
X-Gm-Gg: AZFdTZfjxeNSHIsP4z8tg1X+xcprT0ARbyIjyY7mBdyx5KzaWm7TFnux3F16/3cYVVB
	lbRVw+wd2op9Xn73fIiOkjLnhDxgoBx5t6t48eanzMPOQrTvdTOoDvfGq+kxSP01++fCYi0q7Jp
	LgCKjlIzQbj+plkLGu+XxxqoIMJ6hdoXC6lDR1VMGPbLB/sgZTTFkkB63v9nNfq3oa9uydOHWFX
	1obnKm51zKA95Ttr6FzDS9scLEIHuRs7k0KBV21nMwVnfJPnUP3CfJG54wSZuITDkUmNDdJRc4F
	Ay3grxBtg85l0lsrqbozNcIwqlZArBw93cOuyUwvdS5zN/WRInVZsKpNjtTz4snXynw5YzqywiZ
	51EhaJOX3phSm3TSBGK9SGvFW12CfN0xr+zWPuS/qr9f6RDHsSlPAqSZM7mffMvDWBxyHbkdcvV
	geEpOVPYPSKtf3Bnlm1sqVUIHhy7fEeN4+u+7ybUc3hcIq7MAFsrR4RjxGcJP8rQzYBDA9/p5p1
	S1PcxqMrTIur6OEblVJXRi29q2hfQqfVXAXO2nH4ZcIoEHgBUnvjZvvlZg1FvI=
X-Received: by 2002:a05:6402:c46:b0:6bd:37e2:d0f9 with SMTP id 4fb4d7f45d1cf-6ccac9c3339mr1692170a12.1.1797610592522;
        Fri, 18 Dec 2026 08:16:32 -0800 (PST)
X-Received: by 2002:a05:6402:c46:b0:6bd:37e2:d0f9 with SMTP id 4fb4d7f45d1cf-6ccac9c3339mr1692137a12.1.1797610592126;
        Fri, 18 Dec 2026 08:16:32 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cb1fc01302sm1911878a12.2.2026.12.18.08.16.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:16:31 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 0/4] ceph: fixes for session teardown and request resend
Date: Fri, 18 Dec 2026 16:16:29 +0000
Message-Id: <20261218161629.4034173-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211-ceph-session-reset-fixes-v1-0-63caba1e7917@clyso.com>
References: <20261211-ceph-session-reset-fixes-v1-0-63caba1e7917@clyso.com>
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

In 3/4, handle_forward() drops mdsc->mutex before logging
req->r_session->s_mds on a session mismatch. A reset can move the
request to a new session while the old forward is in dispatch. The
request reference doesn't pin that new session against another reset,
so the debug print can dereference freed memory. Please move the
doutc() before the unlock, as handle_reply() does for a mismatch.

The closed-session case you mention in 4/4 can still leave the syscall
waiting even after the peer responds. If CLOSE aborts a request waiting
for a remote xlock, request_start() drops the same-rank retry while the
old request is still active. The lock ack then lets the MDS clean up
the aborted request without replying to either attempt.

Please pair 4/4 with an MDS fix that queues the retry until the
detached, aborted request finishes, and document that dependency in
the resend patch.

Thanks,
Alex
