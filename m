Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797783658;
	b=mhcYbQihY1NbSkXWekVEGDnNwBgsH/PKhPx83tsNjDBodwLnKpMj/es70zVUXx4Flocb
	 Fbiz0Vq0yuCfAzDW/OhqTTomALAnzZkTmCL0Dty3lRubTG+skEY7uzoNzifJYoOpiRg9N
	 YmYb87IiArY94v0mZzUgYtu546wGYYsM67+OnrOu7tB9g2NLstVgu99387bWtKBdTas0e
	 YuVL5YmlJnmpNet+/zugD/sqw11vml2Kp4Meu9Rex2dAEhViMMLZNcrXGq18DkwVEmSNH
	 MTXwGiIAnKU1y/2VNGHwtK6QTsTeuFQdcbUM6VSEV4Krz1l1YPgEQZI99X1j3XoTPUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797783658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=cO5Lge5GLUh2nkcmOylCM04dm/HqrSs3WBXfJbc2kls=;
	b=tA3QxfBphl7FDQMkgJ0YUWYMvgppS/blswvlZSX/C7c3XziqCz1LKzZnCJy5STToN2dL
	 azMwHSkYNSKlw1On5NKjU7ThtXG7PYsqjxttBO7S3GPfAfVGMf72vuwp3RpIP7atbi2iC
	 OJXEPTTiKFBTJQD/+OlO41ccTdF9n1ItIA8BDLk7AYNC8Dtwpay3TSZW4yQdoZlqgs4La
	 j36Vylc8hpxGnoJEz5CeJrwTRRLgGSGl07P5553A6A80/yDLuIt9vrpEwwMrDfrmK7Avc
	 T/D29OlQvML6Ws39eieLMubdUv23Q7tKjZFJa+s3lLrVFgjgwrrniNtEsms+iIxh7lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S6GiQ8Uv;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37357606A32F
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 16:20:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37357606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S6GiQ8Uv
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4eade3d8aeaso423904f8f.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 08:20:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797783656; x=1798388456; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cO5Lge5GLUh2nkcmOylCM04dm/HqrSs3WBXfJbc2kls=;
        b=S6GiQ8UvFSjUnQ5Mcxnu3YUe0/oYgVh5D3jDdmYaGhr8T9TKP4iZqMa0+ACjkOzaqz
         2gfeOJc+8r1T7JaRIgwT/QogIP3Sae8PTYJ7gRL3fBnOjpiybK4PxrFd2o4aQG1lo2oD
         jDAZy7ChR1WwY+ABhN5WnHZ90SjAKeTCj3c3q/MTBKHKRw/YMTZGfeQDqTHJUO04dudg
         ebHFqgVHB3xuunQZm1sBBY9MZeuvWgC7zFA/G29rS3yVcKH1XCrDxPbCsZ0pNjZLwR1g
         15Md3WmCFZ2RKPqzEPHAeWcWA3Mi2/yAn9q5vEsU5WwHjuZy4oJQf7JSH0yZftzooPJT
         cWUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797783656; x=1798388456;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cO5Lge5GLUh2nkcmOylCM04dm/HqrSs3WBXfJbc2kls=;
        b=jpCtjHGB4hEx917aVXkgcoq064LisMT6M/9PHD7SEl4zp2m/NxKvqpkuOdqyMXm8EP
         w89AsgQ/hm9qLQjown6nuiu/q498a5GzTe8fr9dp/sAJftBt4hdKrrfnXnaiIxZK+Yv3
         kSmhDqaz6l8NIX+R7lmm8oI6FRmb17cS6di/gMgf9w2rNi5Dxf9NVOiBjkcIK4IeFnFq
         3djaXf44wUSH7Y9VvdYoFd4XOYBZILo7h3xAfNEeSRTgAjaLWO1PCVbvDNGNzymdL8xT
         5MlU6fLJJc0jwUnaKv8KmAWwJhrtjnn8lg+w++xL2RwyckYdITL6eFkaqHCk4z438XNp
         LzgQ==
X-Forwarded-Encrypted: i=1; AL+hErHdTH0vlhiN8G06qG2QKelf2IszdCFxnA6JLJYaC0DWIC8LB/njTAGnjdRrrdndjVAXajPP3EPVYkwNw04=@vger.kernel.org
X-Gm-Message-State: AB4q+uF6juOtFwVRiKbf0zC3v2gFf8mDYhAmB/q/Fxk+0FJsgdpojDkM
	n9rXgzjEzj/O5kP76zfVmduC1bhjoHXOWYyiWYvhWXymBe884qpbtFM2
X-Gm-Gg: AZFdTZdZ0tXpRX4gb23aOECFQ0uO/CRA/FICzLU1TSSaiGMVk4SAwyukjdcLQiKhlK9
	SDzj1rvzwcoW1CveU2PgEAeXmtdCYghQvD3qt9jLZfqGwbqFWJJCx92LvxHT5q/JRQpVc6W6osL
	kGmo5URvRxaUrBxCPt+i80ZaxMGnTt5s42os4Pv1aiJ+Yt7rmzHGOSdoirPSf6R+JTu71nb1apI
	R6xAcy3jyD++1sxMgfWX/QgO4X1EE+pJRhMyDy+dlj3kBCOhuyTcW94uQBLBIktJUBI+yLpU7qA
	KW8JCjEmz2MhF/GK3aEFuPLxV++ToQo7JXL2Hk9CxGW8jig5VVjnkJTczF0aBIL4kIKUOmbheUJ
	x17umVFgv8MMCvlQ/XIZpVGqXd5VQI6PRK7yfiOs2tGwDpPfo79T8eeI3dp82G+iBOmLyDtK8xT
	xzPLPg/l/Aft41QHCrjP79b7XW8AP/VfldzlWuAzuoh0nhM1ZWJj8ypOUX1+lAivo5lFqUyPVws
	dkxsERyDjC4flX4HHeFfpHSphUE1ZwInRF5aBU4osLLoEbzTZyQLBNhh7ZP+TyUDNH7t3yNQP3O
	rQ0XCEVb1zO3XFeNZh8gQ7jnYG2zc2OfXvghWDc17uqzmCVCiJqLU26JepbAFU97kjaclCzXW5K
	PCvb6Kus7HIAGQYEGLYR05tap91vZf07zIoc=
X-Received: by 2002:a05:600c:a01:b0:4bd:8f6a:97ed with SMTP id 5b1f17b1804b1-4bdb24829ffmr79206115e9.0.1797783656579;
        Sun, 20 Dec 2026 08:20:56 -0800 (PST)
Received: from ?IPV6:2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3? ([2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad9a82sm129622775e9.3.2026.12.20.08.20.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 08:20:56 -0800 (PST)
Message-ID: <cfc6a50b-a906-4681-a1ff-cc019b08c7ff@gmail.com>
Date: Sun, 20 Dec 2026 18:20:54 +0200
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/2] interconnect: qcom: Add Camano interconnect
 provider driver
To: Aditya Choudhury <mail@inferno0230.in>, Georgi Djakov
 <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261214-camano-icc-v2-0-50874871a9c4@inferno0230.in>
Content-Language: en-US
From: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
In-Reply-To: <20261214-camano-icc-v2-0-50874871a9c4@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Tested on a Motorola Edge 50 Pro (SM7550): all providers probe, and UFS,
USB, the BWMONs and the remoteprocs place their votes (visible in
interconnect_summary). The phone boots from UFS and suspends and resumes.

Tested-by: Andrei-Lucian Bogza <andreilucianbogza@gmail.com> # Motorola Edge 50 Pro
