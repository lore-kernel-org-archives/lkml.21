Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797610696;
	b=BM/netTmnOpgGaTo8T5JJqWdhdlpeiVyAglJ6HK2aJx5VCHxKFIGfsyJ4jDafDfxGgiz
	 aqAzWF/3rQUJMOCkXyMLLY2/Jpm8ruTi5150gUFnbxojDWP9LvIfjUPaTgIAZom1xbpUJ
	 /u/I+soyqanqbTLHhFHHYwDQITviviDIC0Z+NCXQoOvxgFJzwg0Dgr4yqZ8fWdFsTTWH1
	 8+zhLIckQbBIHDOFDLEduK7XbYNWMq52scV3KH7OtHmOA6lCSrNrY2/05jB4m8a5ieo6N
	 Ra+DCFiAvn7RKpaOQuRjR+5Nmx1auMElPa6MAPRcZTLtXvVde82EF9NEmESBMlYbeFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610696;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=q2al61eKT42EWdlyR4qIjwmYJ6OyWqI8hbIBH4jG+gA=;
	b=PgBybeczkdchG7ju+P/8Lf13vB8eZiA9xBKC2mIIGRJnC5IPPqwpWnGgDorjEvj70eCN
	 7NfDen1ElRzDFBlmkJZIpB2wxxhYyrsCSYED36D5wlTKYlj5wqjKaeX2AVUBf0Oh7pj7b
	 AfxSnR8JV3KxWF5KEwt8Q4j2SWmIg8lNzh0WRk0o8nGg2MPQzzShr7wVIbIxj2EvcLsJ9
	 Ft9LIqqP+lH9FVoGWFbSzIiytn3G3dmBlNp83dA4smrMtd0pmAXNWc87ye4RCnrlzT84a
	 w3GaOhRP5iIAaPT5PWeFtjznqkqscJBzO2+6pzMeoCXQP30CTijS+BIMmhQrpbxnUTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BiaPCRDk;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=SJhF5lUM;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C61F606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:18:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C61F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BiaPCRDk;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=SJhF5lUM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797610694;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=q2al61eKT42EWdlyR4qIjwmYJ6OyWqI8hbIBH4jG+gA=;
	b=BiaPCRDkzYNe7GrQJIza2W4GmIazsqGSTnU/zOXXbnWQ26+HszIg6eq+UW+kfhxDunt1fp
	WptcVAMkj0cP8AapGJBrKgC6w13vreMjkhg+48QwuJhehnyKiYiOmguys3iNxNLKrDxQLJ
	Aq8MHcUdDJtjuaQsNHmik8+EKgy8+Jc=
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-682-vKHYRRm5ONGvd3zU2Hykag-1; Fri, 18 Dec 2026 16:18:12 +0000
X-MC-Unique: vKHYRRm5ONGvd3zU2Hykag-1
X-Mimecast-MFC-AGG-ID: vKHYRRm5ONGvd3zU2Hykag_1797610692
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9308eafb465so584011985a.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:18:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797610692; x=1798215492; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q2al61eKT42EWdlyR4qIjwmYJ6OyWqI8hbIBH4jG+gA=;
        b=SJhF5lUMS3PNDoF0ZV1gRe6YlNxD4hPPxzgm39sn9/7pNBG6IGPEuUSiPy1UZOUQIo
         vUY9B4y0GD1Ajv/j5o4labjP8rCvqGUGcz5ITslRiHsO5Cgpxd6udLVZd8MZCgcMm7hz
         hfyrQJG9J2FxQJi2czMio7EG7RFjp0PDwfvcJDxx8PSCDKxxG3PDeAobojoA2k3s9GW0
         O3i1cPaU2MalvJnLLo8vykhfFbqygrfUdf1TLmH+qbPXY3o55FEF4244jUIQUmoYC1km
         DaL+h3HGCF/15oI2XA2/x9pe06qeGzF4YAM6nhltzvGKhJbybMkNOK9XuIMAqNiG0J9g
         BpDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797610692; x=1798215492;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q2al61eKT42EWdlyR4qIjwmYJ6OyWqI8hbIBH4jG+gA=;
        b=BKicEQ6lpIQwB0RkGacHdNUK5bYY0G8ktsQaPHqxOBGEWpxXU6OjMz7l2nIWS1TfGC
         levYAqz+FgPc8jiNpwEAMUeJaBeHfIb/Xb2Erm/e3xLutmVHhsOr78TUvB2f1pcEt6pz
         cEP2RmvFtWFwWp5eF9S9w8+cD5i1/uIuLboklcbWkWhKUaJkKLzxgOMQ07S9QtAqClYj
         4sJxEYBHrJq9071EBLz9rcigXz8FIlBIQyfulYKjiYqjxRL605Hsxx3oGNnjc2nRHz3U
         GewtEanNd3naA1lLDAnC5MaSmxDuTpIsSTPFEybT3QknK+o8WgdO5Icv0DxsOI3+fsjn
         52hw==
X-Forwarded-Encrypted: i=1; AL+hErGFJswvyYlkkj/giVP4fwzK+D5+bNZHZiON/GloFDWSoe1c5h9xJH21tCibGDU8rv3/xoDLW5p+AqeTOjc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHeNoxEnr62T1MUFnnHm2BIE04JJdL+GR84R2ZkZ3680srp6Z5Z
	eUslkOq+bS/N/ZtIK6QwM+j7iXbLmfUrEko7/uT3KdIN/+zpfupGrI3flDNcZEGpcb1+ZVKBGyo
	h6P1cyADx1IKzwM9JoDzccAV7mYFlGN1qVCtUK/20wIO4ZVqK/5P4aXz4pWeXWtV8NQ==
X-Gm-Gg: AZFdTZfJfOnV3i98vJ4S8MHCkKfXoARvGCIEdDoHiTGPhuO4qwzFfpiOE684XL0Ndlp
	kduKMZ2EdqdIJWYSVrWb+3/Nw7j1h77A0ei0kzQ/7dRuv+cfqtWBtDlfBsXggtnxy+eQEd3Xc/R
	4f4TQyNwn+6qyIKv/OSujN5LsSVbJLymHU91LDI7LRVzxbmH1C5lKT3YO5sk14lb62dtYJs6QlE
	OlTLy/9lQS2Eqhx81/YB8EndJoW5EUIR4n/4Vw0bBl7HOmGPp344MCieHpKSCjCpiXOxTJzv90R
	ccf/fOJnWD+3eiXJ1eY1ekSfulpDM9bqQqu46de54yf+j37CVziZHa5O9DPLDU89nVm80Gcewbi
	XYZptjD6Cl3pDzK/DVl3A99nVMoHTrzGPWGRHAcqUMp4JivHF0zx7LqqkcUa25YqpKOUMI6j8mz
	43i6vsL39LFnCbCNPnXzzyNX+8tyEdIfpjJX0Q57CMNZAoKRnp8l9sRaWXms71ZDwzrA5bcaovl
	SC3ruryq2iC5J2QiTKNopC5dA8RIJoUXlfxskStSzlgCdIw/lTHLJ3f6fpKf7Y=
X-Received: by 2002:a05:620a:a805:b0:93f:2ab9:7294 with SMTP id af79cd13be357-94f11ff6d5dmr823056485a.29.1797610691480;
        Fri, 18 Dec 2026 08:18:11 -0800 (PST)
X-Received: by 2002:a05:620a:a805:b0:93f:2ab9:7294 with SMTP id af79cd13be357-94f11ff6d5dmr823048885a.29.1797610690699;
        Fri, 18 Dec 2026 08:18:10 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d3d17sm74056576d6.11.2026.12.18.08.18.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:18:10 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 0/2] ceph: fix reconnecting snapshot file handles
Date: Fri, 18 Dec 2026 16:18:07 +0000
Message-Id: <20261218161807.4035867-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214-ceph-snapdir-reconnect-v1-0-963eef9d7855@clyso.com>
References: <20261214-ceph-snapdir-reconnect-v1-0-963eef9d7855@clyso.com>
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

For both patches:

Reviewed-by: Alex Markuze <amarkuze@redhat.com>
