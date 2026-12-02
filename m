Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796195575;
	b=LLf0WKUHpZpiwlvZGFeK/YXHNpGFNwrBMkbYr43HOEU1AGV1ndyCefo/KFkAQirhXrDD
	 9lfDk2uej5h9RsVWEzmGWlSI1MDvbKsbEHD2kLQTkSKNjpvDdTo4YEvNEuqsdwMEWbonS
	 oDYMreArp8rlxX6FXOj1aGiINmHWTGVRM9dGRywLNX5ss/m0Wtwl+7/oc7KvuW+VimVnB
	 pUYEoFG9KYUsWdibDZ9McHzxhZ6iMr9lcrSId8YnTBqJJPhwuvI+5baCBZm3RsyJx+5Fo
	 9WHuGBWkJCbeOQSLRTH1mCAU3Firk1MpxJ/4Xc9/NjPLcc1D2KDFCYRD0eMK9eMxUGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796195575;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Autocrypt:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=4LrlHBWmDT41oTK6VbQWqEyJy6CDYEG7W17PZTch+Sg=;
	b=Lj7OW1SbXPxUukxUoXuLe9fZnPX2mOFNnMvyKaTYjTaqcV6zWMDDqrAds+VIZLVt0DhW
	 KOhHDFzgwB6nSVtMnugev9SNHZwKuoMUMFz5YqCqgdqNhN58w1WqFD9iFWYrB4XLmUpYu
	 GlvPAWWRcr9wBCqvsPL76IOqc+lgopQOME06RsPsmWIL+KE+ez1fV3+EtFIxClIJUjy7d
	 AUzLeJlUc/3xdhUyQ4yOjhPbORIrbPxal31DlVhXu3GSyDROEJSX2FG45yT5qc1HmvGV6
	 N2dPMZFdDbdtNWvNMsuyPLIY7jXZ7rWBIi3i0GOxm68hbi5z85EFMza84RkT1MiXu7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OGyc9dFF;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Uw4PxP5P;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58501606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 07:12:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58501606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OGyc9dFF;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Uw4PxP5P
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796195574;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=4LrlHBWmDT41oTK6VbQWqEyJy6CDYEG7W17PZTch+Sg=;
	b=OGyc9dFFjZnK3/ld7Ct0ly0aa4/gM7+TgQUL673UqQ5jxp5Vx5Bz2tO2bRDicWasu24ocY
	bdBQ2PVSWNmu8KHN+2mst9gz/OSM3UAsz5J5awQ9EnPNCiFh/WEbpTKkNnT04JTACQ6Bkx
	IXiCM2GBJ2b8O6weSyxEM+2pgeYYB4g=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-73-6FG3CM4tMD-4LWh83z90Hg-1; Wed, 2 Dec 2026 07:12:51 +0000
X-MC-Unique: 6FG3CM4tMD-4LWh83z90Hg-1
X-Mimecast-MFC-AGG-ID: 6FG3CM4tMD-4LWh83z90Hg_1796195570
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4a1fdde384cso92994015e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 23:12:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796195570; x=1796800370; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4LrlHBWmDT41oTK6VbQWqEyJy6CDYEG7W17PZTch+Sg=;
        b=Uw4PxP5PzSAEmjNa+oH86pCGV/9W4h9624RsMz7xQvZq5wy0BNDp/GIvONGrkNIgaq
         z3wsDBHhPZf5N8Ydonw6na/rGKhv8Rbr5EVLiLpxevuOHWAXy1W67YZCtDhM7aKcW8F0
         VNYbsNND+bl3LbxhxbUcS4PoeyHmgoCSvJzSTpZmoW0TPVXXEQfdLiBPnczFTd/cQfW5
         LKDZ24LKSGW7fTw0hh1HeWo3xuzg3s1tM4W0EgYXjZnAChZXZ9Q7FWgaNz0C5eLcKfio
         FrjVDXQt5huHRhDCwRWyHAGzkL8z+73HDGhlbv3wdDtAJzb8Xd5mnQyV0mCHgbSdfxee
         p4MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796195570; x=1796800370;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4LrlHBWmDT41oTK6VbQWqEyJy6CDYEG7W17PZTch+Sg=;
        b=rGzIm2eY/l7fLVXwcepV9+3XtiPpFpa49bDLQ/pmiztI7xXk3nhYqBwF65vV8Fy/id
         uXcZKKmGLu4NCfnaFGG0gf9QPiJ9+AvqYtz0N2+aoc3I7ev/7UEwx3m+PYB4ZEp4MZMG
         CbaC+Qr+oS5YX93bylGlSSEcVCorI2eW7VGUlKL658BblbtJx5Xt9Or/ICEpUV64NBlH
         sv8sG2QkG4qiw6VPB1Iguwj25IwOPSRwwsMuDEPbHC/KmOVHuPQfzffo3lQ8yUMpLFIZ
         5M8uSWOARaRIoOr5BvfuzcyQ5Nnvgyt02IhSmxHtjBoXqH4fOseneiD6SuGsqw5myHc8
         WYnw==
X-Forwarded-Encrypted: i=1; AL+hErFG//e1nt7SWXsv668OgmSsgzwqMQd1XdKe05O0fPw6F2nN7JwzblrtHx3RqLqaFRawIMeK+Z5qF9KJaUk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/HlTqInfX3vVqYhTUhIUh15irARMs5v1BcF7LhDs1faWKAOmNw
	Sw32NCk+7JTdChO96giK478zD1jzX/md5ErRSLbW4kU5kYFGDi8MKnCiqf2ulaREF3dV80SaQbq
	Iiljgfvox+53G8MgbJIzIxoiFcOuLus37V1hwO9LellSrBqG5WfAF7gS3IlsmGm36KQ==
X-Gm-Gg: AZFdTZcg3MnfBjU30CuMGJYBgqrdZX4ld2b0IzuwKiboFOSJUXvYPgpuFBbUCQ+6Whs
	YOva5HJIimmnD1/Xe54TZTWtglCJ4QgGcitwyZHjdq7Ow/cVw+2cqYw+RTPbBHqRtofz18Gi74m
	5alACY4pkn6jyPDvNd1lp1H00Av+9vYRmpbpMQqWfBW5PKOrKkk78WU7XqpYP066gjvoK/F+lQJ
	GzqKhlZzTyZRP2asjfA4i/zvajVW8FEo21TxSOBC+RSfalUj0Flb9U2jr7ADtaSJC0AnFxfSp/X
	rpy/XkBinl+GEz63c4EWSX7V10Y+RhG6dasCqLYfR7EaKtBrdqdBdNc37WKtkNW9JF9bbaKry9F
	TOmMqCkAEwb9QNtBqeQLY2/fd359TIU1r0pevSGO6P4QpaWBYqkxRxwrpZ7/mg7lZXE7vZwXLrg
	m8eA==
X-Received: by 2002:a05:600c:8b11:b0:4bb:6871:8f21 with SMTP id 5b1f17b1804b1-4bb88822346mr801216365e9.23.1796195569795;
        Tue, 01 Dec 2026 23:12:49 -0800 (PST)
X-Received: by 2002:a05:600c:8b11:b0:4bb:6871:8f21 with SMTP id 5b1f17b1804b1-4bb88822346mr801216085e9.23.1796195569486;
        Tue, 01 Dec 2026 23:12:49 -0800 (PST)
Received: from gmonaco-thinkpadt14gen3.rmtit.csb ([195.174.134.236])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906635c7sm731236725e9.2.2026.12.01.23.12.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:12:48 -0800 (PST)
Message-ID: <e97749565d129d218335531bd7fd928f11c9a774.camel@redhat.com>
Subject: Re: [PATCH v8 04/14] rv: Disarm HA timers on the storage free path
From: Gabriele Monaco <gmonaco@redhat.com>
To: Karl Mehltretter <kmehltretter@gmail.com>
Cc: Wen Yang <wen.yang@linux.dev>, Nam Cao <namcao@linutronix.de>, 
	linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Wed, 02 Dec 2026 08:12:47 +0100
In-Reply-To: <aw9wgJEnSZE9U6eT@gmail.com>
References: <cover.1793900349.git.wen.yang@linux.dev>
	 <0ab3632933008e028855e158b4b978881a2715dc.1793900349.git.wen.yang@linux.dev>
	 <20261130044335.31832-1-kmehltretter@gmail.com>
	 <a2ae62be718eb7401d19a4fd3b70a8e54198ec54.camel@redhat.com>
	 <aw9wgJEnSZE9U6eT@gmail.com>
Autocrypt: addr=gmonaco@redhat.com; prefer-encrypt=mutual;
 keydata=mDMEZuK5YxYJKwYBBAHaRw8BAQdAmJ3dM9Sz6/Hodu33Qrf8QH2bNeNbOikqYtxWFLVm0
 1a0JEdhYnJpZWxlIE1vbmFjbyA8Z21vbmFjb0BrZXJuZWwub3JnPoiZBBMWCgBBFiEEysoR+AuB3R
 Zwp6j270psSVh4TfIFAmjKX2MCGwMFCQWjmoAFCwkIBwICIgIGFQoJCAsCBBYCAwECHgcCF4AACgk
 Q70psSVh4TfIQuAD+JulczTN6l7oJjyroySU55Fbjdvo52xiYYlMjPG7dCTsBAMFI7dSL5zg98I+8
 cXY1J7kyNsY6/dcipqBM4RMaxXsOtCRHYWJyaWVsZSBNb25hY28gPGdtb25hY29AcmVkaGF0LmNvb
 T6InAQTFgoARAIbAwUJBaOagAULCQgHAgIiAgYVCgkICwIEFgIDAQIeBwIXgBYhBMrKEfgLgd0WcK
 eo9u9KbElYeE3yBQJoymCyAhkBAAoJEO9KbElYeE3yjX4BAJ/ETNnlHn8OjZPT77xGmal9kbT1bC1
 7DfrYVISWV2Y1AP9HdAMhWNAvtCtN2S1beYjNybuK6IzWYcFfeOV+OBWRDQ==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45) 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, 2026-12-02 at 02:14 +0100, Karl Mehltretter wrote:
> I was thinking about disable followed by re-enable.
>=20
> Storages already unlinked by da_destroy_storage() are no longer in
> da_monitor_ht, and synchronize_rcu() does not wait for their da_kfree_cb(=
)
> callbacks to run.=20
>=20
> If a timer is still armed on one of those storages, re-enabling clears
> ha_mon_destroying before da_kfree_cb() cancels it, so the old timer can f=
ire
> and report a violation in the new session.
>=20
> I reproduced this with nomiss using rcu_nocbs=3Dall and delays in
> da_destroy_storage() and da_kfree_cb().
>=20
> A timer from before disable fired after re-enable, and rcu_barrier() in
> da_monitor_destroy() stopped it.
>=20
> Your dead flag would have prevented that. But with init-once timers and
> unconditional cancel on free, da_monitor_destroy() still needs rcu_barrie=
r().

Oh I see, thanks for the analysis.

So what you're proposing is to have this patch (4/14) add also an rcu_barri=
er:

da_monitor_destroy() {

+  rcu_barrier();
}

And the next 7/14 not touch the barrier, which is already there, and only
conditionally mempool_exit().

Right?

It might prolong a bit the monitor disable in some configuration but it's b=
etter
safe than sorry, we can go down that path.

Thanks,
Gabriele
