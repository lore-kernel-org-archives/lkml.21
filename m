Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906902;
	b=Ng4D03cN5x8kx6S+526oCJvvlRLelVrLsBDBG097ON3qmAzmwsOGBqj1qUPvBRWWO42r
	 +ajXFRMS//mzeH8vx+2MOgfMxTvUOgETFe58uUK7hC3/hcPMWVazw0J+UUzxH3FnGsYba
	 eLCeGDVCAB78PJNb5uS4WWuS9AyOipS6EZRv2XbeRv3JGczFYiUbGh0oUjGp1NFk+Ubi/
	 nrRn6HdmD2p3QtXqATCNaUk+0CU1baym1R6ljiEi1iJRzM+7gw+9H8i+p0+X+Sxd5Diwm
	 Sgo1p5/1V8wNi+dj3WiLFwXzveqYHqFGLFDqUDIEJO3kudjoLSGqoScPwL15myHc0uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906902;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1muEb9jZpNTo8dFO5JS6oCR4KfzMZPmYULWXwleLTfA=;
	b=p2+bMqdW802Cv5L+xLhnVdlc2grXZ9B8LrxgaTUo/oO/edukQwXdVMQlvmGQtgJo3F5N
	 hcnEBfH8za+xq7hcNhyjeBuwgnwLcUqFGjVftIkZ0h7RusvmjEf8Es/36eOzgo2BTqUvu
	 VETjnaVDtzfwPZl0WkTb16sNCZwhf1DWW++8Ul2dMWrd0nAhCoQMDg3W2EBLrnqFvnzfu
	 rVSzrgksqaYBJqieCkClUTKlpGWpL8YraVkIvgDY1SWdAQajhNcx7+f87sCcjpacGQVUL
	 Oq5HuPyEAEmYBDKFpeg57PQKpZyxqaJ+VJDM0jsq+/zxFN9f8eizUKYUI4cPATDfrnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=M9rdYFYe;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=JmFNQ5N5;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64D15606A685
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:48:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64D15606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=M9rdYFYe;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=JmFNQ5N5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796906902;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=1muEb9jZpNTo8dFO5JS6oCR4KfzMZPmYULWXwleLTfA=;
	b=M9rdYFYek8xeEFgMmZsqjrKmZljM2DkQOkNOSkoXTt8GCysPy4x9p4e9sVLZDQyIpAjhEl
	uaT+JD5lIIWBnuCKvgt/GYKVHlxqbFwrQvM+P8vePKyflslVnsPncc1vNxFs9OeM1Llhjm
	INADQXbrqXD5rJE4TagW8yQiNvSUiWg=
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-21-18-WVvD7OIOc7XsUatJ_1Q-1; Thu, 10 Dec 2026 12:48:17 +0000
X-MC-Unique: 18-WVvD7OIOc7XsUatJ_1Q-1
X-Mimecast-MFC-AGG-ID: 18-WVvD7OIOc7XsUatJ_1Q_1796906897
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f5844cb60so173213285a.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 04:48:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796906897; x=1797511697; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1muEb9jZpNTo8dFO5JS6oCR4KfzMZPmYULWXwleLTfA=;
        b=JmFNQ5N5582q/0QE34bKdRmalsBshkN11Q93CyltIVQ/HWvsmJnku8o+XuadueNHE+
         lEk5e1ohdB+/AHnI7ltajkIRtd3S1vyEZN/pxCyqhi4+9ZNoFCS4BUQD1XAIE5C5vJZC
         o8gjsG5Xc5owQ4ac24kXj0Z+ADVb0uHg6seId2osGm7YAzTWfIUgh7ZDEJzhOqpM6Bzx
         GaOsrQtYh8paRxb+Z+1llsWViiQlS6B9FPpdSGU3JqIVyRYJqxzvwpZpUWa+DS80sE+K
         6PcRzbedr2KIt/7oPDx9yINJlTv4BEECNscS5069vzW7lOMnn6KzH/2Te6eQ7V6Yq4J8
         vaYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906897; x=1797511697;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1muEb9jZpNTo8dFO5JS6oCR4KfzMZPmYULWXwleLTfA=;
        b=QtwtUACEU683TjyhFKd/S2DDhLWz/+yght1pd+tzbgarXJTaVPktPre2FhR8QW6HUz
         yCLBLATarQcgBoJ0YxV/s1SD8EtX+1/D20Z969RJ7p+vgfD2hNrjRTCe0wkEorezwoe2
         V4B6Pj9Q3G9RJjeX9ROQSTyHyjoydXGLCU35P8Wm4EyfLZFQJTO8XdcBsbBKhgjzhYNX
         Bk4nAI3uxSSQGS33ThmSxReQSfbMa2VJ4PDilYJx0cl4kPbhPmFTVi3N6TnN+vsmYwfo
         N1f347XMIK0yLpE/G52wgSPQD08YzXWn0NirkXWPu2E9hqsmPZyvaY7SklF1NDnVKNtw
         mt5Q==
X-Forwarded-Encrypted: i=1; AL+hErGHVVpIOzxeDDYkIGL3gdQoEA7SncYHJV/f/Gsgp9qeq5C+um2sRHPLUq1uIqzWRr3hPsp1rIMJzNK5qZY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8WiLM1P/Hi1O6B8j8xFxkj7mjYJAXF+mtPncjHj203unvULsnI
	knJJ1bghwYJdLYd5HOXHpEfCo+biDO1oGDuGbXt5/bLpUztJqgdmqQTnerLMPWAyEMOMb2/Kwbj
	70GvDxs4/DmmituV6u6+fNJJBsyYapehtDJp7T/tMixFa0L3r5wNAURb+SdoOHXFTkg==
X-Gm-Gg: AZFdTZduxoMctjDlLPQVyIZGreyqD1T5KkVOObqp5sTr/o43cwx42gM5dcPjTWhT7Xx
	KP7Uy4wgDdsfliApGejqwnJjvHmOHOBcfjQX9XXBnfc0OxnBpW00C5V/1w2LKZvm6I83/0A71zA
	i3HVUrYA5dv+6iSv3EOjxbORtAuS0v2Hw21A+P4F5awHOaeZ1Z8buEHLpYGPL08dIH4RRlqPR1L
	F5ZhtvuDfAODMc6KIrCpCowR/KwA12Tgw0BTGJHk9ULviDRwzh2aiOzYshTEDIKI88Vzbdhq8z+
	QSKiYh+s+WonLwAYnP2JN6y3NqvgNcD0Zl2QP3L6RLte9H0HENBbdBSatFv944SujT/ziM2ruDl
	u/mtS78HDczNFiinnXqhgGEACzqSstpcWh1oCRRJY6WA9budLUYbY53znkJIO9Ye39qeZil8E26
	XOQ4NZk+WDz+DqLKdS6LKLMTV3jqOYOMgWPwaX0tTu1wZa1mFa93/7QQDqqCcqjpdnau+J7Eu53
	asUp/SGjHOh/GtdygXxXDaVEE7gwwXsCJVj2CaqYekDPqtmbTzq
X-Received: by 2002:a05:620a:17aa:b0:93c:d209:4ea1 with SMTP id af79cd13be357-94ad2e00f6cmr372102185a.24.1796906896767;
        Thu, 10 Dec 2026 04:48:16 -0800 (PST)
X-Received: by 2002:a05:620a:17aa:b0:93c:d209:4ea1 with SMTP id af79cd13be357-94ad2e00f6cmr372099285a.24.1796906896279;
        Thu, 10 Dec 2026 04:48:16 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac43ebecesm430320185a.13.2026.12.10.04.48.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:48:15 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Shirong Zhao <shxzhaosr@163.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] ceph: validate xattr blob presence in cap messages
Date: Thu, 10 Dec 2026 12:48:13 +0000
Message-Id: <20261210124813.3095801-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210044940.20-1-shxzhaosr@163.com>
References: <20261210044940.20-1-shxzhaosr@163.com>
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
