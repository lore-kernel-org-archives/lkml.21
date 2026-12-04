Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796391648;
	b=LW89ZHNAj4PUCR+TEhihA/mgXGFvJJ+ydlSdmfHMWAFxC7ZNY1TcrpkLR6WHoXBEDkTw
	 yg78j0+b//YbY0u1tYUtKIE2HZyc+7We42ET0iEWYS2GUy+J4vvuIxZ2GEBtBwFLx/640
	 a9B9hNoWgG6dnaBF5B1hQ4RTxtiBBy5+qDz+h+XHZz6NJMpybjw847ZvCvBvJAxdHGnDP
	 spW/QqSYi6T257BwXnFJq1zcP+6t1u4QNgrSfDcySEC8FBUtB/zSgozZP8MsI634gCHQE
	 ZXK4+MVdNqds5dlpumfDCl2boCLy+k0GmSMlQh/96Ko0O1ZB2d9JMPeZHQ9WIRxTDkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796391648;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=wi5Lw1FQ262boEm+HuaBlfjbezqShoWmDzM9V1klJ2M=;
	b=S3pNQ8LUgh5mk5mB+ufVTfi+8XauCyngdHcpU7QstjiQj9Ia1irg63B09oOFB/OffVl0
	 Hdunj4991kspHnycMHJTXXkvrxZfI3LQM+cZGNvskosFFtSOAjG6h9ulcqyKzd+ofc65g
	 yHOwr1SxHWooikyXhddcNNJms/xtT7ymDg6wQfybbMKmxs/Yb29PEfydCJ4V62TZ1M3W4
	 yemdOG8ak4E00U7w48S+nsLFZ2p6GXsDo6EOgD6Vz+uj1U5aqrf/d8C+i9aDkcsmUni/k
	 rKlcxfkma7m4Jc4ovPBG5QxmP005qTGYp9My6ohyqS0yG+ZiUGdQfnP8WTaYv5EHLNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DDI1vTzu;
	arc=none smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4C3F606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 13:40:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4C3F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DDI1vTzu
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-9217fbf97fbso10276626d6.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 05:40:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796391646; x=1796996446; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wi5Lw1FQ262boEm+HuaBlfjbezqShoWmDzM9V1klJ2M=;
        b=DDI1vTzuxGP8gwvE4w9W37ccYA2xcoU1+Gh0OSt2rCZSgqilYrwqRsOPvyKJSSdHAl
         atF33/ewc9LUW1Yv5kAQQ4rWNaMSxcnHBOd1Pe9MNHU0jzQs8dlwzIxinNj1uVkFxOfc
         0J6giwu057a55nPMxGfUkOrHWlBC+VD6YrIVuuZV9r4gNMX1vf34HJJnB+VLFobHaZv3
         RtsvTpdtfmXqGw+mN/JF9WuaeLYW0s58joc9FpZjExGI6lCb17EzhKtGUWpoyBsly9n8
         oel2stfAbu+rQcZHPhvFYqmbBDO+chcbrdFipz9sKqsbzZ5hrJletKS6DqX9Z3t6XQqr
         eqag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796391646; x=1796996446;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wi5Lw1FQ262boEm+HuaBlfjbezqShoWmDzM9V1klJ2M=;
        b=G6D2bGfTVVSvy+L7S1fnVf/k/Yw/r4hZeKxFVw5V6/M2Lk9nyy3d26WBb6TJxEPGYe
         YeKPUp6jovmENEBPOxAmzLz67y2fk2MQLtldBxcEUjL2R8P+BVNyIX6G3Uym5LeTBx7f
         SUUS/sTCsZr7AVY2p52ufWW99GIP1ysFyHbI58mTHRmV7cbmgFCtJLcrf0X3rFu+0euq
         NolLBTkKErK+dogznYHV3gjFrR0CeW08oogB/29oj+uv3pywOr2crNbytfL9reznZdiV
         l1CU8c0NBsKzcOddFaMB9ST1ZNK5yZUmawyVQxkECOKEAoWYk2Bu0A7MMEYdskn4pUT6
         9AfA==
X-Forwarded-Encrypted: i=1; AL+hErFVhNsdvFjzpYdKxF+5WqkWxB9qYRJRr00Ek7O8IK4smygK3oBR1VIJzRB2MeKjt+4zWzGYBS+mtlwITwY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHF9AnIKY2dcMW6gYyeOx6Ch1DO0ELkebqqiYLi0LyJp3Eu6Xh7
	Jbiv8kf/5c8aUrVcLQ2sY+cH4Ds9qJsEFs+bBOMiblTzHx9EW3kyKQ1L
X-Gm-Gg: AZFdTZfDjZNMd/CFrbFdE7msSFHYozPG1v9FsKzjNLUtJLhk3azO8lgem/Vx8MILK5U
	5pgT70c33bQJL3QpDpKRafnhQoEnnWXdfg8zuwjq+jj/oxGQvHqsYJKmXlzRH04qJ+xzVZGM9Am
	ncHvmTimUIH521vTcG42ul0VbTjFjLdD5G8PKKcDTs70xYHpd8NMIaR4uaL20+UT1l5QxH+fvoZ
	tBPchBMcMtcqaUOzpkzQsrwwFcSWWk3mZ6P7N52Mgc7bXl1CUxHSJZnxBRMpUpbep3TUiGfsJ/l
	BYnXpN2KqKAnHPizYf9DuAVs9I8sU57H2BtseaTaEQ9XR8cOx43gGoME5xSEEPU3FbAK/Of9WF5
	ah6gho7SvjT5gmm1CGdQYKRgNy/aebdvH7B6nO35HOSFmU7rmRPtzd2IUFe+Z/VlKXZD+xX2qQ+
	k00+CIwQZJgEq+PZ10fDit43r3dGZ0i0WebGromBZeR5UcQy1uVIZG7jiow8WqRI0Po7DAPXE9J
	AxGi+ThrWwcWH/8AFJLK9H+RNQDGJsXsT52o7AcQF6In2J5E/lfbwJbyTZxuNNOooyr73ECHHnH
	U/asw2Kqxwy824YRkUROa05bsVO/VtNxKqMao1GZRCVtNK8vGNpdmL0=
X-Received: by 2002:ad4:4ea4:0:b0:921:dfc6:5f43 with SMTP id 6a1803df08f44-921e23b0815mr32257186d6.7.1796391646377;
        Fri, 04 Dec 2026 05:40:46 -0800 (PST)
Received: from smtpclient.apple ([45.11.230.80])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e0596e02sm22898096d6.30.2026.12.04.05.40.35
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 04 Dec 2026 05:40:45 -0800 (PST)
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.600.51.1.1\))
Subject: Re: [PATCH net v4] net/sched: cbs: perform rate conversions in signed
 64-bit arithmetic
From: Jack Wang <163wangjack@gmail.com>
In-Reply-To: <179638527754.3146.11550286389900504432@kernel.org>
Date: Fri, 4 Dec 2026 21:40:21 +0800
Cc: vinicius.gomes@intel.com,
 jhs@mojatatu.com,
 xiyou.wangcong@gmail.com,
 jiri@resnulli.us,
 davem@davemloft.net,
 edumazet@google.com,
 kuba@kernel.org,
 pabeni@redhat.com,
 horms@kernel.org,
 victor@mojatatu.com,
 mhm.dawod@gmail.com,
 esalomatkina@ispras.ru,
 netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <C5D0F186-338C-4362-A478-8A091FCB9C6E@gmail.com>
References: <20261201085406.228-1-163wangjack@gmail.com>
 <179638527754.3146.11550286389900504432@kernel.org>
To: netdev-bot+sashiko@kernel.org
X-Mailer: Apple Mail (2.3864.600.51.1.1)

The high problem sashiko pointed already being addressed by Mohamed =
Dawod in separate patch

For the two Low items, I will address both in v5.

JW..

pw-bot: cr
