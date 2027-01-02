Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798854901;
	b=VF3dn3VOiY/ft9AQpAJKZTVynFzvgLokQWmdibPuk0iRLrOp3bE2w58HhmQSFt6TU1+L
	 U9vriwAnAnO1vaFiIDweNC+bAwOaOqaJwOZ1lPcRr8qioNo4yPNiqWfGKgN5znR3PxEWz
	 GIJBOB0o8Sbu2URh9XOXDTj+YOcecY1IiZYgJiZwbEwjAxM5v/XFqWYkCDNdjPhNBNicg
	 1HR8vWuTM+11R9TO10zvOc4TjKTIu3w9kICu9R04Ed00j01moiKTCAYGG+kr2T6Xc8TwS
	 bA1MyG6HVyi0p8dFA3Sr/NyEv+7H9tEgldnI25tEjj2Rc37W1DDJBnTpRyqtQvtIRSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798854901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ExR/S6p838tbjByMTbVfpkzXzr8g3g1XcgGua5gdJ8g=;
	b=EPhTzNW+g+CWW9MMoVgLDGBqUoQ7obSwStYDU1F/1UBZUij19gEb9TyrkVt2/V6GIXPJ
	 ngQ4wraQrOiAJ10bqTHfsLPTq+DIdoNJHDiNxQBi+LU5kj0iPbmCVODUp58bJpLClov3Y
	 nMTbwH7y/qcmpBRQRXtpZMMCaSTAzatm7jkmObMzVnA4kUfFkS29aYN035b0xV7+IGcby
	 nCmH3tkcS/dmMRgCR805kIbCwwzaSKF3EP2YHn7YK8q1RLpHIo4xSjPZS6mJ08LwQaRBm
	 EXSbYRfoW83dUWaCSHU9CCxNst/pu6f4aZil7kAw1bIj7C0PhZU4OtxVjOqgYfwbyEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=Er3UofRj;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AF3F606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 01:55:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AF3F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=Er3UofRj
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bf3936422aso36418235e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 17:55:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798854899; x=1799459699; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ExR/S6p838tbjByMTbVfpkzXzr8g3g1XcgGua5gdJ8g=;
        b=Er3UofRj9HL56a1Yj8kamKz5+arv3Ssm7lERdkbloV6c4pC6T2KziOy2QpIMVJvBiu
         ameJHeF/ehEoN3u3DA/hUB0vMfcIjJUXgZR88z/QN+QH0C9IScsIGFq3ef0DQfuaRvh4
         zZgE32M9D0NGZYxF+XXVhvzC8062IWcyEr3ex5XfX9hvsMXQlZhMVLwIu3q3xjdBYD0I
         pcVvkHzSm3BrhD30HLCVfJBhNPkGUlqvNLvebZ7HSb+oL3jCBjSwnOfF4L0r0ggo4H/S
         vr/C8TEGUO4gU4o1mW7SRuFfaMOx4gdydRCcj39XRt0eXlGoc2R+4WJNjBp6Fs0b3qZF
         HLWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798854899; x=1799459699;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ExR/S6p838tbjByMTbVfpkzXzr8g3g1XcgGua5gdJ8g=;
        b=BmF7tfFj2ZklfXoOeFFRo8pftx/+1V+0NxDzaXQ3n99O/8gg1PdHea7SHTbjvwtsaU
         GkDPtuPVRduaXZ+Ud+cM7j67+s1BKYUrRQtobRY90GbqIxHRpXSWywW6A0l8JULzWXZG
         9kFZRNbHrNz5HpR1ucCjsYcEbBtYP+0aeq1dg8cr1KP363jzT4D2X+Y+dMZUUpxnxe6k
         LkUoKs1ijmT+GWLONJZfTlB4zudFHdAA8NFtAGi50GQGifyD9UUL4BNEl9ywkv2hyvcN
         /oO6u1lflwUDHuzSmXF4e2J5fdEoWiabw+4sIs11PLenhiEduKghDUSXIPrSv6LMo4tu
         qZTQ==
X-Forwarded-Encrypted: i=1; AL+hErHK+9XG4hXreReYzF46WGgo7n9JWw2i4f71rXgYGqeS8eDcveykYsCXek3nNy+c0pETMEzCdANdcAaK3Rk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHXkZ5SpYPsyYoOaVhQzY7Ig0T6EOEBVzTGuRfEADKg2vyXH/ue
	S4TYCmjyfOCPR6wTWa+GhF/oPYjj5oV2UzXg/Iliqw15hZCzRXvM4e5BiaZ5MZ8fNCo=
X-Gm-Gg: AZFdTZeyuhJmDs+r2jmJ7jGToQOpeHYO5i6hagqL82UyNqgdzc06qkFRzlKdo44TuAD
	Kuac/DSfvl6zqacmTMojUV1zwbI33yMlivf9rdKboYrIb7Bta/yBnhIiYTojn9zf6u538fl2eEc
	GzyMNeTRU3gssMTqHXGB9zZkxle7coa8xW3BSPNPLFGefKiL0mPLAHv39mZ9LoiaPqU+kOfydLy
	QxmSUvfEcVozStfPmddZ/kTOdW9mle7B+hYZlcUzYEAtyCpE5BNwpHUFJeuJJBKei9bQ1gO8q4c
	sEyp1Z1ddTrLsOGn7X1+OgqIr35YapPO07QVL559TazSEVFcColxEDfXjl2+w4sf+ybAA7h6URj
	9rXEAvdXEopSeWKhFg5MyhD6yXLQqN6dUOZrIsX/kIJJMTmxiQoyiMCWUtVhHjqn85ndbdBubCF
	NeGuUTe34eG2VUgIpPri7K8ypK8I3+wxiv+fSl8BkLpDzsuM8Z5XNgBD1Rjhg4+oDYnjfKmpkpj
	QwhWM0ezm11nTtIwmC35XWpZ8gAz3PaZchTtvkWoC3NlkOxJzeKzekYm+vuCKBgkIpExJkoe3y0
	EcbLxZ65u5IJLuo3+73pkg/55QAar1sIZxq+32T6Up28MNOlmQpkHeFIl9nco1Pq76tgfcEprKT
	xc/9zPw==
X-Received: by 2002:a05:600d:82d1:b0:4bd:bcf1:8f7f with SMTP id 5b1f17b1804b1-4bdcf8d60cbmr542872365e9.19.1798854898951;
        Fri, 01 Jan 2027 17:54:58 -0800 (PST)
Received: from [0.0.0.0] ([2a01:4f8:c0c:e703::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ea99db3sm62153934f8f.45.2027.01.01.17.54.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 01 Jan 2027 17:54:58 -0800 (PST)
Message-ID: <047a0672-cb1e-4a96-80be-e04f2450ccc5@clyso.com>
Date: Sat, 2 Jan 2027 02:54:52 +0100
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
Subject: Re: [PATCH 0/6] libceph: support CRUSH MSR rules
To: aainscow@uk.ibm.com, Ilya Dryomov <idryomov@gmail.com>,
 Alex Markuze <amarkuze@redhat.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Alejandro Pacheco <ale@alepacheco.dev>, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20270101-libceph-crush-msr-v1-0-6ac953081b7b@uk.ibm.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20270101-libceph-crush-msr-v1-0-6ac953081b7b@uk.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On Fri, Jan 01, 2027 at 11:40:24 PM +0000, Alex Ainscow wrote:
 >  - Against main, the mappings differed after the tunables change,
 >    because of a Ceph bug, not in this series: main's monitors send
 >    libceph re-encoded maps, as libceph lacks SERVER_VAMPIRE
[...]
 >    Squid,
 >    Tentacle and Umbrella send libceph the maps as they are.

Hi Alex,

The mapper works well here, but this part is not limited to main.  On an
unmodified Tentacle cluster (20.2.5) a client that connects after the
tunables change gets a full map, and that has no MSR tunables either, as
your tracker 84096 says.  Only a client that was already connected gets
them, from the incremental.

With this whole series, msr_descents 1, one OSD out, and an EC 4+2 pool
on an msr_indep rule created after the change (so no pg_temp), 256 objects
written through krbd with osd_request_timeout=10:

                                     decoded     failed writes
   connected before the change       1 / 100          0
   connected after the change      100 / 100         13

The 13 objects are all in the 3 PGs (of 64) whose acting primary differs
between the full map and the cluster.

libceph can't fix that, but could you correct the cover letter, and the
changelogs of 2/6 and 5/6, which say that a client with CRUSH_MSR gets
the tunables?

I have comments on 3/6 and 5/6 too.

What I tested, on a KASAN and lockdep kernel, 16 OSDs in 4 racks:

- Your mapper against Ceph main's in userspace: about 710,000 mappings on
   random straw2 maps, with weight sets, with out and partly weighted
   devices, and with several EMIT blocks: no difference, apart from the
   43,000 where Ceph's asserts on an empty bucket.
- 6 million mappings of malformed rules and maps under ASAN and UBSAN: no
   report.
- Every PG of 3 EC and 2 replicated pools on MSR rules against osdmaptool
   in 11 states of a Tentacle cluster (OSDs and a rack out, OSDs down,
   reweights, primary affinity, a compat weight set): no difference.
- fio with verify on three krbd images on MSR pools while OSDs and a rack
   went out and in and OSDs were marked down: no error and no report.
- Ceph main: set-require-min-compat-client goes up to umbrella with the
   client connected.
- A kernel without the series is refused once the map has MSR rules.

Thanks,
Xiubo
