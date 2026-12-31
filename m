Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798742287;
	b=OywCdcvDn/J3or1e5gUL8pIVdxn3ugp0WyjOQ48pEMrjXgbIXDq0+u0NErgJrSpJqlZq
	 Bh3ikn4soIY8tXepvGBdhqSOhLpPfEdZT8/Q0SUkZocYZTQfpraD33nkgysBjdflynNOx
	 nXWmXmswi5sMFMd+2DQxJuwp4W3wIe27IxN/qcze7CMsGIxqbreSGzm8kEkHsx0PEk3ze
	 oTfWSDxn/Z70xfflLwObVKbc7p6Y038UWMyQr7SUvbqPY3iBip72SBA2N7dBX4TvlMmL8
	 yKDHLDKN3qj/vyIWeMuTZfqqLrXMC/LT6iyNEVHo7HiKwnQb3E2Bzfcubd0sHLWVZ2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798742287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Date:Message-ID;
	bh=BWoO2V2UZHag9JuDySxripRZrS72rZepyK5bGXORFRo=;
	b=RHjb43DakRDAJtP3vhBq7YLd4uGYCflG9Mg6uKuoSTO03pT9QZHV0CkQMKrIJ3jHymbg
	 Qm2yN3A/GpPAlvPhAcmQ2msQwTGNX9l5W5omc/xLS/W6gU5q8Zkt93tjMLb9wwA6afUqn
	 UsYwvZMkn7hIXI+qJEqYQj+yVq8gMT+fjq9eiTinkb0Oc9HVWHaqgJX1S3d5sj6a5Pdik
	 xITteWomHDMp/hLSr7/3NGtGXUWW+kJAg9MmRL7g0HWb0Vd8mhA/uLUywtC6DHhCLhPmG
	 HwzEGWtCgkvFA73mcySbh6riYZtF7TAHaaoj2jD8r2xsQO3QiNZy2meOByvL947MDpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vXA0YMl3;
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01BD3606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 18:38:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01BD3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vXA0YMl3
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-56078cd1033so124598741cf.3
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 10:38:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798742286; x=1799347086; darn=vger.kernel.org;
        h=message-id:date:content-transfer-encoding:content-type:mime-version
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BWoO2V2UZHag9JuDySxripRZrS72rZepyK5bGXORFRo=;
        b=vXA0YMl3SbcSCrGGc6s/xB9nAhNV/r/3sk8ItLuNP7Zerq26AWcKYB2YCXLXWbd+fn
         Pza1CIYpO5aFpnwKijgPCs5qY17aJHTCT4cT17wfltKDMo809H4q7VPOUnBpIXxZEZj2
         frhvAY7oVzFxtqRGc/2ExaW3F3jbBSOViKqZEnsc9UlLeFFPo+owkkqL8+rN7C5PkYUx
         lhjoHoOmFL4K63LRSqKVNa5IT2D5ydreE+LTTGq8RQZYx7UUAg2pjBdQv8qHTCCJKR3L
         9d71pCE0FtAMHyxyKErppD2/nwfOzYwfzbjRO5M/euUmi2ndnlwLvtitRCji3Qertk4r
         TutQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798742286; x=1799347086;
        h=message-id:date:content-transfer-encoding:content-type:mime-version
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BWoO2V2UZHag9JuDySxripRZrS72rZepyK5bGXORFRo=;
        b=SC/WfDRVPa1/dj4kqCz9V/H3nKnGn6A+Ye1QfEjhcshHnmgAjfAm2hUtRK9CRHW/1D
         BwF6pS7oELE275sjFp2XoAQFfpVOL03hlAX/ezQ9VyRQ9ghgy1aAxx3bYi2SCJoecBfk
         jKKBBhMgPMFH48jBHHpkMEixFrclMSx3dREsSSrF2tmyDhSZDOq6lbSq3aToWqnlA9ft
         4dbBj8WXinmStrCbjHBF3yOt1PWOO/Bi4aKTPssrVOauubs4xGPRnuUBSYwt7FdRn4r5
         FwIbQI2zLoOq00q0q/zGa2KHB9VagJSdEyR9xpsUXTP4rcYV4YVGxIY703xLUHHeBNCr
         mtSw==
X-Forwarded-Encrypted: i=1; AL+hErEk7915mnKCcHjmvZLOyq94ELU/jPrjTZtrT3DIRXPzAerKSiEZlwmZIjy2S0IYKQCwRwXLQ4SKbLnVFKw=@vger.kernel.org
X-Gm-Message-State: AB4q+uENPCKo2l337uSr2y23VzjALohLDatd+tzU3c5jAq6i4s8ao4gw
	sY1C9Sowk3W4YEfDYvS2yWRlxR/Yz982FpwpfLju0kwws0h2JNGA/NSt
X-Gm-Gg: AZFdTZeXIKpmKvALpkDS2T5BxK3PmhofTm2Lgx16wJo+yoq1D2kt68t9nK9FjUv7hGx
	AOnBpPt4xqTpcbf7bMxutRg4Cv69UILEJ5a6zGWqCL4M+zf9Jzcj6C3ev9OlGL1FPnyhps2EwEb
	cplnQJs44gxr4oohXBwFtkMIX7J6b5vfux3fzxM7V6ecTg51DgojyRs8yFWbWFgIsUX97k8QRGO
	SVua+TlY+15XptyX/wR4R2w2Wo7VIo9z9Q9qWY1qWZMxJ2/DozqR3P5JlY9h5aop8puKr/HYUue
	S7ugMVVFO72/8+MSkEaaQa+2cOW1myRIT+WoERXFBbsjsN7Q8nP0SrP2xjbCPjN6NWeRQbRhgst
	Hbv2qr0Ml4E42/oVwkjc+azrol754/x+BrJbZAMHzWu9/iqns0MwCDjdyaGLI/I0AvKHiCofafV
	DtzgWipu3x8Di649KxSEICpvquUI2IPGX08+kJ6HKPL2oO7crc6zF5N1OJdWcNmxmCfz4cIo32i
	QB4Z15s25LSw/FF6jOCpQ0WJYFGaxCYkuqDHCQ8jPY/uAtRhvRNXTqgsA98AE1e3ocWLM/Z06qP
	sF2G2b1KmRtTVf30AzQJwCH/ZTBuUhXIYQ1zFanpIrkk4H5C385L14GYSMramHyZ
X-Received: by 2002:a05:622a:14d0:b0:535:266e:f121 with SMTP id d75a77b69052e-5608f3bce3fmr549539211cf.1.1798742285890;
        Thu, 31 Dec 2026 10:38:05 -0800 (PST)
Received: from [127.0.0.1] ([149.51.52.177])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5625aff912asm19063851cf.18.2026.12.31.10.38.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 10:38:05 -0800 (PST)
From: Ahmed Al-Mansouri <engineerahmedmansouri@gmail.com>
To: David Howells <dhowells@redhat.com>, Marc Dionne <marc.dionne@auristor.com>
Cc: linux-afs@lists.infradead.org, linux-kernel@vger.kernel.org
In-Reply-To: <179846907141.975.320628451168647309@gmail.com>
References: <179846907141.975.320628451168647309@gmail.com>
Subject: Re: [PATCH] afs: zero sockaddr_rxrpc before looking up a peer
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
Content-Transfer-Encoding: 7bit
Date: Thu, 31 Dec 2026 20:38:05 +0200
Message-ID: <179874228520.1004.1891897413837774251@gmail.com>

Tested result for this patch.

Control, same tree and same config without the patch: KMSAN uninit-value in
udpv6_sendmsg at 130 s of guest time, with the origin stack

  rxrpc_lookup_peer
  rxrpc_kernel_lookup_peer
  afs_merge_fs_addr6
  afs_parse_text_addrs

Patched: no report on the same workload over the same window, 2 min 3 s of guest
time against 2 min 10 s to the report in the control.

Both legs: mainline v7.4 at 87b69755cfd30f028f8f8822a7f1ea88036f7d88, KMSAN,
this bug's C reproducer.

Runs: https://github.com/engineerahmedmansouri-cell/fsfuzz/actions/runs/53013884878
