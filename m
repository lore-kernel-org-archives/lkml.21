Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797231987;
	b=K528oVyvd9Yh3RY7hkVz+eo7YIzch2m17piQwGHhnxOA2UvdOfpR2L0I4uKdU/YsVY5j
	 O70hqljp0HhtNzRxXKyMvK1hzdwRXZZrfQBRYLDmyhIlb62vqxVIf9cTf1+NB7AFBfxky
	 10dpM20HCmWyi0OwdkC3Zqtti6D0gdVC7a8uIQaQK5NpUXAnN+aZ5UNoF9YZdexdpnT/q
	 CsfEWDFBV3iMVZbHCj36IkI1iQ6dSoG9kDQKh97GqGNaHxvyyry3NRzyyfYHYMmJfEeY7
	 uq0KBG268IeY7XxWa86SXx/SF5X8JjO2k5bdquS1IQVTPtI98l2BIsYl9/DFu23hyFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797231987;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=RGgNyEPDDzEm1A1+k5C4KA196+LSGbIbY3rCgynnZKs=;
	b=iEISbMvvhtRRo7uq/yaVLNKZ06U6eOAifok2IqwZEOxLE2MrNC33CkUCfoRwLx9jUAeW
	 ZjSrBwilQj+te7EWD4A2Vh+IRFu0dgsU0UtdAhwNWhhq3z+ce2hXXtU683H+WWalDbGx4
	 wvzvb2FculY14U4QL78T/VWZ4HL4/1aODzIVmMIZ4qihz+l2ApeeZO/N4w2RiKFBorn9g
	 YoK+lVhnjT4aLhzCr8eXKHs1E4J5UFrvgB9WU2/O1Bqy9O0S8ox5kPQjEJ4IPDXXLFFuf
	 LAFDHO9ezxKmxjeFd44sxMqs8RMPYOHwbcSy3SrYgx4Ea4waTHzifUGGb6FplWYTTeg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iuWkcIG8;
	arc=fail smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71619606A331
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:06:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71619606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iuWkcIG8
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1f1so2433510a12.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 23:06:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797231986; cv=none;
        d=google.com; s=arc-20260327;
        b=Y4f3fmqpV4PW2QxRvouplyts3gn7xLErB+k0Igt6PgPvzTqAvfHGATLmRze+grwtjN
         JB3Se5Rcs5eDTy/GFtQhQFgJm/r70IHEzNr6kd8hVMOGAAiR3HDLk31fOHRKSaOJvX0a
         +Te4UmyRJ3K3L5K5iZhMXOa/zH+PVKht7+t4wSxDQYeIFhIGmIdISgqlGLxA4WEpcUcn
         FLlgurrxzL+CnOAXie17aiOxX1cXjDyljrHI+rlw5Ff4sla5t2uUE1kmMd4h37Tc64kc
         KG4zEX9ila+E4UGxBSuO+UxXqAAMh9uYJaTkZX2ym02ozC9MYPi2/2RzTN94vDBxZcht
         jfXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=RGgNyEPDDzEm1A1+k5C4KA196+LSGbIbY3rCgynnZKs=;
        fh=GL+WfgqyFLGINHjvYo9Z4ZHfT4vJsexi3ihFKgRtQqk=;
        b=Vf0TCYNr/sEKGSH7llkDMwPrdCBPgqKBIU2JrQP36GYXtGU4ZIpCLPPc3FIeSyle9V
         OFfhTspxoygkoBbiFFwJgsG7+R5nI+6/P5QkYxaPN3V3FAQX3fiEKyU8E33y4L4Elf1t
         89qlxCj5jKR0yd+iWkCY/4QpH02Rcl5GalA3yKJCIJtnwZhQxGw4mDXmqNmTmHyaU5p4
         PPCl5GWV8hInV7LBuz+rkXbWlLYIHlAx9DGrHGC42ZypPldRdffK7xdej5PzKdIZUbl2
         vFiBPYvzKkFmqMkyLvlZU1BXQReDuzxoBBlZKQ3xsYjv+y2y9DQQ4UTL77WCVgGUkJQR
         9PRw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797231986; x=1797836786; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RGgNyEPDDzEm1A1+k5C4KA196+LSGbIbY3rCgynnZKs=;
        b=iuWkcIG8sjAORZ1uM1MG4KGQctqTz2DRzKceq9iQKVvYc4ifgiYvkBoOYFqN+4tOJr
         jW5F6aSeDNa4YH+kqC+/KIOW4C4iWYZEk23ugYaxhPr6ha1rfJkFr3pFr4V1OznUs7jw
         k6ukw8jJmLjCvwMBLdbhWkRODIDI28uBA7/seZs2XtZN1/IPsoXFQVzXCUD+D1HbItu/
         xcEU5zsQ4kl1XLis58xQm+/dEmuub5St5/+jXct3KRLIPCu1nR9YioV/uuHYnH4scZiy
         u5Z/F0/pJDEWJzAk0CFkjZsS95eJF8Bi9+A218/5C+518n8XQxmxp3T5vDPfJTA5QNX9
         jsUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797231986; x=1797836786;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RGgNyEPDDzEm1A1+k5C4KA196+LSGbIbY3rCgynnZKs=;
        b=IMP9x1vKdStbz0zRrZmQ/LrDTdJu8gRkUI6RxUcAK3Cigp9TMtoy3O4y26ezTPObwC
         jPl6FMVcPoY2ATfpnCTrCOd5xRYNuDqXEzeidK8DakJvhcpzmo5BaSIv1jhQV6/5NeEx
         1HC6KVbQb18lHP24BlqSdyGMkFppguIEnT9Sz1ddYAuldHpKbAEAxH+b8BpfZ6dka38b
         UWKiMu7lKOZuEveXNMhn0EaaxNvAluVAgsJAiRxrf2k7QbNnc/GwcZrjkFfRLSW8xiff
         1T6iB6R3EdE2lelfYDWmzOm/05JJ9LJNWCX95+6b9L1S+YD126X0ftnwBmYsb/0aZLzi
         1bOQ==
X-Forwarded-Encrypted: i=1; AL+hErHhrHb2eT1Yzjlck/ixY2vy/flR3eBm9kTK0PWCn5M2jHZW8Hw1TuPoILEjB4lmNWbq+8R1F5YKencTqjo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGY/nQCdceBdYi6Z1VJTsKwPWoFg2CptiC8FIQb48wCmQuqiRjb
	gVGZgI+SqMrlafshMNJjjTgQzimjc5QBMvH+COv9adR4wcS1V+helSbE0oYWX/bekSSpYmQKcg+
	MtbdkLAFURe63jXsYru+vH5ZThy77gPo=
X-Gm-Gg: AZFdTZcs0XungtL2z1teUk8BB4syARR5kSgTzkQaQDE4hUmutRkjVwnrOna/CoOru0J
	Z6y7GkpxjDizK1m2pRChUhahMsZwL86JaSHwBXiopy73uSGmD18H8DGqEGOKny48TSA0eb0+1bl
	bNdWwmFtbPDqWlKi0jxO65NHmR756cgFDamINWDbDDLmo1OSFJKVpdY2rctuNd6AFSJdZfX1M/Y
	QWYzneKD76/5EM+IzrMM69mhLWJlLclkMJcQoOPIdiZMQ9Yp5h8JRugXtOH31b9MHJ84XGVRDeH
	yVJ6cF+BO8Lp4rOS0ti6kuDn5TkUhpdt8yeOGXbYsz00/QzkcELSipqYjQt7SFf+bhB5N65D+/r
	DEN3jTqXGiQ020c3smSLZEWi34t8U9x0J01o7
X-Received: by 2002:a05:6402:c714:20b0:6c4:faf0:111c with SMTP id
 4fb4d7f45d1cf-6c4faf01372mr950832a12.25.1797231985573; Sun, 13 Dec 2026
 23:06:25 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-kbug-l033-v2-1-e3d4fa4c8310@gmail.com> <CAOJNxRL9ZmyHx9ABp7quWqVM9sPy5eTiL5vboohiVUzWhd0cNQ@mail.gmail.com>
In-Reply-To: <CAOJNxRL9ZmyHx9ABp7quWqVM9sPy5eTiL5vboohiVUzWhd0cNQ@mail.gmail.com>
From: Anh Nguyen Hoang <anhnh.4work@gmail.com>
Date: Mon, 14 Dec 2026 14:06:13 +0700
X-Gm-Features: Aa3M54o1e9-TE_jw24NgXK8A6SMf2iTsuKgzO-Fm3LLKwMQplGBBCCUJgkmtI2U
Message-ID: <CABjBT5UymmOGD+d=3h3C2A6_MuRmornNvmTQQr30m3kAk_YKUQ@mail.gmail.com>
Subject: Re: [PATCH v2] ceph: do not copy unset bytes into snapshot file handles
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
	Viacheslav Dubeyko <slava@dubeyko.com>, "Yan, Zheng" <zyan@redhat.com>, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 07:19:22 +0100, Xiubo Li wrote:
> So what reaches user space is mostly a kernel pointer; it may be
> worth saying so in the changelog.

Thanks for testing. That should be in the changelog, and since the code
wouldn't change, it can be added when applying. I'll send a v3 with
that sentence and your tags only if you want one.

Anh
