Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499781;
	b=4kjEHMFV2UswnFOuiG0JBJZUA5vucVgmjiAn3LtZpy8mMD5YHuRW8B+jAbQ38kOKr4ud
	 qaX4FjUQSchzstLsW+8vjum43JNXFiyzcuNBrtlbUF1UL7Fh1J6PIqsvfEvztrjfNrdiR
	 S+E5pPZMfAAQ9NW1lJD7VQB0lvOMh0g6HSkNedLMBHhzT2k7qjghmLc7tqB2o2Gi8ATix
	 EqVN2UhoYVZYZ4YUXL6Kt+Chn1/OgLglSrT83sJy4iP/jKOwX6i/Us5eY5mE/SH5t7k/T
	 /hUtVWhtQwS0uuIDMxjpQfy3Lz0P2BF0WonkcJu9jvha5wgHICX3CFxu8gvNZ06jGCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499781;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=mqtGiL90JePCfqvqWV4bIiskAv6iegj00SEpvhex7j8=;
	b=Fz2Te2tmDnCm9rklHiUN2kbsYbK5kYa6UOhXvAY78z8pQBWl6KllpnRpomUJLHM52CWb
	 aF2CEz79NUIcr0GBHYNN6scVTlEso7pxz8O+H+na3wHFpUliaANIm+OhzFlm+F4XxJfrh
	 e/BDzVVL7tQeXLYf27LO7iaCiaEwzx5zAEfo6hTbDVYzKz0/SgcxESozvV9gz16MPtCEd
	 LBmDtPTllnfayEQ23iR9B1NQaFgm4kjuvVoD0KdmsDcbptGifiWzalleXUUHldJL8kj8v
	 JDjXUfET+Pgjjm4HCdsDeNaQ/mNK9rjhmxXcwHCFWERJk6bPEAfDFGoTr3yGqZqJ9UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E8mARahi;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0206606A32F
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:29:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0206606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E8mARahi
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-48e47347279so353599f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:29:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797499779; x=1798104579; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mqtGiL90JePCfqvqWV4bIiskAv6iegj00SEpvhex7j8=;
        b=E8mARahijgnyEZlzpJfvaKPzN0E3gng8dYzUNvpv/uXIxPYQwLFWu+0GWvOKqGpJLz
         GM8hwe1CaSv9o5EDWc6vwXVejm30Xv9Ht9JEEFrVXjO4dVJMqbJN/gjnqKtmpfsRZwZR
         c1MFxNH4Z80b7kUOQJm0IRN+CsxStErQlMmsrwbn/TqG/nBO48isjbVOQjRHK8pDxLA3
         oIvmPgR9uTThRbGROdjsTB1biSHOwQ1gCX3mb/YgtL1BnyXj09hU9NzC5UcTZ9sxUVnA
         j/sQVpQpQzTRqjtmbGdh87iJp62ApESXXuXeZetSAEgJrvBE87ui5Xrstt3pcuuDHje8
         U8cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499779; x=1798104579;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mqtGiL90JePCfqvqWV4bIiskAv6iegj00SEpvhex7j8=;
        b=ueapNfA4pGd7kKXRweu/GWPe++CK0oNFZYdB6V6Uy7gRcq95FFg4Z6OFAzX0Sez6jn
         cysKBgnrUC8XtX05eF0a1Fc0xGieCeGRYuuoaUtyURae8v6eetQBSab/XzHcAVG/O6+p
         kGPv0CBOvnxEVWY7aB1JcY+o4qieOKzueMm5lrPMPWkHINQiD+WfK6qD4ClPJwuV+nCd
         /4NOyYcgKbWiC2+vkrd+v5P6A8tjeFXPqbEdnHfuqcxJhCymOlCHv47bcMWQvUw+92qR
         tsopXs9faoE6cSmqQdm3s8/LwAEnnqF/RL/P3J/e+YQ3JlXst+CkM1p6NbVkK3S0HFLX
         T5og==
X-Forwarded-Encrypted: i=1; AL+hErFSDeHLTIm3bWq3gM3h+H/t7IKIhy9tuGPkVDrgKo7Cl6u4QYGBhdUnFQabCV7rOXC713p/URmG9ZiJfRY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGyCm+FCjSotD1eAT0B7cCoUytf8T0q0ammDmIeQIGfG6nmHEKY
	9o/4SdxH7zJ9GNM+0d2TaxZdUjHfG3vzSwLrhURNKAKOI14dkqd2M6cz
X-Gm-Gg: AZFdTZcTy1X/r913ckEJSt0bKRvAbQrHKfip0v5dHaa8iMJA69MRhj0G7iXmwgPP2Fv
	Hvb1YAkE0uF7X4drqU/rT3sb+PESKmQ9HtzvsGVNd9npBuNhMPoewSDTMqEIlrxwMY2qzhHH0wS
	v/1kPcU9TJN/UUVu/2mKZ2Pq90oBsXgLyeBeDOv3sPRgUJm1ZdcC2c8uvkI113I6FYjAPEeI1hF
	Yg7jdWQ30bQt6c3vTTit8BeKSKN8wiRdqA0QvLhCDUkT9UevVTwL9v1YsjWklCiiVBQPxyfC7Yg
	JSvza42piUMneVNbBU7NW8B1F2MZ496herr4PtZG6RdlrqjwKp2dyDzt7Oxz+eJbtYix7jiifAx
	LpEc/5CPj7GK2WHsw3e2KCACvV5xw5NXWOTM6YvkVqjyDsPcvZdC6Ridu7cU/FtETfrxw+06v4I
	CBwJEJz7GpEGrBsvVd3tfPktgKYjySDDYTTqMQ+7fBoEa25GFB93Y2oFTYU+cq2dDMhT4pHisij
	kvMSJJadR2guyKcW/q/y2V2GRh0iaSJhIO/tHEvBomkmZ+o0SuzGA1eqO2tgHgcwqYljNvEHaCG
	HyZYbwzt7Sn3TmwxS4zyfstH1UdK3hWszM1wAaTi74QE3P97cQRrtoEzpwSO
X-Received: by 2002:a05:6000:1a86:b0:4eb:65e7:b4c1 with SMTP id ffacd0b85a97d-4ec1a883b3bmr2175201f8f.6.1797499778870;
        Thu, 17 Dec 2026 01:29:38 -0800 (PST)
Received: from [172.28.226.198] ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec9c60c76asm550103f8f.6.2026.12.17.01.29.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:29:38 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: Louis Chauvet <louis.chauvet@bootlin.com>, 
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Melissa Wen <melissa.srw@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, 
 =?utf-8?q?Ma=C3=ADra_Canal?= <mairacanal@riseup.net>, 
 =?utf-8?q?Jos=C3=A9_Exp=C3=B3sito?= <jose.exposito89@gmail.com>, 
 Oarora Etimis <oaroraetimis@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261207090522.12675-1-oaroraetimis@gmail.com>
References: <20261207090522.12675-1-oaroraetimis@gmail.com>
Subject: Re: [PATCH v2] drm/vkms: widen the packed pixel offset to size_t
Message-Id: <179749977379.46679.3009312190896659088.b4-ty@b4>
Date: Thu, 17 Dec 2026 10:29:33 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2


On Mon, 07 Dec 2026 10:05:21 +0100, Oarora Etimis wrote:
> block_y * block_pitch can exceed INT_MAX and make the offset negative,
> which reads in front of the buffer. Use size_t for the block pitch and
> the offset.

Applied, thanks!

[1/1] drm/vkms: widen the packed pixel offset to size_t
      commit: d5e920f93daaafb80aa52a2b915e7c722705de71

Best regards,
-- 
Oarora Etimis <oaroraetimis@gmail.com>

