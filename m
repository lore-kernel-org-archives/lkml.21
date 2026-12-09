Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813401;
	b=kDEz0l8vPQzV/QlgThLssgM0fYpyZIVQX/QPZ/e3IbEtHos9wNFsgl1EGU0GX1X6JjhG
	 l6dU4ocsCmbzx3tHVevl8AGjbrtdPyLP0VxkWnqQY7qgvWpCupEr+MaJlF8gb4/p1KwBk
	 PIWT9EmkIvM6k+R3QJqBU5dkQvoUjbOTdpfP4SimA1RGbiEMN/YQNWLTkjxpRh226H72F
	 wiVaBCbruDoIMad/Q9lLyLuPLDTIiWjY9xuGf+FY89n5w/LwPr9+0vQz5h/QCAna83wEt
	 v9x9ERQfEhiyPScY+7S4rpquZuUlKsudwS+tmk7dxnp9TN3AXBjs3QbomnEcOR86Cdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813401;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=VIqrehXfKw7I04jqO76T6rbpPqpTtSjomk+jFR9bFo0=;
	b=Uuh9WYtsRkEOslPEStql7zn9zr37tyksbTmSpxDzMCeKlgbrhNK/hkmWl/ItbVyYRR6g
	 +My8TTrja9DhJardjuZdZobk+iHuvO+XYTEE0//FCXsLfUxMR3tTIigpzpNEUadVTe0LU
	 KZPGBRSHvT1D64oa3QWUHnyYmcQs2dKg0qo8sJMV3S/M2wYE5b8GS+TGcrrxMWHY3I54q
	 n8Ar87J5mmoDUepBV0shPeyff/XiT3LPxvbw3EDf5CYc7UXPB2+RXwKES3OjEbKhpZPXI
	 UEVJ8TmCwsnztEzNw/kVQums2mxu3YPFrQhSkcuMdXTKHecW2y2ulMW26ldCpwPNLug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=vOMvI5T3;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA7C6606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 10:50:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA7C6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=vOMvI5T3
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 59200C08CA0;
	Wed,  9 Dec 2026 10:50:13 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 48C8060439;
	Wed,  9 Dec 2026 10:49:59 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id CE0D911ED0A2B;
	Wed, 09 Dec 2026 11:49:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796813398; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=VIqrehXfKw7I04jqO76T6rbpPqpTtSjomk+jFR9bFo0=;
	b=vOMvI5T31Ci0LuotsTJ+gJFfLh1Zd5J9DsZLy7C2yERep0vh+u3DaVOPCVQqSeZpAwLUka
	khCCqi4QPvJdD+gvASiXMHTpeTddy//y3Wf8dnrdXU6XtEyJftC0zTfFO15JlkoLFc3mTg
	XMQPHry60F5r2+VZVxIz7vY8qOQKSwasdShw7YsF/L3QZz5Ce2/iH5GVW0J8JMSi/P9kjv
	XumrrCz0PvgllylQNzpO3JoGNnRh9v6p9QDXvEq4O521khCXZ56zRARq3fqhg/AkbY1/kO
	kOTdLElviJ4O/4kdRcPp7NFiiArNbFZ66nNkL4ki3VRPugkn36sRXsuzBZawiw==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 James Hilliard <james.hilliard1@gmail.com>
Cc: Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Yuqiang Sun <izaiahsun@gmail.com>, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261208-submit-mtd-partition-publication-v1-v4-0-75c711c0a746@gmail.com>
References: <20261208-submit-mtd-partition-publication-v1-v4-0-75c711c0a746@gmail.com>
Subject: Re: [PATCH v4 0/3] mtd: serialize dynamic partition registration
 with removal
Message-Id: <179681339671.2394714.1078721147539016329.b4-ty@bootlin.com>
Date: Wed, 09 Dec 2026 11:49:56 +0100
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
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3

On Tue, 08 Dec 2026 21:40:58 -0700, James Hilliard wrote:
> A BLKPG partition update that runs while the flash driver is being
> removed can leave a new partition registered after the driver frees the
> master, or removal can free the partition while the ioctl is still
> adding its sysfs files. Patch 1 accepts BLKPG updates only after
> mtd_device_parse_register() has succeeded and until
> mtd_device_unregister() starts. It does not depend on the other two
> patches.
> 
> [...]

Applied to mtd/next, thanks!

[1/3] mtd: serialize dynamic partition registration with removal
      commit: c2c81a456de54d8f3bcd0ca9ca951b48acc8f378
[2/3] mtd: core: initialize master partition state in a helper
      commit: 75a46a28073627528ed3ba4251f6aab8f8f071b8
[3/3] mtd: virt_concat: initialize the master state of the concatenated device
      commit: 921ae7b784ed3ffc2960c6d84c6f06e88f068780

Patche(s) should be available on mtd/linux.git and will be
part of the next PR (provided that no robot complains by then).

Kind regards,
Miquèl

