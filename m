Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797509774;
	b=IKbI4LipXrbEvIlMjjVvi9/2fX5U9qK81QlgK1osTGkDjGKNRJMEenzBde5K4fZ4WkXj
	 1QDe9NizwUre83plUNq+1Mle6wFWU7Oufh63c0qU4j7BnMB0cE4y4LX3LZf4pfgMjBzVP
	 sV6OB/0R02mw7Fu5yKWfMAQqs1aeEWqRzZ9/53z+Qg/CyZGC5XTidLrJy3zIZY+o40j6z
	 iI3Xrn7urkWnrIvY0cjf6LZAIkriXSy/7qkwoU1xFfR6of5p+8k0oGLzzzjftkLiFEOVz
	 u5t256lHziYhiScNbLo+QgnmUwwy1Z73N39Ff2bPPOGKzxMDl8QAINE0/p5VZ63G4tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797509774;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=pkUOtE27FargGrEjHiAr4UrAQLemcAxm7+yHcgkg0Fw=;
	b=LrLw+z5Ohd0hitAMJJcgmiNJd2+IzF4shJarTNxxZwf9/BfMHseEndPFS1FIvZWU4b2c
	 m3OPhtRKAA5xNoJUM7Pe3j9y3YSlBYfGhNYT5prZRBDA9ymsG0mIRaS0I8qT99ddztfIz
	 OFQpLB2WuJMWAn3lPeyZwFzCcZ6bz3q2IvKc4MMT0zGrhOfG0msZHfZaKz1BUb4cBZhWk
	 l7lx0LvCrxsQGbtL6TJ64JkAcLvnRJLQxbNceE0Ym8AJdsqjVWq8i0KIlrocSY1vZqNnB
	 pfVIUzmmruslJmd2GK0COCUd+YarUFpbQdTX1v+8x+ZnhFJ+3nu++zcAckyxlh7AGng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=OVVMH2gR;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36257606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:16:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36257606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=OVVMH2gR
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-386d1859e1cso484867eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:16:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1797509772; x=1798114572; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pkUOtE27FargGrEjHiAr4UrAQLemcAxm7+yHcgkg0Fw=;
        b=OVVMH2gR18qw1P9wTX5ZSZIYEkvIwGL01HI1VjE0/+5a8l5gXM5LgUzr11q4cHMtuE
         FEaR+ZCEuHHbFYdDqyUHAyfNgPzaLxees3DuKVGFExb2F+gOt8Bl+L+5VSkfjS8GwonO
         v9M36WkUEZ1xCWufI0cYl/wE+OS4T02mEJdrw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797509772; x=1798114572;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pkUOtE27FargGrEjHiAr4UrAQLemcAxm7+yHcgkg0Fw=;
        b=b/Tb6fUXkt2EoA6+B3Xybh5tj7ghiNnzTJQ0rFXyypFmhek2nIKAMBYfLZkuhcIe4W
         c9xNhQ0q2YbbGVA853LfRKxY0n4oX2DlyPHoUidkJRYB8C0rvSD9VSh/1Q/vZlKO7pb0
         MSObuLusJ6IGgiPgM3VY6vg7eOvcGT5emf8tVsa+k9etEx5a44lX34U+hgdZ/a/cPN0a
         1kwQQyzECyffHUU9QwvrEW8DtmNs6lMZhCSDo/AeU7v+CLWyRK+i+7I7l/S3Mix5PPj1
         kv7zNLetaTH5CxOrYXLXhp3zTy4aSiaGB9K3BBNOvVOVcgj6kkdpPLHEnD/vtZfdsvTF
         xC1w==
X-Gm-Message-State: AB4q+uHRhapvxKDDZwg9BZvZaibnGCUL0Ixyl7Cfj6nuEDW5SKauIO9X
	8unt2JggIGK4J50TY57IRhPxUzTNkPvzXV41vkUy2LC7PRMSCGHuC7D12cOzDpQnhulVoij77Fv
	v3VUPSrE=
X-Gm-Gg: AZFdTZdxAqkXg+eHrkCE5h6UrC7qK3Kv/H7CsP2dOzJVX24c5XZHiJQLBidX+DO9vgb
	msg28VtJcksCh2MpuJO8OLIv2fGxZMCcOXsh46wnDQ7Pyoa4sQowvx2HV+Kw9rYPqirPYF5mu/4
	t4uIdZmgQrQ4D7H5kEPVLN7y1NVvaD04jZNGa+0gMKv7nMqU3YDAH+ktNWpklQDzciXhC88nd5A
	NYxZXxiDyEQ0kppxV61eeJZ+2/ADNMJHJx3DD2m7pijUaJxIthhjgGdb4+mB3XX5BQFrJVwNqq8
	5W/zCd3TEOSjuLs6rBiJ28zfp3c8vUVOrHKANkdMZVs3+9rrJMD2Tb0w2LAe/5IlRTbycT6sfjv
	s8+pk12Bn+B+yfKJ6HUKwtZpNgersuiAsSZZuPqZ0QnZoEeifwCTTdItbnjbyj4ofEbcfGNzfEj
	xKSeXBv/M+eiQYoDJGOpR2iEKmO8Wb6oGRsUs4wsxjY4LOqv1rNIHpdueVNHSoCgJ8gJ+moMGb1
	y4Ft2sT2RTpPcbTIc6twsPBBdUFAqrMkvNyc3Ql9BK4v3f1ZV5H9PMTSDTdcz46uI0ib0B27inQ
	GC5iP+ZH/42QoY1JS94SFfJDbUEF0f85tSmOFJF5RjGdQl0SVvbkVjjwp7ZyNnrw2bthfVqDRYp
	kvZVP2LHDoO2LJn1HyZTcYwUPqZDzslIDPOYW
X-Received: by 2002:a05:7301:4185:b0:383:9f52:e54d with SMTP id 5a478bee46e88-38a725f283cmr2009641eec.8.1797509772093;
        Thu, 17 Dec 2026 04:16:12 -0800 (PST)
Received: from shiro (p1780023-ipxg00e01sizuokaden.shizuoka.ocn.ne.jp. [153.207.120.23])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38a619ea61esm12185083eec.2.2026.12.17.04.16.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:16:11 -0800 (PST)
From: Daniel Palmer <daniel@0x0f.com>
To: w@1wt.eu,
	linux@weissschuh.net
Cc: linux-kernel@vger.kernel.org,
	Daniel Palmer <daniel@0x0f.com>
Subject: [PATCH v5 0/2] Add fallocate()
Date: Thu, 17 Dec 2026 21:15:53 +0900
Message-ID: <20261217121555.4185061-1-daniel@0x0f.com>
X-Mailer: git-send-email 2.55.0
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

Add fallocate().

Changes since v4:

- Originally I was using statfs() and that is a whole can-o-worms
  on its own so this version doesn't use statfs(). The test should
  be safe even if the filesystem is not tmpfs because we don't attempt
  to allocate when checking the argument passing.

- The syscall wrapper uses __NOLIBC_BITS_PER_SYSCALL_ARG to work
  out if the argument split is needed.

Daniel Palmer (2):
  tools/nolibc: fcntl: Add fallocate()
  selftests/nolibc: Add a basic test for fallocate()

 tools/include/nolibc/fcntl.h                 | 24 ++++++++
 tools/testing/selftests/nolibc/nolibc-test.c | 61 ++++++++++++++++++++
 2 files changed, 85 insertions(+)

-- 
2.55.0

