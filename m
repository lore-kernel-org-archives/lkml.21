Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797943630;
	b=aGzOsqp7tdlOA/ahS3yAzpF3qBY242g+34cGsHWB9EbJrDOauKE6Wbco/AnElmcly8h7
	 rePZIApjaSe9gQAU6/ahW6M465GFkTApD8WJ1a3HaxjO6ah+HactNU5v3OVWeA1aIEb3+
	 GVvS9WzskANmQ15UPNYwI/UY92yJq0LpSbq3mqcAMjsKDCR+m+VhGwVFJhEYLHh1Kqpam
	 jGJeXKNYN6tKgxKL+bskNllPAXq1d33d8XeaBGnRyDf4+VSGtae+Lo1DXOjr9vGT2qrnE
	 HqXfqHcd/NKGp3ciB0jhZRy/VQ5S6WP//ekXuqSEwkW0SYKRbIpXzhxTaAt5rQqQebg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797943630;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=yIWl0hOq3nCwa+ShozxNXLtSBChYaGq/T8XxTCRakLQ=;
	b=p25mwI6Y/xOrGx+OZE0dhQee7vXkqrqy40AFJvYW3cEF1dz+X4CDLcaoM53LkwVvQkex
	 3bui2+om98Dp1tuMoy/Ap49AITSvhXrKuU8Lv//A/TdJaLhb2b4VNJG1WaIeNgugqHhzw
	 JPKufqgoWrLmcRnG+wdwgs4HmCt5c/hdQkp8FAV8mUA00q4xDg/GIk03YaR0xqAIQWLNK
	 CpX9QfueYu4RZd6heQQ7/UQ5s9RPEPW+yc0WnW5w5bsaHs6OD3CCFzQAiVq0N6WnK8jcX
	 05rpE3nvQuJhp55jhj9TcZWx4fMVDlMahCQh0hFJ6zO5vbj39+Xq3l/PfJvf4llbuuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tFM0nttT;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 024B1606A334
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:47:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 024B1606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tFM0nttT
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c521de65d01so117036066b.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 04:47:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797943628; x=1798548428; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yIWl0hOq3nCwa+ShozxNXLtSBChYaGq/T8XxTCRakLQ=;
        b=tFM0nttT7EYZ/ZiuBm2uXKu3deXzpoXTUqyFm1E9alt3mFHFzWMeL87DVg188c9GZh
         OWeDM0gMRFLy3XH2eJSrvpFqOPrZA8xX4bCHrjwBA3YbMYL6f3uOx0/5kucNXWpUkTiP
         atrQF9m9FC1TZMueGf/rKmbPXU9X4QaWxEdW5g5UMmBiO030SIt4dqctOH9w3+EuVYOi
         IFwVw6LIEB/YQ7a+SnwdQh/vTbYJ7BAP+bhHKE95SV7qlFXet6XwaLNRDoJtD8q6paKV
         5qWSEcUOio1N77g3iSJ4gJGyggGeVoCM4E/Wf2l10VqHMCx9uTQ+ufPykf9xHMxhv6JK
         mCyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797943628; x=1798548428;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yIWl0hOq3nCwa+ShozxNXLtSBChYaGq/T8XxTCRakLQ=;
        b=P7LmIpcH54Zcpbv5VkNRSBLlCbMn/hvPykzhAtC9R87HARF+QW2J6HAMSa8WNUS2of
         mB3eeVbACzbhUFu+jISTM4Bs08nJc/Xg2wtmNJ1UFDB8qjFapihU2CzI6jZ+2bIMFjCr
         y7Ilf1fy3Ea0uuQLwnlJoxWW2EwQrNuTD6Ub4UKfQbhNjyTzU5+80ue+DUaNtgd9YEib
         x+ti4rSmEs7LLEiJlajN6NrtLWJULX2YgGCvNeuJZF5bKuHET/72ZNmjivcFSeMbwONd
         yAYTGo9pSyHKN0QqA/qpaHzn5oS4xzk8S2y2Aqpqs/VaU6yr/OlM50Bj/XHPgiihqfcR
         MFfQ==
X-Forwarded-Encrypted: i=1; AL+hErGS058FZSiISp/hnu/TMud8QQreeHh//FQlByHP8Ljng/0wl1bPwxTqinLjOhQFn86QE5BW+x6uTlqI7xo=@vger.kernel.org
X-Gm-Message-State: AB4q+uELYPwjYh4y+ZjPWJl1u3OqpmIRawbbuRK9wUXCAOMDvUDoOE6K
	/981JCJXju5v65AaAlwKNSxLP4pGVz5OZ/3HcxDr7vFrkcBQr66noylJ
X-Gm-Gg: AZFdTZdbH0hgPI4iaRR/IWgsmOoRWRKgYngs9yvlmdnQqrlwJH9AhBPwYDaTcbX9Wqe
	mO5qNr2nF0J0e4PPtGKaTsWoznf7WXDe7gdGyAFKvlKq/5UruUGUi+BIHqXoS39V5Ah9Vf5g5cU
	Nb5EoG7YpGXUcXu9GYkji6lJmibA8yvXSfATh5MNFJADVRTcgIRsv4S7itr6qOp0U0tORXWNiSk
	rV4J40Dk9uxWvZhuVTdVWJzy5AYguhlP39QuuTnBcRj0tfob546yhqoaMgo/LWs04m6I5hDRg0c
	MNETFE2/OIZDSSTqCdBWRN0lJAp5wU6t00oM9QLwgIDi1VqjC9lksjt0pxBZCmoy9u7CvgB4ohj
	Zwp9KR57Qky7USIMahdPubDoLqMdSO5ybHAcOhEQNvemQJxKY36JH9jg43KZyfKvQIYHAJx/imS
	pKn29axIX8s4qbs4tCG+5+WNEJbUxqnI9Sdwpi1mlGjjfCAqpJBlaPShJOCKY45Mqo1lLsK9OV5
	6QTSiqEbaz7AdZgQwI3RlNAvD2QsmGUOou4/f2wWx+EjKh/aq8Xdh3Y9fds36fjvfq1QLNjeJln
	DUe4s5yVBiDSqCpqFJnACRZUvGa2e9Cvsfa6cXNNquJsMk0znUFdDqNZ2+GOQbq2aEuTxvj+Tdk
	ImDFIBn3B9hCIq1gYhrLZdgF6JeVxsgtfPCpNZhqE4ESr0sDqlMEhXjT7LrC/66YVO5qFDYT+Uf
	VktQQZbAco9CuWW9bcsfSEibYlxEb57aFb5IoV87WfwznwT8iVOSR8M4kaeNOwgq2BF4FHnbg1e
	SFe25z05yu1RA==
X-Received: by 2002:a17:906:5188:10b0:c59:eebb:e70c with SMTP id a640c23a62f3a-c59eebbe8d0mr67125266b.49.1797943628154;
        Tue, 22 Dec 2026 04:47:08 -0800 (PST)
Received: from [192.168.100.100] (87-205-15-91.static.ip.netia.com.pl. [87.205.15.91])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a663265sm242013466b.84.2026.12.22.04.47.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 04:47:07 -0800 (PST)
Message-ID: <33ec8288-729a-4251-aac1-b55d6ebe2b52@gmail.com>
Date: Tue, 22 Dec 2026 13:47:07 +0100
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
Subject: Re: [PATCH v2] usb: gadget: f_mass_storage: use kern_path() and
 file_open_root()
To: Alan Stern <stern@rowland.harvard.edu>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Neill Kapron <nkapron@google.com>, linux-usb@vger.kernel.org,
 Andrzej Pietrasiewicz <andrzej.p@samsung.com>,
 Christian Brauner <brauner@kernel.org>, linux-fsdevel@vger.kernel.org,
 linux-kernel@vger.kernel.org, syzkaller-bugs@googlegroups.com,
 syzbot+da381387152f0dd8bedf@syzkaller.appspotmail.com, syzbot@lists.linux.dev
References: <20261221145516.1166281-2-krystianmkaniewski@gmail.com>
 <b7c77bd2-766c-4535-976b-08fa08af6c1c@rowland.harvard.edu>
Content-Language: en-US
From: Krystian Kaniewski <krystianmkaniewski@gmail.com>
In-Reply-To: <b7c77bd2-766c-4535-976b-08fa08af6c1c@rowland.harvard.edu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/21/26 17:26, Alan Stern wrote:
> Why doesn't the new code also require the sb_writers lock, given that 
> it's doing basically the same thing as the old code?
The extra sb_writers lock comes from looking up the last component of
the path, not from opening the file itself. When filp_open() opens a
file with O_RDWR and the last component is not cached, the slow lookup
calls mnt_want_write(). This is the recursive lock in the report.

kern_path() resolves the path without taking that write lock. Then
file_open_root(&path, "", ...) opens the path returned by kern_path().
The empty name means there is no last component to look up, so the
mnt_want_write() call is skipped.

The same empty-name file_open_root() pattern is already used by the
open_by_handle_at() code in fs/fhandle.c and by namespacefs in
fs/nsfs.c.

The permission checks and the actual file open still happen. Only the
lookup step that caused the recursive sb_writers lock is avoided.

Thanks,
-- 
Krystian Kaniewski
