Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798478863;
	b=Kip/WY0YijE8nE8IargWAZjQten8h+53KfstktM9inlzgL4S3qEYV4x9OgViha/SKLpx
	 0T+uj82/M7JlOOR9OYhpaDcz7rQF+JV/HBgHkZpS/ZSD5pJ8TT+FlhORGZyNB8lOG48vY
	 plCImG2/O5WEsHHxkDfzpInmHExNCfmPkZEZUt1Rat/KKillO/yAm3LeaFbCJ4p2QZVPN
	 BtdzNJ0HaoOttKS7gIFxls3SKF9okUD9IEkKnoOC8UTwf7EtglR47OHOJv93VjkYB35fx
	 56cZF/h89u1IF6vWla1+zTMizjwmU+SVyOBxmweY5Ml0k6Es/0JRhlPrclJZZweJ8ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798478863;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xZ8svOEuymoyS48hm4YjhrAqhxbD+i3M21kyKUFvH1w=;
	b=pchkOA4ChTGcgtVQ21ugDvoPhcHsLQsUxkAQMFuL8QuMDeTgv0zEaOR/HGoxat7fJMET
	 FoDOpFveEGMWM/rO8a2A6Hqs+GDRzf6poQV72DLpYMZYyHsJD7LpKEd96eDZNyT3xzU27
	 pKspSzoSY17m76z3B6/3XKcPGWBD7le7bTQQQ2dAvofz3n3Wa/+Nrtxnz1hCpWTGfkiTx
	 L96iZI0lwNJd5iqWXv6dJ5C2nGRVbpU4kGGaQk6xpYjbi4rJl1UuZwbxNFmk194f29JlZ
	 rd5hBVL8rIq0YkI01aGnjPAXpkxrV4IBWbY0NbEhkgVaLb3YfMHuCY43Vm+/2AQe+mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DOUyPorm;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8855606A683
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 17:27:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8855606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DOUyPorm
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ef23c94113so3492240f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 09:27:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798478861; x=1799083661; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xZ8svOEuymoyS48hm4YjhrAqhxbD+i3M21kyKUFvH1w=;
        b=DOUyPormnkKWt9qWXzltfXY6sBgvX6q+AINFaejKROlcVOe7JtzvQjDixTVkWMNuT8
         D1XPJIT+wqZRsbZN9+67Us9s7/SrL2mAj3zSaXq/HjWn2iSW+3HrDidw1KGtMnBf3Lfv
         moi783XAy/xLWxbYw1+dbCpK5PCuE/htA4TDWR+K0Po/4e7RuudwOvsrSuvD5IMk80hd
         BmQDsEN4WQR17kzRFFy2M4drhceC5qTCj1hhfJBFZw887Zzo076wEI8dtuWVpfaGXr5e
         5N/zS2AQhR3nAjrJRzOuwM/91mUWpRpzU0p1pK0+bJN4fBD7cUKyQNlUolspb0kfHgeb
         IdWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798478861; x=1799083661;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xZ8svOEuymoyS48hm4YjhrAqhxbD+i3M21kyKUFvH1w=;
        b=mqEmz2w3e5MlfJstzNtLW/4xGD9Juan+LYckZtS4FYdYLK4ZETyGklz+oxfNbx4pA8
         J6qhMg6lS5wY29bSy2WqjkKce5H6U3uWw6EEXrHoT2LgBgDaygS6CdQdDqV0WKeMIc96
         jO4J92aYIG7oOCN5lkIn2LrDegu5S/zGsSChIT/Vl+tMHPU8xw5qhSGX36dG9frO9HGV
         7gc9fSfiR2o1ClXpnSrNZi8uqjQKVB6yxiqRrKsoi6OAYmp1d3GnQPcsnaXwYkVNpWb/
         P6K93SXTe3Nw5tFAU2DavaGH12136viPwrIA4YHSdg9iaBR6shYQ8KHxtQ28zOdk48QT
         S5dQ==
X-Forwarded-Encrypted: i=1; AL+hErFd5DTuW0XAC2Me0vqm7NqQzheGGMTn26Kvd/b0BKey+nmh8kcgMBIG5RJ0iWDgu9k8bz4Al7P9Fab6K2U=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfpdJOgvJl9vYusKmGSgXrOu8r/9q53w99G1ysFtLNSc9FDYAS
	rNKm6GJTb4nyzGliLA3CYyJY2KNaV7OVI3ti/S0BCUU/rluom87q6I9H
X-Gm-Gg: AZFdTZdJdPECKbO0+yYSdf13l0whEc9azTIp5nHt4ICxBuDU5otJgZsObMeuY8tYGzY
	+SUpRQ+OV/qniaHIYM0CA6C0NsMRpePP5UO3Fr0juNDWUPsDlbigEkCgzWf53H4IDancBNfrCp0
	59dlEltniJPrwng+5L68QD9PK9RAGLCJG5JqWVv8EmLPbhSC0xKm0cUuqQYfuUYcheNxGiU85yI
	aa23FlVsDSP0wDhvXKSQTe/b2fpNvZLODdYI3EadL79WhyeZPgZoT3AyRnG7Yfc4uavAKWn44vv
	gpdyE9Q4cUeNSCs/4LOQ6zhQyEl3LbAD4delcmtTYpLYS2cs/3gqt3xwLD2yjaZcT6GF3oFam+v
	gXi97iXGNJSAYQell+m5O73ZVjv1L/GqOGpQuZkbtr+F0QkBNofyHH8GjdirjHvRgBVgjn2pNdH
	XoTE0KZSsblHXx6sEGzswQfz1CJK+D/owZhSK7O/JSs3TCFUKPPtxJoLIxbr+0nLcSAPoajRZ06
	NoS8QdQeRBtqVX3lPRNmy8NyoQzJbTWqxYUbXtJLNUsvHSJPuZqTPhq+DKOIOB7v+s+6bXvnRSs
	hMMFaGAgh7UrkSatlyDIHxdJYwnbrkfyBJv28r9xNSI0dDeyAKgFUtxaTIJMzze8SxrHauZxcdT
	f+TrZeNux08O9lWj5vSB0oOjnSQo5kt/T7QXuXtMekBfW7sUDMknDje2ba8Uk7cNE6ipMDnFAxn
	kMyaMYbqwDjqcePTFPFP9GnyNp
X-Received: by 2002:a05:6000:4702:b0:4e8:eba7:5058 with SMTP id ffacd0b85a97d-4eff7a218d2mr33838618f8f.9.1798478860669;
        Mon, 28 Dec 2026 09:27:40 -0800 (PST)
Received: from machine.tailc46b99.ts.net ([2a0d:3344:57f6::1031])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1392ffdd5sm39496686f8f.51.2026.12.28.09.27.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:27:40 -0800 (PST)
From: luka177 <lukapanio@gmail.com>
To: andreas@kemnade.info
Cc: lee@kernel.org,
	danielt@kernel.org,
	jingoohan1@gmail.com,
	pavel@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	deller@gmx.de,
	griffin@kroah.com,
	junjie.cao@linux.dev,
	mitltlatltl@gmail.com,
	dri-devel@lists.freedesktop.org,
	linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-fbdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/6] backlight: aw99706: Add Awinic AW99703 support
Date: Mon, 28 Dec 2026 18:27:35 +0100
Message-ID: <20261228172735.55206-1-lukapanio@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261207194548.065fdfaf@kemnade.info>
References: <20261205131601.37d78f97@kemnade.info> <20261207194548.065fdfaf@kemnade.info>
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

On Mon, 7 Dec 2026 19:45:48 +0100, Andreas Kemnade wrote:
> So the initial state problem is already part of the existing driver.
> I have sent a fix.
> PM extensions can wait for later.
>
> So this all is a
> Tested-by: Andreas Kemnade <andreas@kemnade.info>

Thanks a lot for testing on the Kobo, and for the fix.

Your fix is based on top of this series, so unless you or Lee prefer
otherwise I will carry it in v3, with your
authorship ofc. Then I can also read back the enable state at probe
in the same place, which sashiko pointed out is needed once HWEN is no
longer toggled low during probe.

Agreed on turning HWEN and the supply off while the backlight is off;
I will leave that for a follow-up once this is in.


Thanks,
Luka
