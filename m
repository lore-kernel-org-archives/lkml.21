Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667960;
	b=BiZwTD7eO8slouu5LJzSkblTZWZkUoEQeiMGRifwjVB4iHF+ITS1KO4aj3R5gFvdkGN4
	 SHsQRg04FG66DcxWQkcIyhha/JVh+TDaeJ/6rdWb+Csxkm2cT+T4IdWYsHXvnkWkBzfvr
	 /0Znr6EQNqZdRmTEiNqUEGvRH840/LWyuaWZMHdaz2vXPAXmFjjGWaSZviMgTCDYslrDT
	 PJixIx+3TviAdiehLkDZh6JV+EC9rj5r2fk94YapVl8DQmjtJjem4mrMJuFoec3ydrlzK
	 Ams1I45i8eOPIBiHgUysTMFqrRv4GhplMZmpHmYRP4B+vG8UHADXId48x8biKAlLXog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667960;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1muEb9jZpNTo8dFO5JS6oCR4KfzMZPmYULWXwleLTfA=;
	b=0cFaq8pPXYFCLpqhG1CEAbm4jA9D2zW1jHYpylT7q5zVR+PZZg4XaxVuj2WxYO7x51fW
	 Bqc8hfYATZCwQtPYtHKYiYwREB0NoU5eGoQeqz81izPeuSexfwQWZcHfOqq6SRGFKON2q
	 NpyX2Of2HHIfGt9ubmNhcAcdI2CqiRjEdSW+Q50jfkuDqi1iB6CdTq5IMcLd1Z4rhfJMy
	 CswW6EH6f7wgV9p+zryO0INvPT4AGBPdZK9Vy4ah82NOmULVdL4FCl8DcnjZwK1nQ2rxb
	 XqQPfjL5ak0besKjCI1/hbtRqfzJlPGHoa72hPamxdE8JPgMItosi72rapoiJLnENLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YQQ7FqIh;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=i3J1tG0g;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB243606A693
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 18:25:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB243606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YQQ7FqIh;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=i3J1tG0g
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796667958;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=1muEb9jZpNTo8dFO5JS6oCR4KfzMZPmYULWXwleLTfA=;
	b=YQQ7FqIhlENL4w20nKrRPF8rmMMfiRZMoxDBESd3L2z8Gezqft9Yo1HAjXD0iMh26+aEFZ
	p9twdT0txX2XPWWBP6X5Yzl4NABJaPzU1Wkt2n9UUJBouuGD4LVVGkDpZvEjc05KctxEew
	Aqu7sj5QTp6JlLvz1s07/OEFaYvqEhQ=
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-355-MdM2kIibP3iDIvMN5jVwuw-1; Mon, 7 Dec 2026 18:25:55 +0000
X-MC-Unique: MdM2kIibP3iDIvMN5jVwuw-1
X-Mimecast-MFC-AGG-ID: MdM2kIibP3iDIvMN5jVwuw_1796667955
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-949b0d3232fso522853585a.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 10:25:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796667955; x=1797272755; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1muEb9jZpNTo8dFO5JS6oCR4KfzMZPmYULWXwleLTfA=;
        b=i3J1tG0gTHlHoejAZFVFr8Uz+1WRarzOnw7zn1DOrKJVJ2EqUM1Qbt1wTxZOSnVX2U
         lJfcfHfYGNOVWMRpp7LI1N82q4YBlSEkuKfUzCSpw8wHfdX9xj/qozfcOJW6Y8ociOVF
         PT/PS9jUH9o+oATF99iB4HYRjTpxUECvuWIcPcUQhBZHXypXd0HxOad9Z+KaT+xOLG54
         lu+sYOsglj3d4WbxRpDeKZKxSKnEuuEbTgLGIaBz6npcjc92+9oGfLA95Q0Vq5oj4syg
         lEQpc3GAGQtnzjWGpT+2wu7FYiJSPOnZtVnjMu84mHJbeLZ8v9mPAnknqZZQJWMLo5g/
         93uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667955; x=1797272755;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1muEb9jZpNTo8dFO5JS6oCR4KfzMZPmYULWXwleLTfA=;
        b=h4XXxIWEODwjZmtBrlOIW1hDyHXoklDVAPsd15C/kbL2mQDxkHaaMj6LPB4WqpVPG8
         6dMp4AaQ/KJFhBF7f8JWGrE/z5WT0La4DTke428/NU80Bkl1yUAsr3HDzfrncg7h1iI4
         /jkxXsppIxOXMj+zOTYC0fiAlmiAcWzWY9yyeVziEzFcqTGY/0u2u6Vma9ay0mZJ/8Yt
         gDIboYUOOCjBVH1dV+15aRZjnoevgXqk6ojExPqSC5mwQ2mfw9MAER8xJx6UK+VnOvip
         4RL4aehynNTR0uug8zy3E/mBGew7KMKI4dycg7i6yEF07FinPxskCzC0DfajElsKMfX3
         FLCg==
X-Forwarded-Encrypted: i=1; AL+hErFfpnF4AsJuU4RwIPNX+41EgPsUDzp3PgJSggAuYGIVrYO2IZ0MVHeN01P/xlmmoA1Furu8M/7nDVNevj8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Na+a8cP6wWiygS72BP/vRdb8wV1pryXJZBv2GVNnhOc/qvY1d
	Beu+enMLYzfkzafvXp0hzueYPZqWUciSMxcI75xHphjO0HeylbrszIPDI4lOB55XJ2aqT5zzuD8
	YVEaWvMXjX6nS0KL7NUyBpq+x074USiMsiJbgbhz42D6sauZCwhWlYxkhtQX8Op8YRw==
X-Gm-Gg: AZFdTZev6rLZ3t27Jlw1kvMv/GTWVtGWIKCD4M/VB735rjHnfx4V3fz0miWnt0vRzB0
	3FF1pmnKAP6L6vBRaV1YeTPxk1K65Kg0eMLewCqEplz1HhFm2ElRBuLfTF+1vCNbJtf09+RZKjn
	nEr2eMxhopqzaQ1zCezmd7dqRUegdLbQStqflc9HkGLUb/igzpT2VxapKaBttwlTyhDJtbY9jrX
	0Afspsxot7sUYTGZqmYZlAevbQtJLe3TPavhQ75A/5o43S8wCKnJ1M7XsgkNRVnxUHuMPcE4VaD
	FzkPDPWV0P+PIqQ+Hw1r+I+wVKx0EP2hk0dGF9Ofk2LZwhcJoWxqeLxTjKMd8XiEPEYlmtKu+jA
	YGffPDc8UuH6na0BKV3TPQbu+HmjvhzEq5n3yA/4vdIy4xL7EDArXIUNZM5YJQyOh7WKJrIGC9m
	5JDSu6sCXeA4OY1+A6P/RHJU4gGSkl/gS5F76ZjWxTglUKh7VQHULORSckCCd9QvCRmDdoAVbyy
	bOQIAjqBnORpPV/tga/Id304sUPAxoo1m9LldKM3qz40lKK30Rh
X-Received: by 2002:a05:620a:4443:b0:949:7c8c:54c7 with SMTP id af79cd13be357-94a82f47a64mr1669412285a.72.1796667954965;
        Mon, 07 Dec 2026 10:25:54 -0800 (PST)
X-Received: by 2002:a05:620a:4443:b0:949:7c8c:54c7 with SMTP id af79cd13be357-94a82f47a64mr1669406585a.72.1796667954344;
        Mon, 07 Dec 2026 10:25:54 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f47c9a8sm990923785a.13.2026.12.07.10.25.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:25:53 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ceph: do not round random read misses out to the stripe unit
Date: Mon,  7 Dec 2026 18:25:50 +0000
Message-Id: <20261207182550.1645317-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261201-b4-ceph-random-read-noexpand-v1-1-19f1fa29e125@clyso.com>
References: <20261201-b4-ceph-random-read-noexpand-v1-1-19f1fa29e125@clyso.com>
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
