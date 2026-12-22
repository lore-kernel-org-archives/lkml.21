Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797923623;
	b=2nfiKXQL2EuFYXOHh1vCk6B68nJ1g647X7n1DCVQWtbq1wd/tvcmTmM2i9wNtz+/SL71
	 5MSa4ZDZB6S/03wqRjmLY4eMDylGIpoAv3XHmWZ1WEvmzmrYfxpEzyIqm6F3DAVYGU0NA
	 jUMjN+NH6xbgHd0fg7RUx4mkgGgRb4mGWRsqv1Ngb5U0SZ8qwuSbYw/ViIk18UO/JH6B1
	 19Q65nawPYsvUGRrgGW5zaNmCCJ65j/zf0RvcFnX7tItRTBI1ZKixlE/PBJSp5D1h4E30
	 o0/l08O6pWmHrM/Z44EAKhRvVfV2UysBmnvv1Es5YFOlLVuR/bYoaBJY5kzCgIHXHdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797923623;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=1znwhWVWqbmDjNqQusarkDR3B35DK2rSOKdQIPh21Oo=;
	b=vhZBZiPWQmwV2vCLLPn1BuUOdrAn2nAw4wafGRfY+SMb2G6bJmDp4QgZhHfcqLnYV+3z
	 rww53I/u9+4iIKQl0bHX1MkMAZOOc1NSTb1Uh1hq9CwZNJW4u1CE48aD1Aw81suFrGgPA
	 ywJZBOAQoCKNQRzjxDe1ANU/Rb96m25KNUmlvpqpHiCmjNwfGYOZ8Ho04RBjqGIce4YeY
	 cbFwYsqWvEyh57XjsVzQfU4t7vFFmhIYVFO3RGsYoMXrvjcEtCi9mFS75YclrCGEafe6E
	 dJ1stQgYU4YvFPztdhnIIjwW9CJ25reBPt0POzViTSk8LET5ZQ7aIF01fuAvSf7z4VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=OhanFeW8;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A1F1606A337
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 07:13:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A1F1606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=OhanFeW8
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so3832125e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 23:13:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797923621; x=1798528421; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1znwhWVWqbmDjNqQusarkDR3B35DK2rSOKdQIPh21Oo=;
        b=OhanFeW8vQ8Hvnc7QGVnmeg5c1G/JQVvJumKVkvr9L9eBoiqXFNY4fjkhsi3JPT2E0
         niWOcFJKJKsyPk1RtJNKg5mEGE7PTa9Qz1ls/+Hv7sxbdPBMenhvlFWhAH82ayKF9KnJ
         iETBnMyk25mt1H3aRFLMVn6FYOl6K1+fAv5wy4UnuXymoOIaKgGou1dnT97ux8aR3JQP
         Q4wQ2N4dqF/0sJ8AwoFn7uxYbn5auYU0FNfwlyefv/B75RKNETeUPYKuJMguDUTFAhC6
         n508B3vDOVwwjPL7AknVD6hGEkVLHlGWch8jDYZMUNy3FqzPcZgk0ff0Olssqr6gGVA9
         Gjag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797923621; x=1798528421;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1znwhWVWqbmDjNqQusarkDR3B35DK2rSOKdQIPh21Oo=;
        b=nZji9bWTwGOMxaF8Zkq4fa/stE0RKFobjJmUKocc6fnNbLNHRg+W8+37YCiB+u2i/w
         w6c9KfXDUbK+HY90bajULRkBg68S3m8NYE0yqTfH8KC1xK7csk9cqugVlqUY6MfyMP6d
         iqW+n+6TuJ8jGuqZAMgl6F81zEMC58F60rxQ3W3UFo8RuDWR6uYjg4EbbWoFhsy3dj6m
         f1+0RVBOTnl0ESVr6a1vUCEJ1uTue8GnU8pAddVRA8JUkxaOFjOENLX6hC7yxu4UH7Ca
         tAUSyxwrNDye4Uzmm9YFY69SWsGFuHrPbxmfppTe4FLvjmTs8LGAq0EDGc5QMR/2AUGv
         4oHA==
X-Forwarded-Encrypted: i=1; AL+hErGk0i+f0hKLVTNfnH2U/DqZjyp6NNnVou61/H3e6EpPSNy6l8KTbdylhGqtc87tyet3dmwsqHjG8jLCDH8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDj+dlrdlwrdoTip89a/OxODNMFvxLd7QmTOhwnQ3w49yBDwY6
	qBn8sn9vQ5auRuWIjenkP5KzsZlZLlWoJcnEvjISuup6HrDnSNQ+uMcW47E0CUnzOvs=
X-Gm-Gg: AZFdTZfzbDX/szK7+aLErNdKJhMkeQdC30pmqG3+Majn1GzdTtpR6qVTMDkgRb6CjJ9
	dAYXOzed27P4n7JoO1hf6BnMfWRd8nNbaisItuoee+B1TBvSQQBtsds53ubOLj3bcyeJ0n5P6Xr
	3J+AoYWYOFZdNWhHwfapWW5GnRRLgARIky6894O87malGX/DwBlf3XjlICoTqLN8gE/d9Eo+7vD
	gsSj2qhiKzvAl/weOeYriuNvCHXGlQqrcIXKNxlZM1GMS9+ejfP1G/o7m7LGzaLgWvWDX32VSlW
	w8OEfs6SVEYR7sp1C4FdCIqPDPzqG24ibAAiuNQ+DQHKlK6eV8omFITaa9e84wLE9HKAnK4KER9
	qGVnL/i49UkWckduBsIuktNGD/+AccCWfos7yUOv+jbgXZ+JtEPN8v7KBZ6r4sLRBIE1UNN/s5T
	kT5q+qakpPOzSj+G8B4bF0mEsmnVD/os91rWTiTXgLAA6EwMqDzof6P+VPfOa+Hh/XM+LAnVwnh
	W3p/u6dk57lDVvF0GdM7S3PaO0ZAICcrn8lxDCDncA+9pIKtO/4uf0F4Kz/ehEoOnZQ6XSyt/sf
	J4PGxcqps7r7L5S/s038pdCNTZl0/s8E/+KMs9q2Y/MVxp+hprlBikW/j7IwsQbDG/gnm3NWyOl
	u/viJHcBwMKZOdluMzagxS/+Umvrh1gbACH8gO/7V5CJl+PKDcXIsBe55WMAAvlfWkw3fBIWenK
	kkt3dXRSk=
X-Received: by 2002:a05:600c:83c4:b0:4bd:cf7e:566e with SMTP id 5b1f17b1804b1-4bdcf8c03e3mr18119705e9.15.1797923621009;
        Mon, 21 Dec 2026 23:13:41 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba3ab9bf0sm3198762a91.2.2026.12.21.23.13.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 23:13:40 -0800 (PST)
Message-ID: <92cc6929-1603-4935-8776-2a241a1a4ef1@clyso.com>
Date: Tue, 22 Dec 2026 08:13:33 +0100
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
Subject: Re: [PATCH v2 00/30] libceph: EC direct reads, pool migration and EC
 pools over zones
To: aainscow@uk.ibm.com, Ilya Dryomov <idryomov@gmail.com>,
 Alex Markuze <amarkuze@redhat.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 Alejandro Pacheco <ale@alepacheco.dev>,
 Daolong Zhang <dlzhangak@isoftstone.com>, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org
References: <20261221-libceph-ec-direct-reads-pool-migration-v2-0-4de0cb4bf3e1@uk.ibm.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261221-libceph-ec-direct-reads-pool-migration-v2-0-4de0cb4bf3e1@uk.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Alex,

Thanks for v2.  I tested this series on top of the ceph-client testing
branch, against a cluster built from ceph main.  12/30 has a problem: a
watch doesn't follow a pool migration any more.  I replied there with
the details and a fix.

The other patches look good to me.  For all of them except 12/30,
please add:

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>


Thanks,
Xiubo
