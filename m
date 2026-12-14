Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261702;
	b=OJne0YwGK/ShXeIb3pyezRu6M+ZbGH6IhfgtFjqJ/6E/C4oOwke/tIOuVahCky+tygyk
	 Zi63RYb4pjf3KhAM0euO8UCHl7GlOYY4e1jzHGje+MoMVZe5UwEZiST8NannaYG8cvekN
	 CaBswkjVssVNccmUeYjjzZCXYCQj1dIiFq1av3ESBFA/qbdsVfg8Jy2fEevchLIoLoUx0
	 KfQmfs2JB8WGlkTIIxHj9lX8uvEwieGmrbAdn1frMXYI/QY9pesR5MJ2YZfEJDW9PuIVW
	 iBD+26qNm8bGWt6rVyU7bfI3KOpw+PFacHYdf2NRq0qUfAXxzh/gTwLQERdmhuI8aHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261702;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=gZ8NvihOInrMoJQh9/VvMh/FPSIw5K2HO0b1tQLZtyI=;
	b=IJKmy1cNu3zL9r3oW79hmKDGE4ldnpT3wmxOjCoB2QTuxP6vXJvkvg1GLo1S0wLjLa+U
	 nfmDN9zHAW92YK6Gj92rALii6RtgtX7bSO/j7hfI/EvKKg/bX8UBWWzX3Ol1OZrNadCeY
	 u1aTAZ7lq4VcO6tdMqPfKA4zRMkNnxn36Yz/K40+fNAupglGymkC1JzSzDm78z4ZkywNH
	 Rz+pJkLIFsLOPb9ODU2fcPbFouLyqdo+AxewShYDXRYaHAeXQ0kms4frXzCXWeGFXByFb
	 vDMJKfHBykKhMjLDNy92ue/pY7FzkCl0ammDyJBgfAlkjPpcBu1mXNiSlk5wXrnWvLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EGZzzX0U;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Fc61H0bJ;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 847DB606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:21:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 847DB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EGZzzX0U;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Fc61H0bJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797261700;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=gZ8NvihOInrMoJQh9/VvMh/FPSIw5K2HO0b1tQLZtyI=;
	b=EGZzzX0UkjtaQIPqncLSzpy9XbfgSLWExpzhX23d6NRUymuKsCUHfqWLvA7AQz896nww7z
	ukjqTXg/dwU1uPuE9xmaxkG7R+SUqXg3UvnLQe/V+pEHG2ivLWq/7I76mQ/6bF8FvroYHS
	4iyouBIBDLLbE4+KUnPy+0DH5FfL8aE=
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-602-3nPgZItPP_K5wHVYIIhZUg-1; Mon, 14 Dec 2026 15:21:38 +0000
X-MC-Unique: 3nPgZItPP_K5wHVYIIhZUg-1
X-Mimecast-MFC-AGG-ID: 3nPgZItPP_K5wHVYIIhZUg_1797261698
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55fc89a25dcso2219271cf.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:21:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797261698; x=1797866498; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gZ8NvihOInrMoJQh9/VvMh/FPSIw5K2HO0b1tQLZtyI=;
        b=Fc61H0bJAxsZ/0KsF8MegAvZKp2Wfm7zTXIRgYJflxQly6TXw1s1vm6mDYE2KNX/o7
         h26kH7fjP2K081PpffHbwou6qWAzYCiCM1eRtf9fzQPapusNDXES2FeSfVY6qCnAC79r
         iEmYlHdNjlnjM3pr738PW71tBY7jIxrqYJ4uebs99TXyPCyjsiXAp1QzWIexDjVo/A1Y
         d58t7fCYiPVdYcCZpcorOOMrYYfughZUkqwX5sHG6bwEhLF4/2XETHVtAUjjz0+0kSZb
         JVVrQ1aGWhuaZolD0KPi/1Fd5HTiO1qCON0ftNNUcn/a33jTF5BlR6pjVT88ae0nQMEA
         K1QQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261698; x=1797866498;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gZ8NvihOInrMoJQh9/VvMh/FPSIw5K2HO0b1tQLZtyI=;
        b=QPoXJx5IHlf37LSjMF70BbwiL1ZxFFbtvKrK3yc+jVzHyOb/I2zCmMp/Z+VeFGGC9T
         KtCuCOvt3c0sVaSzgh6T1b7rMyKm7hNqF8Ch0D0NqEN9hNc30GLnwWboyipViuuozz6q
         bA8O8dDQqodLDjm7M0lj4Jkw8pGDJL5p+ZVlGIYw8+lQDdfbhzCVUzXbfLohsD9NY2nq
         qLDYrODziw0G8KjI+xx4LPTMTe78mCWldOsOM3W/yJLSqX6iibtDYeZtOdOpfCaPmnOa
         lZ80y7USlWMlEbckc/WCD7AZDJe7HsXq602oMmBuSVdSg2LJm/ITTF9j3d/zDTyADGtW
         pcOw==
X-Forwarded-Encrypted: i=1; AL+hErF7aF3i2CK3rRxJjGSSz6mRIAFt2fg0JdHcQgWiZj0etVjgU1YAlVO0DuKwcRL1N1t/auM9/nmtDAvUFVY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+cObkKYfMwswbsXLG/OZKtDrWfs/ub93DaZpEjFjYjniU2F04G
	1yEPjqBh0pxBzxaCNpy/TABiJ80Es7fPVy7vZzQTEN4OFt/4AuAde4y5CAQlC/mLjvDEkzKCvhi
	zwiDpNCiZJLL2dam5ZJBDDrHMUfbHCrQr4IMCLgWmsjMFQ5fTyenmJqAZiRerE7/GIQ==
X-Gm-Gg: AZFdTZdkZdMCpNCcrzWOZGv0F8nQZnB22+70nN6l/xeda31IHFODXtK+RycMOznezb6
	GUZaMY7DNzK/zQlieMY04vAbdgyLZ+WAgrp10k/vou+yZQ9pA4eXCZsVzRKYy2UaOEh//INHZ63
	4H2GvxS5PQ1nyiZ5n5Ae+//cE0B1+qSyPcrvd8dafOSb5jiMBaE8cIGSH6v0t+wJM3rNpqNeZA0
	1ecYnyO7CRnSYlGHrVUsJlcwuGqV5NwNBI7FWg3T7wxftmslnOYDXIguS3/a8ODX2nd5RsiD2J0
	EPPdaGJmur+8h6nuApEtuXDX0Zho1Ij2xVTiUGlxt+jHJLb/KSDNu/cxvQ4YoFghesj/D4VAgVJ
	PSpeapI1teN++KEY9Mi6Nt59kovEqg65jOe1edFNxSENlL0yNzsxUZvIMP56RylF9zB1zNvpNX0
	IOGk0zEqxe5k0jzv6NzOacrl3q8+cDkDws/8mvrDP1GONoIR0+7Ya4lEoSq3+K7VOSv1UOQIrBu
	wY91Ytr3mFUMtZmd17FtjTeJqmr72l4UurzGsz1KH6EAQoUi22F
X-Received: by 2002:a05:622a:e351:10b0:560:2027:3b11 with SMTP id d75a77b69052e-5602c13e1f2mr4425841cf.37.1797261697684;
        Mon, 14 Dec 2026 07:21:37 -0800 (PST)
X-Received: by 2002:a05:622a:e351:10b0:560:2027:3b11 with SMTP id d75a77b69052e-5602c13e1f2mr4425511cf.37.1797261697122;
        Mon, 14 Dec 2026 07:21:37 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2fd73afesm42862151cf.22.2026.12.14.07.21.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:21:36 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Shirong Zhao <shxzhaosr@163.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] ceph: validate split array counts in snap messages
Date: Mon, 14 Dec 2026 15:21:34 +0000
Message-Id: <20261214152134.3513049-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210040643.20-1-shxzhaosr@163.com>
References: <20261210040643.20-1-shxzhaosr@163.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Shirong,

For non-SPLIT messages, if skipping the arrays takes p past the end of
the message, ceph_update_snap_trace() currently fences I/O and tries to
blocklist the client. The new check jumps straight to ceph_handle_snap()'s
bad label with close_sessions still false. That drops the notification
but lets writes continue with a potentially stale snapshot context.

Please keep the bounds check before advancing p, but share the trace
error handling with the non-SPLIT array failure path. Fence I/O, try to
blocklist the client and set close_sessions so the existing cleanup
closes the sessions after dropping the stopping blocker.

Thanks,
Alex
