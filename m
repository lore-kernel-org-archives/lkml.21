Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798647431;
	b=bz27VePfTfXE2KbSA1CgBocjotuT/wPh60XQz78LIT+TKUt1RSrXWTsQw0du9BtUSwKd
	 dyxx4my7ZQisjmKQDr7znf88M73v7ShTqPlIhqbhnJp55THG2sDS0yFzR6Ceg9oxuqF21
	 GKe4h4EJlfTBsDCZfwVWRwMjDbbLx3313iL4z52BEShYdCpgv1qTu0cYyQ3klF9yi0lxZ
	 P0iiszbZAX+nAXGa8tB5k/5q/IX6hGPKVuwe4n4S/q7ts9l88pq1rStAqaSdqS5nEBGB1
	 VSlRXSa74cJOlHaY/NxHsS6DJu4V4P1T2MEpvMNes1XMbcdGwmXNXyZn7lLV0iLDjUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798647431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=T+OLGWUon2iooSSsfOuoxImFO2EUyelG4mwLJ3wlTFk=;
	b=UFK3NHBVMKWo5tWGO0lON/GdJjghQHvDp8ZQt/mQcayLvVJZNARPUWil56QeLZk2y+Ff
	 D9VL8mCqrRTvJONzGLz2o2l0ofG1IbTuljHZjK/HAABTaFtF4t/DHCltJJ8SCnkoPTzTw
	 0B8g0vUUV/gLcdACCAgMhi3q+WGMaIlmkfzCPhXNLwAeGd2QjUfa0kGm+00S80JW/VlG8
	 ZQh2/VdIake7zXZHD4xVokRuur3B+8Ix9hpzXR95nGnRBofz2gpEdOyAH/zIyxySjl6TY
	 aKXDmGauWSCob2rOr2Cj/UHbiE/3kOB51DdIDP/22CKbhcP36B3AG/BniFrxEO1AObQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Db3wqijm;
	arc=none smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7B37606A684
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:17:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7B37606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Db3wqijm
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-924848d319bso67627116d6.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:17:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798647429; x=1799252229; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T+OLGWUon2iooSSsfOuoxImFO2EUyelG4mwLJ3wlTFk=;
        b=Db3wqijm+RS+LPuXRdGg0fS7Jm90p/mstrSJtkQIMon/qTcIWXhJWcwsfVNnF991xf
         ZU8X4ZWqJfi1TIy4wMcZtShPeFrTMIWg/+/SzeTQsuygqfE9rnL/CEL9BUd0BcMojwLu
         CKZ29/kVH+O3gwvdBP9KgtC6zWlpIAw7wJQMZSHU+DYwPyWWW2WV8X0nTm6SJfujRrzK
         UY7iu8QEkfi88j+yV8NmXtI1Wm/3iqNrSkVSJQiBDc3Clqpiu+Bh0E5UCvVHFDkhU7RZ
         4Hu//wYlvxcNaTrWVtQQAsJFZZVzg+YZShpslrTLVWPZPJ493uN/m5b50UYovoZcGhd2
         ITwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798647429; x=1799252229;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T+OLGWUon2iooSSsfOuoxImFO2EUyelG4mwLJ3wlTFk=;
        b=D+UBRYkdzWp1TVMHL+x3WKc/q2bNeiFePoPD5UYXylAxTKU2PP1nDGtI2JJn5Yn0oe
         dAMTdKb0zfAQd/TVoOGe9UkjgjXF+9ZpW0NqQ4OGsWFnLW/bUiowi2MFlknxJ2/6aDtP
         1NzaWz7sjYQVNiZTKm3X0Y7gCbW09oq8zK1Wi1+BGXC//hP5mtS6h5ijzxFJYEIVIHh6
         K5cEDHNqtoARkYUnxFeqyPP4oryNnwBfUk+qapQGYyEzt/Lb0zybpJFdbIqUo+qYZRfQ
         HqyRGkWZMdDdoVI0zRk5eL7MN4gIeVekNiBX7D65kiBHE4KHSyTgyeC6TXNr1QAaUhlF
         2G/A==
X-Forwarded-Encrypted: i=1; AL+hErEmB3bdDJixy8KQgGpuv45XmY7+dvqpNtnE0kMqdfOkUWy5wyQU6sp2Cfcu1jrG2am/lcIof2h8q0LkgLw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDbQP5lmBCJK+kNjrakOQ0sA449qLgQCH8XHC++QY7qjxL+ZZh
	XO3RCrvJR99krqWmC12Lb+LVTfptm+R+iILXynJdzfVOC4GTaH05b/Ki
X-Gm-Gg: AZFdTZcGroMhD27KoI9UXZofvVAH3wdlubVoooXao94uuVuPeGzh4dM6YbOpZ6HNATc
	Iu1S0BdI5fQEeuefR774mmx5PMBkjG9UOKrCBZzJETOZzbLMRlNPvDSKTX+fYwIcNRow9KLEssn
	r/tFiNrO47Uhdo2OyS1Mu6U0ff94ZZInLca/9g8t/BOuInh4ibJQVwBSAb3eHVQb2SaFoh5HkYP
	UazGD1BJozhj8/zRqmlzeDGABBosORY6lhPY6T5NJgwS6TPLZ80FslqUvH2jjs6dTuepexlIjVO
	kbNRCOJFzKY6Oq4dEq1Y9rphIFQNFvRYVlz0om1HgIEM5n+t+oIDNpYyKh8xv1em0AFyHK4zWXW
	/7IR+aG9pvIXnCmsEfs16O163RxLOc3wXpa2W89yLQkrzP16wShulbKSgHN1yI84+X9DnoN2DZF
	XnKvEaws51UCtBeXl/h8VS75CBR7e6eu2tvuRtv/HwQ7YrxtJT9E1DI92HbLwbvur8f//SBDYFn
	zadQuobizmPZGq6sskJ7Iei5MbYidB/xVHO1nKiDCeSJVFwGkS78vnciXOyK7rWf2gv4XtsajHI
	Q3joS7GLxCNGU2zepk8mJ2XQozB4wHb3ZBsqHaHCAXnvbcFRY/CZHIwjQKwtXPbnQ5hkLWAo6ZN
	7msOmQOSBykBn8hwBtSzv+hTuQj1AMhBKPMsiuq0UwgUPLsWvDoPN705jp0vi+s4aqRU=
X-Received: by 2002:a05:6214:1312:b0:924:7d82:f195 with SMTP id 6a1803df08f44-9249fc86411mr499146596d6.25.1798647429461;
        Wed, 30 Dec 2026 08:17:09 -0800 (PST)
Received: from cachyos-mpg-x870e.home ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246edc58a6sm283408026d6.5.2026.12.30.08.17.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:17:09 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: larisa.grigore@oss.nxp.com
Cc: linux-scsi@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v14 12/15] ufs: pltfrm: Add a flag to manage fixed rate clocks
Date: Wed, 30 Dec 2026 11:17:07 -0500
Message-ID: <20261230161707.272735-1-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261222-b4-ufs-s32n7-v14-12-3de35659645a@oss.nxp.com>
References: <20261222-b4-ufs-s32n7-v14-12-3de35659645a@oss.nxp.com>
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

> Add a flag to manage fixed rate clocks

Tested with ufs-exynos passing UFSHCD_PLTFRM_FIXED_RATE_CLKS and no
freq-table-hz in the node: boot, storage and suspend/resume work.

Tested-by: Trijal Saha <trijalsaha2012@gmail.com> # Google Pixel 9 Pro XL, Tensor G4 (gs401)
