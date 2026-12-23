Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997787;
	b=nbf4Fx7RMGDxKGJLOAHBIUBSVq/HScBYg8Epe0/NzorBhaYnXyKOmIrBPVnNo0WuinGw
	 JEnxBTzjdN57g/hqfOLTnXPy1F84kJP9oe0q8Ly4/32w05LMITOASTpd3CGOA13AHSgd0
	 21w87V6gglDK3hNZPUy/MpoJRj41vG0rHM241BHJIb+BLlwp4Vzm+wOVaQmvJoMHBDJt2
	 0Dbz2ovImuaH28F40922nklz9Mk8exuwLUNradCAgTbaRZ4EuJVanPZ+z6F58bZbaSBKO
	 bVlJQvjqS4bfwumUfqQc5BjKMB8LG2AE4fxfhJ9POug7kEUGvvgJmSrJRiiKTpQGaHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wAkvfmAVuRk5dtG7Sk4JqHNxNNW0teGsZWdishsh60U=;
	b=jU6aI/vORcK4R2KmOGCcpmED/ENzvw5dkEWOfOpMeF1VwVbjSaqNd8qpayhumh3P35sO
	 aWe5B8X2MO1lDMf6KJ53yGK2bmqRY/Xky1FDDlQHJbIqSQ0CZBBHlcjfGYTNXtUbr7fgl
	 FyANqoE7TVpNNvfTh6lApX3Bxv8xHAaAe+dtBW0RfisXRKxhtX3BVgB76yo9ckX+bppBU
	 eqhINVd7QBIS/aCBI/8ZZsAxdi/Ezxe3yDms022DPCCkBBDZ4+JRXVrIheeNVz4X34quj
	 BwMfNWR2J1EmdeYI7HSNcnqC/MOrywWIDNY6nzomXTFkVHsYP9l6ttczLKyelEkgP8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XFYbYx9H;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E70CA606A333
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:49:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E70CA606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XFYbYx9H
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-9543c361cb3so155013485a.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:49:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797997786; x=1798602586; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wAkvfmAVuRk5dtG7Sk4JqHNxNNW0teGsZWdishsh60U=;
        b=XFYbYx9HOM4cvHruT72JFE381NqivrGLLMOsMDkHtAS88dE6v3frUMm/bhbk/F1hzK
         LDS6Ku4I2w6o8iT8SgPq1eyrRUA9QnBpXPc8NCaUqNDZZZytDRy7J0vhG2ghjnt4la/O
         VFxewR6kltruY/yXD3QYLCa22i7RLRCgn0deqrdlki5BpYw0/m9RsDvElSJXWWvXE0VJ
         9SfeZ3Vb0VmRIq54M5EtAZB8PlT3IwUCSzsqlKudnL21ztkAfP5MoWqMmh92oLdPOcVR
         XX465F0yW4zx5FfBvetAgenEIr2Ba5R2Ox6+OTkgTC1R7enKu0dS8KtmJhjL82EclbtV
         uFVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997786; x=1798602586;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wAkvfmAVuRk5dtG7Sk4JqHNxNNW0teGsZWdishsh60U=;
        b=HHwI2q8kzwCG8xNTA86lH4YDTTZ56E4vDymNQpBiebaV6e1tuhdwOJxJgiSru1A+5Y
         hT1WcKS8WY86Z82q8mVI9qA+CjxZ8GmKjKA8HpJOelamwqbjCKzDnO+Nl4b20e8GBB7J
         ObGuscxbE89nPAtyZc3xYkmcGY/wBxqFGkr1L2+FTqJHCnA+HeImgVo/BbS69dXbNM73
         ZgmJrNIoiKro1rMDcJABPwxAlX48SugmWpkL9uPcWP9p851Q6KXY4EXcmr2d+j0qIFMo
         xued8A1OmPZQCTRVN4495MAqa2QUdMH3Q+qFI1YC8EODIok2CngMkMXpSvzm5V93vOYw
         l4BQ==
X-Forwarded-Encrypted: i=1; AL+hErEVasA5xhivPXT61XIA9pMS3gwHS0KU2h4SEpiv5EmRpps6pthHc3QNTHOLzAE0Mm5OLNFKll9K6juB/Ag=@vger.kernel.org
X-Gm-Message-State: AB4q+uHXBbeZ+iT7AqVTFrJpP2SHoBMhwbeFkFuzjMU3830b/3DvuBNE
	vjGrD5wnPJ6kE8ws2pz03FVAOkomVlehp/nDZP59hap43/Re5ugcTZ9BFa905stw
X-Gm-Gg: AZFdTZeadiORSI+mYVHU3xc5cNuEU+scukq7r3hcKCuiKUYb1HBB8ohIZGGKj1tQqbw
	VxZUJNh9v6/6UF7E8Rj5Uw7HGDrEXtCbmdzy8h8o747nJGhzbBvDFEVFRtQ6ZE6/AyHImhdZFPs
	U3qjYRkOLu3ixfAIxSqEibAW0weSsgSeywQrvZSCw4QPQyHbIh5MSMjfVl0KZVfGdqg89YSapuR
	+nbWoe8WLAYWS1oKCf77KrTX4sMV5zpq7ccFWgOp0FRGtsyGo3Jy+nQV7bm5o/GrddOMneX8s/1
	BlhAAIuji4vAcwN3UMOKGxI+DDKeRMsXJkUaAhSUUw02BS4iRvJxnCzh0JqpgwZqH2Cqabo01OP
	2Et1fa2UhLxAI9fosVsceNDJBaO6q+dylyRSu3E3fjG+DfaxnsyDvxF+rQmJE1Wlg9Bh2eRBMmQ
	xtdXI9xMf165ADgOuIt2uXqj2rjNBa8NV0adT5IDDJbwOdVytfmAd3/k+W4PDXRYqEY6CuW9qq/
	6gbgbnmwRaeOKl1u86onBK/SDHSzOzqrVxf9pnuLZAomBzjB1y/7VznYTxSWxDooze+2CzHW2OT
	Cz1RX5wG25KXa08RI71WLbuTB7WDSlwHgSVCs3vM149N23CUBubMMm58DDiv+h9e3hUn1xmpspX
	4BJqq9/J+nHfzOXtpVrsAOUkyaK6CFg5lqJaRl7nXt/Qps6yJJa3g
X-Received: by 2002:a05:620a:28cf:b0:94e:ec0e:b508 with SMTP id af79cd13be357-9562c002ba5mr747987685a.22.1797997785816;
        Tue, 22 Dec 2026 19:49:45 -0800 (PST)
Received: from battlestation.localdomain ([65.254.2.140])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df522e35sm952376785a.24.2026.12.22.19.49.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:49:45 -0800 (PST)
From: Richard Varone <rich.varone271@gmail.com>
To: zakinko@snowrabbit.org
Cc: almaz.alexandrovich@paragon-software.com,
	ntfs3@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	shawnq1@163.com
Subject: Re: [PATCH] fs/ntfs3: drop the mapping pairs when a file loses all its clusters
Date: Tue, 22 Dec 2026 22:49:42 -0500
Message-ID: <20261223034942.355841-1-rich.varone271@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223-ntfs3-03-re-varone@snowrabbit.org>
References: <20261223-ntfs3-03-re-varone@snowrabbit.org>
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

On Wed, 23 Dec 2026 11:03:44 +0900, Showta Ishizaki wrote:
> Are you planning to send a fix for it?  If not, I would like to look
> into it.

Yes, I am working on one. It lets ni_write_inode() write the base inode
when it is called for a stream. That already saves most changes, but
fsync() on a stream can still miss some of them. I will post the patch
once that is fixed too.

My patch does not cover deleting a stream. Shawn Shao's patch of 8
December ("ntfs3: mark the base inode dirty after ADS unlink") does: with
it, deleted streams stayed deleted after a new mount in all my tests.

Thanks for the quick v2.

An AI assistant (Claude) wrote the fix, ran the tests and drafted this
mail.
