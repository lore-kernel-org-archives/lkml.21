Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809606;
	b=Go8cGH8uu3mW9hWdp8fWt0gUz5PU4acgKxKVtVUNT16nu3MT+ZVxtAR24thdQKexHZBh
	 ORJwTDuLYxYuBRevqVV1W0TM8rbI8WhJeaMlefXoLNdvSS7ryAnANT1jT372CZusBMM4L
	 7OzRgGK0RLMq8YwYddunZXyxvQrwMeRQubxAkjbOnFmCIYI2uVXyIMQkPQgKaeWAYXkTb
	 imAv1zFumd5EGR67Glpw/iHG1m4FqtTJc8+VQVw2obdXJoSxuhiuTwfh1mKDhI8BdvDs1
	 r0SJOIoJYeMQo3EgcoLqKgFfsiKlWHP6zhc7j69n8hV8kPj9afnScCHz7qcJMq8gIOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809606;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IjZtqqnph3ZPqHNQ6KAi/OWXQzOxkf2aA3ahAq3e3eA=;
	b=PMU8Rh8NU/rj6fq8kPN8PjTWQhe/nptdSxSbbEjBOyQRpTBN1FKYJv2yJDMFNv9FuvoW
	 KUH3JhVftI/Jp2t9ViQ1lMjo9MOpi/t3D78y3nwyugSYlSrCxT0LlNDlylE5inABLVpZG
	 KkE+BcTiM++vX9pFVhhg9Ab9sfIOdNhrqWTnE+JgESahtEb9yzGp9P7P+ZLbYFjdH8it1
	 zr9PBqADHG86gQQqduBggqa2KiUHNWvPawsPNxpiVtp7DLwcMlMp/1lS0pvtfjtKZxORN
	 CNEedD/yxxx9pzAlpwRVFQ/6MSta7BBfzMy5UQzKiRsle8G03oeImM9XMYLdhd5pKnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s8bR+njk;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4613606A334
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 09:46:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4613606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s8bR+njk
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38699cf08dfso1023859eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 01:46:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796809605; x=1797414405; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IjZtqqnph3ZPqHNQ6KAi/OWXQzOxkf2aA3ahAq3e3eA=;
        b=s8bR+njkzAPMCuoUk8Z2Hl9me5WIPNyZPhRA2oyqVDq81NHbfe+X1DMN2/eepkBOl0
         x0AZhdElVHpF1d23V5ox9cJFvCZcwRDbpXNpwA24VJX2Qg1k3hO4M9V+HxxhfDxdXh83
         fo58IRupiX1VpqD7+3chIFvhn6EuVYuwFkB5GAbqikTUU9M5zB7Tgq0SDxZdXTjsiaqT
         LO4IMU9Qjg19xZUudvsx8+hvc48plY3dBNVfimFpw0a9Ju1kLDdLJOvLzEhyDm2q4C7j
         JIcuLqiPnH70t9tO+zoxVx9GRd2YW4RyoqQ+eqNJV/3Faj8IO1IKE46jNQFPSZhF1S1a
         XnlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796809605; x=1797414405;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IjZtqqnph3ZPqHNQ6KAi/OWXQzOxkf2aA3ahAq3e3eA=;
        b=LHJVOLNJo7cBcqRtE4Pol633LwiC4uZC1W+KZG72HvgfWUoYrsv6p5M4wMnzBQ3Dt+
         DjQrCrV2CYYdbhcIj5dpnZoRRC0DDweSvKwQewi0vKQWWCOPuHDU8vuSjPYXguE4GYc/
         PqQFBEbe3wc23pSWtZC+Dh3x/0/IAUGmXjAj/DxkiL0p5qSVA94d7UxQ2Ysi+McxGCg3
         BBvMLq9gTUSd+5l3goCUb8A8dE7Zd87cBITIuVLBdDprJ2hKkqU2kkGelCCQ2FmezU1K
         BTiGyt05xQ5RNwG4pK1bfUT3EhvCgedcVbF+3Bd8DpysznD9xKpzCjo6SCYPk+aceArI
         zBwA==
X-Forwarded-Encrypted: i=1; AL+hErGZUyzoqWABRDwDIqhAIqyv9+GdBr6JPYOmF8svl6gDi98w2L9w+HwX+ayC57GJB/wHUrSAvKZmBwj+VZs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPnjYfdIQJW0b95jfODYTl3iQhXUPpfh0XzXCUrUyABDeoFB2l
	6D3GyaA5Fwh5jfXwpvHR4O8FMpG9xplsWhb1Xorj7nvMlOuobXrLfW3f
X-Gm-Gg: AZFdTZeovsie1YammvqmUzYkzt7RVF9bD3RVKUj/TAPHxIt4vFA/QT9v5P8vMnL+V4+
	OpL3nmKoRTM/lgUHGp4KS0w2hmpBXgzOxfVhfpGszP5UP2eFbgxbf2M5Zwi6gc4Uk2TPDBtMtJj
	5iSx+c2dkXgQiIVYr7UniWi0+FyzPbuXtB6z7FepR4TU8drk6vRSIlLpVWYmeiZU3o6fFkttJMY
	HeDfibV0a8NQvTFZXX+EMU4QGO/Uk8H6OIEN9fRIx5YaDE6ehGHrBoLDiLu3kNqQiKHYF/GGb3c
	H7AdM/qs4ixklMPkKExYu0FevTeNO+X7KZ1BhmKlJOvh2LBsC24aMve2DNciKdCwSczPqfhtMui
	ajwAyAL+usstX30GpL/bR+w8vzwaIDJd/TkSOpmmYPeZ94mKyqDokHu2GjR7I2Bnt/HrGxLpKnh
	u8PSecXfOyRl7/s+tlK1adDgr/iGMPOk7LqHBWWYbQwSCdu2D65d9ETlBrYieKl4yBl0OIGmXq/
	ulTmkMsEoWd9dVQLO1CURcUT6WCA3WPkxxNRQX1uezXUfqLFxr3Q7/SX2e6sd2vG3ftRyUW8rLs
	7USF3KAH89qc4q4sKcFCJwSjTHvcuwhPpttM+eUHHzA/OG3vNwNbQA+OehU+OX6Hzy1T3n1eB39
	5Ra7cFe7TJ62ZRGKk/xHTGcJCv98bbTwiTDnrHF0BY4RY51bSzgmx1XPACWucRnGGUvbZC9dmty
	8niW1nIGwVlXmXV35AQOFVZDt9se3MpwAXyiNeyfLfcQ==
X-Received: by 2002:a05:7301:2926:b0:387:435c:c223 with SMTP id 5a478bee46e88-389bc3df88cmr3016410eec.32.1796809604724;
        Wed, 09 Dec 2026 01:46:44 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becad15fsm7077226eec.2.2026.12.09.01.46.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:46:44 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Gwendal Grignou <gwendal@chromium.org>,
	Stephen Boyd <swboyd@chromium.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Arnav Kapoor <kapoorarnav43@gmail.com>
Subject: [PATCH 0/2] iio: proximity: sx93xx: use int arrays for the sampling frequency tables
Date: Wed,  9 Dec 2026 15:15:34 +0530
Message-ID: <20261209094636.7679-1-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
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

sx9310 and sx9324 still keep their sampling frequency tables as arrays
of struct { int val; int val2; } and cast them to int * for
read_avail(). Convert both to int[2] arrays, as was done for sx9360 in
ca86ac56df73 (Andy's suggestion).

No functional change: for both drivers the .text and .rodata of the
object file are byte-identical before and after (x86_64, W=1).

Arnav Kapoor (2):
  iio: proximity: sx9310: use an int array for the sampling frequency
    table
  iio: proximity: sx9324: use an int array for the sampling frequency
    table

 drivers/iio/proximity/sx9310.c | 15 ++++++---------
 drivers/iio/proximity/sx9324.c | 15 ++++++---------
 2 files changed, 12 insertions(+), 18 deletions(-)


base-commit: 27bae9cc834c13108eb5f362da8f3fa5904a4955
-- 
2.53.0

