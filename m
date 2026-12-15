Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341103;
	b=fF6v6fRWqhhCY2U50WAszxPQ5F1KIW7evTlZj/ENzUbXYqXrL/Tt/cgGfk42MJlqLkvh
	 qJU5u4BARpXhB/4BNzRza1Q7q/KKwx1tdrsUU/8RagyYdTig3rUqnilAa3IKXH/aoY21C
	 GWGr1dmcZrrLX2BgZ/MJBscZPV1ezILDFYVBKLEKGPG/K2u2xun5uHWb+aewCTteLmgsc
	 lNxuhfLhYbDk7qR48X/jAgVz8LSyKfvwYT5kFuCKYXDMeR8MZAhB8uJV8aq6msBc1gylL
	 hQ8PiQjEDhylXyeLzqYz5zvNQV/diJ1n20glPa6oczDMSIH+pRL8H2jTZGJ26pJ66Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341103;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Q6+p/fBrVlBWrA475QQQzKoY0ynTa9qUL1S5jLA/QRA=;
	b=agGvaFtzjHyuxfSG2XXnduViWF09us8N0qbNxGdQsj2yJzo27XI3PlBt/ePjtteJK3aF
	 SGSNlEIl7sqyNhdIQpZBPk5AaaBYfRTvbgDV71zjGkLeA/+b4HN39mhyZDKGDoIywDBJq
	 1KV2WV4TocRj8uaihB5VwcW2GwVJLDvKHlcB9yutRKn4u6s6nJmBGkXp6oYYg8iC9UUxg
	 49/8Mn1LC+hJnkqidEOmMhn9VvWqner/7A8F9BMcZHXDa3TqMlbe04WcZ10CgcISVQC8h
	 n/v4PG0iX3OniktuAqO1QsfAXTprM9S1YoSYJDAtNZ+j5uWoLd25PhkCtgv8LZvExDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JjFqrYPh;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=EaEaJ3L2;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F4DB606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:25:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F4DB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JjFqrYPh;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=EaEaJ3L2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797341101;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Q6+p/fBrVlBWrA475QQQzKoY0ynTa9qUL1S5jLA/QRA=;
	b=JjFqrYPhZ6gLFObLxUc0MGIPR+zGyMt+vF9+u6q6CjC5q1MPL3BpRfIFvuEt2mr4B542kO
	kAS6bAS3W1Rg+9hTgBA6z6g85zxKTciRSFxTBzF1iS+5nhk9EiUhpi+TSiLMxmZuHrPkzW
	0byIh4VmALX5jd1pLCmoOa6QYvp2yE0=
Received: from mail-ej1-f72.google.com (mail-ej1-f72.google.com
 [209.85.218.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-477-AFdFbVSdOj2pE-ILNBFZ7Q-1; Tue, 15 Dec 2026 13:24:59 +0000
X-MC-Unique: AFdFbVSdOj2pE-ILNBFZ7Q-1
X-Mimecast-MFC-AGG-ID: AFdFbVSdOj2pE-ILNBFZ7Q_1797341098
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c556c467cd2so81310166b.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:24:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797341098; x=1797945898; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q6+p/fBrVlBWrA475QQQzKoY0ynTa9qUL1S5jLA/QRA=;
        b=EaEaJ3L24Z9WDImahvIjZVW8N9jVqvjQVSiaSS/v8nwbV6WmI3Kxe8xu7RlWVn6265
         wrkhI8LHVMGPZcZ74qTdn6pqwuqYi6cBU1j/k+Wt+j42NasE44yp7OxwPwZapEwoVFMK
         DLH2QH2q9e+TbzwpqzNVxutqXYzAkpODtl7PJkZfTH/gfEv/cQ7wRPi8QgP/DPJvgU02
         zUzSfFr9oybXVvwg38jsFgOAU8YFUdWSfJl9ni+bHXBnohmDbmtyYk8QONZ08jtdaabZ
         Qn4a6NDWADX3gjvIyq5Sk+0WvUIhpFTYeM0Qtprw5dGPx2Ivo2w+RwEJ0nBB/R//VPg3
         aKKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341098; x=1797945898;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q6+p/fBrVlBWrA475QQQzKoY0ynTa9qUL1S5jLA/QRA=;
        b=eWkVWYwhL5Ws/NEIfHmJtfjiYL7xiMYzqsCThsL82pL9bhjF5c5ge7mzyy00TqwjOt
         urJ3AS/613ZgjDp1QwPdVhCSgyshowOjxMVMu0yM1Mo+kJZCsuz2y7QcOoYGTCftQPBK
         xcVY39Q3cBJS+xnj1GfksyB5Vta6fIWcXDpq9MkGsS4UEpeRa4a4qi6j+YpVM20ZpcMe
         bx7KYuVqBc0n/nWZz+gNLGNZnPGqjjFCtksbRNnYDbMGir/SdhXc136m8jovgdysFsaK
         Jrr6TEPL9M0Y7aURXEQBNZ+HIcJ5doBLYaguhurs1X98DMFzHqSlmqcJLSwPSD0Ro+go
         AdOg==
X-Forwarded-Encrypted: i=1; AL+hErEHGWwRjvi62newNNyEBBGWG1zDrADn0y7SOfBtBA9gBb26LuafGAVCqp+G7HE7i0RLBTXi4MCqHQhtsR8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFe75vhCEMfjkzOZoee+hxtCIQsrxO8rWIX12OfXm37yS6oYo9n
	aLOarxjPsa/Tq4F8Lv4T3D5YCNpoTsq7t6WwKRVCcjXiZ1DgEB7Bl4eQqPp4YPq8X6dLuG67i6j
	SzPiiLIFpNIhvP1aGJJs1dig2jEXahYbcJTGvqg2IwfjM2yJgkISubK5vY/38ysP6+g==
X-Gm-Gg: AZFdTZeGcOep3jpFQlqMOaRqAHRv0I/hWUEvSqUPwQN8uvkxsRrz1Qeg+jWMRgGheZ8
	WO79w0m/hI3FwbG7YT5WbDF2+M4ztHuBJ8L5dZkw6hzoCyuLI1gBea/BM9W7DLtp9KjyQ8sL7Xu
	fQNI1UsAtmcK1TLDfjqE2OEbPRQZmQPp739vRXnk2/RNgtVDAa49GnmfRuCW3sSc7KtluNeThaw
	b8nBYC1aQ1nP6Pu+RhIX0fmI3SL1DfTPdNINiyT2th0ZvqCGgAbtYZ63FLvvuJkZ2E/74r6j7Cy
	ns6pYSzSPTcfHkW680GzZYES9gGTq7FW/U9j18uXSjCVfi8o+UIexZPObsojjTqBc7EnyCqMab7
	UiF0HxlXkcAyZf+d7oDcGJ7JhVX9UopFoq8ayNPUeNdX/7rNh2luBnUE/b2dagOHkHciET3yBrP
	V5+fcd9Oak1xFbzQHiJjh5VaFyr88Dxljx50SWM4XPGYFxmhJ/KU5go8Pl5gYuoUP1tULjJClmP
	5P2kmL2llOUvJarLwxcH1AW7GsklKM4Ffm+PmU5IGi3Jpus+Xxb
X-Received: by 2002:a17:907:3d92:b0:c55:9f2c:c345 with SMTP id a640c23a62f3a-c55f384aaa2mr575941966b.19.1797341097942;
        Tue, 15 Dec 2026 05:24:57 -0800 (PST)
X-Received: by 2002:a17:907:3d92:b0:c55:9f2c:c345 with SMTP id a640c23a62f3a-c55f384aaa2mr575938466b.19.1797341097281;
        Tue, 15 Dec 2026 05:24:57 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783edd3sm58347866b.45.2026.12.15.05.24.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:24:56 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/3] ceph: don't let a mapped write overwrite other clients' writes
Date: Tue, 15 Dec 2026 13:24:55 +0000
Message-Id: <20261215132455.3651188-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210-ceph-mmap-no-overwrite-v3-0-260336a2ba7d@clyso.com>
References: <20261210-ceph-mmap-no-overwrite-v3-0-260336a2ba7d@clyso.com>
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

Please respin all three patches. The kept-folio path can lose the tail
of a completed buffered write. Head writeback samples i_size before
locking the folio. If a write extends the file within that last folio
before we lock it, ceph_merge_batch_add() clips the extent to the old
EOF, but completion cleans the whole folio. Please determine the length
under the folio lock as get_writepages_data_length() does, using the
live size for head and the frozen size for a completed snapshot.

There are three separate problems with pinned folios:

* ceph_kept_snap() saves a copy, but both the changed-range and
  CMPEXT+WRITE paths send live pages. A pin can change the data and
  restore it before the next writeback. The OSD can then hold the
  intervening value while the folio matches the saved copy. Use the
  same stable image to find changes, supply the WRITE data and advance
  the base for successful ranges. Keep later changes dirty.

* ceph_folio_write_done() redirties the folio before ending writeback.
  WB_SYNC_ALL can tag it in that window. ceph_process_folio_batch()
  waits for writeback and then skips it, so fdatasync() can succeed
  without sending an update made after the earlier request read the
  data. Flush the gathered kept folios before waiting, then lock and
  recheck the selected folio instead of advancing past it.

* Across a snapshot, successful writeback leaves a pinned folio dirty
  in the old snap context. A later write can loop in
  ceph_find_incompatible() with the folio locked, even when there is
  nothing left to send. A dirtying unpin may need that lock. Please
  let the old context retire once its data is out, preserving snapshot
  ordering and tracking subsequent pinned writes separately. Don't
  wait for an unpin with the folio locked.

Please rebase on testing or declare the request initialization fix
there as a prerequisite. On 3f90412e989c, ceph_osdc_new_request()
initializes op 1 first for CMPEXT+WRITE. If message allocation fails,
cleanup walks all ops, including uninitialized op 0. Testing already
zeros the entire op array. When rebasing, please also reserve room for
the configured allocation hint and pass it on both kept write paths,
as ordinary writeback does.

Please note in the cover and patch 3 that if ceph_folio_keep_base()
cannot allocate the initial copy or dirty range, whole-folio writeback
can still overwrite another client's disjoint changes.

Thanks,
Alex
