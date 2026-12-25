Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798173759;
	b=WXfPwe/6Urt/JTmEo/MLwiwo3WV6RKtJ0iLSS3DzCc4aL4KXvOU0tODTmAbWsPxeJuAb
	 D1mFgL8gLRGv0saEXQrJiqjHykYFS+Nv2BE8UBIQqaTJvdihZWkeo1XOj0WNAqqx8CDlz
	 CoPbWzDOL1iNC7YaGLxO+Lv1+oa4pHyecAFbxqghVNm86XFKCbQpZCS1/lFJOBxIUgpfE
	 z3vo5OfCearM7pcNIv9jn2hXnIUsuUaC2I6MI2/S/T/r9cvX+BM4Kh7IbcmpYCsQLEEEM
	 4u+8NkOFvZURyHbZ7un7rSlisfXpNLZOUJxRjm0fW6YLbcieyZTDEgPXbM1/xy2R9JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798173759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DF9PhqqIbMKCfzWxyiKaAYadrwNHfBbnemg6Q4fs6/c=;
	b=klscqKH9wJ7CcLTVfeNBmbkk0ErP4LC2XGgxXQsaok5DDplODAvCDb/eOYW2dbor7gKN
	 FmtBsAttOxGVnqe9OROg7PB0918gPn4KNNjHT2UX9KoMKg8WbW5aTtz7ErvtEqV8HahqH
	 0qIQXcLxpzDmZ6zMyvWK17FrEywp9zDnu7vLFcqx5LfdzO4TQp5MsX/CtqIJ01HPj1HRz
	 Z7ge31gJsl0xGeQektZnyCmJMtke8CdBTHJO50fG/gwSyFl1ZSrDimN5LMWltpyPSrKDo
	 mPknvF+uBSdvXm1+KqeeCnS5+DTrqLz7fr5xpeGiD9WDWawtAN3A6Yt4nC5J9zZGA0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tle.id.au;
	spf=none smtp.mailfrom=tle.id.au;
	dkim=pass header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=ec7FT5Gt;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6576F606A31F
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 04:42:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6576F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tle.id.au
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=tle.id.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=ec7FT5Gt
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38af265f23cso6748383eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 20:42:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tle.id.au; s=google; t=1798173757; x=1798778557; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DF9PhqqIbMKCfzWxyiKaAYadrwNHfBbnemg6Q4fs6/c=;
        b=ec7FT5Gt5kDW08pAXHQ+2mX1vplgYm5GN+DdxACiIJ+RlOYuHptwaXl1cj+lmG60mG
         L9fuJ1wV9n95wwRl5qWams14ECpItU6PUtGINEdoZ+IFnyV50MXBaCSWA69gth/QSxaD
         LqZDq4/kEOkXtkAYnuKJRqmr3GEWbtwiMKrig2kx38jdDB9sIo0UgkVLi9cvIJLWOHmW
         4pOnRRop6GnllNPOpHzxI/zSXKPFKCJ0smECrtHQ59Vx7/8GymUFLYCYD3fv8ggl/PEs
         6eovHpXkdbX9A8adjkzVVCWSqdJBUKPgIcb/qxtPJp93FHkFupci/16CoOueX+DhOzEi
         vKnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798173757; x=1798778557;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DF9PhqqIbMKCfzWxyiKaAYadrwNHfBbnemg6Q4fs6/c=;
        b=Yz1V2+1ROJPhwhohb51XYyigvm0SIYUzu9Q9UmA4mA1AyJJ/AZD0cYl/Zmp7ulyWJQ
         jd4EMd8oDk84/zoVJNM8OyTk6Fzt9qJ+DBLxVQvkrxbI3U+Frf1cjSyL+s4LsmqWTBbB
         BKA2xdKE147nVKJeHw4VRs7yl4QCPPCtHOkn05uPM9lY8APW4Pf3vtfwc56oAu5AmQTB
         SAS5pN6SnZAeOvnf5fdBugFJzdwCeGpIkDLuc6imOAssE96EIh4bt91cdfAhz+NQkFvc
         UkAlv8/mXhnftXUA5JcpzGD++jtsdjEE8TYWSxKN10LuvRuKWqMfHpxDsU3PMxMFE94B
         pr2g==
X-Forwarded-Encrypted: i=1; AL+hErF3TiOScHSGa8Ts/UGCmYaiV8jwYV0kJ0Upoo56FydCGd/J8rDNHeoghFerwbC9uIpRKY0MuH69ThWzydY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdkgND7Jr89A9uCHwkJtRvqPnh/zLh+53WXXgEXRcnPoSRggoS
	3I/v1YlLcSQmHJbtVmbctgtsAwJRFfgzFOfi6z4jNESwY26FPronHF02nTdOLCICKQk=
X-Gm-Gg: AZFdTZcsd9RBDp1QByaObie+3+UEioDVqYWW+RbMoIZ/xVOw1gvYL3pIJQ6lryfTuOL
	a4Ekldch3E1gLjqaIpX+e9vOPypglQSGTKUabJ3m35tWaZA5xs1I3kyXQQMU7vxK6b8cDwblqvL
	KGjzqLvxArfZ3DXVh1KCk3LKpJoOyU53/uHUoD19gBlspiZqvn3WDx/R0SGrwMaCFXjAWkDD6TJ
	QXv24j7AgTejd2syN+O3Q6wGZMolsB4GqHM9hmeXJVx5N1tAMl5dMOX3BCx2yX65UA4PU/175dI
	SdkXaUdnLIrDW3IkAPDpFDEp9QpyTT1V4LBCG+ej/RrzrBS2xYQO9FaVeAGAT99v3+v/3fKw75w
	Uu6hGawyZdXd1wa0aDuhrgWUsZR3+sWw9ulLCZ6lvJZfj8UemdYyuLsTH9stTqteql0buW1B8Qx
	XAFAWa9bvnxebazFoDcsXfaHbX56NdjiFgbjaGNfOg0BtcDkLRZeynu35qmN84ydBNboyHvavDO
	utZYD4YSLr+WPn0qcFQa/cO6YcExfisRiF5cLY2T/Vhwwo1Kn3bSo0d49UjghbixashAoSKsA0U
	/FrI2ZqVj72LgTDc+9xHn58odJLGMI/hKwj3/10WClOUvCjnk+Yv4/swGgSLeYhFbwJp/8VmHud
	/0qv1feAi3UWWEyd4EV6kZ0AY49+tMHaDxUvThfFdIE+4ORN4dQ==
X-Received: by 2002:a05:7300:6d08:b0:38d:13b:21d1 with SMTP id 5a478bee46e88-38d013b2501mr13573271eec.17.1798173757178;
        Thu, 24 Dec 2026 20:42:37 -0800 (PST)
Received: from MacBookPro.lan (112-213-188-224.dyn.ip.vocus.au. [112.213.188.224])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2cc2384esm4345462eec.9.2026.12.24.20.42.32
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 20:42:36 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: "Rafael J. Wysocki" <rafael@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Len Brown <lenb@kernel.org>,
	linux-pm@vger.kernel.org
Cc: Samuel Zhang <guoqing.zhang@amd.com>,
	Mario Limonciello <mario.limonciello@amd.com>,
	Lijo Lazar <lijo.lazar@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	amd-gfx@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
Subject: Re: [RFC PATCH] PM: hibernate: Resume devices when the image cannot be saved
Date: Fri, 25 Dec 2026 15:42:27 +1100
Message-ID: <20261225044227.50301-1-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261225001229.42119-1-8@tle.id.au>
References: <20261225001229.42119-1-8@tle.id.au>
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

The automated review of this patch (sashiko, on amd-gfx) found problems
I had not: with only the main poweroff and restore phases run, drivers
that resume in ->restore_early() stay suspended (ccp), and drivers
whose ->thaw() already resumed the device get a second ->restore()
(vmwgfx). I checked both against v7.4 and they are right, so please
disregard this patch as posted.

That leaves option 3 from my note: an event issued before
thaw_processes() when the image will not be used, so that only a
driver that skipped the resume in ->thaw() does any work. For amdgpu
that could be a new PM notifier action handled next to the existing
PM_POST_HIBERNATION one.

Before I write that: would a new notifier action be acceptable, or is
there a preferred way for a driver to learn that the hibernation has
been abandoned while tasks are still frozen?

Trung
