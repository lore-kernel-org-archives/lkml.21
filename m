Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962772;
	b=I93C/QD3tyOWpqaO7zKsPS6DIsOxDpdK3feSC2+JCIO4hL5ONH/bxC3UG9i9yzC9BjdJ
	 g7orYkZqiF4H9Bqws1eJtPypE6z5abGF66Cpm+wxGJ32OhdKjrBYN+XSHM057uJ7FzarJ
	 fifU4NoC+5sYQkkJL/gyMlltaOUJra62hctl/HShhZ7NkYDkqM2R54nbzpxmYLqfpUqTJ
	 Nq6GLuBSNGdE9oe6SrtL/b0TXAZfc0T9LIIbCIyh1SM2+fri6LvLdVDfzSe2D3QrUtkNG
	 ceUrnojBFxH0x2eud0AZaw1iEU9Y5Z1IIa7jXKaoeiEIjREOvX6oGqL7KfN6AswI8aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962772;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=z5aeGfH3IYtHUR76crsDqU24js/dKxA3t9XzUnDpHNI=;
	b=D4OHlF7RbElMpR6cEkqVBeqXDCU9V7tTpYuYfas0k+CDcs8pWs8raLn7by+PJY4W2g+F
	 YfWwbjAzRGxedYTpCbxSFqKhDnkjcqUq9OLe1TijFOR1KxJe5Askr+PjhMNqDq8tWaW+v
	 QSuSpNim1Rg58xnRaIt025yC/gD39C5zxugZE95PH2ntBeV4BpmAGjKIwjZhDFuQdOxZ1
	 ZHFyGHDkpagoKmDXeJi/FbKx5HK4XORO6P8HPEEtqUI9v0Q9Zp+NoPgCQ8610/lwCHkpx
	 NOZfq4OB+W49EXCYsqTspagtNtaDgp675cDH2hVA6ExNbewWWyML7PUE6qii8RT3X8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RBcf7DEl;
	arc=none smtp.remote-ip=209.85.222.47
Received: from mail-ua1-f47.google.com (mail-ua1-f47.google.com [209.85.222.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AC7C606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 18:06:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AC7C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RBcf7DEl
Received: by mail-ua1-f47.google.com with SMTP id a1e0cc1a2514c-97ca72f2cd9so458377241.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:06:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797962771; x=1798567571; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z5aeGfH3IYtHUR76crsDqU24js/dKxA3t9XzUnDpHNI=;
        b=RBcf7DElyprgbcnZ+js9ZeeMzf7B5Z9WzGb3Rau1pAM3sDCQxEeWH4Z0J6wra6PR/l
         mPuFu7wGqc36UbIzbb8ALZN1ZnSkWHrC4NvzNS16aVdaXJs6lxFFfke1fm+QpcPJrpcj
         bgRwvXseg9lMbnpuZxJStQzjaZa9P6IR97bjTZANqChK0EroRZXjRVfYXcQ7cv/AdcDq
         yIeHrA9zvwQp9vK7M03Tr0WvLFmt/s3eeo7bXAmM5il7Uq7atPzH6q0mBSjApCKhNDrJ
         lhRwx2iwHyk/tJXVimQJmY4y799s0cGqjeM6slwZ4UV8j2uPVxRJqjsSCcoXxvlu33QO
         IDaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797962771; x=1798567571;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=z5aeGfH3IYtHUR76crsDqU24js/dKxA3t9XzUnDpHNI=;
        b=vpHfIf4gbUIcc5L4v27qWT5Wzm8Pn+xBXlpPAVjGNsnTh2nbE0nYPu3M83qlI2CrPr
         Hm8GCr3so5nzQ8U9s/chA9Y6apf3dj9znR3f7Ej7xl+rKIBrG2lx32E2mVfTFPLlBTAA
         fns6DCnYK69wgf4pZFQwZE02D98Z3eEBBUUbV+q0sfH4KAZck3h/L5a9vrTLxhsfNGpd
         yocv9t+wLY7TzluBIf3G/djVpuBsqpipuDHdu0jZlEqxr9QNNuCaqyRwaZiRa1PF+PSW
         19ndMs9wKQTbYx6QWmpNLbL4eq90FshUz1fMmQjZIUqDTjANIWePc3etCyXImjvchNT5
         X0Zw==
X-Forwarded-Encrypted: i=1; AL+hErH0ox9zZt7+7Gs6Mc1h7WS3+9y79OPdkNmeF/tCHMzrcl3D5nRs/0v74/ha/AjDrAdLbkhTlexyd0Exmh0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEzwkJOHPUSCkSduSswC3IX5fAS/1njRPm3jW6BR1evk/+ZLi5Y
	O6m2XEzxzz7WO57TFQsfpfCseju8rxGn832Q/6kQ82yyIGun/ddXl42k
X-Gm-Gg: AZFdTZfk2XxRLyNR0Jqkvf2jHx2G1Dj6qADUcptKA1lK/IconRuvzuLcRiDD4JupAux
	C2Bb/Oj5QjMPZci1pgjw5IxdzqVNQJ8AdJHsYWt1ZByuZeX2ZdVULf8jJBxy9wBmdUjUSdM5MUx
	osvUFjJmReidx5loifqx9X+Ev3jX0JSSy87eiJYnhwxgU9RXzlUgKvtbcTB/B9elh10d7IodTcO
	GoYGnywD+lk9GW3ZpWbO6SjXgNLrqbD1DwGLqD4GhWluh/mgdfypaZF4kBuAaKlpEMb/Jqtnzfz
	8bQFy5JLi+nDCIbheT/K3L8HrfcZglNPlxA5EPEy62T7EhpV6ZnqQboi2dCnpYwLz/ZC1COXBWc
	hpXZ2BubAaYE2agkYxe78ySL939q1+V1yf42TkVf7RmKlwpwVTa/laxxcfcZ1/IP53wykeg5KWk
	BzDf9NeByBD3T8GFt0so5PK16VQRVSP+3pukrL5XjpXrQWJEJb5Henexdi1epIkgWFq18vUJPqS
	dDMRFkQr+meeX+SBkazG13jy+a/V5bDDvZoawQvcc704n7NPe1/fIiijZ4jQc7hhJeHX8ist1em
	479/OTmG5R5XPo4t0Kb1jVE/u2W7+Flo3+f/Ah4waJxzVZTDgJK8Yy7Qdhger/whYkkXw08iAVN
	xbdyGm0YoNPCqQbQf/1754G28nn8ZNQe+aiZfZO1mdT6H9iQaseQ9QXjbuf2ntNDtchs=
X-Received: by 2002:a05:6102:5345:b0:7db:806c:39de with SMTP id ada2fe7eead31-7ddc003a146mr1171530137.25.1797962771445;
        Tue, 22 Dec 2026 10:06:11 -0800 (PST)
Received: from localhost.localdomain (c-69-141-67-19.hsd1.nj.comcast.net. [69.141.67.19])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef4244asm86691166d6.41.2026.12.22.10.06.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 10:06:10 -0800 (PST)
From: Aditya Tipre <tipreaditya@gmail.com>
To: ssaha2000@gmail.com
Cc: louis.chauvet@bootlin.com,
	dri-devel@lists.freedesktop.org,
	oaroraetimis@gmail.com,
	hamohammed.sa@gmail.com,
	simona@ffwll.ch,
	melissa.srw@gmail.com,
	corbet@lwn.net,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	tipreaditya@gmail.com
Subject: Re: [PATCH v2] drm/vkms: Keep composition enabled for concurrent users
Date: Tue, 22 Dec 2026 13:06:05 -0500
Message-ID: <20261222180605.1922-1-tipreaditya@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <c5957e58-802d-4a4a-9808-7f043e36ebda@gmail.com>
References: <c5957e58-802d-4a4a-9808-7f043e36ebda@gmail.com>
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

Hi Sidharth,

Thanks for testing and for identifying the writeback-only case.

I've rebased the patch onto drm-misc-next, included your Tested-by,
and updated the commit message to describe both failure scenarios.

I also reproduced the writeback fence timeout on ARM64 QEMU.

v3 is available here:
https://lore.kernel.org/all/20261222175926.99863-1-tipreaditya@gmail.com/

Thanks,
Aditya
