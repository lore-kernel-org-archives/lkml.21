Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896998;
	b=hPlEGlkJBsUAexhD2rCBRYe2eFtj465QIutbgwwLDwr37uy5NV+C9VAJ3855cIPgBNhK
	 3OxNSyFU+oljVT/ZxQmohojlc9h3hUyW6YCTq4/KeBD/xMS2akKltTFpTtp167RWMo/49
	 UJx6vW7zZLocsA9LGnfeRaUe+xtd2rhZCY7Kl0lwVM4+Cy/Bsp7BxgiLBXfKDnjU4xCAD
	 yirQDnn+MDIWaRkjIAAG6PEsNesqwMIYhpsQtGusyk+/UxklhQL50VYuoJOZMbzStdHLn
	 aDpoVkQctiK98/RIOoJMu7Qwsu08OIibsFhk96IkO1JvePfrh3/wyPxXHLOWsUKkAsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896998;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ueZj2PLnLi7Upfk1v/4q8ZtrucGeiyNo1sZSaAZK6o0=;
	b=RzWYyN4//gkUlNeyacjzobhxHt76hCH5m8BGhA4/50yf5XuDjKYwEmWiHt9RSgAeF4AZ
	 zGuNzA2MqQ5wqzhPVNUS1u+0dEHkVa2fdcg9Ms9J1TvmnK/dF8klNhv9AEAsbSTeJUFTE
	 6XBX8EtbfH4NgOLX8gayTduJ9p8T4nJlr3c4GxWD2ed8R9jlfHPps399NvECE+5QbxBdk
	 FGQgh3i+8O1+cZpr9MfHAk3HZeXOzkXsWZIcnUNjj5Kt3Ti1cv+gxspMWDpUPczKyhzoo
	 uZ1N1L0ANR/s2EeUJk+g/DtyoOyu80GAAt3Auw3yALwPZu3NHwfNu//SkYkhDdMs1Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VmvP8T0O;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=jtsX0YZx;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93A7260A262A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:03:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93A7260A262A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VmvP8T0O;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=jtsX0YZx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796896983;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ueZj2PLnLi7Upfk1v/4q8ZtrucGeiyNo1sZSaAZK6o0=;
	b=VmvP8T0O2Z3pqlgHfGlDc7z50Umc263G2nGDcrw2svfdj8/PMcaITG0NzU+7mzA3FzI3Ta
	jjjHC5ip0OQcl4PEMpQ9p1Hudcznhi1AxxGAIrF7ohnIvaC3f4UEWChjmgkM/FlK92LrVZ
	BTak2R707yO11Vwb2uFYWIe/ya4b1BA=
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-439-Ml9SDkEoM1Whxkni3ROG7g-1; Thu, 10 Dec 2026 10:02:58 +0000
X-MC-Unique: Ml9SDkEoM1Whxkni3ROG7g-1
X-Mimecast-MFC-AGG-ID: Ml9SDkEoM1Whxkni3ROG7g_1796896978
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94a7d3639e1so352950885a.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:02:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796896978; x=1797501778; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ueZj2PLnLi7Upfk1v/4q8ZtrucGeiyNo1sZSaAZK6o0=;
        b=jtsX0YZxnRFv5ca8bq11uZWbCpU5T/UQ37FS9uruKJPIWnEA1bnrhOBILyZ1smFKn2
         QBYiYKP8K1Roc9LjpcRhmQjMt8zJnoE3pNuwiRd6M2PgT1A6T+jMsmFGgHiGwHssPhiC
         ONJ8fHK6shkcpyYWik2Anr5F1A/1vfTbOytHmFV107OLYjSnEj4TGI17IS4roDCxkPfL
         Y4jHo7JM2ygx8JTa7crSKl90UtAxRi5xdHFidHKltOVB42MKZhsdt/VEb9f9FfeyWas3
         pSTCOALqjvErS1cIAFebxQbctwpvoS6hlSwyHrVagzuDU4TNHB42zn4vTSXwGgxQng/s
         Fz4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796896978; x=1797501778;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ueZj2PLnLi7Upfk1v/4q8ZtrucGeiyNo1sZSaAZK6o0=;
        b=Q9fFfjzx87B+G3QIkt97bYrzRf692mK/SVvCr/3XyWx17wO6pX/EmOl6qxtVM/6hEj
         GW3S6m8GpXfapqYYjGRu4Kd2zlafaAtruQRzbkhUlOSA8e/HMdjM9TTE9AtM3Ay8Tk3w
         561BRZyDIXD+UuGXDE45xjOLgWKJvVLpPasPVIcW0R4dZlNcv4egDd5F+6Dq41tonL6S
         CGufMBWwEFinqVKpOgr5JVPKBfln7AkzSv9nVE4o3+ZOSWvEIndHZ1j+bxrQRnXKfJCh
         kdqeiXdLcTReCFbqGYPKsE+ZNAVCWBkWVXBFkgcb9WpKejmp3sZSdnccnN6Ppk5vMz6k
         q/Vw==
X-Forwarded-Encrypted: i=1; AL+hErHyi2XY2DyFk8Bg35ALOrxLc3zfEyM90BI3otZXs4soxz4DVL94UGvIY4inytqVLvO4s7fWpK8Nskt38ag=@vger.kernel.org
X-Gm-Message-State: APuU4Z9tRiywTSJO2QPYxRmYItisppnJYQyORivlePup1yVCn7geV/NE
	o+Dr8j0bx2zgMUP42hq2vQjxQBpy6HcLCfZvv0efpWjPpo9704ZIrAF7eFAnCz48RzLm/ifEn0W
	TofxNiz8TOatzJsCQSfG7MfnipA1Y877wxlyoIrlizZRgIbQufcWUB5kzvJVeOxIMyg==
X-Gm-Gg: AZFdTZdDGG7eISWQDihUOO9LFYcpIWsV6KwE30chhGbaU2Am7c7LyO9Pmw8VUm/RpJH
	+1B0018kZoH+sQJmGAIAxxmsmFQK+/lGkvMasUkUNXZ/iC2LWp5/tvzjrRRNxt32OrWfl2hSCeh
	XlL3215fDoBqiXYvlDa6Qp92bsIWID1KISuE0rgKviQA7FOEy+1/NZQaY07wHAkIA1eToBkNSh8
	zUAeZiRRoZDuzkYZgUG9bP+iUbJp7cb1X/pdYoQJggRO17FibASZUa68Uvtr18OX7f1qfwUQpzB
	dIlyljFLHSkCGGPN4YgZmOJG0OYQdHUZPlUMfbYC9DEWm3+yReXTbSVusUH6I+Ev4gSEALyCQGQ
	3z8r5K6lWpeB4xkdiPGevg79PQfJ4jBzojRxEGHKU1kQZI4NcESNbAG9VLJ55JqEgaxXHp+wKsh
	ASDND01nU+KhoZTVuVOqRwrSmv51bLqagmulF2h+2wiQiSW7kqzKArtTt+RpEf1L59B3WhGDRHP
	IlV/YwC0qakVT0H/ygM0gJYfQFvXJNp1zpLKzDVouTmBHjV3ibc
X-Received: by 2002:a05:620a:7082:b0:93f:5717:e7b9 with SMTP id af79cd13be357-94ac2f40243mr978598385a.30.1796896977791;
        Thu, 10 Dec 2026 02:02:57 -0800 (PST)
X-Received: by 2002:a05:620a:7082:b0:93f:5717:e7b9 with SMTP id af79cd13be357-94ac2f40243mr978594885a.30.1796896977337;
        Thu, 10 Dec 2026 02:02:57 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac41e0fa5sm404384885a.0.2026.12.10.02.02.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:02:57 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: James Sawyer <james@jamessawyer.co.uk>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	Michael Bommarito <michael.bommarito@gmail.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] ceph: bound the split lists in a snap message before skipping them
Date: Thu, 10 Dec 2026 10:02:54 +0000
Message-Id: <20261210100254.3004877-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209-ceph-snap-split-bound-v2-1-af9b14c7ed23@jamessawyer.co.uk>
References: <20261209-ceph-snap-split-bound-v2-1-af9b14c7ed23@jamessawyer.co.uk>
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

Hi James,

The new list check drops a malformed non-SPLIT notification in cases
where ceph_update_snap_trace() used to fence I/O and its caller closed
the MDS sessions. If the client drops the notification without that
recovery, it can keep writing with its old snapshot context.

Please keep the early bounds check, but preserve the I/O fencing and
session recovery for those non-SPLIT failures.

Thanks,
Alex
