Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354671;
	b=lqmTOIkGJU5mVJVVLP6xViW3oR+TmvJSabgCbL1vOxla87WeO+3AEWruh50L64EaWPIx
	 KQbznk6DsuMhOyj4lR4O5F1gPQEkqa2OcziANN9zkD3iRCzoVHtghDRcq7Gg92MoXJ/QF
	 qq0ZdvkeS5udI/ogjCfK+NMMgRLNVtYYDdIMTwZQWqARr8NpO0JBdGy2FIU788Xmvbizn
	 xZvAXfDoWjM3adkITZuBWgpzFPrz2+YBzLX6wGS6M9LvUyIpcwh/9id5BSgGtIzctRyI0
	 gC054ORSzVLI+vqIe3m0ij8gxhbfkCmd65cFqz/Ldh13p+dJNTqkziQCYnMj2ncuu9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354671;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MLRZQ4+83JKiA97vkC3Ijmdu0laD2lPVR4erFYschqk=;
	b=V3aD+sJfryhB0zBcSVo+3W+3X6dDfoYJiaj8BOJmyTr4CkwRMAA4zu83uLUBMQ9ONDDA
	 uzkyqA0ZQtz3ZSVCtGiINFxZ83rDXekP+KAfTRUomuinlgtMuhpHvN80pVYX99PFCHdW7
	 /kon1UQwTabEp4S+6M1FDzHZh1tTJc02yJuzsp6k0rdnG7/nDJat4UkwDSzZLgZPYBnr3
	 ys5d/A/xEVgR6ofIqzDmBeAhM43VH+b7RAafX7LHXWDcFU75IlnigF9RcQ1m8Ufp4pViz
	 /BUThaTHRUvJYEO6wrSyWAnB7UywyqLwoSIcNwR/v3/lH5cq5MtGyPIe6cDMLOBA0yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MIonQ8h4;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4D8A606A324
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 17:11:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4D8A606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MIonQ8h4
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1a2761c69fbso1814827c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:11:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797354670; x=1797959470; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MLRZQ4+83JKiA97vkC3Ijmdu0laD2lPVR4erFYschqk=;
        b=MIonQ8h45DYe+cRqCrSmwiF50ee8LHrqShFlHbN3HhX1/uMaLqae3wsNg62MudqZQY
         vsrleFXEVx/DiZ5w6KR9iRF0zTr2g/jwXrNGSzKFGCWWY0ur5UW3+K3qD9kSiFm5Qvvp
         81vveNfm+/BsqwaHadD17+XwoSGVSg8FvEwsK2v3/cbz/sqD1COMLqW0+5XTTmjmEtry
         IAB+GU0kH7J7u3h/NbdN64dB1mYiC1P82BcOPEvnmotbNMepUdhPbOis34mg2f7jGjYc
         c0N+X3sQpG7jZN7SlszmIUtr5hsGx6o+0neIrEpvUIcP6nSSpNBWOVafrTBCCkXPuis4
         UNBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354670; x=1797959470;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MLRZQ4+83JKiA97vkC3Ijmdu0laD2lPVR4erFYschqk=;
        b=u/FObcRy5nmJB/GWIPY3+UaurvXLyKv6uZWbUdrMpgdk7IZz1/feh9TjbObjRUuSNk
         iRHT9xOz+4Ic95ZLd4ShYkoyNaFNDGYCjUo0tjhZpEli7ZHJot1pDMxrLg32n3pPpdY1
         vTewxQF54HjfbDJ0pHl2ph8eo4xPlJEvIFeW0xBETXQKYOs5/DNlEYdANaui12D2nzOY
         vAI4Tk6QmMy+H6G4LOB6JI+Mo+p9ioMFi1YgIqBSUEhPzOvD2q2OCTu8G+870+FBSPzI
         pKY9hnLDapMQ7rheUvw4/7dxnSGy/NCMUc6S6iJbEcBuUSVPf0D+0ZxKmM9e8ciyJpg7
         NPgA==
X-Forwarded-Encrypted: i=1; AL+hErE8DReauoHmOHaCj923oMAUcBxBBJCF3494kVLJsxVaE6OjrYNpcqgcyamzD6XiXeb9d43pW+li6kyR7SQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCkLs0u5Kx7RMGwP/VfHq9RsICj1w5Ofq2wLRMBZWm37HuvhsL
	SXHhR+q3B51mA9ib5ZxDZwnYHtT4Z4b6J27DtGjH0I8QBIrfS/aAw+zG
X-Gm-Gg: AZFdTZejroJ4s7Tap0Jy3HnLLz3EHQqjXyIUJ5Tlr7pNWS48Tw2/yZE43vlvcEKCKxd
	ebdRuB1y+9E7UxCtn+pnNeUz6AloUwU+cpPKUa2cp0ckoepQgky2zE0v27tcC6nFDB9zzoG8KSc
	9d1XaE+gimZ3qATD66lub7oVyDISqqEXI72KZqB4s+U/Un8DDsX4lbfvdPp9nhJwne2N2OTGGhg
	tN2sBxhImrKutVVhuuD8C5YLipyW9bpJisMBAMbQ7U7q1lebTEdm/jgp83kj6iQ9c6kmhrJmgys
	w/03kXHqY+Qy57k5bOfp5muOfjkepYhwFJb9OSOFrQ03sUd0wo0iaEFzANmfCurfq+ImLcmTxQM
	VEMRJqmSrX6yOvVflAjnJSACn9qWqJS7pAoUbWdcsZ4ff7/RwgbenDcWJD8I0hOVjVulT4FgMW9
	tTVnlzibwEuRBza6BZwq89sqjRegjyvSP5WroOmNZCnf4E/A+ELYqYdOOrvY6ghJhELpV4X8GPQ
	qq4XM1otA6kcA9LciyXjiV3tPOB+UTJJP7xm7r+7bXIiAoIu9E7hsU/0GZ5RlVw2NOmX9xjH448
	JbHmfTGAa40X0mV1cUbRZrPUcmiwJF0gYvo09zFWC3LyGvlqUMl6aXnPzUScMPgKC5jlJbux3vU
	=
X-Received: by 2002:a05:7301:686:b0:387:4ea2:b362 with SMTP id 5a478bee46e88-38a40b4f8camr3811036eec.30.1797354669597;
        Tue, 15 Dec 2026 09:11:09 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419ffe03sm6316175eec.13.2026.12.15.09.11.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:11:06 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Arun Iyengar <aiyengar1990@gmail.com>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Benjamin Gaignard <benjamin.gaignard@collabora.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Hans Verkuil <hverkuil@kernel.org>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	Andrzej Pietrasiewicz <andrzej.p@collabora.com>,
	Sergei Khomenkov <shomenkow@gmail.com>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v3 4/5] media: verisilicon: Restore the encoder raw format when its reset fails
Date: Tue, 15 Dec 2026 17:10:46 +0000
Message-ID: <20261215171051.2074901-3-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261126-hantro-jpeg-enc-fixes-v3-4-07357d84a64b@gmail.com>
References: <20261126-hantro-jpeg-enc-fixes-v3-0-07357d84a64b@gmail.com> <20261126-hantro-jpeg-enc-fixes-v3-4-07357d84a64b@gmail.com>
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

On Thu, Nov 26, 2026 at 05:00:56PM +0000, Arun Iyengar wrote:
> hantro_reset_raw_fmt() sets ctx->vpu_src_fmt to the default raw format
> before hantro_set_fmt_out(), which fails while OUTPUT buffers exist. A
> CAPTURE S_FMT then leaves NM12 in ctx->src_fmt and YM12 in
> ctx->vpu_src_fmt, and the next job reads the third plane from IOVA 0
> (v4l2-ctl --stream-mmap).

Hi Arun,

This is what I hit on the RK3588's VEPU121 with stock v7.4-rc6: NM12 and
YUYV input faulted in the IOMMU near IOVA 0 on every job and timed out,
with the same v4l2-ctl --stream-mmap. With the series (v7.4-rc6 plus the
laptop's own patches, Sergei Khomenkov's stream-limit v3, then this
series), 1280x720 NM12 and YUYV encode good JPEGs: single frames and
10-frame runs of each, and a 50-frame NM12 run, with no IOMMU fault and
no timeout.

Tested-by: Weihong Guan <weihong.guan@gmail.com> # RK3588 VEPU121

Thanks,
Weihong
