Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797722251;
	b=PhnOGEYFOtnuEmSHmu201BI7DnF3ZmMOeHeB3qQPDOyCzUUfshy0Kb9rhJbarC+sbpZ9
	 j7vPvEF6i6BM1iEnGn5Z+rsiRbr7cYu6lYgdC2gH//PPnYglw6N+WpP3rqOEvOzkWSGdJ
	 lHR1hul33fOhGu7YWGTiWThzQdoQSZaf9vL+6kOI3/9YV9dxV5EmOUNmrJVoqVXt20ksY
	 69BccguPUTYFoJPfLg1Wr8FI9LV8RwHd6jmbXOGFmffmarJW72MCuiJyNvAxRGM5dKKUf
	 15cW0LE2gIYmzgG1U1+AkqJJRnlw3CnvGc0RHJLPMcUGzqeJA5IpEQI9VZhH4tnh7eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797722251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=Kox0rXpukxl34Lyc8MAPByTz8cpj3LzP86HHi3UpYD0=;
	b=l9e7fOAeN9pzpT25dG1YuaegOBHnWpKE6utemC4SgO9KRMa6vzZv4Hmb2BJKUeGmZSdO
	 dxgwdYEv6FkQnl7S4tToMenfvYnvv6ubxqGM2Ym85qASWgD4azSHZ/MDjeMMtERQioRI6
	 Dldi9/m2vrTi/23VmMAmBhrSDTZvglQKpqllE4P8vjHxgarnmm7M9m6O2NzajuTOjY9AB
	 g2er46P6QoDhQKL01etMW6muipMmdC/0QLisYY1ZO8grM5Cp20M9bTx/WY9vg55WSzi+r
	 mI+uG7MTqcs8qM+wyhOmi80vujjw/oxfobrYEGT/YoCBkU9LbqBomzuScsY9Nwes2jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=bkCdK4CZ;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4EB0606A682
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 23:17:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4EB0606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=bkCdK4CZ
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so31364485e9.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 15:17:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797722247; x=1798327047; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Kox0rXpukxl34Lyc8MAPByTz8cpj3LzP86HHi3UpYD0=;
        b=bkCdK4CZ2C48TbHgXd90Df9f+Qgof6138MKKFbYFGxeWPXBODkyTjFI/vj5135B5K7
         plEo+VheOwAwNlU2Pkivm60cJGs96AFZM8lKKW2Mx/nBxVjg4cAW0hEPKuTvfopk6Obi
         0sNm0P+ywbmS1RprZ2AiHG8uh2ZUgNQ2b2F84=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797722247; x=1798327047;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Kox0rXpukxl34Lyc8MAPByTz8cpj3LzP86HHi3UpYD0=;
        b=P0wtcI7TfpLmskF68iumfgo/uyOFhBu1S0MLlp0/3xiR0S8k2NitZtEZZ0lLr41GBB
         7FgtYbJxQk280Nqii4LTCEtgsvCyfixRcdpHmBX7CMeUQhDT//AsMqQhrE7R/A/NfktF
         UGtMaTou37he4VyOlSmfT4Xo3AUa9AP7AIpzTy3mqxoNgolu6k1pmWcfH42MNehfQRkP
         VG61R1OJL6ad1LbEmiSM3BEJVsJ3rvE7kL0QRQ7JFZIU357Dqn4hUgt98QWp7fv9w7Oh
         bdxO8UUBPXd48m3QRDO7FLRG5JG8ZaMwsZ8kVnPlK9SAnmJAQL34P2bfs2sZMCo7Rxv7
         9OUA==
X-Forwarded-Encrypted: i=1; AL+hErF7+trIhrffRwShQb0oAL+gY2BhNoKuPue6WYSPqQvdVcI+ewnPYdgZNIOFUBpfdhX/IVYApe0mlju+ooM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHd4qGYRGSU0iL+mMlrlLh7M1vasTz7jXihCYqn/EhgkIbDtcjz
	qhqkfUUPiuz4vtHFFhwGr3K1olqoF9yjILmA/r+Hi75RobjSp1XwVo/XzPfPfwDoxVc=
X-Gm-Gg: AZFdTZdaJ1ADKqsBq7yjErYXXivxEZYfe8XZdB5TyvmOhlUmRCmSbL384e8zqte3h5K
	9XrhV3viUkktnO9oKvBbCGtDhXIRnIIMOyVaW313OQEpTV7xw13xdxtFQL0f6CaJg6pAn5Qgcll
	2zTzL+udU3qIOV7ia+s031Um0zoiaZai3yvw5my5GhpKYzwTHzY6++IABsvY5a+lC4Beu9Y8mwh
	MmVG8h7omJE1pN9sshpFmguIk6mqu0k7XEND7K0FfFXPvYhVMPA+R0wVi+aO0RyYwgTy3qKwxUc
	Derjk35NvrweXZocElhwTL55AHf5hzqFBbb+g0pacI3H27vxn8TlpvolHqN6YVkypdZLk+YJnP3
	qgcW80vAbqvrLNSuB8M6iOJrMvXao2Cz4YGYhKiMFyOFRUxfaEaBu2rDhV9ZDrsE20tfs+HI1xw
	8Li6Kj/EkwiDIvfAAJr5AszovzQI7hQGV7kH0XPXPuU6OvbiNZNJurbFpzNmkuI1IQ6wb+zmjmP
	esXLvVhssr60wQVtrp5yZZnQD4eXBiZIgCskm+RtVxFhpUnEs3UHPipUVhRjECLDvWJPojXo3pu
	6wIxQAIIhCq4BeWAoh0yTALqZoFXh+pF2SIDakizAvSmHCi8HhBeOFD/M+AUlfLtnGWFmiQzseg
	2VXxXr3h2i2pLtdxutPRfwdmT+hUSGS7ICGpE00oCoTfN5JkM6fLFLSnRNXszNDcR1jmYAMMCSN
	T/0DG4QxOMJOMF4Kz1uIgLS+8if7PNQhWoRKSfjFN2duWR9ci/XCgfWK9eLI8VeDUqt50IaFlEB
	FU3Mfptql5J175FrLnrfSLlsqAwOyauDsT2
X-Received: by 2002:a05:600c:3b95:b0:4bc:155d:bf55 with SMTP id 5b1f17b1804b1-4bdb28d2bd5mr46763225e9.26.1797722246515;
        Sat, 19 Dec 2026 15:17:26 -0800 (PST)
Received: from localhost (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef44748f1dsm4631665f8f.21.2026.12.19.15.17.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 15:17:25 -0800 (PST)
Date: Sat, 19 Dec 2026 23:17:21 +0000
From: Chris Down <chris@chrisdown.name>
To: Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 "David Hildenbrand (Arm)" <david@kernel.org>,
 "Liam R. Howlett (Google)" <liam@infradead.org>,
 "Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, Paul Moore <paul@paul-moore.com>,
 audit@vger.kernel.org, Kees Cook <kees@kernel.org>,
 Chris Mason <mason@kernel.org>, Willy Tarreau <w@1wt.eu>,
 "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, kernel-team@meta.com
Subject: Re: [PATCH] mm: unify get_cmdline() and /proc/pid/cmdline
In-Reply-To: <CALKnwvE_aZmP0jv60aLU1nU55CWOpM82Z5rftnre3vyV3ro6LQ@mail.gmail.com>
References: <CALKnwvE_aZmP0jv60aLU1nU55CWOpM82Z5rftnre3vyV3ro6LQ@mail.gmail.com>
Message-ID: <aycQgWsj1dBVaqoo@chrisdown.name>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Please ignore this one. I've just moved to gmi [0] as my send agent in Mutt
and it seems that it for whatever reason ends up inserting random line
breaks into the patch for no reason whatsoever... great!

I'm going back to SMTP for now and will resend.

Sorry for the noise.

[0]: https://github.com/gauteh/lieer
