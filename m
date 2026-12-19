Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797665692;
	b=cM3+ROpucNBDRVNdXVzIDvYxSU5uzgANqr/tRLmYolgMWb+SkXZNSkmPfkV5llLskInh
	 njHeYq5rqD6wZyKuIFz7EF7p6iYLPw1nOqtL2bFU9my2llJCsY+jv7JvIxd8iOqvXXMMZ
	 g7XHJuSXo9TKy1yOPCS69D65t0cMoyJnZFhpETeml2RTLK0yfj1GaPCnqGh4xqgRuYmqh
	 RueWPZqT1MKv4AKkO5ZrHh3t6R6G2uoF4uKY1jg94XJ/44QLrI/R+rgT/wnB0/3S8nCb3
	 /+SADGSaK7zne65ApRXWGP7CepWhsn10834fzmd8gq9wiGL9XjFu4iB56wFa5Y7CKOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797665692;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=TmMWS/J4o/73A7sRhSQlYjAfi7kXMjwoHIPoaL6lXks=;
	b=ts6qmYnB64e1hmjrSRen9XBbtDjoWnAXIZb9AQRdKxxNecjhgcDZHkQGBrMkfTHRKf+S
	 4dI66gtJrHt0w9xjBYllsoaOYNDdfctwZYZrpNqngLJ8Nae9zaIls0uTE1xOm47eOkijI
	 BzALfKZM7zX3SXbnW8hiWZIO6cqq/KkUAfKDTKZG+e/Ns7gqvFl1HB7eLn4oW8Mnh6VP/
	 cSyF6ESYRoEkXUT+uCpctY+qY7yNbL+5ircBIiG+NxrdEUpRN+nt7EYT9PXpa4BaJn2HM
	 sAV4H3Jd0cn21ukqAQFjpnMc21Na1NrVN2BcQSdmuKadCe8k4tyPCgLygzm1EziY8mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=FAzpX0zq;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39C45606A331
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 07:34:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39C45606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=FAzpX0zq
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c566b9e2899so469939766b.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:34:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797665690; x=1798270490; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TmMWS/J4o/73A7sRhSQlYjAfi7kXMjwoHIPoaL6lXks=;
        b=FAzpX0zqnT7H07flEN8dLjgHmTYnGuliHCv6DvM4y5JBizVpyu0WORJy5nAWON6Y//
         eST8ZlhfYFr1Y8NGKHuN6st8dUEn/RQ7bE4lFubgdb1ONtSqyVMXpHvvEHUHUJabjUC+
         b8eAK7wPZAyJBUiXxkAIM7bhNE9L0JcAJ3xWtVkeSBBT6/eV5gsfIlGijO7OyCqUrCUl
         QRvts8IHzxmEWXtAuVyMkJGLCyJKV18oHNZj1oLuV5hDS5PGQgmXZ7WYE4+hJCY1F4R6
         BKMrkKxp5heGHbU14RSB06UpsSOyzE0Dk71RFRnqKZYElwcKRh1Of23JzJLcNppPOtfO
         hkhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797665690; x=1798270490;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TmMWS/J4o/73A7sRhSQlYjAfi7kXMjwoHIPoaL6lXks=;
        b=JSo8cBO4UQQ8DZIcPM46NDx+FmKPV2B7rpQOClYgJIKGullsgUDqXfJOv479IjVZnF
         dDnZrV3y0v6vT1vq4OVIMXK5pcHSdcSqC8Jsj3cj5HRlqt+JqOFbId2jWG+mcstDb0+o
         Ig1rEKLFOFWR7Iw59M2EcXAQr3sRhGTbrwV3gyvMBLN6ojG9W4kpEyK9hZpG09hyIWu0
         U0mM/uwbcpDmBM60YpIvDXG1WdIRU8OBQUX53tq1JZPj4cxRMxl97d47C91bBzmXyV0v
         v1FbaW84yX3J8y8jALwtireYtlXHfTSdWzA1JuOfaFQBNjr0fr6KHLG+to/wfQm8AmEc
         1CaQ==
X-Forwarded-Encrypted: i=1; AL+hErGNL0iyzvXkCwsA3yX8umnEVF0nUDFRZeS26GtcS9ACQDAHvvqWKHcR4qy4xxjLT+aSGyj/xA2v0jJLk+Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVBnKoAyyl6ajVQpKF/C/3TfwY2tmUxbdOMFC2o9wlrdOLrXZX
	QUj5GRv28lQ/QYkfry3buUKQ1qoxDdVDzqSxvUn+lbyK0+ptwHAS/WYlUD5m6Ueg44I=
X-Gm-Gg: AZFdTZe7prr7GAJDgT/NjqS+c8NrCF3forGMDv+VF4wc8puIREUkeKyeMZlEkJlDZt1
	RMOGR8T01vC8xURNqdvRf6EQEKnA3kBEUzSekpbT5Pi9OdmtrPxWuzbtjEeGYJkugEASYOMAnpp
	fENry0+izGH5ly9RhF/JfTg/59RpunQi2+rsgdZrezOXSG7g+SWUTZM3OI1u/TP+tZ4YpmKy41N
	SojLUoL3+x1vZqiW8IZBPP/26ND8edHDuf4FKQwhXo7j24WMEwQfZPRyelNEZHlLGhKXFXQRG4D
	vbup+/TQvOPqvVUG0MZAWM8Q4sT47rn3Iw9AlsliXa+lscCjwnnpztBQqYiHwkggF0XPItJd4q4
	+1TAxg+AGE7/aRnRA/He68iXgYo9fZQJSpUmM3OFw5rOczs246wDArBsluq7oKkB5xohEQnmKKR
	D8P+Tx3HF9FX7JaY8eA2orTnR6l4qu5U4mxRxGW7UevsfyC8cWC4rFvzTd9A1zkWXXJGCF2/LwD
	0Zi5lte/XD7G+5yLnDpS4/0Y/PwWIuV9QW7uiMZv1BfJiqXh4pY2TuZNF/BWuLG+DDFOTb79Tce
	g38hSYo/A5w27LcTYHeF3UCB5m+UlZdvMZD5Xtx2mN0Xkv3yB+I7cStx0r/R5+Av+//XRsQ/nJ3
	VTLJ5PI70J5frjvJJ+Ti299AwSCnFYptGM6Yvz5ffjcs7n6MHUuTMOc89xrLUvhdFeF9GIzPF0w
	h5QhMVtrY=
X-Received: by 2002:a17:907:d26:b0:c55:8f9e:ad15 with SMTP id a640c23a62f3a-c599c70735fmr35655966b.43.1797665690554;
        Fri, 18 Dec 2026 23:34:50 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246287a43sm648277b3a.43.2026.12.18.23.34.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 23:34:49 -0800 (PST)
Message-ID: <9bcc0551-9cb3-445f-b009-abe2f700967e@clyso.com>
Date: Sat, 19 Dec 2026 08:34:45 +0100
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
Subject: Re: [PATCH v4 0/5] libceph: support pg_upmap_primary (the read
 balancer)
To: Alex Markuze <amarkuze@redhat.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Viacheslav Dubeyko
 <slava@dubeyko.com>, ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261214-b4-libceph-upmap-primary-v4-0-a8a00522c8cd@clyso.com>
 <20261218174637.4045100-1-amarkuze@redhat.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261218174637.4045100-1-amarkuze@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Alex,

Thanks, that's right, and I could reproduce it.

 > In 3/5, handle_backoff_unblock() can send a new request that
 > __submit_request() paused because the map is invalid. The unblock
 > walks all requests in the range, not just those held by the backoff,
 > and send_request() clears r_t.paused.

With v4, a krbd image mapped with abort_on_full, its pool over quota,
a real PG backoff (osd_backoff_on_peering, the replica of the PG
stopped under nodown, "ceph pg repeer", a direct read plugged by it),
then an incremental failed at another pool and the full maps failing
too, then a 4 KiB overwrite into the existing object of that PG:

   unblock osd1 id 1 tid 220 write paused 1 contained 1 invalid 1
   send_request tid 220 osd1 write paused 1 invalid 1 e108

The write completed and its data was on the OSD (PrimaryLogPG only
stops a write to a full pool when it adds bytes or objects), while the
map was still invalid.

In v5 the resend loop skips a paused request, as kick_osd_requests()
does; the map that unpauses it resends it.  With that, the same write
stays queued at the unblock, the plugged read is still resent there,
and the write gets ENOSPC once the full map is installed; the object
is unchanged.

The loop sent requests paused for other reasons as well, so this also
covers them.  With "ceph osd pause" before the write, or with the
write plugged first and the pause set after it, v4 sent the paused
read and write at the unblock and they completed while the cluster was
paused; now both wait for "ceph osd unpause".

Linger requests are still resent there as before.  A watch ping
copies the paused flag of its watch, which is set while the pool is
full, and every map scan sets it again, but a ping is only ever held
back by PAUSERD.  Skipping paused pings would have left a ping plugged
by a backoff queued on the OSD until the pool was no longer full.

Thanks,
Xiubo
