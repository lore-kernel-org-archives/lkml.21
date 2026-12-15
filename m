Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342090;
	b=grAKfW/TcqSUqwLxP7SjXmqyihmXYozlkpbdJX82t7q/zZFWO/k+YLJfDhZQ0BUVk+FE
	 pTvylcRSjsmyK25CWy5pBRKpvMEpLmbXw9/n0X4DfZOqOq9Fe1IPOxTCn49YRvOPFzn95
	 Y9s57D0xy1aib+KmxJSOHS7lGjIOnp9/ws6AMDNmR/dVRgkoLPkSKGOyqJ90pAV5SLVwy
	 MIvkVq7SwLjQnVpPpZ0/OTTxfLpjNnJGDoK1zss1OJMty4jCPfKo31H69650Hy5JdMriO
	 mboCewAX1JjTRTY60ClMYPdKQbZjmRDIoDnWwbimxpymxm3lQFRznNX3jWcMX6FG+JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342090;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=u+T5vzDckh19CVLS5rxjWSiemq0ToBi7/F0FRq0LiI8=;
	b=SbDBhAQlMxJ3pfq1QuUiP2Y6XZJkdkZ37wb4XeedZDB6MlMDKYxZRUvtkvnrI1BzGjk6
	 adJKTkA2lfyr4UQhsE9n1q+iJCCmbv5WWHJ65/AdnqOsmnpO+g62CXGcvStvoueSwFZWo
	 GsRwHzJrsMMKNh/dL8KcnqJvcWWLgcsz2oMvvvMGBUiGcVOsRjv6WaClPWIz/fVSyLI97
	 Kbd9cJmmgw4egY23PNV14dD5BOas23FjlIGkVTQcNWms6SG3x0ooVf3oiyPqEjKUNkGyR
	 q0/dBInbSlVl9vULYlJy163kKKmx4NzJCPHcT5qE/iMayswkTxpSUl6KCy/aNB4lSNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="RB+rSD/P";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=qT9tAY5x;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 236CC606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:41:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 236CC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RB+rSD/P;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=qT9tAY5x
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797342089;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=u+T5vzDckh19CVLS5rxjWSiemq0ToBi7/F0FRq0LiI8=;
	b=RB+rSD/Pnogg5SbZkZK8sGmKaoQ/U8pKh+4E0rTSkU2F0nWaKmlrxFjC7oQ/x+npEjyaXO
	MMj/CTg349vgvxF762nZFB3z0m6WQkK28lyV+piJ8Vhf9m+ebD/dD5XNSKe2w6WYsFvryv
	G+yguhyCAQF4UCpPy54hGGBj7io+zYE=
Received: from mail-ej1-f72.google.com (mail-ej1-f72.google.com
 [209.85.218.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-443-o4RZ_b5VPmCmQmtyaiyAdg-1; Tue, 15 Dec 2026 13:41:25 +0000
X-MC-Unique: o4RZ_b5VPmCmQmtyaiyAdg-1
X-Mimecast-MFC-AGG-ID: o4RZ_b5VPmCmQmtyaiyAdg_1797342084
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c50c9af44d6so73146666b.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:41:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797342084; x=1797946884; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u+T5vzDckh19CVLS5rxjWSiemq0ToBi7/F0FRq0LiI8=;
        b=qT9tAY5xm6Bhf8R4WNUEDI8+Ro87mGR8wzevXjH+V6W+NClvPCubDdFYHLC0bxDxRH
         1FxIwnV5dYaZWOI4aBckkL7i+DVJPQ7KLxcOexzxOXT9yP6+fMdm+n+OJHfvZKNGg3Tg
         PM4UBhSXSyNQX2uws4whdeP8g6YMUwbPafeQLlfz7c+prla6ACiJ1Dn/d+8CNuyRKhFu
         dDDOnNvvCkRhHIXRmITdZruKpQimidntD1ZWabjgq25WPo9W380i54H2c+9HxfxIMs/K
         aYONfYFD9n6Jxy1T6J/WVhnFgmoPn05ck9zovXmEkZJQyo+8Kv4oRHgJ3YQ65fevMT/y
         qVJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797342084; x=1797946884;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=u+T5vzDckh19CVLS5rxjWSiemq0ToBi7/F0FRq0LiI8=;
        b=d3UftxQ8qsfvUXpT8hBQN30yWL/+H1Qr03aX+S5HlyjNOwKt82zbqCm2uLiaOgniJ1
         GkWZu+KN0iuu9U6YcB9T6aU+p9DJiICIuOCqkBPCoyNgidDU9RPtTWlRtGYTLfrb80mQ
         tUGeZcvGdQ3tKYYX9CwpZNFUQWJGeV+YtiaBV9QbWmUlPIBGeTzWHLYZDax9OLeYxG0Y
         Uht5mTZb0Cm2vmpwK4fEiIWCex0DNMjmwP3xgTV1cOgZM+o0pVMETSR74mB+A7lf9T/E
         KkI4zOzXLq8wcBrdt/CKPHdqK6WMXJeaoTtwi6JUzySRjnuA4AitAsJGykReZwzGDCDB
         Ifag==
X-Forwarded-Encrypted: i=1; AL+hErFS+D9vZ5PUXfkQW5TIVVSFeRW2yakMpIf1UPiwFDqO/HxyE8ccb10giHpmETIuJE3rz/VO/sDxhy172RE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9p/LKp79i0hwdTaxX68kUTrvfQHUQMXg/YjvLKbmj6dfrK0l8j
	GIceaDJtYjOsI5PQtpD5jIot1olkmxvJNv+ZQJbb/e4PscxaJIsxb1JrsPxNNYnYytR3ox9Fg7W
	wBDwW3NHSuXjRQC5Ybn5FRv2fKSZWRxPB6aD5goxd3Ac7W8dOTsV0RoG5doxRrTrzQYwxBzc7DU
	IH
X-Gm-Gg: AZFdTZfraLb7q7VeUm/2M17ae6DARmEg4iI/MV0B8amdYtxNkTDUc5kKZjeoppa4PtO
	5pt8jzpcHgdikBxo6Ez8DXAAn+5L7tbpNmXDssjhMoKgL+4QJ18K2j1mYO/TGDLsLLYsIMN8ggE
	a1DcJt6ynJghD2VIizPCi4jwg631Qid8mcQ1LMfIN60dopsoAr3Qe6niZOdbZKYPIGaeDwcEDY9
	zwsSRtzppA94yaCWoWaGrb6NSiMRFenG7p5oBhLq8G+Lpe4Yu2sEcHmhSlAc+fW5RVwAP6TSSDf
	0WDAZI2R4dnYf2OI+PHYwuU7XRSlHTwznxm/WeYb2BppUClPxbcKNKeARKSCrxmJeZ3sIYf7Hof
	RFWMo4nqmAZTU9L7TpYPkjuuEpj5CCbAvJXoFmG3VwdWOOO7yh+pY2eHXflIeOZ4ROJ8zLw3lW7
	YtBXB5XzXaY69rYXcaH7PQODQC26fo/ZTBYNZVjznBJc6FZ4tszKYdFD3Mhof8WSv8IfR64nIY9
	Rrz3yK7oMm/aaMydn8qDZWZsHCm74UN8gSdJlw7n8Bq3B8YzXUq
X-Received: by 2002:a17:907:e146:b0:c56:10ea:6db7 with SMTP id a640c23a62f3a-c564b340bd5mr142262966b.15.1797342083981;
        Tue, 15 Dec 2026 05:41:23 -0800 (PST)
X-Received: by 2002:a17:907:e146:b0:c56:10ea:6db7 with SMTP id a640c23a62f3a-c564b340bd5mr142261466b.15.1797342083517;
        Tue, 15 Dec 2026 05:41:23 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5657363e80sm63418666b.7.2026.12.15.05.41.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:41:23 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v10 0/6] ceph: reduce mdsc->mutex contention in the cephfs kclient
Date: Tue, 15 Dec 2026 13:41:21 +0000
Message-Id: <20261215134121.3657375-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211-ceph-mdsc-mutex-optimization-v10-0-ce044bae2619@clyso.com>
References: <20261211-ceph-mdsc-mutex-optimization-v10-0-ce044bae2619@clyso.com>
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

Patch 4 makes CEPH_FS depend on 64BIT. A 32-bit ARM kernel with
CEPH_FS=m today would lose the module on upgrade and could no longer
mount CephFS with the kernel client.

Please respin the series keeping CephFS available on 32-bit kernels
and preserving the full u64 TID for request lookups and ordered walks.
The existing rbtree supports both. Just dropping the Kconfig dependency
would leave the xarray keyed by a 32-bit unsigned long on those kernels.

Thanks,
Alex
