Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796748363;
	b=kwBT8Wauyrba2fhz5Vvr+YAmpP2xLN11NHvagnXCyFVEWP25YP//GoHP2OP+rHfEBLJu
	 0RSb75KlTLHTVR0zBI2k6g8KyjfM2U3T+iFAY8QJ79h76KBsQfUWiG2l8EeLDHL7VbQpB
	 fGGOie+qTXD1j4WunME9ocUmOD9jiTG0Xly1R8NOm+im1i95seqd9zIPUOS4SQs9NFf9l
	 ojo7Cm2YQROU1GsiseKBRJ68a/Xi0eCs/lHioILPmYCjYhmZ0/Lx6F25N4p+GuZy4GQx5
	 KOSler4LKS3ZXLfo2NQ1e4BkL0pJhL6F0y5mIzOSQAlroYGxKdfFizF7xSzZgJNAO5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748363;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=IPKhVviTRIQVSJ+/B4VlBK2X1GMQLcYwKhMd6AdMUo0=;
	b=VokjFWEpHOEo/Nti8TKvKEPllmv8HpyH3soAPdFQjqIbrKzOCb0p5OWoQyBilFB8HaYS
	 QYGXHjDEKTLVSCPjTvnEL4HZ0WYI5SKgkaXPhdsPCC/wkjLKGspCbsriuHLRBTZY+uziR
	 dvwiceYfaYX0pa7ouV0iIJDof/UGv6HvGzgAg832CCxLL6y4GXuLT6PodSBS3zByNDYXF
	 Tf6Sn/fzvP5bFnw8WT/R9RP/eVXzLCNAQxbhSqfnn71qW9OeXANmRIhcpxfEHtjySWOgK
	 LysARqYHgsZjPyqcIob1cc2AHrVlNOWItYMIAeZPggW+VI/cw5jeroelrjZd1GGNEPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Aj06AA++;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29C66606A682
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 16:46:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29C66606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Aj06AA++
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4deb7e5518aso42776f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 08:46:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796748361; x=1797353161; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IPKhVviTRIQVSJ+/B4VlBK2X1GMQLcYwKhMd6AdMUo0=;
        b=Aj06AA++ZcNYJuEVP5WWdDXh+m3u8gpcwP5dUyCqARtcPmScAQiCmpywrqsfWd7wD0
         m7sGSfws4M4hawt4cAyGtp11O7nGL7v3jcZVjGSZ2YIcN7cnQyKpMyrvqFx9hmAq7JIq
         /193GipIf+3bP/Kb/VXK0Erzn1qwn2SjW7+FpKGbn7k4/iTRIDT90gAZz3P95GVbEgg1
         Ka+cZPQA7noPy/bS98Hiaetn2Bp3DfUxRtFI7wK8GeuMloc2wXCtF0OCrWDZojhvE5yT
         dRd5aRFDprykG14gg7TgchhtI1HbHI2stGt3Bn0YvoRJIZEy48+AQytP3/0Yqg9VUXj7
         Y1gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796748361; x=1797353161;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IPKhVviTRIQVSJ+/B4VlBK2X1GMQLcYwKhMd6AdMUo0=;
        b=k3V3dtxcNolChGKEio3+8vaRo7sDUIlPusLfs53G5Qm38D98Rm0U4NJvPYsTt1C2Km
         EKNgZmSjIH6hGmw0gXjSQKbZnLH6DOJlRLcUM4L2Ipw4AeX23I7D9gNlsY0aQBbhITOl
         EYFQw0o4ej7QPVr/8891qX1S6YbVQclQNyFGUsz7tbxinkx2BXv+X56ieR27Z4X9aJYo
         dIfQj3atIkenTjBP5S9Tre/ymMrDDwKFz/WKqS/VGTpwKz5EB+3mQ5mg0w12+PrZmd6C
         QdnEzKZrwrGO4IqY3w+AreIuWsxmwLFPcIadeZrmBeNP0cz6EKaCJs7lFTCWAKvCoTZP
         kI+Q==
X-Forwarded-Encrypted: i=1; AL+hErEzBnos4131vLwGtjUHi65AG7BH0c/gnTREILwrMlR9ztTC2Z2wV0R2Rd2C0ZhEs4jjyZbDNttH9xLvUIg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGm1VxS8wZ2L5VnFPEBTS2ke27tIHKq/jOkzoHxe3OM3SXYtsMT
	8R5fX17L4R2CKaae7FLCtR3FMU+KUD3w9f9AghIbYdWLIuDPdiuyq97a
X-Gm-Gg: AZFdTZcpTudpS6WknWMHmGsXjBPbJ+HxL4Pf8tLlGD/PvYkiHk1Fh+vQj3Xa2csSYoj
	Ui1UxrxKKutze/2BaBZnlHG1arastRdup2/cskKfFYU62idHUKfWoPMV0Ycvb3Nh+O9MaGMM1tv
	0b+Kh3Kj8/twE4VhNZO2VjQrI2hqBQ/uoRnQuxMbcQsFXkuUyu328SwGoEymBMKq+Ldq1OROgI7
	qQerpTiJYCVWpYQlYB/N1iuXsDlREgN0YG2LvW6/4+5ABxKwZmqZGpoyawAZ5ehZPpE+0Ea1ELa
	rOBaXQsO37fVCqsblNiXzlA9Hla3Dbgr/OQWXqMl1pOsgLtiFRPM6dLuvC/TKj1gw3KzCHvq3ku
	G1VeCHKhrOAbTEvg0s1lP3d6LX+n9rs2TKr5a2/9ya3D4avFOdxm5OziweHvBkuIr2k0NJofF+J
	A4/xUayyBV7p/IiFLYv0geRzhj6es5K2S1u/qdcbZFSmSeJrtT0//ffXxAGCTr7zvAJhZGK+Hs6
	Y/d9pDvfVybFdGzaz9tcj3GWhYch0L7GmMLb275qTZwPmlKVeC5HqwgFytmF/JP/rpNH4inof5Q
	JqmwnUY1nKGsmhXmjtKdp/gLXlsdJBrxTvw=
X-Received: by 2002:a05:6000:988:b0:4a7:5eea:fd1b with SMTP id ffacd0b85a97d-4d1ebca09f3mr26141226f8f.49.1796748361388;
        Tue, 08 Dec 2026 08:46:01 -0800 (PST)
Received: from smtpclient.apple ([45.128.223.51])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca73f2sm205106f8f.8.2026.12.08.08.45.56
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 08 Dec 2026 08:46:00 -0800 (PST)
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.600.51.1.1\))
Subject: Re: [PATCH net v5 2/2] net/sched: cbs: use atomic64_t for idleslope
 and sendslope
From: Jack Wang <163wangjack@gmail.com>
In-Reply-To: <20261206133353.7315f255@pumpkin>
Date: Wed, 9 Dec 2026 00:43:46 +0800
Cc: andriy.shevchenko@linux.intel.com,
 vinicius.gomes@intel.com,
 jhs@mojatatu.com,
 xiyou.wangcong@gmail.com,
 jiri@resnulli.us,
 davem@davemloft.net,
 edumazet@google.com,
 kuba@kernel.org,
 pabeni@redhat.com,
 horms@kernel.org,
 victor@mojatatu.com,
 mhm.dawod@gmail.com,
 esalomatkina@ispras.ru,
 netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <1E6556D9-541C-46B0-9E36-E02278A01D29@gmail.com>
References: <20261205073304.86227-1-163wangjack@gmail.com>
 <20261205073304.86227-3-163wangjack@gmail.com>
 <axPz7kAf0hEBQa-v@ashevche-desk.local>
 <B815AF4F-9212-46D2-914C-E5A3392EA7AF@gmail.com>
 <20261206133353.7315f255@pumpkin>
To: david.laight.linux@gmail.com
X-Mailer: Apple Mail (2.3864.600.51.1.1)

On Sun, 6 Dec 2026 13:33:53 +0000, David Laight wrote:

> Does that actually work?

Yes, unlike READ_ONCE(), atomic64_read() and atomic64_set() prevent =
64-bit tearing.

> 32bit x86 would have to use cmpxchg to do a 64bit read in a single =
instruction.

On 32-bit x86 they use lock cmpxchg8b.

I verified this on a 32-bit SMP kernel (ARCH=3Di386) under =
qemu-system-i386 -smp 2, testing concurrent cbs_change() and TX dequeue =
in cbs_dequeue_soft():

- Before Patch 2: objdump confirms 64-bit accesses compile into two =
32-bit mov instructions. Using tc to change sendslope between 0 and -1 =
(with an injected delay) produces torn reads in cbs_dequeue_soft(): =
-4294967296 (0xffffffff00000000) and 4294967171 (0x00000000ffffff83).

- After Patch 2: no torn reads occur, and objdump shows =
atomic64_read_cx8 and atomic64_set_cx8.

Thanks
JW
