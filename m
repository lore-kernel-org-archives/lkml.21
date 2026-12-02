Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796214041;
	b=Bpn6z/EL2JS+udqr+kbXoTQVVdtkYZoh8JyTTmo4HGt2e5bou3yV9iPZWPqlIMGG+bDH
	 Rr9vL/+aMOUsCm20nBAMKQHnmFJmn6DmjtO/+D1F++Qrs6ZMPYgPB7Ka2WzzUETsKeGTy
	 nECtaNkjkdzy+9TnpwPeAdf6gaWqY5EWg4S3+icZvpAQhA3JLgY9IEls/G4nt56dE1tOC
	 FJTQUxihaOZJy2FkOBJascfVQiXKfy8RerP5+tiJFy+fUsBE8wpGvSOAx9iOE9Y1CbTnR
	 2jI3Ol4HmzBlTZW5hSZjx+bho+LKVUqg6YFAyf0e+TJxSmEr8n5v7U1SF0/CVbmVWOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796214041;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=J3PQ9DmGI31+jv2s89JvOTt8ShXocPDuPugixn0kSqk=;
	b=0dSyUQpf49O5JVIZGUjiA3k6alazMsWFUQ7UqBnbtPu9xB2NJHVK2b0+qxoGJ9/G03U+
	 T10uFvJW30HOPyrXinVvC04X5A8ihfl9cVy/NoKwnXsXmqdFKHcMGg9rG6OXzOODv9/bS
	 A87tKu4nNnyyGI7u3Fu815lc94+9x88MN4ck/vN8Q2cCMo4UgYT51jEL7htEXcs0ZelR0
	 mzgKqWbNdX27IxmNdILVgWt79aojlArlKbSqt5Jas//5YGuoyWmGfjQwpQBfDDm/GfsE0
	 QDEL+I/aZvWxPZQ0IsliHc2CX2urzkGxLT7A/aMfKnmvrNQnygYGckuap7Og9h9SBoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=JTOcsghl;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16D87606A330
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 12:20:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16D87606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=JTOcsghl
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso13166525e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 04:20:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796214039; x=1796818839; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=J3PQ9DmGI31+jv2s89JvOTt8ShXocPDuPugixn0kSqk=;
        b=JTOcsghlCKc6XW0xfdOu9PjzwdfItu1ruUC53oU2Tsaq52zjpCFLc/MZmlDv7HQ/LH
         JYWKFtm1FIsLrslVrPMJeZu/ihMn2jmq1kkTy4jVIiz0uzflUyFTAtGckfouVrLfcb+E
         fI3Zzf49051EQnZfPvcoSCOYdZdILRHw+pkVM9pvWJfxP6j0l5VwJ2yO/9robUv8P+aV
         LpCCYsj7kOhklowlWDDEIogURCk+PP6RLqi+xSriiZsGdTcDLOPRHzsad0819S8mfOy9
         j9d1Y1uuMDwjjzGQio2XjUSUPMp0rJLkZ0ZfhJ+y7lKBHlaX9NfaNygqMvIPeauq0Rl7
         lBMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796214039; x=1796818839;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=J3PQ9DmGI31+jv2s89JvOTt8ShXocPDuPugixn0kSqk=;
        b=V7bMZjNziSVBpGxqNnozDMSWM6YeByJOicasAct3lvlLHg77PGOh5epIVcusONlrom
         IwFQLy9BuC4GWW/GHbLBTEkdPvE265fU6liHuhDZ+NJ1J9iNSB7fCt0jH/TgsfIs3gUt
         6d+rv27Dv0UzRYDd8K0wa8BP0Ir0IWhvRyuoRlrqGrgxOd9JPdpu9TsHIwyLD63a+zUx
         4s9ZGzkQVyroE8x/wJUIu72192W+KceHsszKthkzoj7Hzcc473eqwlNsBUJfq1nPIjg+
         Z1HA5h7uMoYAtcL/kgVmplPX0szgPjXxEGibGjnURJxAtl8Qwou19KiB4a4wFwHsXcP9
         LPow==
X-Forwarded-Encrypted: i=1; AL+hErEzCMLtpRpfgOM7rvJPWjU0kETG3D5MI4+y30ZlNYdKLCeTYJluwmzu1ygu/kgdyxe7FToGqpyHLfkppec=@vger.kernel.org
X-Gm-Message-State: APuU4Z8+feXHRfurNY0oXsYtdHlk13CgWSie/HmQpd6y990I1j/JOZxg
	vkMateSaxYLko5Ck1HB6a3QoZUYWCNpWbX1iL+1YICuI8gv0MGUvfZONUAABL/k1OUs=
X-Gm-Gg: AZFdTZftdWS0HGXyLjT6RXukd9IQXcRbR5MOTCr/OVSKG3+2NGMFlr9nxgZQQu0iWvj
	s49YA86aIBmfMVF0dIofdlk41wQH38npoXcavvlRNxvYtrgQhyB1mNatYNpaWQkjpzK36VE3yrv
	okQFHCKbZhrgFolBC+sZYALL4yZJhTNCjnO7pK799iA0qpl860awUku6sC9B87xyHD9ci0Fmajm
	W6egiHBcqO7j+87Xh9HjJbH8tpRmXF+zEm2xa4wH2OmUGq5bt/CLEKt3TmCrqVzFXBW5LIMaQ7b
	+bzT9ULgW8S5Mro3y+3M1SeWUWP1T0C510g7VodCnC6mUUjBTPZ/jai13M30OXSqCalQekjgnJu
	m4rPkTOQZDyLkOASWR7OGv73QWttXC4yJfQbIazrNo4EP3xS1i39OEAPT7nZNcskMekQSxxW7fO
	j6Ivtimuha2dDLn9pYzJEShBgSUc0duxl1y7i9DlHf1dLfpRW/oJ15tltyukBVe5jpGS0riQp9n
	Umj6UA2Mq9S0MHM8Z00oWmPe/IyEsxP9Gi6TRyMjj9ShuLzZZ5872Fag+DMZfN0S8o8j7Yt8oJa
	R2UWEyThRQnEWkplv0vceggHPjrKq6In6Ey+kPJ1
X-Received: by 2002:a05:600c:5303:b0:4a2:1a:a11d with SMTP id 5b1f17b1804b1-4bb88785d24mr777009655e9.0.1796214039344;
        Wed, 02 Dec 2026 04:20:39 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b3a7sm1211916095e9.3.2026.12.02.04.20.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 04:20:38 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Subject: [PATCH 0/3] lib/digsig: fix some bugs in digsig
Date: Wed, 02 Dec 2026 15:20:27 +0300
Message-Id: <20261202-digsig_send-v1-0-2797f094dac3@pereq.eu>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/02MQQqDMBBFryKzbsAEWtGrFClJZozjIpWMiiDev
 YnduBl48/9/BwglJoGuOiDRxsLfmEE/KvCjjYEUY2YwtXnpfBRyEA4foYhK47Npnam9RgN5MSc
 aeL9s7/7PsrqJ/FIUpeGskHLJRj+W111WIjjPH7pKBaOSAAAA
X-Change-ID: 20261202-digsig_send-1d579b20c1d2
To: Andrew Morton <akpm@linux-foundation.org>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 Nicolai Stange <nicstange@gmail.com>, Mimi Zohar <zohar@us.ibm.com>, 
 Dmitry Kasatkin <dmitry.kasatkin@intel.com>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-kernel@vger.kernel.org, Dan Carpenter <dan@pereq.eu>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0

Pereq is doing formal verification work.  These are some bugs we found.

* Dereferencing an error pointer on the error path
* Not implementing the RFC correctly
* Allowing garbage bytes after a signature

Fixing the last two bugs is just about correctness and they don't
actually affect real life.

Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
Dan Carpenter (3):
      lib/digsig: Fix error pointer dereference in digsig_verify_rsa()
      lib/digsig: Reject a signature larger than the modulus
      lib/digsig: Reject garbage bytes after the signature

 lib/digsig.c | 11 +++++++++++
 1 file changed, 11 insertions(+)
---
base-commit: a9c48428cbd8d96b26f92631d0db6f8519c5fcc5
change-id: 20261202-digsig_send-1d579b20c1d2

Best regards,
--  
Dan Carpenter <dan@pereq.eu>

