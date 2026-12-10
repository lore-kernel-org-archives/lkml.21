Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796931240;
	b=2bkmORz+asXRxWjEp+5M/wiPEKVxvcrnrxib1ovXGhtbIpq+yO1yb97RsIYHXHot5GGw
	 qHZnCDiq5/BeDB5am8mB+VZ6a+hZgZNAldZiSVLt1edRWjPrRNkDlfqGdxh4DU3krg59e
	 HA8lpOURgId0x12olOmMIEMaM0Jo+UXpKspr15WCOTh6JGx6lH6dvAlWD8CFCzSAse0qC
	 d8NgGrxqtqqr3b0I+mDxDn2cG8L4FxltuSs5V2Lk8ZIGa5EKirQ+GDDcAYUUGNqHk1fU6
	 43cy4x5rgwuaf3Rg5UOzbLmTgI8nJ7M+qRy4ap/OsIz55mEYy+oQoGuAlsTQK273zdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796931240;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ER7m991u7ux6UDE0ZCqKDOXhZPNb5KuWo/wBG8kdKAY=;
	b=sA9bD6zL3PO0oUQADxBQw3P4kkilFtxpaLqWTuhjT0LUqDafYdG9hYUwbM1PP6d4VsMX
	 GhDQuridfREdQgNLIvz1tnZtukNQ/ys278JSsSpw4twocZsTiHziIJEzA7Ej4RDo3Z3N0
	 cttWKVHBpkVgHqmMa5NXHIQuGA7hZ34QzctptfBFtpymaHiIqe0HTOcygN326/F9C/hxj
	 zkChpF4Oh4n0HmbCX05W7gbkkDxVWc6qBHHKsMc6Ch8B78MK1U33vzaN9k7q3rDU4MylR
	 s7V70E9Kpqpfhn1mihH+RyPq26PmHU+XU2eUhvLHhM7dyLICpe15ChtDlOE8IYzQDMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Lrgoojz6;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=clHp9872;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BF6E606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:33:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BF6E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Lrgoojz6;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=clHp9872
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796931239;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ER7m991u7ux6UDE0ZCqKDOXhZPNb5KuWo/wBG8kdKAY=;
	b=Lrgoojz6DYLj8go70qiaI5/Da1ic0XghKYwjSvEhz+tK+EwR+oIyhMQ19F+4bxKM69qEu3
	SA+Wvi4P/Jzoj0QNWYNahzvivOFYXF/3DjlGYrFGjO+8Oh1T9sJUlS44JD2wrif6kpSq6L
	bYmd1UzIXS+ch5CxldAMsG9624Z3TRw=
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-392-fwL0j555Mg2wmOUnoxpQ8A-1; Thu, 10 Dec 2026 19:33:56 +0000
X-MC-Unique: fwL0j555Mg2wmOUnoxpQ8A-1
X-Mimecast-MFC-AGG-ID: fwL0j555Mg2wmOUnoxpQ8A_1796931236
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9495dd0f07eso30804785a.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:33:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796931236; x=1797536036; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ER7m991u7ux6UDE0ZCqKDOXhZPNb5KuWo/wBG8kdKAY=;
        b=clHp9872CxwH/00nOiFL/ajpm3lX9HTpVWB01hHR2+bKf0zRaht10USjbs8VqHusc7
         VDDNfDgto4W6oKb9BRKQUPOLXpALnTRc22STuyqpJ5eym3jHqFQ3WfOCj3PPNxjZNhjb
         6h4A5JT5e078OglFUojlvmH2j9RFdpBRNF0r4X69HlYbKDS6MND8ueSlRV9PCMSOtsMv
         r+hl805iEo/fmoQFCWdNzb2g9QGkYvN6BbMlmG11CVItf10kYa8ueBgGoNtjDvcTDmlh
         s8f6j92Jo3SBTFuq5eOLiMb8J9YvFbUbzTuQTjBZbJnJ79sfT3aQarjl9DOkhSlqT1wl
         MRaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796931236; x=1797536036;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ER7m991u7ux6UDE0ZCqKDOXhZPNb5KuWo/wBG8kdKAY=;
        b=wNga3QMlOXP/6LTJW6/Ph2dlXQpQRzphiWM7Zl9do9OzecqXouT3EtWHeH9Sr14bBp
         2biK6OAFTtJMYRMrJk8ZL/e6XfzsjVvC0zkO3nQjmRO/+oKSidJP9EWhgBHEa/wMxzTR
         Pa1YyEk/YV0ESvoUM0rCWaPOpKmO7tN8/jlgOVWs62ZNCxsIXYl0mEZOTh9B6OggZWuB
         VQt6DSY3TF19yry1flP94GSlZzWJ6jFaMvQp8qbnEGatcWN7vJQ3v5jGK2hkxrJIcqX6
         aHRW9FJdrOysBuykPQRxO7ibP+hBxuZQ/NCtJrx20vbQOxee4Y+v8VyUqBRi9bRfROaI
         qPZQ==
X-Forwarded-Encrypted: i=1; AL+hErGJAtIBjxYxkMcJgA1+K1XaWXAo1LbAQ1eioOmLTlKfWEO0c7b5IMaY0vT9D+njOLIHQqUNlhtdI6IldjE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+p8h81DgVlDqzyauAwsN2vj/vGv2JB86lf2xCiSF4YSQiLUP9q
	kGEHtJbYYkGv9MI4KYtsMiYT6FMGGHBwn6HcyYZWEemyU3xd9wNhkcnUm9R+4+Zdmg43Sw7fmQg
	aAqeC5iPdfonaVYmI+Qg3PJKNZ/vBeDwR2NmjcwETDDrVL0JgzZ/1KvADeCf2NFXhLQ==
X-Gm-Gg: AZFdTZfv08iQaP9asdj6wjVvuBbssw2r0NbTE0OsZwnj16UqvxWvK8R3tuLInLS8t2B
	5hZb0D+2B9PHTamfwtmPAL+adi6pi/qd8oq+6BerYvepnZYgCLTaV0yRwXShxaV76d1YCCLTYv6
	iIMOec3+yL8ikYcq53ulxs9PSKenZy1VMuaaTGupDBRFfaq68/W9jyKlInk2iP7+o6SM5BO+Bm2
	qfIEgY4ZmGCFx+BIOrgMnXJ7wK9s9uUws6hY/i7fsJuQp1YnzxUkvlCekNyvERKdQKIPx1Fegkr
	D3xFUJ4CpGF6fCz6qrlEWW9cl6kzJAK7PunQBCKaiwGL5emvP0jPy8iTu1rxTFZPJiDTdaTjb98
	6wz8tKwiXUywwILoMux9PHQ00UHYrUpRmMfdfqP5WOCrik4UIi2sA3R3+ZpJmE3VetSi8A+/yX8
	XUwwkiLsfV+uAoCOEHUjIIMCX97QFPe9n1fTmuWpds6iJs70zX3KDZ1ilMIq++eAEJVvWO0gK58
	YMpnc6TvR8AY+g9dK999pnfL7zvZB/C6+zOAt7aEKzywulYXCpd
X-Received: by 2002:a05:620a:17a4:b0:949:6574:f36a with SMTP id af79cd13be357-94ac2d4d0d3mr1325840585a.38.1796931236265;
        Thu, 10 Dec 2026 11:33:56 -0800 (PST)
X-Received: by 2002:a05:620a:17a4:b0:949:6574:f36a with SMTP id af79cd13be357-94ac2d4d0d3mr1325835185a.38.1796931235688;
        Thu, 10 Dec 2026 11:33:55 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae50f0892sm36569185a.35.2026.12.10.11.33.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:33:55 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/5] libceph: support pg_upmap_primary (the read balancer)
Date: Thu, 10 Dec 2026 19:33:52 +0000
Message-Id: <20261210193352.3126102-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210-b4-libceph-upmap-primary-v3-0-8d0bedf164bf@clyso.com>
References: <20261210-b4-libceph-upmap-primary-v3-0-8d0bedf164bf@clyso.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Xiubo,

Waiting for the replacement map before reporting a pool missing
addresses my v2 concern.

In patch 3, ceph_wait_for_latest_osdmap() stores the result of
wait_event_interruptible_timeout() in an int. On 64-bit, a successful
unlimited wait can return LONG_MAX, which narrows to -1. RBD can then
skip breaking the old lock even though the blocklist update succeeded.
Please keep the wait result in a long until you've distinguished success
from timeout and error.

Patch 3 guards libceph's abort-on-full path, but ceph_write_iter() still
uses the cluster and pool FULL flags from an invalid map. If the client
skips the incremental that clears FULL, a write can fail with -ENOSPC
after space is available. Please recheck FULL against a valid map before
allowing or rejecting the write.

Patch 1 still misses a stretch-pool interval change: the peering bucket
fields can change without changing the up or acting set or advancing the
force-resend epoch. A replica can discard an outstanding read without
replying, but that map change won't trigger a resend. Please include
those peering changes in the replica-read resend check.

Thanks,
Alex
