Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796000769;
	b=b6n8O9Gj5un+SOWM+x4eAzX23PJ8HyZfF/Fdp8h5QGKTnr6r7/E1wmQUaQ+uaR50CM0x
	 MSKHLF7PyH/Q2Yu0SQXv61arsKe8rwaPirN63WwV83ACIfonzZF4zli8ClR7JoeUApTkV
	 uw2k4Zm8VpNrN9DdIzeiPzTPnkHNPieBphKAQ/vgL3HIXjsC/s4s4BXYcFg+oKBgWZhQb
	 cviQjjJd83lH2ynnif0k+S12U8btN4fr4EVk45WRXz9hVq/vjPAcmLrB6A7MuC1T9fAul
	 sjIpMF2S7+AscscaWyKDmSyXKSKsowDNM4llVr3t1NQImmVacD/Yh3y3o5FIcI71rKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796000769;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=WKD0NOGxHFrUf6V5LSPCncSlub2+TKHjbjY8NIXWa+c=;
	b=b0UNYKnUmSwtiQM8RbTUpLe7ubWcw6nZXVUgJqEpfa5Il7yu8LVyw866rv7yiYg70Qqd
	 ZeEOFFO1mmqi3wiJbemDOVcmfuHgZjjYvDUOXuIqxcAF63Ia+5gxJ5b7WyIylg+IzKvyI
	 XeAadQorz872S6mYOvk1WnXFZiEzTQwpj2Zw2Xm6KFaO13bRIs4KTZxOMN5SYXNghret+
	 8OFVnkPa+Qqur35Pjg/V0n6rvGgs0Rlx97DeO4GlvPtE9Jq4GFfsuX8JjfpH0xLD63OQr
	 vn7bDZLYUkZZF74l+XANLgl/g54U1jvZ506wnZJGY6pd16QXZ4X+MyT5WM/HzCA2JEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=IB8lERjT;
	arc=none smtp.remote-ip=95.215.58.47
Received: from mta1.migadu.com (out-47.mta1.migadu.com [95.215.58.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 938F1606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 01:06:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 938F1606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=IB8lERjT
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=v/zCpwdtrNpLnNRxt9cLxCqzlki3uCBi95/Lhs9cv5A=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796000765; v=1; x=1796605565;
 b=IB8lERjTnX6wBl70E0ByCqqx6+3yMSX7AuEmHd/0lyOqoy3yfPW3Ji60bgTGLMM6f6IFyjey
 kYVbOXDAkDo9f5I7nmS3PzDLuCDEGYFQFbB/ZmXioxTyCdr5Dpcw7vqZtihGU66HdlzPe9Quz/s
 sfoZ1QuRWBdMt/RpLgucDPm1C44hNFpXDR961HXsxKEsDiNnKtZuEqfDTorWCT4jRuYOgQV1Bkm
 c/hpEEOdNmLWXKXR2jMTtW/0Z8Pe2S0ZqshAewNAYBd+s4gP7PsB3Nq5G6eCOrTwB7QkznLgikY
 ai+hdgqDcBU4KU6n/7iC/GavZyRK+bSmJb8HRszCFJb/w==
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 9e0c400a6cda3da1;
	Mon, 30 Nov 2026 01:06:04 +0000
X-Mizu-Trace-ID: 9e0c400a6cda3da1
X-Migadu-Flow: FLOW_OUT
Message-ID: <57b455c3-337f-4708-9048-bb53c4171889@chenxiaosong.com>
Date: Mon, 30 Nov 2026 09:05:56 +0800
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
Subject: Re: [PATCH RFC v1] ksmbd: add use_unbound_wq module parameter for the
 ksmbd-io workqueue
To: Stefan Chulski <stefan.chulski@broadcom.com>,
 Huiwen He <hehuiwen@kylinos.cn>
Cc: Namjae Jeon <linkinjeon@kernel.org>,
 Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>,
 linux-cifs@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, Ilya Lifshits <ilya.lifshits@broadcom.com>,
 Gil Benamar <gil.benamar@broadcom.com>,
 Florian Fainelli <florian.fainelli@broadcom.com>,
 bcm-kernel-feedback-list@broadcom.com
References: <20261116074849.475815-1-stefan.chulski@broadcom.com>
 <CAKYAXd9KT=1vLYsnRKxmiM6pLJQNACXuodD8wNQzb8S5apiuRQ@mail.gmail.com>
 <CA+Fu+LPL7xqpV_vjjjehedOFtuuBqgZHZTSqJ+FgweUpYo2uBw@mail.gmail.com>
 <CAKYAXd--x9UajLQwzRUwxRZ7PFW5T02xyHdSAnThAo326p_kxw@mail.gmail.com>
 <CA+Fu+LPnXMd9rMtywkZL77XzLq8n+8AiBW2T8Cau10YnVbofiQ@mail.gmail.com>
 <CAKYAXd-xM=gmpjz7g0+n+ZBA4Vb0Sz2i7B89Cs7XdHUY7U6WdA@mail.gmail.com>
 <1840b905-479a-46e3-97a9-b2f40cd50c29@kylinos.cn>
 <CA+Fu+LNry=dgUdEpULq6vZhnLRdVX39syn4E0Qafia36dHTn8w@mail.gmail.com>
 <CA+Fu+LO0zw-pnZuBUeYg1eKsNqMVzG+e+HkPdVtFr-11QgTnsA@mail.gmail.com>
Content-Language: en-US
From: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
In-Reply-To: <CA+Fu+LO0zw-pnZuBUeYg1eKsNqMVzG+e+HkPdVtFr-11QgTnsA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Please see the email below:

https://lore.kernel.org/linux-cifs/ec609ac9-c250-4e38-a0d1-9f7ff5252436@linux.dev/

On 11/29/26 16:20, Stefan Chulski wrote:
> Hi Huiwen,
> 
> Any update on this?
> 
> Regards, Stefan.

-- 
ChenXiaoSong <chenxiaosong@chenxiaosong.com>
Chinese Homepage: https://chenxiaosong.com
English Homepage: https://chenxiaosong.com/en

