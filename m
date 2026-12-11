Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999898;
	b=AxMr9/AAf0dU5VK7mbf8O2aMZPW88heglxjBCptEaWX2vSCMop7gfSX8dDSg2/wjunoU
	 JKKHvSOuPV7kiPnBcgX6tpxMul76v3GTE5bzeLmJV56L4PYUReVDSTu4bxBiX29lTQHEx
	 xYq0RHJVLrvZNhuAZuTDw12bARnRhu8XwW8t9B6tTR5owyBPecAREW2qnD5DFnETpAAEm
	 sOQEqngdhmjZbLKobsLwfSn+BmS2LIjMDm+P3idK0ZGp10Rn1iVoK7sFw2J8DTYdsuIUA
	 3ckCzO8o6tEW4U8uXtUWY4dCYaLoOoivkDeTuUJioeYPgBj3LK/0W3imd9BwNLmI91A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999898;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=TeMKGj7gbpRWPpVQuE8/HcPzgPirj833EK8yM7zZXeY=;
	b=UhTlm2jWMwd+0668OfLGpnGOxyLG4ckdHhAdaWuKjNWkDd7xbokOCRQc5+0i0e80RjVe
	 avY1XiG/ODmaZ+RUn22XFdY51dlSY0A3fYt29F/ybYpZfBc+p1IV2dcIPq6GaU2Hm1zqu
	 YxDK/auWSJlj+gZncAT8pE7EClvA/7hEmYJZHfDWUxJv5dq65QTgmfj1WHG7zBcBBxsGo
	 xNfH1Fv5hyw5tDhA8u2OLkjMhwIjSrmKfzHUZOSooSvTieZ92fJHbxX/WwrlNWlhHYXa+
	 6xzCzfTFs2zRUnC2nIGicYU2otgsUcUBPXXb6Jimo1czHXYwe/qbfPZLLlfgD2kS81Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B+Jh1ZwU;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F1B1606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:38:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F1B1606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B+Jh1ZwU
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b4cd193b50so516649a91.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:38:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796999898; x=1797604698; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TeMKGj7gbpRWPpVQuE8/HcPzgPirj833EK8yM7zZXeY=;
        b=B+Jh1ZwUNIZBaM4QINAlAFYByID9a7CcdNEBUOSefLjtwS9ukIiNOHtbe2a3HDbejt
         jp/uBcltOX2hVdwXeCQTX+YdgODiLCedVxrpaGTfgdkjoOSJvh7sJMfvavIzpnXTqRfl
         3EtleZNtCkUj9WQpPjy0VF/HNkPG5uduaVviPAtQ2Ja8cpPvdUfZ++fQHOFKUsgaBhWd
         tplrgXzDTQd6VjxsAk/EX1pHHYi1gkdtByUJvUDKfGRvxEdeBZN3e7WtVdfXQcy875J9
         I0przdHAeHBe2WbzhmSw6zlL5isp8e5f6F1wPXzxjXqwTFHTKIPwPmNGDg+QdK0R4EH+
         eyOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999898; x=1797604698;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TeMKGj7gbpRWPpVQuE8/HcPzgPirj833EK8yM7zZXeY=;
        b=MW3+jfa89+zFPwRNjtxxaMpst1SN3T50CXWd45hrMK28v94qjiWfACUb8a33UmnZic
         VfeHR+RncMnjhNEuvHXYF+lqwuMMRuPdZQMxbjJ+6mEoHQNppBj42QfpLDkxbIdVNKUA
         sSUL+2PaexEh/9bNXM2KpLuxmjfw15xcCMTyYN5vBUptwt4GzqaX5YKykMT6qBNXI8/v
         oyrrl6qsYhf+72Pt/s4fH4lOERDzEdr1Oh0lTv7wvwOrE7nuZHrMLQPZAENdX6LVlWrd
         6uMlHkcySojLxKuGDFH93JZoH5BcgyahiGFUpoji+fS9tfWd1YCs8lF8Zw0V5w8iyZXZ
         rfjg==
X-Forwarded-Encrypted: i=1; AL+hErE+3MeCpxSG1CwOt3XPVvuueO9bhE1ym+yEElK1fs1wFuIQKiYQBz6Mx5VCQXHbrngikJYvt+axdClKm3U=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3T8HQbflnZQUBy51izH550krRUItn31gQ7WPYTL2VX1YAEauG
	EN0976TByyHGfmaxaW7Uzxi9psfHwNF1T8ALXfhUd5VoU2KLJERbXTiO
X-Gm-Gg: AZFdTZdMmIZdf1spsaw78J6chaaxqp0FItLXtErKxCn0YldgTR+7Sojn1qUlBzBvj5g
	wdJRhe1jk0Q/DlvbKQlh7keLCp03wO94va5Q3px1N4jzZN5YLkZn25rFsIIRU8z/W9pRxHikMKK
	EL2uhuqAw9NMDwGaYZwGu1EXxIGUGDIaxiuI/RE9yo1QzM+i0RViqS2W4UxMFH9FpCeqq6yJm3t
	KOOCwrYjHwd57E49kAkxXAyYltYGCfO0C9iI6nwt8Tc4bW4rae9YnH+kWKHe1cIY4Ucnwyy3BiR
	zw+Is8NNU6Wh7HEAkuMVs/t/8z1rEccXGVVSoPMnXAChqWtlAhZYOgmwiqhXBkywqA08MxTnfaL
	m81YeOT6wA4WNEf43i/UacaPgBo7IdWOd5Jm4GvfgAoOAyNY///T/A9axh9GEXmaVM40YX0Y5Y3
	9uUkWo98tUD5oKYqMwCsmICpAE+RoZBInxwWbvgAPP/TYRYCRIOtLybJHdi/eqPLZUZNJA0NnG7
	nd1YgCcrCTazMaRcvGkltuxjpiCFpZR8c04PyD4XNUKqrUw7sM+BzLNlfT2wdkan0apk4efwOos
	vgBvSB860d5vYK0g+/R93Sk3G9G3o4mPmLU=
X-Received: by 2002:a17:90b:588d:b0:3b7:e56e:49b4 with SMTP id 98e67ed59e1d1-3b8ba7e6719mr2283751a91.51.1796999897489;
        Fri, 11 Dec 2026 06:38:17 -0800 (PST)
Received: from [127.0.0.1] ([81.88.147.213])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3cf6f5sm2045170a91.2.2026.12.11.06.38.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:38:17 -0800 (PST)
Message-ID: <6b1c0ad9.05085ab2.56b0e.a841@mx.google.com>
Date: Fri, 11 Dec 2026 06:38:17 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>, Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, Bryan O'Donoghue <bod@kernel.org>, Mauro Carvalho Chehab <mchehab@kernel.org>, Stanimir Varbanov <stanimir.varbanov@linaro.org>, linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] media: venus: vdec: fix drain and restart on SDM845
In-Reply-To: <20260928-venus-vdec-eos-v1-0-6e9eb3ce9849@ixit.cz>
References: <20260928-venus-vdec-eos-v1-0-6e9eb3ce9849@ixit.cz>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi David,

Bryan asked for sm8250, so here it is: Xiaomi Pad 6 (SM8250), Venus
HFI 6xx, 7.3.8 based kernel, both patches applied to venus-core/dec/enc.

1080p30 test clips, 600 frames each:
- ffmpeg h264_v4l2m2m, hevc_v4l2m2m and vp9_v4l2m2m decode to the end,
  and every frame matches ffmpeg's software decoder. The same is true
  without the series, so the drain path does not regress here.
- GStreamer v4l2{h264,h265,vp9}dec with a flushing seek in PAUSED
  before playing (start at 8 s), then seeks to 14 s, 3 s and 11 s while
  playing, then play to EOS. Without the series no frame comes out after
  any of these, and EOS never arrives. With it, the first frame after
  each seek arrives in 13-28 ms, and EOS arrives.

Real playback: a 720p H.264 HLS episode through playbin3 and
v4l2h264dec, started at 13:00, seeks to 2:00 and 20:00, pause and
resume. Without the series nothing decodes, and the decoder hung hard
enough that the tablet needed a forced power-off. With it, all four
steps work, with the first frame after 0.53-0.80 s.

There were no venus errors in dmesg. vp9_v4l2m2m logs "capture: driver
decode error" about 30 times per clip, both with and without the
series, and the frames are still bit-exact, so that is unrelated.

Tested-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com> # Xiaomi Pad 6 (SM8250)
