Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.160.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797432935;
	b=oly2Ebu7kWgHfwRo5Ko8AmWMdwMUeSbeI9jjKZMLv28Uu6bGfC9D5R+G5ZWq81NBzjHB
	 aEwHDwz+8WzLIxcmnLDFtNzLDOgOhj80fSUhAFSd4E9eVekj0Ih9r8mxWTfy0/sPPhlru
	 B0a4lJM2N7RsjMUwzJCEqgl6uHfUy/P/WVtLlK40B7kzf6BA0yfr51W1ljCHK+02tuyvb
	 tqY010anVAsG6aLz4XQs7lr6wsX5nczRvKzjpE80oAEvFKg0cDbydaiJFdEcxHucLWqcX
	 FpsuEtNBovKLty9bLYxFDpOr0eT0mumhp+oBSSZwiArQHKykLkhHAa8tgAftl0RZM1g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432935;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=mnkor/u/YVyfgTjAMqQEr38oYBdzrapjTTWPq4h79Hk=;
	b=h1VNvdJwq65Dtria2xyU3Y6xpz3/6J8uiYO4v9nqEiAW9aJyM8vnQwDgxQL5PQ4Fxg3j
	 hVCBooMZpVxS1Kfc8SP/pDphmLaAqPZPGsDnvcH99Dsr6p5tY6jm8xgYMcQ66rVzqzu+y
	 Ker7/FW7GrdAtx2FT2+dioF1coFfYGYLAqafogDKqB/EuEPCbOaf2YMnYCMa+8LUi+/j7
	 tiiOfHpctNTPriY/zv833LxR7+YV7Vidz2OL1up6V67WpfkKE7Z58BOEKl60qjVl7NTwv
	 7TR2Ea2DeM5isWLm/h6sPMy8jihADGFOxMmigO9nBpFseFmDbj3vNqV5A0GBYEGQlMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=thegoodpenguin.co.uk;
	spf=pass smtp.mailfrom=thegoodpenguin.co.uk;
	dkim=pass header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=fD53mIum;
	arc=fail smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01F93606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:55:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01F93606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thegoodpenguin.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=thegoodpenguin.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=fD53mIum
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55e0e8bdd43so13547411cf.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 06:55:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797432934; cv=none;
        d=google.com; s=arc-20260327;
        b=JoBLqNHbIFnnSFCTSKQxbtj5bLcG2T3xAh/C/CLBbRTi5AoyddCpCqihlslL0YxMWD
         +G4xw6jnq7MIpYMLh7r+cdlHvFDYe/1wddIsMUPYBo7xNtLfsuT+qbSKjpYGoaqjKqpK
         5VlsmZF7Cpik5tfm5RLm2ch1/6UHOo5qDLclVX6HzSZnDDAMGAv7/9fyNLSj4NH4mufZ
         f0NKIdm3+gq3ET8nS3i/8noJ8e8Z7Gg64iukQH7fYCPFqmgRgLCUx7+OAimEIBlPgusx
         LXDK4kSFDG0C3EopBjFk07D243PUf+6nCPy2JFJXvyR+NgUe+ARn9QmmL1fREWJ6aoCz
         dDrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=mnkor/u/YVyfgTjAMqQEr38oYBdzrapjTTWPq4h79Hk=;
        fh=x69EJlQ94kqJ3kHe/DUbKIaxYL4hN4ylFatD+yOaYNc=;
        b=N2EiXQVabH0e7eWriXfZP+bNj0jthZWBvGY0abJzUvgImRR0p0duDNeKRlP9S5mLdZ
         fxVNKIJj0sBRaAB/CvbXKKkIp4noyPpoxYbbXod+AgjbsGXY9xY/UC08AnkcrJ7cvMTe
         xtNhBkNe6FGzgHl7Fp75Untg0YMa8/myfmT/zwGkIYC0nppw2umNEie2qUmKLZ0AcIyY
         bC85ogy+z6Wwg6PFKgSILrbgt+VWAyL6KnnAXWl8GO7muy79IeLnvF5FARlvCxWXmaQZ
         9VuQ/Y4LCxxoGiSjp4JjYknGCFkhdUOpN8n1sUvOi6+6RyRizX0zBk2+kjq4WtF99ITV
         LZTw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thegoodpenguin-co-uk.20260707.gappssmtp.com; s=20260707; t=1797432934; x=1798037734; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mnkor/u/YVyfgTjAMqQEr38oYBdzrapjTTWPq4h79Hk=;
        b=fD53mIumg4P+n0aZPeUSrB/5WjU5Fs2ElUi/UV0L1++DSZcScTMpa2LMbKzYMsXseQ
         y4HqB+rcYd2ggmT1tCki5Eef/j3JUhhO3xtyzdSG7SiHgzB0dP3yYO4q7t1v813YPcX/
         FGd2il3d2cwkKdYvVuUe4CnX4yMU+vbGVe0nQkHe2O4hH0l6rz0EgOl2PWSphvKCfz1v
         +2+3OedgAxDRZQZKh5cN+OGBW3DmKCzbEcaZBLAWDXkbq1sItZnX8U7bm/6LCK7WzjLS
         WvjEoucHaDxzv3Jn0zss7bRkHonHJNINdt5lB4zugoAiE74wxAloUfUqSWevDW9JjPY8
         Y4Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797432934; x=1798037734;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mnkor/u/YVyfgTjAMqQEr38oYBdzrapjTTWPq4h79Hk=;
        b=1Y8Occzv3PvgFxmhnjpzHjWUyA42uZXE894Wc/378kb3K4amzhqs0or0jWtK4RzISO
         2iNceOP3Q1Lm7A0nJDcDKrsYvSmQWYheTKQDOehaIl3y7PVrB8nMC2ovjdnK4oNQVSJ4
         jhsz8ZjAc0/GWz9bRvu7RI3YDUqYW/OGq2oC6h3elqkwIAk8g/WIaZNrvm3+43Zpk4GE
         Km78eCAIaQcF9+XglBZ+B8yM3UzJyJCd2qo++N5oiTSxZoeIKYU/8FmGTzlWbS45mg1T
         /NO6psWu0eQyZZzx6Z1xEMjIaVFxkuqSZvelKWIFSJVv2T3fvK7+w0cOMNv8vWGH6yP4
         Zh5w==
X-Forwarded-Encrypted: i=1; AL+hErF2nSVXNMpOn2hjJL+jYfWUW9inPiq9O9gFanHqNybQjfLWhkmGOkj0ev1ggwq9YgS79/2G78VqAGRzEHo=@vger.kernel.org
X-Gm-Message-State: AB4q+uG10nz3ouqiPFmNn+LdqzTo25YJ6glcDesKpGRGkaR7xOaLPqQh
	0Dyqalv6WBKarLBXfnXHeK+7DA4UPxN31nWjUsyYvBmxVre/rpUN6pJWjkUVILTl4YU0gdosnNW
	mbsx6FCfHN+BtjwrgVhjzN9qq1HPQZt4p4xQb4odejA==
X-Gm-Gg: AZFdTZdIHHvu2p8EwRJoMPM7wOpocd2nc6QT3iTQFeRoY4lf8FpfBDsYDA02mfC2Kw1
	O5q1rTPm87Nq0fOsqdUje28eIJm9yazZbNFfjKEZWX4X+vCgtn4g0kkm5Q/wNclbCm6+WRWfyoU
	cF/rs7f+6H6cU1J16tJY82FdVHn4/Kcvjo0dkMaLosWld8nk6+0GfhqK+4rady02f/pN9loZ+Ls
	p5pGFST8/rTD1EZo51bv0kIBrZd2Z5GJqOqvQhy7CiQU9Ew8ZayOQ2myTZGi/Ox3Fb3g3K6rSfi
	GJ0brEhSDQDCgm178kIAiprxxIjhxxnWZ7ic9E3oWEiCEJtVo2f2CpSDJ5kpbmgSsDovoAgBcv/
	c9kn/tUoyDKhH3cUpVV8uFIAn3GH1NlYFeHIp1Yi/wzkwWiRGAfQscIDD4pxe/bECTHZt4HfHGm
	FFvcj+kvgntg7CJQfXUR9YnO/EsSCKxGs6KCFDU+1oVqVAb5cVjH21
X-Received: by 2002:ac8:4a8c:0:b0:55d:3795:f941 with SMTP id
 d75a77b69052e-5603dc96357mr41513551cf.29.1797432933945; Wed, 16 Dec 2026
 06:55:33 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261106-acpi-mmc-v1-1-00934babd69e@thegoodpenguin.co.uk>
 <2ba59618-e537-4593-a840-744b2f26eb4b@intel.com> <CAA6zWZL1bSYNkOsRpANDwHSAK+Cp8GvbXnNHiP9fecA3ZP+Ctg@mail.gmail.com>
 <2ab4873f-cc98-418d-9358-df781e06c025@intel.com>
In-Reply-To: <2ab4873f-cc98-418d-9358-df781e06c025@intel.com>
From: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Date: Wed, 16 Dec 2026 14:55:23 +0000
X-Gm-Features: Aa3M54pq1i7jxVbk7lOENptHzstqEfXc-qeTR35cgMOp0fipo-dGFoYv4MedKCg
Message-ID: <CAA6zWZK0rTobMOu-EvBvTfzarDyd859x6pVCfJQ8zXDLKKSf-w@mail.gmail.com>
Subject: Re: [PATCH] mmc: sdhci: Use named initializers for acpi_device_id
To: Adrian Hunter <adrian.hunter@intel.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Ray Jui <rjui@broadcom.com>, 
	Scott Branden <sbranden@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Hu Ziji <huziji@marvell.com>, 
	linux-mmc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

> Patches routinely prepare for later changes and say why.  The commit
> message must be able to stand alone.  Yours goes out of its way to avoid
> mentioning the actual motivation for the patch.
Yes that is by design. I can align the git message and skip the cover
letter altogether and make it self-contained if that is what you
prefer.

> Removing an inappropriate comma is ok, but for the rest, is it a
> documented style convention, or gratuitous code churn?
It is just a style convention. It seemed like a good idea to align the
style of these lists with the rest of the kernel's code while I was
touching that area. I ultimately don't care about it as it does not
bring me closer to achieving the goal of using named initializers, and
so I am happy to remove the list terminator in v2.
