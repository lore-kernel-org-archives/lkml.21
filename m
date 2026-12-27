Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798366732;
	b=IyJEyKNvvv7OgO7Db7sQ+YW0dPMyoFHm2nsSitx7IgJFpShS0LSinba1RqXww8/VqRlw
	 8g9f5SlknGsCFSTNuznCbvt9vHxoUVH7ggbnPdOOrvXC/+hPWIW43BrrLDvwNdubSoIQM
	 AqylCI0eMcrrwzE7hpu/nFQ3S3a78cOXGXxb/+TyqxiJTaNB+/Y79bFof8ADiIjOJXCDW
	 VSSCrlpjR7D4fAMxO6Wa177/d8ABR1xFJTb0QVD53lrI9pzSzk5as5WhnLz4R6Ot8z5rf
	 4jLpbm6NKlTBe//mIF7QJlYZuga8TL2ByOVtLufmJUD5NzWNBJJLJmFHs+aBmvCif3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798366732;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=AQj4jrwoC3tA06i3gWkGD1080rPOV3jQ0ytOvQLTEDo=;
	b=eixSf3avB8BUs5w0513tVr/KNQjPtAtjzuEO18oNxK0SbulLZZ+Up7/3NFbeC+6f5Gtv
	 wHLu6U1xwEmLj1evVXKyU9q7r2z9M1NmPOFzVeApsCwWqZ/Gl+ZHxk9+skqihw07LDy6K
	 h50wrPxYDH1XS96YyFmqPvNU5R01nGzvOVOx+lRT4ewHfLuoNAJ3PNnBfzP+6oZFQpFfB
	 9FvYMJZ/q9LeyX209+ZLi6XSIOhD8MzU5OstfoT/AOYf60MOQe48lORJG2LjUCja9pZmA
	 7fkxBda6HuHVQD2pdCjCV/M2wRbCOZIrzbW39/H3Qqkk3J+zfeeB8X5962ARS/6a18Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zidEZlEh;
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FC05606A31F
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 10:18:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FC05606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zidEZlEh
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-56036ab118dso60437971cf.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 02:18:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798366731; x=1798971531; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AQj4jrwoC3tA06i3gWkGD1080rPOV3jQ0ytOvQLTEDo=;
        b=zidEZlEhWqZJqL7WaRQFo1QxtXyPhYm/Z6NDmgDj8YYzHkMyFjt4olHIvZ5tit/Nrb
         /+vARz+FIVBYtsWKErMTfNUG7Uf53uK5NZZt3+G0QReaeG9u7qnUTSf+K3wfeYJGYDbJ
         gbmgz+SILOhmYlhndmNnvAPq04TypyX/7KByKx1j7zINWwqtmwOGO8metZ49Gpukk3y8
         88WePgLXa2AqnJ7rz1bZUf06bdUttWMTyhiwlVfa3Ju1ZIHVszvNGZ2C3XMIgtz52Te7
         TM46EMnqJuwsb3eaJTkdPwAOocao3ZR6uue3SJ6AuPavHG3u3/ZhcA7mqaw15UZIbTsh
         tMgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798366731; x=1798971531;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=AQj4jrwoC3tA06i3gWkGD1080rPOV3jQ0ytOvQLTEDo=;
        b=OCEk32qLyMDxYB9WoZJFb66N2OH7jYKGN8EyBzLOk6PaY4hYTWIhB+dsW05YLQ4VS2
         PxyTGz3cOIStrT3p5zqT9fOmcWa7pAwMO0RY2C+9srM0BdKCz3uoCjd4tIQ1bLPIvlWX
         oKuMjmQvorEbe/A9wBpt1trsP0Ir+cM++wNPhA3o+cqXikZbLZk6xwC+lXvHL5cC3KnD
         yWb2RYi3Xfo2tGcgNqvekBA9zav/1QciYXA3kc6oPmon0tdgiCyr1cyfTrRXpzky7TiB
         mh/26lH8PiNeHTxITwbns/USqM8KgDZ7u0g0ATBYjOyuT9YJLNbxAExwralk3PjQis45
         EJcw==
X-Forwarded-Encrypted: i=1; AL+hErHyJM61QI8D+6A2PoTbODTBR0SSzBv1WQzjTcPUTdO5lzqPafE1PLIRW8FrpxZl9F7t8ULeU8EIRYZWLEo=@vger.kernel.org
X-Gm-Message-State: AB4q+uF9RR+wQhmsiZQbKCG+GjwVnIfm1lNfnnLr2pd/+GQzGjT327PY
	BqYuWg2VuW+PnroPxPK5RcvYCU3c+mczWwwRa9HyO2c2hP5UNQJBSJSZ
X-Gm-Gg: AZFdTZeBoKDIYTvVBlKgFQHU9VNTJnmzigQw7j8dQysc2qUytGFTdiWRx0mvhTKAST0
	K7OBhvd37xZbe7zbHG0Ir0UxXfKewoCcDHjW02ti1z9oMD3WUSJYQIbbUXRjudse7dWo1Cr95gj
	ADMv2xiI7PYpmf+Uf/ak/FfmIK/iINH/J2fiRXXF5aoTbBzdW9nj3Xg7bGTygTEEWgY0ba9vNV7
	N/ZwaeSE8T9ZgLrb8s08fiyGwaMyTevyRM2ZNIyIxTwSqPUGAI7059tTrGFPK3fYt0SjFxBUCKx
	FihSGrWBvvgxt2FxFUotjgC2/XtGd1SE2SD6XYY9kQRyjrEiV3r9rcGryxn4cxB1fl+s6Ut+6FF
	EagQeztFuFKtiIeN8vohHWvnu0797Bq4ubsra51cUhDmwRbJIwo2OVqyEUiN6/4rMBo5EOUGS7r
	fkPEyo7mxUjCOGYOqT24Oj5/bxwa5omU4iMUNuoFP8pr4gAvDdxmtDFiIMwLS6inM71Hk2v3Jtc
	PVyQim8XuV7uIkw0Zq5CJxHKHs5GwH0L7b5VKYRRl5fSgB323utpTdE3OI/LJAU/J5Al1qBwUJ5
	DWBGPU9s/qrSV/Na7XIp+zkmM+dIXJZ0X0U4MtYX5f5YFo3W7hVbGa1SugO5yUd7Y3Pq/6Rk0Ym
	/kOH8pIRSGEtGOxKTmDWac7IZhTXJ9DK52H9XdY/Hv3zhdf5JnYDfVN4bL8UJ706tbfH54tKj7g
	BSb1T0aH+Ge+6pLpO6UtkqBYWTVBb4tSAtqJ8ziCKhJlbnD5VhOMAF6wCi95pgtxJdKfS60fuCg
	g==
X-Received: by 2002:a05:622a:1f05:b0:55e:2f20:a99d with SMTP id d75a77b69052e-5608cb0b209mr271655041cf.40.1798366730955;
        Sun, 27 Dec 2026 02:18:50 -0800 (PST)
Received: from [192.168.0.30] (modemcable047.139-175-137.mc.videotron.ca. [137.175.139.47])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606e99ffffsm198113571cf.13.2026.12.27.02.18.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 02:18:50 -0800 (PST)
From: Olivier Pinard <olivierpinard92@gmail.com>
X-Google-Original-From: Olivier Pinard <OlivierPinard92@gmail.com>
Message-ID: <40146f98-e50d-4d56-ba55-4c2428ffa55f@gmail.com>
Date: Sun, 27 Dec 2026 05:18:19 -0500
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 1/2] drm/msm/gem: defer shared GPU VM teardown until
 last VMA user
To: Vladimir Bely <vlwwwwww@gmail.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>, Abhinav Kumar
 <abhinav.kumar@linux.dev>, Jessica Zhang <jesszhan0024@gmail.com>,
 Sean Paul <sean@poorly.run>, Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261204231058.699120-1-vlwwwwww@gmail.com>
 <20261204231058.699120-2-vlwwwwww@gmail.com>
Content-Language: en-US
In-Reply-To: <20261204231058.699120-2-vlwwwwww@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Vladimir,

I tested this patch on a Samsung Galaxy S5 (Adreno 330, 32-bit), backported
to 7.3.10 with a few unrelated local changes. It applied with offsets only.

The good part: normal use works. Opening and closing GL windows under
Hyprland gave no iova faults and no GPU hangs.

But some buffers leak when a submit races with the last close. My test has
5 workers sharing a DRM fd and submitting jobs that use a buffer, while
the main thread closes and sometimes reopens it. 867 rounds left 4 objects
behind. The count is stable when idle, and debugfs shows them with only one
reference, all fences signalled and the VMA still mapped:

  00020000: I  0 ( 1) 0001239c 00000000 00008192
     vmas: [gpu: vm=2504442c, 02afe000, mapped]

From reading the code, I think this is what happens (not traced):

  - the submit looks up the handle and takes a reference on the object
  - the last handle is closed, vma_ref drops to 0 and msm_gem_vma_put()
    tears down the VMA
  - the submit then locks and pins the object, which creates a new VMA

Nothing tears that VMA down any more, and it holds a reference on the
object. Not creating a VMA in the shared VM when vma_ref is 0, checked
under the object lock, stopped the leak in my own version of the fix: 738
rounds of the same test left nothing behind.

I can share the test program, and test a new version if you send one.

Thanks,
Olivier
