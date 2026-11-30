Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796058165;
	b=IAkQAcKWI0Q0Q5+yOzA6Gc2wN2ooAgMvYD1bMO6oGnR6vy9+cf/kDwBdqubi7Om71cwZ
	 hVSrgv69uNwl8lmPOqUUupyep+9erMgajrJ5dC5aQTCfvwqlbG0xtateGlMIIi1da3jtc
	 saz4yI5q+W1QxRjInnFGnixWitkXQIBFtfBbAoBQ002eBhL3AqoaQryOxtkS2MeGJk3JA
	 eqSnGKE+wb0ExM0MZLyu70VzlLGsoU3LC4Aw9bJxu17fOiwBr7PbeFTBv9+/klQWSNHFv
	 OCMiDItILPmcyG1ZKdF+n5TiWh85ccJu/SpWMQMnSItye7RnCI9p4Q/h01aQpf44boQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058165;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=odz0SygPpfJxk8Mz99PiariBqHpUcYofAkZry7utFws=;
	b=xUJB8/Bv82NtoXvmbw7i16WK8YT07OElImJnzKQCvWm+WSJJlN5kiBqZaFCTYPoTmd0t
	 dttZIhWfKme6tylq2jvFt5DUuAmUMFN+ngOPJ8HILMjOi7pP3H02xYoGjVUgIGfRA2XsN
	 tZSJPrlVAG7TCUgOrmGtJvh533kdtsgky0cu8Y2bkZTjhcBBpP7wwhA2NNQvrfd4umBZT
	 Lmd0wXkoR1/JWQVLYjqq5U7aEfTw2OqUgUBeB3En122p71C+/rAflQjWczqriKYrgwP2G
	 S+/Yk4NzAoQEvmG+fIQ6rP6Lej2J2V6cc4pMRvU0VGIOLzNKs8H0S1uM6BEpN3xUkwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X2nwzJf+;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E267606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 17:02:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E267606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X2nwzJf+
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8b5e5e64494so5643898b3a.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:02:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796058165; x=1796662965; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=odz0SygPpfJxk8Mz99PiariBqHpUcYofAkZry7utFws=;
        b=X2nwzJf+Z/8kmicc1ebP9K0cjE2f767PWkGlgU1E0ZIPtCFuIs98Ag0FJIrePjuSBj
         Ihvk/Ha1rw4JIvSY7vzlh1lZLhUw/SP4lp+xoHTd0VGz6IvxWtQxhBwojSPdw7hCZvBj
         h0k27F5v2acNPosSqtpMe/wmvFv7HN9vbwpwDbHOyIfazkCv4fM8ZF0iPK1kstUzpeb4
         QqCbbVbcDHeF7d94clkVo/g2cgtlB9xY7HkSq9ocf8MD0k9CXav8cyBUTqTNDezohM4T
         8ZeQb7nFRaNaCRdeDJRYAtcJ/kntHZTqpWaWu+cGsCiRWhGi9aSDrYIj57wk6AIkmkDx
         dssw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796058165; x=1796662965;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=odz0SygPpfJxk8Mz99PiariBqHpUcYofAkZry7utFws=;
        b=0EX9eVH9zoa+BpgR2qCNrc1hFhdeaZW6H4I2pCxwt45jg74fLfbNYLumzZpceaR1W5
         n2zbGzljNvkFKpevDb7DpH1T49KfPTFk1O+cWkxjE/fcOw74PTx/eOpxunFB7s4J+VcE
         Lsq6cJGx5kT6jg9pCqgor4asegGo/9QYI0RGikkSmkLh/Ujf4b5dgQILdpkMgOpQbLDx
         k/YFV8osEGA0/W/OJXLtSJenqN0pR/+Wz5BfBT/vn/JIhIC1dVkmllAIHK3ug7pGHB5B
         rBHkagUh3lyEZN29XdCqK8aPb6bHFq/f0tlSxeZy8oW36J0bS4M3AENpiMILKDiSUBjJ
         o+fg==
X-Forwarded-Encrypted: i=1; AL+hErFW38KwboLYTdzPP2xyiB0x7gXuxElHlE6Hm9pA8uZ4gCSjjNpggDBvgAXZor/BDImsLp0B5CfcwlxEuCQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8DXigEtzpN1EklxuftS5TF6eemoveAQsQdzqmzMDtL97mFuABE
	zEfxB+Q9/6N+hF097wTziTSKjIsutkvUVaCBgDYkRTEn8aze+aHdNZ1o
X-Gm-Gg: AZFdTZfCgx3Yz9iv7hj+nMPP51xyLHj2WFew8Tz+PFxEkFsBwJUA4lWI+rWo9aLGKhw
	Ibl6km7O8tBB/iU1DxRZLzekpm9/GOfijIiOzLeVOMbmhCL9PA1Te8AinOmKMdAV3kCek5qpjzC
	s3ZekWy7fnchq9J6GBhp0hARM3YwMh9m8v8AklNUAB3ktJPF2A3yP+2n9RmsBbCGu9MeNrkaYc5
	Z6I6mlgt1uSLc8+LfCkbCjVrcvTCjvGmLyxnrjBKKh3AgXHMSujOLWOJWebMZqW++j/oYrV1UG6
	oMH8iohjX1JKg7OJj0XXdIkB2TmKjoB6DRNbKJ9XHjvauljRd6sfgI8/eFo3moMVBCsBw09m9W9
	d+K6af8pDniEtGkzafaOQEChmeO8o1cIp/ghAQWMdaBgSxIjUG+PeDBXgMdPd7pcvuKoPw/AdDL
	u+MZ+psAhoybZR1E2lkR4af2VhPcAzYBNRn/4b6innPyKuIQyJS20cgSBVP87t7q0sKQOH3Tmho
	+UlC0OUhxwWJctcODUEXtORHpcYLJUbNy4NRFKAWi/J9kvlpiguXyYDQZecIQZBn/ua939S2FPd
	UU1KDPRHqRjzJsJDcFNFlhuCIETf54MAatB0WfViKMaJxdru+xhqpWw=
X-Received: by 2002:a05:6a20:2446:b0:3de:46cc:b63c with SMTP id adf61e73a8af0-4014b5642femr34969228637.11.1796058164469;
        Mon, 30 Nov 2026 09:02:44 -0800 (PST)
Received: from smtpclient.apple ([173.249.205.2])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d0332bfsm18588758a12.22.2026.11.30.09.02.35
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 30 Nov 2026 09:02:43 -0800 (PST)
Content-Type: text/plain;
	charset=utf-8
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.600.51.1.1\))
Subject: Re: [PATCH net v2] net/sched: cbs: fix 32-bit overflow in
 transmission time estimate
From: Jack wang <163wangjack@gmail.com>
In-Reply-To: <20261123121513.2112743-1-mhm.dawod@gmail.com>
Date: Tue, 1 Dec 2026 01:02:18 +0800
Cc: netdev-bot+sashiko@kernel.org,
 netdev@vger.kernel.org,
 vinicius.gomes@intel.com,
 jhs@mojatatu.com,
 jiri@resnulli.us,
 davem@davemloft.net,
 edumazet@kernel.org,
 kuba@kernel.org,
 pabeni@redhat.com,
 horms@kernel.org,
 ye.zh-yuan@socionext.com,
 linux-kernel@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <8C43C9BE-9615-4C18-8C59-EEB227CF2B06@gmail.com>
References: <20261122064155.2094434-1-mhm.dawod@gmail.com>
 <20261123121513.2112743-1-mhm.dawod@gmail.com>
To: Mohamed Dawod <mhm.dawod@gmail.com>
X-Mailer: Apple Mail (2.3864.600.51.1.1)


> However, this is a separate issue that is already addressed by Jack =
Wang's patch series:
>=20
> [PATCH net v3] net/sched: cbs: perform rate conversions in signed =
64-bit arithmetic
>=20
> https://lkml.iu.edu/2608.1/09680.html
>=20

Hi, I noticed you are working relevant work about patch I send in 8 =
august, I=E2=80=99d like to pick my original work and send patch to =
solve rate-conversion. For watchdog issue, another patch is a good way=
