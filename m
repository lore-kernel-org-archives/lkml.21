Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797093097;
	b=mU/Hcv4ZrM7deVc7WXothsKMdSeaWkMgzxOb3tkj2AKGNxKAWPPCF0gFyxoeP3VmOtSP
	 81wBJVVxBsC4i1PYkg6sn9kcsl8qf9ZaJ6Slyk9SfeyZbagIXAQlAYUoNvP9Kia6k3SPm
	 /J+iVnN12yRN1SclLqBqX46tRRmcx0wzFiOvouwxbR8PYxJQ1JXgkXXviWnoSOc24t08D
	 ljyjhHMHVleVeATU/NJ/C48rg1RYVNjSmeCUyi2Jx+O9taROX8WlAJxXLbQXzTYnZdxUB
	 ArsMROO4Syx6Q9ZcN37/CJczmTXeWK39QQMh1bEKD90eC77fqGP2uUkjG9kgnHgX9yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797093097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hoiSdUWgLVAEYPFDXdZDJfo41ccAbEPVHCesQNJ0iBg=;
	b=DMVIt48fBPXjtB0SnEoHbU4TLwYjyOxEc3gdfkjCj6eVddBD3i2XHvfg0jlFbsTO8CV7
	 5fvQm1Wg8UEpptsVWtNa4LfGIomsoUj+qdJUqV84U5nrhjKwsRELQQuVWpza2dAvJVfip
	 rKx7Pg6FJltAZkLW4AhBXgLmlhU12O3/hkmETFRSPijl5iGQVD+KGhJlvHzmyePsZj2mS
	 4xlsMBeZ0lceUCHnMKGJhYs7rt3qWP1yMQUcZpr1/Ie+A1ElUTUmruw63QE4QZJKjSpye
	 VY97rPfFQoyEd2uH5NMXDJ90SnXCEcbvUmMYk0KlzPZwSjOMG41zip5FhB20Nc2Ocrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l9w3s7mv;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85B63606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 16:31:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85B63606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l9w3s7mv
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-3875618ad88so137939eec.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 08:31:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797093096; x=1797697896; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hoiSdUWgLVAEYPFDXdZDJfo41ccAbEPVHCesQNJ0iBg=;
        b=l9w3s7mvF1Vm7Yh0tGHgBJQA9EHhAYrXXP1B/QONh9H8UgnCfJ5aw/uhGRTsjoR6mW
         N1/BtGq6fj+huYelLVzS04xiF3OMnYcIK9dX9z1FrCBMeT41RAPBQ9OoEdn1VuMIRgoA
         8LxARIpjsOSAnIKAbTz137nXKlfMqIY+jqaysBbQv9ZZueqauFDtzjEJfuwaHFlZIAEU
         Z0i9TC9MxlsjhGUnDxHfw0BGwLXPRcOM7z3go3uJfu/8NB0gc3SJPgduSYV2LjLMuESL
         3E/mjJ39T9CvjUB5WV7a+t6LEZ1BceFbYYKrDOTd3SHCKyu1S796dq7TJG4SaNN2wH++
         QeYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797093096; x=1797697896;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hoiSdUWgLVAEYPFDXdZDJfo41ccAbEPVHCesQNJ0iBg=;
        b=J6x5KSOGYxeThxnS/rYreExQAWHeYkiEqK7OqsVerLt3rdPtwNRRophb8OxOMHSBAY
         B53+tV6VkeTxZ0je48FRH+Z9/nswz3O0nIOrL6zZpf6mA9+1po5wg4GP7NZFV0Ee/ukA
         KqY5NPb7cN7ENd4vESnJ1NBGhSYYBImxgyE9WpFs15BHf0oGFAbI6tMk3yYl9EFvn5yx
         ogv5sj5OqVS6BrTyz29SzDr3yj8OqGWBmmSEg/btgbIyp/aC8eoe5DuDkVU5CFsQOrE0
         5y5YxMGhpGGnBEkhSLgfe540qabrZXV25UIJVQchiNP2P36Tm4DE0MbO9OII2I+IXi/Q
         faaQ==
X-Forwarded-Encrypted: i=1; AL+hErGzIM8wYvxiWQ4JlQR0wjMeJO2Jo9FZFlqe84liNAknhj/V/rUYBVgoiBnWP2aAwz9/t3dSVqrS1MHYTQE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHi3OE1mTswDzFwwvOG5iSLasAweChhXD/f09wzaONewb2s5xHk
	O+mrp3dqt+VJU7uRamwH3Mkbhy5DVCBLZ1tTLfVJLibo9GF6gCuVrlTm
X-Gm-Gg: AZFdTZemJ56R5FgKp8Y9SLkuJbdLnNmZlc8XhGMcWxi0ekYo1zaa7QG8po2nJFN+yeS
	6F/Qyde35KIaghbmk5MB9L7nm721dSnTEdNvi/Z3bzVN8Hmd8EtEhfxQ3/VNl/nStOv8LPV8bLb
	t3CeZIjKcuoGnpO4MVpUeGnWKeakO2YZI35jPV0e3kI56rIhFE4j/dRhL3FGqzMc5h9KJlY4U+S
	i9kpj65FlggH/u06DyximblbvNUHfLT6wa4v0IsnCb05LMEzqwEZuYkZ09pCogXIKO6UJyrpmdC
	1P8kUYcWKo3W8lZfwPxERRV0kgH5oh8PCtcOZyqu7hB1NF2dzFcuSiRQi+rCwNMrrfZPrZJv9UM
	8M9gHYQHxo3ZrxMoLGC4PUpleiUXGm0v1dBJWIRJDGsmdokX/LoMCpA3RvNdU7HDrgY0Rl0kkxB
	/COPe6+7wJdmuH6WYvR+N7hGlXJK25w/7P+HaO29PUGLhHxHyuzfIAEAU3sPxkKb8LorByKl/Bz
	9nVur56Uj0md3DTqCaojXC4XrpOVD1Gmd2ZQm2AeGkkQUpG5R3bvsQ63i/OmQkNAbRyKIIZEdsm
	Sv8ponv9IiZK+pUr/PZQwARkq8fhLT1rmS0vfPBHiu2Zjwv8RnXZ+JG/mCaFevpAxvvaGGfaB0+
	RAD+NQoFmGveUxEJzihaCueOReXabFza3RRxbQ8WTcVOtSrrb8Y2luwA8P3XYHhmQfqG3bq+Bf6
	cBBTQMV3w=
X-Received: by 2002:a05:693c:a7d6:10b0:38a:3c9:cd18 with SMTP id 5a478bee46e88-38a03c9d106mr448199eec.1.1797093096401;
        Sat, 12 Dec 2026 08:31:36 -0800 (PST)
Received: from localhost.localdomain ([2409:40c4:28:50e6:2c29:34:4d10:561f])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f7d6sm8558267eec.5.2026.12.12.08.31.32
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 08:31:36 -0800 (PST)
From: Ayush Kumar <ayushkumar2.0ds@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ayush Kumar <ayushkumar2.0ds@gmail.com>
Subject: [PATCH v2 0/2] iio: temperature: fix out-of-bounds reads of sampling_frequency
Date: Sat, 12 Dec 2026 22:00:48 +0530
Message-ID: <20261212163050.98529-1-ayushkumar2.0ds@gmail.com>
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

tmp006 and tmp007 index their sampling frequency tables with a rate
field read from the chip, without checking it against the table. A
chip left at a rate the table does not describe, for example by
firmware before the driver probed, makes a read of sampling_frequency
return memory past the end of the table. Each patch returns -EINVAL for
such a rate.

Found by a test harness that runs each driver's unmodified source
against simulated chips with random register contents, with UBSAN
enabled. Tested on Linux 6.8 with each driver bound to a simulated
chip, with and without its fix: without it UBSAN reports the index out
of range, with it the file fails with -EINVAL and UBSAN is quiet. Not
tested on hardware.

The patches, and the harness that found the bugs, were written with
the help of an AI coding assistant (Claude).

Changes in v2:
- Moved the notes on how the bugs were found and tested out of the
  commit messages, into this letter (Andy, Jonathan).

v1: https://lore.kernel.org/all/20261211202328.70660-1-ayushkumar2.0ds@gmail.com/

Ayush Kumar (2):
  iio: temperature: tmp006: fix out-of-bounds read of sampling_frequency
  iio: temperature: tmp007: fix out-of-bounds read of sampling_frequency

 drivers/iio/temperature/tmp006.c | 2 ++
 drivers/iio/temperature/tmp007.c | 2 ++
 2 files changed, 4 insertions(+)

-- 
2.55.0

