Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758586;
	b=FeIKGDbQw0Rdw9XlCI8VxGyX5wT1m3U9oG+BCakVKTuv+VGGL4KfHAYQESmQEum/N2av
	 n5J/G8SlufryHETpfT+lJKHmlj4O037D4isn0mfA80s+Yy1/XTKt8Est9WVeTZR7ZBbGa
	 0UmJVQ6rNAI7qAuk/EYSOZEy4oZmORzpMPoGuqOaAOAjjoGOfITZ+YRR/47nJ2JtTiDXw
	 PqumkGIt+1ZU+OMfO8Ti+DD/hrTg+99gqwWnag+loswUYdDYFHWawuMZpzvAa9A5Dpv7B
	 Y/tbL/oeQvGWDMVWKAkBxl6PZ3OYc64OfSkB8qAm5eMK/80WJeVSZBVizuNT4YDzgug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758586;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=V+Wdgl3fm7sF3Vj67+Htd+OPK2i1+DJrtewqbVc9/MM=;
	b=E35fyM5K6f+UWh0YXIrnbWUK7J7JGHk+3G/WlfC5ET/wfrm/7lXR0WyQLmjPerRoUSJd
	 oiYmYk5bLOK55l+lT4DqBEOf7i5llgO5H3HAAxTGf7Q3TwkxJR/YU8CyyikSEJAqDNkbG
	 K55yWqlyHNBKNkYyDjpMGAltgnnAAyybE2GYehZIfEfyhVxL8Jjjd8g0h9frePjJYMGdj
	 d29nQGDO464Y2TsMOM6GV3Y3IasZv2uSkW3wnmdoEmBQXXaZynRxQ4PsjKWwcZ+jFkmY5
	 bDyQIA3WAZEU79IqPr2J0i7UgAYrw1zu7ub1BHIjQ29QU0chWkK9KrnLOxdThC+a2Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JNHIVePQ;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDC30606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 19:36:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDC30606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JNHIVePQ
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1a3c08d6928so202584c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:36:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796758585; x=1797363385; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V+Wdgl3fm7sF3Vj67+Htd+OPK2i1+DJrtewqbVc9/MM=;
        b=JNHIVePQ5gRm3oWAYfALezA+g2sGXIPZ/JfNFxQqlGrwMG15pCA/bdGrj6PH9m3aeV
         PBedED5cD1od3dPz3qLxTkje8ckkstfJgEf6c3ADAY/JT4HhzAy1PaQ1H7yN8nFEO3K2
         /Ieblqod0a6Aqs4DZXwGIfXhx1dnYARZZZX23maWqAlkU+q7Xt6AcwUdZrwPcksosuuG
         SZ4AA2++slwTdDrNEHdbCXtWE8U/UIZUB+BLWvnV5d/CP4nF4GjqTEUixAKf55Sgo9l2
         01HmTaYqU7hx3fYYDiMoqywcYdkRTlRgexvnUaMXmvkikKzdqyZJL+Wt57bwS0m+SNzw
         Navg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796758585; x=1797363385;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V+Wdgl3fm7sF3Vj67+Htd+OPK2i1+DJrtewqbVc9/MM=;
        b=SSnQH/vkBr24+rtUrDNhMZnDHorggfi+Yn2m05jhiF80osD0qnxWfn630aJ+qw8OEn
         ceQCGSZRlXNEwS2q0R2R9WN4yckaKZ7Ioqy6MMT1KFZJduffq0D562C+5no3kyN8eJxu
         XFIWvW2L5ygwyasWJ+kfbjU8T+Xwergf455DDEq9PqUyLDDqkGO7H2gJquzLEEL2FlnT
         2t3ZTESf4guFhpMJ3iOUiwqaIqI6pWW1D0vX+BWFrQqA11tcnTYj9iP41QQ23FBZYO/j
         1AkoWwUmmIo9Agj+krl1HFifbE1K8HKW9i8a4w3ds88vBiqsHH4npCb0S8w3rwqBNRcl
         C5kQ==
X-Forwarded-Encrypted: i=1; AL+hErGnHp5KRk8l0FOuNGFG6MeLtOpmWhK5sjKIyijmEXOpHD7UX67aP2gMdd3/bt137gKjoOAbt8mWtjLH4Xc=@vger.kernel.org
X-Gm-Message-State: APuU4Z94jTBYeLQvsvGtffJuBVIgAXO5A13bmEwpUgv+j6X8MG5tj2Bi
	Ws+taJZWTqCxilZFZjkfIAMcQ69QT0smb8nQASaAOJ6QXc1rlf/y6oDCKEw2/w==
X-Gm-Gg: AZFdTZebxxAzIQs38CCXxvpIv1Q13T9IEZ4pbDw6U+rixYMIHUZxRCX1GfkX9uNeAHm
	H6TXj4pu0QUZY/G6ZzC/GHVPq82pRBJXzMn4Doah8zdEedhAaqAll29QmAb3FrLNDUtVOANcR+m
	MuWiiMeTfvR3fMdEetKfHEGetltM8B7MtXVlB26m/yYUr4f7H+IR4ZUEBa4hx5shruGsUJtLewS
	7K3nu68pG56deRDf0AOZJE9lFikRkd0XC2qQr74VoSvGiGVVeFFGD0JYOIaJZAzbe32inYLDf7D
	gz7huOk6faf+OnE5VySIL/CZXTcIS4w8i7kxxKK1fCIMK2UIDldx5l9eTXLmc+jK4Ig94Z8tglM
	Kl0RPsncZGYqUl/Ygw+P7AttYC0mVRksBWJkCzM6A/xsEqxw174qKznFl86vg46r53G4IWYv5+g
	iJf0zkpyWC5KbDfpLVgU6jSBQT1uay+raVkOGg3yFf67YQY+aQxflWUqEb4Z3KYiAgr7Y2zGQ47
	eT6y2CVrca3Hyq74rZSYnR1T66fZEMxLbLziO0pWaL4HqLKKteJgVskdU73mfBSUaJw8QENAsqa
	8cavdQFMsGKyd7IRZpJMK+4hXSZUeZtadhcMpziJ
X-Received: by 2002:a05:7022:ed0e:b0:1b5:d171:ef99 with SMTP id a92af1059eb24-1b5fe84a2c6mr140501c88.27.1796758584641;
        Tue, 08 Dec 2026 11:36:24 -0800 (PST)
Received: from evangelion-g ([2a09:bac1:36e0:58c0::2a8:1d])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6ad149sm493953c88.14.2026.12.08.11.36.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:36:23 -0800 (PST)
From: Ayush Yaduvanshi <ayush37735@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Michal Pecio <michal.pecio@gmail.com>,
	Thomas Winischhofer <thomas@winischhofer.net>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+3bc656a9271e7c8a5c6b@syzkaller.appspotmail.com,
	Ayush Yaduvanshi <ayush37735@gmail.com>
Subject: [PATCH v4 0/2] USB: sisusbvga: avoid prolonged initialization on failure
Date: Wed,  9 Dec 2026 01:05:47 +0530
Message-ID: <20261208193549.463204-1-ayush37735@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208165550.446651-1-ayush37735@gmail.com>
References: <20261208165550.446651-1-ayush37735@gmail.com>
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

The USB core holds minor_rwsem while invoking a USB character device's
open callback. When early graphics-device initialization fails on an
unresponsive device, retrying initialization in sisusb_open() and
continuing through every step in sisusb_do_init_gfxdevice() causes
prolonged synchronous USB transfers and timeouts while holding
minor_rwsem.

Split the fix into two patches:
  1. Stop sisusb_do_init_gfxdevice() immediately after the first failed
     USB request.
  2. Fail sisusb_probe() if early graphics-device initialization fails
     and remove the initialization retry from sisusb_open().

Changes in v4:
  - Reject unsupported non-USB 2.0/SuperSpeed hubs early in sisusb_probe().
  - Register the character device after sisusb_init_gfxdevice() succeeds
    to avoid racing with concurrent open() calls.
  - Kill in-flight URBs before freeing resources if early initialization
    fails.
  - Add Fixes tag to patch 2.

Changes in v3:
  - Split the single v2 patch into a 2-patch series per Greg KH's review.
  - Moved version history out of the commit message body and into the
    cover letter.

Changes in v2:
  - Also stop sisusb_do_init_gfxdevice() after the first failed request.
  - Verified with syzbot against the reported reproducer.

Ayush Yaduvanshi (2):
  USB: sisusbvga: stop initialization after first failed request
  USB: sisusbvga: fail probe on early init error and drop open retry

 drivers/usb/misc/sisusbvga/sisusbvga.c | 195 +++++++++++++++----------
 1 file changed, 119 insertions(+), 76 deletions(-)

-- 
2.53.0

