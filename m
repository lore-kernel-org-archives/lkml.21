Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491097;
	b=SUz5ERCGqf086BA69yV1bmfBLtug20Q7G34aGRC81KcBBiWGl4MqW/yS6brGdJtudi6J
	 QQdBd/FR8NvK/EiOysgFPQ+n4PWlr/fbyIEnFkmDdoi8AyEjG/JJbBRwP2tON/Qt/vr7B
	 zHrY1MfhTyw9HnYwecXCgv/Htjs2A9mIBTFJD+GBrHHMvJ5VBuX5xPt3HFW6PQCGNQ/fu
	 t91zYRgIrp2BBW951Ht3OBUCGCHZDo2YiqzJPLtLE3j//YOZqRYDJjGuXIusQKMfw233Q
	 wT7VQ5oKiGaDUHYBbcuYW60y7rCzv0+5NSL/2cL26pv+h9EMbbjh3SPVLvrAeJ1Gj9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=l/Hj8+W6kzu5UxDPYxdApQjzOwK9Qafb14739A7NPbY=;
	b=gZ6LhvFrUzFO0cyfOk4LAcChOZ0dErgCvbXQ8KrhDadSImvHhdSJ6pO/bIDkYtkI3B4U
	 DqaBUa42hnfNGCktvTUkrEr+oGtg051OPI4FPwanNcfpp9GyTXVlkt0obTgfrpQUmXD5n
	 kPJyCjfPbGeZHXDVaV6lUlNYCZE5jRQfZ1wHdTOvL4Q9GEbBDVNurYyeQFqtajw4Bdl21
	 AXwXEDAPIn7aD5J566m1/BqlrzkaWCCfs/L9R5YnwME/MD10MlQO9LsXCaQx1eeD8TzIf
	 seQr7SUekwUiJkpJsbb/B/vqNW9Ak0KlZcQcBBiRbWyTICbVvRSBqpUv9ldM2VZXJAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eYodoNMj;
	arc=none smtp.remote-ip=74.125.227.139
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36564606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 17:18:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36564606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eYodoNMj
Received: by mail-pj2-f11.google.com with SMTP id d9443c01a7336-2f138cc0a18so6390905ad.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 09:18:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491097; x=1797095897; darn=vger.kernel.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=l/Hj8+W6kzu5UxDPYxdApQjzOwK9Qafb14739A7NPbY=;
        b=eYodoNMjOWG47shyuTHtpXoex/OB/J4tHCjhHSzyk5B3Unu7B7oWbv4VNY56GwhKRE
         jFfp1dOitYvTgXXQoVcJTyjrw/PXiWvprDOE5WeWdDA5KmOUubWeRolwfwV09Y5ufR8D
         eM7IyNmZAneR8eL0t5q+p3MCbm5aGMdYwiBRnYeYYBPmP92OykB3tepJRpvDLRpq7SPw
         /cweEyqtbOJVy3mscOjXzd+b3qRZaMsMmoTL8+ZESjTJgZTqHqQzDqLDNSG5MeCFZFhk
         MdyEAqiB/SdH4XySzYU9H1e6Xj6TpczSMKC/+DxI7JlfO96O1mirVMIXSeP4YgGLira1
         k5AA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491097; x=1797095897;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l/Hj8+W6kzu5UxDPYxdApQjzOwK9Qafb14739A7NPbY=;
        b=qaOPU61PNBna3RHrW+w5g4SoR5b8r9RKYWeFVHrEP+D8DEDJTppvuq/eAu0fLDVQgy
         V9xne1/vN/TI/ntdZPOCvDqEIiX8cn6PF+gzte7h+SK9cueO4fbZwYqe0JnV0W4wS3FN
         13FQL9dv38DUiumFFR/SiYzCIOH29TjOdutjPK175JwsRBhFp92dikuSm6fFxokqs8N8
         0+l3NHuw3USgNe4pwX09FzCLU8+hjWTu3cRH63Z83gsfcCYJwh/w7ZW5NinrUzwYWIB3
         cqdkjIt/gBra7txk+2teV0UV8GSHguOYQt3dm33agGBGaDkOFHItjD8D0DghLI3qabZq
         TxWQ==
X-Forwarded-Encrypted: i=1; AL+hErGd2cJQiqeNbC9Sb2VxmiqlZrx9QDbNb9AK7VVgBHgYsm9Wl5Cravkwfyf10YVK8rYyWabR4SSVWSW+dCg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHkBGYsrpORtSvWIBJ0rmuZyYykkDw/DCfXs/qBx25K3pUODOqn
	5jozuk/zuuL9shjIX+mY70MynXhI/lxZkveor5BVsrPovN9eEwMp0LlC
X-Gm-Gg: AZFdTZeeVEpquZhSD6isyTPQ6fZ+y71JtY6FOA3w8p+xvPhrr1uLXTCAQ4mK/xw0Jeo
	/AMHurTiBUCW31LnDc9X37ooBoi/Mt6tMKBm9FGWV1FpfwnCAx7AHSBYZ7rw+XUIIhovxbos3sj
	zY2oDUGn9hqhZJgbfLlVxc6E+N0dfxsZEmD0eIkcKtR6pClXVPP+c65AxWSnxUwVwCbJRV0fcAN
	smEXpOXhy0rxR2eBbk+vRcvpMrxGM12vVqOHYDeOhdT9vQO38uA/u3bGoNFF5g6+N9qwIZHfDYo
	hY8Ny93Fe/3XyLbBEgwTfAZLjAFRoKHHGYSm7195J6wpo+ab8t0YB6D9FKB9nb3Rx6DEtGHjTL7
	QUI53ieq7RGqtZQwlF1+sIDicPNBykf0WQQK+kcP9A0lPskNWIgMqISV+rdy5xHmKD7l7lRXXky
	2Mj4vO1ItBcTXAJYz3RC+gr73ijN4P9N54dY5AyxpjkEYA279WhktbU00x3d98vCOLQJ82zezfI
	ykbHWvOSNv8Kxa4pizA0G3QsxbgeB/LgSknTOqL9TLM8m73y2E1jNLOz7XOWgE0cJvUR2Ftv5N1
	5BPzHin9ENAzEulfXK9568LVekxdvLHtSXGwjmCGkWFqplABg6cmSH8QcjflMra0Icb+8t2hA7+
	H/pFUUgErUM92TzhOETEA6hufnQXyyjTrzj3IzIjvKWcD8k1y+vd1gWPOmu+qpw==
X-Received: by 2002:a17:903:22c2:b0:2ef:e864:e102 with SMTP id d9443c01a7336-2f1b9ec75dfmr55512575ad.6.1796491096594;
        Sat, 05 Dec 2026 09:18:16 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78fab9fsm28247945ad.15.2026.12.05.09.18.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:18:16 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 4/4] Docs/mm/damon/design: update for
 DAMON_FILTER_TYPE_ACTIVE
From: Aveline Noir <jm5905938@gmail.com>
Date: Sun, 06 Dec 2026 04:14:38 +1100
Message-Id: <179649087838.104722.13116699003234234587.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Jonathan Corbet <corbet@lwn.net>, damon@lists.linux.dev, 
 Enze Li <lienze@kylinos.cn>, linux-doc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261113051711.89274-5-sj@kernel.org>
References: <20261113051711.89274-1-sj@kernel.org>
 <20261113051711.89274-5-sj@kernel.org>
X-Mailer: b4 0.16.0

Hi SJ,

On Thu, 12 Nov 2026 21:17:10 -0800 SJ Park wrote:

> Update DAMON design document for the newly added LRU-activeness DAMON
> filter type.

LGTM, thanks.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
