Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797932509;
	b=O918A9rhr5flQRqFGWLI3U0EQuqBAmr/tCpZYyKc+engjcTW/j3dj7W4R3hx6C/pjhhl
	 qbGG/CZ0f/4gzX02KCebs5SDEAeZu2OrG9s0QUPWljiffy6RqHt6oG27PaVYSMxlDlS84
	 w+gnqYD+z6vwL9LGKvHX3cAIFvQmLQsYegopuhd4xvbglgnkSHlPmhSnMLl8+34+uL+qP
	 WKhPfj5t8bFBKri+6UJQFMk5SNn/bmwXLjrF7FYlBxGyh+yHZ1L9dBl91qTyujiiT3MAk
	 Usg88xO0Hp3bCWxA8qHP3CJJ3rxNgMJ+/dy72dSFFBVjgFwbjuKQ9bnYS3QaY7ZzmJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932509;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=LfxhtyulVoSdJcFVeI1l4azH3nRNd91wokuxisg42vw=;
	b=wGQbpY9/27DGR0YyoKR29xNewLlVJBPWlM5FKyxYIjasGnfugFYOgj6KNPXADx+JW2E3
	 0PHB1agk1x7aoK23ab/XS5gyYrG3iwhf9rIQRszvdEAzKsEFpdQmscdTfPYnCp22KACzg
	 6wsK4ofx52Sb3AS7dZV4DIb5a90ArhBbRvbyQMKGTUJVzVDNRNcpRYvpAzKQQSM0xkHAn
	 S9m15StzeaIRk+a2nPWfpAucvgwRFv/r8KjZVoaYgj3mUetVyKGC0HZriFoZISGkAoG3S
	 BMBRk03CKR3Bwvk3yA9418gj12lfLXUrgr5HXIn4ZxJISguL3KahJ+OXlNUAxhJ4W0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AUTKZJno;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27C8F606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 09:41:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27C8F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AUTKZJno
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso5340455e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 01:41:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797932507; x=1798537307; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LfxhtyulVoSdJcFVeI1l4azH3nRNd91wokuxisg42vw=;
        b=AUTKZJno2vuvfELfK49FzNdWWEYk/vuSneRhNmUAICKphKE+0dI6CicUxpayxmbw78
         f48fpFt/aPy8VWIaoW4+16/1ce9RJ52Dnt4aMxPl4/khWLyqc7osYX3CcbFiOH4D3vp5
         icgqEy012zsQqMtE2FfOaYivVKyztvfkBsp4Coyk+vPjUnQVPJE2/LLbUYfrNQB3kwsa
         cmwX4B94+XK7ZBw+LNRYdPYXx0tzkCCYnKk9pGxnbaxU6WSiF13gEOQEE1zisju54jGK
         GiBBhXhbekJ6/fF5T5TgwR+gEUW+kOGZQ+1V+zq0t9Mp01IRjVRX/0dJlXj/o+juVCC+
         lGIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797932507; x=1798537307;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LfxhtyulVoSdJcFVeI1l4azH3nRNd91wokuxisg42vw=;
        b=jurXHyW96YukomWAPxYIbdW9d4zGF0q5O656GJn3nEx9sxcSnfPtzbEfGjAl8HuDAt
         gOZGyBfMkVT/6D8GMbV84kGclKQdJEfXZ2yHJHrNnpAL0BGVDH0D0bea3AZc871IKx0e
         7FZBgMWKNS7WjSwqlmlbbZE6zV5dtS1G42pi4Z2Ly+7AUB7lzElsa9MAl4jkj8ybKDl0
         cZ43x0AsnuJy9VyWfH0tArPo5JlIm0sgHNvK4smwGMyDu1aJCJpKEzmcYmC110/pScZx
         hFiNNnh/qBXki39ah89Mo3ujvn7zFiYrl3AOi1viApiA4lFtUf4IVE474k46CqlIZyhk
         miXg==
X-Forwarded-Encrypted: i=1; AL+hErGbqKGvnocq9c30PZngDco6gvkugQyZz/1bM2dLxqrnwUeWyFZyo6toTUYXw2Ik6f/epKe05jS88JFyHu4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHR0uyKcRDNctsDw+9nbNqKcbUFC/9Fh0c4dgVN7m859HoQUn2A
	RyV7S6ATYWi1gNL6/kvlVaZzV2pAWUV95s83psMgmhyUKS8xw4O0j8pj
X-Gm-Gg: AZFdTZdx7QVg3iOHyDi0lQcDU4aYuXrwr2Q5s6SNnOCjFh0aYdI5xPu9wJyqIfWLQqy
	x9kpoRQHeb9TdFXWxHgz0vPAmFGeTMxjgdmNY5n9tbrgpYkWmBkeLoSZMpF0MGiRUrVfhsX3Jwm
	MCT2+xUdnMzxUBeWHatyVIZqL5Q11ZmbYvq6uMMSDldTDJubSyh6ZRzH6iH6Pmv+IFC91fUHyVm
	2apyW30L4kadJ6CW8sug0/nC0nTRAzIdvznKQGgdx+DsVqbEEU/GqAqkZshv0N5OaidpZfvyxIK
	O0xzjEC5wVhhowJd/tzfAAUVp7+6SKmfiRQqEU8Q54nsgYr11Y+j2oidS9hNutvd7ezXwP67isu
	zSpjZsEMMUShPj/W9ojzIjnYFdvkPOWEF1NNChb8RqZIdrn95ctjLjiouvs5Iya8OTLZi34Bt/G
	9praf//Tk13FFKi4+yTdkGSaYfwtmedcpCK5zyoky4i3wZfSKXlz/Qgaqtm41maCvAqqRqW1NsW
	1ROoZxIjI0wKyU9B6rwZaj/YpYwvoSsBHG7FqFdiSYfiEj7xo3Zz6rCJgkJ0kVGLR0o/2ksKbVE
	W3DrU8CW1y7b2FKTcpR+R95VpuutJY8K35MWU9ifE/4cxhGUKQ+KJ3OIqKCPdNI=
X-Received: by 2002:a05:600c:c106:b0:4bd:bb06:c60a with SMTP id 5b1f17b1804b1-4bdcf8b93bemr20054125e9.7.1797932507377;
        Tue, 22 Dec 2026 01:41:47 -0800 (PST)
Received: from mbp16 ([79.112.76.191])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm256601495e9.14.2026.12.22.01.41.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:41:46 -0800 (PST)
From: =?UTF-8?q?Ignacio=20Gallegos=20S=C3=A1nchez?= <igallaecus@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
	Jiri Kosina <jikos@kernel.org>
Cc: Benjamin Tissoires <bentiss@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] iio: hid-sensors: Fix the unit constants and the report interval
Date: Tue, 22 Dec 2026 10:41:20 +0100
Message-ID: <20261222094123.30757-1-igallaecus@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Most of the unit constants in hid-sensor-ids.h don't match the values in
HUTRR39b, so sensors that declare those units get a scale of 1 and their
Unit Exponent is ignored. Patch 3 fixes the constants.

Patch 2 has to go before it. Once the constant for seconds is right,
sensors that declare the report interval in milliseconds, as seconds with
an exponent of -3, would get an interval 1000 times too long. Please don't
backport patch 3 without it.

Patch 1 fixes an older problem in hid-sensor-hub that is easier to hit
with patch 2. A 16-bit interval in microseconds can't hold 10 Hz, and the
value was truncated without returning an error.

The series is based on the fixes-togreg branch of iio.git, because patch 2
touches the code added by "iio: hid-sensors: Limit the poll interval when
powering on".

I tested it on 7.3.6 with the light sensor of a MacBookPro16,1, and with
virtual sensors created through uhid. Those cover lux, degrees/s, rad/s,
Gauss, m/s^2 and Pascal, and report intervals with exponents from -8 to 1,
reading and writing the sampling frequency, including values that can't be
expressed as an interval or don't fit in the field. The virtual sensors
only show that the kernel handles the descriptors as HUTRR39b describes.
The light sensor is the only real one I have.

Two things I'd like your opinion on:

- A sensor that declares lux as 0x01 or degrees/s as 0x15, the old values,
  works today and would get a scale of 1 with patch 3. They are not valid
  HID units and I haven't confirmed that any real sensor declares them, so
  I didn't keep them.

- In the base HID specification 0xe011 is cm/s^2, and table 16 of HUTRR39b
  lists m/s^2 with an exponent of 2. If a sensor declares m/s^2 that way,
  its scale goes from 1 to 100 with patch 3. I don't think that column is
  meant to be declared, because it also has 2 for lux and 5 for Pascal,
  while the lux examples use -1 for tenths of a lux and the text gives
  millibars as Pascal with an exponent of 2. There is no example for
  m/s^2, though, so I can leave that constant out if you prefer.

Commit c72dcaeaabd6 ("iio: hid-sensor: Fix scale for magnetic north
heading") fixed the same symptom for a usage that was missing from the
table.

Ignacio Gallegos Sánchez (3):
  HID: hid-sensor-hub: Reject feature values that don't fit in the field
  iio: hid-sensors: Apply the unit exponent to the report interval
  HID: hid-sensor-hub: Fix the values of the unit constants

 drivers/hid/hid-sensor-hub.c                  |  19 ++-
 .../hid-sensors/hid-sensor-attributes.c       | 109 ++++++++++--------
 .../common/hid-sensors/hid-sensor-trigger.c   |  15 +--
 include/linux/hid-sensor-ids.h                |  40 +++----
 4 files changed, 103 insertions(+), 80 deletions(-)

-- 
2.56.1

