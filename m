Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797397219;
	b=y1LYpmrqhup0IfDstR0Zg4jYBfw7b3jZbNMY7ATioTV1aRXTMLAL+8RAX11qv9Az2/SI
	 j19wbpHs8wDSHfxqwgGy/BfvfMjn4dJQqXwxtB71sbB1JEb2sb3PZ4NJJrzbCTaWQz6Nl
	 4GSSPjOzmnCLZrxEZnCrQeFZ+A4Vew3cYvcAPxMi2vyvDELRkeFXihwgyN9InKePJot4B
	 EXDp9HQo8VuX/kZAFipfH/pXDnOtu86mG2LRHK0MGYE8wVoUgqBrSi148a36kPUGCT0ww
	 Lnw5wexqq/caIu9+YJO5MmSnpsSj+cgF0QkP+tbNb0y/eZXejQcadWUr/uGvtS5h3nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797397219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Subject:From:To:Cc:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=9MhlHHl/ZUflDJhQoLVzQ2KYt9uxN8FXmLgBL3+esCc=;
	b=GhBvn0cFfZ7CgccT8s3i7lZLGUa1YSVtdfksJQVx/e2htqOLYa3FSF5HNiPyNQu1sU/0
	 aQdwKokD1rmp0mW6r7vmwRwJUJBIEXJHb6lK4FLt34s9ar4x5Hil6zMddffn+QjFMoj5x
	 fLaaQPkZywOQpCuvgNH51X57tdvUrRddHzuRw3TsWXhHPz8A7wWDbnwNaT5BbMjeMGYWB
	 kJFk1SYZJB9nO2wVYIglw6KiNUTUDkM69ySad4NfLGNd8+AAPRNzhzhTbvu+a/BO9B0VT
	 3zpuwiws1f6bGshBawJ0/VuoTqPeJRfSFmH7wcY7LDDaFo41SYcR2j/yHjkyTgogFlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hZ2txz7s;
	arc=none smtp.remote-ip=209.85.221.173
Received: from mail-vk1-f173.google.com (mail-vk1-f173.google.com [209.85.221.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D506606A329
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:00:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D506606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hZ2txz7s
Received: by mail-vk1-f173.google.com with SMTP id 71dfb90a1353d-5f04cf66b67so568962e0c.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:00:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797397218; x=1798002018; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9MhlHHl/ZUflDJhQoLVzQ2KYt9uxN8FXmLgBL3+esCc=;
        b=hZ2txz7ssUGDxfNsebWB55qH6uelE3Pr9UTivW6+KVHAcDdluitCVFbr6C4b9OzXns
         ir01wZwajVLgio8hYV8cVXKqDRBIo5fUDd9RekoHjOt7TJSVP0+PoO61KE/FzyKMUdl+
         r9hod+RB1gXhCJVmEivR9FMgce0UJ7Y9gAL/XJuA3wmn8iEBadWYK3YL4+B6DTX+zIct
         Av5KGu7xqmI2vBz9P8oePeuSmG0GxjHKxT7f7uKenJyaMew/R8XkikiN6ge0qK42MVs6
         2Yts77iOnoqUAWLyhJRTgjyulI8RYcvXTSEIgd/xEqPDrgwYfYfMtDFfrmpxoidi/8rh
         9TlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797397218; x=1798002018;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9MhlHHl/ZUflDJhQoLVzQ2KYt9uxN8FXmLgBL3+esCc=;
        b=12neIOH/qX4JODcGigCCXNBBCtgCIvzSwTHirg527uynAKCAGt/N7HvqL/K/onEize
         Pcq1WJAIfi/kANZ+m7Wy/si3KTkj/7HAM/+7rJIl3hPF57xDjCu4pKvZLINgrnYFtmHF
         su9DLVGfI6Oo38uTXlXXB3HcGWL77MOfC3XFCftrfaPkbR/tcbmT5ihcnYZ+330/kQD2
         hT/uKQZyl0pqevtd9AZk51M0QXLaSS5kcTdU8qj7Ki8iZ7lK6ERBOfIqU4RWr9sxUB7c
         EVlgffhDnM4wmHJhM8j15WHczUFpge/flDyVxsHHJGgrmMDUEJS6fIZk8FHO1I6lNsb5
         O77A==
X-Forwarded-Encrypted: i=1; AL+hErGz6Duwvt8P70R0TdgG6xltnJMl6gWjYNktyT2/eiI6+hu+xBrTIQjyBNVStZrTPSxpBhEgmrSzDcylDgk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJYRdM8dsSdV5vLW4ij3p4JCBcynn4Lh8OM0zLyKpltsFg5rFm
	/iOiTtP1KDtxaDqoLiorn0FzcF+F4MTG3lbGdJrxjwjY9AuKPPBU3mx3
X-Gm-Gg: AZFdTZcsYux3zj0Cgp8PH5KCjyuLqNNsA2qvTkmUP2RMZqeBqTnFdRhCV+94B9pYNXQ
	TM363JvP+M2ucAloJOXIUnEsiDdwKmmQG7WDCQYQGSi5Wy4y1Ho/ll+S3B7B3rI2oCb7iAD2T2T
	XYJ8OtjTxm2zgBjR8q4Pi9HvgvzuY9QD6zJOLIFLggPYvoVv5sxMEkxiborT51rj6RnSgp5SIuq
	Wud+3tPaf8BX/ovuI2Go5GFjhoUzUdC5iY80XpA1ncTHDlZEZReB0C19TnlZpkya7jF2hlVyCsJ
	llOnPZRPwvmQKIKaKbYqpEp8uAQDC3FrUwpUuKMMBmFQSpsVCwWDUmB2B7q4/wrGEAMrGj96Scw
	0mxyYicq0DR/7GdFrC2cPC1UnLpvg7TntReoBsJ19arxdGZqdmRuicRne7ngCe2S/BeVdQdhlV0
	JMfRBGjm0b088h7zvzdu3hjYDtR+0XwRkv6DLAIOfbbTf75DYgHBF8XZ1c8brHJUFESwVN/q+NA
	b1a/aoL69vUNQjbCz+Ppun/JuUJhA416KP+EJdrtGmHu0zy1+qN3eHNy//csCMmV/47Z3fgJFsk
	JLOSLMLEG6YFANOKDCuvx55NSj/uTptpGDBlmQh7wexp1mHR4TKORkMzwuHzNb4n85VWMntBDWY
	YrSCBYaGFpmqKOl+CRWB8JwG5USFcjHCJSoaqTfCRGYTqHh1P8pai7P/6
X-Received: by 2002:a05:6122:3113:b0:5f0:3ce7:832d with SMTP id 71dfb90a1353d-5f1adcef952mr361969e0c.22.1797397217841;
        Tue, 15 Dec 2026 21:00:17 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1ab0e5c5dsm519517e0c.6.2026.12.15.21.00.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:00:16 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 20:59:15 -0800
Message-Id: <DNLW468JDIFA.1WY25HFR76SKA@gmail.com>
Subject: Re: [PATCH bpf-next 0/6] Include all global vars in vmlinux &
 module BTF
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Stephen Brennan" <stephen.s.brennan@oracle.com>, "Andrii Nakryiko"
 <andrii.nakryiko@gmail.com>
Cc: <bpf@vger.kernel.org>, <linux-arch@vger.kernel.org>,
 <linux-debuggers@vger.kernel.org>, <linux-doc@vger.kernel.org>,
 <linux-kbuild@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>, <linux-modules@vger.kernel.org>, "Aaron
 Tomlin" <atomlin@atomlin.com>, "Andrew Morton" <akpm@linux-foundation.org>,
 "Andrii Nakryiko" <andrii@kernel.org>, "Arnd Bergmann" <arnd@arndb.de>,
 "Daniel Borkmann" <daniel@iogearbox.net>, "Daniel Gomez"
 <da.gomez@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Jonathan
 Corbet" <corbet@lwn.net>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>,
 "Luis Chamberlain" <mcgrof@kernel.org>, "Martin KaFai Lau"
 <martin.lau@linux.dev>, "Nathan Chancellor" <nathan@kernel.org>, "Nicolas
 Schier" <nsc@kernel.org>, "Petr Pavlu" <petr.pavlu@suse.com>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Sami Tolvanen" <samitolvanen@google.com>,
 "Shuah Khan" <shuah@kernel.org>, "Shuah Khan" <skhan@linuxfoundation.org>,
 "Song Liu" <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>,
 "Tony Ambardar" <tony.ambardar@gmail.com>
In-Reply-To: <8733ry3tz5.fsf@oracle.com>
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com> <DNF282SFLR8W.3LOU8D4BED8TG@gmail.com> <CAEf4BzbXoVVbZXvVNCyiHqqWnJw3xwjgebhJFqvPiraeULXfCw@mail.gmail.com> <DNGP1L603JBO.19Y8XCLIIOWHS@gmail.com> <CAEf4BzYnXyerYtm0E-8wy4k8c2VN-uzd5ErTrbOOPEBfXrC2RQ@mail.gmail.com> <DNI4IKK5OZBN.3V1KTSZM5TESU@gmail.com> <875wwz4oxu.fsf@oracle.com> <DNII7QHCS1SP.3BDHHU8GJL9WX@gmail.com> <8733ry3tz5.fsf@oracle.com>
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

On Tue, Dec 15, 2026 at 05:16 PM Stephen Brennan <stephen.s.brennan@oracle.com> wrote:
> That sounds good to me. To sum up what I'll do for v2:
> - Put globals into main BTF, with a boolean Kconfig default n.
> - Drop DATASEC from the main BTF.

All makes sense to me.
Just double checking that you're not removing
.data..percpu DATASEC.
Only dropping your new DATASEC.

Send it to the list asap. The merge window is days away.
