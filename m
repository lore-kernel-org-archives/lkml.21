Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797487004;
	b=qdcN/d7PgryDSvGxrXxmdmOifyxp0wRtDAsvHgIhmx/YpiSHLZeFlB1dlBrFZlRWr9Ij
	 X/mHUtpVAlCUDBY/Cs6cLM9SO5U+VlRYf4y37nlYIyvybe11skaq/c5sZj7fykllvOShr
	 u3i/AJ9xcF7GO+UqPMkfhQUzMy6W3BeswLLOqFzac7A9ABZ3dRj8yR5yefGbD4ZaQYp6b
	 bRF3zKRTxh21uowvbAd40nH0O8Xo9d0Fl/4DUihUW8FVo5gwuPckyn+m4CxlKX8Uce7/1
	 SazoRDF5hpLfGX8yxDWGN1J2uM9JgJO3hI7ZuGhpo/Rc04iSnjZEAP62zLRA6P85QqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797487004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References;
	bh=d73uJOngctEh+4LVTCuBnDS4UsmuYD7xKzSgIE76i04=;
	b=v7JKB+E0Vb8NlDv7kCahC9tNDm6w7gSoQr1mfQOUZLtpw7bXPbcqKcbzqmLfZ/BiJ9AE
	 zVOjFGVYmg/RGWm5775jhhW1EgCMj+s5d39PpCbx40GQovBljJ7rOpWdK+sh3Q35hJaal
	 3YWDdS6xsMQD5vSMwaqeed26L/Jo2hC8L7xjK8zOx3Mh9tmB9agSOt1hIBJzRESHFzjdV
	 30mRsRvGiCbcNMcMo00n/hifVZcUADcqldVaVshY7zcYJCnKCVy97EY1VXRMjgty6U7dB
	 Kxw/kKjCAzbTSrLCWf+ojN18GtmSlX97lYIcp1L5qiodVUR0/8kInIKcJ06MBLzKKwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="y/lt7RnT";
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A542606A324
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 05:56:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A542606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y/lt7RnT
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b955bb851aso52108a91.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 21:56:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797487004; x=1798091804; darn=vger.kernel.org;
        h=references:in-reply-to:message-id:date:subject:cc:to:from
         :mime-version:content-transfer-encoding:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=d73uJOngctEh+4LVTCuBnDS4UsmuYD7xKzSgIE76i04=;
        b=y/lt7RnTiZZBmF5XrBDYycPfoIxiTGfPwPtmjzzsnJU1FQAY1dJuvgzn18/tSETYu4
         uHZb0Xzgu5UeS95Z3wneDHHqD00BOoeL66RhBKfNrRcxUlWBZs1vouTQgKsuxigNu0IB
         dmjBtxaALQhM21bwPouULTSpXeMoKL28GzcDLVFn1w6+2iRCxtcZLyKlYFqyMfLHH2fp
         RaoWdGc+eGEy+KcdcgDtFCQG1m/H+9VbS3AP8rD7PQp/K1CucP5rMdB1jKdbK7Jx+Kk6
         uWurY4pM1eZKHw029qwcKxEkgCHQpy3ivYq5pzQG1m5ydS8uDd5xSgAIAU6YHtmamXXT
         49rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797487004; x=1798091804;
        h=references:in-reply-to:message-id:date:subject:cc:to:from
         :mime-version:content-transfer-encoding:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d73uJOngctEh+4LVTCuBnDS4UsmuYD7xKzSgIE76i04=;
        b=Mbp3YtL6qlWpgzAbyQAkAuudKbGm5C0j6hiBVCP+Wq4i5b9hIIPSpPLl4eFp2QMnJN
         cJ6AapYCZrT+VUcyvi9t1UkstP1TFOwLp3bjCZKHcj86AO/s09v/g2mIT9m0SpSrOOpE
         pbJPxBGB4B6mb0rWjRClDnthcbkptlHzcrIk1ocwbqOxbMZRChBnTrSzHQmkGgHcNYY5
         IkniVk2EF4UwIKKBCFCJcRO9XhhzHId8QLTx9MzNmaVMtiSGDw1c60xWoS6GivK+N7zL
         a0Rh2EvyWFr1gcIAmmV/6eU9aPRU4TVayLyOCeRFa+V6wsywixA8Iw2XFUaq0skCMPo2
         YmXg==
X-Forwarded-Encrypted: i=1; AL+hErHAlQx/GCtIQccVbr4bx2rm9lUwoBwubvwfLPNOqt9BbmCFm1AkLcvBtDtcLHVZYp01ZJst1e3WBFJKTCc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFD/W1my6Vp9ny0YxAtEROwXRZZl1mnW2ZekQfOR7wuLDoXm0iV
	8hhDcd9+atCH5KkT2+tORYu2eo9Vn2dVmTgI0MWYuLlAsoEv86a7Ni3f
X-Gm-Gg: AZFdTZeSZC3MX3k+GTFt61zYNnsf7gTXULERoj+Hsp80KmV+0zOjPsc2nqdvFLmM1fQ
	hdNM1TwaC6U5DGrgUq4Qo5fInctltmulIJ+lxi4lxNp9wO57IJl1wOe2lHGM2VKbcMKR+/TbAZ3
	zDGUt5M4T4JL5jB87OObQqECRMgVu7NL0UwrASBSBbk5P/XQ3gfhB4IR1zHMuXHGactTXCWvmVc
	MGm4SxUsGZEHfgROekRUY7Lu53UIc+0q/Eg8r59oGj6kxLo2ILny1sYw2xPqpr1MeUW3A2/jRcR
	qex9hIuN3fBz3B6PNrbg0VVPCgQElO811qGv4zh1EJdHrcJnnbGF77pXzBiafqQAIPc2Iqvzt8k
	3k7XDcQCI8b2hUQPd0ZIsmgcJoA51S8kIsqngaK4cfIS0qHX+rLcXv/Eyg/ilgBeptE66CFDE0h
	yBX1dT0y5+1eMoAlZ04J6nFzWzoFQuTOmrjmruKYdOngKpT5mVd33aH6nk5bTJB2dg8wWdgsTrm
	mLfqLnR4Zk/MAUODG+O8aiupfURWhJFlnDeVImjYIw104txuW4SIp3zqKP/LQTcfu4zs66YPM9w
	Fv9XBXY6I/bsaxYu4zRyuey1bEqLZ4IZEf27PTQnWQJhKImL0A==
X-Received: by 2002:a17:903:38c3:b0:2f4:990a:ee19 with SMTP id d9443c01a7336-2f54871f3a5mr14343325ad.0.1797487003661;
        Wed, 16 Dec 2026 21:56:43 -0800 (PST)
Received: from [169.254.0.1] ([159.226.94.124])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a56c2fsm69896715ad.31.2026.12.16.21.56.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 21:56:43 -0800 (PST)
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Li Sheng <wirsbf@gmail.com>
To: Qiang Yu <yuq825@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, lima@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/lima: serialize heap buffer expansion with bo->lock
Date: Thu, 17 Dec 2026 13:56:41 +0800
Message-ID: <179748700107.117346.8557648641275144343@gmail.com>
In-Reply-To: <20261208095822.2975972-1-wirsbf@gmail.com>
References: <20261208095822.2975972-1-wirsbf@gmail.com>

Hi Qiang,

Gentle ping on this patch. Please let me know if you have any feedback
or if anything needs to be adjusted.

Thanks,
Li Sheng
