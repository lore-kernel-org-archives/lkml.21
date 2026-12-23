Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797987156;
	b=Mi7Smq0nbZO217F2EFi7ahyV92iCzvnWqi8o5nbkNwFDm/0fGhnF4GlpWzKQ49KHH6BM
	 AyqyyJjX9kBkyd/mnNZIhusN5LQJO1MXmK7i2UV4NQBl8bXrujUAC1VvzGFClbx2Dfpqs
	 QYkLgZtpsXhgK4VBu0lneoMf88+Lq1r1jfyT5wFiL6kS/vTw+p9PfiSVKWAmje0R/DDmy
	 3v3FT1XliAPqS3EEuMQ8z6hTuiPff8n59ADr1lAjpqJmxM+BpDnK1ZXAb0HhQyJXwd5L6
	 Afj0YZvxzQimSqqvGWeJaHIay8u/whAQ5Bs5/yog1MZ1Lrtk9q3RhV3C7nyNWy4IUkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797987156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=qagTdhzBeUh0DkayaTQAmQ4jt6iBP8wncpezAZWY4oQ=;
	b=m64ByXho6twgqQrGoL+wT7TRdnuaHaH5+XBwwfVSTobaHEgj7/Ymwx8biQy69JOxI+UL
	 1boNDOZq/iFBLpixErwKt1qEUA1N95IPOCHd/u2gUEzR5sbT5fbtrnYdW+k0h4CKfL3mD
	 0D85mDw1hjbUzVZPaqxxYbdP6XYaMR1+TE/s21P9DNSXJFkC/99cwMyVmQ96bQPK5v4cz
	 Ovc1ZVzpqc7R1i+lDUic2G1OvYIjXc5lOoKUD4YdM1NHAaFx+IXIcQ462Kgppj4cO8lrY
	 1G3HqEsWxX3HGg+sVYJAH6jvFm2dW2sQWtDHfrLxSh7USS7Nn43Mvuk4H9JxYDmweNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zjxuqAMe;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49866606A333
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 00:52:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49866606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zjxuqAMe
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b546061d58so2917387c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:52:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797987155; x=1798591955; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qagTdhzBeUh0DkayaTQAmQ4jt6iBP8wncpezAZWY4oQ=;
        b=zjxuqAMevUTPO55SmiIH7sr5SZ+jXGXAlg9Yw5e/NWCSJAeTEiKcW1rxpFrIGU+pYJ
         jtLmRsRgdlqh9S5Ck4PIDZoxfo8Zv2z/jsTfkVKgMb5SbkQ4U6l90T+tqCMqNsEp2Jxy
         5q/n6Tl5L9LRgOks3GoFld4AYJVAVEdHx2bJLeh6/YoQ8b00BdkgaOhJ/xv/UcjyHUcK
         wO63M0LPBl/NDjv9aDS7wbYe6C0msNS/XFIQhmk7eN2YU5A9BDwaszCSAbc/SygO6qGf
         o7GL276u4vZ10EfFmF9lWlHoDvm6iyZRpxPXlg0fbEmM4CuBNQtbww4D0ad/n3N7PGsO
         i13g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797987155; x=1798591955;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qagTdhzBeUh0DkayaTQAmQ4jt6iBP8wncpezAZWY4oQ=;
        b=JMimuwFjKmemVQFXmP9mJJTpKpviRQqxqQhDHNTm+Uzg656EuNxqy1Y1UosZS1CMmE
         EdFeGQPgrdf3YiBtTw6IW1LKyjcicuItmp28R1Js5bHqi4qYp7LS8lGLwk1N5HybX5SD
         ACmHhG/XmTbQdPL6LQJiTDfUNWf/l1/1MMDcUGym9uZQgEVDEDbr5TwFXidBi4xBmUKK
         ewtuiikcbXQhIqY35M52jDlrvIUGJL+5r4+W97O1EFUUUMgIbWdhlza2lGuAHBttvNte
         Zx+k4wuNxKFpCKfWb2v65rxMKuyj1COTxYyGNgzj6A2OVHjpssuqmKcJufASIl27A/b8
         UaKA==
X-Forwarded-Encrypted: i=1; AL+hErEGbRdjaCWESfUArXZtVNrPuJLVaFVm+2c3U3DZ0ywdAyoyGAF5T6+oEnFiWa0z4BC4Cedpg1ZOkdEH5mo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGudWgCS6CuoSiD1nawzeJ6njVTbkZ/Xx/vRqbpW+cKOpWwcI9R
	AnwE+VDR38xgPCPUkHsp/6wYgfeO5U6YYG9cQclvuE8OuZWOHITgqQ+E
X-Gm-Gg: AZFdTZdGpiSY+xqplLnubCMya1uaJ7pz7w0rTz/8BfVEGKAXmQwNoLeI79fKL+qqtjR
	Z0z4eQ4rA/nwg+H5p9I8tzAG/HLXqG4i4sJtzWIwJmVE5paZYxV+/2Tic12CntwtktRV5GOonTE
	EddOYU06lEKtuFPPKo4C0+9i6UsGn6P7Szg1rAxzAWC76yZ+kfqkyrkEmyonC/8hJ6NBvDc5Waf
	0MJFwctz0H6IcHWBhLfzZjWnCkx4RzUXCG/L05Zupw6ov7qnNin4iCzS1HOjo0Ci4K+jKO+1xje
	cmXdc5s9fDcEWV1Q7JWHWV7w3uSOWXixtBwpDIXm+J3xOSoUBf20s6aYtKR1lY6DyeExeVePvR1
	nQYKnNVRox5VNtevNAfgLBGNsvWe2EAdtFor6jYdMi4bXoxlOEdTsqUxo4GvD54pghfzFbTW8SQ
	3OSSw494V8BGFh7Av2fJJJSbkMsNXimv0MwWGCeGQqFwNSCEFDBiZ7jgTsuIqzDvzf9/zGFQz3W
	Biwji6j3zsIb/R0xwkI4U9mnfzb1raoK7kEOIpDd6Fa8g/xL8glV5tACXxknEY0Pu0ijjVUqtxW
	5iVxIOKxJ9QPGmN7SsAga59Xmey7dk29IFAyQ+kh1TZL5fiYfnIrdXjdiT5rnYfYZDljJO4Hbb7
	AB+y3a9dcuOIBnMM57YhhkcAndany5EaYt13McanUxpUX3nKXKw==
X-Received: by 2002:a05:701a:695d:10b0:1c8:1442:3cbc with SMTP id a92af1059eb24-1c9b7db2855mr3935215c88.15.1797987155349;
        Tue, 22 Dec 2026 16:52:35 -0800 (PST)
Received: from ?IPV6:2600:8800:1aa1:b100:5c70:4857:2193:507e? ([2600:8800:1aa1:b100:5c70:4857:2193:507e])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c886csm39367145c88.10.2026.12.22.16.52.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 16:52:35 -0800 (PST)
Message-ID: <cf707888-8379-4302-ad37-db8fcf4530ed@gmail.com>
Date: Tue, 22 Dec 2026 17:52:34 -0700
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] drm/vkms: Keep composition enabled for concurrent
 users
To: Aditya Tipre <tipreaditya@gmail.com>, louis.chauvet@bootlin.com
Cc: dri-devel@lists.freedesktop.org, oaroraetimis@gmail.com,
 hamohammed.sa@gmail.com, simona@ffwll.ch, melissa.srw@gmail.com,
 corbet@lwn.net, linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261222175926.99863-1-tipreaditya@gmail.com>
Content-Language: en-US
From: Sidharth Saha <ssaha2000@gmail.com>
In-Reply-To: <20261222175926.99863-1-tipreaditya@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Aditya,

I retested v3 on drm-misc-next faad4f9ccddb with the same IGT runs as
before, against an unpatched build from the same base:

- writeback-fb-id,writeback-check-output on a fresh load: stock fails
  3/3 and stays broken until reload; v3 passes 3/3.
- full kms_writeback, 3 runs: stock fails writeback-check-output every
  time; v3 passes all 4 subtests (the 2 XRGB2101010 ones skip).
- CRC capture still works after writeback, and vkms unloads cleanly.

My Tested-by stands for v3.

Thanks,
Sidharth
