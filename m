Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432304;
	b=T2sef8i3QJWWIe0vmsOOG8/iDKDi3thEqYxZhagIxN6gn+1UrFCmSpuiExbpLqJZRK98
	 /atRchP4KIqFyHCqu2MQFVRP1idjrg4aTzdzl8ldHfukt/NOwY4wWsed1hoFiGY5d363W
	 i/7bIaafvuBYGGNxSF9d/nOJWNekmm7UXB29TaEYtKt5psKyWNPw3ufEaugr0e2DmF0WP
	 0IMiZAzVUoUk77pNaNusz5Qm2xjiJiFUyPM1fRwkc87s2Q7k2uzuarWweYLnjhWUKlznf
	 Y46G+XeIQW1o8lY0Q3SwLHypcSSIw5pyhwA8xd+riaKqiHOlpv5+H7uRiugCQldwBcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432304;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=F63kTBaUmvXA4fbEHvdkjshbASS25zMbmAGKBSv/6n4=;
	b=rTYsCMEPwNzGfyBTmluKPDKJzKYU0mLmjUL6Ja7k10LB96qaDOddxrO2u+mq/na6taRT
	 XK3koltYViZ49rZUIg8OSvgfCGwk8cZEyUJQyK7t5GVtnpUVAVtzLdUXhBEkbe7XQozX/
	 aDJiIzV9wu2fr+OslHpc1wiVqbJ931tEMSoHPK6jT2HdAf34wXlXb1n3WNgb6IBQBA4qe
	 gmBN0IMwbq+ZY2vkgpHKkACg/Iar0sgWL/gdbhC2mDB8qTgXEEj59ioRZKv9eZ0xxunea
	 TBKbYB9VWAe099Aoc+volc47eUAI42zryrKaxcZo38wGEHAeSwb2wMBrVa9jgHx45xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZAVp6iR8;
	arc=none smtp.remote-ip=74.125.230.201
Received: from mail-qk2-f9.google.com (mail-qk2-f9.google.com [74.125.230.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E69D606A336
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:45:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E69D606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZAVp6iR8
Received: by mail-qk2-f9.google.com with SMTP id af79cd13be357-930f7b1eb68so182793485a.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 06:45:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797432303; x=1798037103; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F63kTBaUmvXA4fbEHvdkjshbASS25zMbmAGKBSv/6n4=;
        b=ZAVp6iR8PZIgZaQ2tQFLG0wDBrrke+fnM8BrjnHl1aEqE6cXR3R3eZHuShiMit5vH3
         Kc6hD9yP36K947QHuWYDTsMtFGZZwGgpdxmiWJ7ecXyvIz1by+hpEcAZFQlIxAv9rlyg
         3i0mw0lzra0sDrAdNRGCu+qlf58W8t3uIq6M05c04HYhXhXCvEY+yBXBLqSCjSdZ0y76
         rEOr3j8ys+dF1PnyPSLMe1ujhocCbFRdSUlXIa2D4e5J6u8S2PEQMgvgNE+7vD1W89vE
         WZo/QDWMcyY0x50+AK5VA8bjCwZdjsPKpUhbgttsVClSNGys+faKwFmaf6Pg8weEUON2
         prHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797432303; x=1798037103;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F63kTBaUmvXA4fbEHvdkjshbASS25zMbmAGKBSv/6n4=;
        b=BM0ods+4ubbTWcFuiW6Yvn0W3ESuZ670g9yyPVU40uUytusY+KfSQqtdkopOVuEig4
         hARKzPh0wnur+7KbFfWMXJFPpNdSs5aJO4rJV/oLrTHvzJLxJZbdlED97aYkppXeme63
         FgkAmDaBOR0K0saVfaim/75/YWOSWcPqc3A6ohYcngDeWl09R17OhnEY3Xn1JWbJ2f84
         LlMxtv1GGSccTuXHVcxhkA0mKqyID87lMWUTTxuuWXL5NdLc3w2EBEtjHP5/u6t9r4U5
         +2Ci8LNPa5inwItN573JdTwEdi5lO4TP8fNmEZNEKcM5XEVkpwabl4cCG992XBCwyEju
         t65Q==
X-Forwarded-Encrypted: i=1; AL+hErHpw6Tx39spRay3TGkSGB72CyI2/HWkGq03piKIfjuVwIhIlRTzaBf2yxiJ8Ji9bJigC4M6QNUyJJHj1xM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEs4jt7FbXcMeRUxJEiVVDBZBf3WcvEH077tUm4tHO1EkJqiPBh
	B+w+ZaE6V/4Ceo6WdChOTLaH7FJNRXWlgJd2ATGPjyBjmBmLDN/SlCUo
X-Gm-Gg: AZFdTZdqSHflIbTxQL5TrpEEoxkq5UPj9CTqxvH019DhvoZgX0VFLOF5TzNfBpZWb9X
	1qedohfUZVSWXwKpk0JvaXSFtF6QCddgFwbfi+Dn+5EoMM0BKW0ndVD287568zLF74OQTZ3HnGI
	vXz9ufuM4Qu4MgsiSlfRx28HLh5OgI9X0Hqu9rbawDDcTcULEpCvGnRd58jMBLk+xtOIt6Tj6zd
	N7KDwET5GTVYSYAH1TChNfo3DrAi3ublJAXbCT7UJW9wKmRY5GxLxdnrLjv+FWph7Z35/NHcm66
	FNd5+/3ArgGcSDEpS4ueBK3cm4bKNeOEu7ej61KXfhFV6tr3XmnB+ZVSb0R5bevN3jizj/GLESb
	9x8k92uKfMoR7W58/RMCuT9omxEk1sny6GW2KWPtMTfFzAiUxRxowUV+oVDtBKtr1pUTiC7bqvs
	O/7o9GExcZ6J8bHHUZLVLqiVJM522MZUbOcqNeOuQADrRSBc1rP+3+sEKMnPEuQJAHaOYPDXENe
	qbZf7PbdtUdtHAxN3oB1xvDevkgHUnTsi8aS2OEH45q3kIxyscMibBzPaucWZB5QT21YOOaHkgL
	RC8x7uNIp+FJDDKkhYVvXQM708rv5GjKidZ3uo/k9KuS4BP1Sr8EcXWPkQ==
X-Received: by 2002:a05:620a:294c:b0:94c:9a22:732b with SMTP id af79cd13be357-94d80ee6908mr390725485a.65.1797432302762;
        Wed, 16 Dec 2026 06:45:02 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3aa7f91dsm193442185a.2.2026.12.16.06.45.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 06:45:02 -0800 (PST)
Message-ID: <68e91edf-4b52-43f0-830f-75f6fc30785b@gmail.com>
Date: Wed, 16 Dec 2026 09:45:00 -0500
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
Subject: Re: [PATCH v9 00/11] nvme-auth: switch to use the kernel keyring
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
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <20261216-dhchap-keyring-v4-v9-0-6fa48550137d@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/16/26 07:04, Hannes Reinecke wrote:
> Once pre-populated keys are used the keys themselves
> cannot be exchanged; if a key rotation is requested the keys themselves
> need to be updated via 'keyctl update', and the key serial needs to
> be written into the 'kxchap_host_key' or 'kxchap_ctrl_key' sysfs attribute
> to start re-authentication.

Hi Hannes,

I tested v9 with nvme-keysd, on a kernel with KASAN and lockdep. I
added the kxchap options to NVMF_ALLOWED_OPTS, otherwise the connect
is refused. I also applied local fixes for two other issues Sashiko
found: the uninitialized 'ret' in nvme_tls_psk_validate_key() and the
missing NULL check for ctrl->opts in nvme_auth_clear_key(). My tests
do not exercise these two.

With these, the host side does what we need:

- connect with kxchap_host_key and kxchap_ctrl_key
- nvme-keysd updates the key, and the serial stays the same
- the next controller reset or reconnect uses the new secret, without
  a write to sysfs
- writing the serial to kxchap_host_key re-authenticates at once

Please keep this in v10. The text above and the ABI entry read as if
the sysfs write is required to rotate a key. Could you say there that
the write is only needed to re-authenticate immediately, and that a
reset or reconnect always uses the current key contents?

> For the target side the configuration interface stays the same, only the
> 'dhchap_key' and 'dhchap_ctrl_key' configfs attributes now accept a
> key serial, too.

One more point for the documentation: the lookup needs search
permission on the key. With the default permissions, only a process
that possesses the key has it. Writing a serial to the nvmet
dhchap_key attribute from a root shell fails with EACCES, until
.nvme is linked to the session keyring ("keyctl link %:.nvme @s").

I tested DH-HMAC-CHAP over fabrics only, not the TLS changes or PCIe.
I will test v10 and send my Tested-by for the patches I cover.

Best regards,
Martin
