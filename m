Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798111746;
	b=lJIy3PpGXzSpStkYQxJawXLCEjSkSaFrtMHXZM7KFjuXPaSVqPPVlbCtiN0H7cVuvEpH
	 JmWTWDq+wUchfPbtNa4ibWgi0cCx2UzaNJ4KXMV/xv91NCOwh/pwdi6RFm98y62ekgnOo
	 PGAB0wBz5ZvzjqiYbnv3gw5SDrT1YIwhxJOxMKiDqOqsqJMhRWdXQ/tgzPQSS033iZjl4
	 7mYpnksRyPQKizs3vKHd+iPTE4SM71w6LIrjdZqkCLoXYXuSBscl0nUrBXscgA029W2M9
	 QVOtff+2Eum1OTf14i/y419IhU777RPvtp23TA5/8wCHOTCgxn2OXr9vDlUwKBWPlrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798111746;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=S06whaBBuHRZt5nW1qZ4+5Zkf+l/Gh7i6fjWDiS3uQE=;
	b=bHUZG3pQflnAzEqrc6ftlTJC0SVY61uhIvomuNr56R/VkpDhcbWc9bmtT8g5kqg0lON/
	 8JoGCaVmAJSo9SU9tzGaLMT6RP2Mx3RJwiIBHXIIsnQuWSA7V/RONbsbDVxk36iaofNBR
	 yfBAV2esE7GdKnB134tzK/K2UdDrHv1h9kPXcgY2bRee1O2ndl5fzXMk2u00RNmDbVVKw
	 AbTAhzrLubw4ucTDn1jalHn9W3NNB2TByTqjf/c3eCO8VYDZjRyUOKXlUxEQtaYIMPKqz
	 LjFG8LNLXmxSzhe/iyWqWERm9VPCj6ZBvscZ/ad0btRm56sFgo7ZFZ5nP8dqFIflUzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qn0b9d2E;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB2CC606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 11:29:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB2CC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qn0b9d2E
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so24226955e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 03:29:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798111744; x=1798716544; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S06whaBBuHRZt5nW1qZ4+5Zkf+l/Gh7i6fjWDiS3uQE=;
        b=qn0b9d2Esl1jVRv7o5h51C/rd4b+jW89JzIMl1BrjzxM4gPBp4TNTYIShgez5LMeyJ
         FurQTeN50fcEgvXoRmG7Gvjsc6ujvBiuHDVZzF0DA8+nI7T/0L7gat11XjUCdN0KHSKK
         Ggi1AncKUMZeD4NV+lZTkhKK0mc3u4XWDiaPmIwXwB29OOtqOdWWgiRJxSVilWQcT1Rd
         JrNvCYjANDCmDZm/eZn6OD4VrINQTQ9w5rjBQ7kEx5FXIkmB+IRY2/eBzgaOpC5hXyT+
         JzZ9a7gx1op0Vx1dvsJnEE6ZFA9lXzpmt5qmUN4B1bZpg2mghoSKvAsTlWOjLo0cCfDl
         PuTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798111744; x=1798716544;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S06whaBBuHRZt5nW1qZ4+5Zkf+l/Gh7i6fjWDiS3uQE=;
        b=0xLprPyK3I1PK4+AHAJ5gGqJoZS3enE2nDSivQ2eSrECX0LanFxywJ13pQJ2rX0eMh
         6iCLMXCwLrUoVHCOwu84U6EY+6XxNhsz6d4iQ1LHE7uCv38nAXNijjpfm+cNnTwqImKf
         6P+U2TY/Hv91j0QWkiB8QwJoIoRPACVHpYa66Dak0rkhtThxPTLMGqDaB4iyT/9DAO2k
         AvlHgc4AVoscFuywJHOhMAcG20TSPrwKje7ZOU5KI6gQP56Qdi08U8MC+0ha2I0pKFKt
         a4yiAx1wcnSNjl37YWFr6o1iWHxP72TtixXhJzerb+pzj3IQTZ/ePmCT8bUEhwurddtm
         saQQ==
X-Forwarded-Encrypted: i=1; AL+hErHk0+/Quv1ydn2bBUFC53xnFL6wy9uMkJFsgTxymERxpPwyZCgDfAcARmMKgnHaANK26ARED2QWkh0R8Bs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDfqHslH+S4aT3PphEA9HkUfFlG0GmtLStbRq5x8QqUoESSUMb
	D+eaQ6/V9z8t07mh5WX8xdw4ZZk2ucJpzZdN5sVHNgg8Zd9soBF4uBXm
X-Gm-Gg: AZFdTZeDJCBtXlUFvNycUhWnaSuj5PMuJl5QF8vShJxjCz+iUq7pWDUMiOsy0krWezJ
	TVcdpIPWOKRdc2MiUaXgWzXcLg/I373s/rFRdl2skxMP6CW/Y6w0vucHXcg9uOFm7vz7TJuRdO0
	9dqxOOpoWJP0YnysV5i2PORgpVdNsQjXVO+Ax6UgVrhDvZtd+w7bc9AwFsusCF5BYZiTC1HKy+j
	aWU9A1hZvGHiOFUPuipS1geWpOGyCGzl0sv8x2HNT6iqri36hA3EWv1FXlfMWhTfMQM5fPRthqM
	v9CWU4kc9igjaJVhHR4u/mgwWEn//47k7OjblJncE+iTTsK8D5uaDlGK1RsD4DcAsHL6TgkpJpu
	banUzhB3wgzMeS/zmF0qotVEqq1Vm+xb9NMETITAKgg0aohL7hidz/xKclblEJSthDytcAoD9a4
	od6iEXD6UfPiMIl1m9l4IO/Ibz4WbztX67fiT6yzCrkiTROdyv4k2mwqjJblZ6W7KqexqWdiLJy
	dxnqkToCZ362xmtsMR+rXDsrTNS3qHkKAejfB97cajHqB8wKBdNkhqOkrU/LYbI365hIMb0uuEA
	y1BA7MXv1KIrVuOY5heofTNm1Hoqe/S9xhbwolk04etONUyfy4/hILpkCl9LhxzVVmC2xJmyKXY
	=
X-Received: by 2002:a05:600c:a46:b0:4bb:8711:fcb9 with SMTP id 5b1f17b1804b1-4bdcf8bff3bmr146224185e9.33.1798111744168;
        Thu, 24 Dec 2026 03:29:04 -0800 (PST)
Received: from [192.168.2.14] (85-70-151-113.rcd.o2.cz. [85.70.151.113])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efbba2373fsm29588170f8f.27.2026.12.24.03.29.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 03:29:03 -0800 (PST)
Message-ID: <a81845a6-a0ab-404e-ba7c-e8c317edfcb8@gmail.com>
Date: Thu, 24 Dec 2026 12:29:02 +0100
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
Subject: Re: [PATCH 0/5] crypto: Remove the obsolete block ciphers
To: Eric Biggers <ebiggers@kernel.org>,
 Laveesh Bansal <laveeshb@laveeshbansal.com>
Cc: Herbert Xu <herbert@gondor.apana.org.au>, linux-crypto@vger.kernel.org,
 Ard Biesheuvel <ardb@kernel.org>, "David S. Miller" <davem@davemloft.net>,
 dm-devel@lists.linux.dev, linux-kernel@vger.kernel.org
References: <cover.1798010647.git.laveeshb@laveeshbansal.com>
 <20261223205249.GH6642@quark>
Content-Language: en-US
From: Milan Broz <gmazyland@gmail.com>
In-Reply-To: <20261223205249.GH6642@quark>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/23/26 9:52 PM, Eric Biggers wrote:

...
>> Laveesh Bansal (5):
>>    crypto: anubis - Remove the Anubis cipher
>>    crypto: khazad - Remove the Khazad cipher
>>    crypto: seed - Remove the SEED cipher
>>    crypto: tea - Remove the TEA, XTEA and XETA ciphers
>>    crypto: Kconfig - Remove CRYPTO_USER_API_ENABLE_OBSOLETE

...

> Anyway, besides those nits this looks good unless the dm-crypt or
> cryptsetup folks have concerns.

For cryptsetup, I think these can be removed.

It would be nice if we kept the possibility of compiling an out-of-tree
cipher module (and I know it is possible today) if anyone needs it for some
special applications (or experiments).
But for mainline, remove it (if there is no other internal kernel user).

Milan

