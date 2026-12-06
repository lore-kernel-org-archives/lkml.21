Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796559504;
	b=jGa9DlISZHJCuvTbwQV9wDc1MDpWjHztlEjcAFrw+VTU8feeLNGF25clr6Df+hT2ryQ6
	 ckbzvDRT5yOXvfAAd7WfRHKxwkUEkB6uERR3eceNImcJIJl0iwiT9wXLBb3C1BLWBWxEp
	 RoNgXRZ/9EPM3boRluC/HEAIdYdooccaSK11QDhHwCKsImYHw7ZjyIxE6JBJFf4MP0rjJ
	 9HaBT09m4oYbeynGuNGrFql8VehgdURRJvEp4+BfaTBU0ZA+gTRkyHuFWOAshk1a7+BCK
	 pCUxwTMTqWH6fRGXOK1goJ+BlP+azDIaQBBm9PrszWcQctsJ2/xaIIznTIMvwEyQemA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796559504;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=EyWihO2vw3U8rDEJO2P8yE9E8pezoAvp7MiDBJQ5ANc=;
	b=zrIV+sXYXkqDht6yQfvnTj4Huwu7HISqO/FtNpfTKNu4RPgszdvmUHg8P/Z+50THlTTj
	 1YUtMbRj1JY8ddsgayMqMD8gNFpSOvaYjzoLFM6Ou3pdD7N5SlS7SzZ6U27jVK9RCr7I5
	 LSZK09m9BWSJYVDba6s9L50r5++p3wsuMax7OsHU3u5w9iZxiAocwL2g7CRqYAx8BBVGy
	 eAf8MSh5asjLokwtMjP1MVrwt7wPwtS4w1DhymVnPmA47yxmYQ1+7EvYsOBXpBpAl2RJw
	 7z50fTX6yxJCj9t6TSkgQrU8uE/UmLF1+eYPIcivm1GFIw0El9UzVCYR8jXbDWTj0VA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ggdnbb6x;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86924606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 12:18:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86924606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ggdnbb6x
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c1465bbbdaso1863142e87.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 04:18:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796559503; cv=none;
        d=google.com; s=arc-20260327;
        b=GswoQ3AQz8dAlSo9T2p12VykRZl+sbcGH6/XNs525l80GzrfbrWb30L/VQzNsP7jtB
         bo6x5Mc8pVUqrfM7+yjRUaf2dGLaYoIbLUQRdqfGqqNj0wvRBVQ5sUE5MUJH8FhiwDPC
         lqIMetmDss+A2Mfv6VDvTzGqqbV+8aeWawPlZR9R83aEjjhpdOSGdu8dpLH0k9f6vo90
         1GfjjWwfdvuHC6RFFAecKoktcmRaj5BMaonrRx5iVd0QAjYBuWPZzareYbejBWKZp6Ro
         4TDNxsjCf80g+DUi5VGrF1IQMPl0ih1V4X7M2A9A+u4PgsxDRA8PgJfHyhmxVOEEK9AF
         eAEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=EyWihO2vw3U8rDEJO2P8yE9E8pezoAvp7MiDBJQ5ANc=;
        fh=ejxD6i1PYYtZ/rKS+6ZRisXxXPS91+qEaJJW5+kJUVc=;
        b=lPLwzvgCvtXyG5MB7ofKXa5DhHNdcCqCoaikfYEpE5Sdrsc8gpNBrhPXnRoXKzdBgA
         qrLn4aAiS8Ec/BZRZDJFIr9CmNQ6TCtZRKKl7bGWAa1cj8WylzSQ3UmqAP70o/j6xiBy
         lImy3nG14CfmEdDGGTJkOc9ePEPUGxET2oIg1i2l9a0LIhghhABK6UGFZpMee6FF4CrG
         HIBc0IbeEv1o+m89bGWV3crHtgE7gwQmuVAoz3S+uKNgTdLlyoAVgYfi8zO45pO+xQFN
         uCfAtSM/PSzqcW4iF/Z/cw2x5IrKSxU8M8SQ55JClZkvdjBl0bf3Is1Edz7x3qe9pSml
         AYKQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796559503; x=1797164303; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EyWihO2vw3U8rDEJO2P8yE9E8pezoAvp7MiDBJQ5ANc=;
        b=Ggdnbb6xPXU8bCAPhJuDQkbrJS07+96oYDF/+0MON/vQn/O+PxQHuKrajVFRtTq1le
         BNeCtAA7AutQy1wn9BJHCmDpLck063qnWhi4aW34AJ9bCzC4FWBUFIZZ0i5M7VEtxpmH
         BB8DHfyBil8eJ9DfefpnBNp0YccsXsa1l1NJpVD24diKtri4QJ7bLDPcEq+wA8X59gSe
         +hA0M8o5llvx1tx2ETflvomT1Rqu0+YZO4Kpy/IskWf/HHXWi1J+n5OM3tLY5i6wLNWz
         3psxhDA7lXuFP05dS+5sHZw7WeAeTT5LCPHNSB9fCXKlJm6nHUVd0IKUQqfvyQyboIgc
         VGAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796559503; x=1797164303;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EyWihO2vw3U8rDEJO2P8yE9E8pezoAvp7MiDBJQ5ANc=;
        b=K/dO5OIZ/tKvnA4ItAWXobAVdLvD6iNW3fbQZCVDMnWhJyme971NVDbejcNowL3WEI
         b5O8j515vT7iyRRczsojgWKe9qxKMxIzH1moZ7ymB8+GKgW4tfVdYAZ/K5Jdb2AqSR4c
         oHcNOuF4Jt7cDH/NxtvpzzJfVFnleLtC6OEYT5rCnXXxH4QIyj63p1SfyZy0hfn85TMK
         Cn0AdKHsK6ZcL8ASWyAQQuY1qlcAV+4Tr77RsLUIb0ZtbBYJw7KJDQJqevnUllMPu+IL
         abBN2wXK5ysCCJA/HjrbCidKHQcHkZr7DWwXfN40FEWTS3DQdvNNPxR8eVHS0jcXRlMq
         y6kw==
X-Forwarded-Encrypted: i=1; AL+hErH0toBK7oGZuJSakiSR9gZMwUAO9d78CgqxI6rngD/rtt7YYZMg97MJD0XWkaUTM2Uj3QWh14ijDyLn09E=@vger.kernel.org
X-Gm-Message-State: AB4q+uFlCDpIi6V1h8apVbSnTmwi3p/mfs9VxsHk1NHw1k1HcGJ8Zmwo
	pxcQtTJspi8bCrWTzPKmQ+Eu7iCeFVXuPQfvWIAtIdEW+fPDra4pjUypILdhVKCOZ5I2RbXYpkV
	m3kgwXOW4+GeSFUPLg+3ZjyM0k6yQ+go=
X-Gm-Gg: AZFdTZeE6txOXcqNnE1f+uWKSNZ4wIpcbGz6nzWv0EZCpNzzTZ5+/F3ELP3jCto7kVA
	O5GJDL186b5DB4lyczzwG8aIEglFc2ayfTAjmFRYUCgOEoyp1/LoLhf/IQJ8vf9cTFw0McPO9r+
	YdETXDxSht/ZnnolBvlz/CC70Re1RLQ7W7n/LaeoomgAG4ItLFtjMBgEN2/PZytGQiwbadszI7z
	ZfoSXHKeeekP7I524rHgdRllNs72v83UmzHxWr8/UjlNChfDNLhZsOwXVzsz2VYuArafRUSnVnG
	2PASR7VikUMIqVnYVWaRDoSht4jUTONNGBagvZ30ioyqieIJkej5IKzelXqtcIBblITDvoaIutS
	90XL44qyPL8+g+J/y1hjo8UoRbH46ZFjZaOI=
X-Received: by 2002:a05:6512:124a:b0:5c3:7f98:6db8 with SMTP id
 2adb3069b0e04-5c3861e7c86mr1664973e87.66.1796559502580; Sun, 06 Dec 2026
 04:18:22 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129-regmap-kunit-val-bits-v3-0-499917221d04@gmail.com>
 <20261129-regmap-kunit-val-bits-v3-2-499917221d04@gmail.com> <axE_q4lxaX2PxV8U@ashevche-desk.local>
In-Reply-To: <axE_q4lxaX2PxV8U@ashevche-desk.local>
From: Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>
Date: Sun, 6 Dec 2026 12:18:11 +0000
X-Gm-Features: Aa3M54q1SxyxN6A1m-MZfjUf408Qfc35m2NymCANHQGpDDswvx4oCqkO3czF7dM
Message-ID: <CAJsKa+4-mNxO883fph1qJ9xPUKDDQ_NGdwEZBYg5oqay6RYAZA@mail.gmail.com>
Subject: Re: [PATCH v3 2/3] regmap: mask values to val_bits on write
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Mark Brown <broonie@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
	Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Jonathan Cameron <jic23@kernel.org>, linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	driver-core@lists.linux.dev, linux-sound@vger.kernel.org, 
	Neo Chang <YLCHANG2@nuvoton.com>
Content-Type: text/plain; charset="UTF-8"

On Thu, 3 Dec 2026 at 10:09, Andy Shevchenko
<andriy.shevchenko@intel.com> wrote:
> s/are/will be/ ?
...
> I believe I asked for a blank line here and split of the AND operator to make
> it look like the above.

Both done for v4, thanks.

Best regards,
Raffaele
