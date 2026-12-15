Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342290;
	b=I/wIb1gPhuEfTz87mzuVXm3k/iJ98LthaLf1ETlMEl2SvRfwmXHIJJhH1sH2J25HBwdM
	 0kV1kTQamYm8L8J8mldPkUKkg9Mx8ba3c1jcEI6UY+88fKnCcSpqpv7xcrJR2wmUUlAIY
	 kbEDCm+ZQaqyF7yvaEa7iTgjLjF6NqvOzz6PqgVGwLCVAaqaT+gBVf7N7quNamnnc6LY6
	 Y7xOGGbi2nPkK1H7ohhCK8ftixS9VWtOcs5rIw4YwSEfEoRxbrhNH9HfKiWuaDi7YRE06
	 qm1Kae0VROLHFGveymvzIzgy8toiiMrs6OxSJZXB7QvHwIphIef/FmDh2zRwnpV6BVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342290;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ra8jowKGYrn8vShpqDpTW2ZDfJi/oLHQMtBde16sUug=;
	b=W/GkbSp6V6ptFna+SkRWEbltZyw5BK1mP+PFy3ER+5qfRzpKA5kpKg19Xv6P7d/lCnnE
	 CNxIATQc619mG68KWGY3Ukl+S3CRPoMcjRr/kvjlp5+P3BYGurMNNUI6WslKX1Jqu+QLm
	 om8EwCPtlUMmNT3fWI+wGvNDPaEIrsVbmDEkoruuVkfyAUswZjo34m26PQdj+nea+PE34
	 AD9fR9TMevxYcR5LF+cYIR1lCsV/32IGrOua3tZAyCASw+Fa5d7K6WKj/VUjOCkvEE7Zv
	 ARjq3OOvrFS62Hx50iO21SgBEVj3rBIOh3dJQq6M5VAvwIazBKivvhMcszsuFZLt0eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=J7DuoAy+;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ZyZEqPt8;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0445A606A322
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:44:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0445A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=J7DuoAy+;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ZyZEqPt8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797342288;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ra8jowKGYrn8vShpqDpTW2ZDfJi/oLHQMtBde16sUug=;
	b=J7DuoAy+UsVW38aGGsEEYd52A9HtvDiCAuNT9VAnQhPyxySMbF0HQLDk2dcCQmeFW9xYlr
	D8u1XwsrlI5BlU1EPZTnBWePvWTbbZC9S+mVjpjOM8caVJ5XAQY6s+DDtgkTYvPGO7Vw+8
	+UImUxOs19ebOJ1AYB5p8EnGmFrwxqE=
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com
 [209.85.218.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-140-bauajm7WN2y6zsZ5qQoNKg-1; Tue, 15 Dec 2026 13:44:47 +0000
X-MC-Unique: bauajm7WN2y6zsZ5qQoNKg-1
X-Mimecast-MFC-AGG-ID: bauajm7WN2y6zsZ5qQoNKg_1797342286
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c50c9af44d6so73568766b.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:44:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797342286; x=1797947086; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ra8jowKGYrn8vShpqDpTW2ZDfJi/oLHQMtBde16sUug=;
        b=ZyZEqPt8bmyI67cQd9WZ7yFegoRn6d+6M9OO+WRqUfOm7+gbaSGyTXL4ji7jBaaxOC
         fribG4KruXdlyMZPFPRh5wADR82S6df8EE/uSzmuMEucdLEvAB1xwbBZP+ojhI/Gr9LL
         PooBevXVfpbLbPcLRbmTDqBXRpr/fxPgvl3RoY7YpJLdHJwsy0QU5QmqONeLBlUAkVWZ
         I9ZuMsEqM0AyPPTHFtwCuqQZcgfR8u6x1NW2cFHvwGxNvV+9wsMQ2j8Y64H1KiSpT4Ol
         D/StEDoQGd8c7VU5+hcnrTRt9F1X/ZNtx4qVRCsbk97XXuatGHL1RfP0Lacl/53olEjy
         htPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797342286; x=1797947086;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ra8jowKGYrn8vShpqDpTW2ZDfJi/oLHQMtBde16sUug=;
        b=QLsx5yEZ1/OnOibCXiHL/xEyWP4Oihfompv0D9JhczO1ur4NsXdw4cRXyiZE8UE+MO
         jdZdr4kC3RbSYiBhzKusYp2rPcTgl3OU2YSfMKXKzG5y9xcKTHJA5kgW/Tp0HvFESB/C
         lEnFa/QGJYYEp0dp6NKcd0ZZnMJRX0/SrLJf8/SJ1ZhdrFJM3Ut6LsWE5Z/FM+Fk0dC8
         9FDCTXhV2Hc9hEWSaOgO57JPVJKbaEfZra4UwXogcx94y0jg9FeWjP3Lpgk8cY7akRfi
         u08XsCNuk1yE3EJCjw70RteR9fP/AkDoMGlh+vouCCokg7oYp7wSf3o0HChy4GRpG6gV
         exeg==
X-Forwarded-Encrypted: i=1; AL+hErFDFV0bRpkKMAR7xWyMfSf6B68w478yxmm9dDDwl2r/rJT5CWlsOU6eBy39Te/Xh1hWX4WUrbpNgUoM6AI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZ3uBsrtwGdriIJ1wg0mdRQ859Gl79a5YLDgpNZP3OAxXHPZoU
	ybBzWGmsb+zSzMaiAr0zV2sf2jBlQ21rArKxbYTQRdBI56SjGYHrI5Yq7uTVoPgyoVyE/PXd+6o
	VVkCiQG4rRvmfbIoJQeV1tVt5+jQfkgCanmoCdZ3eWCl/WZWeZoh5GdCzaR34vCjc+Q==
X-Gm-Gg: AZFdTZeSqPqHdhtObPlbIFEBa13zMoJ26jV5pIPTakD4w0Ude0snpv5aTdvudLfqqAQ
	IdpQxC9axA32T1B+0tzgvEy/e4i1etZEEi+QPi7GpFOVZATCJf+Iwdgd56/zsF6Ksb9Mo0Ckowd
	KR+JcmA3P8yRr8gh2lZZuCzQ8lM+LAaPsyDmRJL5jwSktxvfCj+toLdTCi7+ZNukH3KyIO1lXaM
	ff1twpPhaF3foNwUp+PdjKrAicjMTbTFsU/Wz+z2F1ZDCmXudaMUj7bYyBqFUQQFE0NiVwbgbMS
	OXUATMsmHAJokRl2A3SZKWq+jmZq1QYOy3JC+NfmQ1gT/OZKoWf2fvsZBnVtu4QAEJ6SqFXtNT0
	gGETjTBFfh+NXGbXymn8eic506/c3LHrTEndgokD3vqOZSlPJSuthOVKOgTfWn4AWeflLSnJjgI
	h9lHiFzl17Nn0LvKoNSZnioifZMXLkMy4JDaV6IfUbosBvop4bk5KqSUGsiL5PANi6/wo5oYoc6
	C2lnZLbmi7bTuxCOrdWY71b+IbWD23+fzkf8c0EPnhPmVQcXa4w
X-Received: by 2002:a17:907:da2:b0:c51:9b3f:454 with SMTP id a640c23a62f3a-c564b3a66e4mr216960866b.18.1797342285844;
        Tue, 15 Dec 2026 05:44:45 -0800 (PST)
X-Received: by 2002:a17:907:da2:b0:c51:9b3f:454 with SMTP id a640c23a62f3a-c564b3a66e4mr216958566b.18.1797342285424;
        Tue, 15 Dec 2026 05:44:45 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578931b5sm62240066b.58.2026.12.15.05.44.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:44:45 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 0/4] ceph: don't block the monitor dispatch on s_mutex in check_new_map()
Date: Tue, 15 Dec 2026 13:44:43 +0000
Message-Id: <20261215134443.3658249-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211-ceph-mdsmap-dispatch-stall-v2-0-34a0793914af@clyso.com>
References: <20261211-ceph-mdsmap-dispatch-stall-v2-0-34a0793914af@clyso.com>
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

Hi Xiubo,

Please address the reply ordering and export target retry in the next
spin of the series.

handle_reply() checks the connection generation under mdsc->mutex,
then unregisters a safe request or puts an unsafe one on s_unsafe.
It drops mdsc->mutex before parsing the reply and looking up the
target inode. A map change can close the connection here and the
recovery worker can take s_mutex and send the reconnect first.
When the reply finally takes s_mutex, ceph_fill_trace() can install
caps from the old daemon with the new s_cap_gen. The reconnect didn't
report those caps. Just dropping the reply here would lose completion
of a safe request that's already been unregistered.

Please mark a reply in flight under mdsc->mutex before changing the
request state and clear it after trace processing and result handling,
including error exits. Have reconnect defer to an accepted reply,
dropping both locks before waiting and rechecking the session and map
on retry. If reconnect wins, close the old connection before dropping
mdsc->mutex after the in-flight check so an old reply can't pass the
generation check. This keeps the inode lookup outside both mutexes
and keeps the wait out of monitor dispatch.

An export target can also miss its only retry. The MDS can be waiting
for reconnect after replaying EImportStart even though the client has
just registered the target and has no caps there yet. The worker clears
RECOVER_TARGET before send_mds_reconnect() allocates the pagelist and
message. If either allocation fails, the session can be NEW with no
NEED_RECONNECT bit and zero caps, so delayed_work() skips it. This
also affects deferred exports: __open_pending_target() has already
cleared the pending bit. Without another map the MDS can time out.

Please track the outstanding target reconnect separately from the
queued work bit. Set it when scheduling the target, retain it across
build failures and have delayed_work() retry while the rank is in
up:reconnect regardless of s_nr_caps. Clear it on success or when
the target reconnect no longer applies, preserving the open fallback
once the rank moves past up:reconnect.

Thanks,
Alex
