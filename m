Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796275222;
	b=Bz+sQyBmNoghOkN/ozmLyMP46U512VOicLSLzda8ORtxAZKL8qbe5AAngu4CO0ltpS0z
	 hloF6HcNo4hcNGig5KHsyeurrVb28f8YeCMkC3kp96vKsm+ItFnPw59YiRU34+x8yavMI
	 zULfnB3oCNpnoSnP+aI0UbNQhYvtNpyHYnm+zwH19ZLeYGfuHDZLOub/XWg6KjbXf84IU
	 f46VGeptRoOI/T/CnCO40IUEMGtxoXUUM1sDpH+waDGo0JpN35r5MGzqwRom52+xb48Ws
	 S3y6muwcDHMGecy3NpHrb9YvH96RryGI0oefwlU1PpxgXL6ZN2vP2KerEgkAY4iiSQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796275222;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HSWrMwP7J9DxKYtEhkuA9JC0rB60UToIH0WXVzJOW9Q=;
	b=Sh9HRITJMVjyg+wr5Ovi48pyf5VZkWrW21DDDhm+8FdcJY2lQvozKW9os4S8aFlj1rVu
	 /yfpuiQKxz2BrdTl1MG88cDy5LHXvQJ1eeC246SX+Y9LcgKJW9x45x6xTggxCDpfB8Jii
	 IJ6eTSVbU6mGtnvOjP9/4E5tNi/pLyc7/x6PQbJ4lrUiHZ3i7TOSiP6jSoRB0TkqKLMS8
	 j0jihgfCLGaHUxyztq3b8iMfcgFfa9O6Y+MV8zTl875zay2jRVxLSUk/j4glBcm1pMt75
	 z2CwNPb7gNGZx6lctaoUXGDI6R32JmO+7943K4ITbbd5pIbhQeo+Ystk7qaGqjjEJCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CMYt6Gli;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 241E2606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 05:20:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 241E2606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CMYt6Gli
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f052ae3c86so76624215ad.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 21:20:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796275221; x=1796880021; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HSWrMwP7J9DxKYtEhkuA9JC0rB60UToIH0WXVzJOW9Q=;
        b=CMYt6GliUm47go+PD9p0UvuU7o2WVeJqboboNzrK+GRLYopqWPLZeuzpHMW6KpBXmJ
         v5H4HHrDvRRUdGjkQlFPD+iTKqHplr57xof80abWu4iIGuLNL2eUX2ZWwflA0sbUb3P/
         VbccBoY4wbW/75PCb5DpRh3g7PIGCQhVviOXslRyVMRNnne/MbEAg5LIuxOMpM7Jd/x5
         p7aDJdDg+RuBxb//kEdKZNN1DgT128Reuk2l4jUu/yuwGLP1m2f7Rz2n5C1s+gXoc4jt
         ovZIQ/aU250rTvyoEErjozOS39A+pYHk1YQz9l6gksZkjxjJrL0BnHC+zQFPDqB7LJpa
         VydA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796275221; x=1796880021;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HSWrMwP7J9DxKYtEhkuA9JC0rB60UToIH0WXVzJOW9Q=;
        b=OCK/M3nYA/HwxII0oSf3MjZPn00lhHrjZanpQGRspA9tDI6xsg132myrgp2MIx2fc9
         MGxPUW7bdgQW/o7s6VSBoX3xLF5KsKt1f/9fraHUHGlQ/qRrjYyBVLtiWiTTeJ5smMIn
         yapgdJ4EyHvjDxDSzYazPUIONMV5a1Nu0ldoe4BwazGx2fgYovkVdFkbBTjqMw4bjZVS
         gruVBJMpJtXHOP6atlW+HBxjptQ9WYKssHyPLepRWhOZ7P3gED39zVnZKVgOCk+clXcQ
         IIa2DiHoaRfI4Of3UdQ62V6fLNwR1O8M+yXU89KHWdQ77zNT3JeXLrvjsK+vYcLVDzwz
         nKrg==
X-Forwarded-Encrypted: i=1; AL+hErGhwVQFBgSIEi9RAMu43+6grSpCWUpOAVmcODkuGXZgF6QM/8KX6zD59Uem+GWqCtEpUpkW6cpGMxR0koA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8F5LFRLln1ELXh53OGsFzTWpx51v/d5LvJzFVjb/fWkdPbWaxo
	Iyhxnx1c9FTYnfcPXuc1JbJ2IRLG5DkNpXFBlSJVGo8kl4Jj21dvAaxz
X-Gm-Gg: AZFdTZf9DX4j/bWgm75Lcf3aEMt1D7PqH+RCjXtSN1njcRuV8Sw6MebOA6aUOZSUR/v
	WwK8PDg3CTFRnlQ1zPHV7WzAZdkKIk5jJ5xvP13edLN/0EW1BueKn3YvYW3FoKx9ILXEKRTuIOq
	4uL8XnK9oR+0TL+JyyJJXAlWXFA1SAyz0RJ5liNyrPd7uU8MWnYMqIgjPR0OD9Iimr5IoBHS1vD
	GcbzIeav2fl9in26LfRkRkn8e1yIyp8YHp2BOgsI3tNJiz/6vfqC4so9yT0wbcfug8l5Pwl6NiI
	gtQ5LoLoWcjNOGLiaBxo4NWcsKYWdS4/wgNgYJd88AteZaT1ZkshZXzkjUdYRkEelD4Uqj3mEv+
	K0Q1+G4RlIFofW3nF0fmmsvNkTUcFClF7ld3FZPYdEK6piYxHPIvTOEVdq2DcIROoeqRriLawhr
	KTIjPDsbWKIlqYUxjhAcghBh99nfcP/XSyfLTgS3QXblNbwtP8uGqqWXGetS40DkziKds8Q1Wbw
	MFQMCVfeN51y6r7NpTZQfxsVA49s9xK7RtnG6BbsvVSSPvggDQvWZF/hEaWbPHdNtRB9m+y3YOa
	ntOqh9lYAnaDCjBzHBBvMBeiFO7hzP3FWKvuVgs=
X-Received: by 2002:a17:903:2f87:b0:2e4:a360:fcc6 with SMTP id d9443c01a7336-2f03f1b6f35mr451485365ad.35.1796275221331;
        Wed, 02 Dec 2026 21:20:21 -0800 (PST)
Received: from localhost.localdomain ([64.118.140.61])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03ee844acsm218268065ad.2.2026.12.02.21.20.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 21:20:20 -0800 (PST)
From: Ding Feng <dingf3ng@gmail.com>
To: Matteo Croce <technoboy85@gmail.com>
Cc: linux-fsdevel@vger.kernel.org,
	Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Paul Eggert <eggert@cs.ucla.edu>,
	Jens Axboe <axboe@kernel.dk>,
	io-uring@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 RESEND] fs: shorten I/O that would extend past the maximum file offset
Date: Thu,  3 Dec 2026 13:20:09 +0800
Message-ID: <20261203052010.50286-1-dingf3ng@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261121003356.290201-1-technoboy85@gmail.com>
References: <20261121003356.290201-1-technoboy85@gmail.com>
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

Hi Matteo,

I tested v2 RESEND on v7.4-rc5 (fe6ff8d5d), x86_64 under QEMU, on
tmpfs. It applies with offsets only. The test runs each call on the
unpatched and the patched kernel; "huge" is a sparse file of size
LLONG_MAX, "small" is 100 bytes, "mid" is 20 MiB, M is LLONG_MAX:

  call                                       rc5        patched
  pread(huge, 4096, M - 100)                 EINVAL     100
  read(huge, 4096) at M                      EINVAL     0
  preadv2(small, 200, M - 50)                EINVAL     0
  readv(small, 200) at M                     EINVAL     0
  pwrite(new file, 100, M - 10)              EINVAL     10
  pwrite(new file, 100, M)                   EINVAL     EINVAL
  writev(new file, 100) at M                 EINVAL     EINVAL
  splice(mid -> pipe, 0x7FFFFFFFFF000000,
         off_in 16 MiB)                      EINVAL     65536
  sendfile(/dev/null <- huge, 4096, M - 100) EINVAL     100
  aio IOCB_CMD_PREAD(huge, 4096, M - 100)    EINVAL     100
  io_uring READ(huge, 4096, M - 100)         EINVAL     100
  io_uring WRITE(new file, 100, M - 10)      EINVAL     10
  read(/proc/self/mem, 100) at U64_MAX - 9   EOVERFLOW  EIO

After the short pwrite the file size is LLONG_MAX. A write that starts
at LLONG_MAX still fails, and /proc/self/mem now gets EIO from
mem_rw() instead of EOVERFLOW, both as the commit message describes.

Tested-by: Ding Feng <dingf3ng@gmail.com>

Thanks,
Ding Feng
