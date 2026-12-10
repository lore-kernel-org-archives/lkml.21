Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916367;
	b=JQm+K+lXeKokmKliKsT5MXR60e2Dbu1OweUE/gj9SwLyxZG+R1NDYky78mkS7iVoUUvz
	 WtSnhvW70MCLYrsqd3JnoMjnrsxvze31Sa3koxb34Qn1V1We9R6GFI93gu0dUBNM6vwmi
	 s8V7amDKaFWwESLCHNGfyZU0oeZcJ9kuI4tiePU44sulcFrezoZqChLQ4zWwt1DRoqJ0s
	 ZPrRLZOZI92R6c1CpFT9ofWoXxFACSSUpQr/MBastittp61APBjCdxl9V7LUflRdPFwbW
	 HDChkY95C3vYzabtyh+Zr3XtWeBzaJn1adDsx2UM5ylWM87JxMYzvcRJat3u7CIa7bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916367;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=7BIqrtXicieUMTRf6TaKWnJOrCEgVtEwSWHzP9EN2B8=;
	b=bE18XKcJBhCUwnWLdQYsyMxFz5dMshx0Ace0dMu0MUFQx+6DkuV8Jkg4qjCMj5Cuunvb
	 +VyNB/p4ukZnufxZHxycF2LXuP+R8Bo7obOZ8cmPGrI2oetnw0EgnEsqTsMrHJGKDSAhs
	 KovlMOHveUUG4E6HvZB3Wh+ta2J8dEDbCDLyph1UBZHh9GZukz89I6IEpvRsxm1GEQYVu
	 53FzvSqAm7IGYaGLtWSldsXDOquonOzrR9trBtGpaVa8eEnMBETbuEq84UoW5u7NE9lmF
	 nEwA+ECK+oObZ3BwHEP6b0qfDHFE6r64R8Mqw+9bp8lzKjVSSL4vWlyQzLj1JU0V/XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xR6DkeyR;
	arc=none smtp.remote-ip=74.125.224.130
Received: from mail-yx2-f2.google.com (mail-yx2-f2.google.com [74.125.224.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F0BE606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:26:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F0BE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xR6DkeyR
Received: by mail-yx2-f2.google.com with SMTP id 00721157ae682-8b74ecc7ac7so1323817b3.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:26:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916365; x=1797521165; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7BIqrtXicieUMTRf6TaKWnJOrCEgVtEwSWHzP9EN2B8=;
        b=xR6DkeyRmHc07pUifKYSmvktDL2s7OJVppAmQHBFBu/Mxh2mKijQLVMdIBITrlzR8v
         wEo+cX03SklF1o0EvyJ03ULEkFzPRymwDXPzN4kb8kx40YP73eLdTgDgVeTLTkvbwjzQ
         l3eQYdj74ihowWXXTRqYFPLLKLPCXr9Wf5XQuvCg7/nv62HNcDRXSSHpd9nihiZ1EvhA
         1OUBMNhzqAc+Wi9/H+tXkGgqsDPxXvTwfYWi25GXTKwQ6V8UCZpS+qG8iw3JNA91h+tR
         1QXtl9cHYCw/A0S35FN1Luecekdz8rRNNfVF2iSKdMKc2ixcLViT6cm4Z74UIoSuv6JR
         kWCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916365; x=1797521165;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7BIqrtXicieUMTRf6TaKWnJOrCEgVtEwSWHzP9EN2B8=;
        b=POiMSuJbxceFwQNpDD69KqvDM3DMdY8/W843kL345YLuV+l9uqcInnWixPNu8F81f4
         ScHmNzQDiVa1vke41UGmuGZN5V4jIyvAzRxDmZKc24NpMqZhNOahTp2oCrQq6yD6anhK
         w8S5DqpUvdXRHpfKV5fk/l7dq5brym5+X5e0YHlTqSUWr7JxMCLUSV1KS0NnJP0b4b38
         NNb/lgFaivgkKfC4LooTOvGwvph5ycRq6wCNuSEMhVzlYb4ramjyy6TOlti1Gv2hp16O
         pEbKjhT9EEt0fbutZARln1q6rMhM6n1mDezFXaGzjkD883YmYFExHl/BcF4vQgAozqF0
         zHlg==
X-Forwarded-Encrypted: i=1; AL+hErGljPoXR1S+ReLI2v19oqeAeb56GnejoavZOTtr+UumQJqTq7T8v9Uv+MPNhFQ8mFb2t0uMy7JbQ7jv2v8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/qevQYUj/rX32Xm48mX2WwxT6KrY+aPTyT4e/Kje9vZ+G/Wubz
	uulqyaZTZbwHTyzuEKR85AyFoHbjq8WQczl71xZjY89ZBM3VvH3Mc50z
X-Gm-Gg: AZFdTZehANr0DaHAQcDY/YK6Iz/yo+MfxsLp1pJrQGt2Wfbnu7S54xWCdh0LKvuYo7B
	oMNZoVH4NxUvgYSDaH1RTp/l2gHQmjEY1dXW5SiKSMKgXsko3/LVZJMT1sBwlT9tHq+9LEmGgHJ
	dgNlriez2/m/ceLlxCeeQG+M+upzSEsNFD2GG5qIyd5T9xtMfOz6h/RZ/FHpFcD4fAU96KJd1zx
	FZS/xIGORuXmPLB3rLTU1eorC9c1W0jsNwaj25JCpXqsH4/oyhvjyjKq+JWhpjrvG8TQx/S24aU
	LfEH8KYD4tzfrY6s2bORQJZFBJgr/le3/QXInMb8Vl7LUPt2xvFpULSCuhwfPXqPUDlOblIJyAC
	O/GXtn83bFBXsI2Qshw00vJSNnfLyScAcNWG8ixAbe9/KPb7tBSjSn0/Z1n6yPh7dBgDZjo+EVH
	sJUp1cyoau2CamnfIHfEFQUkAdlw9OLdggbU7iPtFCApbo8mcHjB4WVCd4CgYhspYim7tYGVwPM
	pdA5HFayZo39QSDJ8XKHvcDVz02xltwI3/3duo8ei+nJl0t+vB2KLQxV27IHG7JwT+PhD1m6xHr
	wcS3+GSt7JqeXH5Dm1IaCa/O/4nJ1XGgkDQ=
X-Received: by 2002:a05:690e:12c8:b0:67d:c1b0:5f53 with SMTP id 956f58d0204a3-6802d9747c0mr2612840d50.22.1796916365329;
        Thu, 10 Dec 2026 07:26:05 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802cadd53esm3020069d50.13.2026.12.10.07.26.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:26:04 -0800 (PST)
Message-ID: <0df6c252-2172-490c-8085-3aaa5c158be9@gmail.com>
Date: Thu, 10 Dec 2026 10:26:03 -0500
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
Subject: Re: [PATCH v8 00/15] nvme-auth: switch to use the kernel keyring
To: Hannes Reinecke <hare@suse.de>, Eric Biggers <ebiggers@kernel.org>,
 Hannes Reinecke <hare@kernel.org>
Cc: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>, David Howells <dhowells@redhat.com>,
 Jarkko Sakkinen <jarkko@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
 keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-hardening@vger.kernel.org
References: <20261208-dhchap-keyring-v4-v8-0-78b559207d47@kernel.org>
 <20261209034938.GE2380@sol> <d434b118-fc9f-4f24-962b-64975b146927@suse.de>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <d434b118-fc9f-4f24-962b-64975b146927@suse.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/10/26 06:15, Hannes Reinecke wrote:
> I don't think that your argument about mismatching semantics
> between the key subsystem and the storage holds here; for DH-HMAC-CHAP
> authentication we only require the key to be present during the actual
> authentication protocol. Once that is done the key itself is no longer
> used, and in particular a removed or changed key does _not_ affect the
> running connection. So lifetime issues are not really a concern.

Hannes,

This is true for the transformed key, but not for the secret (i.e. the
struct key in the keyring).

In v8, nvme_auth_init_ctrl() looks up the struct key once and keeps
the reference in ctrl->host_key and ctrl->ctrl_key until the
controller is freed. Each authentication reads the secret again from
it in nvme_auth_transform_key(): at every reconnect, on the admin
queue and on each I/O queue, and at every re-authentication. Only the
transformed key is freed after each authentication.

So the secret is used for the whole life of the controller:

- keyctl update: the running connection is not affected. The next
  authentication uses the new secret.
- keyctl unlink: the controller still holds a reference. Reconnects
  work.
- keyctl revoke or invalidate: the running connection is not
  affected, but the next reconnect fails.

I would prefer to keep this behavior, because it allows rotation with
keyctl update. But the lifetime of the secret is the controller
lifetime, not the duration of one authentication. The cover letter
should say that.

I found this by reading the code on your dhchap-keyring.v8 branch.
I have not tested it yet.

Martin
