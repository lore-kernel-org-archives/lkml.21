Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.196
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432658;
	b=wxd9hYGisprgxrpBzVGkgh2l2Ku+yKE7eoC651ceRDK2i/O7P/INOFPlhtWbgkqNdXGv
	 NzIrwJuyZHHs5bHaZSDzxardQ3XirKWOdih2/iydQwEDzVhWn/UFVb/oSeCArXBvm2UXQ
	 YFzWXvZakDlwpR0BpALSnsbmBdVqmn9Y5Q+M5PJDGJ/WJdRlE31Ka1Wdi8eeKL7e60Hz4
	 ijPAHF1/ZbIiZgvpsmb1gbh3JKOSn+P0BPEVDsrfCsL1C7GGBPruDJL1YckCxq5jcvlqP
	 qpSMgyErhBSnaOAiQOLctpFxMX//B+u7rHP9AghdJBjiwkvC+z7mGfP1vrUhTDM8+CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=3bp+w4cgsn7zht+OsV+Mw959Llzxvz+RBAPk7n27YHI=;
	b=zRh5ieH32r0LSZQOjytz4ei1A4aRyVLyVQxY9BwrYPZJhuaJuXRxOkNzybT7k1wwRSbf
	 yaWf5YyCPi0rE7JES42I4RWTg9yBWpttkYXF0/PXqp7m3yB6ysNBstH1XYH3Nf/pgQXoG
	 4juPqzQ8IKr0vm7zDHIkvT4Dbchnu1nfqOOGSzNjwBnZ9Q1GuRgKMTHV6LgJ526dTax+m
	 yobKi/Z3/T3a/aeSjIkWTtqCqpxTfE9k+5+A8xfevxPRhW94OYmmyilk/oG+Vz0WhxcGF
	 j2BFLpVYuEr5iwiObsrSvWquY/K9TLgA/eOJD7xBwLIAREOtBnPQ5asa4WjWWxHBdpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c5n0zTNk;
	arc=none smtp.remote-ip=74.125.230.196
Received: from mail-qk2-f4.google.com (mail-qk2-f4.google.com [74.125.230.196])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5685606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:50:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5685606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c5n0zTNk
Received: by mail-qk2-f4.google.com with SMTP id af79cd13be357-94ca767d7a3so113513785a.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 06:50:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797432656; x=1798037456; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3bp+w4cgsn7zht+OsV+Mw959Llzxvz+RBAPk7n27YHI=;
        b=c5n0zTNkjXBN5R0hSazK3/BA9suUM58twv7eEGJ5sEZBG0XTFXYQtM5J7iKF9XE6Kx
         CKF4BTLyAmm9nWKNja2vNq169XwUdQa+7qEsmD16MaNbklGHp3MP/IJ07aEJrB6zECpr
         S1lp8TiKsMw+e6dcRicMDL8fvS7drKd7nbhkyuwyPJQN1y/WcAr+k0ZktGG88gs9HPj8
         eN7ukiPy5Jc0TvRVzDGaMGOwFSaKCCaZVuYw0d2Tt+Q4ho82Km0dV4eX0zIFJzjFi2KO
         yw5U0sgnEa8IDZnAbsiqG12FNZb4tELpw/trbFXi7YEwrrjUr5s+tGRrHbd0TS1OXP38
         9YNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797432656; x=1798037456;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3bp+w4cgsn7zht+OsV+Mw959Llzxvz+RBAPk7n27YHI=;
        b=1oUpG5pIp5/cqnnchQHngHLBs7c3MiQF6fG0zem2COz05cTf6GqPtWutavngQOrcQy
         FkJOTtX+m0dLY913JswDgfQoyQ01QmAMwRUZu3hmqHqzRE+pIBR1s36NWO8VAi2teKAe
         v5B1kGiqXkKqG32JUlj8M9eOxv/J+A8XdkF2U80xMXAJBy08mPgBkfTzDvJRF4vNtQt0
         aW6hO/4DV5GwJLmEl5n0cZgsKrTikVQehDMxN2UwoeSNhOPUnoQJ9COpI/XfKWiOWPqc
         10uhXaa7rH6PdSsa6RteV8rpzNuE/an4/U81j1MDqwnWQ43UbzoOCXmDroqsNnaylv+5
         pPJg==
X-Forwarded-Encrypted: i=1; AL+hErECW5WpoY2tM1wPk9k/YM++e+kgGMl/bIomhHL+vRt9ta7EeqZZUd6g7Vl6WfGy4rmj4BWMx9AFwHbybks=@vger.kernel.org
X-Gm-Message-State: AB4q+uHcHZhkRkLhKK/mRHKn3biZoyy+9bONDGTzSi8TVsfbDgHnzyOK
	63f3P0yI7g+WbVaMeQRwSSrBqEpigI/ozTlMxbnvNeXdwY+mLQz6fhoU
X-Gm-Gg: AZFdTZfqroF/Mmj3mcnnLUr2cjdJ3EdchFCW6EDM++GCcidVxvXeEl7Q/eAKvSFgPoo
	uBvlZA73g/uKKRl6bVzdbSwXhcY5eOyICVu4UDGIFxIQDYZ4pF45pfBLAp9YLXE/feqysY5IgUI
	lqfmkGewe2mjX30SwLNjqPgHvvRK42Lq2W2yctmTX1eAOtTVEhEqDmiwDukiJyFEQ2J3PPVOENd
	GJ1tsNn73ebPgTUbT+aJJozZA50P/eb2fYLwyz8N9rButQw+XqNz5AhuGgOAW4HJTRXUWPBxOpU
	ZzXaMPkgKhg0OtwcthKcY/w38OnqP2iReUPD49+i5EJBhE4r57rLWJMOqKWU8Vmzx1Dr4SkEmZp
	5cbNiToj7SilaaVY5nq26nwWCxyR7qZxw6N5tyste3Yl/xWfyJbN46Q6vsNusT4qoxfih1O9Yz9
	rn/CwH1G9u6MCZ0zQ6WvtLUibcZNdSbJlRvzUyMSigOfA/FNXEA7wXnY7yAyzb/bNRAt0ABHph+
	V5M9OgxBaBJ8XECQO6TPTdWEJCXZilN8xeimS0pfROH74XT5xJHxNRMMNbtR0yHcnsom4my8HmO
	KFHg/DzlLSWJVS9HbMvfAEDbho7ybLeFuSWAzoszDr5Y/xf5aEv72H5Zsg==
X-Received: by 2002:a05:620a:4550:b0:94c:981a:7431 with SMTP id af79cd13be357-94d807173c1mr376026985a.53.1797432655707;
        Wed, 16 Dec 2026 06:50:55 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d38e0sm20242666d6.15.2026.12.16.06.50.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 06:50:55 -0800 (PST)
Message-ID: <8f57a7ac-ebf4-498b-a06f-96b52689fed7@gmail.com>
Date: Wed, 16 Dec 2026 09:50:54 -0500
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
Subject: Re: [PATCH v9 02/11] nvme-keyring: use user_describe()
To: Hannes Reinecke <hare@kernel.org>, Keith Busch <kbusch@kernel.org>,
 Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
 Sagi Grimberg <sagi@grimberg.me>, Hannes Reinecke <hare@suse.de>,
 Chaitanya Kulkarni <kch@nvidia.com>, Eric Biggers <ebiggers@kernel.org>,
 David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
 keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-hardening@vger.kernel.org
References: <20261216-dhchap-keyring-v4-v9-0-6fa48550137d@kernel.org>
 <20261216-dhchap-keyring-v4-v9-2-6fa48550137d@kernel.org>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <20261216-dhchap-keyring-v4-v9-2-6fa48550137d@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/16/26 07:04, Hannes Reinecke wrote:
> The .describe callbacks are indentical to user_describe(), so use
> the generic function.

Looks good, also with the seq_file.h include removed.

Reviewed-by: Martin Belanger <martin.belanger@dell.com>

