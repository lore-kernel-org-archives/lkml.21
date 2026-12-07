Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796601749;
	b=oGDHp1+L1NVgGqzzu2jnP1YxcvRnatO9PePSO87uqsUgLe4wPrjxoZJu1hPtUMqQ9fcx
	 1gDwmO1c+nnkwk84BRIzFnQBmktCoFNJ3r+9mBcDZ2St6aurTLnQuVUZCceaLPuCGt3A7
	 6JxsGL62/RCQRBw1tIO2cFvT+Za60YFvT8o6cp/MoJqyPIP8ETs4avC4gr8YUFmIxPIDf
	 nmKEzLDMecg9LFsrYyD2CdWgGM55VtGDDFKYrqx3os0v8AeZF2ElHSG3UAkRnlst1uE4h
	 fGBbz2ClhqupUveCxRChYMxnpF0st4N8qK+vABtMeRNmPfXFj3WdSvE0duv+mkKf76Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796601749;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Vv463OuhapmOLHSpPoUXzeOLa+ZlhsbP/0F3j7lUhFc=;
	b=HZnNKGOCSnryQQD/iggDQg9fDEgd+961XCcW831S5jnxwtr7UE8hLTcnnmJUSJZZ8lvZ
	 nIuwLyjT1yv7EDL2eW+Iy6jpTfdSxdicH9knlDWI6UHWZeGOUiT4xRNjVgwhwLDpemBfG
	 gS6Qqg7pX3eemUjiIikAaRlJDz1X+eq7dP7CXQCAijPZ291GTshReerfCUn2wKND1SSW/
	 H3UfwI/2Y5s4EsjvZihoU8OcE16mtf+CvnRR6xu1Vg/Z1azYpuoG3YJE9QDJoKizha12D
	 76Mijhvqh6xpnyYQEeBsqFtibNCHX9ABxl41t+937Q8rRTaFbHdGT6yIEFctKIE9Qug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B1g04oVK;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B801606A322
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 00:02:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B801606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B1g04oVK
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-949657a20d7so265464485a.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 16:02:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796601748; x=1797206548; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vv463OuhapmOLHSpPoUXzeOLa+ZlhsbP/0F3j7lUhFc=;
        b=B1g04oVKi7MTN7ZzdeW77q7D+2IjJIy14hTSph+ndmKTiTL+u7BnhqYJJAEm20H76z
         RvDP9Hf9/DFvebJw2hrrpT7P0GCpf353a3eABJVKUBjTGCnyq1dOImKkMEJrDugHrOde
         2Oea78kzcMY44kdERssnHg0jDE79KVvEFnJb3UJyJF2kenxTK2NoBcNTxUNwZDGaq1N4
         w2vqUItS1lMRFj3vo+0etx4useYIDgRUB1BUY92JQh3Ro/ZVBlDJY2aDZAZHxV+r3kbk
         27A7uLWMObiod4j89IHB3mAdFWqtvZvhppYHSydFFUrJOOx6/6WcplKDIUI7bby/vXvO
         xN5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796601748; x=1797206548;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vv463OuhapmOLHSpPoUXzeOLa+ZlhsbP/0F3j7lUhFc=;
        b=Bwbyl9CUbbP94Jh+3C+9NJYgiV9e0krdkxYsnYCKZ72DmjepV7BA6fipizqCJTvVwl
         Ajh7Dv0Qq3/GvE+TgBNOE0os17mKsJ3wAK5Px1zUgTUNWV05NqemuykwieR1G+Au3zoI
         8yK9NDJ6npnUBoR8hkufvrE0zDEHz8B/vt+mGifyrfM9pf2qrO38G7GSpyvT/5FZlZ/Q
         6NjMzNGSZLISSEbsEtSXnEaDI8u4Kj8k2chHo7HiuzNjgXGNGGBr9mJXnFhVHm8/QFRZ
         AYPMNbt41uarpo6J5t+dnohaUX1ms/9ecQyQLc1o5+OIWeb00SauAamtI9eRLSITYhAR
         Qe2Q==
X-Forwarded-Encrypted: i=1; AL+hErEUgQAlzlnwClDaNZM0PyR7M89t8XMJ/Y+++1H5DUU2AmM6kt7MfOjLEN2bt0bFTcRIMI1ADcrAkOCq2os=@vger.kernel.org
X-Gm-Message-State: APuU4Z866JI1srct3GZVO0Ubiw7ANTpzEeBhkFHX1xP/80jGRSFK+NHj
	k6ITEUAsScg5yp6nIZBW1AiRClvdoW8fMqIRAyMEZ1m3n60cG/EYpsEP
X-Gm-Gg: AZFdTZfwtYDVCst1UXy0upFgaYxNeX8ynLOJSGoG5M+yMrFrZwRhUscXKftbLUVZ9Ef
	b1uZGZ4GFVpbDMJdf1uifrfXn0CSCeKPIkCg5DS2vity8uRlrNBCUZQFkGGyr7qgDyxxxEqNXc7
	06fmzTibs8ffBa5eVjspaB6dodRc4bT6ojR6RBbWThMgQgmHj0VshYSz2eEvGwqd1JGctcNBkJc
	WWsQLFQ3iVRD06D+wFhCB20kGbdtXB4hqlZgW1kG+UfuzsbXaigg4g+044sj8pUg9STTt3D8psg
	fjbrJDpcApSzxRDuUCoBhnx/yYSNBFu7lGnwf/DbUzIrbN7tfyQaBdtEiN+Kj2G9V/VpRKLPBsG
	ze4PU9ti7YRl2/dZbG4FMrymXYUl66oofub+BLVUD9Jztk+8t7bdDbVUbS3vI4JQcLeVar5MbZ/
	hv0LqML8hvXWPNVNFVcxcqInCkgCN81nL7yd1F74OfYw+6GLuMtz11Yn1lz+dsbAo7NM+ZYNkQQ
	oLc0NO2yDW71NqIxwF0KNpcePj7dkth4+QOU8oQ70sjXOj0Iso1m+vCEaAMv2zyv1Ls/UVK2dIt
	9F/bNtnNp3dZF24Olcu/Tpw1fURGIkDYneMaXqNJYm47W/ScncfXgudmPW5SX2ON0/wIrxiPxDQ
	rPA8eQ6KkwD/jLQlc1ppdqus2fKLdUsKx/9UGPPkps+LKJPM=
X-Received: by 2002:a05:620a:4451:b0:949:6841:60d4 with SMTP id af79cd13be357-94a827e0aeemr1342520585a.24.1796601747375;
        Sun, 06 Dec 2026 16:02:27 -0800 (PST)
Received: from zeppelin-x.sky (dhcp-9-244-177-183.gobrightspeed.net. [9.244.177.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f5166c5sm789111085a.37.2026.12.06.16.02.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 16:02:26 -0800 (PST)
From: Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>
To: Ananthu C V <ananthu.cv@oss.qualcomm.com>
Cc: vincent.guittot@linaro.org,
	sudeep.holla@kernel.org,
	gregkh@linuxfoundation.org,
	rafael@kernel.org,
	dakr@kernel.org,
	viresh.kumar@linaro.org,
	zhanjie9@hisilicon.com,
	pierre.gondois@arm.com,
	linux-kernel@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-pm@vger.kernel.org,
	rafael.j.wysocki@intel.com,
	okerixx@gmail.com,
	Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>
Subject: Re: [PATCH v3 0/2] sched/cpufreq: fix schedutil's boost frequency handling
Date: Sun,  6 Dec 2026 19:02:13 -0500
Message-ID: <20261207000213.13667-1-felipe.infante.de.castro@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202034437.39897-1-felipe.infante.de.castro@gmail.com>
References: <20260929-schedutil-boost-frequency-handling-v3-0-68de169498c7@oss.qualcomm.com> <20261202034437.39897-1-felipe.infante.de.castro@gmail.com>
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

Hi Ananthu,

Following up on my earlier mail: I have now run this series on the
same machine (Microsoft Surface Laptop 7 15", X1E-80-100,
scmi-cpufreq).

The kernel is a distribution build of 7.3.6 that carries v3 as a
backport. Per its changelog it also refreshes cpufreq pressure once
capacity parsing is done, because capacity_freq_ref is now above
policy->max at boot on DT systems. I did not test v3 without that
addition.

Test: schedutil on policy4, on AC, openssl speed -evp sha256 (16 KiB
blocks, 10 s) pinned to CPU 4, with boost 0, then 1, then 0 again:

  boost  time_in_state ticks   throughput     scaling_max_freq
         at 4012800 kHz        (1000 B/s)
  0      +0                    2426139        3417600
  1      +997                  2838657        4012800
  0      +0                    2423797        3417600

So schedutil now requests the boost step (+17.0%, the ratio of the two
frequencies), and scaling_max_freq returns to the non-boost maximum
when boost is switched off. cpuinfo_max_freq reads 4012800 in all
three steps.

With the caveat above about the extra change:

Tested-by: Felipe Infante de Castro <felipe.infante.de.castro@gmail.com> # Surface Laptop 7 15" (X1E-80-100)

Assisted-by: Claude Fable 5.2

Thanks,
Felipe
