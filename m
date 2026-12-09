Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800002;
	b=u0/du/l82RwfHIJJ2e7jW+xZaRdNRQeBbdAWYj8qNnd+5HqH53DSJvhu2waplVlbqwAQ
	 iYGb4AjmhNttvglTS022dI5fAnJ+m3cKo22xaQk4bcnQ2nW8C1HkCWmm5ksMWQExhYkh6
	 CDetHE+qy6mo5jyxhhhfNHZW1dP2TQD6xC8Tzd3S40P1Z7trZZI7Cj9BdaPQ+Xt2A8XWN
	 Jl8awxw89wcGPSBOY1JRGHXroOPpIJf6AwEBWRK0BZtWFHImljcfJN+UW2V7vnB411EJW
	 VGO2NoPpIMk4xWWjOpnutMdUY4+ZtDoDzyXiQaOfc7gQKwodzfQDabzjDdDWjFMuOgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800002;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SyBa9CISIQ3zKbmuIZ0HBM9yHKRwx5X1tIngxQTZC/I=;
	b=N8Ajt6siHwPr74kZD4hhT1cP8RoDVUTnx/8fiGMEsb5MwfVm0m+dtIFhdGyhNg3H9WqA
	 BmHOF7ycVqbLI4vW++qRZ2HRsHWgygvrbQe509Ph/dzaSwwPMen0Ji8iKzJO/FQtPB0hB
	 Kji9olKSl+FDTGAgnwEAanVsKxfPzsphbUvkgieesKSYRw3EA+l5w5JFUbSieDSsooXRk
	 3alYTJx168HPmsEGKturaEDc5aGwV15gmkJtxmXR97xlc0Qvxq2eyp3gYWDapx9OqQVp7
	 7quSpAW3Rs+BTgDGyQUainqRSSpR9gB+i/MECs2F2KzkxoPA3BBGK0vMJ+2aBMaM7Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IiGdqrrH;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F747606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 07:06:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F747606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IiGdqrrH
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-49412eb1474so368216f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 23:06:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796800000; x=1797404800; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SyBa9CISIQ3zKbmuIZ0HBM9yHKRwx5X1tIngxQTZC/I=;
        b=IiGdqrrHrQ6ybKr/BS6uG1BvOPxlI03OripK2hoVdUSpMgEeNLj90LKupNdzcucNRd
         xjTWYgYg2Q3N5wBLU+/Pckrtkx8BSwEnh9ZC3wZzTtNPckypzZxeYVR3h6fwn+KMW7Bm
         lUomKfeU+BPgshwmwtmIxXgI+zdiB+POI/55PAyzlEX6MG8JmENtXuDrGANsxRRFix4F
         XIyH1WjzBWzgc+SlhCVHSm7WlQnUHEd7i3b+5gH0R640jQ3UEA7mBlJxfdQWIHw/yhXm
         imq2uBbyRye4kkellPrSBFll2gaz1rOne5SK2c1Yg/0YTbREsXdjuFn51BbFB45cme+0
         39MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796800000; x=1797404800;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SyBa9CISIQ3zKbmuIZ0HBM9yHKRwx5X1tIngxQTZC/I=;
        b=hytPFIv3kI2aA7bv725GFSHjKQQ4yl2CBDRfCLw+LkHAt7qMOk9trpzKLOZwp+moKa
         aisIh7hhjXmPzeoWyqz9+iCCzSYvYlsZLM64BDDCxl7+1BfyR6POG5Xix7Ye8leG4oY+
         k5GLAK2r4ZXbprVYZ9hx4EMxoJcVX9fd1h2h3L43QDU/iktcr/znXKHAHiXmBgEJMm8I
         LZwYME1juWrJc8ygB2Orpk+mgbEeIWPRpfacpZxBJFkl8aBo2FvVWqLLgBfrsUQVVEQB
         p9N6BNRcGuTs5rWd4zjyW1HGIq1PPUTRv+uTb7vDBtXce6UUgEvXXkIk6V97WCFtSUdv
         yGgQ==
X-Forwarded-Encrypted: i=1; AL+hErFAe2W8h/hsS2rQRcVIlgZvGZiLwxK3bW0PYAr/cRwjpinC3HhkjmB0fv77keB0FIPR+4HQmb+7+lYTepA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwj7wGmiLMPT2W+Xbw/Sf1pp+3yPl5W5+FJ/uzZArhou/3VPfz
	GIDz297PLecplD3g3Jme7JGMx9GrzRmiefUvdgx8bq8to7zGPhvL8cCi
X-Gm-Gg: AZFdTZe5enV1B2sTWMsWzF3cL9NGT68BuDW68iSm0gjL9+vLS6tv7RjrLr+7A1mQqzb
	DbN5jsTDmW3446dAjjzDKGm4IouB1bl8HP300g63yiXqfvxXUMaS9izLDBBCu7bbur0xcfDWMKX
	v2ndG5nnyYwXQaSIsL3ngMz3KmW2rCTHszaLvO9ZwR8Ov/pmuMvpeAVILbhNfjRn0TiFk+CfOyy
	Db4szkvMgovZ43VbyrRwp+JoVgP1Rycug6EGn/tFajlITy0+5LO7sOb/LgTA6ywm//cvshhYeCZ
	mpg1ut/CNUxJO7msyIq5cICRjTcvUKRIBpi4xqIy/DGdc93dhq/73aFu2VE0KZpSL1gUbJri4A1
	xGSJ10oZWN3bbi1Wj150SqBICsV1MfHGViLXg2YfuX6oKsGWtUS3OXAeOBgkCoy+daz1BdxDBQO
	/GWiGWYv7rZ8EKXkAT3833BmKNHBO97ZTFqB9tGhgOztYe6p9i92G8fmrdn4t1pwH1xMm3Qy+QU
	/g+ZDpEaQ6kojAGJ2UCVnWmky43tIQRtKgouRyLMgeaj/OTYvq0xI7/bBJdtHYbhRWJT8kJ2QY9
	cyzEXt/1dXG1wZ3O3U8/fIdMZ5eCuac=
X-Received: by 2002:a05:6000:29c9:b0:4a8:12d3:c0b2 with SMTP id ffacd0b85a97d-4e04c0211b7mr1863118f8f.23.1796800000220;
        Tue, 08 Dec 2026 23:06:40 -0800 (PST)
Received: from ArchOarora ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02885a604sm4340179f8f.24.2026.12.08.23.06.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:06:38 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch
Cc: dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/fixed: use fls64() in drm_fixp_msbset()
Date: Wed,  9 Dec 2026 08:06:32 +0100
Message-ID: <20261209070632.454865-1-oaroraetimis@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261117-fixp-msbset-v1-1-60526519ae2d@gmail.com>
References: <20261117-fixp-msbset-v1-1-60526519ae2d@gmail.com>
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

A gentle ping on this one, sent three weeks ago. It still applies to
drm-misc-next. Anything blocking it, or does it just need more time?

Thanks,
Oarora Etimis
