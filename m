Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797826245;
	b=O9DgfetNnjO7bE/94+lCAGEsJqUlZRs0LuP1rFqeshux584IjenUhrSsSaQK7YJM2s+y
	 fxjuNprIS8zH27lkMB5cQOVUNO06tvJ7YGxlpEE/rRJj+JGE8+ttCXNP6xWUqlRsxn69H
	 k2qHyuzJ0zu15I+ubM+GAFieVbKvN/juXzMbVczgtuIWMh+clSrqUEK3xiEiGmLYGW3jA
	 TPddgWYeClgJ+9foTATxM4uMyfflKjOwng4+TjKIhi+MiuBhGoEVhtdK//uazYYPl/2oU
	 dof2yZgJhCVh3R+olAaspTMNVNtKjmnh2OC1ZtQ83vjBXJ5B12G1/RsnMnPqxCEHEbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797826245;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Zd9CivhZxI1JEJcGVeAieOOCymYZrTLmONn4uqeHmfE=;
	b=eueMsOhW7SW1uKZAJMYi2R/ujD+TrHoxRU6iMYK3678gOTZ2MnNtpGF5mB+J/INidIVH
	 TdRfRtoSfkGJv1N6L2wb+AVJK+si63hgupEtxxN6bHUOjN9lApTX4D9vVvAjzeED8F0KQ
	 B2b7VhBTVvbj/jKC5yNtHD3eYKvhuh/v3o03PWyQWz6jfGSqObMiCg/G3clWYT6Xzl91/
	 WNX2fVuKus0aAJHhuODdVk2+0RACLISJ9tpZ/PVrO6Z760qw3S5jZW8NDjYCe5ce7dPH/
	 N4c6tSsizu7z2kVWV+CUtxxSPDMMoxn5R2ttVrsMwwxmDGdXRgijry0z/JoBy+Jff0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N0kZ6JCa;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B20C606A332
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 04:10:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B20C606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N0kZ6JCa
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-952c36154ceso115705385a.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 20:10:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797826244; x=1798431044; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zd9CivhZxI1JEJcGVeAieOOCymYZrTLmONn4uqeHmfE=;
        b=N0kZ6JCaFGa9vU097LPu/sZ3xXZRTl/rfsBgClg8XdXQM8kXWAVKRlrmbI3hs+aQF7
         gak/pg/F/5fzuMHWEYVkIas1AWAZZZaciaKYxES2RSDPQb4Ko9VYwIbRgUBd8hyb0wpP
         fL0r0A5tQkm1FLXcrDePWX2+8WgdWbOkQVesBZrKyRz02ukXg3Zpi86kQRgwzLQaF3xv
         PzE14o1ejTEZl89YqoXo/icFe6Yo33h0GFmW8kP0r4HP5JEyX34lnEhrzHINzkcjgb3Y
         mVzH/zqFML/ci5SOgkk1VfMUzuXltg07aC8W8LZerzpbRqR6iBdzeAZVW8LcAsv7qglU
         cOgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797826244; x=1798431044;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zd9CivhZxI1JEJcGVeAieOOCymYZrTLmONn4uqeHmfE=;
        b=xh3481HV2mWlDyC2Lf7tFzvQDVLRpn7Gf9QqTQvy0mxL0i81sNJeHdqNg/kpvLlnuY
         3zp+IZ3Jqqvy0dQEQX+vkcl1yRrPmW1ipQNpXb8FAGLoJ0vuPcpO5zn44ZlPpq2PK3Wt
         MbDk6LL02PDG0bNVWwtQ4KFB8ebw7PzUHF2qE34PXQd1FvLZbRIV6ikjGCE1I151xvNW
         mtZF3YmqgZWov3az5LgsJBuAxEq3lnzjQKJBnesCLb+lnXKPrKlu+IWuAzTBYzq8L4EO
         HWu79y/WVy3uZOCG2znqYLhxF96a6MBAR66mtxcdeGSIF5qMsbw7lbPVMwDYsmRzF3Jo
         p9Ug==
X-Forwarded-Encrypted: i=1; AL+hErGtVy4+9T34A+UpKnnk+ubJ5ApOgr3WKdlPrMJajL01Xj8AfBsN31Kzt3MdmxBTQXVwOV/tN1LjvIdm9+8=@vger.kernel.org
X-Gm-Message-State: AB4q+uF0ks9DLQ1Rh9ijtrZVQZIIfwvHK58n0/R99F2NPxO60CIzQsFa
	RK+jrOqLlU5JexUnE04CDlK/D5uenxHh9sev9Ub/OcDmHfm4aVGtV8hp
X-Gm-Gg: AZFdTZcqwJN3HQDHYGpAZBAt+hviKZROtCamQTApn+0CRWiKGJIS8nC24MGrgce5JoS
	no78sLAMbx6hbu2J+0YE4TfL5BoU3eZx0z2yKancZg/rfPkjfmKUwnnliWIV5BLYovmnFx78QTj
	RgY6J3gPmHC5vrBsUTQQTMf50BL2K6J9utMM959Ygswa5xshKqNmn/bd4D5Y++p3b/MAfwjrI6/
	1tSpQs0xPu8Xi9rnB/1X2AlUCbCE2pk6YfCd26xn9GTI7BiRMm2yf63EJc8EeMvNI2/fpPlg45j
	t2ZHWLHAjVxGE6nfBIeIXmzf2GbBpZ1bd9FObpvTyaKzBseZhMsHhyaD//byRHDaPn7KamUB506
	IerVKfM6ctzpoihM8sWeBen1glrtHIa3sb+UoDccok/cxryVhBrHD94zNMYBNod25+/zjmfCu6L
	aL2V93D2BOtMUyfSCdR7kA27gY62gpupEH0ctKfy9KKfNHwx3xigVMR+9l4egVLXT2U/i9sqhnS
	Su6Wb04URNwFs27CseDVq8F6sTerprZjzUiuF0x5ZDmD7bmsCo9BPx3WS3Gikfyi5EbF8iI1/mE
	rRcWiY+cFKP53gtYDaYVYrsJGbFccA7aiFjkCgWWXI18m/NIR4OhKHUranUuxOeEILRAw6PcTd1
	igPBbdlIqsKyZCpxIpACnEMf5dldhlNnqidhwghznsSu+dLWuOZw=
X-Received: by 2002:a05:620a:448c:b0:94c:993a:82d9 with SMTP id af79cd13be357-951da0ba345mr1160876385a.5.1797826243947;
        Sun, 20 Dec 2026 20:10:43 -0800 (PST)
Received: from localhost (drmons0552w-134-41-85-211.dhcp-dynamic.fibreop.ns.bellaliant.net. [134.41.85.211])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-95262f128dasm393161285a.31.2026.12.20.20.10.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 20:10:43 -0800 (PST)
From: J Sangster <jdsangster24@gmail.com>
To: Takashi Iwai <tiwai@suse.com>
Cc: Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] ALSA: usb-audio: Add native DSD support for Creative Sound Blaster AE-X
Date: Mon, 21 Dec 2026 00:10:22 -0400
Message-ID: <20261221041022.685287-1-jdsangster24@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210135337.567806-1-jdsangster24@gmail.com>
References: <20261210135337.567806-1-jdsangster24@gmail.com>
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

Hi Takashi,

Gentle ping on this v2, in case it got buried in the merge window.
No rush with the holidays. Happy to rebase it onto the current
for-next or change anything you'd like.

Thanks,
J Sangster
