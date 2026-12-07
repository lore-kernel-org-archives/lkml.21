Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796603663;
	b=1LNq7AqsEZah5/rocjJaAQYYHFIRmfzQVZoIXmqXXFDqJUvl1G9aHBuGZXiSk9DDTUxI
	 OxhO40/F3IRqy0VoRah+hiqO4eJXzq6DhZG9W4Y2r3tFbx+W6rkRPqq65YiUkH2UXEjxQ
	 Z/fmuw8c/jT+BmtSKqOlJfwyJfEUMXL4TTLrYRCZLqfsthNhRLimYW47LWbJHJOJiVGnb
	 fDlC/vFO+lqKJdQ05Sh64qRboJ6ytKs5Uuow2kA449VpHfevNa/f0LttOaQ5FsRsLD2lP
	 AlPZ7B0ql+NxbY0lrtYRl0zfJPr4rq9YxH5pS18OH+mq3uGLCD5MlsjhW8rbOCf8W4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796603663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=UZPc10RFV/jYASsK19VE2z82RtsboZVHr4mMTPhAT00=;
	b=FGUIeAmTQ6R6mDvMEPYgCp2VGDPDPzJcxPL2L4DlsrUk+HBAkID3KfFedmXgkEZUu4rC
	 VhudwmICg7WZ0WVqYtXKKv58bXz5KtPtbAO3MNi9qqBHOmpTxcJ8bEgcPscAEt/9pSaNc
	 wn1Y9jZV8WDXvBIkMSvE504kEJ03oL17UKtbqZQ4ZOXl0dm/AQ1FJEQbUFhd48oSnJOka
	 KhNdS78MrX9m0iRaUjNFXZkADq942x4B9ZMj2CNj+w9uLLqQBd2+9rFXBLfcOUp7lNr6D
	 zY2v4zRdUGMVk+8KHponCCmpmVtcXh3VmewNCsOyZX9Iye6qUnGlu/8i/J03WqH1PhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hLbqb4+R;
	arc=none smtp.remote-ip=209.85.161.42
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45B46606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 00:34:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45B46606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hLbqb4+R
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-703be215729so1123063eaf.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 16:34:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796603662; x=1797208462; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UZPc10RFV/jYASsK19VE2z82RtsboZVHr4mMTPhAT00=;
        b=hLbqb4+R4Ka0onzslQ/LHkoQ3vS8Zx9+hdHJbB+HsfhavuIzrHo1WwzfiKCkhkvsup
         8A5HKIwYqey9oUGeFGEVy63G50yJg4MFMdLMKczh6GkiJXGDJaWtgDSqlIBtwAvUu+pj
         Y6iCwj7Zs+8B0xY9df1GkVDT0h24pQ7SawwcCmc/SBU2l53P9A0GHpvWYGLJsgE91lvB
         tm1B5+TCvLMFlwtPwhcBISOgXu2oDd0im4XJiw2dFvhCIUidDeQVxSCh9UaACHI/JB8X
         hfwbeMNpZC9wFvhh4Y+bNCLWf64jgfUAoKZa8cflL2IJRIZqUg+t+7pUKWFUkHpXkl/J
         CHTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796603662; x=1797208462;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UZPc10RFV/jYASsK19VE2z82RtsboZVHr4mMTPhAT00=;
        b=RBamcA/76N5cmrwa003VmsShnmFONxpiBwD7ktxvZWD2sjMy4cYofABOQsrPvrVuqP
         hW8N/44+kph0w9fgV+gMB0y6Zc8cgJc6HTroX23U3kmFQ3y+wtpoGTvaBFkln0O0P1zG
         oLJ6JfnVfOv5/KndYV5kNZ0WB5X2MjGtZlYqwtDkrXcNcbXowPNAX9fvDhOf33CSsgy0
         oMMghbDdzU1SpR26wZUGnPDSASiXknTFE+s8qp/qjRYmjFeEafFpN8Oqt/GaM1oU3iKq
         YhJ1+29y9ZSQpQmCKHPAWHTGd9sukizK/r4Bioj2gnzTGY5zDFTzekc5YkIIkt3qZN8R
         iXDg==
X-Forwarded-Encrypted: i=1; AL+hErFouKKjjEUPVP+s3uSx+RLXpwFyKnU+Xdy7qD3BckwGPMv/K/N5eX0VoI66nn6qnhXc8eb6skcxi24iQvY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9jMWUEp8devmzVLA/ThLfHMwaej6fVY3fsWY1v23rEWfUID9wr
	/D+kTR5DbZ5GZ/+bKqcR7NYuxYUeACk6dtyvNBpZAZawyufrWdmJTvoP
X-Gm-Gg: AZFdTZeZgSqREqPcwd3FszdpCD07dO+HyrQFchyyVCA8YvEW7WW/RyLXimmwrEDD41l
	cpeciLscs2ix4PbCfIts5HIzmfS4iIrPcyI0gQjjDOPccxaTcibX9WDYKxJc+YMpBVqRCR5OiSG
	KC2NOf5poeslo6uQlFtF02T7pMkApEXWDZ5fWx4dW7v72sIe7DMuHEd3odIFYWPu1wHDa+ewkSW
	qGDvw9krc0uX6HdZUgkWSIixeVZvvZOEuYp1SfhjkNJTKW5gg27CrlQtrYGcJ9YOpXKdW76/RJ7
	v1Uvsca6GZHn4sGAERfuG+fvo/2Ih+4LSqtUda+MQC2cUUpRNbnkPpPeIYlhfkpQnmqg+4b20M8
	78+TOH4ZwVNVUXydn0lCPMrSCVDYj9ucgKQerd86ZO7UXbORfG9Z0/7eJ2wEvzsTk5FtdGfNfR8
	dmP4Z26AO4FmzlnkYmQNeud1n9o7egIy1oETN12C4E5DOY7RVDHZTo7UjPgbN+WULhn5mJNNaJF
	f96z3oS71oiwCkpDoUU6uIW6XdKZAl6I8HBZMrVLCmyEShjI6xcQJgGHIMUNtFAUTJiQgN32Kt4
	POgCnWqFR0QEbuFYHyA1
X-Received: by 2002:a05:6820:1355:b0:71a:e9eb:6b9b with SMTP id 006d021491bc7-71bf20389cdmr6580300eaf.21.1796603662032;
        Sun, 06 Dec 2026 16:34:22 -0800 (PST)
Received: from ise-alpha ([2620:0:e00:550a:642:1aff:fee8:511b])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f815f24dsm9258005a34.3.2026.12.06.16.34.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 16:34:21 -0800 (PST)
From: Zijie Zhao <zzjas98@gmail.com>
To: Thomas Zimmermann <tzimmermann@suse.de>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Benjamin Gaignard <benjamin.gaignard@linaro.org>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/gem-dma: Read vaddr before dropping the object reference
Date: Sun,  6 Dec 2026 18:34:15 -0600
Message-ID: <20261207003417.3960284-1-zzjas98@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <4f801f0d-de52-49f8-886d-1b9bcb3ddf4b@suse.de>
References: <4f801f0d-de52-49f8-886d-1b9bcb3ddf4b@suse.de>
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
Content-Transfer-Encoding: quoted-printable

On 03.12.26 15:03, Thomas Zimmermann wrote:=0D
> After putting the object, the vaddr is potentially dangling. How does=0D
> mmap deal with this?=0D
=0D
The address is only a proposal. do_mmap() then calls drm_gem_mmap(),=0D
which looks the object up again and holds a reference for the VMA.=0D
If the object is gone, that lookup fails and the mmap fails. If a=0D
new object took the offset, the NOMMU remap_pfn_range() rejects any=0D
vm_start that is not that buffer's address.=0D
=0D
This patch only stops the read of dma_obj->vaddr after the put.=0D
=0D
Zijie=0D
