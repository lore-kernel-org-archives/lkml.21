Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796429968;
	b=ys2H5H7NKJxCYlRAj+G8c3ReNHUxLtB7x1MLeuEIRWNouqKuWwXtOpdJY8BiorujkkDf
	 eovycYVVnNwoQ/PO9bPFzxAkWrP+GnEnrbXWfbfDECC5TdtIJ5aFTUAorlYHuobvPwK1u
	 cV+eCRo3cPMq72rWodp1NQXS7Idnm21lLiO5GLo9ESwImmnB5WF6uwwQUSsiZfVOujODh
	 thPt3MCm8TkIoAoNXnZIFrZxqDcmavKGVsvbzks4Oq6gr0vSb1vpEtulBY/gSumazHqn9
	 yzw+48zPev3raJXFnlEm5xAMQLFBf68tMh0MXcNNEeQkK7uTrUnffXwk/CPoGxClD8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796429968;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=0juXx4Noh2KlO0jKM/ncsj6nWrf7QIRfFAdcE/2bLW4=;
	b=IKfUuUajD6tNGMuPXCm96iHYRcG5xMccfW4oPkJSIlGzsNZXFKbZQ5wzf6fEWqP2E35s
	 g3+81Wztup8v7tAoTeRzhh6v2mgHUBoE3waZDyV8Zh1f9WhJ37vSiecAV5FQ2DPCELJ/6
	 2r9nIo+8Ewe1Wpj+kbnMoBn/3lGFM6f0k7YDy3dxKFLHGBhUgZctrZqY2Hs1Enyw/nV67
	 aRHq3Mzkx1twPjPDJjTnuOzLBz9L5ZDKisRqkIgXXj7tVlbIgHwE22t+Z9R3sS8XuLEpN
	 8fl+0iJR+crcdfItqak0Pb+aFHzEjBcm+FZOVJH1npL37VLHEDC7zA5g1wz83M9aJmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yFOVMb1U;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76BC7606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 00:19:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76BC7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yFOVMb1U
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-387504e1934so1638328eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 16:19:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796429967; x=1797034767; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0juXx4Noh2KlO0jKM/ncsj6nWrf7QIRfFAdcE/2bLW4=;
        b=yFOVMb1U0/0pOFhw/yPptSnn4RW/3aj/hIiwT0ASiHoH0PZrj00lJ1LeERH2FQVYEH
         H1Y2iDGoKdq08ovWbCQznrVByjwEJ4hAVWhe7xg5vo36PSTdeZnAQYq1wvznUVgAQy1q
         LPUUhaji8KH6lQ7uRVNa+3UTGm+tRvRTWpKrPD16fs+eFbBTYk8vUq9auAaF+7cbLxEH
         +sMSJ9Nrgp50fl4E9wKWqNZMGjeH8P0AKJr6G6VQraWq10dCA8QU12+KaEkEk6NDYkWl
         sP1zFqnocZ9ouh5q+IFkUVfZzv69rJacmJtTWCGv0GcMjshR+BQewa9K5W5kQzkzShLt
         /0nQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796429967; x=1797034767;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0juXx4Noh2KlO0jKM/ncsj6nWrf7QIRfFAdcE/2bLW4=;
        b=Ea0mCIv24bvsFGjmyID+VN3hVRYPkg+PXvVDNZg3jKPR9j7RwQInrgk8noi2IuDw3M
         KwFsKPvNNQey/wjzdZ2uyRiRehDdvLmfG54x1Gg2Jmnamu1XnTbHQ4BYjkW2tzfUb1ZD
         TlE579Y4ySg5pzqYIlqwjFWNUHsPtg+8H15EN8cAUBUgwKiC7v0xZ/r5foAdXMLRnY5W
         coLCNXXxxJAFF8hNn2rR8cGEb95KCXwkYZsR8PU0t7T+M6KXnb8WS5JK3uujPE1tiQGO
         N1hJE/hzTrBUJFnzv4aI7AfwF4vzLBdzIlC4NNjHGj+110VBgYAj0p19cHulC82rk2hx
         v28w==
X-Gm-Message-State: AB4q+uGV2+CksUNNKEUNggJ/GrGJHD1UzJjfab6nbVJqAQYN0dmLpUD1
	0ED9/v0PtdKogWJIN4JHuWMtHlpePBYqm4FjXRFDcWkWzICJ/rfzl4lh
X-Gm-Gg: AZFdTZdbrBBea0b606ofk9wLrdkFdMmyRh9I6l+lYpNrEYBtmNAjXqnVrNdXaFJpBrG
	2RKd+b2UFf5p1sX/vhOebttQsEm1nxLA1f1ipVgathZLkobCUDxEi5hDtkg1xXZtrQazR8NEx3A
	vZAWVrIQmhxJypFxBMeK/F4qB8MzGZw7uaHQ4y9X0GrH6+CHi+AbaZU9LwMVmjfnoBDfg+06ivh
	TRX3oGRjX/zFTJuh5nxUCrRcNQBEqB1RjiCqVteWBUKs0+XsoArEOqFZ/Q6iAxO+5gnraM41oq4
	VxlxP/iJR8q7Vrp945KR0uVMrUUg7MVPgHr5wyMLaJbdVEd8CDdpuM0Wz1C8pZlDCIgrHNZf31V
	FarOfn7PxK9Px/GOIDKa42CyaWp6vVAgKNUCEv5yQM9Def6GuoQylYSCA/DM7Bzix1UjKzxISCm
	1Lsna1DhKTqxSiihEipaJT8NfqcbcleukQJ97xRCRm1jsaGAoEepWnxcsa0pmwZ75K5dDZD0paJ
	QpiwGOEwfdNx3RpV0VBGsbBYTsjovUkfkerwsPUYtDaPGjwRW9bmvqBNl19rthv+bAyI1iRRH6y
	4pl6H6hZp+rYrFiR2jyddS1XoDndFwkLEmxdZQ/kvewdBqbUibsmQWeIDT0JWaiukY3fnvHVaRI
	N
X-Received: by 2002:a05:7301:4307:b0:378:1191:43ca with SMTP id 5a478bee46e88-387521575a0mr3386817eec.18.1796429967433;
        Fri, 04 Dec 2026 16:19:27 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752204591sm13654346eec.21.2026.12.04.16.19.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 16:19:26 -0800 (PST)
Message-ID: <18496d70-6722-46b0-8db6-37b8d561ae1f@gmail.com>
Date: Fri, 4 Dec 2026 16:19:25 -0800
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
Subject: Re: [PATCH] platform/raspberrypi: Pass NULL as the unused vc-sm-cma
 result pointer
To: akafelixab@gmail.com,
 Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>,
 Florian Fainelli <florian.fainelli@broadcom.com>,
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
Cc: linux-kernel@vger.kernel.org, linux-rpi-kernel@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, kernel test robot <lkp@intel.com>
References: <20261204-raspberrypi-vc-sm-null-result-v1-1-a25cc4451bcd@gmail.com>
Content-Language: en-US, fr-FR
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <20261204-raspberrypi-vc-sm-null-result-v1-1-a25cc4451bcd@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/4/26 16:07, Felix Huang via B4 Relay wrote:
> From: Felix Huang <akafelixab@gmail.com>
> 
> The VC_MEM_REQUEST_REPLY call does not provide a result buffer.
> Pass NULL rather than an integer zero for the result pointer to
> silence the sparse "Using plain integer as NULL pointer" warning.
> 
> Reported-by: kernel test robot <lkp@intel.com>
> Closes: https://lore.kernel.org/r/20261202053807.uwQze16e-lkp@intel.com/
> 
> Signed-off-by: Felix Huang <akafelixab@gmail.com>

Thank you Felix, I folded this into "platform/raspberrypi: Add VideoCore 
shared memory support" since this is only in my tree and linux-next at 
the moment.
-- 
Florian
