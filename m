Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796151307;
	b=dsdhkhi8MeSZEfoUQNVjqlFNVwwKoTUjlYaEMY+CPvSVFJAoJ+dc+BhZKIGGDJEGEZBW
	 b0Vi6+86ZwI89vkpy8YSnKG7VAzIoeyQSsmdOTwD0W2RC8AEHf/XLV7jp2lvA1fzB4y59
	 ZbIuh9SeTkGglvFVVzxHAJGlWotW+ZPXFcS3bkjvkqhionE7oeD0oFqxLbRPHlx0xF62r
	 ys9qt0k0ClrHCh4IpXJ4vSB1QzMvoadAefkaPbapG6wa8ZXvI1rvq4Q/Vcr7Of6nML30Q
	 JkvW83A3OQEaAZs4Gt2nT7/VzFXABkPROePtCS8NrmT39RTURYzZ068TGfig3EAhHEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796151307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PCQMLvQM79G6cd2UpUJD18vawTZbPd7R3i3SL2QbPEw=;
	b=2VRZBqo0rSKmCPdYC+XNxGx6+A6tLCtcTBH5snZq8RYPwBXVwYkEEeZqJdpxnMWLrWS9
	 Sv1OUi2SA2qkhpOsGsD33Gmx2A4TjBerx18VmG5za4kyITK8C+O/wjmQuuic0rnAJU0dM
	 fNrhkq9QF7CU4coP+p0I4JXQpq+unk4Ih7TteSvaZ3RbjKJ3vPECi+z8/uONySsNV7dDZ
	 MWjG65LJ0WcJMrMOK/qnQn6UEt0Qye5L5xW1XVvSNBaquN+yuszCiEPYMgYgoLuRl4yxX
	 qp/OZeduzEtgCWHSehji1hxoRUA/wecTNWz6SWXyCpxt3XyUqNiQDCmC7FoLxYnJk7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tsWmblTE;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93D23606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 18:55:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93D23606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tsWmblTE
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-15dd124bbe7so1327297c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 10:55:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796151307; x=1796756107; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PCQMLvQM79G6cd2UpUJD18vawTZbPd7R3i3SL2QbPEw=;
        b=tsWmblTETwJCgB0ebs/FvtutIB6Ku/uVtJjKPopoC97t4FytmavfVGBg947rGXHD11
         lkJp9cNBPK+Q5xh0N6DHO2ZzXhy5i8+lU/9FI3WldKCTnfnFyFk+i1HFwpw26CBirl4s
         uX7os/QKBN66NIXeWm9v6xjdopFHtGDba4Bh/bJUa8XLFOIDSU6bFp8B9xMw0DNVBUry
         W+TSMRJ2B1A9DbE8loITr5RjyfskFCRluNlFXzK2+Rteim+PvTn8+W9/yS0mhx10JsVt
         xm0iLl/Stw/yW2kvSFPi05GFnU+NThhD6yRkaPqlq7e2sAL8m3VfGBT/ew4nG5wrpEft
         e3uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796151307; x=1796756107;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PCQMLvQM79G6cd2UpUJD18vawTZbPd7R3i3SL2QbPEw=;
        b=wZvt3qd8I2VTlUZT4lKeSfrF+x14K27wptKUl9Ax4yL+Cv2zPZUczw3kc16y4uFrqk
         axJEqC1E9KbXDoBE5gZ/Kwr4E/kikapbJKqul25n4mgjqg/z9nlrZuf1DOJdc2KCo3V4
         HhnFjiUm1ohDLCHmpcyHm6sylQyuo2/jrvxRMYbRLKa4P9WK3XPkWS6sAT0ZExuNLWNd
         FjVHgFU4qy6/O45qyKPo2H/mtlnMaVNYti00HfoGdTxcfbbTKV2mst9Y8+NmRa8QhHm2
         CgXh53TBODvlxnh4NqnkMen0B23NGuEX9CXiQ0sKrv5pqiWkULKPOtM+NstOsztka9O4
         PChQ==
X-Forwarded-Encrypted: i=1; AL+hErFL3yQj8XhDVLB480euzIOTm46IlRNVFjz18YHuDRArbrYMXWfjMby3T8U7+f11vRKG04gTsce/fXDegV4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/CV+zNunBdQ4B6wn3YErrMBlC9qg7LT7pyPpsR7d7q7RViHsmF
	jOg3JKcI31s5oqTa174rWo5PP4peU2mHtw3dcftGahHKujZnVEHQn2KD
X-Gm-Gg: AZFdTZdUvApBN2574cMFJ/Qu4OsK7/MJKkOWKEplbr3qkJhe/6u1Ss3otjaPyc7stSE
	92kXKbY4lzAD8Ye/c8f6iufTWuhSu5+e442awe81DqKKnB/eRdFszY2KGJAAMMvVTywmzER7rL2
	tOqUuZnkH0Nb15l024AxBn6i/d2+SHxDgbK//g+rkyzSQPq3al215s1z8Dy+iCLPxmaix+8ivGZ
	93Iy+4Ku8AuACq4yMq31x1MIt2etuwabhaOIwbq63tX6xNfM0WkL1vUKyABabzv8q3Rz7zioVu0
	Ymd1Cc8FjgDIJjbvxe2vHBCWQOZgxB2WlBHLBiZ6iwq8bcpltqynVpO8gusqCE8ucTrh/trVDDi
	Pm8oB9JTtBM1VAnK2OxcwgYQwlWtWctMshyaO88QEGBtbr6TMsfPQWE+ojKQJrh4nTgIrMduWTZ
	OauzJhfRFEW8UIZFrJFslp16Jxx07q6kIcoQ8Yt+rZvJv7GM/SJI+WGXjDulrUD4L2aS9D0JDRG
	lssz786Grne5rmwln+BG0pP876MZie8na96zZMRZIpGf1ktVEOfVvdjiPuJVhUzKArIp9SDP/wi
	gccdYfnPm0NaLzC95MDybAJOhTsb4ihGr1MAnvJgsHGrOa0uampldVZW3NCqIVfd/WCX1TqtZca
	AcT/TVa/9ObCM6A1s5a4A3pLurUCuGJ6Ww0leDX+eosaAcKrRLtS+HKWghn3zDwLHOkLuUfs07m
	522tBAwOaNUOM7GbYlveNY9NVZOFBEfHnevNJcY3sZLuI8k6SfZ4qsQmYVHHne49s=
X-Received: by 2002:a05:7022:e80e:b0:1b5:3b6e:e1ed with SMTP id a92af1059eb24-1b55690bcf3mr43213475c88.32.1796151306665;
        Tue, 01 Dec 2026 10:55:06 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5567ff27bsm102602775c88.6.2026.12.01.10.55.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 10:55:06 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Yu-Ti Kuo <yuti@eastwillow.dev>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Matti Vaittinen <mazziesaccount@gmail.com>,
	Chuang Zhu <git@chuang.cz>,
	=?UTF-8?q?Stefan=20Br=C3=BCns?= <stefan.bruens@rwth-aachen.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] iio: adc: ina2xx: Fix capture thread delay math
Date: Wed,  2 Dec 2026 00:24:58 +0530
Message-ID: <20261201185459.410282-1-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201172037.107305-1-yuti@eastwillow.dev>
References: <20261201172037.107305-1-yuti@eastwillow.dev>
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

On Wed, Dec 02, 2026 at 01:20:36AM +0800, Yu-Ti Kuo wrote:
> In ina2xx_capture_thread(), 1000 * sampling_us can evaluate to a
> negative 32-bit signed int in two cases.

Reviewed-by: Arnav Kapoor <kapoorarnav43@gmail.com>
