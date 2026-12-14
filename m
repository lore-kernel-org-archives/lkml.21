Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275887;
	b=NNJ/6lnqI1S7or4d8XGiCHJ1eZHs7RhIzP9LOCDC/B8Q4o8Fsx6sAiY51dE/whqptFAI
	 I87oAhEGBJ8EmQhYEeYUjFbqzDTalEyebh6d1nzGLmidW8BczYh9eJJjRDSmcRAPCqzU8
	 Nz9kRMe3O4u3DY+u2z6ICVSOKMs4qatw73La4PUQ/Aj4H6Q0QpymtJwLEWqeo7NTTLOGD
	 3yULBJ//wVqzqyoeftkF5yVv2PofS3gLyqL7HstvDGWg8tdsSZX3f9QJJiJyhVbLaQFTu
	 vM18A+7y9/n7WCtXzUYNpfvtYZvElloSXNq+4XaE+o7qZIZrAtF/syUZCAOhpCYgT7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275887;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=J/xKoaswNQ9oxDnNcKEfzKZE1nsi77T66Xp2RiRLuxs=;
	b=Mv+QfEGuWELzejxHZCWPnESh7XoHm6V+U87ZvzsNakfXsTsdzK5xdMtVDaQrD1spaanV
	 9PT0TdJXdtHaiN7YGB8hmnpVI8MPvPYWTEVZfmR57mYgyYi3B8ExTo3G78aB1whyrpz+q
	 V0f//7iuxvzy/D4D4eHgAW64egiwtVI3jhN2OweVLMZynWT4hnkNkl+TMXSYjb4eWzz3l
	 4xS8xMii7loOwJ/t3+ohvDX5cZSknYSYWhPNGO+hjizEimv7JJ1nyoSUs4zN9ThCp8bxB
	 GJhPGde/rAX7aiBooYH+iapa8J1kks8oW28VjXQ18H7qaU379HpcX3vsTdJ/EzQTcbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=cxXp3z1r;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC73E606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 19:18:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC73E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=cxXp3z1r
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce1b324c772so779321a12.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:18:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797275886; x=1797880686; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J/xKoaswNQ9oxDnNcKEfzKZE1nsi77T66Xp2RiRLuxs=;
        b=cxXp3z1r35XTyI4XT6Ei+MPFEPW2In/xagaZ0VkQlTveVZRTFEAyQEu58bKJK6GW3U
         QkvT4Kdh9qbx+RcMqTeLd3E1xYG2+GK8DRGRW/YOiwLu6SCGTahChZvvSr6N7Kon9Y8i
         ruZCQ/TB/hW5q9qUpk5I9lu2hBCmWZyHgcMyUkTeu8lh5EeuGzrze4b3+85Uu55ZO8mQ
         VTQRQWLTwebIg2l/LNVRUlEYX4pl+Q+IG9ZiPyFouGs1mSGRAjeWHQqSyeynm9uGYtV0
         zk57KmWkqZOrMJR9RTgvTzgjliFS0DLxlNte3Da2OPx3lDDuSxdBLhK440Pij3GNktGe
         twxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275886; x=1797880686;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J/xKoaswNQ9oxDnNcKEfzKZE1nsi77T66Xp2RiRLuxs=;
        b=s0ukunpXsR6y6vMZZ8SdPziiajzuJaHz0qJqhiqyQj4n0kUNpJJNq/j/INCPO0WCJ/
         +XSBKqeXtV79x/P8gZeohxPdeM6wr3en1ySHvQnVNBGV1oBSXRjMwWdBIb540CPR46i/
         sNbTzZ67l919o5rgHFQmExpjlUaPxQXiNpvDZYAoGStUCCBBC2UcfOAesG0ErMp2FmR8
         bVYw0t5iMjY0nbwwiJWm6uUncNm8BMmUAunwfU8AZ4h+D3xPWE6kHy+ohdMOUAgnSfj9
         NbX/oXNpuWT2hMOAe1mKualFYW70eJP/+8YU7aWRsUXu4epKYS1I2WeaulGcCrF8UHNb
         /i/g==
X-Forwarded-Encrypted: i=1; AL+hErEFXEVFykIjXtF0kei5Pi8JuUmQQasQrQlhKU00/CBfDXQ93SRiVvxELoZpcFtcye93gnBa2cK/45SgXVk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhUpmRUOXuKGH0Ijs5bUuT2srKS3RR7IXUK2KdTIq0iGflfiHS
	fob7tMWr1zGjIHmlT4vy8+AHUktYD5j1QYdBRKEQzEq0ecyKmsMzgxwtSYydkrltbAQ=
X-Gm-Gg: AZFdTZcgl6kACB1EqWFkzSkkdkqhmW/CnClDZBNtEIVZy6onFa4pgLeCSvApeyTpr8a
	T8lalweHBMl2yVKYD1b1vx1nzRZ0jHzmIGTEsAevxKmVcvjSeVNKEJXVCvU80hMuxpQ6YtmfTyw
	hhFkHw/U1Q0zBYoaelSHLYIUH8+Q6xq75JNW0GoHgWb2opTqSMu2SNe6HR7XU91XHZzUMVHmJQz
	yhwvaqTk9HASxOB0BvytEirieZrv5m6msw7fSv6aozeiQzWHBdUharYjG5BacTF+TAeQDcVasAb
	wA5eIOgD59DdaZffZeQDtCS4awQeDGOtQ/RyI8b4x8Y9eEDcBV2AOsOLfTOz6xOINvEdzbMXfLf
	uDSNOrn5C73rWkQzVochTBXEtKepXxF6r9GDNvA2gDrzapgFruexD332bbSNapzdKAjgqcBxQXH
	ri4D7OfPRv1UyOfA158OdfsEkzDIgbGX3/bQKmVXdlq5n1Pj0C/CcTN6zH9OsoizUVtTubCRkJ3
	8cL0m0/R9S3APNUno4m0gBpS6tvoiSqY3mAJQ2Hg+GZQqfNmDqiN2X9W0g+GAvoKWCh6DpqoelB
	vPMLeXGijVP50TvOcEmdKmE5A+D+OQ5WBFFHj7oe7wHBT6mGi3wAtxxBDqZqSoNfIqcoJRpMBJo
	AK58klDyodiHlKt8EKpKoOM90fQ0OsX6tvFekjpXLMzmuX2oQ
X-Received: by 2002:a17:90a:c88b:b0:3a8:92a3:8baa with SMTP id 98e67ed59e1d1-3b8e9fecd1cmr5192476a91.27.1797275886025;
        Mon, 14 Dec 2026 11:18:06 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b558459sm1223321a91.4.2026.12.14.11.18.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:18:05 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: =?utf-8?q?Tom=C3=A1s_Senart?= <ts@perfloop.ai>
Cc: io-uring@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261214-byhh-waitid-cancel-siginfo-v2-1-37fe34ef9997@perfloop.ai>
References: <20261214-byhh-waitid-cancel-siginfo-v2-1-37fe34ef9997@perfloop.ai>
Subject: Re: [PATCH v2] io_uring/waitid: don't copy siginfo on cancellation
Message-Id: <179727588520.139483.9675752484488909643.b4-ty@b4>
Date: Mon, 14 Dec 2026 12:18:05 -0700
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
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.15.2


On Mon, 14 Dec 2026 17:05:38 +0100, Tomás Senart wrote:
> When an io_uring fd is shared across processes with separate address
> spaces (for example via fork(), SCM_RIGHTS, or pidfd_getfd()), canceling
> another process's armed IORING_OP_WAITID request with a non-NULL infop
> pointer via IORING_OP_ASYNC_CANCEL or IORING_REGISTER_SYNC_CANCEL writes
> 24 zero bytes to the submitter's infop virtual address inside the
> canceling process's own address space.
> 
> [...]

Applied, thanks!

[1/1] io_uring/waitid: don't copy siginfo on cancellation
      commit: 12dd1aa827e4273f4305ec541bb71225b0990f70

Best regards,
-- 
Jens Axboe



