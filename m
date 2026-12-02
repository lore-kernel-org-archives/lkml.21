Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796172859;
	b=O4h8yn6ahF5Z+YdzqMiyJYdtn6W5dh2JK8+NF2BpkKDyYP3Yi8Q4Bd8bPFVmWl+JsfoH
	 7WXCZ1nwhLJBZodvhLhw/szZAaAygUKRZLYosTsR0EEzRbLrA6erJi1k4jd2yu26jgg3/
	 1ADjeTkvyI2Q1FuTVOR8Tvoe+pildrMWQIXaDlwIzaFFmtxJvKxrOREAhCNUhOCcNYtBN
	 b43Gko6MBbZXyIfAtAfmDpgGxQwX0kjjwlRil0QHefaR7/RVhYYn1sffIVBa7cizMW345
	 WcmRxFBuky5Q70xQC1A63nYogs6G8Xx0NVf/8afdv+7SFRyoUpZHgzYhNugjBLxYKqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796172859;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:Date:
	 Message-Id:Cc:Subject:From:To:In-Reply-To:References:
	 Content-Transfer-Encoding:MIME-Version;
	bh=brO+52YN2G+TcqZwg+Z4uy2zIKcH20EqDhGKhB0G828=;
	b=m0UXHmPhtVwdnGXOKF70bxUgsr3hC6+IakS15JTvZv0bji/7R60JyymcF9yRXXpAb3R0
	 2TOm+veHv/xQnqLycJUpuBcOJfrged8zgOIA/clnTT/ADS3qFEtJTTNcVdpws8Cp+qy5c
	 vl00CjxUrBdhek5Fv6Z63122OqUds5iadxZzbDD1/lqBbhEqdpcENRQ1/hXwGbl5xkOKS
	 N+QgEXw2T0B9yofDJk1sHbOv391e+DYr7SMpzvuWxqegFlw8diqBHRqd+5f7wbIHu9TQZ
	 VZtAB8Jd2t2pJaP6eqlP5wIhB24QQHQBdU9fiFKL578MkfTmwPHgRv6d+PgBD2kz8ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D23m3T+B;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 696B9606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 00:54:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 696B9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D23m3T+B
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f07a960666so96091495ad.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 16:54:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796172859; x=1796777659; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=brO+52YN2G+TcqZwg+Z4uy2zIKcH20EqDhGKhB0G828=;
        b=D23m3T+BnpS88Ls8QN97hVka1+VtE/TmKzY03AUWHS8BtwFMazW5TXxM1LTSHXwPI+
         baYlG3OzSjpthbTs0dz7B8CFJB+QLie1le6x7x6CG5VZUDb6L+HMwHamkzeb0B73hTb2
         OJfNb0EF8C3yKZpzQ/2ZLbumzMRFnK4UAk2+bqws6PiYbm+uUTcDnGIxnGlCzNExiIsM
         bJ6aIJyNq7r9gd4zbU3rHQY3fmZso6Lr52m3/xarMzupGTJxgRoS+XOfLpLaKxc2Xw16
         9VCpjIxmDJZBmlnfAD1Il6SljEyFPl8y3CA6kjo95LZjW1YZqLQt1/SyAri2r5V2wY36
         0QOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796172859; x=1796777659;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=brO+52YN2G+TcqZwg+Z4uy2zIKcH20EqDhGKhB0G828=;
        b=1jfQv2JZfKtcQKBYROivv6zWdOZswoHE8WcFoGdvwKpWAu/a8Odb+63JsR2twoU24w
         IxCV5+aXDWS3Ig9yb0zrb+5HRwKAH74efSA/0gToDFEDZkX5cdCo5TKi0l2bmkmASri/
         NJUlp+YqVrh/Vb24v/DMaskXf9vjAJUqz31NmCTzaG7gE1qNA4h4cwb9DqWMRPrzbjkT
         G+bs5yVXWWrcBmtX/+rjIs4wRbstbBpp/yibdXrf1ersv6l+o5hPKWlIgFyMgBjFbk/c
         +9mKf/X0POqwgU0dCdse3qMG4O5KadT7/CW/CuErZS1jMo20HdYVoK7tgBZ8/Y84mahx
         IoTQ==
X-Gm-Message-State: APuU4Z9k7EpRqv3WQl8tWIxvdqXL/vgXz8PvfyYBBLemFQed+4NTFDgJ
	tzAvTip0m9MA9UXz8/C6hvYosDqaAjxt1ozeYxFApyme3NztmliuZLnZ
X-Gm-Gg: AZFdTZfTgVFftnkyc0WCXs+z6kOykXX07c7ysgZcS1RzW7kIzzNxZoW4dZlDEm8IJA7
	xcRUguhdw/qksd2Y9fItVgFwVTMQuN5CVITq6mS8/ySeEeowvl7e2m98A1wqfT2o2ee95vupGv6
	Eb2C8Dqw2Ngotykpiele4EREU8VMR962adzR2lOAOE0atepssQ95fGqMnKtghueHCMhYrGxgpHw
	OItfpeiZPTS+HFPrl29els/O0qerDYj7fNoFNwgvp+Ffkcv3eI63bq2FwvV6CBfeqh+3/j6d9Oi
	DfTQxAR9SlDsT7a3RQThpFzv1wh9JoD+NzHOcFhX7zCSTalXAw7zljy0BW6u7gBi5oxB8USjyH4
	I7Xak2iEviZRx2u7E0f/X7HWXqdQf5tG7UA+1s1SzSrBfdxLM2v4wJNVDUOSPGBqyg08sQkbRy+
	nxyWGjw1fyBPXKNaze6qdHchvwAC8WW4lZdRjpQL4q5MZ5I2aqSE82OGeyAnwhVCAWfZjoEB/Yi
	8wNKgT88YGZS+PPIcp4xJ4/Gxp8Czudwr/TqPCQStWdLgUuxmQSfmVYlT4YWdaArbs9g+0gw+vj
	wexu+hI4nrF3FdNYyoVL+at4u7i0AKrh+coR5lTBZmtXRbO6usDrOJoJCdsOpjVz/y9Jivf04Z/
	9/N4W7d1vD6SZotGyo3AcSDhN/X1+hm7rZQ==
X-Received: by 2002:a17:902:c408:b0:2f0:4df4:8985 with SMTP id d9443c01a7336-2f04df48cadmr387735845ad.42.1796172858444;
        Tue, 01 Dec 2026 16:54:18 -0800 (PST)
Received: from localhost ([153.61.198.242])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1542d2db2sm33966585ad.36.2026.12.01.16.54.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 16:54:18 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Wed, 02 Dec 2026 00:54:17 +0000
Message-Id: <DN9U4ZGYM9RU.1E1JG2E31R76O@gmail.com>
Cc: <linux-kernel@vger.kernel.org>, "Andrii Nakryiko" <andrii@kernel.org>,
 "Daniel Borkmann" <daniel@iogearbox.net>, "Martin KaFai Lau"
 <martin.lau@linux.dev>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Song Liu" <song@kernel.org>,
 "Yonghong Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>,
 "John Fastabend" <john.fastabend@gmail.com>, <bpf@vger.kernel.org>
Subject: Re: [PATCH] bpf: ringbuf: add wakeup coalescing
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Michael S. Tsirkin" <mst@redhat.com>
In-Reply-To: <20261201192254-mutt-send-email-mst@kernel.org>
References: <5663e1035f52f0b358710721c1c77e5c73552a2e.1796135892.git.mst@redhat.com> <DN9T701R1EG3.2P5CO3XIJLEQ5@gmail.com> <20261201192254-mutt-send-email-mst@kernel.org>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Tue, Dec 01, 2026 at 04:29 PM Michael S. Tsirkin <mst@redhat.com> wrote:
>> Sounds like your tracing tool is simply inefficient.
>
> Oh yes. Yet I don't have control over it.

Then pls report it to the people who do. It's two lines in their prog.
The kernel shouldn't work around an inefficient tool.

>>   avail = bpf_ringbuf_query(&rb, BPF_RB_AVAIL_DATA);
>>   bpf_ringbuf_submit(rec, avail >= wakeup_data_size ?
>>                           BPF_RB_FORCE_WAKEUP : BPF_RB_NO_WAKEUP);
>
>
> This assumes that every bpf program is tuned for every hardware box it
> runs on. It's not gonnu happen.

The sysctl assumes the same. Its default is 1, which is what we have today.
Somebody has to find that 8 for every box and every workload.
Then that one number applies to every ringbuf on the box.

