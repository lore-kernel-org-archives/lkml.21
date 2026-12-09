Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796842778;
	b=xXSn7pB4IK9PWZ1+hdLk8Sp6IqzSfi1gtjjskEJT05E+HXBpgUEP3PXcPuSmSCP+aC5n
	 KqHWUV8LaHCrKCjDKxNrRxUSjp1f5AkQtUysSeUlaVBdiBaNxTJVd6qVdnv8G6K5PcgTr
	 WJR+IrP6dDPafIbK3aqbzjXfOjsgUy7g2Ip+954jrFB+r481RbdPDORqcygvhVkf6Qj7U
	 JTaNIlSZrPNi1gEe/9+SEwcKN9ETi0CT6UfoE0O+nu7URk1xFR3aI0+U8h/h0uklg5JaS
	 uRv3R/RXH6Ftx4+ogIqQYk00+pvCPgfDyp1w3BJxHHIDIt0+zTZk6/6fmC95gn234Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842778;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=T6rBWr+00nS7KFoWDAXpyoAdVX4vCWre78NIChaPrWs=;
	b=48D7tUOPcl7KSTxTkQgb5fHctixBikzi/cBSL+S683ghgBr6TEw+GuKQPL5SJeTJ+jb2
	 JUxKF55XW53VDuPWd0VVJdq/mAmRWRV9WEnQg3rrGQKqMaQVEFG+EGHqGdtgLKolxXOqV
	 sS1NGvq2+DJp+Pel4UdwuFS5lGq/Af+QbdgIdubPxfhlaKmv2gX6uHrcCFvRfe3o5Bj/r
	 ILQYgGIN74y89oGmca5U7KXCoL+7YM/XUI761vZC7NS+Uq5pUZQ/aRmC8EVhD1y5iMUzS
	 NhRnVO1IHnQ1SBsHlia5H27k6BdDQgDJpUAIQu4gOWue9vGGl0m2GNxDrNG9wTyUFBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fHjnbPhq;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=VQvs6GXX;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C4BB606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 18:59:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C4BB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fHjnbPhq;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=VQvs6GXX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796842778;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=T6rBWr+00nS7KFoWDAXpyoAdVX4vCWre78NIChaPrWs=;
	b=fHjnbPhqTtj4uSlfMkQazzhLZxdaART/DyBWB60KUPx1kNeKDKX7FeCeUQKsTeGpxxJAGE
	MmLbS5HBmhOpwcyncqN1Mal4Zm3v/rKKhZUTEx5dpNwW1khb7Oept5gwAPoGjuLQ/MjXgu
	N915IJYLFGt4HrXlMSWksfo/ruqCUZw=
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-298-tfPOhjtjNQO1aCsSrK7J_w-1; Wed, 9 Dec 2026 18:59:35 +0000
X-MC-Unique: tfPOhjtjNQO1aCsSrK7J_w-1
X-Mimecast-MFC-AGG-ID: tfPOhjtjNQO1aCsSrK7J_w_1796842775
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55c5cbc838aso23725201cf.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 10:59:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796842774; x=1797447574; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T6rBWr+00nS7KFoWDAXpyoAdVX4vCWre78NIChaPrWs=;
        b=VQvs6GXXyFg/6lIEGnGq5x/xD8q2ob+q/9Gw4qv+wsxqjYk4ySs6i6eaHM+ub7I3l9
         962izoQPAYBZYu4OSdWcfxV/pTpoxPHpPk4BE4Eks8EWmAnO1rw+iZBZnQbWqTjA4GB+
         EkSKLJx400whqxFmLGbjQnKGC7d3nNjTYWw8kw7/GMX1bCQLsr6nh9ja4HMUQSeGm4XM
         aOQiwuao+rSpURRUhDsa3BKjuiUK6MOSjdSiVhO3+NV5jWIIcRCivNomC4JIXd15ZLLt
         LAHd1uDjCkmOH5UgMKD/lo/dzDlNsJFl21NEXOMgePlhtPWwC3sCIule2zlqN/Q+hndP
         PTLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796842774; x=1797447574;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T6rBWr+00nS7KFoWDAXpyoAdVX4vCWre78NIChaPrWs=;
        b=iFVZa3VRvCBEAGFj4Hv3JCMd7jMjKXhTfpV+7q/pBdJbcaxLemZ2xybk8LFXROORqC
         tM1EiyhKYjfDpfZc8CW/bOYd2opYloMxVqo8S/RMDpOIERn5vwDWhgtz3b5V818gb9rw
         lzac+L7KjzLwOSY0NV+TuKLJvbXerU74XQjAbmljTi3aVgyKqlTvgVwUBfD0WQW7BI3C
         spQ3SqnOnD8wUr9w2zi0PzHLos98VzVxHmlA2Trkx3fMhw4ImBW0XUaqYZbHzp2a80yL
         DUo9dgaffy0hb0DNSdTID2b1yMGe8fk61AwAS+5y3UJXsGVqK+iT1Gvx4ep/QkwmmhGZ
         YnWw==
X-Forwarded-Encrypted: i=1; AL+hErGSmiNFB8dsp8suIkdIPtXjUcbvP8ty/n1WrRGDpaEvDI8cUQoj1uqNYZ3dsFuCPRvFEZ8sCENkNjwcVSM=@vger.kernel.org
X-Gm-Message-State: APuU4Z93NFLkzv14ToxTAimodULMQqCxQxBMJ2sLbElQEuZAnaofJUkm
	xVpKiMkXgiUErUzoRoIYELD2M8YssUhVUTXHfqtA9sbBio0dTddp2AXKOP6oRZgyADhIaYw6C9s
	KJEK0QsI+w5FDPgqhZvfaW5rllDFwqOR++/e8+dF77yxS7YuW1euazcuFBXSkFPxGJQ==
X-Gm-Gg: AZFdTZdgi0AWflOrSZhRKFOhRpZtQLkd8nnm8TvEjXiLTSfXrf4sySj7I44wJhBE6zw
	10nSiCgvxczV+z1Oler2GXYmBmnPUILRSN45aCap1ZUDq0RzFHpqGL+pxGKidrE9kUgmKIPXXA9
	GutK7k3NZpVNGZ+z+W0tVyeNcYV2+tj1mS1bnCu+ISEY36jkRk2X8VZ1UFxf8HqStGcEedepsQo
	tW6H4LpVYfoYDTFojn+M5FW6Tlzn8gXM7UOMEml1r9nok/bukTKBc3LYYlFLErJTr9vxTfbqv4W
	qNn4pXhiIWHhZ9M4d7Q2d4br/qavYCjcd+FZudfY/BN/7eJIMTiRz/BT+pJux5GSYB+em8+yCan
	ZhWrwp1RulLSwFWDTTp7zT3MjHaKYoYJZTxOPp0qUeRc0Vh/GY1PB45PT/f2lOaqOcU3btgi8uj
	zms3jRoIu5snzoqeGG+jA7o5hoAd2hyn/KKic1UEs9s6EfNGQ0ZBMnldce4c/Q3F2soTWj9PebT
	a3y7TGABqVFyBBuQVFmM3CWyEQEPgewE83LyaH/jYAnJcumCTOc
X-Received: by 2002:a05:622a:90b:b0:533:2c5b:d668 with SMTP id d75a77b69052e-55e7da3aa11mr46639131cf.30.1796842774449;
        Wed, 09 Dec 2026 10:59:34 -0800 (PST)
X-Received: by 2002:a05:622a:90b:b0:533:2c5b:d668 with SMTP id d75a77b69052e-55e7da3aa11mr46638771cf.30.1796842773863;
        Wed, 09 Dec 2026 10:59:33 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c3170c0fsm24576566d6.31.2026.12.09.10.59.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:59:33 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] ceph: don't let a mapped write overwrite other clients' writes
Date: Wed,  9 Dec 2026 18:59:28 +0000
Message-Id: <20261209185928.2804456-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261205-ceph-mmap-no-overwrite-v2-0-c57e78bb1ad1@clyso.com>
References: <20261205-ceph-mmap-no-overwrite-v2-0-c57e78bb1ad1@clyso.com>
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

In patch 2, fdatasync() can return success with a tagged folio still
dirty. If the merge batch stops at a busy folio, ceph_writepages_start()
can release the remaining folios without revisiting them. An allocation
failure has a similar effect: ceph_folio_write_done() redirties the
folio, but ceph_merge_batch_flush() drops -ENOMEM. Please retry skipped
folios for WB_SYNC_ALL and propagate allocation failures from both the
batch and single-folio paths so writeback can retry or report an error.

Please also set dr->base to NULL when ceph_folio_note_write() sets up a
new lazy-I/O dirty range. That range has no saved folio, but writeback
and cleanup both read the field.

Without the cache or lazy-I/O cap, writing the changed bytes doesn't
make the rest of the cached folio current. The merge path drops the
clean folio; write_folio_nounlock() leaves it in the mapping. The
single-folio fallback needs the same invalidation. When a write fault
flushes an older snap context, refetch the folio before using it as the
base for the next mapped write.

Thanks,
Alex
