Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796493851;
	b=Yn/K6ZMgEgkR7OGeaJHy9wCCxwkvaQxBHxLzcrjDMvJ6k1Tn8Hl3+yAmigsIIze2syGf
	 u4+64sA3brFrRE+O2T/rDCeWBiX96Ky0H2c20N0wQSXJ8PQodHqb4FA9D9NKleO6O70pY
	 DArYY9zRzrqL8xWmnMLl7tzM0nqV/ZPtI4EtAVF6G4A9F0Dy0bDqTI0oUABmob/R/3z7D
	 ptFA2F3HSwIm5TU+RlS8AeXDEFq9y0AvMRw/CIy/VrPF++t8Xz/0Km0UmRm++I0gyKIO6
	 nGnG3DWBmKMZdgtgpC3wxq89v+6hTT1SXCcfW/7cZehyoyLf3HZmnFwbPYrzpIrqt1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796493851;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=8TXEb2/hZCKrTzilMTdLTSR+kQFsxpzoiBs7+uzXpak=;
	b=OfX1ZhAwxwUEq44gsoLApSvohKoSKF0a8qPeGJntAyqVH7aKpEI7wo7uJL1NISyV6rwn
	 lBr4OYhFwwYx6EKallTHcH+3RwPE6AXmRx8bHV+jYOGn9ffhyw3okbyokU6Wl8zstfMUY
	 VZLhxFVjU/FUVntpbdjXQoQHobhaEta582EI83KJkEykDsVf+s93lEkoRB3Tvuv2AuZn1
	 m3qmBOBmANbhEj0usUPen1+TgrOvgrZm5QxMYgfyb24GB6nBgd4f88YKM3+IVSmK8oogQ
	 r1Ww0MQuHHqaG/OnJpMaHdRB+NhPD9ywa9NXSiDs1SVUKlQk45ycTYt9zG4/RHqqvfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hM7xj2NY;
	arc=none smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 083F4606A337
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 18:04:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 083F4606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hM7xj2NY
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c08539c827so1630530e87.2
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 10:04:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796493849; x=1797098649; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8TXEb2/hZCKrTzilMTdLTSR+kQFsxpzoiBs7+uzXpak=;
        b=hM7xj2NYsYasNLmQAn0id1bcNUg+UjtEw4knJCVJfG+HgQXOdTayEDssN/V9TwcLvs
         liC9/OoIG8+RIPXdQl0LpALNmV+nVrYY3ksetP44F+5iQb3IFTBxjsBZJhelTImh22K9
         ++Z2a9DgJF8yQM9+qwCRk5E/2zAbwHG7BpHcqs0g8epQy00HMOBm3vIjpZxlc262enev
         2c4YpRwgDXsuxUHwXv3tyk8TAxYvXWTSnK8zGhAMexPpGG+DpoktU8Zdxj1j5+hlDNZM
         IFSzDTTKhykrr4FeAmHi9KfKjgqAZyQZn/e2rL/VKBFjR9046oZLQKLIgFh3PgtL6CE5
         VGdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796493849; x=1797098649;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8TXEb2/hZCKrTzilMTdLTSR+kQFsxpzoiBs7+uzXpak=;
        b=rFEfFM8sa0lHpoZRjnjaIe2mD+I0cjLj7OdQFPx9yPY9iwgPZaOGWphfr0Zslp1wyB
         DdMg0WcLZRT3uBkXaNiZSbBFwo7WTSX7SHRqBb/C/Fdi4QO6mlhwGgvc1Bfy3b8HsMb+
         sDscgD7g5vqOipuvfnmrve5LcTJTK9BDq3i12I+rOdlnk4j1gWJJUQF6/+0UnS5gIeR6
         RYWpfJLoisfJJQ023t4P1gMr+xmg/Cdm7ikF825xSSlhYPAL/RefEiJMzIql4GPJp4cI
         VC+9UzlaXuvX26amobTRoXuMgCxshpfCK+ZKCkYcXtNeLTHW0J8uWgVgNR0KgiogFDDy
         YflA==
X-Forwarded-Encrypted: i=1; AL+hErE7fSaW6mmwJTbaCRdIfbg3G9Zzp7Ym2n4IJ+tzvPeSiScXOrgUQd3/yUf3zEyL8s/X19JvwO5bMne4lS8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEIUms5E+S2r1okJpeqe57aOLj4m7dSJ0HzINq5b0ZLb/We+zbD
	PnGLzBfjOhDAWfU5hVuRQ9EuWDjGvBlCQzYJQi4b1WtY1dnibal41M6J
X-Gm-Gg: AZFdTZcP8MQgbFKbmyfJ44cCY8/Lk6Ktw0Jv/CYqMavrdsTsd0ozIil8J567Fkkqj+A
	LP8eMyMBqF+TaD/DhIitB8rrRAoIGNecnC/m7iJZSDOIW4Pg3v+qDNR/H2wFVqoPMZ0CFm8J/Ha
	56J/iAsGdrtOPp4trtlMyiV1xyF2s0BZc5TNuq7Wiil1DD4nvrlOhzui1Z/uBxDUMsoYTkk9rDv
	+rd+1deFj0EtYM7vpMQ5sCyWsy7XUOJNjAp5DXxNWrmjS26J5v1iBXVUNDzAfr6Kpw0m9NTQJU2
	9iKa3Q4yQVvoVQQ9+JGuSKzA4UzwBySeT7z2T5lzkoiusDa4Z54RI4tMcqoaaZRuzrBVBzRMMUd
	Lm969dOpX57vw8lU6a7Af34CDv0eabywjpZzSVjJdeO1Y9nqRt+XJPJJt8d+8Xsbx/uV8Z7gM0R
	tk/0cPRU8ATIFRtC7ZMB5UTMp3F1llFFIa/zOqkU6YrLXt723pS7TioA7hpqwfPjGf8A42dAyX0
	gtC6zFTX3VfMw2Pj5onBwcDPq8VgNcZ6rFow/8X6hKPGpkpQZeXIbW5kHcqR1t8L8CYDlqZIu8Y
	kefImxyXMzOrMM815fMmt38XI+79vi4OPJAeEEQVYpDx96OQG3tfpeIFuDr6QNCYweZR7ZSHhEt
	jws65Fs1sLgIzS/155IcCKb9s//GWkj+gCF5j+DEKIpyKw7RY+Uvulw5tij/c/Vxmbz/g4N6EoT
	C8GUUjX7AxUd/gYfmnvMcgeloa6qkzZpc=
X-Received: by 2002:a05:6512:252a:b0:5c3:5fb0:8519 with SMTP id 2adb3069b0e04-5c386165aaamr1416475e87.27.1796493849162;
        Sat, 05 Dec 2026 10:04:09 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b0036cb9f9sm20906591fa.5.2026.12.05.10.04.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 10:04:08 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
	Bryan O'Donoghue <bod@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Stanimir Varbanov <stanimir.k.varbanov@gmail.com>,
	Hans Verkuil <hverkuil@kernel.org>,
	Dan Carpenter <error27@gmail.com>,
	Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	linux-media@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH] media: venus: core: look up static codec nodes among children only
Date: Sat,  5 Dec 2026 20:03:53 +0200
Message-ID: <20261205180353.1404720-2-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20260928-venus-of-node-ref-v1-1-7579fb84445a@ixit.cz>
References: <20260928-venus-of-node-ref-v1-1-7579fb84445a@ixit.cz>
Content-Type: text/plain; charset="us-ascii"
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

On Mon, Sep 28, 2026 at 11:42:39PM +0200, David Heidelberg wrote:
> Use of_get_child_by_name(), which only looks at the direct children,
> where static codec nodes live, and leaves the parent's refcount alone.

Tested on a Xiaomi Mi 9 SE (SDM712, sdm845-venus-v2), on the
sdm670-mainline 7.3.7 tree. Without this patch, a few unload and reload
cycles of venus_core ended in "of_node_release() detected bad
of_node_put() on /soc@0/video-codec@aa00000" and refcount_t warnings.
With it, 15 cycles of unloading and reloading venus_core, venus_dec and
venus_enc, each followed by a hardware H.264 decode, log nothing, and
every decode works.

Tested-by: Andrey Derkach <gabin278@gmail.com> # Xiaomi Mi 9 SE (SDM712)
