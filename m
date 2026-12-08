Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796768194;
	b=bKuIDYYVLqpeI/tXR0jxeRGR42JgrRyaYfhvstGh9OZ6mhQdgxBLlBm3xmqqvlDN0VNo
	 rpfMpca7Kgol+2Z5rJ+VsmeCVnVqsiayhxzvXc2AgesS4lcuHxofYUWPysAeI+BlAYmII
	 7my5jbrMnHZwrykWwbdRx0NPkOp3T7mDOD7GsWbBHaO45sEa+UsmXJvspq7dKf0n6EWzT
	 2d9ecnb/Ij82ChzNZaXBp7CV3tsz2LQTEGIvwG91Cwn8h3PlmdIVz970zT/EkG5ZEE1zN
	 G1I/ZsUGFQ2kyS6j66KHx9PVF+s1Wc75NkT8YNTQyQG1EalhaVdYlQdnfX8xJW+yhEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796768194;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=k5Cx6HEhH+Eq3lXdq8IL8RTX7rvMr44QFhJMDK3XeBE=;
	b=djlKtkf7CNgA9cUUkLLBfrrdMcVuli1Rk3E54VHfHsHEB37bTak7h1rI9xyxWnkCkvYw
	 cnokrIgoDHy/MfCu2US0KaNc2ZYyZMpLS/bN5Kfmyn6BBb+3TcHBAL56doM2Cikj6KUUW
	 UQx/QXysfI+8SvzolClvEVFVKJdpalrakw0AMJI6N4XTLTken/OUVfiAQqOauUvpn7V/f
	 1DJ8hIng/KrMftAfV+/tNAgJA3VLnjeL8XH7HYKH8UwtKF7fCZsqjLaQI1Z9A0leQFCmj
	 vTfcETECjphMb8IsUPwxD7/tWxlpyFMpLiR3xB+f70iL0DgVXZOZK4zpY1H1fzI/8aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=D+acsbBA;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=kPgtWOTe;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E49F606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 22:16:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E49F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=D+acsbBA;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=kPgtWOTe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796768194;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=k5Cx6HEhH+Eq3lXdq8IL8RTX7rvMr44QFhJMDK3XeBE=;
	b=D+acsbBAzldAX5H+cBdzdsxReDaFai040cFpTJ6y6f6N4T8PfDMM4YH0kD3l6Vd6M42fht
	IHYTnEBrv7TS9XX+bOcSDWdIS7X+F3cucZNoS2lOgnfOxoUh2tjjfF7GXu205Z+IRPlzTa
	3Kw1BvSwpHyamoYggSzhIIaSPDJoWZ4=
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com
 [209.85.218.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-593-xb98-tvoOKOWTG-B-VX1jg-1; Tue, 8 Dec 2026 22:16:30 +0000
X-MC-Unique: xb98-tvoOKOWTG-B-VX1jg-1
X-Mimecast-MFC-AGG-ID: xb98-tvoOKOWTG-B-VX1jg_1796768189
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c514c051a65so17628266b.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 14:16:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796768189; x=1797372989; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k5Cx6HEhH+Eq3lXdq8IL8RTX7rvMr44QFhJMDK3XeBE=;
        b=kPgtWOTewEpYK9ZZUPRgfehcNwuk6jPWB4gYzM58SJaVwZRnVraD1vUim8yE/MCuqy
         +w2lYxY4RVxT5MS6zUDxOlLP9Nk3VDELEl3QPlkTY++4htl1Lq4dLqlTDS+UJd3JT/wD
         eCwEfknMq3BJnfLBwWlsXSr4od1/BJnxF10qNi6f9ga5AYCPTsc2ZZfEjgclzY1HwCkz
         PiO0hNpALJjuAUVSXFafWvj7l00/jLG2PF21CI3beRlyZcnTSGzDbT4uk1zYYWFIxyoo
         3LcyxkwSDMcFu/IkH4gnq+8u0Fd1qGWF8SLkvBRHG6NIxfcEisgwC93fzKzC+QK7PyaW
         MHHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796768189; x=1797372989;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k5Cx6HEhH+Eq3lXdq8IL8RTX7rvMr44QFhJMDK3XeBE=;
        b=sRNDDmZMviqsRZpkZTDc/J+t9XRJu728EQOyVjpm65ctJS0BFLi4JmStjU6VS+JdqI
         T56yNJr+qLp8S5e1IzZI9s4CI/Ils9lJnKEeuZmQ3AXKKiagFnPLQ9jPe81s1t792eI6
         w/NS3c9uCZiyfb8RbiSpe/xObptVjGifQKY7w22Q3eCCbTih9yq2n77qAirw4umqoJ/W
         bIRAc8+ZpEkWyMXP3TMbeCDyZILlIOEoPuDFSHHkyYYoRmGJM9yqhr8e4FHEH9mPT43w
         vEWIg4La5ehkrAPt2hADxsQQaj/WO3gPzIuqggDa+HIiHgg+A+SIv8Eccck2D+rEP2Co
         YyHg==
X-Forwarded-Encrypted: i=1; AL+hErHQNarUvOF9JRm/dwRhIJQt7JfkdalYvGw5laXJqCbE/pwoz7YVL7vs9DdkWDQwjsROYif7EH9WQtCWE2I=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ZZ/Kp8mv0ux59vp2QeZ/9jiIJkqPVQC+r3gAhOoYvPyx73Fwu
	28Z0KfXucwSENtkeA65F9rHyBlATLtrMocawr19UMCH5pj9Ved17LE79dLI35SW0qQRTjXIppOu
	kJezLYg9c6hC1agnvG4Gd1tHq8Ck5BBBYn0vAXpU3T+KAbzurFvGPNvePYdfWVbNiv7ZggjrGYQ
	==
X-Gm-Gg: AZFdTZdzGHUinE/o0ot6fYNRQrV9Mfzx/iThT3S3y0Z8hQX6k3lASZy2u7cgAelhwKL
	c9B0KCEalgzl/9gvVXXXIbvdJP2+Q1TRqRcKWWnDalT4Y8VHqv4iUngxgDgXKp21JhQMEBX/QsK
	06/9LhSJJ8K+Q0z5IIYueMGLymVQYs8pzNQbAg1e4ZxQp2ZAK8YOJ5M1quPhXYIS9t1zVcoeSSI
	M332EWBNGlKw+mOfKYT8wlENT/RFdK3FBo+9j8+IY13M3mY5tchJb6HyVUvAgP84PtfPs4rF9C7
	ixIxTZ9oioLf4jO00YpX0KWo51SsmA3ZUHJZoGTNYOJRKr3I9lFkSb8Si3cvd0J9ZT6JDzlfIEY
	15bn7+vHraX/8Y1OOSOONNW77CI8IxrNp5mrK1kVZ64qY3KKviiEaVIs+O/AGSOAziW/b49scBy
	mndiRFqAPEhM9rt7gvaj7Y5o3Fln7vE34WR034RM3X2E0AdpyLCcgP/cLULbD13HImUdRwsf08p
	ME+55flY0LdeP/Ey+ElRCS9Mw9owHhCEmAs8ZBWmUwbwi93qlxO
X-Received: by 2002:a17:906:2acb:b0:c49:b952:5425 with SMTP id a640c23a62f3a-c559622a5demr45937066b.45.1796768189058;
        Tue, 08 Dec 2026 14:16:29 -0800 (PST)
X-Received: by 2002:a17:906:2acb:b0:c49:b952:5425 with SMTP id a640c23a62f3a-c559622a5demr45936266b.45.1796768188727;
        Tue, 08 Dec 2026 14:16:28 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9a61esm16700666b.86.2026.12.08.14.16.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 14:16:27 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v9 0/5] ceph: reduce mdsc->mutex contention in the cephfs kclient
Date: Tue,  8 Dec 2026 22:16:26 +0000
Message-Id: <20261208221626.2521000-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208110916.1851139-1-amarkuze@redhat.com>
References: <20261202-ceph-mdsc-mutex-optimization-v9-0-f7719b7c4f57@clyso.com> <20261208110916.1851139-1-amarkuze@redhat.com>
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

v9's ownership model is the right one. Claiming DISPATCHING under
mdsc->mutex where the dispatch is decided, building the message outside
that lock, and letting a racer set RESEND instead of sending again is
the structure to keep. Path construction should stay outside the mutex.
A reserved nonzero oldest_tid, including the floor from my earlier note,
is not the fix. It would only make the MDS retain completion records
longer. The missing piece is smaller than that, and it fits the owner
v9 already has.

The remaining gap is that v9 publishes the send before the message is
queued. r_session is installed and r_attempts is incremented under the
mutex, then the mutex is dropped, and only later does __send_request()
call ceph_con_send(). handle_forward() also clears r_session while the
request is still registered. Those are route facts, not admission.

Keep the unlocked build. Add a short admission section, still in the
DISPATCHING owner, immediately around the send. Take mdsc->mutex, and
do not queue the attempt if the request is gone, aborted, or marked
RESEND with a new target. Return that attempt to the existing restart.
If construction has already consumed cap or lease releases, keep the
attempt on the existing retry path. Do not drop it.

In that section, copy filelock_change.wait into a SETFILELOCK message
and write oldest_client_tid, then call ceph_con_send() before dropping
the mutex. Include a forward that builds a new message. Leave an unsafe
replay on its original message.

That gives the interrupt path a real publication point. It already runs
under mdsc->mutex. If the original has not been through ceph_con_send(),
clear wait and let the owner send wait=0. The MDS has not seen the
request, so a separate interrupt only races it. Do not submit that
interrupt while holding the mutex. After admission, keep the current
rule: the interrupt cancels a waiter, not a grant, and the caller still
waits for the original reply so a granted lock is recorded and dropped
on close. A later resend must not restore wait=1.

The same publication fixes the zero watermark. A SETFILELOCK is not
tracked in oldest_tid, so it can stamp 0 outside the mutex and be
queued after a later write to the same MDS. A zero oldest_client_tid
trims completed requests. Stamping it under the mutex at enqueue means
that older zero cannot be admitted after the write and erase its
completion record.

syncfs needs to follow the registered TID rather than r_session. An
async create or unlink can already have returned when a forward clears
the session and drops the mutex, before the resend is queued. The
scanner skips a write with a NULL session and can return success for an
operation the new MDS has not seen. Wait on the registered request
through that gap, flush the session that actually receives the send,
and wait for a safe successful result. A negative safe reply, or a
failure on reconnect or forced cleanup, is not success.

The cap lookup is independent of this split. ceph_get_cap_for_mds()
returns an unreferenced cap after dropping i_ceph_lock, and the
unlocked sender reads mseq. Copy the sequence under i_ceph_lock.

Two smaller series points. The commit that first builds a message
without the mutex has to include the dispatch claim and the wait-list
exclusion. Patch 5 has them at the tip; patch 4 on its own can have
reconnect rebuild the same message and can put one wait node on two
local lists. Please fold that into the unlocking commit, or combine the
two patches. On xa_store() failure, release the extra async-unlink
inode hold. The callback that does that iput does not run on that path.
Do not call the success callback to compensate.

I am not applying v9 as posted. A narrower or wider admission section
is fine if wait, oldest_client_tid and ceph_con_send() are published
together, and if sync and interrupt then use that publication instead
of r_session.

Thanks,
Alex
