Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797769639;
	b=2OoxEWZf9Xh1X8VQwfwFv7Di7Fb3VA2OYVrW/ZQYeAZxIiDqzdu4Bp6muLKbXOwRrU7+
	 kXumrBVuOTsvpvvMRTPaFZt+Fi+vtA1fq9X7/UHspJ86kyqTN7B/Qo8hB0GdkbrpzsTGZ
	 O4EZpTXd1XszUKWk3LSJuRd40JS8ck4fT9Wrs72ansKma9V4hzBgXj8pYdhYIDc7tunyc
	 VKUrqicKr3Y1818451pFHw8IV27eTGeZOCrpGMzf379QelL5u4kFq3cacIvQW4E2SOTkZ
	 IUyfGKe9qcueUape2nVmpCuLk9hExbMkz++MIThRbNNv+rvloec7tOt4kSQNWRTnEiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797769639;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8Wd1oHjreUy4ysXjYh7aK65UTCmkpoCwstKt13MGqHg=;
	b=dkl3elDgC/FBHsrg/dLd9saLR1DfBISC9LkQ64H65xjtMwUDqDE2YoE/c84T6bkJFz9X
	 LmKTi7MCgO2Og9DejUtfZjHC4N72RESZN7gPBLffqHJDAKsvAuyHokTvFd59j1bHz26jd
	 fW40OYHLwGYfUxMToS+4yUMQcSfvOWrfzMtVBOAUJozYGZT6gtQ/rervW8fT2a3ZiBI/P
	 sqer3JZqrv3UxcCRoHaBx3xSq251K9zlocMCQ0vbsH85L5bzIxBkbif0yIWv3cK6+jk8t
	 E81KmYTjMYS/iW2yVZwJllIqWpg3QrHVxGM/zJ0EcnReXxUqx+Ve/Q2IDDw8Kfzh16Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meshstor.io;
	spf=pass smtp.mailfrom=meshstor.io;
	dkim=pass header.d=meshstor.io header.i=@meshstor.io header.a=rsa-sha256 header.s=google header.b=XjlkaNOC;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E5E2606A325
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 12:27:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E5E2606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meshstor.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meshstor.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meshstor.io header.i=@meshstor.io header.a=rsa-sha256 header.s=google header.b=XjlkaNOC
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so26004625e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 04:27:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=meshstor.io; s=google; t=1797769638; x=1798374438; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8Wd1oHjreUy4ysXjYh7aK65UTCmkpoCwstKt13MGqHg=;
        b=XjlkaNOCUVw1kPGoDEHRRB+kQklUCQG8es1CHEi1Aijaf8hzAevYfkucaOCDVuq+dQ
         lHw3V/VTeGYycJsioXGP5jTab2ZohtOfeHPk7cHN4bM5dqxLgOhotjBnkukJs9eXPuYp
         e4bs8OCJtvgBD8JJZ2i0Mn1upR6jfwCyr2B74qfNU1o5JoK7/WUX/BmLqTsqfmk+0F/J
         1HmZfay9EMSYSkvHW1JEX+2jYNSh/G+U/8OkY/yIHmIH0gpchvletCrkeGd7iHzy+++F
         kkBRdM/FY6omdYT35o8HakND82C6+qHRk90G/kymnPfjO/2lhXw5QeIJUePXuTRxBDhH
         Gl1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797769638; x=1798374438;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8Wd1oHjreUy4ysXjYh7aK65UTCmkpoCwstKt13MGqHg=;
        b=EcwhRau/oGmXcfI4wG5EvRCjh/0tsnS2cK8gTqD3oKCk5pS4CILTOmT1R8s6VEkiht
         mU116mO/7qmrq3DWT1EjB5V6pxbYoDb0glbu5/2wvHfY6gmfoKYAb7OrDm3SiF1cvim5
         dkBG4wLAQ5X/IZC7lF4v7cAZkjTRwZL0toxg7f7D6vtixUaoc6sbQ53Tkrug4090IjlP
         rUgTtPwTQ56EL5z3dJkS6LToWDl80ETJWUwscHtxHZAv6928yx2OYcgRZ+2A8R4pIT7L
         r2xJw9AUN+UIhYyh8oftkvlTJz5ODiB3LQFIEVESzJ3MzqlEo6fA9dAWBIDCrdE8v7Ob
         PYHg==
X-Forwarded-Encrypted: i=1; AL+hErEyZ8kgdJp/tVzXjCgJQtjJjQKkmeMBP9dM2rYQUWG2KppSUbS2C8BGQwzo+LpD+UvOA9dq6O4i3R0pjws=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfgtsJbaCqpPvz955IUGJYgAyaewmjqitHhloUnyO9kh9PEGpX
	Bys+/jnWoaEfOOX3vlJfADwnRvViA1+Hmh9sIZDcSvFSFI7Luf7HT+TxWH8Pcps3tZbN3/0cktx
	B9Fs=
X-Gm-Gg: AZFdTZd1VgtooV/wmecr8f6kFeiLf0P7nhIluIGI+zxw5W85cE53VK0phcVPAAINnL0
	mqi+DeIPybWGgfiRdf5zxbRA0HS9Kf47iYDEnzrrfNCqczO6FFlnbNaFwGbzIXGZkhoGwxX+q1T
	ISY7aFBlCCfirs4tWzu5WRaEEIDL3+Uw97fkFKXtqPFPLM/+YDq08U9VDiEoNGnK3GQQofnlbnF
	F/9z3B7nFdb9PjGA6+DRA2JnsjrdLnTq9DZYKsaYdtwq1ETDAjZv7OVBLgKKPzp0G5VL3lwksVD
	Y+w3JZs4050BfWuLL62zh1hzjdpT4S1iwZS5DxipOBHlrM3oJnVzHE9cZsLIsyV9zzeBGU7q4qp
	6r59mb3yOkjekAYlHjjjXg7N3dY/acWL89Ygk1nyzGLbT/2cTgoGVD3+lvlMN9DVFsdUATrVGam
	RtH0+X/EDfIse7daBrEkw7hPVGA1ziujddDOFqZOS67qEwpXVeZUNRf3MqPZHjnatHjXg1l+u1O
	Qe1rw2FlPSoMwUo6MFKrXNNGOnot3/HMiOyvzIPrlGg4MWLO5b4pKVUDWKCCtoT+zH5tA+6TtUn
	1mJb8+al24nibjTEDCbQzuBqxWD7FxCdjXttAnQXYhnMljt/teUjX1MFUkkr
X-Received: by 2002:a05:600c:83c8:b0:4bc:2d6b:66d2 with SMTP id 5b1f17b1804b1-4bdb28a92d4mr71956435e9.11.1797769637664;
        Sun, 20 Dec 2026 04:27:17 -0800 (PST)
Received: from ai-pc ([85.94.190.204])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f95dcsm139018455e9.7.2026.12.20.04.27.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:27:17 -0800 (PST)
From: Mykola Marzhan <mykola@meshstor.io>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>
Cc: Li Nan <magiclinan@didiglobal.com>,
	Ni Xiao <nixiao@fygo.io>,
	Miroslav Cimerman <mc@raidlab.org>,
	linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] md/raid1,raid10: fix data mismatch after a bitmap write error
Date: Sun, 20 Dec 2026 13:27:00 +0100
Message-ID: <20261220122702.238346-1-mykola@meshstor.io>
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

If the bitmap write fails on one rdev and the power is lost before the
superblocks record that, the rdevs can differ after the restart without
a resync. Patch 2 has the details.

v1 merged the bitmaps of all rdevs on load. v2 uses the Blocked state
instead, as Yu Kuai suggested: the write waits until the superblocks are
updated. This also fixes md-llbitmap, which v1 did not. Unlike v1, it
does not help arrays whose bitmaps already differ on disk.

4k random writes on null_blk and on an Optane drive show no measurable
slowdown.

The patches and the tests were prepared with the help of an LLM. The
reproducer scripts are available on request.

v1: https://lore.kernel.org/linux-raid/20261213193139.515148-1-mykola@meshstor.io/

Mykola Marzhan (2):
  md/raid10: fix deadlock between resize and a failed write
  md/raid1,raid10: check for blocked rdevs after the bitmap flush

 drivers/md/raid1-10.c | 42 +++++++++++++++++++++++++++++++++++++-----
 drivers/md/raid1.c    | 31 +++++++++++++++++++++----------
 drivers/md/raid10.c   | 35 +++++++++++++++++++++++------------
 3 files changed, 81 insertions(+), 27 deletions(-)


base-commit: e6a5c9f5756f762a884d847f8a38ca8dd7ed7ab4
-- 
2.53.0

