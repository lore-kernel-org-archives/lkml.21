Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798189518;
	b=o4Yp6fFY5vlEtox7BUfrkOHOsnZlGhmcFCYrAX0trQNK7pH8gybMyYWKrOM18I+kA6IS
	 VGwShfkTt4kTVvH+Zy0mUvDQOlqXwb6IlcIShpT4E1h2CwcKRdtXuvU4MZ1InQbap8ro7
	 Spbpsy8g+El5y1NC3w3C/8z8Xu4xeY6O02LRyiD1c66s3LuF9ULfC47oaYmbsCLubyopi
	 OIYGeJ5RrZRGDN6xpLgXYo0BnpgPt8V9yO9/liaTXHFV/8Y4t1oykYyRR5B6wdRh6yKPo
	 pcXiXLJBhq6Jd/q3wM5U+DL4joXLhmXJ0tn4tQuoRkd/3PAwmoMmiyCFPGw/aTbSxLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798189518;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=X2IFGIHzCu9l+Yc/KuFVPtgu9oiPhGcGjuqZgvI8X00=;
	b=V86EqJvIZHipYhExcCZiLI1/cyzyQ4f8DplKJAKgTMz8boYBhs4ylYApLTdm9iC105qk
	 u8X291eniOlxxEhmosTHuDXdXLe5G3G8tW4fws+Ao9RFRynqE/rDP/XLl3nlVnG0nCtfX
	 04/H8+dv5OaNWptKNbftvRIhMEEWpJ2S1QiKfzqtJ4fwjybIJbrhdWVntVQ1dtw9Gielm
	 fIg2OL6wtjKMGyBtzQHTsrCfyjGz+H7Kpldj+GdfyCAJMyt7/POCUvl5U5whRqKNEG3Ey
	 Zz8CWxg423yLXj8kdXQ1s1/YIgu4bfRRKptfNu/wmr+mBtcEfXy3oxZzUnsAzU5Rqxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U780VAxn;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07625606A31F
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 09:05:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07625606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U780VAxn
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f721f49a7eso19529885ad.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 01:05:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798189517; x=1798794317; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=X2IFGIHzCu9l+Yc/KuFVPtgu9oiPhGcGjuqZgvI8X00=;
        b=U780VAxn4J5pdkDttAxumFgNkksSKqVJ9reavfGmvX1c5sVYAJskCniChEm1g9xaTj
         IKPa0fdEoOuVdcs6t+t2DFqbjXKIZOG0U0vDG/Jo/dVa+DWhAiwbtaQNMmEaWRBAtjLm
         1gY9Ng8oVl67mjeiT3Y1vi2ZY2etmMfXqYKN4C/fOsmkxsoX70oVEKh12tFKqOD+rPcJ
         soAkvObblVdujNKD9/2fLwc7XHhw/3Y5Hi/UOrw2nstbcXXEpMzB3B2XecTsLreW+Tai
         ct5ZCEt75+yT+Kx3lS+em9rdrcm/P7CMBMlRs4RAaESj5md6wNW9+grOcOQ9SbwS1Htj
         GYBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798189517; x=1798794317;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X2IFGIHzCu9l+Yc/KuFVPtgu9oiPhGcGjuqZgvI8X00=;
        b=k+4H5vjAzwgvH47z0R4G8mj/cqN52eJW9hIYlsAK4+fLAL+YAprI9szwg0QKwM0g/z
         uRJRsg096xfdtKUVGOf/D7lDqGQqb5RMvYjSKW7FWbnv+ZRalk2b/b696xEQRP0Ch+WH
         mL1xaR6NNCh/yBeOvm36X66wBSv/JXFnNEdFReCwBB2cUthQW4hNRg3VEiDWhrNMYJtf
         BliDhQcosLPDz5Sw+xUMV7jibGcMo2tUFQdGqI35Na0d3sxHp/0qBDZsT1Cihu9mDPoY
         6EfElfuTKLickPerIIPs2LT6SfJe5Ih6OODo9/IcZ+rCpCMpEopPPBre325fxSvaMGic
         dK7g==
X-Forwarded-Encrypted: i=1; AL+hErFmbnTPuymXRGZHLx3kR9jCpHVGjbd5PEHHv/jGp9hvR/Ln2ulYBtNqOhYe0p7GJTnOuF4sgaPiRTvbauo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGr1K1yxnJPaj5Ne8yc6d0gJnMNcyobjNt3fwvZK70w2Dv4Mrxd
	l2mmp6KMwTn9sOAZxgPZv38nfXjaqpTIQucmmbA1zD6GFqX4TluqUCPgyFv1/OR0
X-Gm-Gg: AZFdTZe+I835j/7+qvaR2mcoOKDQteVf1Se3AGNKRS6o9pHEVRYwRwLyWSn32XCwlVG
	ZAGi9p2hkRsiwHbnoyr278aVsH9a8b0t3zmiq24fu+oL74i1FLoLa5cvsNKPnz9ZrRvJXSl88cC
	TKb18tOF8u66lJXrf/D5QgIdjPieAS2/NLuDvVat8kx2d6oyxlvRFpY3TbbL10TA62vXMH3uvWQ
	L5Zh+6An8khLpqi8CbuoU/5T7GfD1/QNkLPx+VJ4XtbTFYyLY1BrzFj+o+UqYhwnNnyubfEcAVx
	V9Tz7DB6bg0B+Id2iQXY38SF3uu2ZJU0R4J7V/HbqZQ0Di8D0bIQWbqnVhPT8k0LyAURgBzqXDl
	B61seklAFOT7pZCXg/udnVIlPvkhScbUVuYgaoYTBPFl+g4VIlQFVqc/QIr+F14j+SxxqIFbLlY
	8HMArElK7sPagEBFZZmlCCVQxYYSfhxyrBw7Xvj+23htHGlZQzOejai+tXa2BZIeHRMXAk2XK4a
	U//ziTvPpqpCqEOOMG6FY/w68zKnoA1wDqHLJ8PmN42kuCbS4FTVajmcGTB1sE3neo3inwTtpwp
	pWe8WTyXBXwQB7lOhJEZrPRmLo+ZBhmR2wtdPZdP3D731mBCSQWBBQt1oP4UrdbOhvM=
X-Received: by 2002:a17:903:2f8d:b0:2f7:3c82:7510 with SMTP id d9443c01a7336-2f772395c9cmr88181545ad.37.1798189517269;
        Fri, 25 Dec 2026 01:05:17 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623a8b5sm14653106b3a.9.2026.12.25.01.05.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 01:05:16 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: SeongJae Park <sj@kernel.org>
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [RFC] mm/damon/sysfs: multiple contexts per kdamond, still wanted?
Date: Fri, 25 Dec 2026 16:05:11 +0700
Message-Id: <20261225090511.468301-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

Hi SeongJae,

mm/damon/sysfs.c still has "TODO: support multiple contexts per kdamond"
and usage.rst says only one context per kdamond is supported.

As far as I can see in the code, every damon_ctx now has its own kdamond
thread (ctx->kdamond), and damon_start() starts one thread per ctx.
Multiple kdamond directories already allow parallel monitoring with
different parameters, so I am not sure what N contexts under one kdamond
would add over N kdamonds.

Is this TODO still something you want? If so, I can first refactor
sysfs.c to be index-based instead of hardcoding contexts_arr[0] (no ABI
change), and then lift the nr_contexts limit in a follow-up series with
selftests.

Thanks,
Cong
