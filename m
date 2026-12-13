Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797204180;
	b=UoUKMvM3sUWxZ3IB36B5JYNxEQzxfqK54K8XXwKBKW8aiGlhngmCljvky3LLcJP5Kh1j
	 +jqwhMTzchXkAzZSVvOzMfOSbPwBSv/u3RmrPBGLus566ju3tnh8ModOsywB0Z1fK+0ic
	 EAOwzIRDLorwDWQ/CHZdLt9UO00Ft5V92kkQ0fCTRbRLhhhESKI6Y7WTkW8/CMECXDJ4N
	 QwRP0IMzUv1PKz8Rxqzd8E+paO2l5bNWbL64WqSJGVwRNZ7vk8rKnaSj+1lp333rlQ/NX
	 7Gt8CzL6RO4cnywfYksEbMiL+ZfKyQT1VGqZv0ZMcmcGr6v+UCuSUoZaLXXxlBjMDVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797204180;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:User-Agent;
	bh=vqxPmp9MBroOuk4eqFAQMM8NJ4M4pXVNa0Xbw21YDJM=;
	b=LOWjT/QKf41S8HgXGi2pq58GUUVJxy7ZkXji4aIVR23j+zFMTlzIXYoqjDn8lVCrwSz6
	 zv/sIyG9kcHcRNXKcHvqFp8EW27nJ325ITrhxnqh+XOP0dmact21ESWkFRhB6u8urAdh6
	 W0A0kk0rZBZzP2YtHeVbuqxpWjmwwduWDemMRs3aFtJqzslJbpK//2lXIWlV7QPzuMnWu
	 xRl0vRWY917vq5HjrqA7zYcoW3mQqKI7GHjwrgSXk1SGXZL1yzVhZbDKeINY4Y5F45sfN
	 LLtI6rT6DESo12LP51Ku3WTNood6/lvbhm5smSwpDtA7wLtweR3rWHICSoOBztBmMAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SQsl2oW+;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50B7B606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 23:23:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50B7B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SQsl2oW+
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so2893365a91.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 15:23:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797204180; x=1797808980; darn=vger.kernel.org;
        h=user-agent:references:in-reply-to:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vqxPmp9MBroOuk4eqFAQMM8NJ4M4pXVNa0Xbw21YDJM=;
        b=SQsl2oW+ja/iAuEiHC4F7TeNaeGi0aPmNyAgYzUCX5D9w8T5MpayN1DkPZnVYZCgWz
         Mz8H6GIfrobIYWQ3wExuZpDnnWkzX0PYhkZSC4j47PkcNLtv+EyWm2WssyJJf210yvnL
         xyqzmFxvambWU1PsIvKQ08+fWjr2aW6aVBhv8ipWyrxR/adswzGXLNEyBztvWvw889bQ
         t+u8z/WJ2Bl8UIC5XArb+o3nTiL9L87JBhG1PNXsOtbA8enIFWyHB1XCbX1ihXw4B1Rl
         yYyEq/eTgS9gSldwEcMzWcFVqlvRVTV6O32Bf+ieTDybpkrdKwbcX42CGastWIQEIMRi
         WccA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797204180; x=1797808980;
        h=user-agent:references:in-reply-to:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vqxPmp9MBroOuk4eqFAQMM8NJ4M4pXVNa0Xbw21YDJM=;
        b=ylDmOqBuKqFsI+uAvyU4wYkqs16Dyf/tH5BCsXr8VFzMT8celbx9OJfm7kJWS/1yUi
         Rh+Dy0FrjMobIerltqgXUuVKN0MfHb8M62L50rTqSKIkNDzAiggMoYk/lUgd845Q4dN9
         IloKJS+hU4tKutMiFou/czQXYzgg57gYMVoyYanYOZClJQbrLV8DSE+zKSoo+MOkwPJl
         stRqepqo3SgPmlDstQj6D9LWOi5c5laVqg+EFNd8CkQf2WelQ4WOGGdcH2SxqxKP7awm
         Ar1i1CaDu7Qo0H2r3NxNb6Ck1giui5gfDz16DSeRAl67iGg+MhmmAMvCftN2I676tKTa
         BObA==
X-Forwarded-Encrypted: i=1; AL+hErFOwPURrDXV7nJRunV6mLpbYwn4rGs65P57jRf4apYg+jm7gELo6Uur/1iBtxAN0cNi7LkmpfyTvqyg0kQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOwAvTbXkZ8lzeYWUbgRbhwxDilrC7SCshEozBsvPsmhlZBwaa
	nQ7lcfSoXwiQHIkv0OPe1ekxUZbe0Jc+SIH143TR0xlJlMvi2O+MH06Bc+xMxFo3vZc=
X-Gm-Gg: AZFdTZfVp6xNPdlWZcRpot1GbmSv8GUaiAMCbUUz8sfnZDGe1YqOa3Z8WJeMLgvyd/Y
	MYsZQPRInqiv+F0qJha5tnSfRgeBIhzm6xZ6kZIXbe49EGDRAsovakE7EiyM9zi5tFdx1SEYb5p
	GAJtYcUYjqb5s6abEoVTOAzb7/d589ZTcLYcuhdCGz83mLynHdB2JzedR+UjVrwOUhn3BCH6jeG
	t4yYkWhbS6ONcSNonR5yed9xl2BxHKH1XEZeuVLVazNciuCMiiHKhatAlqWkWDGM8xugG9bhMVu
	XXQoXHAciFUOaFEaLAdKiVS5Y05FV9JE8A1ZdWAw26AqoCLNsrGM9rcslX6ZG80mluom17vUB8U
	DiT4UWbN0/hlf9YEFjHSzEP2QkHZBEkKv1MAv+v3sNd/d9eQPS59qZQNOjMJvzGYjhs6dx8eVvp
	nlFg0L/i4Z+na76s2457fvCubr4AZAnew7rBoyAUqWpI/XAhny83h2CfTF+q3tiS2vdYU9uFyx7
	hsEGfZkUj7RAOdqvs5rtnkhQ1N1MpkFF5fEvjkeQQnjmiGhsqLKY7RdA1UVzmmA9mPrF4lhD320
	9Yxa57t/11pNEd/5JstZfeW41yewJOAEjNozUOdBdsp2aZosQFO51nPXhkE0KC9a9F+krjoKz1+
	y99t8S0PN6SqHTI8GYNp+egdpVhQqJbvV4yFxJUeQ
X-Received: by 2002:a17:90b:4ace:b0:3b3:b636:5643 with SMTP id 98e67ed59e1d1-3b8dcda692dmr3260853a91.8.1797204179649;
        Sun, 13 Dec 2026 15:22:59 -0800 (PST)
Received: from asus-ux3405ca ([2400:9800:158:7bfb:5e53:be36:4fe4:d14d])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea457508f3sm1908038b3a.56.2026.12.13.15.22.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 15:22:59 -0800 (PST)
Date: Mon, 14 Dec 2026 06:22:54 +0700
From: Muhammad Huda Nugroho <mhudan21@gmail.com>
To: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jeffrey Hugo <jeff.hugo@oss.qualcomm.com>, mhi@lists.linux.dev,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] bus: mhi: host: pci_generic: Enlarge the generic
 Qualcomm IP_HW0 rings to 512
Message-ID: <20261213232254.lW0-w%mhudan21@gmail.com>
In-Reply-To: <20261129175239.Kyoce%mhudan21@gmail.com>
References: <20261129175239.Kyoce%mhudan21@gmail.com>
User-Agent: mail v14.9.25
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

Hi Mani, Greg,

A correction to the evidence behind this patch, while it is still in
char-misc-next and before it reaches a release. Nothing here is false,
but the causal claim in the commit message is weaker than it reads, and
I would rather say so myself.

The message says the 128-descriptor IP_HW0 ring "wedged after 30-43k
packets, a few tens of MB", and "nothing short of a modem reset recovers
it".

Over the last two days I ran the unpatched 128-descriptor configuration
on the same board again, deliberately, to answer a separate question on
Steve Meek's RM500Q-AE burst-mode thread. It no longer behaves that way.
Roughly 65 GB of sustained single-stream downlink produced four downlink
freezes, every one of which cleared on its own in about 40 s. No hard
wedge, and no modem reset was needed at any point. The old wedge used to
appear within a few tens of MB; individual clean runs now reach 6.3 GB
and 4.5M packets with no freeze at all.

I also checked the obvious host-side variable. Receive steering was the
main suspect, since the wedge-era runs and the recent ones differ there.
It does not account for it: rps_cpus=2 ran 2.7 GB and 1.5M packets
clean, far past the old 30-43k-packet wedge point, and rps_cpus=0 ran
the rest. Both settings now survive well beyond where it used to fail.

So something about this board or the network changed between October and
now, and I have not identified it. What that means for the patch is that
the before/after comparison spans more than this one-line change, and
the "it wedged, then it did not" reading is not as isolated as my
wording suggests.

I am not asking for a revert, and I do not think the change is wrong.
512 is what Qualcomm's own out-of-tree pcie_mhi driver uses, two
profiles in the same file already use it for channels 100 and 101, and
the cost is ~27 KiB per channel. The deeper ring is defensible on those
grounds alone. But if you would rather amend the message, drop the
causal sentences, or hold it, that is your call and I will not be put
out by it.

For completeness, on the separate question: the stall this board still
shows is not the db_mode wedge Steve found. At the freeze, db covers wp
on both hardware channels, the DL event ring is empty with its doorbell
already holding that value, and neither the channel nor the event-ring
doorbell written by hand restarts the downlink. Details are in my reply
on that thread.

Thanks,
Muhammad Huda Nugroho
