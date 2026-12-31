Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798714014;
	b=tmJ1et3xmyEzcOWFYzSV9ETfQgLpSw6mF2eRaIrT/8XxCgc3ldmox/OqVQ1Avn+1/0LD
	 pxmxULi83Z6emIm50UVB7913FwyzmBEL7fqEatpBAXgTXqzvy3rNWwBks1WG/lJHvz9R5
	 TquisH62GrqtznT+e3A8SJsS1FOmEoDqX+qRAm7VS1jVGJtPUFFulTppzmPA2mMAIlDFI
	 VMhHJKKvCLAMTMFjxzp89R7zieizG6sjCXNEivX2Q2zRpoUEWSJPUozbgAi1NXXpvWylw
	 2cRk/I+tuC6W77YI1tT//fLVQsw6KhRwxc76V+rC1NQLGUrEb5/3RNr8S9PIH3mfuWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798714014;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=b2dh56kllHRGa8Vs0LeOX1PM8OVpKgTrCUbNr//clu8=;
	b=XB9Ta0eaFrbUHzUSyRgvMJVaoltU/UgONGjS9eeuL1f/DFsYPcOwiUI7omf+DRYoxo5/
	 5eHzGgPilqDJNp9LFFaaZu2hhRIaLrJPuzFvvwFekW+JNsPHHrwL2Lz2lA8qPRRVrDsSf
	 n/8O/+Pyc5HkI83LyYJJqtO7/Mho6w4omVSvBvZSkW1m5DbMj4hFEpqEuUERZPRY50W9s
	 GEHo4jgWNiCVUYimHNE4PNi4C8UnW/+YPNBSEEeTYxSmLq6HlomyyMT6k691NjdYXmKJk
	 1yX/O1nAhRQV1NRIgk6NdU+Jdr3YzqCgdRA6qSzUcqGSVQVcx8QHtHm+NgEpz5zGQSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JBhRDa4F;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57EF6606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 10:46:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57EF6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JBhRDa4F
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c525b413cceso1292895366b.1
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 02:46:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798714013; x=1799318813; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=b2dh56kllHRGa8Vs0LeOX1PM8OVpKgTrCUbNr//clu8=;
        b=JBhRDa4FBUDzRhdW29QGJpt7geVboHmsMFtvmf9ePx2MLypvvyxBWHjmyWNz96WJxf
         TCIkoZojXB+ARAVkKtzsWe/9s6VHx9hnRdOzM7K8rqcAhuY4tRvadHevhTbHXQWjXqZZ
         COKVznal2e/H/6zKpk33ZGlsal5Ysyy9fjSYCXNk/DHIQ87HvqURcbLvdXZs5QmCo1Ye
         daioY0knJsk2EaaxLdJ6HixE04ja3p2ciLJZZRJ90RB6DnyjXIrgn7BYRJrqRFAU9F+J
         p4y8zeuzewH7FR7XucdcAjXst1DsrKScNVK9/LgeT+KUfNBW3jEJJk7ruYzbphe3Mgxa
         fLSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798714013; x=1799318813;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b2dh56kllHRGa8Vs0LeOX1PM8OVpKgTrCUbNr//clu8=;
        b=rV1E0Lr3EwREUkT37nlSiCAKvcGKyX46BG6uaulWidXIZDOTLNLJS0XnvPwpPMuv9O
         2hzuWeyl0ldFxaBcfZ+1XFNabaLJZ1QaSh6O34PEq/R7jTmzNsQWuXg0cLGPH3ofl9BQ
         GjGK3PB0AztE1KIk7kUPsKysIkUeYjvLAJdQKDd5zm3m1HqLat8Htis3kLfsENnLRFTV
         fk+YISzubex24mOtlW5/h+5LsP/1cVb75QPrBuCdye6HAnMevz5XlXHewM68rp4cUuDt
         EgAtK/+5OZOdQyaqXo/r7Z85CrBIxBmDmyXWs3rPcDYNB0mhaqaItoKE1PCC09MVwZLK
         YcSw==
X-Forwarded-Encrypted: i=1; AL+hErFC+0xNpqp987X9d0xMQ8HPBXs2EkX4Js2TvGAFvqb0sx6mT7ElqeLoyp0FIsCqV6Uy/7cQTQC8XPUJHIs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMTjlhAPQDiTjuAIacDM8d9nD9o4hmrak+5MB+0l1h2UMOOrZm
	n9anCYy2e6cP1k7RLXED7LBYt71lk1O1O1lfltjg3LoKXb+Iu8mVE2+Y
X-Gm-Gg: AZFdTZftP2X1p/rpnK+nHBQH1os11SD6BeJynDkgKreh1TPqeYB9PrxTCMBPJC3T4wV
	iJAI5KgooG3b/JwJrG8LyNDxo8cYAWywHA1x9xint2pdYbMLnjB8m6SXZ/U6mdvhi2jrlh5135t
	4mz2X1IufNnLyJCEmMD8Ipav/rLim94t4g2XbLqFewiIJ5d/iHUibeS8nLustcHDQpouNrhJ0OM
	IgdIroOiPLMwmKVId63GAqRbAw3x6MxNndIqHvvoDreKV+tP4Ca4Y3gMfAo992+UZ4hIB8kwSgI
	+AtPal1lTSS2BYv8MphQzDGM1B2kVMgI70JxiaBOpt0m98XIzN5xxwXVqcaP2WA02ykQvidwJTK
	2WTnTQ8H1A18zNg8ri61AeXfpkoH4feqWqUBtxSlrgWSWWiLB/03a7AJhYRV27bk5Z4GXYLXhJT
	/Ag0Pz1VvujyhTsJ+brZDDvJrWABsT66Rad0VUm7pffG4h7qVjQqXq5sixRFFZ2GPXJeA0GfO4P
	F5G3jDSkan/2sAy9s6LHVajFZmYotYw/1+h8Q6Luy53q7h9e5DEQW0Eza9cLzJcfMB3yPeGQLch
	iw9Sf6JVaK2HtsSf0k0fnBeZTg8QGFwNJ+QIO6wdYIFNdAXS1sDkry3TgJKrvM2FUYtBpbg+Q1Z
	/v8gJP/oTyWKbNZWg1DyJyYOG1To3E6ko8doHCd1hQuAgt3Rcc6FaS30FizYgRVEJz1wLbNKnnF
	PMOBY5cCQqTrDb/qz5VCkzSxhZxEvoUWfRUEISUXskSfUQXw1sdBy8/ai3s46X5jpEy1XbUvHR/
	HLbpW0hi6Oe
X-Received: by 2002:a17:907:72cf:b0:c55:f8b6:dff7 with SMTP id a640c23a62f3a-c59ea82657amr1816892666b.47.1798714012449;
        Thu, 31 Dec 2026 02:46:52 -0800 (PST)
Received: from [192.168.100.100] (87-205-15-91.static.ip.netia.com.pl. [87.205.15.91])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5ca754sm1085910066b.20.2026.12.31.02.46.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 02:46:52 -0800 (PST)
Message-ID: <9e80076a-0e1d-4d78-bcba-cbe9a1aa3397@gmail.com>
Date: Thu, 31 Dec 2026 11:46:50 +0100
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
From: Krystian Kaniewski <krystianmkaniewski@gmail.com>
Subject: Re: [PATCH] f2fs: initialize io_sleep_time when current->delays is
 NULL
To: syzbot+026667137bdee0b9e030@syzkaller.appspotmail.com
Cc: Taiqi Ding <yinshibai114@gmail.com>, Jaegeuk Kim <jaegeuk@kernel.org>,
 Chao Yu <chao@kernel.org>, linux-f2fs-devel@lists.sourceforge.net,
 linux-kernel@vger.kernel.org, syzkaller-bugs@googlegroups.com
References: <179836388405.35864.16810262343044717981@gmail.com>
Content-Language: en-US
In-Reply-To: <179836388405.35864.16810262343044717981@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On Sun, 27 Dec 2026 17:31:24 +0800, Taiqi Ding wrote:
> Zero ts->io_sleep_time when current->delays is NULL.

Jaegeuk Kim has applied this fix to the F2FS dev-test branch as commit
1c5418507a7792b76a073ac8e6bc603ab3dd4fea:

https://kernel.googlesource.com/pub/scm/linux/kernel/git/jaegeuk/f2fs/+/1c5418507a7792b76a073ac8e6bc603ab3dd4fea

#syz fix: f2fs: initialize io_sleep_time when current->delays is NULL

Thanks,
Krystian
