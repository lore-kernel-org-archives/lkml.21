Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445727;
	b=hoZ8Wi7z11guYTExLVU7mdt+KRD18BwxWIz2M0d97a2PBCZo08TWKzKBqnxGgvVvHIp4
	 1DUEq427pagtKL+mpFkIzLSz8Q/S8iCBbqF0A+HHvqOrUxOFjA/boRlAHdcKUd36vBjO3
	 dAr9xrR1crE772gIbm4V/2w4bRhKNkxe/Tkpm5N6qoqxbGf74n4k0XcPd1VvpZWgS+ifX
	 eqSi0sLheGXLE1LvStr0Rf+wZJj9rvwT2VF1neZaT4vovyRx7tMp/9zhoEVDx1jUfMQxx
	 M8vHpDMzDdOE51KcJiROmfLSBNOt6drs54MFoJUifRwYJlOMLCsEkX5I2u+/nSxpDZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445727;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=U5l+w6eFGyMQMnUWwvrXq4uR0zuWZ13wOVA5X9YDiVY=;
	b=NqDbtfRXmmXGhu1QrfH6EjHtRpnFfCngAwbEUne7N5DjXgS9N5A9KmO96FpOTf2j2aE2
	 hARlsQCC84K1nZV7W5eLKUE0t263U1v9bglroTV4IgECTG3QW8Ldl4JWt0cLEWVnfi+tp
	 ZQHGB9m0krLKVdWjL+Cf0G1qFd35Sk7Z9WfX9Om7NDxjuxyuNEp5VAwMgVqMF3jCaRYIL
	 sWCckHI0pZs0+3Ub4JkyIctdeALz1UADBKswU2/neN3PS7r6KUZVdK9OatHH6PBhLcEMJ
	 ITeSJxb//p5ylmqe8EKda79sb4OEaJoEmqkzn/UfqhgkCZXtOqaEMP9ie4KGAIwtYzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RqJ7lmwo;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1F19606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 18:28:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1F19606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RqJ7lmwo
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so2488644c88.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:28:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797445726; x=1798050526; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U5l+w6eFGyMQMnUWwvrXq4uR0zuWZ13wOVA5X9YDiVY=;
        b=RqJ7lmwo5MGwGq79y6vqVA5W42UKhwLHkdB9R8bhN3MeRgxwypTQg42eCswq6zVLIn
         2hVmI4fejqbsblWqKQXWLnV0LPxKAf0HuP5FLCNqC6af0COBzu+p98Tca8larqcIaQpJ
         0lro/nln4S8UzOksYGXHKjhtnHGo44FzzsxfE7LXMkPslSbmmwhxM300DiOdveqvGrB4
         mYFk7zoGmUffdQmrEABxqUULt2IpZFWqcnz1yTLKrm4wuWTikeFIbeugrLhX9G65WA2+
         wV4YvYnF+bch7jJ9rqeddY7Q9EkxMqt83UU7QxR36PiZNYuwwFSywmX/JvKjalHtyAWw
         dlCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797445726; x=1798050526;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U5l+w6eFGyMQMnUWwvrXq4uR0zuWZ13wOVA5X9YDiVY=;
        b=AqbiwYNeHBrFrlyrSWf7Lra1rrjaNtedQdmf0oZUEc/oSTnS8qGW1B02RqcZlJnzzY
         X9fA+QkPLhSUiePqmIrze+ve0JFvJdhkknDpt0C6xOWX1N0ApqvtJZJnzoYVXcXkMfS+
         G+b08YjIFqbEAun21K07FrH9AMjOzbsg+kYWSLdboVMtNhCQanmhkRYp0wNONvdcJBkY
         QxivtiFIVp/ACluo4OUyMTCKoalyKsSl1SjHXrRJ/Dar+5RZj7c1IhPbTrwrI1enImBD
         BZjHQE6qlmP5FseZuDnbkGx5haI0CK1T1+I6FQG31+sdjUP2u+K1899fGioOKzgBb1sm
         SOxA==
X-Forwarded-Encrypted: i=1; AL+hErF0Qs0thvNtVXQ9jMY+XwUyf76v3B455uVz4ZgkrOy8eJ6M1hdPTB/ACpxE2tC9ey+BI+xO5RTijJORIGM=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3AGR9e/amCB93dMkiwK8CdKCSMpCqXksTdpwgrl8XbeeMxx8L
	qWpab0onrPXF/ne3eLp4HcBzTnr6Xym/Uu+77OskKhL3TEamI+32tJ24
X-Gm-Gg: AZFdTZe/c2UWmKmjR3XykLjL5wxh+OnlBw4QTUaYN0MXC0Oh1uTPmMMffbNcuY4+1gC
	3cpPXwX8wgh8pA3CO1sO8kT8pvBiS+tGkPG0So+H6jnb4LTTAHH5HW9I+I8Rlu4qogo4k2eX7KC
	sb+YwlXOVekUHpKikPTbu0o/L8kUKN1UPp/3v8x+u/jZDQbMr9M3938IfguYZdTz1dNQHlxOvPe
	e96NSRxW2ntBx1arwbteZkTsfd1zPiHP/wcZCbi98VQLnx78qpYpNiI8reriD/e+RIyHxlD50lc
	svY6ScSvBN7wIAVtt/tYTl9Y1fEEz+U8D/4cdmmUtPPDgqzQJahw1/KxIW7YZA/OBP3m7UzqmSv
	lejiB8FgF3JLl7+yR3jeVU+4aQSD3Olhmf2TfBGdhsNTFOG4QYmU03gRsgYWc4Lz8VaWM/J+LTn
	FlHoRXN49WIlOABRJbs4YQXZPnSn4Cvu+T1SQTfIttg/m9HOcwvsZIiV/kVS6kwiImcBKUjYNoI
	1Lzbn15A7t4MFdlccA1Y5syf/h5Z8T8VNP4r/DP25pd2gM7IeSxjHifZ9yn+uBhYXdP2J/985uC
	xFuyCAy2MzOz/jTZPct3SG0q3SkDpNTM8/je+BvguGw2NHKYtoypQ/POdXMZBxT4s3n4z72/YqQ
	/fzpGbeVhP8QKC43RfeS+WASiYGk=
X-Received: by 2002:a05:7023:e55:20b0:1bb:4ee3:95d2 with SMTP id a92af1059eb24-1bb4ee39974mr105856c88.21.1797445725569;
        Wed, 16 Dec 2026 10:28:45 -0800 (PST)
Received: from [10.1.10.3] ([181.103.2.51])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b93sm12286152c88.5.2026.12.16.10.28.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 10:28:45 -0800 (PST)
Message-ID: <c21c9a72-0bbb-4957-89c7-68675cd56153@gmail.com>
Date: Wed, 16 Dec 2026 15:28:35 -0300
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
Subject: Re: [PATCH 7.3 0000/1124] 7.3.10-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261216145342.712504757@linuxfoundation.org>
Content-Language: en-US
From: Gabriel Almada <gabriel.lmd@gmail.com>
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Greg,

I booted 7.3.10-rc1 on a Lenovo IdeaPad Slim 3 15Q8X10 (Snapdragon X
X1-26-100, arm64). The build carries one out-of-tree patch that only
adds this laptop to the qcom_scm QSEECOM allowlist. It boots fine and
the hid-over-i2c interrupt storm I had on 7.3.8 is gone.

Sorry for answering patch 1119/1124 earlier instead of this thread.

Tested-by: Gabriel Almada <gabriel.lmd@gmail.com>

Thanks

