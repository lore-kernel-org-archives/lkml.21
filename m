Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795953802;
	b=gAsypQryfdjN61DfAZ+u5LD4hKtBnk2blGrHdhLrVpwdRCW7kopAnQHqAYqJh1FElbvj
	 /lNj/A9xvmaQsHC0Fye787IBt2V596P3ZnLrgG8e2JNKERUp2/v1nQ17xaVSdseM3WNgw
	 3l5zti2jhRuRxhoJ4k1RZYDsyJgJqf7Bp09ebKeo20d7PYGuZ6yed3yEAGoZqIeQys/X2
	 XhNwWnbASFCcpAYoXPK/Vcl0xLe2yi1h1Wjt8fR9XOnAkGpC13apNR35zYIARPUo609mb
	 c1XbZDzeaRHgoBW1U82D9jpA1RCxXL1W4A90ClEuF8AXH6Ea2T/myBxSabFtREo+kYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795953802;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zn0I8c2jOsoP5Tasl+cCidUwvlhPXTKPdyO6L4TFarU=;
	b=b6pUxYuUyjPiy73hC8F+ZA+abnfVTVUXAZ3PS/m/XC2dRZa/h9/jG4K6UdeNQcQxhitf
	 00lII6z0LaqG9cZ8z8HvdrE/51kzBFuzc25/tPfCyBqt6EtNcT9uqeafIHiEcxrw6ouaE
	 eErJ6YwLDTlIHfwv6cH7NpFYlLPe6qFczlbc2pp7FX47ILIniC9pZrHE66U20CDUxqmAA
	 GcC9RaDDk6a6dVpPWXtoocHxwdw7XEn4GQ48woodx6qivFNt2+IIZy8NfY79kcZjZWfGV
	 CQyygUzxCT1t1bAVEhi5TbQLBu05pg/7KhlYioJzWvxbkqWA2g7Y2Hj4BDET/9uTD8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R8vJMKTo;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92E73606A325
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 12:03:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92E73606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R8vJMKTo
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b86bbbe954so1509612a12.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 04:03:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795953801; x=1796558601; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zn0I8c2jOsoP5Tasl+cCidUwvlhPXTKPdyO6L4TFarU=;
        b=R8vJMKToCSxV+WcOsmoTAF9lHPtdJFpfga0tHejAbB0DOH5qd5jtrU+Slu1rDFTXUE
         ZZOofNNdQ7kY6cMorj5uASwAm82rztMQ/dfNSGm7jnEk0gr0htZfD2S8NGa7w28D5BW+
         eeDKITu3/SQwBxghtkqjOoYeoS/qe57bVn336IAIJBeS00uMRuZ87s420ltop5RvRFjr
         UBo1y0sVe1fUULz68RC13t/K1nYF4WHAeJVNJKvQJh52+zBQDyOKUoItuSjN2oA+lzDN
         E982mDd5j9JgHhImg5eNHePaml7gFT2KuzJmyx0nofASgw0i6kr0pFKSj87I9vzlQLEo
         9cDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795953801; x=1796558601;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zn0I8c2jOsoP5Tasl+cCidUwvlhPXTKPdyO6L4TFarU=;
        b=bhc9CghRLZ1vUYRVY2ZGvXzE2HfWO8PC+Dr3SYmby2Q30c7nF5XVwX1GvPTdha2NJH
         jWqpixgWtmJWLaVhZRMVZ5TCY74v/HhBgckRT3+1j0S7tZwxuNZ+m3bJdb+nW5TyzdD5
         FY/nnHGSnICKdlny+/qqIX8mM227hlrFoIpMNm7zpOtPh4t8hpyAFO4XP0DcCCwDiI2l
         eq3h02Xy+FqEYm5SLucmpS8Y1wOwVAcO6H4Bs8xS0ILn2Nu/C50RVjqNRa7qRP2fXxtt
         N0Pz9MfjYKC1N4zB9+TrjxGcH8ZtrWmXZaEETgB4VIB/smb35aiCywsk8YPcMau61M5W
         Y9OQ==
X-Forwarded-Encrypted: i=1; AL+hErFT1EDBtD1iQ0Gi9tcoWHoDZF7P4HOasvotmXQsZtijNSOEV+Ol9hd5D1+cOi9kEdR/9tLeCHyQVj2397s=@vger.kernel.org
X-Gm-Message-State: APuU4Z9QAVREfbgMEE/k5z6Cq8/wSkufB/EKXRyVTSnd1RWSK963g+Hy
	HEGCNUIQSWomBSJ+gdJC+trqRrPkQCs/4+uEFY73bO9tb93IeMkGILjp
X-Gm-Gg: AZFdTZdcou/8iwIWgHCeTn0KCmMFKgqTlRm9zopAVK6ODt0KY2u1byAPmLakuOGU/4g
	y9PK3UC9tnb0a9DGdFU4eYUAcDc4i8JoRjftY/D8TkwntaTsQ8IlXqxxziBus6twLWsgJBajDx8
	xfy9hB6UdJSu/G4+KCKk5m+YCoVl2jMqpkTO4v76zY/Vr5SWffhGKkQ/r61Uq/yOLo6rRdl2aFW
	GJhG1JAHIcgHSjx8AhwGzQcgOxmqiXb0GmwY09HMzNyPusRD+fTJ09VCWqqNbgO+QLWqwm1iQtj
	JotSddEzYVW+q9uzaB14Xl5fucpJrXLJJaO1+/PjZHojkvQ18TXc/C9ApqheW/T+6931BxwFos5
	D1j2Gvky9U296Ne/ruaWqh+yWjbyDewuXviUHre6IevXfOAAA/VXHbzbz0nS84yv1oYPzYh+5Dh
	/OW8V3mMeMGNawJRODfa+8N8erRxxz/7yiDPkAPuQUWiiQeYzps7Qv32AzlA4WtlJh+pl97p0Rn
	xquz0YxUe/yfXIMk8YV/SPDS5BXgr69DzY0UaMJAZon4212jcqMAatzye5/PW9lN8oc+K5KreMz
	rIpvuFgdz/G285P8JQrLLCRp+YUfgInSA0r7JyUmbYkE4bcK2q2f/1Xf/VimAKEeFmgpog==
X-Received: by 2002:a17:906:91c8:b0:c2e:3698:dbba with SMTP id a640c23a62f3a-c513a829d8cmr2146927266b.4.1795953800655;
        Sun, 29 Nov 2026 04:03:20 -0800 (PST)
Received: from Nuel20.localdomain ([105.117.21.47])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afec177sm1061043866b.72.2026.11.29.04.03.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 04:03:20 -0800 (PST)
From: Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>
To: takano32@gmail.com
Cc: linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org,
	intel-wired-lan@lists.osuosl.org,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	mchehab@kernel.org,
	aleksander.lobakin@intel.com,
	aleksandr.loktionov@intel.com,
	tudor.ambarus@linaro.org,
	bvanassche@acm.org
Subject: Re: [PATCH v2] docs: kdoc: fix struct_group_tagged() parsing regression
Date: Sun, 29 Nov 2026 13:03:07 +0100
Message-ID: <20261129120307.14359-1-emmaonana18@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179527340172.2367332.3292077208678045371@gmail.com>
References: <179527340172.2367332.3292077208678045371@gmail.com>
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

Hi Takano,

Thanks for the review.
I already sent v3
https://lore.kernel.org/all/20261129114700.12614-1-emmaonana18@gmail.com/

On rendering: My plan is a follow-up after v3 lands
that keeps the fix localized to
struct_group_tagged members.
This also fixes the warning scope

Thanks,
Omokefe
