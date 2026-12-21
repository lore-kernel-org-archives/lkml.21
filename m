Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865390;
	b=anTLvvwJj46RGWemL+ujHV7Ujk756RMP+VaXEQq1xLgVuvZeujOZFZjDLQnKmPZ9PT5I
	 LMuQ7bgF4FYprQx/px0LHfxoMmFKrLX/tQkY8SgFOH5IJl3wz+Z51+stQ/u/ihoaT+4/Z
	 zTROIaYeN4IbTla0hJhJFJP+/m++d9yrmrNnZ+wVE3Svk3Wec0gCLBGlcoskffKhYOAYn
	 bEjmP9VoGYAB/cAnG4KTsx+0P6cOUo3aFLHuiokFY+HhxHgyE8ZACpAdJN75gpbGOFEqO
	 rnBgZoQ9hi+2SvQt7s4fNON1AcqxyzDOeqhuQhoZz67rFv/NdW3+S50C3PvhC+Vb79w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865390;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=u5bQi0LTdDQkLVYijabl1/1SUsJttIhnL8G7qfGDWd0=;
	b=QOHavfQyJs+3jlcZRCs8NAfYYrcB0DP8G9YFCyOgYcmzesHwOHh8LI1TQzXlLVoS3LuR
	 xCPwkhsTjrZ9lFC1EWAXIGjPge0Fs5i+sZRq803WHsxnzIEMpqe6wWKKYj86wPMjBetia
	 sgWMX1gbE/kNg1J0qZd4glAdbN8SpSMJsFOi2HGKOaEMfu/ysRvJUrcYiiUbRcqx4x8K2
	 KC95l00aCSoc4HhQvduKxWhQIcNzf8lStDW4ENihAU+EjdnIuDJkvynwUbJewTALJSbtb
	 YcMvN9k1BY219TQr0pyztkkV98DFeqMENUf4SK6ADcM6YZpMl75kxJiJ/5L6n3lgAZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ruHH+cQY;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69BF6606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 15:03:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69BF6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ruHH+cQY
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3bb812cb6deso538594a91.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:03:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797865390; x=1798470190; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u5bQi0LTdDQkLVYijabl1/1SUsJttIhnL8G7qfGDWd0=;
        b=ruHH+cQY8MQoUHf5CSqyHzA3XPknxHBu/DqzJCxfRHkz7hTKv9deJgRjpLxHHtyy9E
         MMUO7Xhh02+k6IL4w9GW1ifI2SoCSY+ofPvgxo6n8V3Zygm7ub89fz9y/rogjhagkvCN
         /wI1AjxYC2o35Bngmow+cVLt9OJQlg6HGN+n5d0gSy2wUcZhtXFTybMMTfGKEgacqorV
         VKrPpWMoqXTxuoc6+3bDVrlvzhP+fqXez4FiQTaRsB86CSWxI6lksEsJAKJPbbnQ1Vt9
         03ActB4GSWuJSyEjIse3L739/gGHCdek4Mcj4KTyGw428FYVU8N4aaPp65rfx06vHtp5
         qplg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797865390; x=1798470190;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=u5bQi0LTdDQkLVYijabl1/1SUsJttIhnL8G7qfGDWd0=;
        b=XY7MGREAlMDbUGLQLc3XJpn9KTs1rfeqxhg/GoNy0evdVYQoXEkmhmLxkGLm3bIwMi
         zw/45zyTZisi3het89XhFICXnXBO+NrY3CxHoCy5bzgW45PsJmOYf03t7CkfTaIvrIO5
         39v6ckEZYzQzlInYe4HuD7O64tidgxNzjWyCy8O6wD+AwrB1VrP2BIcYeKpShe7Wc+nC
         dTelPrLmCFxoYwIrYD/7K4Wg6K2ZgndtpaT9+8Br4LURh/RMb8UjVWxQJR8D7E9qS8s4
         F8yjnedVslsCxuS9HqM1jknFqcBqjj2sxt8dnM6NZS3lOxXeaFeotnSyOHqoxwqkdjRN
         p2Ow==
X-Forwarded-Encrypted: i=1; AL+hErHRht7ae3ENMJpWPyup9JWo+u87OiES+aMy8iyZPTZ2FozTmCfymyVQBPO/A5sYiqAN+HQhIBi3p6LGWQ8=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/TEyZNGhu//uvrS2qCeyGdTXh2y+b3eRxoMusFxJUljaPLq+k
	XF1Q59YPw+YM6w8uR/OxNaTIucRtexqMJzfCxydwSdesOkbfBb6EgVk/HjZx/w==
X-Gm-Gg: AZFdTZevv17NiodB/W/zA4cRl2PFdGvuMUJSw7dVg1Q5jrD5IaU5AzTeORvfYrzy/Do
	SHbM0iYHdHvPqerjFg9u4DNieqIl4k9ne7pk5WQoKFOXnRWfHEEUJ/RY7Yrb0jfsmx6uXx9g6SQ
	fHruO14TIvx/tArueU5Q8LuBZKmlB+6IlRDApX/fYRBGRKzyU44uplrOFtLyYeoMHuUMsOe0EOd
	tnewKy2umdjZnsjy1bQDUwQ46YL2cc9kx7YP/ZtPsP72Q8YLoE0VYwd21fmNFmeJ4kwQcb8hqY0
	nEjFd6ryK02lo0gD0HCe6zjNeOD9FgD5x/8sNCRtbJUeZ6sSssewWxGcEM/vAye3IvUVoBzPhRg
	ruF6Bpw6Q8Wg5++d8hs8x72ulqJc0dStQG42G0hmI3L2avgWp99XpruIPIqSN5/IEo44M3U5kTL
	AEF9pZbFGXLOwZ/khsZYbn8bRok5pmKKc4HTheeQgEpYZpH/dpN9RVRUSeqJPifiHitevNHJmpY
	wn3VOolzVMoAbxLUjGY4GEZHpCJknEqjE4BHoX2YCz2HAJ05b1zkweZT7owrcL+P/tJOxaPMv1S
	I576CLUqPeQOI2zI1nxz91s+VJ3x5gQAsjjpjyx/fDaH7EHa2xzZ+HYU31cEnFXlc5CG7zOh/8y
	7Msw=
X-Received: by 2002:a17:90b:4ac1:b0:3bb:97a6:1574 with SMTP id 98e67ed59e1d1-3bb97a61699mr1661791a91.55.1797865389625;
        Mon, 21 Dec 2026 07:03:09 -0800 (PST)
Received: from localhost ([2.27.148.108])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b22abesm14602554a91.8.2026.12.21.07.03.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:03:09 -0800 (PST)
From: Han Gao <rabenda.cn@gmail.com>
To: Mateusz <matjss3346@gmail.com>,
	"GUO Ren (XuanTie)" <guoren@kernel.org>
Cc: Han Gao <rabenda.cn@gmail.com>,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	qingfang.deng@linux.dev,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] riscv: errata: use the T-Head cache operations on the C908
Date: Mon, 21 Dec 2026 23:03:01 +0800
Message-ID: <20261221150303.1428296-1-rabenda.cn@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <CAHuHQG3qqjXc5UXfNTsSnQtqYFM+0jFdq52ecdodj8613cXmsg@mail.gmail.com>
References: 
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

On Mon, 21 Dec 2026 15:26:25 +0100 Mateusz <matjss3346@gmail.com> wrote:

> Hi Han,
> 
> Thanks for testing this. How did you test it, and was that with or
> without the patch?
> 
> It is easy to miss here. Only about one of 140,000 packets is bad, and
> nothing reports an error, because the Ethernet checksum is computed over
> the wrong data too. It needs data written by the CPU right before the
> DMA starts, so forwarded packets do not show it. I found it with
> software IPsec, where the receiver counts the packets that fail the
> integrity check. I had 23 bad ones of 3.4 million.

It would be best to prepare a minimal test case so that I can re-test it.

> 
> Could you also send me the marchid and mimpid lines of /proc/cpuinfo
> from both boards? Mine has:
> 
> marchid : 0x8000000009140d00
> mimpid  : 0x8a000

K230: c908v*1
marchid : 0x8000000009140d00
mimpid  : 0x50000

A210: c920v2*4+c908v*4
0-3 (c908v)
marchid : 0x8000000009140d00
mimpid  : 0x100d000
4-7 (c920v2)
marchid : 0x80000000090c0d00
mimpid  : 0x20c4000

Also, Guo Ren, could you please confirm this?

Thanks,
Han

> 
> If your cores have another mimpid and really do not need this, I can
> limit the patch to the one of the SF21H8898.
> 
> Thanks,
> Mateusz
> 
> _______________________________________________
> linux-riscv mailing list
> linux-riscv@lists.infradead.org
> http://lists.infradead.org/mailman/listinfo/linux-riscv
> 

Sent using hkml (https://github.com/sjp38/hackermail)
