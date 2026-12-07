Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796614652;
	b=iUttKks2qB3NsB/gJ2g68Pvj5nAsvI9LpgUpzvcXtw6FrSgm1+IOivfgCdNDlP5e8Rvn
	 hSViAqZ3SNq40HwDYKRxWIKUCwulrLSSedlIWWDVBuEdHUVxAnmM6fz2L4N3gSON3E4uZ
	 Nb4n6fFOwSA6ei++uHLjglW03rkE3D0XWgjz/GihFHpOE+CeygTyeDF2iLvGTKV+2B88r
	 /zxqLuA/Vo1bl5RSAMK8JOFRsIXJww//QOGjbjRuIZ2bF/TwK3yOPdL61AZ+zr5DoR/7n
	 j2XMmFAxWSOw7nN5tlDhfDaUbW+IiQnVM2J1H3DT+obKKWFiFixlJc9OSuz+qaO38QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796614652;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=J/+sb9fHkoun+FR8h9Y7dhjQ+XB0iPSN+iZFwXs6S/Y=;
	b=WNa6Lv8XaJTIf6K8FsZkkVOmIjhfSKA4Zy+Cy/6vf5elmr3Uyoa4+HUe54Tj6XspXDBS
	 cilWmBWBOOqNFf8NbqeTcpwc7LjA4xNBRx6QD5tOTkknOWKAB0cAlzpiDAhzUEtt86tFz
	 dy7N8TY6Xv2SpD3TztDm4xFqFY8A8IdIh4Qjo7BH6cDn/AqknWle7TFQAryfyJ9cU4oaq
	 +L3SdL+uLsCAXDl8PRcpULAARLuzuOHzJnL10KiOcQojDMjxaXwlpy+ujV6YkEZcmgtHq
	 qwQpywZm7ucYLwUMAXYlYhaNg0koFDs808I4SzE+HvIQAP5W0FP6dMr72LUYlf6mDWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=JhcEuHLm;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B27A606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 03:37:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B27A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=JhcEuHLm
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38431138772so4114546eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 19:37:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796614651; x=1797219451; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J/+sb9fHkoun+FR8h9Y7dhjQ+XB0iPSN+iZFwXs6S/Y=;
        b=JhcEuHLmZM4NMTCNq9LEccxzuv/LZR6YzwNHjFLB8GqsIW0L4Qma0GA5SnxqWJLcBY
         IsRDZn5fIjzMvmzPwlQBO41e9jdJwTebeSomfaoYL2607qA9yXwVbhDQbP07pvUFOz/V
         959t3GVnuU71WdWvLm4nQSbaa6it0M1Qm1J0mNApTq2rOIwn79gIcveOi3aeIJFkJA7H
         o2CH6N8urdBBfLRivyGa0oQQsSU1h2qPxQgVlUzyfjG5N4rfzfy16hKcISx0IsWLP2j+
         +fWRqzGi3fUoupUvS+00JvTsWoCtWdabTbUne+HHbwLY/HMm6RYtjQcAmFRKJUyGznfB
         /DKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796614651; x=1797219451;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J/+sb9fHkoun+FR8h9Y7dhjQ+XB0iPSN+iZFwXs6S/Y=;
        b=O50J4W5f77s+3aU50giNfXoLplcO0MoRruGufFtLyx5xfUG+L4lwDPa++msPEDu2K/
         fXhl4/uAY8Flb7VaPDkyMmSULUQZ3o2FVvJYUxMpTWYyEckCwmnEjm95O8o9uhYc49rz
         sxPp9sXi3T3czvSNXK0t7yFOUSiT+xe3U9BsAtKd0jKuSQX8WHJY1UJ98GbVndELqQAO
         fcXaN+WehRYrEHC13qA1pVycDCxlb93FBoGdpM8XjyjfG6xz17eoSRuINj85Qkg5Vuij
         GKtd3QNxeHFBSiTfOF6MtZVrKEyv7lFQ+v2xGIU1eXru6o8MrI5lv2rpHMisuR7eHbkE
         5NiA==
X-Forwarded-Encrypted: i=1; AL+hErHa6SAIJ6NnfpFTtIPGvKFhgZngrLN19lGlDJ0B9suzA6lfrduvpuNFOMfLMVSkQ4ZhTfv/fu0m219s+DQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGuEYdbR7sq/yn4/3ozHI+RYR7jRYc2X+e5H3Bc09CpzxqguLPc
	C9zGcRF3WbSUZb2PBPAgsauvUbcxLBvlD3QER4PWa2oyZoK42F5HS6dMvYMOPyS/Bp4=
X-Gm-Gg: AZFdTZd35gzNiJPqiz0mF9R+ns3pPAAGoRUoW+JrFOgArdytZT1ggDBKBTkiONNIWWo
	/DOSN5hIXkT+JtrLOeukBsvFdC4/cIcB0cYW0cYVw1hF5NbulzZszo7MCaLAmWNxD+c7cobJg3G
	0zaoZGIKvkoyHBPsxrMA17u6pbPbqwjEyS1XkzUD7bgrI8SNZ4k6O8j63o2mbPkCpUt/7FN5knH
	Qd663J214sBpS3OX2v/F9Qt24Nbz4UsECNKecVw7/CILPIMz47hISS81yol3K/3C3qvLh2q9tA/
	rTuYtMvw6DgVB/WmReFoAVPAuBpM/AzHOo0K5nJjLXhKKbxdf9QGbcEK3RN/hI8W97KDknx0qYZ
	OkUatGVZ7tEjBM4Ts8kqmzT6534WjnLlGDsiv6DPD/h80mMA1zlWbzSeVT7muiGFsJBbJudcrCO
	pk8OP9mmMhp5rjUqCuH06AYVHuo933pEO1lmcrFsfinBLI2czTZzVRUcV36aTfVKPSDzmLRF00D
	UZQMy3qBMcr25APnTV1gNhrepp4Q1YJhwtoD+/jMa6RVwW0KqW8/OiVp9BvSTkZAL+4tJs+rBDT
	PE+YP7y3bSt927VuEJ1KlU+WEl2vYRiqyuTlruIeT/d2E1ufeyuX7WTXWse4KJbMQ3iCD1XftWq
	0h4VtAk8mAwQFYrYT7D0h9pXgBJBYSiw3MPUkDMTm0razTHDH
X-Received: by 2002:a05:693c:8857:b0:386:aaac:7017 with SMTP id 5a478bee46e88-387521d5939mr9516715eec.26.1796614651513;
        Sun, 06 Dec 2026 19:37:31 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd32sm35246777eec.9.2026.12.06.19.37.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:37:31 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Cc: Norman Maurer <norman_maurer@apple.com>, io-uring@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261206042127.2023162-1-hang.zhengyang1010@gmail.com>
References: <20261206042127.2023162-1-hang.zhengyang1010@gmail.com>
Subject: Re: [PATCH] io_uring/net: cap a non-bundle multishot recv at the
 remaining limit
Message-Id: <179661465087.273376.9652218976777955574.b4-ty@b4>
Date: Sun, 06 Dec 2026 20:37:30 -0700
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


On Sun, 06 Dec 2026 04:21:27 +0000, Hang Zhengyang wrote:
> For IORING_OP_RECV with IORING_RECV_MULTISHOT, sqe->optlen limits the
> total number of bytes the request receives. The bundle path caps each
> receive at what is left of the limit. The non-bundle path receives up
> to sqe->len bytes into the selected buffer, or up to the buffer size if
> sqe->len is 0 or larger, so the last receive can go over the limit by
> almost a whole buffer. With sqe->len 0, a limit of 100, 4096-byte
> provided buffers and 8192 bytes queued, the request posts one 4096-byte
> CQE.
> 
> [...]

Applied, thanks!

[1/1] io_uring/net: cap a non-bundle multishot recv at the remaining limit
      commit: b5d802b5bcca3350851e18b3c1a1442affee24e3

Best regards,
-- 
Jens Axboe



