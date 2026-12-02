Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796229539;
	b=p9AILjatW1ghPlBSCowxZoY/uQOhOne7IAqNfHSWOOT4kRtY2w3taOarQ2HPcsg89rO2
	 3xEcYkXSawzo2m23XYw5eBIU8sIXAWTJFJhBrFETVWk2rndJg8WreHHfHAo7Pzjzy69Zi
	 ZZC0BNg5MyN6kztrvnjl+HCANJBVoAurG3yCx0yzxsCfueRN4dQ3UDb6CDLzWX8Uqe4yd
	 vVVqEzub0DbBb6tzCmXPSkGTAQo4RttKzvjpIalyOH5G1E9Q6j0tXFaZhEp9IftYwfS9C
	 FWAX2Ig9Nch30RawKPEwYajpc+AspiUC8HbBSRBnSnt282CHAqp87noAVpoiF+oKQEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229539;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=AksiAhdb6ChgnobwTwQPYQAr9qMkyPhS7JSqmHIhX/4=;
	b=M9trZwkUG4KDLtuMcZr8G5FGdQIUf8wZEabVoRYhbo+6U0GlnacRDsaqBwrJumiD13N0
	 2lZ+OBbSnRXxmr8Tq/NNKxf4jbeqUaS+cXioTx+R0aDNHZoT93NEiCwh/e2qANKK6owy+
	 jV3HmoOPi9tT/W2DjNByxhqdNzHy4E5BEdY70n+lXQX20OST/J8SZJ/Xd6YhO6erQt4Mi
	 a+xlwMQo06OcGrdCvQtULCNaJ2fE+czb5J9l7onLQTh5RAGx2SqxaiihHzp5PH2kKSvpx
	 3HSWi4F19lqvfOOElUA+cT6CKACbrQAF5woyC7PLy+9Cqa3yproBfd9wHIaBXqtKm7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p3YfkJpI;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40CD6606A332
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 16:38:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40CD6606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p3YfkJpI
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-386bd881d39so8357275eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 08:38:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796229538; x=1796834338; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AksiAhdb6ChgnobwTwQPYQAr9qMkyPhS7JSqmHIhX/4=;
        b=p3YfkJpIW514gbmm08lEtZh/6wEJ0FVC52GPnLd+XauKaqnzMAoxYQMQcVRmi+0oXY
         JSyj8uy9jkynmoANsXwlcFYmCr0NDF+31ko9YVGZ3MPtuncj1uFZth3+spu8aAAWNLTd
         tXxpkAG8MapCWSdO93hgOICecCEh33iNtW7BPT0MpYMYLKwSnzoA8s1Gw+yThuc3rDaN
         VpzweRQBQ5VDzAX0qjMwu911o6uQt0BLi3MLM7MtbbDwwFFCnDF5dLn5DxJq7il9eFZc
         YnOqHLkdRwE3xX45KY8yxm/wew1HTgXe7nwOzFBiUwBS/CjDY4l4sVlju/FK1sW5DiDt
         /S8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229538; x=1796834338;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AksiAhdb6ChgnobwTwQPYQAr9qMkyPhS7JSqmHIhX/4=;
        b=Bukrg/cV25gGf/yBQSWoV7nDe7XNAOBnm9l29g45gQKnY/VDKV/UYo3cBaQbJyLgLu
         7ZyB8wfab98HCm/b4H7NcLwR4N3LVE9EhHwCAE7n+ZDJEUP27BePmmrWV2X0U1IKNPgh
         RiTPK2Xzh//SzjZKxtX86cBfPq8xGPljhORo5pbphKVseW7XifKAHDkpvM5zUv9jlCoq
         yxTY+OvnO8OiZLvXlukOrZE37yp6JuvyNCxMnBgH+caMDSzdqaX5n6dTmYZSlXoMaXiG
         hQYN7BNQG9Cg7xFjHeoth3F/4RpBxDyasacI5SxZezGnrhNcq1Nms2/8+XtXBymGJFZe
         pe7g==
X-Forwarded-Encrypted: i=1; AL+hErFnOkOYagj98XJQFsIbkyGMN3+TyD9Ygw5uW9A8ZT0dGg+Cy824+bdaSiAxmrR7Le8rUTooo1SjDCUEYGo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8TXB6lPb2/RK/5//ivYBXt1kGUryIqTI2G5tKm2JYF47N7s//F
	fHumYbOK9wFYJzZ5dnNMCQZXwtnZOWVe+NrVOzO5Qb2QXiEB46jfN5ya
X-Gm-Gg: AZFdTZdqjqm7PtfE3UPtLdh1UAaXra1YMW4CQir99tdcnQWfs01n8j+77h6bniGZnxX
	aHdgqDEh2ztg8P1iyUF3fTwcIvVN7T2gPLkQn3+swMJ1EVSG3PNdiDpix4cAMNTfggDoVTjN5VH
	/ZgDsTDUnvosArXS7Pl9EMN1xiU1LBTJTCubpqX4cgEZSaxgi/I1GyxCtl6hqamPwutj8YsRPm+
	zrmWFJOZggpvBYuq3/66SCDs/CVFI+BRRPf3Z6bOnc2F/KOXM55xnjLNDBC6JgrC5GWKu/osc6L
	dJJC/pNyzXVeUtlEsuxhsHluNZOVcLzKUjMrN8CP2mg6GTpGCLfE/n+UXPVSXYy9B9SwwstiLK/
	YAhKIZh407qTF4eaU17VAMLx1oUvf/kpeyQWuysCkiJdDSbq0IxAW03u6xYXdToOzHQmcAfVrgr
	teSxKcgmoURmaAe0rU0x9oCHZn4xsVthdF8Fq4/4kGqRJH0L9Qnsr8Jd7WGkw5JI1y9Abr2QFyR
	XjOc2FoNgZ4D2mJ4hcoh+NeW62JGnS0YHUalS9/mcOtc+Layx8H4u/FziZMWivWSJQzKumIYB/t
	JNBd1ohZQj5OoKWEl+kmGYPZ0bZbgaqCmu28AaIvAUoBGHY+gGlwowT37CFaHKEy2HasvOlWA9Q
	vKC3Pd2htcVI8wA==
X-Received: by 2002:a05:7301:c005:b0:386:a0c0:5e59 with SMTP id 5a478bee46e88-386a0c0757fmr38947337eec.20.1796229538019;
        Wed, 02 Dec 2026 08:38:58 -0800 (PST)
Received: from hyeonjun-ThinkPad-X13-Gen-1.. ([124.197.199.8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38707b612cbsm62969704eec.4.2026.12.02.08.38.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 08:38:57 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: =?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 1/2] media: rcar-isp: Account for the header in the ConfigDMA bounds check
Date: Thu,  3 Dec 2026 01:38:31 +0900
Message-Id: <20261202163831.743683-1-hyeonjunhong330@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202162645.GG3157946@ragnatech.se>
References: <20261202162645.GG3157946@ragnatech.se>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Niklas,

Thanks for the review.

On 2026-12-02 17:26:45 +0100, Niklas Söderlund wrote:
> Nice catch, but could you move the magic values to defines, maybe
> something like,
>
> #define RISP_IO_PARAMS_HEADER_SIZE 8
> #define RISP_IO_PARAMS_MAX_PAIRS ((RISP_IO_PARAMS_BUF_SIZE - RISP_IO_PARAMS_HEADER_SIZE) / 8)
>
> And use them here?

Will do in v2. The check then becomes

	if (desc->count >= RISP_IO_PARAMS_MAX_PAIRS)
		return -ENOMEM;

and I will also update the comment above RISP_IO_PARAMS_BUF_SIZE, which
says 2048 pairs.

One related question, also in the cover letter: risp_core_job_prepare()
in core.c rejects the buffer if

	pairs > (RISP_IO_PARAMS_BUF_SIZE - 8) / 16

which is 1023, i.e. it counts 16 bytes per pair. Should that become
RISP_IO_PARAMS_MAX_PAIRS as well? If so I can add a patch for it to v2.

Thanks,
Hyeonjun
