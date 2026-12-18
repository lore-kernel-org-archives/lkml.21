Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616102;
	b=eCeAcg/I6lQS33tbSJasy25r7zdIjKqScvWLctnuN45w++vn1I6ACy4AuG1+GZCGutsq
	 Chra4jw1bfEnRLgUImSePCaL1TJcSnd0vbvegHnbvsPfkWyGocOJ2YC51SRp3u8aXjAP2
	 kX4B0qRqG0zLD0/yZQMkMEMW8byLLLbegTC3iy8887tHhTBsUD+hdrhMUIs9bP7yNKDBI
	 KDoF7/kcLkJYwtsJP2GmMjE1fPDsQNkdnyj7CbM7FENM282GnSjSgk1duLIir0n+tMK2M
	 MTyH0x50hBFDq9XjKi41zOHgyBiKNeLTfGQCaCuqeAoGfNcyF/MCkAqO3cHLIVj5YvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616102;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=HLg7uqxcbypa63QYt1ksyAQq78agwOyX8mNB2vj32Zc=;
	b=cuysNYYqQO4GaZOCrIIrPCLNmkAw9mJYnethuTc1Qxl9Y4802CFCIZ6yMr4b4Rz1B6JL
	 1B9CQd6YgKJvdRh3e8wYphcK7sn7iuGOJU8Hkg2OYBlc/YAiY75skx0fm7N+M65/phfhX
	 TF7sphHRZ3GBYhaOJeRgf0lx52t7+UvIpxqMbRNNqSniliOqEnj5QwygWnxKSCTQiVRPs
	 tRBwAMWoCDK03mM//bttTbPNpxZtUIbY4JrhH0cRcylOQLeO3bj81ngUfyZodz3PkAl87
	 eJzhHm8n2Y3HN7yzc1y6kTH9lpmlBmQFdr6KFx5RLHJUGczpS0E9cs41jp1OSPUuVXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AojL+mfL;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=T17WJRFq;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D61B4606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:48:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D61B4606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AojL+mfL;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=T17WJRFq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797616100;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HLg7uqxcbypa63QYt1ksyAQq78agwOyX8mNB2vj32Zc=;
	b=AojL+mfL1TmtXvMPPPTD6EGMh7s8FhdQMQcHwkBytxsy1i3YppWqC0MN75QUSqWs8IQtHA
	jPS6P10PYIHKQRI4R+H0ORiicz1A2IY819Z3olSHU0CTQcEB0m4KlAlsqEgcwyMGCblYYK
	WeiHI8ZGgzZszwKwz1R7iQ31A250UWU=
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com
 [209.85.218.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-75-gNzj6BADNYGA-6-62zkMAw-1; Fri, 18 Dec 2026 17:48:19 +0000
X-MC-Unique: gNzj6BADNYGA-6-62zkMAw-1
X-Mimecast-MFC-AGG-ID: gNzj6BADNYGA-6-62zkMAw_1797616098
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c5574beedefso31381966b.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:48:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797616098; x=1798220898; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HLg7uqxcbypa63QYt1ksyAQq78agwOyX8mNB2vj32Zc=;
        b=T17WJRFqeG1g7c7WhSmJvAtcfEEvbsXkCAFSZ7eQ5tLy9P36JCqh7Ji7I84pCgJOgZ
         mWB+QJ6TWYX2dHf4K0I9R5IiXRZoxosAWyQaFs7F9pZeU1/QpmCxIRpU8E32DJnrM/5E
         FRf6poznsjujicoKN9fF8Iac9QHHRJSBKv7GdSZCypQ+1xEwF79ny4mtvEGEH1M5ipCq
         Z/K+xH5HSgCEcG26c5SSlJHBZ0mRG4Lh+/11SJ1G8SRPSyhOPFdw71O2TXTCimCAFByF
         JrhDcCf9TvA35EF0KP+jyDsuuNgMKa20vi2whR5IcrWwyI6ICspkjQE2be4ZOsAdPKbr
         YGmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616098; x=1798220898;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HLg7uqxcbypa63QYt1ksyAQq78agwOyX8mNB2vj32Zc=;
        b=yXN8i7HVJB4GJklreNjpv5A0m5Kk+Zq6+gHtENVrg4r+W3k8rrJ7IJUVpJVHwyp8uI
         FHhAHk3m30CpJY5kpNyI/irXlVvqQTLp2F8Q4uXZFv3V+m9OYTZwzEYg2C0aWkYj1tBx
         H8SpPEzmKtY+7QES534nZxfwAFrsk4/urn22JIciCUMvJ5n+VRqDOrGoVw08hSj9BNxg
         2fAhFC22we+ixgvKX9lAAOj9OrG7/0KRJn+QNaIIrponks01BQzdEi4LmOXG9aTCS8h1
         LtlsSTV9R3wsfNboTV5wTerXeGJxEZj5afjKQgGPPXgA5KucW8Aea4VxOaG1pfaHevVJ
         4riQ==
X-Forwarded-Encrypted: i=1; AL+hErGZdZSXQLPpZUvedXCCX8vxZcLnzhMeuiHjCzKflDelVkpLy5c/SuEF7KUkC7wcNX1BQMUlqr2MASSNNn4=@vger.kernel.org
X-Gm-Message-State: AB4q+uER+3HpmqAeOvJn5+i2qc0NZ36WcJPb8NS4c/lqdwsgYMAs348x
	DZhZyr61qX/JsEjC4LBcOFD9vTZIxrJ5pMCCdpNFw+tYIBcoNwJZinjshqmCuF+PkX9KrypSTmz
	SiOIh1Q/98S/Uk/ezPQ9KdFiA7+iIFKht22ys9f5jm4iSmU+e6/cCpmrAF0K4gCf0WQ==
X-Gm-Gg: AZFdTZcLK2BVRQul8bUhXMIO7G6W7dxl3JwzIEjCWmIRiv3IHNq1//7NFW2HLlboMF9
	BHsrP59nd4I+0F+q4OBnmDmOd8Vw7o19nRJaL0NS79o6HEqux2b2m6ZumWp2drnAxVgJwVbhaed
	mlws6JvPa938kMV2a/tDX+49+I6IkUv/X6eKC21svmYAZab63Vq0bIWaaug4ymGdUmjMb3bK90X
	qkLWbh4IA4kPo0UP4mCnjaIYf3oivCEHmxApVU6xdCxLHRltYvJeKRSbJ3DZVCNOVee4TJ1EVDw
	O9dJwmTiuYxSftkvJS/2POReoOQRZZK7GKMeHLQNZWUpJHlpQB6YuCYXZ6Dvy/0fRxGjxYQns1W
	or0FFQ5ITNSgSduQuVJQiOmfnGI8M03wUl5GIiuVKLXj5Q3tE0iO7NiVg7BNYuEzr05LHWJ6s5i
	QmojtVR/6K4W6OtYIw41SSyWu8YOzmDrT/PfvH3QEFWhFEjnRwd8MnERrbviPWhBeWnQd0CkXYc
	9kh/WoMJ45clghYgWMTj9SAzcVsYRi1GjtZ+6q1yWoiMu7pCjEf7kruB5HYpss=
X-Received: by 2002:a17:907:60d3:b0:c56:8d59:bf65 with SMTP id a640c23a62f3a-c56bfcb0c5amr223185866b.42.1797616097909;
        Fri, 18 Dec 2026 09:48:17 -0800 (PST)
X-Received: by 2002:a17:907:60d3:b0:c56:8d59:bf65 with SMTP id a640c23a62f3a-c56bfcb0c5amr223184666b.42.1797616097516;
        Fri, 18 Dec 2026 09:48:17 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e8fe4dsm284804766b.15.2026.12.18.09.48.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 09:48:17 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Ziheng Wei <zihengw03@163.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] ceph: fix xattr leak on decode error in __build_xattrs()
Date: Fri, 18 Dec 2026 17:48:15 +0000
Message-Id: <20261218174815.4046039-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214132807.227939-1-zihengw03@163.com>
References: <20261214132807.227939-1-zihengw03@163.com>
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

Reviewed-by: Alex Markuze <amarkuze@redhat.com>
