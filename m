Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796971977;
	b=Z1LZM4VRln7+xzjjy4IEd5AyfCmMkioZlqMT/4wTEE5jPyIyRgP0YBP9L6pnCu04K/q1
	 YaJzo1m0KCVdBE/DCXa2puRtCgfJuuvUVpxYbLO9lgdlSBNpU7EGkZ4311vIZuDDbLQ9F
	 GESUKfXknuBER1dsawXNlvClCobuCEVNRFdfxgXV5kzS/78QqhRlRHAQ9W3jJ5o4mJlBW
	 QQcDyGypqJQEoZyxm1dolcxV7mqdHqKG5TGeNo2Fx/LKs+7T+n+40YMn5HqSbr+bOElZ7
	 omnaNMoRVsyW4rukRwJqftTp2xIODviVro8mH3Q0f1qiZFguLbL+8Iuun3UqhibzGCw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796971977;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=9Fwrc5bR4RAwtiGYxjMXJr0pyBZlhw6QNKj75LNMp0g=;
	b=Pr3UmXkFr/fO852VfxJOShvUawiohLDtG2JzW2yKepEx7BV/KIudnHc2jgJVraEdk/mx
	 VJnUpYCkXwXa9Agu+Rdof0olk+oM6Fhj02DY4TvmUbnDNPQed9vt2aO9hIixeuhjRM5v/
	 /lal+d2TYBVnspZsLJRJHxln4sJ8VNaXmA+/fyAF8i/B3SCdlrKV+c1f/XWLd8FsA0K8o
	 c2ho9CZe3ze8fdX2zDQbVFeXmVDfGDOBUyAweDT/Xm1kwk0bCj55486FdrLYXMheFcOer
	 TzvX4eovI46O+p+wZq7n6YIcwzDenT6Jd7hc9LUSu6GuPcjjR7pm/ajY4tcTPJqbFXA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=YtWrPFJc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 346C2606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:52:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 346C2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=YtWrPFJc
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b87a92c17eso657674a12.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 22:52:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796971974; cv=none;
        d=google.com; s=arc-20260327;
        b=Wkrwwr87+54XaWQlwrZOmrdntKtFU+x6I3AbE8PKgVWsK+YtXr43qZClmARpj3I1ty
         1+GCoaPbUwGC5DrUDa9GBxoq2HU7LaH+zhmTutZHDtGicLRydwM9aydUE18DlApWRoS9
         SUSBadWLJCrq0Z9b0MewPhl9LVvAkFm5QjNLtON/lt5k0W/E3Np1k9yBKqrIF19weJrp
         rqfKypCtoaDMM1pPD9smkw+T2qq11lSIk3nFAmClfe8MLFGcrEbd07T8c7hrWH5Ta9Jk
         8RjyJZE9CMnVTccSGmKDiJnhzRz/la4kXmyZ3ZsYvh5Ti+doeYsW64TwQ6iD09WctDpg
         eOfw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=9Fwrc5bR4RAwtiGYxjMXJr0pyBZlhw6QNKj75LNMp0g=;
        fh=htbE40AnYLbNgMPL0i61YOFtlss7vBNR4+xo5x5kEws=;
        b=b4yJ7ixvr4r778xivPoJ0bE3/oLwab3NzUdQHtxsJpIsRNuBvDL+2bO2Ocl5KW4HQR
         t0aExUR8djfigZ0GcAWOY1GAu6wZSdVbihzWKUAOXk4jzDuC0ovOoLkNVXIQspM6E+J/
         5kfEwZA9h7wavVaAO6G7fFko8gBfb8KnUsxIOXhoEe+Vf1Iu+0Ax5EpZnrIhb74yjEjP
         9lApLZJBZYQVUs1hjgM69R1bOKLz5WYxrSdLrjSrhBqymQIQVqXMS7uNaXkyKtaYpR6G
         ERs3EPv+TrkdoCkHRjr1oeSnM4iPP31JN5A4lutn1fXulgHfkjmcOjf+o+8i532DUs+D
         OFpg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796971974; x=1797576774; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9Fwrc5bR4RAwtiGYxjMXJr0pyBZlhw6QNKj75LNMp0g=;
        b=YtWrPFJcYmxhWorgyUmGAvxV346fu5fA+/22MJebudpFPJevrRAfT39r0EopSfLdg/
         LI4eMNpT/2Gpl2yN6P9OQJt83ohhMzGIRjGJa1DXjXrf+Qt20cNmjo50TfhrkMDh/cRD
         8nIIMvkrV2yi2DLPKgFMEQVhBBG89w8iirRQFXeK7rdnoYBs/Oas8c7uf0teLxBLwir0
         XuO4rOQVpYMboj+upEDmMfTBRbgeGZRq3QTucm/molaUEa2J18iYSQwRvMLJ10QejNg8
         Z+dmMuvEnkcz6+caBynAifZiPL9lt7Kc/XoDXUdvJ4evy78Bt/Ii/piJ7aoCEKnnb6t4
         l3Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796971974; x=1797576774;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9Fwrc5bR4RAwtiGYxjMXJr0pyBZlhw6QNKj75LNMp0g=;
        b=WcSfYSUFfdjxiXpVNOfD3dvTLk4RE1bsXF7whV7vz7H3/EzEckn5OK7hpl+y9KHieJ
         8LxH6F+zXCkEWcD05mDtAOLzW0WtbN3HfMjKTrjrnrTAFUHcWLV8SIrwzIxGSkkwdQfo
         5G4Y8aWDT2BU5q4RI/ku2W3mVShWgeFa+SjU1YlsBsfiDVYXpMndn/+Zu73Ho+FmXSDe
         UHtA6Y/WcMZD6QqsV3xLhwY/aYH9JVy23OJEwCW8Svxk7ZYxUoMicvsSA5oszihlbYus
         FB0yJXkvrO+IlYWU+dZTbL30Cwths7vjKIzPiBNpSk94TEJh+X3yLMENaFpBAH0+8lBv
         vZmg==
X-Forwarded-Encrypted: i=1; AL+hErHq4dTCbi01rwiu2v57ki050ivS6UqLT9wCnVpz8jYKhDRUcCJZUCB+uiOkgysToDOHoR3lv8rLlYUf3N8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHap2QyEbwshutsJxRXWhMFqO5UnfzRdUPhNFpJosJtuaMJuXMU
	opP6LqUJ6Q6Z28g6FhOc61Z3qkGKRlrmPSoAzA0Xtk+b1kO9mOcoChKJQh42wjrbSlWyxzAp12t
	WNeqMG8dZ19GRVDAKFMo803Dwp+ymw4hnj2B4FisCnA==
X-Gm-Gg: AZFdTZfAPwdIbwrFe+eREWRjVWkf7Frf96RvdUZMwGNXxgPkfndW8kunIn0ow4+QoZJ
	qitA5u79cHhCoLGxnTM+KZ0CGoxoutQYwtbVoyWxFPJOWokX3lBD6kf7wp86rRdkG+eUtDC5Lzm
	Eq/ooL6Jr0zG/odU+Mc1gr0bJD2OPFTPQJrP2dcJViscZf+2zSFa9O8RlJPUOe3gwDXPZX5jM4G
	3OPuEoM1ZrIYgqBCPEPuCz1pIJTIluO2qxBnj4skQmsY1ygAaZVZ3dfrb4Ukiyb5JBjj4XmUxXi
	Pm10fmt+zxVu3l0sK1vbLACFHWLoCx+wNvpo+PnZmrTlTmT8XX5SR/cfZ3xyV1VSHGpujzkg6lp
	R7Qg3P9RL9BH7+QcuuuLMumXGmgwao/LpDA9rze+iuI26Lxp8XyOfVyLEiXngl2KBPSZIo+woL/
	KZ92AHvhTcrXmMhm4FfpTNQkbfGTs=
X-Received: by 2002:a05:6402:1f14:b0:6c0:8c15:2fba with SMTP id
 4fb4d7f45d1cf-6c16bc13cdfmr942822a12.24.1796971974281; Thu, 10 Dec 2026
 22:52:54 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202-ceph-append-excl-v3-0-68fdbef33f32@clyso.com> <20261209135122.2663178-1-amarkuze@redhat.com>
In-Reply-To: <20261209135122.2663178-1-amarkuze@redhat.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Fri, 11 Dec 2026 07:52:42 +0100
X-Gm-Features: Aa3M54ph2RZqx9jCCsmfVpy9ayB4HrQy47WtzMiixt2q7EFFQNVhIYxE5w4dza4
Message-ID: <CAOJNxRLhFz+7KV9r=4iD8BTTmaHAOgP7eh00-E7Nesoqwcd1EQ@mail.gmail.com>
Subject: Re: [PATCH v3 0/3] ceph: serialize O_APPEND writes across clients
To: Alex Markuze <amarkuze@redhat.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, "Anthony D'Atri" <anthony.datri@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Hi Alex,

Thanks, you are right.  Reproduced on a vstart cluster (two kernel
mounts, KASAN + lockdep) and fixed in v4.

> Please order embedded releases that acknowledge Fw behind the matching
> size-bearing flush on the same MDS connection. If that ordering isn't
> established, leave Fw unacknowledged in the request.

With a test hook holding back a flush that carries dirty Fw, an unlink
of a hard link of the file from the same client sent a release with
pAsxXsxFcb, and the MDS finished its excl->xsyn gather on size 4096,
2 ms before the flush with size 8192 arrived.

v4 leaves the caps unacknowledged, for every cap an unsent message
gives up, not only Fw (Fx has no dirty bit, and was acked early the
same way): ceph_encode_inode_release() keeps reporting them until that
message is sent.  With the same hook the release now carries
pAsxLsXsxFsxcrwb and the gather finishes after the flush, on size 8192.
A release that arrives late is masked by the caps the MDS has issued,
so reporting too much is harmless.

Concurrent O_DIRECT appenders on two mounts lost no record with v4.

Thanks,
Xiubo

On Wed, 9 Dec 2026 at 14:51, Alex Markuze <amarkuze@redhat.com> wrote:
>
> Hi Xiubo,
>
> The ticket in patch 2 orders __send_cap(), but not releases embedded in
> MDS requests. ceph_encode_inode_release() copies the whole implemented
> mask even when the request drops an unrelated cap. If __prep_cap() has
> cleared Fw and the size-bearing flush hasn't been queued yet, the
> embedded release can reach the MDS first. The MDS can then grant the
> next writer Fx with the old EOF, and that append can overwrite the
> previous one.
>
> Please order embedded releases that acknowledge Fw behind the matching
> size-bearing flush on the same MDS connection. If that ordering isn't
> established, leave Fw unacknowledged in the request.
>
> Thanks,
> Alex
