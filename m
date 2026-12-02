Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796231106;
	b=yS1I9s424EbBaFYUMX0ffss+jNGvOAWh4HU8Niy3IkfmVD8ynun74WoUpOy4o1MDs+TE
	 7GjHJ3tnX2inyFY50QVU9r2MUUBUvsAWitZa0/bfRUI4XWomuvPuxDhF/t1RNl4M0yl2V
	 m5ZeVGbEUb2bAmRqwZCU3QngptQA3QMFOX9akiUYlHsxucVtFTmWhstHgB36uWMIzHxQr
	 5tSlLpojdI51bogly5Mxsydnk+1G0fpyNGGpjOb2hp+RS7vCPph/c0WbpOOksp6XER5ya
	 qWnLkni3MGZWZItwTkk3ig1nsTPtHuA3hZ59EhK/h0R+sPQmb6FXTaogEqLPbjgS3pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796231106;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=TcJwQnWk1SPvHfGiCGnzwJ4hT2z/69SHrd52SfYJb3I=;
	b=HpaqHH9LTHYgLP5bwnVAPHcCPspwPMitLw6UoA7S4/BYHuGQimT7sRWgvoOOoYFCjdwK
	 LovYKSEObEOL6HpcmwRXLHKKspnPR5+kNlH2ojt3ARV8WCDXwgf+drASQCR5GawCPmZfL
	 /8APjEclgz5OmDOgou0GU1D7oqMTExz1SEID0Ods9Ewha/gYokbaXp3zeWXY6snQ2ZyKd
	 a4krvRlC9ur7sT27cP9w+KMjrAy8n2FNVpc13zHOEE5BUD9IUzU/BW5c5th77fna1VpAh
	 Fr/l4me+3wuj3RvMroAFjGPX5ao8W41Sck/eM39P155u5alNL2JA0dEUl1sNieOFTsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u8o83j2m;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E85F6606A32C
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 17:05:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E85F6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u8o83j2m
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cd69954c755so9659906a12.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 09:05:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796231105; x=1796835905; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TcJwQnWk1SPvHfGiCGnzwJ4hT2z/69SHrd52SfYJb3I=;
        b=u8o83j2m6SHp3dfaF0ZI0UTSTS2Nshaa5pj9f9UTUUmly7QV/l4QPyulhyfqvCbrY/
         5msjz4YVdlHFUF0ITjldKes+OxRJGFGxnlToPk1G9JlLVYemmIpsCXq5wp4UEHhuj6HH
         MUd6s/yg+T1eczvunm4MjVuGhySGdRtFH06XudS3eN99KeEi0bp/DqB1kmrLOGhAPaE1
         E4JB1FeuxLIHfLgjsrQe7RRfWq/q/zwjfD2voG+Z3aOnyvM3dM6bKZRiPWBdqgBsn79p
         1JvjQQ8txMPIJLSsyjlIH66DYm/lcB1qKh6wihWyqa5jEpMZbgPjrwl4wQPsy67RXFbm
         6usg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796231105; x=1796835905;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TcJwQnWk1SPvHfGiCGnzwJ4hT2z/69SHrd52SfYJb3I=;
        b=K51zFoazi3MHOluhLFMwxJmJFQEz4iwt4itnP2LE+WU1yQnqFeC9bG4UrE6DRDT53s
         uLbfQg2x0/ZrNal+WKMhNmm0QFnFzJmXwdpSM7Y5KS5HbgPmnGxHz1v16N2LvCKpJEvk
         M6r7tHKMt3nNVeDsuZ+PEPOHU4+3H9/YycAXRR9ss7FaI/0H8nBQUBjowPm1Se/wh21m
         mdT16s7Z15r5BuyGWNwowmTaPDkERN6OhGMtM0eCVy5PgT5YMaUuxX/QShGqWbyH86MB
         4af4jHTK4f0goYtrUP670k6MpHyweOzXDrFGQ02cPXNax90uch1fi5Iz5C8+uBB5KQYX
         1c0g==
X-Forwarded-Encrypted: i=1; AL+hErGeWiPevjhTDMsaT98DprIde4/xuJLN2aNFN7yR3h+CuX0WTw4rA/g3T3ZAuIcOxwHYb/dz9Fb15aq3m88=@vger.kernel.org
X-Gm-Message-State: APuU4Z8VV62lVAhBexk7Y8lORvAjV/o6jnqRDChyRrRoxt9AZYzjy+KW
	Oqaj8Alq0MZsKPktTwxJywJUTtFdu9qzTZsU76prBTWlzzOMdvA4AMGL
X-Gm-Gg: AZFdTZey+/M0sQeCHT1IyRbQygbSjKs+tvhMLHIg77lfzhkbaCjOa03QtHmaGimvOVA
	fg8DEnL8VmVy++yuCcACpytg2FojnQa58EzNiIZ0XR7JFYBCnN9x6GOUJAlefR2WFwvB/W4xXX/
	BYA5F7JMNQqAhWQIpE/1xehXtu8Qvg6B3i+dR39lbdmVD900uUHLMhKdq5KXXarApN6jGCQuIEP
	Ot2pYec0bYyicrM819tcNqRh8Xaf/1lasoIGHSUHA8124w2wHcngpXU/LpI+4C91Wkhm1V62r1M
	oEBZseLTYaIyee7ZaSd3joYjburFnCDUwZh+LXD3KzkLxoUkM8rSsIPv0PMPKK6npWgPgWWffzx
	5X/xt5ZAXPfuXxTR9ZRE3qaQY2h9uuXXBfiMm6tPyVgGXghWb9s8Wsg7i4rXuT6X86zl3i/7Jt2
	NT3CTWbv9Lej3dTmX3k8per66icnR2tR25tnlf3nWZ64ebztksuZKnPQQzE8tU7h6ZByrElVcae
	ZF046w2gye2yZCpMI2nQOiFb2ZfKekP1PdHCH2+pHngjUukqxTa+v7a1nKcka4QbrJRAGM3uyU1
	4xhLjYRjBhhh3yltEabREtPe5u2e3CQKeHMk4O5FIkUtdmWksAJaUd8teR7R5jIjISR3KIYDzKd
	EHsez/s5X/tF5qA==
X-Received: by 2002:a17:90b:2651:b0:3b4:fa58:73d4 with SMTP id 98e67ed59e1d1-3b4fa5874e6mr18807675a91.50.1796231105133;
        Wed, 02 Dec 2026 09:05:05 -0800 (PST)
Received: from hyeonjun-ThinkPad-X13-Gen-1.. ([124.197.199.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c78641bdsm37248a91.9.2026.12.02.09.05.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 09:05:03 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: =?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>
Cc: Jacopo Mondi <jacopo.mondi+renesas@ideasonboard.com>,
	Jai Luthra <jai.luthra+renesas@ideasonboard.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Daniel Scally <dan.scally@ideasonboard.com>,
	linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] media: rppx1: Validate and process a copy of the parameters buffer
Date: Thu,  3 Dec 2026 02:04:42 +0900
Message-Id: <20261202170442.755465-1-hyeonjunhong330@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202165731.GK3157946@ragnatech.se>
References: <20261202165731.GK3157946@ragnatech.se>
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

Hi Niklas,

On 2026-12-02 17:57:31 +0100, Niklas Söderlund wrote:
> Can't you base your work on Dan's series and list it as a dependency?

Yes, I can do that. I will rework this as a series on top of Dan's
that moves the copy into the v4l2-isp helpers and converts the four
drivers, and drop this patch in favour of it.

I have exams for the next two weeks, so I can only start on it after
that. I can only compile test rkisp1, mali-c55 and c3-isp, so I will
ask for testing on those in the cover letter.

Thanks,
Hyeonjun
