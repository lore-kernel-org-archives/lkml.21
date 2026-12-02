Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217068;
	b=WUpfUC3DzLyeB1V25/VRXRvm0TG62bPzqh4nP4mP+9s8B9CTlzBi8yNU1jcXHHfkCWF0
	 YQ4gMbkCWmgoqsvdRD2apKGIlrtrUg1CTgvqNgvrbFQjlgpOApit4RiNesRCVbHn4bRUj
	 ZraBG+05j7crwYi424VDThbwrjnQk04Xuy6tKeqKwXucwnW6egOUXrdw6Fx0mgOqU8L4A
	 ZbwX73JwhjKg1afH7a3P4MIqEusDrqJIWoCzQKjMlMfb8Td4rt1kfvsgnWMr5fbptFdFP
	 9xZ65OqqECZilOCDY56XyCS8q+YdRTws/EX4RsP4aB2IJcUogAA5Hzu1a+iRCjIyQbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217068;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=it2waSZOad4VrD1UkNlK7qEart22rc+AjGRvUAR+zMs=;
	b=J8gUgJlp6/a59ZtdBpqrcUlzfW+fsJ+oLhgHnAn0uEJ8oYtG1J83QAoIRS3nPoPt+Mk+
	 7aXKmpbPh0OMPb7zT2u2K78RYzR0ZTdWna5XTbE0EzywTnFKffXVBQXV9MV7l2jMDpkax
	 FiMwX+F6VNj2bNs82sdbBBRGkPWmvuoc/vQN+OyovKkVEJ4nIR49g2iW2/17VSPLhLt0D
	 Aw+lJKNqW0XlwVYqIfYy9In308mdwnXPRB965BEUJ7frxr8eUGFMkggtN6gs//pf3eUuJ
	 AkVOPA3b/KTrFuaHCmPsSqk1Vq6AXiUUvnGPIktRJpMWmpOPmW9fleuSq5yW1SdTN/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WVPMjGNA;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=RvJSXskL;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AA0E606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 13:11:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AA0E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WVPMjGNA;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=RvJSXskL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796217068;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=it2waSZOad4VrD1UkNlK7qEart22rc+AjGRvUAR+zMs=;
	b=WVPMjGNAQDqAlDWUwW0Seisjq8a2hBK8aPrlde2Z8891vKI3+mC3Gu+wrPhMFqAYD7GDXy
	8erF6k3X00Cyzujwf8xaJN07HUDTR97bXBdL8bhXLt0qoNnbsmDW6poXsQH7115lMNG0Rv
	uHlGTJ+grck3vU0KO+NbaMLs1dJvQMU=
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com
 [209.85.218.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-237-_ccIIYx7Nzmq67-yVODbhQ-1; Wed, 2 Dec 2026 13:11:05 +0000
X-MC-Unique: _ccIIYx7Nzmq67-yVODbhQ-1
X-Mimecast-MFC-AGG-ID: _ccIIYx7Nzmq67-yVODbhQ_1796217064
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c50549f6cf1so946347666b.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 05:11:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796217064; x=1796821864; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=it2waSZOad4VrD1UkNlK7qEart22rc+AjGRvUAR+zMs=;
        b=RvJSXskLn9HZ3qC/okDSSYKNBTYbQ8UDxFH+MTzobNihmQIZPCjRaYQq2iL6QRcqz4
         QYsBiB2YR1yddTxaGZ4KoHZjdxxGPyoRzyE4Bjmjp7tSjUre5SCoDd7HEfKfocudv20N
         UNOqk006/D6cmfPBFPrsFpgGom/X3T/82+XCzRqEsMgvtALYunBxgQxqxQmdwYGRkuXO
         u5SSAE8A4bYEhgYsTDr3mNSPdrgFbI8ZnV6RPniDTU+Bl1qz9uUidnOGsm1VTOYZp53T
         WK2RHbyjsxs5qLEWDVm0klGuWAIF9Jgkk5fhFgraPGR0qPHuon/f++vu6k5cnecMPmVJ
         o9gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796217064; x=1796821864;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=it2waSZOad4VrD1UkNlK7qEart22rc+AjGRvUAR+zMs=;
        b=Ov2DAYWrsAykFeSg1yCIBVYNpjaDICHpMD1+7VwSAuB5y7jiIq7X0AgR365snagH8L
         TArpyRZQooYsoPfb23FXaLJXERbIwVMfiOQRWJIwdPZOTxpKN56PrqzbhoXqmpujc8/8
         7caFb4mL3R1EKwHrb9sCQHOy4+AykRUjILAlogXXrB6r/hOaCjkldfyl/W3vUCRYkTzr
         8AKiroypUMFBVGKzoFvZw6uFnKWb494XPt0FMAXOGUaVgA9tNMyB4GBCmBFQH6v4N9fu
         RjnP8jRiEtcp6l0krD2hINHidhXPwZIMxDaq8rRep1UWunW8i84hlxVBSbu05ojFWAxP
         BahQ==
X-Forwarded-Encrypted: i=1; AL+hErFK47IqiYox7nSwLHwqxvv5NiwYvse3B0VUrr9OdIj361g/oQVHocU8KNSVSCfMKlkxpY9B0UuhwltAEm8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/6hzAXAKn0rbvbcLi1bXgja7gXz2i8CsxqoSuG+aAhIQQgL4Tc
	NlKbO2NBQf91/yiRe/1EFQhpeW0dIG36aDPyIvLn0yTqUenmhjQyQJjIIGWrMxgbd+i+YsiU95Y
	ZzvlLvDIVFWr7F7jESuqO+jXvXnoFKj4jvHm58YUCZqg2dkWW7frXft9+aGmrjsNlpQ==
X-Gm-Gg: AZFdTZenNq+i5mRmoRgBq8JWjbWEbEaC/yHa4BdyePAhgoLjnzo3YL8aXwEpl38MVM1
	2KHrYCwVuvE5TYze80SpfoZ+8zxLhGLT26FveriwvPKJRT458T5aVirEQXC+wG3yf0olFKaS6bt
	k2iSmGtXwuo7yvDtHid7R3+kHSMIhnOCsrSQW0fumRcEjNRr3z/9Ulovro1dCkdhX6wRVNrjNBC
	47TnyzdRLcQeqfWZ1HRFS8iTAykCIrBGBbHXuWqD89avh7gsUN9YAp+6f6MpTLb9HUNtjWioGQl
	piBUvB9LB1cF/NH/DcgnuusBGnnhlzsK/+I3t0fVvq51nSThf6gL48kS6KzBbQ5naoV7vZU5gvC
	H6qDbJeAKMq6JfxQjqcZ+gaa90vIp8UQvSg3vPefF+2fvYt9AT5LuWTyB2SGQM8ESklbzCIWkye
	foAVjEuTLgUHvFEe1NXD09lZRFiK4jWFXPrj+FSE6Aeih+h1gVMb2AHR+ghe4PW2UY+18pxFw4t
	tL1ytKGa8EMYbj2DAxdDrod/9OV52xfyU1uWYF8DSdv5klZN/sk
X-Received: by 2002:a17:907:a890:b0:c41:266:68a7 with SMTP id a640c23a62f3a-c513aacd82cmr3328775666b.10.1796217063888;
        Wed, 02 Dec 2026 05:11:03 -0800 (PST)
X-Received: by 2002:a17:907:a890:b0:c41:266:68a7 with SMTP id a640c23a62f3a-c513aacd82cmr3328773466b.10.1796217063475;
        Wed, 02 Dec 2026 05:11:03 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ad00d2asm1390543766b.3.2026.12.02.05.11.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:11:03 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] libceph: support pg_upmap_primary (the read balancer)
Date: Wed,  2 Dec 2026 13:11:01 +0000
Message-Id: <20261202131101.582425-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130-b4-libceph-upmap-primary-v1-0-247b0a3d2e13@clyso.com>
References: <20261130-b4-libceph-upmap-primary-v1-0-247b0a3d2e13@clyso.com>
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

Your separate "don't assume the primary leads the acting set for replica
reads" patch addresses the non-leading-primary replica identity case.
Even with that patch applied first, two issues remain in this series:

When pg_temp keeps acting [A,B,C] while an upmap-primary update changes
the up set from [B,A,C] to [C,B,A], even a read correctly identified as
sent to replica B is not resent. B can discard it after advancing to the
new interval. Please resend replica reads on relevant up-set interval
changes when the acting set is unchanged.

The new incremental decoder adds a fallible allocation after the live
map's epoch has advanced. On failure it can leave an incomplete map at
the new epoch; a repeat of that epoch is ignored, and an unrelated later
incremental need not restore the missing primary. Reads and writes may
then be sent to the wrong OSD and stall. Please make incremental
application atomic, or invalidate the partial map and obtain a full map
before using it to route requests.

Thanks,
Alex
