Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798114437;
	b=vhkJHEe++5hPeoSw3oU71gWsGqavrJ3HeqoTljp0mxf5Aadsv+z5q3ow8ozprrutNIbn
	 ZU/FyBhyfocuIVzv/Je4GLrw70nZQVUUUsl6E6geT3FrzruF/WpeZNSJOHRJ8kz52h/9T
	 MaipEALY0u+4UB2RP8yQnArWUUUs3pjAlEhZE6YfudG8uhMWg7S9Bxj3Tj8DZW3g30ITM
	 z6nOoEr74BaBEuQln8r3zr95BMgxNS0Aa1lkhp3UO85xZp/fdPjYNh9jDfaI3laef1jM7
	 T1fX5r7faaeaXJqjL+KyeHUqeGDwe9UA+91x0uG5wFHvP7g7FmozjZg3e93Lv8BTabg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798114437;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=85AAxqRtGcbpI3hay5TWrqOTfrRKODOiuurU6xMi5z8=;
	b=e/mLgLQFN8Cn7h5daellEO/QE1cf7Rbv4rmvaNnQxIPB7caAp220C3aQmII58koAnj8a
	 pn8zA1M7UUyI6QT/lmJDpDTaGA1Q8EMg9tyt6vo3VSpljXO7y7Uk1uPSe2/BU24sBqSuQ
	 IU9qhfHzJuyhDwJabL6t2QWVfAlSi1sA2HvFVRVKoHVSWoJiQc0uySDL5yfgydL8dlzQW
	 VGVoBlNjrqXf3ebYVU1XABWSSEsu8n2MvRZn9XKON1TTHzQIie54wS9MX+AZA8r1w2LgQ
	 15RpVKbTq0mBJGyAUq5fXK2TFrTtAt0i8XPY5oPnj0jSVlzopJcLXDbIoKfTmkiq7zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IliSngwD;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ACA1606A339
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 12:13:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3ACA1606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IliSngwD
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce1a8387e58so2471328a12.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 04:13:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798114436; x=1798719236; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=85AAxqRtGcbpI3hay5TWrqOTfrRKODOiuurU6xMi5z8=;
        b=IliSngwDyo1qkh53hr5MrLRNrch+ANdln293jEST54jWGcWvYxb2xhnAQ0iVxzTSGV
         zTQUG/AhUM1OXjn2Hnp5ehkSg/7GnIZsW5fD6ehG4AbMSkyLoDTukjnnU9ZZu7qw+6HQ
         g2Dfq7YIAy5cSZGQaOq5oWIIpCqDzU5eJ6DeS/eV14J5oiJNTnO6ZB+CNuWa6NbNef6v
         Al0ZBURMToS2DY6+QTOW1hPRhMN8rc5P8JoVo6GU0zPwxp5+YbwJYWf9p6b/aa9Me+NF
         MrfjoVIkT1FW4eqsu4F5s8LGe2qCVYNwl52FKLIUEknxR7AzcUE2379uSAJRA6Diusll
         +3tA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798114436; x=1798719236;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=85AAxqRtGcbpI3hay5TWrqOTfrRKODOiuurU6xMi5z8=;
        b=2RqOONnRuH1nYWH/dtJ7+JaOoEJpRJ+a+O970T5dsTz3M1rMvwSWlyuv+hEck9E2ym
         8J48wHzAwfdATyp36KSNZ8PNOViMWCj0EyqYt73fxlpcgA17fh2etV6sZRU9h+LaZN30
         PvaTKj2F+9+v/VownhC52aCoyyHMOEFAOfdx8if22y1dTAHDBgp8giHqiNJRg4vDbZdp
         0BCNyNMMGn8ic+RRM0HvzsVYcqfXJb74XDyXOTsFmYidPB7/HtjgUT05lKHG/gOEZJJF
         lgGsT39vKDvK9ZNBgc5TFHyeli6wmoMHhwhMcpkFCuBjWdAEye3qlMDgze4F0I0n9m2l
         ou5Q==
X-Forwarded-Encrypted: i=1; AL+hErELX5QbJVnByKjUGwvJHlDAbqAphxgX85wSMK3kBdh+HM0ckIzLs2sjaNj143VjXGp5+GfDCc73eEDolxw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFB4Kzm1Rifjor61dRPMIdIFGDKJKuBaLVerdSQJD9YKX4Dw+XV
	NbY4aWqY55Pohgm5zbjGSPZzCb1z9xTD/Zjjp0WmtYP6ViGV3QCPuqDp
X-Gm-Gg: AZFdTZfOx28rKjwtINzhyqe6ejuyJ6JcmB2rGRJjBneTzjW3ntaxRQlMTf10EeAql6e
	F+A5bzL9xag7rqWQzQOZX4WQTM7PYkM9MW4LRNfkWLwwWToAM9PW4K+UdKlBpy8Owsez1/2WCdj
	god/fDbvoEHKZ55GT1OfIhekLzJ7paeTY6z+RobT/jZydlWJgnPGerw83r6kWaefkMuhVzCGWrp
	4EECS3iUwW+IFCoYaLbtxLL42PBs4uPDHjx+ztgRfde5rjrTy04xW0UBBHGlGE9OXYovYaTwOyy
	6ul7vGNMGzQqbcFApZ7ztu5gj4QyKJHvwWJLXVWkUpQVLwy2oTBAS42Jj7CUkXeEB1VRCQB8Iu+
	AAPi7Vz01kPPz2Q/zPNvfZ/K2D9tkBzFwjrdkxVtaTStp5vUjjBpYeLbTvdjqqdXPevkESbQjii
	Njzj0RZ6QiAAHF5dP2YQiC8OLoMKXGCe0KgJK1elq2p/O2rFPz7EdOlnlLdojpt3lZsenM7PU3Q
	3KsBqwpcf5iwK8E+AG4e17bWH1aQ0RySEaFpQTn0K67FJSs5pJqERk5JUnL0/onTVU3ZocdAl0p
	cGYMJ/NhLoED2JTPPM5fA6jntLWUkFH88cqoqWwFCbf5XkFO7yIisGeHWZNJM/MqTLpVFkRtOIh
	W7AKvwYlg6uFS
X-Received: by 2002:a17:90b:48ce:b0:3bb:c239:70fb with SMTP id 98e67ed59e1d1-3bbc23972b7mr7622069a91.11.1798114436577;
        Thu, 24 Dec 2026 04:13:56 -0800 (PST)
Received: from archlinux ([2402:e280:3d52:6ed:433e:591b:123:597e])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbe7c50692sm8869559a91.7.2026.12.24.04.13.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 04:13:56 -0800 (PST)
From: Danish Khateeb <danishkhateeb03@gmail.com>
To: David Laight <david.laight.linux@gmail.com>
Cc: Willy Tarreau <w@1wt.eu>,
	=?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <linux@weissschuh.net>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] tools/nolibc: fix strtol() endptr when there are no digits
Date: Thu, 24 Dec 2026 17:43:51 +0530
Message-ID: <20261224121351.2748-1-danishkhateeb03@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261224110815.3d13a9fa@pumpkin>
References: <20261224072826.255416-1-danishkhateeb03@gmail.com> <20261224110815.3d13a9fa@pumpkin>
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

On Thu, 24 Dec 2026 11:08:15 +0000, David Laight wrote:
> Not this patch, but do all these strncmp() get inlined and reduced to
> simple comparisons?
> Otherwise the code might be better something like:
> 	if (nptr[0] == '0') {

With gcc -Os, which nolibc-test uses, they don't get inlined and three
strncmp() calls stay. gcc -O2 and clang do inline them. So your version
would be a bit smaller.

Danish
