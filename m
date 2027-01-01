Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798765183;
	b=iuAjKX7g7YpjFjaZjvOB8kHV7z/rTVdloQaQxl3Y3qgGTOIjjANtSwnAn3xQPG1tv/wz
	 I2t2lrLtuYrUHnY0BmIavpClh6lukAfj0TlYviJOlzgjYINNMVaN6YT2/8S011S/XEedQ
	 PKq+fHa/siO63OSW4Fm5C07vtAFmt5UoiY3iDMB0Z/5x5SYuwrBBRtP6X+EF9iC1aMTA4
	 tF0mtFEIsP9h2BzCLnlCJIMPx+UXIsLT3Tncv9vjPAPamGJ9V473jOQwJjkNH4A4kEDwT
	 fO/JUgBuNDBDtmCKvrAcVhR+8HBLqivHMEt1elCSaPCtyY5gVQW5NtPgjEBC9Ms4yGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798765183;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=dhvsvKn2DO8BMPxpMJwopM9d0erqdu7QmsiY+Z5hfQ4=;
	b=1nFK6csI5EgQuGoWkg98//MHhlISoXRENbixmMtelMSuHqFphKkQdKQI/XjtPP98r0bQ
	 E6h7qixOqT43+1C09gUxJHeCnNXGpHBwrGJ0UOKKt/s2hMS/uVF3srByBi/mSltcfpyBC
	 3/d9nJSDxAubyx7n8QtS6F4ls+uTGKgbPWNxGaoNkgpxo45fi8JQuGF7ZNwPdHTa15H1B
	 v43DlqJrY48kCC3EsEQLgHL2m66C9AzzDwczOQ/I/FSFP+zKiSCNM5v+FuQw0CRR4zKN3
	 8wdnBgrNl4dyhhIm0tmPtt6/KIcwYOeqsWUY8Ig4fMMHaYyYCemLpns8+EoRAyiSwjw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XoXw5tkP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29750606A684
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 00:59:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29750606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XoXw5tkP
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-86667bee4d4so4773775a34.2
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 16:59:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798765182; cv=none;
        d=google.com; s=arc-20260327;
        b=fiR9HSsJTRSffxmpVf7jylpigtGbRWUC2mf45JRJr8yi6C/8yVcG6ljOWVjNVkuU5Z
         QCeqW6+AWCxZUhgCoGfWv99ku+PsPhekeufGeOS4H4nF+KWHxlISehNqXX2pjRfQW4/V
         6FAWgI5brnd35txLHftNTBj+qNg8qTe/mB6WvYFEqOzVLgU9B46gFnegmuRACqQt182A
         cS1sMcXsjbBFGN+wqI9UWadxRyYy/EVTNYKqoSTT4MKGFDkotH5mP8M6jC+NkO40+ZKF
         CXt/U+DywiTU9B5z9h3xoD0OZquLWQDHPKYN/m8IJvVtxvdakpqtb8xwPx6GnyplG2rD
         HNkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=dhvsvKn2DO8BMPxpMJwopM9d0erqdu7QmsiY+Z5hfQ4=;
        fh=0mrq9YIxv0H90ma3qFfw4hGgfdsLW7FQnBWD508px+c=;
        b=r0FDOfGyjLSnm+LbKASz0ZoTOw/QijLRzKnHTCX0gEoDvRvt6jN1gyAI6kRNPhuYoS
         85FaSntL/wBap/tV6JhwVOkmSm1OYS75b2HGcY2jdOsDmMjNvxJxAZG6eAuSeTmALFje
         ytFzJzN8ZqY9NXnV/wQufbrySnhDv3cknZ1FnCkqf5lqkyTJPId6JCJlOcrn4jG5Qg8O
         9wm7zQZ42oRCs0g478YmM7zRa+SY1QZC0b68FsAJJEX+nkvbGkF1n+4jRnRea0potP7V
         GgG4OnrV/1FLX8U0QsFGkaSFF+Klvds3z871f5bRxIooARBgpbQlv9edR+nonla+uIqB
         715A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798765182; x=1799369982; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dhvsvKn2DO8BMPxpMJwopM9d0erqdu7QmsiY+Z5hfQ4=;
        b=XoXw5tkPn6WXuF4ebckB+xecZGuuYPE63q2YWYzI25B5Lj7/Y/gkVpaUe4G8r0NYCy
         y+SPrMCQP7qi+N6GsMP24iag5dYqcSL9GxyI1QFj5Oy2ITgcIQWuwjQD79OcF4edqYtT
         cBApEHJyZLnugGLgXWN8ZE2WAo5eoU9AErUY/ua/jUzRwlKYOzo1eLSMRdBxlxUnpRIM
         2I5Fjj8UEBfMHSTfn55a5vRYkGXhDrO8SCV0qsB6tXKCOJHdPd4fSJanc/yrKOVP+Smv
         F0zUYkcBLghD63ozc38xa/WjPS6tomQOe+c48dMbUlvsyKSHZUfDbOIrS5/YPH5XCLbT
         XtYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798765182; x=1799369982;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=dhvsvKn2DO8BMPxpMJwopM9d0erqdu7QmsiY+Z5hfQ4=;
        b=T5BzhHmRw3c0OAa+cvI/q4/hfbTKnkZ9oOlCGHr3EZSWpir/9nKpApQPNFrVhmI/gh
         SvKKv6/wG3wOkd3dOzKxOy+RkIJTKQmDLuMMI/DSi3wB/cHj/HcO03L75LO3zo4RfIGh
         TppQI6+rHzZc66vyOI7URj0UwFQX82NoDiyd0b+xHtkE8m3ESZVV4bM0sHhT3fXQl0aO
         dm63njv9HBwQsQAmhr4nU/zaWHm4m7lhoUZQKS8+XKLKaYkk+5swxyXF9YWyAvuLzpWa
         EqxUgoLUAgSXhAtEUUVrGIMdh8zSUrBWGhC1tbSAigo9XYWgARflF3ARu6PPr3K3Fzp9
         KNJw==
X-Forwarded-Encrypted: i=1; AL+hErGSTT4rXQ1puaalTArtU6illDVGJfHs90ud1J9xVl9OB4kDQjhd4ezztt/ArWBc3quSRZMlwyt2zpJhIfQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVT/qy14iP00ecdFapa7NayNoZqHbMMzoxCN5j7AtFf5mPCM1C
	oS3RFTlpc11YUNS8o03MN6pIc3HXtzUb7DiopghfgdUc5LXSndAY+jhfY83fvhjbXpeEwyelfgy
	ZWebTC8sWe1nvZ43OOtauBVMbCRK9Qas=
X-Gm-Gg: AZFdTZeoOWDID52UqMRU4msbsmMcSEwzlmjamL5BM5lSm3wkvqKdHemyGFlh5eh/wj/
	eKr1JhDM93I90QOnW9cFoGBIzAryJkiotYe+vTdBzJHhZoTDVE5eAMSvNijGavnD7Wodr0GSElG
	PKtmFkLXueiO4oC1APrwsDGdS6zy2hDQBAKlg5MLsjIIaDEsonf9kaE73S8SqW3hmqAnzLsYblc
	0q0Gw58gBuuvpOoU1rPsSt+zquiqTY7Se08+j2wX0eUb0k2VgqCohUdtwvLal0/2g+Kto+T/rML
	HVP1l3SmM1Y7obIyIaupeXW8DwBkDlYRHLdN7OxYIMQOvexoA0DAEy5f8E8t66aeR4wtNDZLET/
	MtrZYF7JFRftRqwv4i5Uz02+GoQcbDoBpuNPP3RdPRJKykyLITAgCI8CB
X-Received: by 2002:a05:6830:4129:b0:866:5cc3:3b96 with SMTP id
 46e09a7af769-86683ee540emr25939749a34.2.1798765182072; Thu, 31 Dec 2026
 16:59:42 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261226014629.440806-1-leow149@lucidmail.xyz>
 <CAKNLDZNU=bFAip=qrxFgoOLF1PnaO0sec6-uvMm6JpcRCY3k3w@mail.gmail.com>
 <20261228171740.1393396-1-leow149@lucidmail.xyz> <CAKNLDZPhj6h8vH6oqH-nEwGpks41_wvxLBP2o7AE_=GZsA-i0w@mail.gmail.com>
 <20270101005104.2984094-1-leow149@lucidmail.xyz>
In-Reply-To: <20270101005104.2984094-1-leow149@lucidmail.xyz>
From: Marc Taylor <marctaylor700@gmail.com>
Date: Thu, 31 Dec 2026 17:59:07 -0700
X-Gm-Features: Aa3M54qPSupoUKpMHzj514_4mq0pFsn1CcrGZ_L2axrGMnA8OxTPC5dijkfaO_Y
Message-ID: <CAKNLDZO8ZdOCGAeWzRGE5xF4HNuCE=WKGWNGPOR7ga7wi6bk8A@mail.gmail.com>
Subject: Re: [PATCH] mmc: pwrseq_simple: Fall back to GPIOs when no reset
 controller can be made
To: Leonard Widler <leow149@lucidmail.xyz>
Cc: Ulf Hansson <ulfh@kernel.org>, linux-mmc@vger.kernel.org, linux-sunxi@lists.linux.dev, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Leonard,

Glad to help!

Happy New Year!
