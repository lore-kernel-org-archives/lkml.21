Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514549;
	b=FhXaheBHiMpX6LfmOTI0jF8gnee7jlio4pl2pe3Bmea3RHas/IpUmpkS2cQc+Q7RHX0C
	 6An4E1PSpoAQ6bkcyKmK5JPEIlQMcLe7ekUf/2sRHIWpfSaaDF7QII+JMw2/WYCregNqu
	 gsvJIwm2V/kYLuevMknTuB69+Dey30mMkVXA3Jjtlna4v78pgfv0LkpPtT8wvO91T6NYO
	 h131dIFmwNEpVY2nSHr//eCvAUUFJg9R7Cm8e7l3VzNPz8lL/+TozIRwI8NQEpFkM78Ot
	 Ec7jlNRAVoDCml3uwKsdDnxmMUDbId99ebBMUJYcdND2s0YEJ37Te7x3R3CBGrsaU0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514549;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aX0fLSVhN9d22FGIos0xU7LaLYPUa1eqFVNAdDmYe98=;
	b=mpAVkU9Gcz3YbZ50pRDUjnsfpw+Vn3cwh0OyPZUXAcBbdRKirIgozrMRRBsCDuCdZgET
	 es1NJBhW8SD0HIdAw4zYs/mtMJQlREKbV35w6yskj3WbyDLXpZWw6uZpvLGTOznuKoqDV
	 uA/MGG07GbjQRZgH4gnqHRxQfVGPcVzvw8roG0CrC9NdVORLJHwd2uUWNeCF42fdamI0F
	 cM/A/abtwIFUGMIuwvMK8UJYDcNfGAMAzMzPEpQufcpxInQlCXd4m4vONETV/EEkPyetS
	 wkoWuMqr6Sxbhce1lUh+tjtZUEwquk7AW8DpNf1u0rXN50oI+XadvRgG90B3eDVbbhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XRevZcim;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81CB3606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:35:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81CB3606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XRevZcim
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b439e37813so427260a91.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 05:35:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797514549; x=1798119349; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aX0fLSVhN9d22FGIos0xU7LaLYPUa1eqFVNAdDmYe98=;
        b=XRevZcimBP72rTys+LT/H/3zSNkT1eO41ikgoOTw8jvC+L+R4XqQmhEqlHuuGMtNJW
         pDvP9M3eGn1f5ULO7eLAvlrjjaVFpH0g61IYear8w+OIGhW3Ne02Phmk3FDletUQoDHf
         CJPd+xjPMEFzjvg7w86vk+z2JrEHTlaQYkM/aXQgyddvUpWzzETj7NDdKXIrMRS3t+h4
         asOSZI+a7VNdpvs9CTRRAHZR457D9GeGQ1wVju36mTjNQlYiLG5ucF7EjGU7KsEJc+pi
         lWFFK4gsU9MRi8rmmYGk4EkHqx2FNLuzUAonuWccASjl3onIw3yIPG2cdCsjB0WqBEhp
         TygQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514549; x=1798119349;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aX0fLSVhN9d22FGIos0xU7LaLYPUa1eqFVNAdDmYe98=;
        b=Eu9dOlF1h3gxhCOZqVNDGh12s/hamcgcW/U13JtHsHuoKR/6QiYQMia1X5f/9tByh2
         PHtvRpZ/HorDj+ZqV+/KRApmAChBPKTgnidaFTle2cbL+YcDsMWXUDewLZr7jYza7U2b
         OYiu6wNhacqbC2Aqe6TPHsFI00UFbxh/AYWV1y92WeeVyo2X9dXHAOuCFixAGGd3AC2E
         uZqxZzEXP8pZfLMTJtahzRlA2P3O32ICnqwFMV15GA1p4pcSvCVmki1wgbOvBBzAiNjv
         TVfesRP3TqHG1M9GbpaHUMBApJTz57Qso+b+3OZCNSAsBnRIgcJmKUZbq/LpLZxOHruB
         JSXA==
X-Forwarded-Encrypted: i=1; AL+hErHkn7TSQz0qbe1cYNuTBurMum6gc/aGpXWydc6H2PynoAqgdJ/gZGJPXahxkyCKDCqauf8hIK6bqOQxtZQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8CFgi66EKRAYjc+NX7mK0VkmAJP9oJVHKV3+ujWZo0i8M9NmC
	vF8QpFf5sWU0mzbx6Q8cQp8aeh8Vqp/37uSThg/MNtHjV9y8Xlv9GGmTUPX9iQ==
X-Gm-Gg: AZFdTZc8xEjzZN6+VgM8YHF2gt7B9o+8wJCMQ+Pe7M32u7KcLgnVFPbyg9uEDptCuET
	MyU++3q9oR37WijY46h2T+RoXpNulBsYsv+1myzI25NcovFYrZlZqmwRhRv0xiBuZvZy/MjdlIc
	Ud5bhLP5DOPqxj7In/I9fj50XARqCy1JxMJpet6wiOwQiJZ+qfMrKWPZEYZ8/ZrVQJVw8g2cm/E
	/HDOLcQMoPJ7v+KEqycVxWM1PQc2Vu/hV7qhcYQaCrX5WWDX/iFIE3LlTQD07RhxLC4/MQQAeRE
	QvAAo5Ylw9INee9TNb4FSnuHeTqCJYSW+J2MQa/AjBufKAngCrN9cQGP9Dve4DV2enlr0bWX2+i
	Fk/9vGNYHNmfdw9qk//ovLuWglpnK03yYzXiUM6CXb2+OFVfCu58GgaEAEiMoSvH6o1TAS9L3PF
	7lUer64fze10A9llTROXeyrh3wnjP+iKkLQbUX8q4UQcxS8lFY/V9Afawg9ptzO6wKz8lUpObZL
	P6bKa0Y1WPX3YGwb6Qy0bBvC46riNn4M0Q2U+udiHY0ZQpKaAnp6oc7fpAwlTs75Ubaux1aqbXD
	ScrISkIHvTBLqYEiHCY/rNamjxaIiH1LPdLTQ8I1S4x9GVYH9dbHJkvnHbg9Qb0W/luPmK76ZWh
	q5XOk9Rk=
X-Received: by 2002:a17:90b:48d0:b0:3b8:a67d:ba5f with SMTP id 98e67ed59e1d1-3b96fe3773bmr1381984a91.15.1797514548864;
        Thu, 17 Dec 2026 05:35:48 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba4acesm16539148a91.7.2026.12.17.05.35.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:35:48 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Haoli Zhang <26031212468@stu.xidian.edu.cn>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Keisuke Tsukuda <tkdkei@outlook.jp>,
	Neill Kapron <nkapron@google.com>,
	Jinning Zhang <25031212117@stu.xidian.edu.cn>,
	Bin Yu <byu@xidian.edu.cn>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+87802e8946bb3ca6c325@syzkaller.appspotmail.com
Subject: Re: [PATCH v4 2/2] usb: gadget: uvc: resolve linked string IDs at bind time
Date: Thu, 17 Dec 2026 13:35:27 +0000
Message-ID: <20261217133527.107053-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216135805.479819-3-26031212468@stu.xidian.edu.cn>
References: <20261215094111.20760-1-tkdkei@outlook.jp> <20261216135805.479819-1-26031212468@stu.xidian.edu.cn> <20261216135805.479819-3-26031212468@stu.xidian.edu.cn>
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

Hi Haoli,

On Wed, Dec 16, 2026 at 09:58:05PM +0800, Haoli Zhang wrote:
> The pointer-based string-ID lookup follows Vineet Thakran's UVC patches 2/3
> and 3/3. This patch adds configfs dependencies to keep linked string items
> alive until their links are removed.

Thanks for picking this up. I'm fine with your series replacing mine,
and I have asked Greg to drop my v2.

Since the lookup part of this patch comes from my 2/3 and 3/3, could you
please credit it with a tag in the next version? Co-developed-by would
fit best. It needs my Signed-off-by as well, which I can send if you
agree. If you prefer Suggested-by, that is fine with me too.

Please also carry over the tags from those two patches, as this fixes an
out-of-bounds read in uvc_function_bind():

Fixes: 08ddd71bf020 ("usb: gadget: uvc: Allow linking XUs to string descriptors")
Fixes: fe625755370b ("usb: gadget: uvc: Allow linking function to string descs")
Cc: stable@vger.kernel.org

Thanks,
Vineet
