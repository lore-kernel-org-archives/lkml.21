Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796840291;
	b=sYCNgXVQhO/7FQ2vjUiWTbDjtZvQHxKYEg00ELlYaZZv/rzgqMwshlt+Wa/HDryWorI6
	 eoP9D4/na/+HLQ500A2yiqyvFX76Biqjlmwn2wRlnRwKeV1zf3YX4nIVvn3gwile1L3U2
	 IEJW2Ff012/M8Q9CKGAB0WP0UbDO7F0g/gKVVbZ89rapVrRIgHtQcGS021v5wAtbe6MNp
	 gr1IforDY01Fj02lPAefGLOBnf58u2LW0gC12M7a6hYVEt1Co6iBshSfvZuTL7ZKbgcvu
	 KmVb7VXdfKR6uTCN1iTcxbmQSKzXBaX29el7YVSCWXPSVc7/j1vsP7EMJPy3MWOUNOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840291;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Cc;
	bh=ACYmiYPk9KA8qAKG4U0x9oJPCV7DGbMvYr3yvMxiya8=;
	b=r0SIvCBfDNas9+egazw8MFHfgNCYBLbAaZkRY2OUYO72Xp0wZ+gPBiZ0x17p5RITyufT
	 jkNHYA1ylIu/diw/V+g30sJz6Qd80OTzUlf0PAKIS+ZrAB/rpjUn7o4HjQzXFT0u3DPmW
	 DB6CZef6UNSSY4YLQgsbMqqiVf+s5Ff4++L135nZfVFJ6LyFi8NyA2HqsaYNTelWWLHTC
	 CqNJ7eEXzX63Sl6D/T+GrfMrIravROc0pZsVdhaXoq3ZQbjIPzyHHQdNzpxcMCMZGMU1j
	 LIniSF3k9jjpgbZNeT/UVhkWkCp6fxLJwKjbq3+d63G5y25QzQbgOTVg+3JUA+d5c/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ps5hl0cm;
	arc=none smtp.remote-ip=74.125.227.128
Received: from mail-pj2-f0.google.com (mail-pj2-f0.google.com [74.125.227.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FE34606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 18:18:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FE34606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ps5hl0cm
Received: by mail-pj2-f0.google.com with SMTP id 98e67ed59e1d1-3b094d5f1b4so257137a91.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 10:18:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796840290; x=1797445090; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ACYmiYPk9KA8qAKG4U0x9oJPCV7DGbMvYr3yvMxiya8=;
        b=Ps5hl0cmWWrZaYLLl5fJIf8TOg4cEVy1sPKmgKTXuzgTHXhZsC8djSJ9YC/O4iVeZA
         DtaZX32gqNwQgHSH/0nmeTvvKdEW7pMUmTapdOgYpe4veXIn6SEAWz6A7/xhm+rfOMZg
         z4IbRVA/eDt8sN1hhvKZKAXe2LJPzYfKVX0WxLQtc5+qy9fF9m058zFc6zOiUltCxiQK
         pz0RhhjV8lpYu3G9E25sCN/Bj8reYtVPBQjExO5/j5+xczSGuPlxX7OmG7XUPoxPF4di
         FKqyrzcXqJlUdxuSCbwO40ZqWmQnjpHoBpIk413JaO7NMqGhngYntqd2dzrX8IOBBTV6
         jMYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796840290; x=1797445090;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:subject:date:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ACYmiYPk9KA8qAKG4U0x9oJPCV7DGbMvYr3yvMxiya8=;
        b=SjRu6/hW6lGd5jdEKVsojgzPk3+yNNBbVvPUoSFtPIFoyOe0txjOPF4gSujUMoADTx
         JD+7rNRFEI3L/kfmcGeZIj6W9bYBc/6+gMu/NKioY+UdOw/nOKQhMZEpHIHfk1wbWROi
         STjzmecay1do2U+VKMZwpVi2QiX3xq14/NTxfj/XlppzuqOOLoSlf+xaA7ry95HVLIvY
         g0/fyyv11Ri3cQHweonURScImohm5jon88yN70QO9Sy8AFCSRZ5h0wXx6krMqRPRLs5k
         K5HwF5qTwPPxaM26YH2S5NJTPWSjqTlxKsIwyi9aGcVMefjIs53O83TQSF/MYuasynQ+
         cVlw==
X-Forwarded-Encrypted: i=1; AL+hErGzm2Scp4F9h72nNl/GymLFwkxgKWt+TQ3LRAe4a8qKyAufoAbFxyD4rXPFUiBk0LglYceZPoJAe6YbJus=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRHpy7dOjXZ7kUVJYFk4hKOlqva0YGYte/HnVZACUl5mPUW4y4
	OIqVu5ABoHCvgxVCzTLfBlbL7ZkGxTqt3DFd8vWrE+2UxUcBLbUkIaoQ1x1bw7rM1t8=
X-Gm-Gg: AZFdTZcmG5RCvvYbNnjUQFXtODkqGAWGBbgXriyc+AM76JLnwAcKH9H4wPqYIMpUORC
	Rm2nDsjh/5+dfe57E5QAYLhS9HBYceLTsboD10MxQZ/gm26dYtVStDPSFZnuLHJtJOe+24ISzDr
	0dFIurw+u7W5Gds9k7FOoTno6nmoqGkElcmfogki7+s5LIfx8/TNa1XlCisIb6lWwhOs+Xj0Q6+
	ZBbNB4fbHjSpJAgyNvnL0zm1CRWrzn3ctq6eBfTqNNjpkVm0zvY6iU9+8wGu001OWhTv8jLreIN
	lh5ICW6DL/m9cFj3D2qSRb2WEoA/gJeV+JQFaATvSIb7OiLjonKx4nm4DCoCShkvPofrN1jpHQw
	jzCP475bdS0uhyzVurPALbk1uJIuQjVShjGVOn7XXuiknT+RA7UNLpDORRlDqrTPxXGFtebFcOf
	vIU4LPTQn0Y53m4S27DjI2+sxhBXxSNLiEB6A+PQJIFFte92tjfryonwI2GQ2gdjm2zAUStzGs9
	t2sVxdtrOQ9mMGabdTsgJghp9cewJEYNVEs89Rtlx6EDdChJOgOuBlnJ1kmK4e3IhVPapHClk2S
	GbJ9vJM1rq4GRgRWd8mVk+mIH7QWLmMZttdkdxiAe5GvM+EBbW4mCEIvsPhvuxSoiw6UJ8wckjP
	bb/+ljrOZo38DbanFdK8iQW0e9xf6J7WDt0hTOenkHeLDrSWNyd5Tv0FQGtIbD8g=
X-Received: by 2002:a17:90b:4acb:b0:3b0:934c:5e41 with SMTP id 98e67ed59e1d1-3b86f311d49mr3743878a91.29.1796840289778;
        Wed, 09 Dec 2026 10:18:09 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b87314b0adsm1896857a91.2.2026.12.09.10.18.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:18:09 -0800 (PST)
From: Aveline Noir <jm5905938@gmail.com>
Date: Thu, 10 Dec 2026 04:54:09 +1100
Subject: [PATCH] hwmon: (coretemp) Add Panther Lake and Wildcat Lake to the
 docs
Message-ID: <e7026f4928d9f969d2d127bf08adf51f9cad971b.1796839950.git.jm5905938@gmail.com>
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
Content-Transfer-Encoding: 7bit
To: Guenter Roeck <linux@roeck-us.net>
Cc: Jonathan Corbet <corbet@lwn.net>,
    Shuah Khan <skhan@linuxfoundation.org>,
    Randy Dunlap <rdunlap@infradead.org>,
    linux-hwmon@vger.kernel.org,
    linux-doc@vger.kernel.org,
    linux-kernel@vger.kernel.org

Add Panther Lake and Wildcat Lake to the existing CPUID examples in the
coretemp documentation.

Signed-off-by: Aveline Noir <jm5905938@gmail.com>
---
 Documentation/hwmon/coretemp.rst | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/Documentation/hwmon/coretemp.rst b/Documentation/hwmon/coretemp.rst
index 0cd3438c00ee..ac7d37ac7828 100644
--- a/Documentation/hwmon/coretemp.rst
+++ b/Documentation/hwmon/coretemp.rst
@@ -16,7 +16,8 @@ Supported chips:
 			    - 0x4a (Merrifield Atom), 0x4c (Cherry Trail Atom),
 			    - 0x5a (Moorefield Atom), 0x5c (Apollo Lake Atom),
 			    - 0x7a (Gemini Lake Atom),
-			    - 0x96 (Elkhart Lake Atom), 0x9c (Jasper Lake Atom)
+			    - 0x96 (Elkhart Lake Atom), 0x9c (Jasper Lake Atom),
+			    - 0xcc (Panther Lake), 0xd5 (Wildcat Lake)
 
     Datasheet:
 

base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
-- 
2.56.1

