Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797053264;
	b=4Zpqh+AYg9IhSeXZcVTNWSbKb9U8b6Om1F1oJpSBDTgZtQ8hsOCz6LMRZIQb7FPL3YO2
	 jUdkZNI+MRR3U9F/PVvkUotbaYn8kO+YoQu70YaiFOVfe8fy5V76tND5T2yRsFgC/hdsH
	 ui0Pj1W1v1waMtiEhEHVxVJfZ7mEuuzEzkbM6uueLqNlv5wTfQ2OFLSsnpEI/+CoOrDyy
	 iQxZ4LYZuCkV+RNNvPEYjV/FfG2AFUBra9tcA5ri3sSFwd2dZUU2vF7UNH9gBTQdguDOH
	 CcNxYsobuPvg7P/nhvllwencn79ZVYNdBZPYXLKx5qXRZZLTBndrUm+67Kxs/eAvqfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797053264;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=lAsxX/oaRrVTQAPDuQVJ83SpdVl0/FnbWu1rvWG/O98=;
	b=uF0LSRMbvNM0Z48wCcVSyCb8eViRleAmJP9ktaQNKZ+W2N/l3rfXu4Vt69oiW26XBGQO
	 WSK93U/GNvWkJzRARaD5syiKOVm0/bIfI5knFi2I5IVFWkkUs7Zitf/5TA8Ex3EzP5Gba
	 LaxBxKKn/Ra7g5WIpzMY5slt7YWeQKN6RY/MTrgSTPpOo3xfgzurKJcnqIOoDSheOog4U
	 Uz3RsFwjgAsRsDV+iftKzpqYgY0D2QgCi08OKZ8/pfTBBxklmc9Zqzm05kT8pZnbZOu9R
	 J9ZUevDk/bLrgE6p1ZKz6hDPFriD1vcs8ZmcQ2gjEpZFY6DKPoEYk31vMtHuLuM9fQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bb9oEZCz;
	arc=none smtp.remote-ip=209.85.217.48
Received: from mail-vs1-f48.google.com (mail-vs1-f48.google.com [209.85.217.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30C7A606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 05:27:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30C7A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bb9oEZCz
Received: by mail-vs1-f48.google.com with SMTP id ada2fe7eead31-7d2bf046d7fso979292137.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 21:27:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797053263; x=1797658063; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lAsxX/oaRrVTQAPDuQVJ83SpdVl0/FnbWu1rvWG/O98=;
        b=Bb9oEZCzCeeGW4clIevc/mUBb+0HgnQDzj9t3EwtLqM73vpohP2LJcetCp91n+1BXi
         7hMhXzCy4TKmhW38YzIHGUMmfXRO70HBbe/clHA8Dt7bKD3upay9oNO9NVvJbA2ikwX6
         OLv1N3inJS8bE02c1GUihBfJhjnEuaNuJXR8nrZ2KPzRIbK/kUuEhpqxA+mOZNZrTYpJ
         Kei2V0hGq5rujpsdSZOj82JrpBtOAfofy5zmFXLoVPTEpykDGCxUKjc1xmyBB8mmuPX/
         UcfhG2mZZQcssiKCg0pW1foV9RkKxCsuhMcw0XoeFfLiMze1javIsl0pXI4ThLUlEnIc
         w1tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797053263; x=1797658063;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lAsxX/oaRrVTQAPDuQVJ83SpdVl0/FnbWu1rvWG/O98=;
        b=Uo2iZZeQ/RflqYYaNktdVnd+Kc5++vZ79KLoO5iLwAzPGYUD70AuBkz+znW/3RxoGP
         E7t70yMXtur0Rkhbgo/fPru2E2FFaCIUE+hTzH8NDQH1U2NhbRFOynihUu7dTPN7F9K/
         82nHY+DunIELgYkagYL1S5lUDrTUUcPqW81OFkBbwzbLTZC3cVGEoLoD2t7EU5KyGPIT
         LwIA4SUQUsK6Fb3nkqNxy5L6LcOAiuKXG4S1r6G6aeO+bnEUJJl3TqSeZsYiTUwItR63
         iQOAcJilaen7saSQy9W7bXVwCBY7sbNZ5visi12x2s2Tsb3MEAKg34AKDjBjFxi9n9rB
         O6Lg==
X-Forwarded-Encrypted: i=1; AL+hErE15bp0Xv34jki3qwI9dfuIxZM/0a2ivhi2CrybSmWJjlX3fz8JbgVvEk64MizMG+F0YrDCVCp0fKRvKY4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZcJi8kil5lEmq5/ZO2l4UEJdLRwyX6wVG49HB1HKRPr1on1y/
	hnajWs3LzFRqSbOwDPQFARUs3Hn8ZXdHLBC3qOESAMOmDaIRegeCYPlG
X-Gm-Gg: AZFdTZfSZujGn1XPYnSuO0dBTLDMSWtW6v5xEzZUzSblVUYErQOkbgRrXTBLGB+AChO
	lfmRVfFhhzbR/6JWLgFCWK5m5eHaWpKSwcj5p8Qv9lv2H+MJ1vSKKfbLqPxlFL8DuBHW9N3EevE
	k+qKg2eEvus0MJ9GeCZcBLNOj6iRCoB4wl+w8/1OkqNCLadUGpu5mBoK9mCNDiWGJJBUNDOTMe+
	9c6Ke0+/42v1mgoo0ccxoWsuSp/s7EQ0Q15XKhzmOVuegh87BpaoFG3EfNiVPLQek16eQpaDwLQ
	CEyQg+lwF5j6mmSsRfGU+5ZLmuCq5wp58St8EndChmQVwnFpD5hX8lTokYnhc8XTjIrG54gGCy3
	zHDKjr44CztbcfCR+yE2qop1jemuZlFGMhvMBSZ/Y393iWIkjmyHM9O4fHQvGsZd4rvr7CUnWcc
	WmRaBR/L0KwTTUXvG+SPN3si5D5D6ZAzlEvbsZXQ+H+UtRz/SHrVyLNZ2aoay7kQM5AFXPnjWPJ
	ZjrmT3h8a2JhSx3bf6ujdD96XJwMBJLDTYBdVnQbWamUbYRsPaaKEZxxUR+tjTzOz3uq2zhKzIH
	JkecoINSmKvyn1bJ6CD6AoOwfl+QD5qrMR7w4vVqy/hTxCumzEL/e7gpmsf6c69A4xOw7tU/Q0u
	LXo9BoGgfyhnm9G3jEn4wdsaLImAsRm/+PQ==
X-Received: by 2002:a05:6102:c13:b0:7cc:2712:caf2 with SMTP id ada2fe7eead31-7db8e17bc10mr88975137.23.1797053262967;
        Fri, 11 Dec 2026 21:27:42 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db72d5b1adsm1837449137.4.2026.12.11.21.27.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 21:27:41 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 21:27:39 -0800
Message-Id: <DNII7QHCS1SP.3BDHHU8GJL9WX@gmail.com>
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
Subject: Re: [PATCH bpf-next 0/6] Include all global vars in vmlinux &
 module BTF
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Stephen Brennan" <stephen.s.brennan@oracle.com>, "Andrii Nakryiko"
 <andrii.nakryiko@gmail.com>
In-Reply-To: <875wwz4oxu.fsf@oracle.com>
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com> <DNF282SFLR8W.3LOU8D4BED8TG@gmail.com> <CAEf4BzbXoVVbZXvVNCyiHqqWnJw3xwjgebhJFqvPiraeULXfCw@mail.gmail.com> <DNGP1L603JBO.19Y8XCLIIOWHS@gmail.com> <CAEf4BzYnXyerYtm0E-8wy4k8c2VN-uzd5ErTrbOOPEBfXrC2RQ@mail.gmail.com> <DNI4IKK5OZBN.3V1KTSZM5TESU@gmail.com> <875wwz4oxu.fsf@oracle.com>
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

On Fri, Dec 11, 2026 at 11:06 AM Stephen Brennan <stephen.s.brennan@oracle.com> wrote:
> This was my approach last year. At the time, the concensus[1]
> seemed to be that adding global variables to the core BTF would
> be too large for some consumers, and the extra ".ko" approach was
> brought up to solve that.

> If the concensus has shifted, and we think it belongs in core (with the
> option for embedded use cases, e.g. Openwrt, to disable), then I'm even
> happier with that. (Ccing Tony from that discussion since he had chimed
> in regarding Openwrt).

I'd go with base btf.
keep the kconfig default n. Then nothing changes for Openwrt.
