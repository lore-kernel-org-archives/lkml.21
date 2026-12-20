Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797793203;
	b=2ULIKKJ4/k7no2GNy3aGXF1YJl2gTHU5GKvckK2NguSaE4HCuFvQJ/Lr+qWjV5c6n4fp
	 0jrYOHF3MbbYKFYyScv+VpopkpXkmG3o7UvGiTD60YHZwr9k8Jz6I4ncBM6qGe43AzRgg
	 EDESwGkUd5SVUoiSbBe74GQE44k8ZiDWsapa3AwavwpovvqcCyP9AT9dKT8y7ysmObQwf
	 8AMGiISGFYk0rSi6GJCCXOQMeB4nKOF5L+7NN5XCMRFb3b1NwKkFW1BnjpT9LEFbAz+AP
	 c0mMjTitj/81JmVWQSuE0t5uo3MZdsMbMj5q3EciDyLmzirjwcvorkQHt3p5uK/Deag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797793203;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=E2QkNi6b9JHLl+7WIZeDODMzA86r/hC6lj0hJAsO/mM=;
	b=mHd1nTVsfQ6Cqc2ZHJm4uquOoVtRx/MGcHvlU85XpNUwCtRC1js4NMZ0yqlNYKaMXiEv
	 Uz3Zzr2RJpUgTHBTt7WLsmaqLBUJ8eYv+ncmoWLLeevj/ecjXel7phGDjwCM/S+55ZP9m
	 zpBvxrnw0JwWH4oPx0xLLs+Q+DZeJeDqiTnDHqvuWld7cFIssCRXaxeoDoDzVXP75dlDk
	 OdY7KaDb8/fetG3g0YXqetPwMKA8SU8+jsZFioqEk0Wwury1SJHYud2tTCy5mbdO2Xrlq
	 yyPAqkghqg3tf3N6kOQrzwcNjcPEJNELojVBbLz6au9V6kmupzf1LYEvJjalTCrWJQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CaNgTgez;
	arc=none smtp.remote-ip=74.125.224.131
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D81B8606A333
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 19:00:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D81B8606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CaNgTgez
Received: by mail-yx2-f3.google.com with SMTP id 00721157ae682-8b35e6f613dso9882567b3.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 11:00:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797793202; x=1798398002; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E2QkNi6b9JHLl+7WIZeDODMzA86r/hC6lj0hJAsO/mM=;
        b=CaNgTgezd15nj1VfpRbNjrQK2ouA9G4Laph7SBG5DDSdC9ki5fnHPvR2UF6D1kEhkq
         1WZWSgGbBY3KoQIZjv6nX/vAqtRKqD2HkG+OvLvkpy2ZiXJJV+CBnpxLAOJi5u1NdGxM
         LmiQUOUAb5V14JwL12X/Q9xS5/R36ELgxcyxVB7R28W+zM3JYsMeABTHwddcWGhxRoKz
         U8TzdgygQ6KDgb8YveRgcGcz5MM0sPjyjmkKVjK/luFqjGUaNmvpV9DyRN/uVYRthUvF
         JBhCHc9rY5gp6ljMdMacbS4epnSN8UnN9BP5nIueJHIFU+YGSzZBSte1Am9bPgSGREV4
         VWWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797793202; x=1798398002;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=E2QkNi6b9JHLl+7WIZeDODMzA86r/hC6lj0hJAsO/mM=;
        b=eUAGcyGqfWCtTwiuKnzRFfqTy/+W9ggYe/wudBtP1nvq21PGImlUVmcCSRzlpW+Xgw
         +zoVa79N5q+iWQr0wn08qj8OvaqPPFnnlvAuLxaySiQRfhttXN2j8kV8MTEyANuhnHAg
         JZiy3X1rUs9Ew91yPnEcBzeKaWHWh37+SV6PU9kB5KWn4uV2l2Z9j1aoQ1o1wFYaLY3n
         pIhaKI6TeezncLBtcKtU2O83SXe2Jug9ogOfPmV7q6dpV543ji8bcTWtCRTyHrxmGsm7
         KcwTS4czQbrdwvx/hlM5CcuxSqFKHaiqygbAsUy/5YoEuCgL+1YUivyjiC+luV1L7myr
         xAYQ==
X-Forwarded-Encrypted: i=1; AL+hErEiHjrT4fBjN2ZMJkwomq0P6+0oS8hnUss0Rcehy8iQFhCCsgjFGti8lej/UoAo27H0KRMLkOUgvB5lEHg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVJGAgiHkDNfXDi0yGRxwSjYeTNzrZd7gb6tOiMKgluWYRjYmp
	Mf4J8Rq6eaH0hTa6ljJVvnh5RyoQijwDalsDydG6hze2nLqvSE/4hEQ=
X-Gm-Gg: AZFdTZcl5mDSLc0AI6FmiV6JXxGg8PVODM4krx9ajFgCBd4ryGSBudw/KcySlXOODCs
	r3UsMS/w4nMNICA3l1X8tpWdi4VwJz7MdPgatHZ6qmki7ozvzEZuAjS29klDngmyVqhIN1ELyJP
	0rw8Nc7OdYyIeXPXvLE9biGFzyzRkvp0wTpmVLoSq0tceJQolFkYf90heZFE2T9gH6AuaHZ/OVF
	r7iUgkT4enUcgX91jjREZwE79eVsGPPQgN9n+FoMbne3WuXr46rmgqK0ucDIe6qWgxZZol6cw05
	aVW5pIsddneHT0rp7Y4tUH1NYWQUJpjafctcmGQ7HiCAFXnjNcp6j/OoM2dFEtXfIVCyS+RnBRp
	kXMHBlfQq+0tFhFvBZVmMBDhWY5f3hgXQg6jmVYsAz9sF4wiPhUgUJ9hFxKUzgZ04BtfehMkBe4
	3bv69dBJGAYpJxv/uLaR1tLHlI21oSdI9u0x01GtQUHLkKYBf4aOFxQtAfDKseRc3ol2hHldN24
	11L3Cn93Laae0idS4rYZNXIdl+bC7sEc3RSVHaIjyEiQcy7YUam5/wiRyk3f3EhTGdcLrdhgLlZ
	B74uvbqYDfmr8dYOz2eQafXuKvUn6mmQuvR7ge5aVyGTQcFHTZgh9AqF9a3W0VNHFBEpbd9iYeM
	7CTcj1Z8v1FTFd3rdBUM=
X-Received: by 2002:a05:690c:dc4:b0:8b8:1305:68 with SMTP id 00721157ae682-8b8e33faea6mr20887737b3.58.1797793201967;
        Sun, 20 Dec 2026 11:00:01 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:7817:66f8:a09f:a372])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2efc9acsm23410517b3.38.2026.12.20.10.59.59
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 11:00:01 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: SJ Park <sj@kernel.org>
Cc: Ravi Jonnalagadda <ravis.opensrc@gmail.com>,
	akpm@linux-foundation.org,
	dave@stgolabs.net,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	gourry@gourry.net,
	rientjes@google.com,
	weixugc@google.com,
	corbet@lwn.net,
	bijan311@gmail.com,
	ajayjoshi@micron.com,
	honggyu.kim@sk.com,
	yunjeong.mun@sk.com,
	akinobu.mita@gmail.com,
	lianux.mm@gmail.com,
	kunwu.chan@gmail.com,
	jic23@kernel.org
Subject: Re: [RFC PATCH v5 0/6] mm/damon: PMU-agnostic hardware-sampled producer
Date: Sun, 20 Dec 2026 10:59:58 -0800
Message-ID: <20261220185958.63423-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261218054825.184609-1-sj@kernel.org>
References: <20261217210002.42911-1-ravis.opensrc@gmail.com> <20261218054825.184609-1-sj@kernel.org>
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

Thanks. I understand milestone 2 gates RFC to PATCH and the
interface should remain a prototype until then. I will address
the other points in the next version, which I will share soon.

Best,
Ravi
