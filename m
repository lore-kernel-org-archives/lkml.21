Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796053493;
	b=By8MZSqMSrw+0/7vBtblJminGgb0Q6K5dUT2FZ8K7n0v9G9nvBWtr7d9UZgVqGIOs/jM
	 kQvFlEPio0hn5dox0XwTfC8lFgY4SsxPJDq75IskNSiC4KuGBMvN4RNFf07lPjAAlyf3p
	 tw1F4RQ/JSlZb85V40yvRYvvaFZSQfz9Hvhn9HmT+zrWiX4uHU8bv+QozDiLUSmwTDXKU
	 VL3/PUAN6WXkfw5Zmw5LgOJ5lMtGFHYtvcFOojyvDw5S0K/Wmb33NL+J+VXlba0E1uoPe
	 Ui7rFcjlNlRM+QEzVEBOL9jHZRCoy99XxGwtvdsJZh2p+aij0oeK3DxptOaJc1vN6Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053493;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=JoJncn7RqoqngmwQ6WEWvntiruqwbD7Aqb5xsCfI0sQ=;
	b=oLYPRGDKceZ0M2pGOffyj+XU6k38kbWSM4ZALHqqFY8Nfxf8OLltCMDMNipczI08AR9c
	 dvz0HiMtcI1TmR2s8HZhF6DPzptcHQxRR7PakKEATcgse/uFWoZMYekSkf550skFuTeMp
	 uxxki1F/92o4KEu3c+m77zkmopEjdQpX343mAi+3tUTZjWsRkU7I74cpz6j/RAJBmzCpb
	 gSA2bmxd9YMeacD/2IIw+hhE9w/0jCbdkYmjKYmf13kSo95ArLyf2NoLG5Fk8JFehgetx
	 bR/VLizVEkMtd2RMZDxMOTQrWO5Gm6XvnxLqsmJ000dL7Vj31rle4TlgC8RQK6mFj7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HjbJihrt;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="g3/34fEM";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4218B606A329
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 15:44:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4218B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HjbJihrt;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=g3/34fEM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796053492;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=JoJncn7RqoqngmwQ6WEWvntiruqwbD7Aqb5xsCfI0sQ=;
	b=HjbJihrt7wfZht4eTTd8fba734OeX78Pr83bBDQqh3XrHu1ScRGpH+N94+x6T9xMmEqpPk
	pv6/KOeh8JaduWrKgftLu99qAmUSCfGefW3+zs12yzSKvI9rIcW7qrWIrKtxY0/cD8wCZI
	X+eY1EdaeBGQr+Dd6wBshnvL4j7nEMQ=
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com
 [209.85.221.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-393-S5FfXpQyMvGR8DlDAgMFCw-1; Mon, 30 Nov 2026 15:44:50 +0000
X-MC-Unique: S5FfXpQyMvGR8DlDAgMFCw-1
X-Mimecast-MFC-AGG-ID: S5FfXpQyMvGR8DlDAgMFCw_1796053489
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5eacd2f2229so8350080e0c.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:44:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796053489; x=1796658289; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JoJncn7RqoqngmwQ6WEWvntiruqwbD7Aqb5xsCfI0sQ=;
        b=g3/34fEMOhEoSpi+6kzvED9jh3k3ysjg9PweJbN/6Nv/uwc39uUo3AYF4MBkW6IH1S
         r2CkkR42uinP06aPtYi3VMwtP0kynyxyUPjKXm6z9HWbxq/VV3UQ5UTOUfRoF8tr88ZI
         LNeLpQGmpBIKmfkLopi00BR0fe128aZ9o06ggvaMUS6Ut4A19qr5CAdXBntVPqVN9asJ
         OsUykDMOI2xEnViEZvB+Qf0IqifhN143s2fZ8f3WLIf0FOCitT7nAhOe0Sui6KPGqCOQ
         4nH1M9WvbIEQQdHSd215pfcLZJjKjMBP2mns6kvDRh72iRbTE75rmrfSaEvhZ2gekxkZ
         13jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796053489; x=1796658289;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JoJncn7RqoqngmwQ6WEWvntiruqwbD7Aqb5xsCfI0sQ=;
        b=fEPyll5bnaCI2rLbutmezG0YEdb8BGQ08A2zfj3cu92lO3Z42qLDsU7zGA5sXw4lDH
         WtOb3PhwCGkVfD3ELnfPjYPWps9CWwgkOzsanEV1xtFxJe1UFHrkBumdEco1SNZRHyPF
         iLW/ZKroNMaLP7i6K+LM+eDRGlIkftzSUHe6/CMVLjwA6m43sEjL4jscOYGMhkyMyeUV
         DIUBfjgeBxqRZ8chHnkeDCm2q5j0Loi17xu3uFqs8ay8I1vgOX/HhBh/88C+mwXvaKvZ
         axcmpNWj0ttKUeMj7BPAWYt1qukzLY/d+D7NEsNKxjW/36wBDep7uRKYbxxNsxW87Jql
         PueA==
X-Forwarded-Encrypted: i=1; AL+hErH+h6BOcAbyKIJr+v5fusmOXM32mT5laWIjUIJlevSX0PaUrj9lpO7osjGutWue1TpkjjBFkTXKHFI55ls=@vger.kernel.org
X-Gm-Message-State: APuU4Z9G/LrqRsXts9i4gqW76fT5jcj4WaunkF+QLTfbEo9vkg2sGmHa
	E5CPBRAWwl4aoKnJv2WlpaaV0uZcuf1RfdPgbIDp3DZTpIkkrE4yJVgl+iaeUYGvloYSkEu8EJt
	MAO81BD2BXQQNJBynGiGKIW24R0UUTxr4GIPcy4kCMtdceBJR7Gon2vvo+3AXji3LWA==
X-Gm-Gg: AZFdTZf1ovj6AWZI33vA9ffQ0uOZf0HtEJNH4/exK04ybIbbL03jJE11nJafYbLg20U
	JHgk5VUEJhtifLaVZk+8rII3FL6qYgzQB5lx4XIqksRwFK59RUs2IMOz/HW38urVC9A1VT3arGR
	jxtBIbL+OEa/uecddpLQIH7ng/sOn9nCM7hghzVKzyo6Ika8gSo7z/CSqld3DKk3reS/xdb1NMI
	41ohGWkL0DWzmSzfDMDw4b9afRh629utZbDSX7kboJUFJd1k6C05Dbyhgndup4RQpnwSjHDReRg
	mjpSWt1kNd2DGrwVwj4mU0t+tDCzhrcdrLxnbISaUFTah2bMznTKkYVs029Mei2KrT3gIKwrGRo
	HkWlEx8J55TY++bmRZ7tkHyujHxGSy58mJ7HL+hikjeqWt1ObzBn4bAaROStlmMJe9GFGuD4BOy
	ifrix7JDukDH/nje6IPNs5JUHhizZfLpNtbRerUZI+qyptFT1TtNP9k9m0utDIdrZbe36KhReU2
	1SjP5nYJCmc
X-Received: by 2002:a05:6122:1354:b0:5ee:3f2e:714c with SMTP id 71dfb90a1353d-5ee8ae8eb51mr22397167e0c.4.1796053489436;
        Mon, 30 Nov 2026 07:44:49 -0800 (PST)
X-Received: by 2002:a05:6122:1354:b0:5ee:3f2e:714c with SMTP id 71dfb90a1353d-5ee8ae8eb51mr22397112e0c.4.1796053488975;
        Mon, 30 Nov 2026 07:44:48 -0800 (PST)
Received: from cluster.. ([13.121.85.79])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349b0b10sm301079356d6.10.2026.11.30.07.44.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:44:48 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Kaho Jiang <kj2864@nyu.edu>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	co+408fcc361565713f@bugs.sh
Subject: Re: [PATCH v4] ceph: Use unsigned types for snapshot split counts
Date: Mon, 30 Nov 2026 15:44:41 +0000
Message-Id: <20261130154441.33052-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261126032756.265377-2-kj2864@nyu.edu>
References: <20261126032756.265377-2-kj2864@nyu.edu>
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

Hi Kaho,

Please send the unsigned split counts and array bounds checks as a
standalone fix for stable. Check both the SPLIT and non-SPLIT paths
without changing the existing snapshot error handling.

Please keep the fencing changes separate. As Xiubo noted, when snap trace
decoding fails during a cap IMPORT, v4 drops the blocklist attempt but
still closes sessions from the messenger worker. The new fence worker
also runs unmount cleanup that can free snapid mappings still held by
live snapshot inodes.

Thanks,
Alex
