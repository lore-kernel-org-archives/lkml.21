Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.228.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797941715;
	b=V5J7E6gXuQJNcn9I2tfWJGc0juGJifmmqq3pmUfXq0qBI75IrOy0mWlYwYxbwC5HuMK/
	 BkzW06tRwsjJ0BmR/3GsdfcYk8P4odB+upgiZuDHG4MfmLtfEMGuzm6u2QyyNbo50BjyV
	 m9FgB20WWHTl64gwtKlbmgbdAKJjq2mJZJ7wHYTGRoxu2S4x1IExpK2XcIwvXY6XNCVks
	 8YOIae3VxDjGTmoekkgjvd5NDDqSgNqnuK+Nfi8o0j4/ZZ0AxodlwR4MGqNIGLpeLxXSN
	 tvnnVh9D9lb/COFZDkeEKNvdDSEiXm0BHosxqM/aFGuXGqfPvDIMOI0TrvcYWspjc3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797941715;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PKuk0YZHjXoDMvZD12BKmSeb4ybhvCARc6pWJVbQSkA=;
	b=nxRjWRL6LgbOD9Mr2ufbmGd7q9jt0mX4Cx6V8cSZgwFwU870PrzBoubUBN2Q64YHJoVg
	 UXmzM9papxolBJfb7Hu5Y2z4zj+2TdoRCLuLfS7ZBeCHwKxS8f3zepI8ZpSFQkFCnnv0g
	 B63Wpn8cJCA8eBG2gsuHzJNPUMaCoT/f453R4DGVH/HbS2Qk8eWcTDVdixLKTzCiLMnNI
	 6KjtYDo2pvvkduGH2TXx31MltH9x6gkz/xPdnRI10cO/CI+7eZ0IMDgyLcF5KBSyCAAMp
	 QDWChzjS0mMhHY2XIrITBz+Z4Ei9HpGJXcgihW0RS3LIMONsDjfXtJfLzryPfK6t7vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n6huUsvW;
	arc=none smtp.remote-ip=74.125.228.70
Received: from mail-ed2-f6.google.com (mail-ed2-f6.google.com [74.125.228.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24BFC606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:15:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24BFC606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n6huUsvW
Received: by mail-ed2-f6.google.com with SMTP id 4fb4d7f45d1cf-6d2e0d9a4b3so259629a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 04:15:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797941713; x=1798546513; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PKuk0YZHjXoDMvZD12BKmSeb4ybhvCARc6pWJVbQSkA=;
        b=n6huUsvWmrksBU743J7O34WaQpcwuELjVZvSaSHXrPDqaYT72dfXWj+2jGA3oyF3EG
         ja3pYxXYnuY1oYOAaxiAexejSQ+MnzXDwBq55mNEOAC0hDC0tKUyJjp8CjStQmbe7Uf0
         2SrN5NOqoQwllJtaIgyWU0TBbtUQNqr9JSadmeDtR29KtHWRNXi7fQ7cb2ZZvRjeCDgw
         aJKfgil/IVpLi1D2dy0TwqK7PYAqZuW9RWJdTcel2E0OoQVb3qMvMmtJA2uqu159spAZ
         645VQ3xc0WQMGm50Dvi+SpgO2aDJBVW0lxvDFoxlxa9GY9ijQR6tpXvZEDuz7jT2I7SZ
         Dy/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797941713; x=1798546513;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PKuk0YZHjXoDMvZD12BKmSeb4ybhvCARc6pWJVbQSkA=;
        b=vkO6nrmd2rC7yBUYhFtbDFzup3XTHx38un9VrO9Qg4dFqI7QmmpR64OjYPkCEt7dqj
         VPcZ6cUu6YV2fCbV77pwtbXuGNUa460Wo2037WYa6aWXIwu7DPcgRrSu3gthmRpabgIo
         y5wDwUBL8xiaTsC1vuB29jp1BU6JtbsKg7kC7xcgzbXrlAfvXEt5v9kut5qha9FmYUox
         30VcEdkiffiLPm/4YyI4gOoUCaYg1B/X0zEl7xfm7NoF49AOKwIFT1dxeQUfXjatW0zo
         1RfRZ8Icm2zCn1Mkistoc67sKuGjCD7l8AbDYCfhymIkQ2ImR0ybBtJMgHU+hpFnkxYB
         hZtg==
X-Forwarded-Encrypted: i=1; AL+hErGHONG8rYTVhVhocQxWmNZLP/XtFQklsGho8vROZgNkTUyOLc74YTOJ4+jDzuD6E3lxLqc7zoDadBzKRl4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFj/+S4VwJWiYTXg/Jtk1vakc2LlOgz/doy+Efpbjssi5PXokTQ
	JUoCRtvu/fjaVqJcuTS2wmx1sbUTq01ONDcfbEABUyHM+QUIX4daOkHA
X-Gm-Gg: AZFdTZdwIpXVq2PZjZjs1uxgeCf8D1b0Xivd+OHI35srVpOuFRUMk9F3jRiifjgG3Fn
	7SX1FhjeSniupZXCm2y5cq2gIPei0cuwdEbJqKa5Ci9kTAzeosTTXh8+/Cw0TZF3ZXSXWy25p0s
	sPPE75gfyMFGBM5L8PfvHbCHHCeSQ5Rxfk5G5JxWOkhNn3SBKDqbM3hP7LGNHEZRlVI4Jz/9PFh
	/VkC6NMatJ4FxxfW2f7QsIJvJUnIc+yrh1goz7++77rFNMMj1W3uI85fuModQKeHpEbZNCF8KxR
	4npaJbUYlRsvmR0xoJ1BF6peFj9sIN1f/2KidK5Z5Pqn+J6spU6yO8SsydUewn7Rm6TNn4rFGoQ
	mcb3PAl6j2jAqI7r8zZp5IipD4ZmY2O/ReXQi4KAcQiKW8LldHg2Eb00t/81IB8USFGs54APLm2
	2mdrIOj576CtFvTLiHp7T854/6uIJPLp3orJ2lbghzf16SbVizwdW5tAN4i9VcbRLcDjE+81jxG
	F2EjINlSO7MsdQlVO4xrs+cclK+EywIPf0AwAJGRyb39OwXtJGb2gX1OszQCvFKdArmgEwspMjJ
	1rPl3Dz39biOw/hnoTDN/abcF6GFEq8s3Ja9WkN+H00c3yHlVbrT4Dq4WH4=
X-Received: by 2002:a05:6402:1950:b0:6d1:206b:63b3 with SMTP id 4fb4d7f45d1cf-6d2fef25ed4mr1177050a12.14.1797941713433;
        Tue, 22 Dec 2026 04:15:13 -0800 (PST)
Received: from shuleo ([2001:1b81:c54:5f00:bce2:67eb:73b0:9925])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d05609ad59sm1653545a12.16.2026.12.22.04.15.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:15:12 -0800 (PST)
From: Leonid Shutov <leonid.shutov.main@gmail.com>
To: Marco Ziliani <rylos78@gmail.com>
Cc: Leonid Shutov <leonid.shutov.main@gmail.com>,
	Daniel Scally <dan.scally@ideasonboard.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Hans de Goede <johannes.goede@oss.qualcomm.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org,
	Chris Simpson <chris@nilk.net>,
	Tony Garcia <tony@loafecho.com>,
	Simon Kruse <simon0x+git@proton.me>,
	"D. Manresa" <dmanresa@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 0/5] media: i2c: ov5693: Fix mode changes, flips and autosuspend
Date: Tue, 22 Dec 2026 13:14:26 +0100
Message-ID: <20261222121426.47554-1-leonid.shutov.main@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219-ov5693-fixes-v4-0-3cca570bb90b@gmail.com>
References: <20261219-ov5693-fixes-v4-0-3cca570bb90b@gmail.com>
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

On Sat, Dec 19, 2026 at 04:15:54PM +0100, Marco Ziliani wrote:
> Fixes for the ov5693, found while getting the front camera of the
> Microsoft Surface Pro 5 (IPU3) to work, and since tested on IPU6 and
> IPU4P Surfaces as well.

Tested on a Surface Pro 8 (IPU6, INT33BE front camera) with the
linux-surface 7.3.10 kernel: the v7.3.10 ov5693.c with the linux-surface
camera patches, with and without this series, built out of tree. On 7.3
the IPU6 gets no frames from this sensor unless MIPI_CTRL00 (0x4800) is
written before stream-on, which mainline now covers with the
clock-noncontinuous change, so for the tests that need frames both
builds also write 0x2d there.

Without the series / with it:

- Format change with the sensor kept powered (power/control=on),
  2592x1944 then 1296x972, reading the output size registers
  (0x3808/0x380a) over I2C while streaming: the sensor kept streaming
  2592x1944 every time / 1296x972 every time.

- Autosuspend after a 1.5 s stream: the sensor suspended right at
  stream stop / about 1.25 s after it (default 1 s delay, status polled
  every 50 ms). With the series a format set 0.3 s after stream stop
  reached the still powered sensor and was streamed.

- Bayer phase at 2592x1944, means of the four 2x2 sub-planes of raw
  frames of an ordinary indoor scene: with exactly one flip the greens
  moved off the BGGR diagonal / the greens stayed on it at all four
  flip settings.

2592x1944 streams at 28.6 fps with the series.

One thing outside this series: at 1296x972 with both flips enabled I get
no frames with the series (without flips it streams). libcamera picks
that mode with both flips for 720p here, as the sensor is mounted
upside down. I did not check this case without the series; linux-surface
carries a separate binned mode change for it (PR #2252).

The test scripts were written with help from an AI coding assistant; I
ran the tests on my own Surface Pro 8 and checked the results.

Tested-by: Leonid Shutov <leonid.shutov.main@gmail.com> # Surface Pro 8 (IPU6)
