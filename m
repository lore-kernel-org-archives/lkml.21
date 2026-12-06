Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796580640;
	b=rtuuHJCFgJZZxf2cjhalffX9J5IToS5RtszaMzFjQj0PZ65K2uGQrQWywXc7sQraphaB
	 r/0C6Ie1NoZ3obE46Hif2/dqdiyn7ZjDsScYH1iA5RAiUmPFpqhZ0xDZSgczQ9yAbQNXM
	 klIYUtsM+JkV0gbkFZuezafCkPpFN7jreH5MePNgc/bOHzxZ1CnX987s19xlCzjs4+3A/
	 3WOLx1FDqUSM2DjIr1QQzXwqHyDTn49bmYm67DPVpAJM0hgftwicD81HmkEoCjGza0PgC
	 yVp6YxN7yx7FblBYVkLL1muKE680X53tnCw6ymL42dKQrRhjjXrOyBxJ4G8CXfaw45g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796580640;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=GXWmbwjFG2ansLF5FaAFWi7r6gbwHDO1I4r0FhESAbs=;
	b=nL9zvtE41HapXupSLXi0/yqPjd3+L6pCv1QbdOWlLMUsMXKrJP7KDEI95AtSF630481s
	 vOqIi6x+I3Q2QvSqDXVMjqI3o9k4OD8f9rPsjb2Kvq/CAKwfZLGA3+s3L49BIq4kQImRI
	 yXtIWlRhjrtZsQY+fhY82siVO77lBar6bs8kdwGjqc/6xDkiYQLH9U3xnPgjKwW+YqOeG
	 dkADcsOKgYJLNs/iYcuK43Be8/1ih/GxyHRnAxaGO/wY/js5IvQ7AgG6yVTOX3Om3aZYG
	 wiik7fVGtaRh/lQz3hzvDLSYjpxZajw7RcNSH04OCA39HDHtoP2YOs58ZjKydNeaecA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="i41/YNp1";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E020606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 18:10:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E020606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=i41/YNp1
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f0e8bbc7a4so42695ad.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 10:10:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796580639; cv=none;
        d=google.com; s=arc-20260327;
        b=p3lOXOm62goZ0HQ4UIfYaAi6w2woU1ki2d+AirHDlYej8vDEZoU0Ws3xwDbkfs+6Po
         yIb+9qYDwG8jgadgj736Vv5oY34kXWS9JjAdOZQE0zAY3CtNIw7o2nzKznKUi5QUSQUo
         oohmXF4R0zi9zyHp6RWJmCvYDOYCctBvDjbTIlk+VskdzXcaVVgUQpUyTS1n8gPEuqIX
         PmNOI4ygRXDdEScZDWE5MKRgAXtgfi1ePDAKDLrU4+qy2IqxkzpgB162jBFSWQcJDt5A
         8dP+2g5tJ8/MKAx1JHNZiO6P8NdhAzxL9k4ZXoUDz5qAFP5wxtuCtU0ss2zj094LG0d0
         76Rw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GXWmbwjFG2ansLF5FaAFWi7r6gbwHDO1I4r0FhESAbs=;
        fh=N7UegdD6azPZv2ncTIe8BUUsgeiycEir+bjul4WeiHI=;
        b=jYhbonopl9Wko1jRMbXV9o2RyvlUcIHCYzc011sHdm5v35U1BT/gM6ld/DLBvaqFHY
         cAMGfkAHrh9LLj8JETewxaiRBxUMYN78e8FN55JKa5eCQoI3gsfmiuJ1wc12Nu1ScI+C
         Q4hkxi/l4wCR4LWkfP9YtmK7YIDp45XZX6v3G8JJjQWv/L1Q0ZWRrgm0V7l9R7bgaiwf
         2pV1mxxdm34fn3RLp+pVhUTLC+aqhNUxPJmapOLQRuZo5ibZKKMAPRAcHjwoU3k5+Go3
         veUH6LqCLi+18KgrPs9M++QWuLOXF3dO91zfqtNpFgCbbbK5+kzK9+eIXhQhLBj4govh
         O3kw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796580639; x=1797185439; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GXWmbwjFG2ansLF5FaAFWi7r6gbwHDO1I4r0FhESAbs=;
        b=i41/YNp1h1QhrzZJPu6oHUYV3jD8veW6XTGCgX6co6kwpfj9/9AN497vRRRsUp2e2g
         dJXH2j0PMCjXT5+B99YSWAfduTDMPaWDiQR/G7SQfyiSujsjg5frvVu7lrvSIh+u6rdm
         kKSz+QzyD+SWEbRCW+Gu7/y3RyDt8bDyz1t+Xme5juRc0EGb8mcCro/Oq0BJd4i5CpnU
         9W4wJch+nkN5jD9A3oYwZs20EXRz9NfZOBGG9Rg7c2UNMm5uI8oGogENIlLyeyBFEiS/
         1tRNxI5xRZ9zGKna93jso610HWYBoZbYOrWPpXy2MnLWuZK7Wnl767USx1s2FMd10Bwm
         KN+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796580639; x=1797185439;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GXWmbwjFG2ansLF5FaAFWi7r6gbwHDO1I4r0FhESAbs=;
        b=gYtbnBR47jxiUNnLBDwS14AC176ZUlJlE9yxEiLaN/QUf3i6CVrCW1YNTB5yNVZO/a
         RZ0rcqcDcfRzFMuFFtt6qpv185u+3isLPwYw5amNEVbD13AjgUuShyIjRHmBBd7C0rGn
         l0orrEcxEfqA4G4oJN9qH6ynIINk45K+vcmoxa9QnaoYhE7A0TxH3lf/0qPKIJ+kjGta
         FtNMCdlzbe/ODdR/4LVJaLJ5Y2QP6fXyjalOZTOXRK+7eOnjWaL0na6TSVZbZyl1zDt1
         lhoVlh6fQZ9k5rp6BHOoBQqJSNRdFuhQrbBH45FAWn8eEpNKlGjnVD73tVyiH0sHeKTR
         b5pg==
X-Forwarded-Encrypted: i=1; AL+hErHAYordF1H6jpVdYMIMi4kz15uwYwm0yTROaqn4xk08qJeMnY7MWG1/Pj4/maVQxxPYJBqaooVf5YWfZDA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFj009W2kS1Fdhtdn8fwJLU7BntlexYVNydAtD4OstXcKxRgKYl
	klqwdk2/Ku2WOh7pmB90bscsgWcPxGlMoYtex5gyp1cGwUohY7GQfpOA3vP7bS+TFblMYl2CgID
	E576K6VlsbYdrOsk9dR2EYRsQ2zEgBzngemlDl4A1
X-Gm-Gg: AZFdTZc3zKp8UY16L+6OFwUBNRMlOirHbsh4DJD86rLbMSO9pzqFeAbuVSUcw8iqtET
	YDTerHypeC8pZs1VuuYaMJcNq4yOuP903b3RbigzKdCisjDLT0AqslcWNGUumsVZfnmdVh3yYkp
	u/iP/BhpHhzC2c4etv4dCVJhmWPM8ZHfYt0IAKuM1kyHIK23QVXBPgIYSTOK+P170qZa3wEQxEi
	Cf40Ju9RoSBN7JqfdU5uDIa/1axgT8JuByFq139kUcJwq7EQQbAPUcM5swE5qo0yscejWYGv817
	d57fW1zvVzKfcLLWYkbTAKuowmXRAFz7tXZ7Li8NAmFJ2DSGwQ5r1zDPMYdZ2+a6+M8Gc8W8Js3
	iSDO7yGF0BedxEKWeXKUf+adm3Ebzk2aKd5scQJ4PCJ9Qi5p2GwPmrjNczXjaUCcK6AVURJk=
X-Received: by 2002:a17:903:160c:b0:2cf:9ec1:ea6e with SMTP id
 d9443c01a7336-2f1ec9136famr2280635ad.8.1796580638763; Sun, 06 Dec 2026
 10:10:38 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206172028.3905272-1-irogers@google.com>
In-Reply-To: <20261206172028.3905272-1-irogers@google.com>
From: Guenter Roeck <groeck@google.com>
Date: Sun, 6 Dec 2026 10:10:27 -0800
X-Gm-Features: Aa3M54qH-2kJpejt7mzQkL6OPpaEiWKV2IBg2wImsv9JWRvrg5iicLsudw6ZzK0
Message-ID: <CABXOdTfvpVwYX7KuUA4HO3p2JdsLzFzTc0085=CvzFMgvmdkgg@mail.gmail.com>
Subject: Re: [PATCH] platform/chrome: cros_ec_chardev: Set .owner =
 THIS_MODULE in chardev_fops
To: Ian Rogers <irogers@google.com>
Cc: Benson Leung <bleung@chromium.org>, Tzung-Bi Shih <tzungbi@kernel.org>, 
	Guenter Roeck <groeck@chromium.org>, chrome-platform@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 6, 2026 at 9:20=E2=80=AFAM Ian Rogers <irogers@google.com> wrot=
e:
>
> cros_ec_chardev_probe() registers a miscdevice using chardev_fops. When
> userspace opens the device, misc_open() calls fops_get(iter->fops),
> which executes try_module_get(fops->owner) to pin the owning module for
> the lifetime of the open file descriptor.
>
> Because chardev_fops omits .owner, try_module_get(NULL) silently
> succeeds without taking a module reference. Although
> cros_ec_chardev_remove() deregisters the miscdevice and uses kref plus
> ec_dev_sem to drain open file descriptors across device unbind, nothing
> prevents rmmod cros_ec_chardev (CONFIG_CROS_EC_CHARDEV=3Dm) from unloadin=
g
> the module while descriptors are still open, causing subsequent read(),
> poll(), ioctl(), or release() calls to execute freed module text.
>
> Set .owner =3D THIS_MODULE in chardev_fops so misc_open() pins
> cros_ec_chardev.ko while any file descriptor remains open.
>
> Fixes: eda2e30c6684 ("mfd / platform: cros_ec: Miscellaneous character de=
vice to talk with the EC")
> Signed-off-by: Ian Rogers <irogers@google.com>

Reviewed-by: Guenter Roeck <groeck@google.com>
