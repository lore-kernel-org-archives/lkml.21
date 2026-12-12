Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797104470;
	b=kYfNxLnsVddxQvbn/JJM1z+Vy+UULCkrQDQtSDOzeqEQb3CoQhXmFg2VYZP7T8EgtUay
	 Q8gqBWDIHgbBCRQ1+6/WDF8MS1sTRXn6CUfCD04xOM4O79OBfNr3bOLA7Dalfu8Pos2IO
	 dlIofuHdqmPrar4xGDGGuPRUVBt343d+bpKByEJixYhQiDj5jAsufVqDHxrduFwgKEVQM
	 Lkye4sqwEYDVv8nK2Dd8DLKpeb2xSNSIbuED+5rDOI7y4wvd2dhDEBxLZCySkfuZx2BY6
	 oW3Mfm5xBoGtTP6t70RgJhFI9B3QhqMDp2o+i/xzrX+yhi69lP5E6AyIRByHwAby2JQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797104470;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OAD56Q9TPOMrMcSt8mAKq9kFYVFhgc21yXyJgiman+4=;
	b=m8O8BrB1OEsd/ycXWGjK/JIIS7XG6INfjRD1AgAIobgWp87fLveX89IF4e6O47kBQ7WZ
	 pnXpyY1dIrdFUryXYLsEoXMMyD4PmLKrYW46UbZhF+w///MMEGVW37/lKyjam0Ip6bV7W
	 37XxLZdSjXoyNOjZY1LN9kM2UMi1lLA10pvRsIz2PDGDE6qEZBpRJmnysbRMVckH5o17g
	 B71SAgPMeL7AWgr2508cBw02s2mluyDGuNsH5asLBe2v/coKfhUI26Wsv2ibepH2qJo/5
	 DZ/l0bn0k9+zVAlIApm/reNZ4M5NyW1QuEKersGTOnqKF06AKjpLmzmW/8GU0ekq5MA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lxHLEuoR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69A6F606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 19:41:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69A6F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lxHLEuoR
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-67dc7eb1442so1827201d50.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 11:41:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797104469; cv=none;
        d=google.com; s=arc-20260327;
        b=VYTiL4TcHJkz+EXuXFzo1ZJ49a4vCrQpb+yge/HYEuwEUyeniU4oQQURSacPYIsbwF
         JKKnmT+4ApQOS2+DJFiFoz0jCKDdehqcFW3WA+7b22qQrcdhoNHCIgGGZHZmQmi65d8m
         O5uTeMD+GVydt5dY0GKCN1J9aiXA75U7CI8Km9W+3M57Ks9YoiRvAYgr2sX8MfPUOUi1
         fMCgchry2uAKfJhumz8kvDdgAAtLaIkFvXccmVlOkLRcTBlWo3XjeapCKpz7ZfYV95R2
         CajVQ3R5Wyjxm9GmE9+n4XVBHZpfZ/PAAjNhlko06c1WqYScT8bPRdlf1GVRaBjRPBsp
         M9Ug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OAD56Q9TPOMrMcSt8mAKq9kFYVFhgc21yXyJgiman+4=;
        fh=MK8igWSkv7p1V3zD11jpCOSsmh68CjPoCG3GdaD3ffo=;
        b=h44xUXMbc1nGvP5ZbqaJwnlVGSfBmsv0g1a1zjIxmU3QE3PYXrb3UG+tWZbO5uMooR
         KwgBz5quQyyXxsfH8wGLpA2noNYRHNHOydPwHdYz4+ZsdmEj+tVY7CEQmjQRx++5T7w8
         yJz4KOkC4c/UPm2Nu/PtSldmSjEKhzx5QOnekDyly0hzM2NB42OAWwBN1MAq8AQkxd4F
         Lwswz5O0VtVK86opzkEiLIWxxOPhpGX7J0yZRgPGd2NNfVi9gVoXrNz9Emgm44KYrJ+v
         iyn4xs4cqV4y5xNaFQz61zWYBICV1vknTbgCIKx4PFOF8IMmDx3ieH1Fod4bNmKG7011
         kHFA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797104469; x=1797709269; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OAD56Q9TPOMrMcSt8mAKq9kFYVFhgc21yXyJgiman+4=;
        b=lxHLEuoRSr8sc7+tt5sHmFKRk4Df2SRW/qEwav/7KprYh7xripgwC0VnmYu0iEU7xN
         YqZev70L02M6w+s03lxxgW6gInLHb4UeqimgGjd5r1ZdkxHGAfTEQ6+XohagSNGQ1mjC
         nt8xRd90acwqtL2sJG+ao/kOYkqF/6jDyD4V0f1UYbXPA1L8n95lQhZb0dCHZ2LWUpM0
         scP/dwBQpeZhIS5a+ex5W57sU5DlfCBW/Fx8J8TgYzJn5XdeJxLkvG0YracHN86vIj9v
         081Qz5fQXq3UbhLcKSjGqM2HFgewzLFSdOjw4rIVy6dZBWmXKRIX2ZY/+c4qcJKOwtMc
         tzFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797104469; x=1797709269;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OAD56Q9TPOMrMcSt8mAKq9kFYVFhgc21yXyJgiman+4=;
        b=ILm0foDxLSeo+vVdcl1oj2C29XqvTsg5/d2BWXT9WWFcLlUU7mvkSBCuC8jPtFXoR3
         fvgSQHcKkCKpVjYJ6+cpPwWbLfj6ciMiNP1TytPohXrtJDbey6rt112cbXuzM3/7kBFA
         n06D84zfROWQbiO8zsNjmbo8iofnAEf69qruSK4fpU2NtEIaC9IZmeLben/xlVVL+8uE
         poRqEGGGagKWhcpBErylHSWbnX2gLRQPc8azo7wsc68hT9vNzOFxUppar5CioAdBJqqZ
         Ckra1tVFndyGD5YEcf9B2ta+xKFNIx9n+v5di15Q5e3mS4CWuq+/5kY06EqQekfBm7RH
         UxXA==
X-Forwarded-Encrypted: i=1; AL+hErG0KiA4f+iQtdzL3G0nH8PeVzr/nARLCeNc/G+qngVt4p6bVGx3PVEbenI3OezqSQfMYpAQ/nyhgHNmUvM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBF6NJpu7FIMa/4nagwbNtAbQliruxrwvf3BzJ/IIBT2LXsKsb
	DieiBVU65fkdMNZ5EE1xhEpjz2g/CfyHjxYyXH74oPmJ8LP7gx0SgLPnqB3mydH3EmrUx2ew1D7
	ypJmxA8WzG5sq1IJ6gZQaDcxGfHD5fHE5VaUz4RQjJA==
X-Gm-Gg: AZFdTZf/RmxLW3SraJRXGl7ZBIpBOrrgFssK1Oh2kD3hlS0obOYN96fwnZ5gVlH1jnh
	QdlZydkPSnkhi6umAINawEPRMlDQxOQb1lEONea3gQnP5ziFJBKD6bcZs7wdZswVpR56US+xo2Y
	7JAfjNhnIGq3PbQBOLwWzn7HJ48wtrsAFGAnygscfFBAEMNbu5qX3/ZQDYQnbvWRFEXkSWm51Xz
	4d0CmY+XI0wveHBddf9fqZDEZ48PZf3XILnzE023arrVBIpjFRwZPZnXB7WL3teMTUj2T/p9DII
	2Ov6YUvqIskEIy8VANSVHAjeQqUl84HT+V9Um0Ru90eoUo10fW7HDJYlYmYGxQwl5Ye85ihA4zd
	44LmEG0j8eXD0vB5dalWRS7zSZcaArJuHCVqjjwj5LtuaN1fYLVZ+gWbojw==
X-Received: by 2002:a05:690e:1341:b0:67d:e4c3:d850 with SMTP id
 956f58d0204a3-680644f86d0mr835604d50.80.1797104469297; Sat, 12 Dec 2026
 11:41:09 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261101194814.188536-1-asiyee994@gmail.com> <0e376ae141a7b8308af63f7c4e3bbdf3.ndokutovich@gmail.com>
In-Reply-To: <0e376ae141a7b8308af63f7c4e3bbdf3.ndokutovich@gmail.com>
From: =?UTF-8?B?TXVoYW1tZWQgU2FyxLF5xLFsZMSxeg==?= <asiyee994@gmail.com>
Date: Sat, 12 Dec 2026 22:40:57 +0300
X-Gm-Features: Aa3M54o1nO-dP0K1zQmGUtmS1Yo6lCfA1ntD6Iablmpj0PALpCLNc9FOdkyiH2s
Message-ID: <CAK77STATw3XRBUDBf-yxQYd=Nvins2ue8HgNGDaXgW=rs+gA=Q@mail.gmail.com>
Subject: Re: [PATCH] selftests/ipc: Use IPC_STAT to get queue information
To: ndokutovich@gmail.com
Cc: Shuah Khan <shuah@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Nikolai,

Thanks for reproducing the issue and testing the patch.

Would you be comfortable with me adding a Tested-by tag for you in v2,
based on your 300-queue test?

Thanks,
Muhammed

<ndokutovich@gmail.com> adresine sahip kullan=C4=B1c=C4=B1 12 Ara 2026 Cmt,
22:26 tarihinde =C5=9Funu yazd=C4=B1:
>
> Hi Muhammed,
>
> I reproduced the failure on 4ec72f133408 (mainline, after v7.4-rc6),
> with the mm-nonmm-stable cleanup applied (the one that makes
> dump_queue() return -ENOSYS and remove the queue before skipping).
> CONFIG_CHECKPOINT_RESTORE was enabled, so the MSG_COPY path runs.
>
> dump_queue() scans MSG_STAT over kernel queue-table indices 0..255.
> With 300 queues already created the queue's index is above that range,
> so the loop keeps the last msqid_ds it saw and the test fails:
>
>   baseline:   not ok 1 Wrong message size: 15 (expected 0)
>               not ok 2 Failed to check and destroy queue: -22
>   + patch:    rc=3D0, no failures
>
> IPC_STAT takes the queue id directly, which removes the failure. Your
> patch still applies cleanly on top of the mm-nonmm-stable cleanup; if
> you resend, this 300-queue setup reproduces the original bug and shows
> the after-result.
>
> Andrew is on Cc because the cleanup touching this function is in his
> mm-nonmm-stable branch.
>
> Thanks,
> Nikolai Dokutovich
