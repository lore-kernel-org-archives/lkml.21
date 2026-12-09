Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796818948;
	b=Juw/UaYNWhBBRaXRYxiSWLnmwkY0mQhHhQz0StW91FHPae7lebSKEVVS9yZM7cBtkLrR
	 tIeGDcm89UR8Tj5jnISi5NbWwcxNclNgbVZHdgH1PHZVbd6RfgfWNHlFVkPh+tHAHZprU
	 7EtVD2GwbX1pk61iaKXLiovHhnTASCXPorZXZXUA416QPkrftrt2SjDgMraUnx56PM6t4
	 ao6McSH14WnNgimSp4Gr0sul+IxvBM5FcDBfUg6sEk7LywCgx8hwTq1wa0szpI1+3OwSG
	 Ckqa3KrNzA+CGuGdimV0v+Nw+dD+CtoI8zYj2+IV9uC/ycxiOVQQuE8GQ+mfC3X8aRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818948;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Bd9Z9XynVjbT4NQMX2sdL1H57yqD4tfTrlLx5SPPfIU=;
	b=KcgV4wHNp+pMIZM/51oRRh2kDuqtyB3UVfgpMTb+YXmtBzWa79DAcgbcBx4Cw2SKuEkw
	 32r6InPj1zMnMPvLyRjeZEiEKWIKbzl5hIaswGCvsnaSksJ8zNs8rdousWXji9SrYkXyF
	 ZUutz6j4MNqmhfbSq1dM2daQwukkjsgB+aMSyeBsYTgvxEk5xER7v7JTl/CjT/5dAA6RX
	 K2SQVtpFeAWh9iBp7qFPpJjJOJyKzYbbsP1i8cgNGKR+VL2Vbo0JFMBC6u7ibMJ4IX4pV
	 iBWew+zgs4My2jNRTay+YRZ7GjI9Dr0Tg5aQ5njab/U10I/vHLF80xsWMufRQZb0oVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gVJacx65;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA304606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 12:22:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA304606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gVJacx65
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-94a7badcc59so89904985a.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 04:22:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796818947; x=1797423747; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bd9Z9XynVjbT4NQMX2sdL1H57yqD4tfTrlLx5SPPfIU=;
        b=gVJacx659H0TxG3prY5ymCkzT628xn2QKMJILz8CkAKcdfl2vaYOVvcc3Yb3zRHa7I
         XAr+uCh32onr67uIBNBzvIPHzivmCxWhZh9Ow+z8ec5DHONqce1+YHhwB4z2OTrKhPz9
         n3MDR0DoZohls+WFgqPy5ue/uKmI9wGXJrZWwkU8ThBkG+gGbMe+xivbXg/dHRzEnRmQ
         ZtpAbBXsuLdPunOF4Ur0euhtncxCbjutkF7MQX8VJ30vFqNAuIamQ08AV6OeeSYPVkrN
         sv9lVPNQaS+F8ynjuWupJaQap20fxuMf1MMvll/IK/R1YjYoBccgJCoJtp1OSfjmdp3W
         HLlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796818947; x=1797423747;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Bd9Z9XynVjbT4NQMX2sdL1H57yqD4tfTrlLx5SPPfIU=;
        b=qpbC+fIV9/7dkJ1e6DktvwGz5+RkfjGfY6l+yQUnpbkvhgtEytybiXQ+7gQEcfj1DY
         i3Lr1t/Atew9+LpWOdYXtu/o2SNeaYRAfUVV/7g0jXS8UllCSabF9LUV1tuaKelgff7G
         XIescXOOSae37hMwIJGboIanigKnUFDroVv7OqxFHJTr40n1ADNdKCl/W72cmKYxEUjI
         Ws2jDWY21frVdgNn7bU1ZS7F9tMXzp/2z6OzKjxhg6AjXfKVUyMwsUQ6BT7ZEmsHRH2U
         M8i9Lw1Gj8e64LRb0xPzuVt45v0EQegVBjOKZpEy4T+XaWL/dPOlgpcKaSZoSP2ulWRN
         /YuQ==
X-Forwarded-Encrypted: i=1; AL+hErG0+v7Hq4dwVf8stWUsvB3cl9bRC160HAXBsOF0dOgIHlBDhABDRXWvzNdTNnL2E9fUsumRjNYYvFISj/g=@vger.kernel.org
X-Gm-Message-State: APuU4Z+oUrZ/2N88++N5UFakOufncNVH8ODEwsq04LWy000R1c/aQ1kg
	m7B0Ur++J62ODijcieZygEW/F1+vJqQzl7O3CwT3xOK25yko9A6L/+UJ
X-Gm-Gg: AZFdTZchMAmLl7x9HQjiCwlWOPKFdjUK4WaP/EsMVLr4ocjVi4KUPt0QafEy+QBPRqf
	X0wS52d3Y8JIkfs950PCAVjNgryI9OUZqHfbqaEYiLGNpjsb8EJ0/bhQp19mpowb///jVHnVo5u
	smDaFM4IE/dTgzR0h3kKiZwmmeZbWYURDRCAoU4irOk32nu2njuMq+5BAAk6K+E/RHXwSEC92sI
	I3wUb5NHDNOL7ufjN2PUdBqq/HalFC7XJfruYhjzGxClxcTxDSDYc0eYrZA+uRLIVHEjNgI+oP1
	gcMDOv26T8YxcKIApwbI1ZbOkkLKc1+fmYsqr71i/ow2XiUPm709bOAZf975zsCycYeLttW38cF
	TCP8zfPr/YjFjfXwd8HrsTJ1NZX42p8DLKYXtRMO6SMSdczsg4Pi3yxTaLIATVpxdr8p7wv34WY
	UNxScJo4hO9B6+f5xjU0QMExALY/uwP++zCx8eXm3GgQ5DRG7e/sinQ+mYwWGGtlxXn20W64OIi
	CGSJZ/q8xvcGrgh0OaYj4whz6zFeACIFkyMg5Fw4eRnSFdWxhb97ffVz680h7PNqie+Ppd0C1be
	OeyQkuLbVoMtcYOUZppf+nUpxK+6Fh3EI3HTRYDrgcrTuXlflRjYmC7emsfFuf8A8KUYG9PLqA5
	bAz+ZHq5N9jp2b3FjANAgRyjstqRUzwGapps+P2TnK0sd3rzui1vw36KxPuNK4i+yCqba8/sWy7
	CMjHLrLSeD37OMea7zTTQFAnuK+e28xQzqlVhwD8cTTHA0fC6mAPgKjGGIQacHxthjfQyW188u0
	cPXDuYoyaAyhuD2mm6M6qzIAdarsm3E9wcs+vIIux+KCQ==
X-Received: by 2002:a05:620a:3710:b0:93f:22f4:f0cb with SMTP id af79cd13be357-94ac2e846c9mr489287785a.43.1796818946530;
        Wed, 09 Dec 2026 04:22:26 -0800 (PST)
Received: from LRMS.tailf8556c.ts.net ([2600:4041:5046:1a00:75fe:a534:bbc2:8c07])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac4331d07sm166046285a.6.2026.12.09.04.22.25
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 04:22:26 -0800 (PST)
From: Jesse Casco <jesse.casco@gmail.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	robin.clark@oss.qualcomm.com,
	lumag@kernel.org
Cc: abhinav.kumar@linux.dev,
	jesszhan0024@gmail.com,
	sean@poorly.run,
	marijn.suijten@somainline.org,
	airlied@gmail.com,
	simona@ffwll.ch,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/msm/dp: don't fall back to a link that can't carry the eDP mode
Date: Wed,  9 Dec 2026 07:22:25 -0500
Message-ID: <20261209122225.85723-1-jesse.casco@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <1fac09a5-6f30-480a-a988-930202ad5d17@oss.qualcomm.com>
References: <20261115000021.78869-1-jesse.casco@gmail.com> <1fac09a5-6f30-480a-a988-930202ad5d17@oss.qualcomm.com>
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

On 12/3/26 8:33 AM, Konrad Dybcio wrote:
> On 11/15/26 1:00 AM, Jesse Casco wrote:
>> +	return (u64)pixel_rate * panel->msm_dp_mode.bpp <=
>> +	       (u64)params->num_lanes * params->rate * 8;
>
> I take it the 8 here is a BITS_PER_BYTE?

Yes. After 8b/10b, rate * num_lanes is the payload rate in kB/s, so the
8 turns it into kbps to compare against pixel clock (kHz) * bpp. v2
spells it BITS_PER_BYTE.

>> +		 * An eDP panel has one fixed mode.
>
> I'm not sure this is precisely right.. Dmitry?

You're right, it isn't: this very panel has 120 Hz and 60 Hz modes. The
check only depends on the mode being set, so v2 drops the claim.

Thanks for taking a look!

Jesse
