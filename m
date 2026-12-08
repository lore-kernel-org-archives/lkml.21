Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796730372;
	b=aVVD3VuLfDQyFFiIlyWpjHWmK1sx5LzltZyud6f3+cwKBMNIvkQst1rMa6f+nUuU932e
	 Vm33PQyU8uoOTASON81MXd70zxSWKQu129CLyr/2/lnEXaU4Wih0EnmMN1gYWO/CyDQyV
	 /F7XjwQ+dg1VlWMiAOX9j4ZGTXGhn1kRglXAdgvGoV8yF4zNlwX/5/SJ8mNwO+Rps8+m4
	 G2ywa/fwQm4Els0/d9r9mZ/YPXJIHHg5HGEmpaElewo+BK+LU7PXVEN6KbDBeq8WEKzeZ
	 dCk+Q7Nl5EYbfZMEihBkILbl7rruiIw8dV9IsdY+EsYU6yqotxBZoDucbI9AVb/ORzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796730372;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=A9h7H1S9pOcmxcz0MwkVMyhu8YRllEv2qNF36Rgix+U=;
	b=FSSU+hZ5JWx66m2Wq2YQf8maW5WNUQYeEy8p6un6TBVe7r0i76ePtYBH7We0qVy7XLb8
	 Tyn/c5zy6JJKmtLKzfP6rmEyUkgWfdeioZD2b3AfDDqwB2C/802k8h5MD3DRWRkUpx+iH
	 HfHTneY69QMmU8NHQXcMjcZXeOp4yRbs2FxDls1p5B17z9rkb/GRL+4AEtatHYIkKLO7C
	 Ujd2/r9p8ShaezCauPtfbO4Pjo+OL7irjBCNHfaEGzOs0shsFOQtzbs5MnDTidsNtafC2
	 SRtU97jB7MmBCUvNAwyoLoqXNAs4rgEpfT/yxmhELt4h2rJ4khR+Cv/Pd9jF0KBDjrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yaP86hHr;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCF51606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:46:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCF51606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yaP86hHr
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so776977a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:46:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796730371; x=1797335171; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A9h7H1S9pOcmxcz0MwkVMyhu8YRllEv2qNF36Rgix+U=;
        b=yaP86hHrxew8CMBwH0wH6f80/O5+CuudkmThoY8LI5JwihfHQUueGuKc0bHxCElxqX
         13HXz5eiAQOiWYaDVedtbtXf7suqUAvjt5OXIEVvMjye2Tq+PYz4fUxWFzTA2aLFMI09
         Nh8/CbbjiQnQ1vaLXhJxGj0RkGyLq+SkLjX7mJvaIpjQb2Spcfo3rshsIwyBM1WYdimN
         m7B/D8Wlhf6dzpWDRB9jOnQCeVeDhLWjLZgHJBTFBAlOUFY8hFme7YTUr0BoZqHZglah
         YkookxsakY469kZb3yhgNgby6rQkHEF4CU3r2eZ5TtenmR6SpLmhFKxhEBkcjYFpq8lx
         Fzcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796730371; x=1797335171;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A9h7H1S9pOcmxcz0MwkVMyhu8YRllEv2qNF36Rgix+U=;
        b=n9NyP1RiW0v9dFyc04swOTorfDQglJTgQON50/jPI65DcIOou0dnC0JbwbCF69Sbrp
         SiCL/wY2TjaOqRe/D63ONWu5pooEu8O2reG3D0v51KOJwvrM7Q/khgfkOAR0T7bCE8DD
         t4Un3VTvwDdA4ma/iZb5K/KtRwyYmeIr2/tHp6Ysd9ZN7sSCd9SRqeIALva9QitDm/Oy
         HoL+nOx3MAReFOVW0J5YNbUN6PULircMn+p3A3/xnQiRG7FwIOKsBL8IYIkPvP8a7v0E
         7oLGAMy9hNEk7Xuv6O3OtM6pQskRtQF8wg49JrdqnFhSGXHhJ0P4/ER7jt3bBcLzhx7C
         vZWw==
X-Forwarded-Encrypted: i=1; AL+hErHzIy08ukbECXg13p/rdRoESIDfCINoYkFbSo04ZVNQwtc85Ap9XmxUxfLxPF2VZo/vFrTxZZKeVVnP9sE=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9Pfs9o8L57deGEDNrPgAORmApsNwozsTiuY2UtIa5q0ItBJco
	S/MWB+exxKobCTzu5nd0dyw30hsfa13ki2uDg1QVDIZY0CjEaJ/6ejPA
X-Gm-Gg: AZFdTZdVkzR45Gqx1gSUmzgZKRh6Av5VvsqNd5BMnCGdkJu72RXgy2JwF6l2L3v2EYB
	0CemW7c1lrCQL0qqW/Xfn1BIXcpX+FgqqPJigulZIEtr1BcpRHlW5DhVLkAgUEaOBEj1cU0K5A8
	gnZMoynpVqat1fGOLdPsb4PbuMYSv4yrsuHMkX6Ck/UrnKUP5hhHXk1TPi9O+09YmfAKS5ELmCe
	uaoP8PfnR8H15Dd6CnHreQ5XkuEutx/TbutijIUxTpZ4c6O9FoWCSQOCOK3PzcFBGjvfqFlCpNo
	jlo5jE1WZLck4gn+bR6v4oCH2MZAB5+mnJ7+IB/HEVGQ1GnMiN9yA95rwQ2uj9Yq05FpBnKjg8A
	YJmA1diqvH0Zu9vqgJ37k71hNl4jwowPPNxrlbsCflep/Vt4V9A3TOklEVWUsEcm5AgmkstSYim
	v1cUGggx8QGaNy8umCGwH330cz0Af3T68I+V3tD4FK2o5yxQ5rlHgPuTck9NPTsx/b8uZUfbaDr
	InnGcLvgc8gTg3czMSCwuelGK9kE8Y1Iue8Jt1kxqZpyD4ia7srVoUy8l/ZEkjs+Y0koCABakJM
	KKpuDBmwHZ3yh2Ohub+PLJBYnt5W+uNpn/tfAXejEV48fBIa2Cf2LkB0dthBWvcgT19SXbw=
X-Received: by 2002:a17:90b:5868:b0:3ac:928a:68ce with SMTP id 98e67ed59e1d1-3b84bd6c293mr1531941a91.33.1796730371209;
        Tue, 08 Dec 2026 03:46:11 -0800 (PST)
Received: from lipengfei28-ThinkStation-P368.mioffice.cn ([2408:8607:1b00:8:51f2:324f:1f76:ffb4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b85db073casm2039494a91.15.2026.12.08.03.46.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:46:10 -0800 (PST)
From: Li Pengfei <ljdlns1987@gmail.com>
X-Google-Original-From: Li Pengfei <lipengfei28@xiaomi.com>
To: sashiko-bot@kernel.org
Cc: rostedt@goodmis.org,
	mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com,
	mark.rutland@arm.com,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	zhangbo56@xiaomi.com,
	Pengfei Li <lipengfei28@xiaomi.com>
Subject: Re: [PATCH v9 5/5] selftests/ftrace: Add a stackmap basic functionality test
Date: Tue,  8 Dec 2026 19:45:21 +0800
Message-Id: <20261208114521.1085474-3-lipengfei28@xiaomi.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <sashiko-outbox-255806@kernel.org>
References: <20261208035113.853398-1-lipengfei28@xiaomi.com> <20261208035113.853398-6-lipengfei28@xiaomi.com> <sashiko-outbox-255806@kernel.org>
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

From: Pengfei Li <lipengfei28@xiaomi.com>

On Tue, 08 Dec 2026 05:33:48 +0000, sashiko-bot@kernel.org wrote:
> Can the state D poll catch free_pid inside synchronize_rcu() rather than
> wait_event_killable(), allowing a silent false pass?

Right, I'll check the state again after records() reads 0, before
closing the reader.

The other points are right too, and I'll fix them in the next version:
add CONFIG_FTRACE_STACKMAP=y to the config fragment, close fd 3 without
redirecting stderr in cleanup(), guard the awk on /proc/$free_pid/status,
replace the fractional sleeps, and reap the worker before the final
equality checks.

-- Pengfei
