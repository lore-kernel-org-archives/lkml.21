Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798243219;
	b=FJJmKLY4x6BVph9FJDsSzTkKv/+3QtYxGN6udwfqXMh7lsYtnaqywSIH5uSWSBMrMTOw
	 CmbvKgGcjh8AedT+F145bek8J3+baa99J4iDyzv8E8GG9VmJWdWsF1SYGcqY1+8Xh137s
	 QHR8aCKSjX+x41VcvEWt00pxRRAAX2/f6qrSyX0+9iCeKNOZzZTIFseEBsgYZ5tFro2om
	 wrnDJTAW3/cgGGUu7UAPMqutufVNRAOAdnSLyddlqB4KMYutOF4q7bRtr9Rad/szYRC8W
	 ZCj8ThRwOVD4GarFel5t8d97AsbVXbMvqlOCEQkgrWOGlNuRdxmRPV7l2OkNF03oRgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798243219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=o5TlYI3uLfV+EebOR5rau8D8LRWLS9aJzSm1aZ5l4cs=;
	b=126FHcuq59vunoaUsiX/V54pu5iR42Yd6n4Rgc3hPdzy03GB4eY4bHz5tW+zfvSoxWpT
	 IxjuK2hL5oOV7qBV1V76ZkEc4OUNJyBPkTA4CTjv3r1NeW4O464sM2kff6t3cX7Zz6GDd
	 0e8GG8GB1D0gqEgK/upVUnB3uCtdvVEZym71WrcTluMsKEtsq4gdXX8xgoHXU1tz7XU7Y
	 n1ygdubPXyZjmyTNHYEgQ/PtH8lQbb/Vfx9Zj89LXb4wA3AtliCYEBEHC9fMCDjf7lKvo
	 IRyKQVEADCk6IXEFAz6oC6RtZef/nLhJcNNGOLAUbnPKhX+bNiRHas44A//4i4XzlBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XX4+CQKJ;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 615BC606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 00:00:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 615BC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XX4+CQKJ
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38a3a7cb097so7296730eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 16:00:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798243218; x=1798848018; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=o5TlYI3uLfV+EebOR5rau8D8LRWLS9aJzSm1aZ5l4cs=;
        b=XX4+CQKJmYjxzCH5uQHe2bx7Sg6ycrnS8BiArM9TvC1wjjhSpAFXSVSzqHJlr62RXp
         qCrL6b1r/E6FhN5nV1T2nhgVBNGv3j/i/DeOZ90vviPBJhkVDb6WdGDRASQaPC6vuMHj
         orraOF1Ud/D4rd0hQzDY09odqmgbZs225OzYHXq8bo/VUKHu1tApqkL5cNPdBrAdYQNt
         S1Tz0KzgmVEd4YvhPb/Ufwp8k0d19SAkzc7Bcp56qL1fiTZVqQTvUuz5tp0ISKF+eVt7
         /ygfDcaIZ92URvf8cVCClazAkPzS0dd+4Jvw57yi8Jby3nOh+W4Uq7BaqIgtxxB1fl3m
         DnCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798243218; x=1798848018;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o5TlYI3uLfV+EebOR5rau8D8LRWLS9aJzSm1aZ5l4cs=;
        b=jwfAH2/0OIbaY/TkSYt0HYKZ2tjPYfIZ+cFyW+38geI+nI/pBcVsEkM96DiV7sz9Zo
         8xz/YHtGK14HFhdxIVU9YsPhhMXfn7G44Mg8EalzCcUlVPzAtOYEw/doplz3G+6n2g4R
         6fUPG9Qnr/du1X03RZF7k4naDtZe+gSppCEYMbLKQAIqrU5+pK4NKMtocsvlVYi1esDE
         QdHU480bMCVZAp7qDqtQQXpKVlYAwaESKqdJPgdibZg9GuyqR4ljNuVDkWSbmH+mpTwr
         a1Uy60327kuRdzxSrzuqHb5b1gCV2G853KDDNQGul89dNDLV0XjKr8fkcQK3Y3j8kp2p
         nSBw==
X-Forwarded-Encrypted: i=1; AL+hErFhunBESB51irbt5a2VL3McpTAr8CiyIezsvauBRu8LHn2axX0W5CxKhcheszaEa9yTMgj71dxE2w7FJRw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNH5Yxlv6iE3IrfcS8zgDUmGBvicCSM73jMi8SwIVEsKKDnuRf
	Sq9ruKx1+UX3G6kQHqEfb9hehCo6w87/J5NiNH6wiWUM9l7YMOt+ANc4
X-Gm-Gg: AZFdTZed4cRoxQQr5vzBgn1GJGqO4nTnKKfu7wc4E2XZl2/KB1qKgb+d+pWdkfJSSWQ
	pVxACxi7Gx++6HlmATozAjINbUCE6A71BRZkcDlA22bMlUa+ChsgrZAcTYcOiIHb3gou5D6j0ea
	bKhGZncyGVnRpzKp5jKZmZscXeR3ZReCZANBp527JDLrNeTP4dq325dK9drHfoIFuKuihtd5s6w
	26Qmf8vw5gyvrvSKuWi3XG5A7EpYXrjfcANlYQpsIEsRWsZEuI25K0OuyulVBpproUL0Xks+fTX
	x0BSJlXk0o2yktX1Zmmtv1BXOdS5ylFkI1wVoboEqHtJUsnBKV5pchTV8qCVrQlCbSQGsQup5rh
	ZZsEXHNh+dxx1yBDSC7BGED7YIagnFKvSG90IYI4NY6GjGpufO7i/0Uiwaxj/cb//GRtDAkDvNf
	wNtkzpr2+4NmHqWkVsGbRh2HW0GF283kCT32XEoAuTg68qS3tmu2wZV0FnudNYVWXBAhUlRbmE7
	I5ZkhOAk4+xCmGxyH8TkQ1FC8OoDQ3/ALxJBNNY2dVYQ41dQ5Ckg2NbPj5eP+/5psm9f12Yb3fB
	fea4VyycSa8DLal+l73eXGh5cvtsGtIa5HPuSFFvvovNHjpT1AJpLlsJx5f4a/DF1eXxp2aU0Ca
	rmEWwI0ODjnMp9md0qZu8+q1WPSSe9gXl2h9pZdo=
X-Received: by 2002:a05:7300:80d5:b0:376:19bd:2af9 with SMTP id 5a478bee46e88-38b2787ba68mr18977490eec.5.1798243217507;
        Fri, 25 Dec 2026 16:00:17 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2c04302asm12460040eec.13.2026.12.25.16.00.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 16:00:17 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Sujal Tuladhar <sujaltuladhar1231@gmail.com>
Cc: "Martin K. Petersen" <mkp@kernel.org>, target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/4] scsi: target: core: Reject WRITE SAME and UNMAP without a data-out buffer
Date: Fri, 25 Dec 2026 21:00:03 -0300
Message-ID: <e2742d3b-b74a-4791-87e9-50bd43773fdd@gmail.com>
In-Reply-To: <20261225075804.87746-1-sujaltuladhar1231@gmail.com>
References: <3b6ef252-c1c7-4f71-8c40-0acdf84a8c7b@gmail.com> <5813530f-317e-4164-b85d-9e03d36290b3@gmail.com> <5737067b-9103-4592-b3a9-06b4cd0589e7@gmail.com> <20261225075804.87746-1-sujaltuladhar1231@gmail.com>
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

Hi Sujal,

Agreed, I missed your WRITE SAME patch, and this reply when I sent
v3 [1]. v3 2/4 still has the WRITE SAME check and does not apply on top
of yours.

Martin, please take Sujal's WRITE SAME patch. I will send v4 with 2/4
reduced to the UNMAP check, based on it. Patch 1 relies on a WRITE SAME
without a data-out buffer being rejected; with Sujal's patch that is
still the case.

[1] https://lore.kernel.org/all/fef5fe27-c0d0-4588-afc4-fea4e30a6811@gmail.com/
