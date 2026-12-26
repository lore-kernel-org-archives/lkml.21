Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798260416;
	b=kpb9NbQXbbRId7u4h5XkX2B0luUOvWTo+KmGZGJDDg9gbquf+E4+FtRxVsP3n26+ZaDk
	 VtSsJqqUrSUbzmpny9yGQG3nXdHI/pDybFXjItZ5q8QpX87vmeb+eq9wYVTdkCrBUd59m
	 RMr1HbFQnpbjWcZM7SkOz8vaii0F5ZqD/fxTTJBo/bkIHKN2asM4+6rBOGtLLEd02tkW3
	 vedqQCHuAcmkkUsDQoQVyB70HJUVtbmRjoBpkmSXSVzEcm8waTx5iDxCpcHDxbGDODwOo
	 apB+KTjPmEvG46sXcv0wInFBxquw5GM2LcwnyW9u+3OytOFGfWsPMvYMgp7eZxMNJng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798260416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/EhnF7XRtYZAKx7LW3sV/ow8PcxVjamSh//EpOU4Uto=;
	b=Q565/6dWbbz/3H0sWdYxXeT7Rsq2sEEy/pmOFWOJgrOvkgdg6hHixeQIUiaGyLg1nayZ
	 oYj7fp1zA2bqIS8ejHMLQwbHqkw+Ov3W/9gKahPzi9Ku8e4aYY75a5XK47cY5gJDEQVod
	 P3Yii8dndbg5y+Wic/YLpzvA1Brt+iSkQqvJGcVR7YcJIMpaE2ttPoybUAb0RflBKHs0a
	 vlg1WzVe3SwPOrIzvkz2BHm7yQ2oLpnRQFK8Ew+usvpdulY+qx/zJqXeMwNK3q79dmYlX
	 eD1Uxml20pJ5nq39eGrfa6CuqAiGc760p4MW6Zx01siv7On0ggCM3SQjmDAXbwiH+RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sjlIc5of;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CB49606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 04:46:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CB49606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sjlIc5of
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38adaf3b69aso4058276eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 20:46:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798260415; x=1798865215; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/EhnF7XRtYZAKx7LW3sV/ow8PcxVjamSh//EpOU4Uto=;
        b=sjlIc5ofCYuobd7kYy4TAm0yhWBM8hVuIeZN8edOZDY5HNKa/2xkzPc9fBICkHCfBh
         cNkQbE9G4W1hf+Ym4i9+2t49XwAOlvsg6fu2zy7cAep6u77X3LlFb4weZv5Zuzud/DXb
         QQ7ebEfMmqTcGzvLkaN51OWOtXxaFBCslqdwfKfgTrOWgavWHM0TqRQHzd13ceAmIBQw
         RQj6LO57Mei11TkHjqUX9qKrvmrmgGEDQU1/y6VPE+t57YpmteVo+E5b0btb/x275h2W
         uqMN/ewlEyiVq5YE4WQzSK9nJApfQ81GQUJ5miQa3mhJkvXzhWAs285nWLz3uknG8nWp
         6hPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798260415; x=1798865215;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/EhnF7XRtYZAKx7LW3sV/ow8PcxVjamSh//EpOU4Uto=;
        b=dEfPtL2f8aiWYp9wypIKWfXRGto6QZbagrl6fp9e0j0jXT4dLo2XOmkejWfuOTRSUe
         Ia+52R3XoRbq1FQsVybtI1OPkCg2VeLt3EG8HkX8H7peBt2kdVuYTtGjGbwLXSrpNj0S
         k+B17519OqDOB12f78y3OP0MIpiT637ZnDLJt+3gx34XFjeB2RxBRlRC8f9CQXiKQGbS
         UH2/N5/p3OSLwVu32hmZEMqq7TByZwortQR0EOHOe3z+if+feukMG49MRwKE7CVRrUxP
         hv9yQ4k3Hk2Sa7C+750ilaBk2wVPoerzD4/fUW0ns1aQfFmy/E1n9Od8JdYixAglIry/
         u/IA==
X-Forwarded-Encrypted: i=1; AL+hErHe75GIkp4MS5necpa66e9fhx+WLqzqcNzrfXBWWSzI7IXGbrfK+oCDVXZehTOHWOSzalteMl/obnb6E84=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPssBz9HtiNQ01JbUb2SLb2mmDJOstqomXUSTp12+kMthsIfvT
	V4B06VRNlf4TG/pmpSvQc5i8rI8FirdgbCKPTVhabUX6a9d/dc9eRCB6NybzRroiHhRBLA==
X-Gm-Gg: AZFdTZcSTItc/XRB/3Dn2Yh33sQJCy2i6awS3/XLgJUuf7xWF2EEI54sKTGNcRmhvYm
	MeJEH049tYZY4QNJfJonuiyLPKMC4PbTS76ZpFESk/qHQ02Li4WJTVOHgUI3mblh7UukGy2FjJj
	DovGqEYsPwwrZO2hnmonPiFjNC60veAL4nKPOJThR1uG2UXUe98LiOeWYioQOEfATvRBbpqFqpz
	vYAPvYF8IEiXuzWEA/kM2pffrionrRsUKfxCv3d+Ff63rektxhTErQXQXV3NZlcPcuDCyQU4VcR
	SXR+tKhPfHWUQhTdQL9TP3aHG9m8rZX+tZuLCUZcqj8bQgNX+AXbrrtRx+KJDG5Nuog1gjj8jOD
	uIWKqDyrj8V/J2owZ1qVf+01zADwswZ8Oqo2yBJJhRD+bANIB92iUOs2U+l4Lx3baoUKUiL2H3V
	rH1/KX8aY5LqzsYNL54Ba42tbZXd5rhLbX2csqhmpduKkUiJeCvt1n+Oq//GiF6G7lWO0BTLEpp
	TSZpEzJkD8zDZbfXA+J7COWxybX1e7rhHIOrwP9ioYKcwsyI/p1qUBCdmwa668wwsriP8Bm1rDD
	JdL0K5Q/6Qpauh9HSN+LOEHtHG0zha4j8vdjVIWbCA19cAojdoK6fCL1JNFXwIcMu+NYglr7/94
	2QonajE1xw5LE
X-Received: by 2002:a05:7300:2d07:b0:38d:1577:6877 with SMTP id 5a478bee46e88-38d15778dfamr12580604eec.12.1798260415298;
        Fri, 25 Dec 2026 20:46:55 -0800 (PST)
Received: from localhost.localdomain (104.194.92.52.16clouds.com. [104.194.92.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d372e570esm6992277eec.21.2026.12.25.20.46.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 20:46:55 -0800 (PST)
From: Qijun Xie <xqjun0315@gmail.com>
To: mhiramat@kernel.org
Cc: linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org
Subject: Re: [PATCH] proc: bootconfig: Track the output length without advancing a NULL pointer
Date: Sat, 26 Dec 2026 04:46:51 +0000
Message-ID: <20261226044651.75920-1-xqjun0315@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261224122017.968448-1-xqjun0315@gmail.com>
References: <20261224122017.968448-1-xqjun0315@gmail.com>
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

Hi Masami,

I checked the original commit. It introduced both the call to
copy_xbc_key_value_list(NULL, 0) and the pointer arithmetic used to
calculate the length.

Could you please add the following tag if you apply the patch?

Fixes: c1a3c36017d4 ("proc: bootconfig: Add /proc/bootconfig to show boot config list")

Thanks,
Qijun
