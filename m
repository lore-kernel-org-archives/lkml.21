Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797249943;
	b=ihvYnNVyYybRuYejMAu8QIvDy7J32YkaKQgoEG//CEJ72ow/uBJaoEArUEZxJO94Kb/5
	 PyLvHANHkNI4oj66xdz9t0Y8zG1viq+T20FNfYH8rcr80+3OzbnVaVv5KRTdybaQ3RDc2
	 79228t8BLWdUcrPqdUGyVLu33KFnkmxh6oFu/DDWwJSz9VB4kB5roOPq0owVv4hu/NOGR
	 ZISMe14ECa1ohh6aK5QVEqcqvAq8pFihd0vN1DFSCKaq1OOlgc57f6Ilm/aclkTG+wg01
	 96gMQpUACddGcQhQad2jLYd5HIBN6DFwAsdpUHuiXGvjf3ij8lNY7d9slOiqgv7QQGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797249943;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ai+yOrpodOGAeXmmMIqGRt+wcqxSCr2/ULRPo/TKqEg=;
	b=LWG3HWM8unKtY+XAXXjGKX7doFXRiq4+4ic65m08ThJvSlFZH0MR8JcG7Xp+pql55YVW
	 1Qd2vKRO0MO3M/c+WrBux4+1l4p/t7TuKDeIgWUSczvQtvfTExZClfICeQrr9syqhHhSY
	 FJMEhY+DNwlCRWhYZc+t0XRyUxnUhh63Bqfc98U5cxUq3rLxcH+7mLtBK9ZhjQOvWIIkG
	 4mSfjieAEyvFae9bDiyUzFeMRR62whshAcxSJoBKpNombLqfC8wedA5hl6IEerSudLXhH
	 Gc4bMOjoY1dxQ9aBRTgOSrT2j0qys1HNfCD+gWvd2M/UmPWLWj8IgROR6dWfXf/bGNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tZ0nM6hw;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDF43606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:05:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDF43606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tZ0nM6hw
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4aa5833c263so2487801f8f.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:05:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797249941; x=1797854741; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ai+yOrpodOGAeXmmMIqGRt+wcqxSCr2/ULRPo/TKqEg=;
        b=tZ0nM6hw0LncWt26+mK9IblTgfO29GXQE4y1laHZLuLlzy8am2/wQlHc0ApT9zpe4O
         t9Ht5P7qQ1qowoHvM7FzU3NGGLdkejE0T6hq2Fwt2UcACpOmznv0DQ1qCcgkCcP5JTyn
         3C7z7uG76mtiu+r3YIIN0BZbVu5e1EA/Wo4icSIE+UfAJ3GRfII/WxJ6iC1tJM9s9vza
         EhuGpHxEJi3H/T6DJzIU1xr/vD+xCPcMYCQdXdl03l0IaWGyOjoSvAgARxTy9JYuas1s
         mWYkcZFluwRXR+0s2pe5oGz1uWew8PnktH/V8x6QGaUMOT0gs8Zw28IntA8gaY7MtyKP
         vHvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797249941; x=1797854741;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ai+yOrpodOGAeXmmMIqGRt+wcqxSCr2/ULRPo/TKqEg=;
        b=tC8QaeUAcYcrjTflPkM4RoCZz7gLHhCHkNtOA7284pMQ2dWxqHzbHi//jqATmvnxnW
         qToJa+Umm8AUOp/wjq6bYF/JnrcRb7JjXK4WqA/Y+M6U2ddU50DtBkJVLoDXXggw/ryb
         KFzPvyPDG2KKc4APWE4ET2QHRNMNPxkrCNc8kkRwxSKKPDQpATchJlrbr28vY6IUGsVx
         oeTT6aTpGcgh/yD95vDsxW7cDTmTgLy/jhZSi+1Zv1CpBBkJxKnUQQQmvT6CS9fpq310
         xPdnOC8bKiSxxEPmeQYad7EkIyVCjWYm3S4J/r5FCTJud2rQii44jcaY+vcaGfU23IZG
         MaBg==
X-Forwarded-Encrypted: i=1; AL+hErF6lwyLOVhXXRTCPhe28Cif59YU3Z5Gr9qa/LG/or4YZsqmg4DT4PXPJgkLzvD5ymX7znzXtrDGkOvVaFE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFtN0DHSk8UrnAr6tbsRprhV5SBagRimkqYb6C1gDL0soVO2Zsx
	ywGGivZ7WMYOSUwTvnp/TCdSCj/0+BTEab6ZXl9/kJNtDsdZUPKP1Vmg
X-Gm-Gg: AZFdTZciwP/9pxzZ2/tV0PJxzRamdaPXPal1nQuJNsb4x4X30UT7cAtVxWCpFU3yZR6
	PxkvYiflqUSZuH/yu88IjyawTaitem3riYDFJBU1ErjykfCa/Pct83Pv0sym6ucfaXqKZBGYjX0
	zDBQfQyOQNpw/0mvEPqqgmC/lcPvxP0S2bAk10lewNRs34gnP7Z1pNlq+5sXA5uFLKrN+aLz8Uf
	Og8p2NxTTa2pyuS1orhdvYZMUVJn1FISthpS90QIMWlCp/+sT8kAl361niYIC0lLSab6zPTeYp8
	4UMteInKxUXydYQ/ipYMETvYjC406R2M/9Rt7R+zpBNY5GRqsk95P8bU8ThUZnYkyIpp8O7FIoC
	ZW5svVffOXakNRF3kcJ2gQiu/ByV14qwZaKtv0Ey5TY1cNWpxNAG4dxex8blMMDMhcVJOkbg5jZ
	2qIPw/UCYrTfxEiI/Lu9bX2pjlY6qXpuJBvpTsrk1NU0Ys3hvRerWkypYHFSW4ZLlvEui9X/dzs
	gOPGSkm7xtZ+OHDfi5FAr3+Pzq5zkLzkdg/8AGKN4sBIQZyx/PVTn7+pTnnmz/X6yuoQuEyO6Os
	0uvlC/7m0jkaZ5WGNyqtsGQGPJYeMl3ayXE=
X-Received: by 2002:a5d:6f0d:0:b0:4d0:ceb6:cbd8 with SMTP id ffacd0b85a97d-4e55532f2b9mr9747422f8f.6.1797249941056;
        Mon, 14 Dec 2026 04:05:41 -0800 (PST)
Received: from gmail.com ([2a00:1bb8:11c:be97:e717:f228:b901:d540])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d82f1a9sm9482792f8f.59.2026.12.14.04.05.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:05:40 -0800 (PST)
From: Stjepan Poljak <stjepan.poljak@gmail.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>
Cc: =?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Jiri Pirko <jiri@resnulli.us>,
	Paolo Abeni <pabeni@redhat.com>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] virtio: Remove debugfs entries when device_add() fails
Date: Mon, 14 Dec 2026 13:05:33 +0100
Message-ID: <20261214120535.786871-1-stjepan.poljak@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130192040.1931044-1-stjepan.poljak@gmail.com>
References: <20261130192040.1931044-1-stjepan.poljak@gmail.com>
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

On Mon, Nov 30, 2026 at 08:20:27PM +0100, Stjepan Poljak wrote:
> register_virtio_device() creates the device's debugfs directory before
> calling device_add(), but the device_add() error path does not remove
> it.

Gentle ping on this one. It fixes a use-after-free through stale
debugfs entries left behind on the device_add() failure path,
reproduced with KASAN and fail-nth fault injection.

Happy to respin if anything needs changing.

Thanks,
Stjepan
