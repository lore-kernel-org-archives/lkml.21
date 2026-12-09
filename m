Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796781782;
	b=nnMPVuQCdrpE6hKPX+Xx89pB5zpaeamwiOg6A4AdmDsgcAi5zzkdkvYDqxq5Y+B4L7eA
	 DnTFMAU0wdnbNG2ocKE4X9bRj0AHPiTDYhA+6xjqkMVzCWoIkUS/jF0cVPRVFLxZmHY5f
	 uTIs9ckqxApQ69xAQzCMui8f8SVtPQfEiaIdsGMDzazUeTUoDmUVd1uBByFpNkfTLdBBB
	 cDteb1/Hkd3DevtiErgNe/HDCKb2LFh++xVTUFC1m3wVvqO4sh427l1aRwFUwUeFpigvK
	 CLGtiQNIgGZGAVzf8CpVlop4ZdAy7G52dWpA+tSPR3rwhvVntJZj/H7St5QiAkzP3kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796781782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oXLSLWXe50SjGUs4BPoGAjo2ulHYtKzRwyjxS9xd2K0=;
	b=vjAYbxN/NoDMrgcTJupCtswgzS1BGPb8J635dHSs6ZvuBIE4tsnpUnRBUiYIWW2H4fTO
	 lAKswaa6BNQaJtwq2ZB0/OkScGjYbAi/3c8H328EeaAVYkOUkwPaHsjVI4VdGI7Hrm8ik
	 yGin0qDJp73i3FpgbaL6Fu/RZvX8y+UZHuQSxw2eKGZh6UK2dXiJUGzVyf5CE4HRnGMxZ
	 urJPuNG8G3ivZ1ksO6sTMs4zOaapFVrQSgqf3WhmmssGe40rODVyYhCYKgxB6708iX/ba
	 hNPLpT0437gCoVghW3mrsvqUZ2zOCjofQusZgXC355owb8jtghT9hk0zi4wm12caZjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Rr0I/gFW";
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43576606A320
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 02:03:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43576606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rr0I/gFW
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f07a960666so2427275ad.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 18:03:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796781781; x=1797386581; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oXLSLWXe50SjGUs4BPoGAjo2ulHYtKzRwyjxS9xd2K0=;
        b=Rr0I/gFWZvuAHeInGiFFGeQn+vIzUVtgqJ7jnD1no9dn27WaL6lqkMXUhSuctHL9R5
         7ARbkO/mJLsdD7nQTiX32Nt2t/gY6TLrn1u9qRFpBXP2WfTcifAlIDsot/Bgxhk6prlT
         /9xjctcUSUqzgj169k4F9pzFM/FYBZ9y+3au9OwH0qCN0dcBppmz/yNLCFYUg9tAqnnu
         y/QE+1N+I7GE46EayDwilZCHOjpfFmD8lsU/XCl9G1bg3ARD0NPOhsAa/oUrWSvAneUE
         Kaq3Gel8zT7wIyZbIpOoz7C5a9XmHW4pyL8DqzcmU3j9p0G8od9v7zwDeH1Rsai1EBtC
         SNdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796781781; x=1797386581;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oXLSLWXe50SjGUs4BPoGAjo2ulHYtKzRwyjxS9xd2K0=;
        b=Ep/kGy8blMe78nDEuBrlhb1xtT1r6v9UDd2Pxb9YkXkt1qHt6FMIvAziMRFxz+f+5+
         VcMx/g59YkMFPp61zv0QsyfSIccbbjY6CWUcuLhFzKqkEApn7vOmlBmLMhVIJjveo6lk
         rGpQwlwOePShmWjaXDqVCU1Ahs1kPYVHGq4ETarXKzWQhRGQYr/9vXhYCQ6Dqtbjbg87
         FddLF1phK2zZC/ft1tyGt4MOCSQiIqH0h/6koEA94u4Q0Ir/aefGzNdLdcIpJzCcLwIe
         kAtI6WHEdPMoXeVLrYmES+y4tU2grjRXFIP7vWvyChwXm2WWkbCjAPYBzINWUdxiJY1D
         OIig==
X-Forwarded-Encrypted: i=1; AL+hErEber0oJ17VCTPe+7RYO6ChVkVjTxB7ZApzPCXAwmcQBIVv1ZxPvj0MvNbjPgwBElDlKKqJqx2f+6xXFxA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqOrDfCoiWNBh4leqWYb79+DIzlcTbITgn/Wu6C+/M64zzeq1L
	CQkNWB5pk6stDOxLEcNsCBiEcZUDaM3ggyqg6/TSYeFF1QHeS22T7Fke
X-Gm-Gg: AZFdTZdAfX8LGLmco/c2jd4b0huKonGclbqDKp2d5xiylCzg7tp+KwzGPzYBvn2KRjH
	f6cPCGI0JVDWPfdVjs87ol0ZPrpFBtRLDvATuqsO5dE29WiKP+O7YJ6ks/w3CSlf06tkG6eU6MR
	TtuN2IUhJZ+jCYx9DxT8IN2RjXKXZXWn97u3PzVYQBwhnpl5ERkVpkVxlkyL7jlbKcmYQXSXqYb
	YcVHC0bMuyzxla4jRTjeOXHh79N238huYzLp3E1pCZVQYq+h6B8s3sw+6V+qdSPjd0gcQ9gZ2rC
	lNScN00u3DXT/pTMrY2GjZTAdckflULbgxRmu6eoZTiukvipfSGTaPtByO2v9YkjBt5qd1thtJW
	S3nAHhJQlBPv035UitVCFHHMcnjj9AJOFl7z8Mf5fP8V25dtSV7hedcyybPnCfsYvQZIWjzRmAM
	Fv+BRqxWV/FcjcDxII9/S8Ja3mq2MKEt3kBy8m1Z5sU99w8MKGkWbfwLy3F7QFTLWTOIYTNM4Tj
	BTmS/fRt90hHikvFeU1FYKXTqoZNr8yyVqyHYZk5sjWwP+cIiy6llApSm3QP0OxGSfkH6cywZnD
	BKUQypE4SC7tAUZrNdCm9BjDA68WRuILdKOhYWS6qKjSD/d8L/L95NfNoc21
X-Received: by 2002:a17:902:fc84:b0:2ef:d54b:fb64 with SMTP id d9443c01a7336-2f42c42cb84mr12053685ad.47.1796781781522;
        Tue, 08 Dec 2026 18:03:01 -0800 (PST)
Received: from DaejunLaptop.vivo.xyz ([98.98.232.245])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c5c64sm5054335ad.29.2026.12.08.18.02.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 18:02:59 -0800 (PST)
From: Daejun Park <pdaejun@gmail.com>
To: John Garry <john.garry@linux.dev>
Cc: daejun7.park@samsung.com,
	Carlos Maiolino <cem@kernel.org>,
	linux-xfs@vger.kernel.org,
	Pankaj Raghav Partha Sarathy <p.raghav@samsung.com>,
	Pankaj Raghav <pankaj.raghav@linux.dev>,
	"Darrick J. Wong" <djwong@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	Dave Chinner <david@fromorbit.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] xfs: check the disk address for hardware atomic writes
Date: Wed,  9 Dec 2026 11:02:50 +0900
Message-ID: <20261209020250.7-1-pdaejun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <89b558c8-2159-421a-a1a0-1a64c1e1cf67@linux.dev>
References: <CAGMCw4w8E23k91P1yT1n6j2NS4WGeDfe57AtuTVRe80WHJphYQ@mail.gmail.com> <89b558c8-2159-421a-a1a0-1a64c1e1cf67@linux.dev>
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

On Tue, Dec 08, 2026 at 02:08:46PM +0000, John Garry wrote:
> I think so, as if the write is aligned wrt the fdisk block and we only 
> support boundaries which are a power-of-2, then we should never issue a 
> HW atomic write which straddles an atomic HW boundary.

Yes, that matches my understanding too. As far as I can see,
blk_validate_atomic_write_limits() also requires the boundary to be at
least the HW atomic write max, so an aligned write should not cross it.

Thanks for checking this.

Best regards,
Daejun
