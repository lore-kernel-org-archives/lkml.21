Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798551281;
	b=4UppHuVyIjlXSJ4BuK6ry2+bdBbkDQkLfJf0m+voZCUtgD3Y7uvP38iT7pPoY72prABj
	 iZMmyqBRJY1DxkaP8hUU+6u4rkndaEnogPFTQXVAftNEowuG5L8r9f+tOQH0QTA+UtGTI
	 eiIL6d70qwwtDIgGs9TagBD55laMmzofEYXQS41Mgl5cKA8nlyiXLpxvtTjRZXDKMNzwn
	 OYYWGNnL1Xf8AfxRdaFMlaCP6KxOxWPym0er0o5Fp9TR9tS4C1vXwAkKAj97Kbjy0DRHU
	 rvHdw0MX0oW3nL9zMoNBjEPnY7toyg02B4yzhyq6qFne06JrDScIDc9uA2g2yjBGsYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551281;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=1EWKpLzaxbv6kvOq1Nga1fihEStpyXNXrjSEdVEhDoY=;
	b=W7AFpgfzMSz5ms5UNYWnx0QDvFCHDDEkx1Vkrldo5IVk2YI2z0xico8PHOz5ErYXShV8
	 11acUIXjDxtM2FP0tuNUxxpX6C8XdRlaGajWccOJuUFkMeym0pxl88Tto/BGVOwYthWLy
	 ++nSZWeIKFaIumvptPNMQvGqMkfX9aS5A5pUPa8cdKua3ym46t/lQjC/SidvI+3WYzjWj
	 SuiFfWXovNa6+CyH8NYqrL67MXkKUjtJ1UPVCZGAkjm96jLtkRSd2yoVFm0upvZPcLU52
	 l7l4zPT4H3HaGMh4getDk7KOasQT8LR6reSUPWq1BI2d9tpWtJxVbxbEtNBTktI+EEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=OX4WV+V8;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D87C8606A685
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 13:34:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D87C8606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=OX4WV+V8
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so9186390c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 05:34:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798551280; x=1799156080; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1EWKpLzaxbv6kvOq1Nga1fihEStpyXNXrjSEdVEhDoY=;
        b=OX4WV+V8Wd+phTU89cmTXgWxKdqnkwZDwlj1cWB9cJ3y+DuGBk9oNZmYjZHcHmFnSX
         JevzacWLTDgJEBatLeRGScn9/6Nh1YajGdoOd7eM2C3chXphu6YcusubcDlI6vC8V4lZ
         +hRBzbrltaei3ZkZp4j0WZMjWbWY0C5ktIKfN8yENMfXSQ4lckTFMdB+b5/kZZnrAG93
         SpYyDKH1M22LrZcfGmambTKazgMhg5K7xvT8td5+SFgH3pdWA1qnPcBDjPDo01ZXeCW5
         h6Inqw3eN+hwzBVzsidKT6oZbi0oykSNHsNwd3QXTPDyCDus8sP16enK8GQdFsUeGfa1
         suiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798551280; x=1799156080;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1EWKpLzaxbv6kvOq1Nga1fihEStpyXNXrjSEdVEhDoY=;
        b=HO1Y1nJf2kI9rtFhHO5OPNqSDxEEJ4UzoxkveA9UGi5YfBC5njpIRh4cPts1rn95ou
         o8FTNx4ykuBGzXAOg2HGxXKc+YtuiJCGCtPvuSILO9/+3EaV+gf7rewi78McQg6VV8hW
         k0lJUg1aqsl/bFVIFXJAJWsHbTQGQrQkDvAppfR2Lj3Eq1ErYcnrGTbSCW3IqlqSoVnx
         /nqigFYz+0aeGUWRjXSYKFqO3HdDlR64M9Tb23RXK/55ZS6PUJTVQ+BrHeJSR2d0IZDk
         1CD++sBhdASZvHvNje/MdbsSR9okZEZkziU/OX9jL3R4d1xD9b6aoki5n8Rvp+0xkAQL
         LdMQ==
X-Forwarded-Encrypted: i=1; AL+hErG8+G81Z6jYFiEiPFVrl6wLASEg2wQJpU/JLpVQ3hrcxyo/h++J7YvLD3Xe0f1qew2t6Sf/zdoCPAGLLCI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGj0mgMdPSgeD9LKmBaPnveUF9rk3H+OQEyQ4nXqk51msxWp5zC
	0+c87Mn6UIzIgSYQ7wDci6DHji1/RPF1gnD6S0buaW2Gm2zjv5Z3YwgCKxsshc3Mc4I5IZmnT7g
	IGG2M7mU=
X-Gm-Gg: AZFdTZdXeeofSrfC8ugLeC+EDv+LGOiP8rxyovemgxVW+yiWTm7NeRITsiwogeFKOAF
	yVPXAnuWMk6vVTAzgEOykF89LfUQn+HDHVqjh8R3Duk1YrYcKRiWASdSet4peYjHxMbQENHw1xj
	/XzxNSD4GjACD8in0qJPQq/D3R91Pb2FO5MmvVcyCOqbRFQ66NFqCmsmupSuvPkTGPDQwhQIwLt
	JEfMoDlMyJjix3tU9SU8IlEx1ihd+VNI8mIQrH30OUtFHQK5z6481P5Rzb42C++hdCfT6jaQA+S
	lXG9Z1SKBjNQfBSWQXgGLDzmfvf1yzRH9FsAXL7zvRWVfUD56AH5+wTt4qQ5oYwOkVh3P86QIVW
	RH0NxWzCr1MC8uBVlxAMgL1AgHgqRy8UlV/TqalBBAzy5FpqJ27artE+n+H5UdwYXFUd2yeKrSo
	nHcI/bMGqaq4vFFS6oVv4DzsVqeFXgkVvnadz6qt8hkDe0vf8Aj3zmO79kbKzjeLk1ZMUFDZuOg
	ORYpYd9D0wLcFAHMo6A9Ngga72k+WjiQFzz4wr0Y0yCWZrRjrpjxvrvo40v7MrayTXbSpn5VzbD
	pU/kT9o0MBbx0K+NGdNJ7F3kYRBH/0WUp6kWC/tyUaXi/9KInP6dv+bQ0q6wPKO6GRFXI0SqEHE
	/NBb/UnBNDcI/ZJOW2A8/aUFeQLhoim7JxNzLomnESSSYG9nVy2b/nfkoXUE90BysSsOT/GlzWA
	==
X-Received: by 2002:a05:7300:80d6:b0:389:d38e:935 with SMTP id 5a478bee46e88-38b24320f86mr30662417eec.29.1798551279798;
        Tue, 29 Dec 2026 05:34:39 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm57652483eec.8.2026.12.29.05.34.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:34:35 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Dominik Frisch <dominik.a.frisch@icloud.com>
Cc: io-uring@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261227180545.76213-1-dominik.a.frisch@icloud.com>
References: <20261227180545.76213-1-dominik.a.frisch@icloud.com>
Subject: Re: [PATCH] io_uring/net: keep waiting when a connect retry gets
 -EALREADY
Message-Id: <179855127531.247917.4189870394914009800.b4-ty@b4>
Date: Tue, 29 Dec 2026 06:34:35 -0700
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

On Sun, 27 Dec 2026 19:05:45 +0100, Dominik Frisch wrote:
> A connect that returned -EINPROGRESS is retried when its poll entry wakes.
> For AF_VSOCK that wakeup is often not about the connect: freeing the packet
> that carried the request wakes writers through sock_wfree(). The retry then
> finds the socket still in SS_CONNECTING, vsock_connect() returns -EALREADY,
> and io_uring completes the request with that error although the connection
> is established a moment later.
> 
> [...]

Applied to io_uring-7.5, thanks!

[1/1] io_uring/net: keep waiting when a connect retry gets -EALREADY
      commit: f589bf8bcd6ec0e4df2251ceb02eece29b6055e2

Best regards,
-- 
Jens Axboe



