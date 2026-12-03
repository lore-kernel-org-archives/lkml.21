Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307167;
	b=x8sI8Kl3FI2p4aYOsvSf7KXrFri2galsiDQYdjvESwK8GKO0GoXmsG5O92qTjNgMjKxO
	 YoULBrNb0Y8/+U3DFsUsMoTS/fVsZThZeMG1POQtMyJj7cO4kig4ewFmR/vWwFRbxty0s
	 ZqY6nj+P+3/GNL+Nq7YfJXWDuk6y4YUSeAYsY8ard3g1yKua3VD9Dup/7tY6lcNDG7cw7
	 n4BlfO/vEVe6ehZ5wwoRVyYNF53dLRJ0CBblR7B05yrq2eFRJ9/B850ueHJ8YfYKlMGyz
	 AVWG9wzdVQfoJ1WGaJx+B8JYF904JYe9JEiHAVPlpB+B9uZtQoXH6KA28KvbuZ3Q6Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307167;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=eTOpInW90+6Mmcq7h7+rOHWziHg0EfxeIGky84iL0pk=;
	b=IbHophyhZ0bSIMoet0eBVOeljbmVOIBSRlWN3BZiJXJ8mRCvWyrswpCNI65zVJP/P9lE
	 PjUa8x7wzDvSjmbVidiAn1L2voCxK0APMLlfq0vwhFdGBw+7EjJu8wLX8OY9kV0Q/wadi
	 V5k4/Xg/bCCXAKusClNl+yeLJtdkpq6UBdsW+1PPBnW3u87vMwnQK8oTYbkgjLNu3mFHh
	 yGoBeNRpVeHZ52d9I/J0nIPWt4FwxLcJ9zl3fXOi7P2kEAJVWLANWCfNqEWTdm5W6Lz/W
	 xzoPqWfMKwDFjY7lcRrJD/saGYxEp8K7SYEBdPlRQf/tja3GcSG1bs1uLoAkK7+r4SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="UhDg+jZ/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6757606A336
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 14:12:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UhDg+jZ/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6A161F00923
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 14:12:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796307166;
	bh=eTOpInW90+6Mmcq7h7+rOHWziHg0EfxeIGky84iL0pk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=UhDg+jZ/lEuXZIYmmJbqTbfGxy/6k2b4C4NKLccQ/HSlpmE37gvv3+hSIbAMxDlvb
	 sUrx41fxnGZNHnnyw2T1mFhWUGoaMaR4osctT/tVqHrEYZtl+1qKbtUA8ALgoYiA9t
	 e1XFP9RRihzOP5s9OVDG9bZmDbWw4uoTblHyavA7ScHE9n1Q7e038eyNxmtLj1W7Xy
	 hN2tdwI95mm4OD+QFRztlhtT8muHSvR6dQTXjR+Qr1bHGRqBxRTVXjiPoG7Gsb8X8r
	 T5Cl+d6FIOuZbOQe3h4DHmlGqru8kbY0trSBqBzwHpaxOaNg/YpK6sp3eJ7EBxyDLN
	 LqVrnw4ZDpvgQ==
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3acef9307c7so121638841fa.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 06:12:46 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHtDMwApHolB1qiuNvkEsCaIce2jgtbQ1pTMwo8Anl/A828NpwHGDfsMzAWSFbd+5m+NAPE9HHnZZYUD5g=@vger.kernel.org
X-Gm-Message-State: APuU4Z/+nbbBZlvN+p/ItQKNevPqZ4h9mCzS+8khqVJVdrEZA82VRfSg
	lCvyu9rtDTD98CNBaU4g+Njaf/ILwRZh8O2dS2gZ3GvIL4XUGDt0uCwdmqtrgYFPyzDRAF6eafs
	UQZ0jQTARYacJXcYuT8Uw1jhmlW0ANvs=
X-Received: by 2002:a05:6512:4006:b0:5c3:24fb:4fa9 with SMTP id
 2adb3069b0e04-5c324fb5137mr8472890e87.29.1796307165722; Thu, 03 Dec 2026
 06:12:45 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125222606.1448637-1-elkin@google.com>
In-Reply-To: <20261125222606.1448637-1-elkin@google.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 3 Dec 2026 15:12:32 +0100
X-Gmail-Original-Message-ID: <CAD++jLnjoYVRQdiBeV5QF7yvdqiivODMcp+QCVCsBE0sAVNihQ@mail.gmail.com>
X-Gm-Features: Aa3M54rEYhQ6WGWhQNJQv43XiSKm_spvuRL8jedn2VEfmmwyk1MKLLqs_RFPTyU
Message-ID: <CAD++jLnjoYVRQdiBeV5QF7yvdqiivODMcp+QCVCsBE0sAVNihQ@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: nomadik: validate DT pin config property read
 and range
To: Elkin Cruz <elkin@google.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, irogers@google.com, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Elkin,

On Wed, Nov 25, 2026 at 11:27=E2=80=AFPM Elkin Cruz <elkin@google.com> wrot=
e:

> In nmk_pinctrl_dt_get_config(), of_property_read_u32() is only checked
> for (ret !=3D -EINVAL), passing an uninitialized val to
> nmk_dt_pin_config() on other error returns. In addition, val is signed
> and nmk_dt_pin_config() returns 0 even when val is out of bounds for
> nmk_cfg_params[index].choice.
>
> Check (!ret) after of_property_read_u32(), make val unsigned (u32), and
> return -EINVAL when val >=3D nmk_cfg_params[index].size.
>
> Fixes: e32af8894588 ("pinctrl/nomadik: add device tree support")
> Cc: stable@vger.kernel.org

Nah it's not that urgent.

> Signed-off-by: Elkin Cruz <elkin@google.com>

Patch applied as nonurgent fix.

Yours,
Linus Walleij
