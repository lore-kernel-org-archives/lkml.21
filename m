Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796688438;
	b=olZ+LKqaYMTUFeKSSD/YeIdOlCjWs+cDtAfWqtsmxxUgrqRyDl1b/TbyUeGeDf75O3HP
	 Thjb+uTLTk2MfMEU12xNCepOOBxxLjuPTsCIMEmV8XDprp7X4zu8LdyF2hTM27YFJT29m
	 koazyOoAnoEJZGOENNLVeQdxRKKI2qfNYDuYvBUQmYWpMk1/1r0P65SjwwKTIOOP4wBtH
	 xLupbNJcOqmVrqTXNTpi9GqwhkDtVO6tdZE6P22L/TSLNW3O3CX1C1wFmfkYJ5HY7qnBe
	 +oFnLdneV4ORLDoqkZif0Y/+SoxJA62esh2gcLfUEaqiiLKowBDe0v0y+j7S2e6QAKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796688438;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Qv4zByHJbsidsx4Mln8NHQ7PXtrmwVilS3ujKhBFw+o=;
	b=J68CdrSB1WDJ8zmzkQWXXnNQk+UBWZQq0+8xt8bdM0KGNlPZA/rj0H5/WEbEuOeHvy38
	 J/goOFdqfwusVrmI3k//Dvf/woQVNynBsACLkaao18gV7YOfRKbVMkyG6/VyoNKatR24I
	 jOY+dLIFjf7yseSLSRpvwfK072oDJ+o6xrXozIM/4vn+JdRKkiJtx+H9dltpWmDyFjNDy
	 q8rhg9m8tyf/DsxYbMbtL40QzTZzMcRpSmWHqgo82mvx7n7yC/p/PzPJW30G/Zmb7vLmR
	 RyOhv+npSrrrvVswDGLfZ+vCVBlgz8WrAJmdhdpnMw6bokBZ4mXjBED1hzNSjalDdDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UvWVKWcX;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B041D606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 00:07:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B041D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UvWVKWcX
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38692f62b22so8139468eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 16:07:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796688437; x=1797293237; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qv4zByHJbsidsx4Mln8NHQ7PXtrmwVilS3ujKhBFw+o=;
        b=UvWVKWcXBySabow43lwYBqKTlQNqGFf0AKlBBxjECg78AlFeVPXWPQNh2rvXGkTN7t
         Jj4WY1YABhZd6kWI1sNdTLuz933jwy2OAdqO1bB/RIyTmQBhEojdzvCCKR2ZSbbcubG5
         Ngs9YbW7pGLRChX+HaI1N287RUYQfdnjFCK/JfmtnXKv1iH//m66IONNGFE1mMAc47Rz
         Qyk1LwwrdtKwI8KkEMoIRFceqB8az866feK+PTMoxanHDYkxZJ3XQC8pBnVKI/Gq6f7q
         bhAlwLezlzxQgKvSHsz2i7ymUIQlzezg8DDE+u05fQuBqclh3DRUo62tkrWjYexUnCjL
         omvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796688437; x=1797293237;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qv4zByHJbsidsx4Mln8NHQ7PXtrmwVilS3ujKhBFw+o=;
        b=g4nzUWzm3/Uyf5ohCtKkeuVaeATqU5vZ05y22TVWYqUyRkkF4u28aleh7J9ZaTDu5x
         UztjP1Tp5WevCOhjF3hli1XIiAOnYp15Wq+ZvUnJ6GpKwQOMk7bdLzMDppeFGHVVOSEq
         CCNYMvMB6jt2pYHHpMo5CiqvZjjwdHOdacD2Ey8N6DvuyqjpODM166k3VjKl2b5k7LQt
         7aBkHPci481bHMfcD4Tqm0lkVuP9+LGun+Ea1ufSM4LrWrM6G1E9Tx7aY6yNM/XO/ZU7
         YZgUzcOwyAV9xtQIUub8GIWKlB+e4VioAYZca9GdrV91CIAmvXSCDauWUjuLWSXG1egF
         JvQA==
X-Forwarded-Encrypted: i=1; AL+hErE/a8L91pvVxln7tKv3y04CsmpJ3YSuvLW13lLtuWr7dhtyMYjcc/wDIqwM0VnitN5cnlRB5BMKWtyjy8g=@vger.kernel.org
X-Gm-Message-State: AB4q+uGXQmgvMN6dWzQYNvpr1DeLA9TrRy9mk2ZCmCAgAoqx2zFx9RyC
	Me2cvu9tNHQNtXYPtt6ihFrK/7q8VN0fFiCX+wDxRKEY99jnN5uh+l6V
X-Gm-Gg: AZFdTZfMBW+Gcp7+HpDJnXA0fwZ4MdkN4XfZJUT1Mcmin2A5/d2xqcmejvMHB2fKWWV
	nIMVCU6fOZ1CZ8H7ByJIpd5zxn9h7A59SzKn8ySmvsXjug2CLlRNqct0gpLwnTBdDRU8TUQHJD1
	CrMxr7nyHL18lneuA7UzY52btD26AsWBVRfkdnfMaq7Xq0A1f+Vd5NvqVyFs6mbfZa0t8nPdg7k
	bxekos27QkUqWdy7qRZL54gtoSgJw2hCbRYk2IYLX0yxrPiB7RntLWIGoMSvOfeasrjcAjfiws2
	ihZoZVbbUkKRi/ifZFNPtjfhYRWvcnZJYzZiy8tz8hzWARtaHmDm3/g3vicXNTN3tYLy9T+eiB6
	5qZRm+dhdMcOfssnN/grI+HzsCxqSoGQEkwLvalwTF8lAtqKQvAwYCePe9FoDqSTg4Yvinv4GsL
	86ds4GkKZoZIGTHUxLlJxGHACdUUdmgJ0XrcMHsOqHvZ3Mrr2qtrvKSi5s+YczxdgHHUZ9o45lK
	4wazvD002pkznCEeBDzhzixdY0wNyP4cSK/gKLbmsrGMZagY2JGY2421AO+t+iVU5q6p9sSngpd
	Nw9ebFuWYPYJ/iGVFdoxJOlIIE01A19KvZH3EzqJ3VcJa4ALyYf7GK6lKFm8C1fJhf/u9T/mRKz
	ByLCnn3UcCxy+VSnw/CQGbm/y6lLzkvz5WmuctXFr
X-Received: by 2002:a05:7301:4d0e:b0:387:1be3:2c1b with SMTP id 5a478bee46e88-387521958e9mr11748677eec.15.1796688436834;
        Mon, 07 Dec 2026 16:07:16 -0800 (PST)
Received: from nugod-NUC15CRHU5.tail9f095a.ts.net ([218.237.104.87])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm50951376eec.19.2026.12.07.16.07.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 16:07:16 -0800 (PST)
From: HyeongJun An <sammiee5311@gmail.com>
To: tiwai@suse.com
Cc: broonie@kernel.org,
	perex@perex.cz,
	shuah@kernel.org,
	ivan.orlov0322@gmail.com,
	ben.copeland@linaro.org,
	linux-sound@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] selftests/alsa: Let the pcmtest test run on kselftest kernels
Date: Tue,  8 Dec 2026 09:07:12 +0900
Message-ID: <20261208000712.1300358-1-sammiee5311@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261128065228.3628550-1-sammiee5311@gmail.com>
References: <20261128065228.3628550-1-sammiee5311@gmail.com>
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

Hi Takashi,

Gentle ping on this series. It has Mark's Reviewed-by. With it, CI
kernels also build CONFIG_SND_SEQ_UMP, so seq-ump-test stops skipping
there.

Best regards,
HyeongJun An
