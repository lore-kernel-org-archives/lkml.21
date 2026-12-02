Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796251482;
	b=NPSYCx8HN3+4bwfcVQ2hskuGXXZuuE0s/CzeywfdbBvSEVXQcdeZQoX3pRmwooUH8hEK
	 Aiv7PGKQbzKKziwQhBPXOShz2JCFsaFgGspoX1O7opfoIfmSrrLDy7HK+TcpwatG+KMyM
	 tfvTJF1CJcWGz3g2eNAHK0puvFbDAjoITapWP0mfDdf79yesjooFZRAsIm4pKQLO687E1
	 TeOEcYOqdH40WSp5xkEtsZM8U/TH7MbSP1kzUccdvfkqpRSdmmBjSneqU8rlpwRcP+9or
	 fhv5CXNtF+jxqlAIAhEFrvnnd+Z85re87FAEVlyzwkncExtLI4SH8VXUO8TgAx6wYoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796251482;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=aXUc3QrEgrFbO6wWchbSEqP+lx3zrfrfjwxOG7P5aFQ=;
	b=gh/Zvq5LriWhgELSDynQG/QypRIrzEcx2zVFQpXe7ujsb9bbymQorPBbDeavmDdn8BN6
	 Q2r7zXkpbl0RbQycysh/sEjC8sPBShBS+PHN2mmGXvwuabYN2YvjSTNUqIbGUouMGhV2w
	 UusvccO7/rNGFk+GpDxmIYO9dPtvP5cd8hiaQxC6JSLbMMCvV9RCRbvBK1QgSOFabtjvx
	 kWYOmgi+7/MTfUkkpTXSjX0s9PpiQPQi5BVD9OO6vjN7pdFxoqzFfjTGBu3uWk2er6/lZ
	 GUsOUCeIM4oQZP1LQwiipc26oCzPLbfwv7Yp1rQhb6ix32WPS7S+mAb3xh5VcAf40Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=c8hOWJRk;
	arc=none smtp.remote-ip=74.125.224.130
Received: from mail-yx2-f2.google.com (mail-yx2-f2.google.com [74.125.224.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77029606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 22:44:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77029606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=c8hOWJRk
Received: by mail-yx2-f2.google.com with SMTP id 956f58d0204a3-67ec6215f4bso316706d50.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 14:44:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796251481; x=1796856281; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=aXUc3QrEgrFbO6wWchbSEqP+lx3zrfrfjwxOG7P5aFQ=;
        b=c8hOWJRkRIyE/o03aj+QsmmDwFGPbKMcNJpKIVMseE6Z9HJ3icIXYUpigZwlBvxfg1
         9axXKRSz7WUfBNYZfIJZyzS9JcBkYkwvoaonqGzN070FCe+2rLHurpw9xrwfHAqbQSB5
         hJGx5qHqk1B/hao1GyOZ0TADNAp2pZZ6IjMFI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796251481; x=1796856281;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=aXUc3QrEgrFbO6wWchbSEqP+lx3zrfrfjwxOG7P5aFQ=;
        b=opMXCTCOpYm/H7G3nuSlJWxuKQV0PFM0c0XWDHrOX2SPWE3HUGCFqvRtLuBqkZ4LtI
         bewOf5kIvCeEGlIO07RV7vZGuf23BoZ/emH+WmnCNLc7EAfeQvIewfqYJBjKfq3pxXsY
         xDk2pOv0H+r7UHxltrGAgqg66UWqin3voMHCRRBYgSrvBLaH+qU2KI04LjH/g0zBXqRu
         ch+Vi4A6J0xzsYchyar4E8c6xDAfdvvyQDfysndSxZ1S7DioeEjPHlX8S9eXFHTSrIe8
         zHR47E81IJNJUAKOXFMQc7WXvfOEWT3odfv2YNLoWm50PCNz5fwbaDrB+Xtivu0CWquz
         7W7Q==
X-Forwarded-Encrypted: i=1; AL+hErF16JWF9l+bN7PjCC7XjYh2ro73n11GrneSmwT6y9gZr5eef3LRPd8BH75VQSgcnE2p+gQRJRHxoTvDIBY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8THBfdDFHDUQf7wb04Xcwq/V3HczvZX3or5R+Gg2s5z+lkW3wO
	2v92DZce/etGqgzvxHZ3U7ANzYiTLQ0K9hrroX7Ndsoj272stqYtYTF00RdH6/RfUv4=
X-Gm-Gg: AZFdTZdLsnVE3cTfCJoMOFN87RTcDJ2Ms/smflzvmNXzvkPJ6BsCLuCmEmnclSA/VrM
	6TScZA2wNZ5DGBUUrdYOfPS8e8l2G+/YMVUFflnrZ4YRHTg5jAxuPY5rZGiH7oAfgVxKGGWE0pw
	dLadYl8F867U4r4hxwRr9UyEUBcCT5OvzC88ied0gkvZYINw4DjWlyoqzV+4xSXsaDdrkfCheGZ
	AjAq1NPY5HBW+wUJeTIrGrO1tnQvUWiB1xNSp5lCp4D5xj06JEBQJjHLUqQqhKHtyGsGSZtsBp8
	phVQo0t5Zp1/Uc2g4pVH0+ElM5tfKrPOxE8/RWp+QN6YQgKyZLFD42IvsAi2YzrgQrxctxG0Z3X
	Uh186L392bhIjpCqAVJSar+vkUg+WRyZBgUWt3+d+kfzMkzk/qBCvndMHMuo7b68PDokwk9ryyT
	wWsK+K1W/2fHOBGWcZDtS35HMPVyfTfUfCWgFK+rFoJPHIlO1zT8fVo16ulO6cQjtq2caYkAR+g
	lgQw5N/a6JgAlwAmnJQtasZxj3sevAVn99WNPO2RvMNeNg/ffCNmx64W8XMy45eJ1BBmDL1IlwX
	XCEmWQyxOnVrMD3AQCvf/wGu71Ma+t04Z1uotdPIDD5cov3NnFJSFXqdBE70h4q4PK/J2IAiXfd
	heovD4YJDxaPa6rh5r+tm90yqHfTuvtkn1rrSjhLseCsy6X2/ZntfAN0BL8uEzjdPXhRYZmB/Ys
	PZ6bGp7xhEB9DyA8kmzIo9P+KhZsRRQ4L/jPp8oQp0p+N21spQj6BfgOtzCMipFvufsJwf8RhOJ
	x56VDLREUCiEfdiOBNvvF0=
X-Received: by 2002:a53:ead2:0:b0:67b:fe2a:42e with SMTP id 956f58d0204a3-67df44c6987mr12589551d50.154.1796251481473;
        Wed, 02 Dec 2026 14:44:41 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df337bfd7sm19375258d50.15.2026.12.02.14.44.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 14:44:40 -0800 (PST)
Date: Wed, 02 Dec 2026 14:44:38 -0800
Message-ID: <cover.1796251200.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 0/2] liveupdate: Return -ENOTTY for unknown ioctl numbers
To: Pasha Tatashin <pasha.tatashin@soleen.com>,
    Mike Rapoport <rppt@kernel.org>,
    Pratyush Yadav <pratyush@kernel.org>
Cc: Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    linux-kselftest@vger.kernel.org,
    kexec@lists.infradead.org,
    linux-kernel@vger.kernel.org,
    linux-api@vger.kernel.org,
    sashiko-bot@kernel.org,
    kernel-team@meta.com
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

luo_ioctl() and luo_session_ioctl() return -EINVAL for a command number
outside their ops table, but ENOTTY for an in-table number whose full
command does not match. That contradicts the errno contract in
include/uapi/linux/liveupdate.h, and it means a program cannot tell an
ioctl the kernel does not have from a known ioctl with a bad argument.
It also makes isatty() on a LUO fd fail with EINVAL instead of ENOTTY.

Patch 1 returns -ENOIOCTLCMD for out-of-range numbers too. Patch 2 adds
a selftest for it.

v2:

- Name the command numbers the selftest uses, and drop 0x3f on
  /dev/liveupdate, since it tests the same thing as 0xff there (Pratyush)

v1: https://lore.kernel.org/r/cover.1796194107.git.chris@chrisdown.name

Chris Down (2):
  liveupdate: Return -ENOTTY for unknown ioctl numbers
  selftests/liveupdate: Test ENOTTY for unknown ioctl numbers

 kernel/liveupdate/luo_core.c                  |  2 +-
 kernel/liveupdate/luo_session.c               |  2 +-
 .../testing/selftests/liveupdate/liveupdate.c | 39 +++++++++++++++++++
 3 files changed, 41 insertions(+), 2 deletions(-)


base-commit: 073b7942a9a5998875c2e65a4c243212206713c2
-- 
2.56.1

