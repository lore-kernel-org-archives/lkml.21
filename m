Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796147367;
	b=yyxszsXVJ091nPKck40SYo8op9b32DttwsgnJ+MIRSsnB98JmWXnjXwX1w1CIzvO2aVl
	 Pv1PlW/IniSZcYcx9Wn3fQIsb1COW+6CDLgavuoZExx4mDT3MQ9e42KBbezoYp2N4Ora6
	 8LWiq+Ymt5OsWUiGWjb64Oz04tUPQxdMh1KF5H8HXb4TOOOKRa9gtwS5Ikdkra2iN6K+d
	 l6s+O9DJyej3fk+tezN8BUQOm74xsJSqudIcU3khUkIcq0UusWMQ9XzqQzxXoCV1L3HDU
	 FPr3gq4NvsEVsBhp6pGPyXiUwBT8vvYxkE7Eq9iMxgZoTE5xt9HKFWha8Ku88Xp7Kgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796147367;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=E/z26ZeobpVpeL+mIkSw0wZjSKkHHZhwoTcLPmgqqbk=;
	b=U4NtxqpFQeP5Cg18aAZsBUshAx9MnR8o0T84m92s46wllKJu8Jv6iPncjqxtcTYm7T7Y
	 ZHPXv0KkE9X0fTOVdO3p9Yzq7XCHM+k3zOQAxVix7km5qB5xcHVQG8sh4VZ8Z47//57PL
	 UQCRC9zNVjJM4borw0s5nRHL6DXjkxmXHtVBAZb5ecvupwh8qOj8EHb0Z1RqAaZwIaPhX
	 p4diivIWxcZqAB9IVO0+0MSv+eRsb182nb791asjMBJ7//qzQVTZ24Vw9wwaTRZLhBLkW
	 /7d9MY0YyW2ERxhjMJ5TbaoAIzylTGKhNGZDygmeBqoqyuxX/vniDY8eoEuoxL4U6pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="fSsEYrY/";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=H1+Liebo;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72871606A331
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 17:49:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72871606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fSsEYrY/;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=H1+Liebo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796147366;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=E/z26ZeobpVpeL+mIkSw0wZjSKkHHZhwoTcLPmgqqbk=;
	b=fSsEYrY/TixTB4Gz72e/cPGT+uXfVsP1ksssy4YRAEZ4wNXQaE24kCvKikTaBL4cRYhZoz
	EFJWZnn+MV8fJoenkeA9uCGPp1kK8jY2FDXyL0hc7AW9pIr+O500H50gdmmN88DEWvvmJt
	uQSWuka9N1PUHlycHlslSC7TfqBorRc=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-628-Z8iv9H4VO5WpxOt9_hPZUw-1; Tue, 1 Dec 2026 17:49:23 +0000
X-MC-Unique: Z8iv9H4VO5WpxOt9_hPZUw-1
X-Mimecast-MFC-AGG-ID: Z8iv9H4VO5WpxOt9_hPZUw_1796147362
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4923b9fdd43so8159583f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 09:49:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796147362; x=1796752162; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=E/z26ZeobpVpeL+mIkSw0wZjSKkHHZhwoTcLPmgqqbk=;
        b=H1+LiebosCPjKEY1H+BjlTqXRIFz8gZTTZQBgtvrdT9/tMxuVnivMO7roZMpxEBLD6
         +ZEcQQdzwnhdWjCu+fUpN+O/YYQ5IHNO2HpB5yaoB7ryqfqziGe5tpsZqj8aTV7Ix4p3
         Hl7L+/GDu7+bgm8LE+Zj4QQYetFvYfgR1/S79h2BorzR5wBlTl8xhhdTSX92ZdTb5sIx
         xwY50JBVMKLOdq95MNSVAovnVzqDRcv83M7oAPEsc8DXRMbFpFzVxJT4SyHNNAyVV3Ym
         YTqHPiabrtwoBiuYLi0l/3a5nfdx+G3lnZ79Kwgzud6iSnb84VB7jU/yWlWynAIHYGSh
         AttQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796147362; x=1796752162;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E/z26ZeobpVpeL+mIkSw0wZjSKkHHZhwoTcLPmgqqbk=;
        b=bvgsWsoaNQVVabkvn8nkTPDJWVj8e+5K+kmeuSENQ6UDyVf0Cksdk+KfU0C2KNxdce
         KvZYNbm+JBbNPhOvVgbdKE02gEgKU+9CgMKxWDSKAv6grN+YY7xJMEA32LNrbfQGE8ou
         QSiYjmVtPULeHaYDYn/KjjJm4T8I02ttJuLII8f1y2jiyyeR0XPDRWUoxEthIcYC6ZUu
         al9isvrL5OovgQJKABFF2UE2imxaGNFybAeBOCn4V2LPPzEXdxp2GOlma37tCbV+quMA
         pGdY3jA2fnBpwwvHUmR/X509qfKBM+EPmB6Qr1lx4IknJrpf42TkPLLVz6SQha6cWjlE
         UmCw==
X-Forwarded-Encrypted: i=1; AL+hErG29hJUkEtFY/hKW8ubBowEHtFWVgd4AnoGOr7Rv35tICvbYGTUsEU06yA76sVjhg2CxkypgkW5gO37YsE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/M3X8gsHU9HmNqEN72VBWkMt+ECeeefU74z5ZUVTaYDLr+sQfi
	dortsfsRmY+DXl5qGXLnCnzzvFUOEkgP2N3Xx0qloyWvid+6Lt+G2v+Zz83KZFBicNPjeZ0a6pl
	9TVrNrGeHyYo1U9ogTAvORJXkwXG6Hhg9SH09uLEW21uXTnlqt3sxAscJfyhRbyk1dA==
X-Gm-Gg: AZFdTZcn4qKbO1OGHFYITMeT4eclPO18h1TqaoDnESuNKJM/AIOzpMhAv8xGowjTyDw
	0P7WZTe35RVcbbNp515s2F4iSvm3R8uARVJ0Eapu9Hgtqjrgs2gZJI+6f1BZKHniAopF9JwJAeF
	um+k8RAgds/tBPMjzmN//D8n6Ulp+82up8JsN/eyFr6MjxoV0T7AVIOFRYuKSoh6DTworuqYdBb
	Q9NTz1mnVsh53ldlIv374wmC+QZEHLM1KjHGUTrTSgJvzjrlUb7glc4YW+uaSP2Xww4O3hCIopz
	fgzrckmaBDSxpsxq4Sm+6zfPYjoKW7vWqYHMQ87DZTxQhrXFPNTgHWymaS/v/LGacRLmfEuFmRg
	kBVgrWCKZSYsu+Gkaq3AYTS7CS8BVEcbA2ZRbJOtcGQ==
X-Received: by 2002:a05:6000:990:b0:493:ec0:861c with SMTP id ffacd0b85a97d-4abb0c5d53fmr70805470f8f.16.1796147361488;
        Tue, 01 Dec 2026 09:49:21 -0800 (PST)
X-Received: by 2002:a05:6000:990:b0:493:ec0:861c with SMTP id ffacd0b85a97d-4abb0c5d53fmr70805433f8f.16.1796147360855;
        Tue, 01 Dec 2026 09:49:20 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1529:2e00:86ec:bef7:c309:ba1f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb41f4sm69680773f8f.7.2026.12.01.09.49.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:49:20 -0800 (PST)
Date: Tue, 1 Dec 2026 12:49:17 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Igor Skalkin <igor.skalkin@oss.qualcomm.com>
Cc: Jason Wang <jasowangio@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	virtualization@lists.linux.dev, linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org, Eugenio Perez <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Vasilii Ianikeev <vasilii.ianikeev@oss.qualcomm.com>,
	Aiswarya Cyriac <aiswarya.cyriac@oss.qualcomm.com>,
	Anton Yakovlev <anton.yakovlev@oss.qualcomm.com>,
	Trilok Soni <trilok.soni@oss.qualcomm.com>,
	Matias Ezequiel Vara Larsen <mvaralar@redhat.com>
Subject: Re: [RFC PATCH v2 0/7] virtio-usb: add dual-role virtio USB driver
Message-ID: <20261201124846-mutt-send-email-mst@kernel.org>
References: <20260924160907.145405-1-igor.skalkin@oss.qualcomm.com>
 <cover.1796144390.git.igor.skalkin@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1796144390.git.igor.skalkin@oss.qualcomm.com>

On Tue, Dec 01, 2026 at 06:35:29PM +0100, Igor Skalkin wrote:
> This series adds a driver for the virtio USB device: a dual-role
> paravirtualized USB controller. Each port of the device is either a
> USB host controller port, backed by a per-port HS+SS usb_hcd pair, or
> a USB device controller (UDC). Dual-role ports can switch between the
> two roles at runtime, and the switch is exposed through the USB role
> switch class. This is a device-driven role switch, not USB OTG:
> there is no HNP/SRP, ID pin or OTG descriptor involved.

Thanks!
Process: pls start a new thread with each revision, not as reply
to old one.
