Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798272309;
	b=gVwNJhYDT82IsjbZu/DmOhgQ2z+8xBzwy6EktI8WxuA3/3ridDaQwCxfvhQ6bC+YnzB1
	 eGPJlGUWXrPz3vHWqA/ceNZRaoqaISubTq4f0M1u+UgM20HJwi5dAOGjCQR0FgtkBkzaI
	 CDwnF7b97+ExPjIWK9zywV4DCHi2CmQww+977NjmfFqH9d1i5Fg3qmdGGJ4TDCwTqFed0
	 Q0KJ2d/Az7Oxy3xIjFnfTzz6EY4h8Ch2RZIQuUlqU+ZFFLm/JgvyEupHdAflMI7A2ULBo
	 W3rTMz+wc1vPs4fmSB/v+G0Bhg/jCEc1IOdmqu4sYWfSbeRNMjCcb6MCb9WMHxw14gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798272309;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Alb9Z0pJHpc32wyZT0YIglbBXmI/Z8oIhi11px0coMc=;
	b=0ySLl7jS2DUPfDLrZNVcq6DRCtnoR5cJXO4NLGMDVpHk6bOh3RjGgXwllVBAQox/fa4S
	 tivW4VnP/7bu+9BKGmrulzLRIKFwk1z52ScBc+Ul0TOKKel14LbNDCy7ObOx0w7ZNpOKS
	 nZXVuYih37FksZxRim7AEkEmGJ/jxOiMBgCmipFdoa1U9INOBIRSm8ybeqcSn8ugIbNBb
	 Rgby3iTeuJiP7WKHX3A/RSwVd7edbGI8/3if8mLmlVlDyh7WLYjt5WBzgY1iojw6P2eRw
	 Bxm4YbiN5sdAFLgUiK/BGnoyFlKjq6q2i6gqcQYRp23MyUcQwBJOOQibQmJdcU0d7DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PE2VenYl;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C90ED606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 08:05:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C90ED606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PE2VenYl
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4f14c448f17so952470f8f.1
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 00:05:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798272307; x=1798877107; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Alb9Z0pJHpc32wyZT0YIglbBXmI/Z8oIhi11px0coMc=;
        b=PE2VenYlfQoc7Sw+8SlELL5C8rI2n02TAJMtbEoZVzLnFc+4XiS2Wd036jbCVWFOGw
         JkThw+u78n8B5AR+ftb0gtoPU1mYKDKNXZf1vZsbW8ZTPRyBRNvuyrl+lYkcyWkSA0yQ
         1lMRAGXWGLKV9Z9nfQyGy+Wkg9WeNh44562znYmv372y81j2iROZrlnSS5LietP+7dpB
         spu7sk0QWw7BFdOibkUOmdHPMEB8MsFAiRTQH85LLzEA4jCBfp8158/IA8pPKWEsde8L
         IB2AO0veVbZDnr8lcUbKbvFMdzTfXm9MooHQeShH79POFpaSjYAxr2XSOXHlhlhkTyTl
         WZHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798272307; x=1798877107;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Alb9Z0pJHpc32wyZT0YIglbBXmI/Z8oIhi11px0coMc=;
        b=ERrA6WwA4+P0P5fG5EcFSnaO8hhMWoWfMa+/rvENJ5/XVl4wPh9MIK82mLiYAn0h+A
         kEiMBck249Luh6Y8M4+Mby5JZKKhIqlmWDukjxy6y70Js0wXopJjt5IzLh5K+pTvRkSR
         MxWNFsgJ/X95gcL3+9dd33Koa22+VAGLR+d04A0GkMAxpBBwLawvhOyBBcxUE6C3K4Ke
         NHzcyjHt+R5aY1b7CSukbf27/m/y5fjSrM9yNzHC4ky9WMG7x1XOeoPwX8SBc48Z/f2l
         bgVjeBJY6PzIeyZGZxJaGJsFOD+i07pRzeLMBK6fTf3eRIvxCo5cGFJxx9R52r0FocIj
         5+pg==
X-Forwarded-Encrypted: i=1; AL+hErF9VTq/hlmx9CoOM1YAe7/3JEszt2yu2MUON+gCivTCN5Q/BHV85odQaj8wFYEjrrtzIEKxwLVMuU/Axmk=@vger.kernel.org
X-Gm-Message-State: AB4q+uElCzifB1wngfgyZYhPmGyUPZbjtUg+ANR5jFAbT3rfl+lb+Uxc
	mDYDOtS6p4KIWoYt4sESxBsOxkN+nQSONkZTRpB/scBhV2nW32w57dU=
X-Gm-Gg: AZFdTZes5Q1cq1+W/J5h14mZT8mnO6MwCjivLJ20sHv+/gnit4xHUol+dcHkpDqimC2
	F9qAKbhHPGWRlX+h8bVpmH0abKUKVtMVbu0cBfcMBcSi/iJwH2o802J0TdH3j59RS8X8S8lUTza
	4p5Hf3D7eOl86wIY0kOSHHTW6uBm3KpUhjQpDNEapEihnTZ8RFjyagbY0AV0T6CI2T+F/igfKEQ
	AfruUb2JzLvHMu8Oc7R7b0ivBVow2WV1yHGf+fo3yDmiEsIZwPb4XQfwi/1XYZRu7g3WTsTBbdF
	XufSV8fKYdhCR4E5rvPK1+KJDrog/YdV8Xbtf/ttPeGoP8ZiiF0jgxCU7dmJXQKGNOoD6pHpw4H
	EjQ5XsZ7jKay5DTJNK2rg1xZ+L1Xga+okklZh7A6m4quFUxyvHA0SjxF9TZjQD1ve8hjMGtYq1Z
	siGr2wXIdLqUiIl3VtvwptP+tQ8JCY0MXrgpe6gky4ioftyKv6rprxc92MWzMpCqDlSs5+qcsQg
	iruM9Rj4Iebg22+h1jGTMlJbH9ZLvCoJUITAygZHvXbJHPMJGuMj58O27vDvEPOBCYKSlcehfza
	a5EpaB3ukhDV83mTSgXE2ChKj+GaLjZg6CWtxyeJDM2GyVwhD5gm461Iic0ksiSi7s70B1b9WkB
	w4hCd9haAb2g45AsL5KJjIFz8ym4FgqrG52gL6XlJrJZKgGdZMn4=
X-Received: by 2002:a05:6000:29d2:b0:4f1:4d43:28ee with SMTP id ffacd0b85a97d-4f14d432af5mr9327453f8f.0.1798272307083;
        Sat, 26 Dec 2026 00:05:07 -0800 (PST)
Received: from localhost.localdomain ([151.57.14.6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13c5eb94asm20892089f8f.43.2026.12.26.00.05.04
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 00:05:05 -0800 (PST)
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
To: Venkata Atchuta Bheemeswara Sarma Darbha <vdarbha0473@gmail.com>
Cc: Detlev Casanova <detlev.casanova@collabora.com>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Igor Paunovic <royalnet026@gmail.com>
Subject: Re: [PATCH 3/4] media: rkvdec: Add VP9 support for VDPU381 variant
Date: Sat, 26 Dec 2026 09:04:56 +0100
Message-ID: <20261226080458.59986-1-pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20260726-b4-add-rkvdec2-vp9-vdpu381-v1-3-180fb2d1f10c@gmail.com>
References: <20260726-b4-add-rkvdec2-vp9-vdpu381-v1-0-180fb2d1f10c@gmail.com> <20260726-b4-add-rkvdec2-vp9-vdpu381-v1-3-180fb2d1f10c@gmail.com>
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

Hi Sarma,

As a co-developer of this patch, I run an older version of the code in a
7.4 tree. While working on that I found four things that also apply here.

On 2026-07-26, Venkata Atchuta Bheemeswara Sarma Darbha wrote:
> +	rkvdec_run_preamble(ctx, &run->base);

This drops the error of v4l2_ctrl_request_setup(). If the bit depth
changes while CAPTURE has buffers, the new header is refused, and the
frame is decoded with the previous one. I'll send a fix that makes
rkvdec_run_preamble() return the error, so VP9 could check it too.

> +	if (aligned_width != ctx->decoded_fmt.fmt.pix_mp.width ||
> +	    aligned_height != ctx->decoded_fmt.fmt.pix_mp.height) {

The bit depth needs a check here as well. As it is, a 10-bit header with
NV12 buffers is decoded with the 8-bit stride.

> +		ctx->image_fmt = RKVDEC_IMG_FMT_420_8BIT;

This runs on every S_FMT(OUTPUT). If userspace then sets the same 10-bit
header again, the control framework sees no change and doesn't call
s_ctrl, so CAPTURE stays on NV12. I set V4L2_CTRL_FLAG_EXECUTE_ON_WRITE
on the VP9 frame control for this. Weihong Guan proposed the same flag
for the HEVC RPS controls [1].

> +#define RKVDEC_VP9_MAX_SEGMAP_SIZE 524288

That is enough for 8192 blocks of 64x64. 7680x4320 needs 8160, but
8192x4320 needs 8704, and the format allows up to 65472x65472. Larger
frames should be refused, or the map sized from the format.

I saw the first on a ROCK 5B+ (RK3588). The other three come from reading
the code. My versions of the first three are in [2].

Are you planning a v2? I can test it.

I worked on this with the help of an LLM (Claude), which also ran the
tests on my board.

[1] https://lore.kernel.org/all/20261212013742.1736179-1-weihong.guan@gmail.com/
[2] https://github.com/beryllium-org/linux-beryllium/pull/16

Regards,
Francesco
